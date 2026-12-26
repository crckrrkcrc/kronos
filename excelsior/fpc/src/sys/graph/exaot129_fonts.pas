unit ExAot129_Fonts;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from graph/Fonts.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init129(var Image: TCodeModule);
procedure Run129(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init129(var Image: TCodeModule);
  const DataBytes: array[0..3499] of Byte = (
    70,111,110,116,115,0,0,0,70,78,84,0,114,0,0,0,114,119,0,0,119,0,0,0,38,165,100,0,96,82,74,102,
    82,74,6,0,196,16,226,38,165,100,0,96,18,17,111,82,74,6,0,38,145,100,38,165,100,0,144,210,67,104,82,74,
    6,0,47,28,116,38,165,100,0,224,194,73,70,136,83,74,237,79,196,17,98,8,113,0,96,82,74,38,134,16,7,0,
    196,16,226,98,8,113,0,96,18,17,47,134,16,7,0,38,145,100,98,8,113,0,144,210,67,40,134,16,7,0,47,28,
    116,98,8,113,0,224,194,73,38,134,16,7,0,15,17,33,38,17,241,0,96,82,74,102,18,17,15,0,196,16,226,38,
    17,241,0,96,18,17,111,18,17,15,0,7,25,116,38,17,241,0,144,210,67,104,18,17,15,0,47,28,116,38,17,241,
    0,224,194,73,102,18,17,15,0,15,17,33,38,145,100,0,96,82,74,102,18,73,6,0,196,16,226,38,145,100,0,96,
    18,17,111,18,73,6,0,38,145,100,38,145,100,0,144,210,67,104,18,73,6,0,47,28,116,38,145,100,0,224,194,73,
    102,18,73,6,0,15,17,33,36,73,2,84,85,234,43,245,149,114,181,20,71,105,117,82,34,68,136,148,68,41,69,84,
    74,213,146,66,18,17,17,66,33,68,68,36,81,228,19,69,8,249,132,144,207,140,72,36,18,225,98,204,117,198,232,200,
    136,136,136,220,69,8,153,8,225,187,8,33,131,48,58,166,82,74,31,33,244,67,120,16,194,232,92,12,47,198,24,221,
    135,16,33,66,132,112,49,70,23,99,116,46,198,232,33,140,142,4,72,68,0,64,36,36,9,33,124,128,23,4,65,68,
    132,139,16,34,2,0,113,177,215,218,67,240,46,198,248,99,140,241,197,24,95,140,241,185,24,66,8,33,186,23,99,140,
    49,198,247,67,8,47,132,240,127,8,225,133,16,130,139,33,132,30,163,139,49,198,31,99,140,159,16,66,8,33,223,35,
    132,16,66,201,196,152,202,40,41,198,16,66,8,33,132,31,247,174,53,198,24,99,156,181,214,28,163,139,49,198,24,163,
    123,49,198,23,66,8,46,198,24,99,77,22,190,24,227,43,41,70,23,67,112,16,70,247,9,33,132,16,66,98,140,49,
    198,24,93,140,49,70,165,8,137,181,214,90,107,85,49,42,69,148,138,49,70,165,8,33,132,124,136,16,17,34,124,38,
    34,34,34,14,65,8,130,16,132,140,136,136,136,76,84,36,66,7,130,188,40,114,67,120,49,198,24,159,139,33,132,232,
    32,244,49,198,24,189,139,241,135,224,48,33,158,16,66,8,116,49,70,7,97,116,33,188,24,99,140,145,8,140,136,136,
    28,17,28,17,17,49,45,132,152,202,40,41,26,17,17,17,249,171,181,214,90,95,140,49,198,232,98,140,49,186,23,99,
    140,241,133,224,99,140,49,122,8,219,12,33,132,224,98,112,48,58,66,60,33,132,16,28,99,140,49,186,24,163,82,132,
    196,90,107,173,42,70,69,84,140,49,198,232,33,140,238,67,68,68,248,72,68,66,68,72,146,36,73,33,34,36,34,17,
    21,253,255,255,255,255,255,255,161,148,82,74,41,165,148,82,138,66,11,45,180,208,66,11,45,84,38,153,100,146,73,38,
    153,100,34,73,146,36,73,146,36,201,147,36,73,146,228,121,146,36,85,85,85,87,85,85,85,95,85,85,85,207,147,36,
    169,170,170,139,171,170,170,170,170,170,170,170,170,170,250,184,170,170,170,170,170,186,248,170,170,170,79,146,60,127,146,36,
    73,16,4,65,16,60,65,16,4,65,252,63,65,16,4,65,16,4,65,16,4,193,19,4,65,16,4,241,19,4,65,16,
    196,79,16,4,65,16,4,65,16,4,193,19,60,65,16,4,65,40,138,162,40,138,174,40,138,162,40,138,162,40,138,162,
    11,190,47,232,138,162,40,138,162,40,138,162,236,192,255,3,187,162,40,138,162,40,138,162,40,186,160,43,138,162,40,202,
    15,252,138,162,40,202,14,236,138,162,40,138,66,16,4,65,252,192,175,40,138,162,40,191,162,40,138,162,248,191,162,40,
    138,162,40,63,240,19,4,65,16,4,65,16,4,193,19,60,79,240,4,65,16,4,225,43,138,162,40,138,162,40,138,162,
    40,191,162,40,138,162,40,4,65,16,196,79,252,4,65,16,4,65,146,228,121,130,32,8,130,32,254,255,255,255,255,255,
    255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,113,28,199,113,28,199,113,28,199,113,220,11,219,178,108,67,207,
    11,219,182,172,67,239,255,255,227,56,142,227,56,78,220,223,196,17,71,254,38,142,184,239,200,254,142,16,244,17,33,226,
    11,66,136,115,191,18,66,8,33,164,126,231,8,33,226,75,10,33,172,212,74,173,212,74,173,212,74,173,212,84,235,173,
    53,57,17,102,69,153,249,66,120,49,190,148,82,74,233,67,196,148,82,74,253,232,98,124,33,58,226,106,173,213,17,242,
    67,8,33,132,152,115,157,51,18,18,115,174,115,198,24,211,73,49,122,41,165,148,49,238,90,99,140,49,198,31,99,252,
    49,198,24,163,143,209,83,25,95,140,49,190,16,124,8,33,4,255,9,33,132,144,24,99,244,16,38,83,107,117,181,214,
    23,227,139,241,133,16,94,140,47,198,56,107,157,46,66,6,163,139,181,214,90,191,139,144,195,232,98,173,181,214,15,81,
    140,209,67,8,135,16,78,74,151,106,173,183,214,154,184,140,49,198,31,227,15,33,188,24,227,139,49,198,24,99,252,16,
    49,165,148,82,74,253,232,106,173,181,214,234,8,249,82,8,33,132,56,49,70,69,84,140,49,198,156,235,156,49,214,152,
    115,157,51,70,46,165,148,82,202,24,99,252,49,198,24,127,140,49,198,24,163,143,49,122,42,99,172,181,86,87,107,173,
    33,132,240,98,140,47,198,56,107,173,117,186,8,145,65,48,186,88,107,173,181,214,239,34,132,30,194,232,98,173,181,214,
    90,63,68,49,198,232,33,132,112,8,33,156,148,210,1,0,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,
    5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,0,3,4,5,5,5,5,3,4,4,5,5,3,5,4,4,
    5,4,5,5,5,5,5,5,5,5,3,4,4,4,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,
    5,5,5,5,5,5,5,5,5,5,5,4,5,4,5,5,4,6,5,5,5,5,5,5,5,4,4,5,4,5,5,5,
    5,5,5,5,5,5,5,5,5,5,5,4,3,4,5,5,5,5,5,3,3,3,4,4,3,4,4,4,4,4,3,3,
    6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,3,6,6,6,3,6,6,
    6,6,3,6,6,3,5,5,5,5,5,5,5,5,5,6,5,6,5,5,5,5,5,5,5,5,5,5,5,5,5,5,
    5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,
    5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,
    12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,0,9,2,8,9,8,10,3,9,9,5,7,3,1,2,8,
    9,9,9,9,9,9,9,9,9,9,6,8,7,4,7,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,
    9,10,9,9,9,9,9,9,9,9,9,9,9,9,3,1,3,7,9,7,9,7,9,10,9,10,12,9,9,7,7,7,
    9,9,7,7,9,7,7,7,7,9,7,9,9,9,3,11,14,14,14,14,14,14,14,8,9,14,14,9,8,7,8,8,
    7,7,8,14,1,14,14,14,8,9,8,9,14,3,14,8,7,7,8,9,8,9,8,14,14,7,8,14,7,14,14,7,
    8,8,7,7,7,7,6,7,5,4,5,5,10,9,8,14,7,7,7,9,8,7,9,7,7,7,9,7,7,7,7,7,
    7,7,8,7,7,9,7,7,7,7,7,7,7,9,7,7,9,9,9,11,10,9,11,9,9,9,9,9,9,9,9,9,
    9,9,9,9,9,9,9,9,9,9,9,9,9,11,9,9,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,
    2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,0,3,10,3,3,3,2,9,3,3,5,4,2,7,3,3,
    3,3,3,3,3,3,3,3,3,3,4,2,4,5,4,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,
    3,2,3,3,3,3,3,3,3,3,3,3,3,3,9,2,9,3,3,3,3,3,3,1,3,3,1,3,3,3,3,3,
    1,1,3,3,3,3,3,3,3,1,3,3,3,3,9,2,0,0,0,0,0,0,0,0,0,0,0,0,6,7,6,0,
    7,7,0,0,7,0,0,0,6,0,6,0,0,6,0,6,7,7,0,0,6,0,0,0,0,7,0,0,0,0,0,7,
    2,2,0,7,0,7,3,3,4,4,5,5,2,2,1,0,3,3,3,1,2,3,2,3,3,3,3,3,3,3,3,3,
    3,3,2,3,3,1,3,3,3,3,3,3,3,1,3,3,3,3,3,1,2,3,1,3,3,3,3,3,3,3,3,3,
    3,3,3,3,3,3,3,3,3,3,3,3,3,1,3,3,0,0,0,0,60,0,0,0,120,0,0,0,180,0,0,0,
    240,0,0,0,44,1,0,0,104,1,0,0,164,1,0,0,224,1,0,0,28,2,0,0,88,2,0,0,148,2,0,0,
    208,2,0,0,12,3,0,0,72,3,0,0,132,3,0,0,192,3,0,0,252,3,0,0,56,4,0,0,116,4,0,0,
    176,4,0,0,236,4,0,0,40,5,0,0,100,5,0,0,160,5,0,0,220,5,0,0,24,6,0,0,84,6,0,0,
    144,6,0,0,204,6,0,0,8,7,0,0,68,7,0,0,255,255,255,255,128,7,0,0,155,7,0,0,163,7,0,0,
    203,7,0,0,248,7,0,0,32,8,0,0,82,8,0,0,91,8,0,0,127,8,0,0,163,8,0,0,188,8,0,0,
    82,8,0,0,223,8,0,0,228,8,0,0,236,8,0,0,12,9,0,0,57,9,0,0,93,9,0,0,138,9,0,0,
    183,9,0,0,228,9,0,0,17,10,0,0,62,10,0,0,107,10,0,0,152,10,0,0,197,10,0,0,215,10,0,0,
    247,10,0,0,19,11,0,0,35,11,0,0,70,11,0,0,115,11,0,0,160,11,0,0,205,11,0,0,250,11,0,0,
    39,12,0,0,84,12,0,0,129,12,0,0,174,12,0,0,219,12,0,0,8,13,0,0,53,13,0,0,98,13,0,0,
    143,13,0,0,188,13,0,0,233,13,0,0,22,14,0,0,67,14,0,0,112,14,0,0,162,14,0,0,207,14,0,0,
    252,14,0,0,41,15,0,0,86,15,0,0,131,15,0,0,176,15,0,0,221,15,0,0,10,16,0,0,55,16,0,0,
    91,16,0,0,136,16,0,0,172,16,0,0,223,8,0,0,187,16,0,0,199,16,0,0,241,16,0,0,30,17,0,0,
    65,17,0,0,110,17,0,0,145,17,0,0,190,17,0,0,240,17,0,0,29,18,0,0,69,18,0,0,117,18,0,0,
    162,18,0,0,198,18,0,0,233,18,0,0,12,19,0,0,47,19,0,0,92,19,0,0,137,19,0,0,172,19,0,0,
    207,19,0,0,252,19,0,0,31,20,0,0,66,20,0,0,101,20,0,0,136,20,0,0,181,20,0,0,216,20,0,0,
    252,20,0,0,23,21,0,0,59,21,0,0,74,21,0,0,129,21,0,0,199,21,0,0,13,22,0,0,83,22,0,0,
    125,22,0,0,167,22,0,0,209,22,0,0,9,23,0,0,41,23,0,0,68,23,0,0,124,23,0,0,180,23,0,0,
    216,23,0,0,248,23,0,0,20,24,0,0,44,24,0,0,68,24,0,0,110,24,0,0,152,24,0,0,200,24,0,0,
    28,25,0,0,34,25,0,0,118,25,0,0,202,25,0,0,30,26,0,0,78,26,0,0,132,26,0,0,180,26,0,0,
    234,26,0,0,62,27,0,0,80,27,0,0,164,27,0,0,212,27,0,0,254,27,0,0,40,28,0,0,88,28,0,0,
    142,28,0,0,190,28,0,0,244,28,0,0,36,29,0,0,120,29,0,0,204,29,0,0,225,29,0,0,17,30,0,0,
    101,30,0,0,143,30,0,0,185,30,0,0,101,30,0,0,13,31,0,0,61,31,0,0,109,31,0,0,130,31,0,0,
    130,31,0,0,109,31,0,0,172,31,0,0,202,31,0,0,237,31,0,0,6,32,0,0,26,32,0,0,51,32,0,0,
    76,32,0,0,126,32,0,0,171,32,0,0,211,32,0,0,39,33,0,0,74,33,0,0,116,33,0,0,151,33,0,0,
    196,33,0,0,236,33,0,0,15,34,0,0,60,34,0,0,101,20,0,0,95,34,0,0,130,34,0,0,175,34,0,0,
    210,34,0,0,245,34,0,0,24,35,0,0,12,19,0,0,59,35,0,0,94,35,0,0,129,35,0,0,169,35,0,0,
    204,35,0,0,239,35,0,0,28,36,0,0,63,36,0,0,98,36,0,0,133,36,0,0,168,36,0,0,203,36,0,0,
    238,36,0,0,17,37,0,0,62,37,0,0,97,37,0,0,132,37,0,0,177,37,0,0,222,37,0,0,11,38,0,0,
    66,38,0,0,84,12,0,0,116,38,0,0,171,38,0,0,216,38,0,0,5,39,0,0,50,39,0,0,98,13,0,0,
    95,39,0,0,188,13,0,0,140,39,0,0,22,14,0,0,185,39,0,0,230,39,0,0,67,14,0,0,250,11,0,0,
    252,14,0,0,136,20,0,0,19,40,0,0,205,11,0,0,64,40,0,0,109,40,0,0,154,40,0,0,199,40,0,0,
    244,40,0,0,33,41,0,0,88,41,0,0,133,41,0,0,194,11,0,0,194,0,0,0,76,2,0,0,210,4,0,0,
    74,5,0,0,178,6,0,0,125,10,0,0,147,11,0,0,84,0,0,0,91,0,0,0,98,0,0,0,104,0,0,0,
    110,0,0,0,198,2,0,0,44,3,0,0,220,2,0,0,237,2,0,0,249,4,0,0,23,5,0,0,115,6,0,0,
    188,11,0,0,5,0,0,0,19,0,0,0);

  begin with Image do begin
    Name := 'Fonts'; Path := Name+'.pas';
    Pool := 852; Procs := 21; Code := Procs;
    Multi := 1; Extra := 19;
    Globals := 14; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 55;
    Imports[2].Target := 36;
    Imports[3].Target := 56;
    Imports[4].Target := 35;
    Imports[5].Target := 67;
  end end;

procedure Run129(var PC: Integer; const D: TDirectContext);
  procedure Routine8;
  label B84;
  var v1: LongInt;
  begin
    case PC of
      84: goto B84;
    else D.Trap('invalid continuation') end;
  B84:
    D.Words[D.Global(3)] := 0;
    v1 := D.ExternalWord(D.Target(4),9);
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B91;
  var v1: LongInt;
  begin
    case PC of
      91: goto B91;
    else D.Trap('invalid continuation') end;
  B91:
    D.Words[D.Global(3)] := 0;
    v1 := D.ExternalWord(D.Target(6),3);
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B98;
  begin
    case PC of
      98: goto B98;
    else D.Trap('invalid continuation') end;
  B98:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 132;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B104;
  begin
    case PC of
      104: goto B104;
    else D.Trap('invalid continuation') end;
  B104:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B110, B127, B136, B144, B152, B160, B168, B176, B184, B193;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      110: goto B110;
      127: goto B127;
      136: goto B136;
      144: goto B144;
      152: goto B152;
      160: goto B160;
      168: goto B168;
      176: goto B176;
      184: goto B184;
      193: goto B193;
    else D.Trap('invalid continuation') end;
  B110:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 127;
    D.Invoke(D.Target(6),5);
    Exit;
  B127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    D.ResultWord(256);
    PC := 136;
    D.Invoke(D.Target(6),5);
    Exit;
  B136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 144;
    D.Invoke(D.Target(6),5);
    Exit;
  B144:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+17);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 152;
    D.Invoke(D.Target(6),5);
    Exit;
  B152:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (13));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 160;
    D.Invoke(D.Target(6),5);
    Exit;
  B160:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 168;
    D.Invoke(D.Target(6),5);
    Exit;
  B168:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (14));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 176;
    D.Invoke(D.Target(6),5);
    Exit;
  B176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (15));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 184;
    D.Invoke(D.Target(6),5);
    Exit;
  B184:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(19);
    PC := 193;
    D.Invoke(D.Target(6),5);
    Exit;
  B193:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B194, B206, B209, B211, B212, B213, B220, B227, B230, B232, B233, B234, B240, B244, B246, B252, B253, B254, B263, B269, B270, B271, B326, B334, B340, B341, B342, B343, B351, B359, B365, B366, B367, B368, B376, B382, B405, B411, B412, B413, B414, B421, B423, B431, B437, B438, B439, B440, B448, B454, B455, B456, B457, B465, B471, B472, B473, B474, B482, B488, B489, B490, B491, B500, B506, B507, B508, B509, B517, B525, B534, B543, B554, B576, B583;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      194: goto B194;
      206: goto B206;
      209: goto B209;
      211: goto B211;
      212: goto B212;
      213: goto B213;
      220: goto B220;
      227: goto B227;
      230: goto B230;
      232: goto B232;
      233: goto B233;
      234: goto B234;
      240: goto B240;
      244: goto B244;
      246: goto B246;
      252: goto B252;
      253: goto B253;
      254: goto B254;
      263: goto B263;
      269: goto B269;
      270: goto B270;
      271: goto B271;
      326: goto B326;
      334: goto B334;
      340: goto B340;
      341: goto B341;
      342: goto B342;
      343: goto B343;
      351: goto B351;
      359: goto B359;
      365: goto B365;
      366: goto B366;
      367: goto B367;
      368: goto B368;
      376: goto B376;
      382: goto B382;
      405: goto B405;
      411: goto B411;
      412: goto B412;
      413: goto B413;
      414: goto B414;
      421: goto B421;
      423: goto B423;
      431: goto B431;
      437: goto B437;
      438: goto B438;
      439: goto B439;
      440: goto B440;
      448: goto B448;
      454: goto B454;
      455: goto B455;
      456: goto B456;
      457: goto B457;
      465: goto B465;
      471: goto B471;
      472: goto B472;
      473: goto B473;
      474: goto B474;
      482: goto B482;
      488: goto B488;
      489: goto B489;
      490: goto B490;
      491: goto B491;
      500: goto B500;
      506: goto B506;
      507: goto B507;
      508: goto B508;
      509: goto B509;
      517: goto B517;
      525: goto B525;
      534: goto B534;
      543: goto B543;
      554: goto B554;
      576: goto B576;
      583: goto B583;
    else D.Trap('invalid continuation') end;
  B194:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2 < 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(209); goto B209 end end else begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 1);
    D.ResultWord(v2);
    begin D.Step(209); goto B209 end;
  B209:
    v1 := D.Argument();
    if v1=0 then begin D.Step(213); goto B213 end else begin D.Step(211); goto B211 end;
  B211:
    PC := 212;
    D.Enter(10,D.Frame^);
    Exit;
  B212:
    D.ReturnFrame();
    Exit;
  B213:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 256);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(230); goto B230 end end else begin D.Step(220); goto B220 end;
  B220:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 256);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(230); goto B230 end end else begin D.Step(227); goto B227 end;
  B227:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Argument();
    if v1=0 then begin D.Step(234); goto B234 end else begin D.Step(232); goto B232 end;
  B232:
    PC := 233;
    D.Enter(10,D.Frame^);
    Exit;
  B233:
    D.ReturnFrame();
    Exit;
  B234:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 32);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(244); goto B244 end end else begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 32);
    D.ResultWord(v2);
    begin D.Step(244); goto B244 end;
  B244:
    v1 := D.Argument();
    if v1=0 then begin D.Step(254); goto B254 end else begin D.Step(246); goto B246 end;
  B246:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (4);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(254); goto B254 end else begin D.Step(252); goto B252 end;
  B252:
    PC := 253;
    D.Enter(10,D.Frame^);
    Exit;
  B253:
    D.ReturnFrame();
    Exit;
  B254:
    D.Words[D.Global(3)] := 1;
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 263;
    D.Invoke(D.Target(6),4);
    Exit;
  B263:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(271); goto B271 end else begin D.Step(269); goto B269 end;
  B269:
    PC := 270;
    D.Enter(9,D.Frame^);
    Exit;
  B270:
    D.ReturnFrame();
    Exit;
  B271:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v8)+7)] := 0;
    v9 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v9)+6)] := 0;
    v10 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v10)+8)] := 0;
    v11 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v11)+2)] := 2147483520;
    v12 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v12)+18)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v13)+12)] := 2147483520;
    v14 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v14)+16)] := 2147483520;
    v15 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v15)+13)] := 2147483520;
    v16 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v16)+17)] := 2147483520;
    v17 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v17)+15)] := 2147483520;
    v18 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v18)+14)] := 2147483520;
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := v19 and (1);
    if v20=0 then begin D.Step(376); goto B376 end else begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 334;
    D.Invoke(D.Target(6),4);
    Exit;
  B334:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(343); goto B343 end else begin D.Step(340); goto B340 end;
  B340:
    PC := 341;
    D.Enter(9,D.Frame^);
    Exit;
  B341:
    PC := 342;
    D.Enter(12,D.Frame^);
    Exit;
  B342:
    D.ReturnFrame();
    Exit;
  B343:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 351;
    D.Invoke(D.Target(2),5);
    Exit;
  B351:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (13));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 359;
    D.Invoke(D.Target(6),4);
    Exit;
  B359:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(368); goto B368 end else begin D.Step(365); goto B365 end;
  B365:
    PC := 366;
    D.Enter(9,D.Frame^);
    Exit;
  B366:
    PC := 367;
    D.Enter(12,D.Frame^);
    Exit;
  B367:
    D.ReturnFrame();
    Exit;
  B368:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 376;
    D.Invoke(D.Target(2),5);
    Exit;
  B376:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (4);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(423); goto B423 end else begin D.Step(382); goto B382 end;
  B382:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+31);
    v4 := SarLongInt(v3,5 and 31);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    v11 := LongInt(Int64(v6) * (v10));
    D.Words[D.Check(Int64(v1)+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := LongInt(Int64(v12) + (2));
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    D.ResultWord(v13);
    D.ResultWord(v15);
    PC := 405;
    D.Invoke(D.Target(6),4);
    Exit;
  B405:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(414); goto B414 end else begin D.Step(411); goto B411 end;
  B411:
    PC := 412;
    D.Enter(9,D.Frame^);
    Exit;
  B412:
    PC := 413;
    D.Enter(12,D.Frame^);
    Exit;
  B413:
    D.ReturnFrame();
    Exit;
  B414:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 421;
    D.Invoke(D.Target(2),3);
    Exit;
  B421:
    begin D.Step(554); goto B554 end;
  B423:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (14));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 431;
    D.Invoke(D.Target(6),4);
    Exit;
  B431:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(440); goto B440 end else begin D.Step(437); goto B437 end;
  B437:
    PC := 438;
    D.Enter(9,D.Frame^);
    Exit;
  B438:
    PC := 439;
    D.Enter(12,D.Frame^);
    Exit;
  B439:
    D.ReturnFrame();
    Exit;
  B440:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (15));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 448;
    D.Invoke(D.Target(6),4);
    Exit;
  B448:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(457); goto B457 end else begin D.Step(454); goto B454 end;
  B454:
    PC := 455;
    D.Enter(9,D.Frame^);
    Exit;
  B455:
    PC := 456;
    D.Enter(12,D.Frame^);
    Exit;
  B456:
    D.ReturnFrame();
    Exit;
  B457:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 465;
    D.Invoke(D.Target(6),4);
    Exit;
  B465:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(474); goto B474 end else begin D.Step(471); goto B471 end;
  B471:
    PC := 472;
    D.Enter(9,D.Frame^);
    Exit;
  B472:
    PC := 473;
    D.Enter(12,D.Frame^);
    Exit;
  B473:
    D.ReturnFrame();
    Exit;
  B474:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+17);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 482;
    D.Invoke(D.Target(6),4);
    Exit;
  B482:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(491); goto B491 end else begin D.Step(488); goto B488 end;
  B488:
    PC := 489;
    D.Enter(9,D.Frame^);
    Exit;
  B489:
    PC := 490;
    D.Enter(12,D.Frame^);
    Exit;
  B490:
    D.ReturnFrame();
    Exit;
  B491:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    D.ResultWord(256);
    PC := 500;
    D.Invoke(D.Target(6),4);
    Exit;
  B500:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(509); goto B509 end else begin D.Step(506); goto B506 end;
  B506:
    PC := 507;
    D.Enter(9,D.Frame^);
    Exit;
  B507:
    PC := 508;
    D.Enter(12,D.Frame^);
    Exit;
  B508:
    D.ReturnFrame();
    Exit;
  B509:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 517;
    D.Invoke(D.Target(2),5);
    Exit;
  B517:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 525;
    D.Invoke(D.Target(2),5);
    Exit;
  B525:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 534;
    D.Invoke(D.Target(2),5);
    Exit;
  B534:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 543;
    D.Invoke(D.Target(2),5);
    Exit;
  B543:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 554;
    D.Invoke(D.Target(2),6);
    Exit;
  B554:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v7)+4)] := 1953394534;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := 1 and (v9);
    if v10=0 then begin D.Step(583); goto B583 end else begin D.Step(576); goto B576 end;
  B576:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(Int64(v1)+9)] := v3;
    D.ReturnFrame();
    Exit;
  B583:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B588, B597, B603, B613, B615, B619, B629, B637, B645, B653, B659, B667, B675, B683, B691, B700, B709;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      588: goto B588;
      597: goto B597;
      603: goto B603;
      613: goto B613;
      615: goto B615;
      619: goto B619;
      629: goto B629;
      637: goto B637;
      645: goto B645;
      653: goto B653;
      659: goto B659;
      667: goto B667;
      675: goto B675;
      683: goto B683;
      691: goto B691;
      700: goto B700;
      709: goto B709;
    else D.Trap('invalid continuation') end;
  B588:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(613); goto B613 end end else begin D.Step(597); goto B597 end;
  B597:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(613); goto B613 end end else begin D.Step(603); goto B603 end;
  B603:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 <> 1953394534);
    D.ResultWord(v4);
    begin D.Step(613); goto B613 end;
  B613:
    v1 := D.Argument();
    if v1=0 then begin D.Step(619); goto B619 end else begin D.Step(615); goto B615 end;
  B615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B619:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := 1 and (v4);
    if v5=0 then begin D.Step(645); goto B645 end else begin D.Step(629); goto B629 end;
  B629:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 637;
    D.Invoke(D.Target(6),5);
    Exit;
  B637:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (13));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 645;
    D.Invoke(D.Target(6),5);
    Exit;
  B645:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 653;
    D.Invoke(D.Target(6),5);
    Exit;
  B653:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := 4 and (v2);
    if v3=0 then begin D.Step(700); goto B700 end else begin D.Step(659); goto B659 end;
  B659:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (15));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 667;
    D.Invoke(D.Target(6),5);
    Exit;
  B667:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (14));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 675;
    D.Invoke(D.Target(6),5);
    Exit;
  B675:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 683;
    D.Invoke(D.Target(6),5);
    Exit;
  B683:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+17);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 691;
    D.Invoke(D.Target(6),5);
    Exit;
  B691:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    D.ResultWord(256);
    PC := 700;
    D.Invoke(D.Target(6),5);
    Exit;
  B700:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 709;
    D.Invoke(D.Target(6),5);
    Exit;
  B709:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B710, B713, B719, B725, B731;
  var v1, v2: LongInt;
  begin
    case PC of
      710: goto B710;
      713: goto B713;
      719: goto B719;
      725: goto B725;
      731: goto B731;
    else D.Trap('invalid continuation') end;
  B710:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 713;
    D.Enter(2,D.Frame^);
    Exit;
  B713:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 719;
    D.Invoke(D.Target(4),3);
    Exit;
  B719:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 725;
    D.Invoke(D.Target(4),3);
    Exit;
  B725:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 731;
    D.Invoke(D.Target(4),61);
    Exit;
  B731:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B732, B741, B747, B748;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      732: goto B732;
      741: goto B741;
      747: goto B747;
      748: goto B748;
    else D.Trap('invalid continuation') end;
  B732:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 741;
    D.Invoke(D.Target(4),30);
    Exit;
  B741:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(748); goto B748 end else begin D.Step(747); goto B747 end;
  B747:
    PC := 748;
    D.Enter(8,D.Frame^);
    Exit;
  B748:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B749, B755, B761, B762, B763, B770, B780, B785, B790, B803, B809, B810, B811;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      749: goto B749;
      755: goto B755;
      761: goto B761;
      762: goto B762;
      763: goto B763;
      770: goto B770;
      780: goto B780;
      785: goto B785;
      790: goto B790;
      803: goto B803;
      809: goto B809;
      810: goto B810;
      811: goto B811;
    else D.Trap('invalid continuation') end;
  B749:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 755;
    D.Invoke(D.Target(6),4);
    Exit;
  B755:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(763); goto B763 end else begin D.Step(761); goto B761 end;
  B761:
    PC := 762;
    D.Enter(9,D.Frame^);
    Exit;
  B762:
    D.ReturnFrame();
    Exit;
  B763:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 770;
    D.Invoke(D.Target(2),4);
    Exit;
  B770:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 780;
    D.Invoke(D.Target(4),32);
    Exit;
  B780:
    v1 := D.ExternalWord(D.Target(4),8);
    if v1=0 then begin D.Step(803); goto B803 end else begin D.Step(785); goto B785 end;
  B785:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (3);
    if v2=0 then begin D.Step(803); goto B803 end else begin D.Step(790); goto B790 end;
  B790:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Check(D.Frame^+4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := v5 and (3);
    v7 := LongInt(Int64(4) - (v6));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 803;
    D.Invoke(D.Target(4),30);
    Exit;
  B803:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(811); goto B811 end else begin D.Step(809); goto B809 end;
  B809:
    PC := 810;
    D.Enter(8,D.Frame^);
    Exit;
  B810:
    D.ReturnFrame();
    Exit;
  B811:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B812, B824, B830, B835, B852, B860, B861, B862, B868, B874, B875, B876, B885, B892, B898, B899, B900, B960, B964, B965, B974, B975, B976, B980, B984, B985, B987, B991, B992, B996, B1000, B1001, B1005, B1009, B1010, B1014, B1018, B1019, B1023, B1027, B1028, B1032, B1036, B1037, B1041, B1045, B1046, B1050, B1054, B1055, B1071, B1081, B1085, B1086, B1096, B1100, B1101, B1111, B1115, B1116, B1126, B1130, B1131, B1147, B1151, B1154, B1155, B1168, B1172, B1173, B1179, B1189, B1193, B1194, B1204, B1208, B1209, B1215, B1223, B1227, B1233;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      812: goto B812;
      824: goto B824;
      830: goto B830;
      835: goto B835;
      852: goto B852;
      860: goto B860;
      861: goto B861;
      862: goto B862;
      868: goto B868;
      874: goto B874;
      875: goto B875;
      876: goto B876;
      885: goto B885;
      892: goto B892;
      898: goto B898;
      899: goto B899;
      900: goto B900;
      960: goto B960;
      964: goto B964;
      965: goto B965;
      974: goto B974;
      975: goto B975;
      976: goto B976;
      980: goto B980;
      984: goto B984;
      985: goto B985;
      987: goto B987;
      991: goto B991;
      992: goto B992;
      996: goto B996;
      1000: goto B1000;
      1001: goto B1001;
      1005: goto B1005;
      1009: goto B1009;
      1010: goto B1010;
      1014: goto B1014;
      1018: goto B1018;
      1019: goto B1019;
      1023: goto B1023;
      1027: goto B1027;
      1028: goto B1028;
      1032: goto B1032;
      1036: goto B1036;
      1037: goto B1037;
      1041: goto B1041;
      1045: goto B1045;
      1046: goto B1046;
      1050: goto B1050;
      1054: goto B1054;
      1055: goto B1055;
      1071: goto B1071;
      1081: goto B1081;
      1085: goto B1085;
      1086: goto B1086;
      1096: goto B1096;
      1100: goto B1100;
      1101: goto B1101;
      1111: goto B1111;
      1115: goto B1115;
      1116: goto B1116;
      1126: goto B1126;
      1130: goto B1130;
      1131: goto B1131;
      1147: goto B1147;
      1151: goto B1151;
      1154: goto B1154;
      1155: goto B1155;
      1168: goto B1168;
      1172: goto B1172;
      1173: goto B1173;
      1179: goto B1179;
      1189: goto B1189;
      1193: goto B1193;
      1194: goto B1194;
      1204: goto B1204;
      1208: goto B1208;
      1209: goto B1209;
      1215: goto B1215;
      1223: goto B1223;
      1227: goto B1227;
      1233: goto B1233;
    else D.Trap('invalid continuation') end;
  B812:
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Pool()+2;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 824;
    D.Invoke(D.Target(4),62);
    Exit;
  B824:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(835); goto B835 end else begin D.Step(830); goto B830 end;
  B830:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(835); goto B835 end;
  B835:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Pool()+3;
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 852;
    D.Invoke(D.Target(4),63);
    Exit;
  B852:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(862); goto B862 end else begin D.Step(860); goto B860 end;
  B860:
    PC := 861;
    D.Enter(8,D.Frame^);
    Exit;
  B861:
    D.ReturnFrame();
    Exit;
  B862:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 868;
    D.Invoke(D.Target(4),61);
    Exit;
  B868:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(876); goto B876 end else begin D.Step(874); goto B874 end;
  B874:
    PC := 875;
    D.Enter(8,D.Frame^);
    Exit;
  B875:
    D.ReturnFrame();
    Exit;
  B876:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 885;
    D.Invoke(D.Target(4),28);
    Exit;
  B885:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 892;
    D.Invoke(D.Target(6),4);
    Exit;
  B892:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(900); goto B900 end else begin D.Step(898); goto B898 end;
  B898:
    PC := 899;
    D.Enter(9,D.Frame^);
    Exit;
  B899:
    D.ReturnFrame();
    Exit;
  B900:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+7)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+6)] := 0;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+8)] := 0;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+2)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+18)] := 2147483520;
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+12)] := 2147483520;
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v12)+16)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v13)+13)] := 2147483520;
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v14)+17)] := 2147483520;
    v15 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v15)+15)] := 2147483520;
    v16 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v16)+14)] := 2147483520;
    v17 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v17)+4)] := 1953394534;
    v18 := D.Check(D.Frame^+4);
    D.ResultWord(v18);
    PC := 960;
    D.Enter(15,D.Frame^);
    Exit;
  B960:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(965); goto B965 end else begin D.Step(964); goto B964 end;
  B964:
    D.ReturnFrame();
    Exit;
  B965:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 1414418246);
    if v2=0 then begin D.Step(976); goto B976 end else begin D.Step(974); goto B974 end;
  B974:
    PC := 975;
    D.Enter(11,D.Frame^);
    Exit;
  B975:
    D.ReturnFrame();
    Exit;
  B976:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 980;
    D.Enter(15,D.Frame^);
    Exit;
  B980:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(985); goto B985 end else begin D.Step(984); goto B984 end;
  B984:
    D.ReturnFrame();
    Exit;
  B985:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 987;
    D.Enter(15,D.Frame^);
    Exit;
  B987:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(992); goto B992 end else begin D.Step(991); goto B991 end;
  B991:
    D.ReturnFrame();
    Exit;
  B992:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 996;
    D.Enter(15,D.Frame^);
    Exit;
  B996:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1001); goto B1001 end else begin D.Step(1000); goto B1000 end;
  B1000:
    D.ReturnFrame();
    Exit;
  B1001:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (10));
    D.ResultWord(v2);
    PC := 1005;
    D.Enter(15,D.Frame^);
    Exit;
  B1005:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1010); goto B1010 end else begin D.Step(1009); goto B1009 end;
  B1009:
    D.ReturnFrame();
    Exit;
  B1010:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    PC := 1014;
    D.Enter(15,D.Frame^);
    Exit;
  B1014:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1019); goto B1019 end else begin D.Step(1018); goto B1018 end;
  B1018:
    D.ReturnFrame();
    Exit;
  B1019:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 1023;
    D.Enter(15,D.Frame^);
    Exit;
  B1023:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1028); goto B1028 end else begin D.Step(1027); goto B1027 end;
  B1027:
    D.ReturnFrame();
    Exit;
  B1028:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 1032;
    D.Enter(15,D.Frame^);
    Exit;
  B1032:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1037); goto B1037 end else begin D.Step(1036); goto B1036 end;
  B1036:
    D.ReturnFrame();
    Exit;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 1041;
    D.Enter(15,D.Frame^);
    Exit;
  B1041:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1046); goto B1046 end else begin D.Step(1045); goto B1045 end;
  B1045:
    D.ReturnFrame();
    Exit;
  B1046:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 1050;
    D.Enter(15,D.Frame^);
    Exit;
  B1050:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1055); goto B1055 end else begin D.Step(1054); goto B1054 end;
  B1054:
    D.ReturnFrame();
    Exit;
  B1055:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := v9 and (4);
    if v10=0 then begin D.Step(1155); goto B1155 end else begin D.Step(1071); goto B1071 end;
  B1071:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(64);
    D.ResultWord(0);
    PC := 1081;
    D.Enter(16,D.Frame^);
    Exit;
  B1081:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1086); goto B1086 end else begin D.Step(1085); goto B1085 end;
  B1085:
    D.ReturnFrame();
    Exit;
  B1086:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(64);
    D.ResultWord(0);
    PC := 1096;
    D.Enter(16,D.Frame^);
    Exit;
  B1096:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1101); goto B1101 end else begin D.Step(1100); goto B1100 end;
  B1100:
    D.ReturnFrame();
    Exit;
  B1101:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(64);
    D.ResultWord(0);
    PC := 1111;
    D.Enter(16,D.Frame^);
    Exit;
  B1111:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1116); goto B1116 end else begin D.Step(1115); goto B1115 end;
  B1115:
    D.ReturnFrame();
    Exit;
  B1116:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+17);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(64);
    D.ResultWord(0);
    PC := 1126;
    D.Enter(16,D.Frame^);
    Exit;
  B1126:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1131); goto B1131 end else begin D.Step(1130); goto B1130 end;
  B1130:
    D.ReturnFrame();
    Exit;
  B1131:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+18);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(256);
    D.ResultWord(v7);
    PC := 1147;
    D.Enter(16,D.Frame^);
    Exit;
  B1147:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1155); goto B1155 end else begin D.Step(1151); goto B1151 end;
  B1151:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1154;
    D.Enter(13,v1);
    Exit;
  B1154:
    D.ReturnFrame();
    Exit;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 1168;
    D.Enter(16,D.Frame^);
    Exit;
  B1168:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1173); goto B1173 end else begin D.Step(1172); goto B1172 end;
  B1172:
    D.ReturnFrame();
    Exit;
  B1173:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(1209); goto B1209 end else begin D.Step(1179); goto B1179 end;
  B1179:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(64);
    D.ResultWord(0);
    PC := 1189;
    D.Enter(16,D.Frame^);
    Exit;
  B1189:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1194); goto B1194 end else begin D.Step(1193); goto B1193 end;
  B1193:
    D.ReturnFrame();
    Exit;
  B1194:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(64);
    D.ResultWord(0);
    PC := 1204;
    D.Enter(16,D.Frame^);
    Exit;
  B1204:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1209); goto B1209 end else begin D.Step(1208); goto B1208 end;
  B1208:
    D.ReturnFrame();
    Exit;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := 1 and (v2);
    if v3=0 then begin D.Step(1223); goto B1223 end else begin D.Step(1215); goto B1215 end;
  B1215:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(Int64(v1)+9)] := v3;
    begin D.Step(1227); goto B1227 end;
  B1223:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(1227); goto B1227 end;
  B1227:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 1233;
    D.Invoke(D.Target(4),3);
    Exit;
  B1233:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1234, B1267, B1271, B1272;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1234: goto B1234;
      1267: goto B1267;
      1271: goto B1271;
      1272: goto B1272;
    else D.Trap('invalid continuation') end;
  B1234:
    D.Reserve(6);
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
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Global(3)] := 1;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := 2147483520;
    v9 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(D.Frame^+9)] := v11;
    PC := 1267;
    D.Enter(14,D.Frame^);
    Exit;
  B1267:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1272); goto B1272 end else begin D.Step(1271); goto B1271 end;
  B1271:
    PC := 1272;
    D.Enter(13,D.Frame^);
    Exit;
  B1272:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1273, B1289, B1294, B1295, B1296, B1302;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1273: goto B1273;
      1289: goto B1289;
      1294: goto B1294;
      1295: goto B1295;
      1296: goto B1296;
      1302: goto B1302;
    else D.Trap('invalid continuation') end;
  B1273:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 1289;
    D.Invoke(D.Target(4),35);
    Exit;
  B1289:
    v1 := D.ExternalWord(D.Target(4),8);
    if v1=0 then begin D.Step(1295); goto B1295 end else begin D.Step(1294); goto B1294 end;
  B1294:
    D.ReturnFrame();
    Exit;
  B1295:
    PC := 1296;
    D.Enter(8,D.Frame^);
    Exit;
  B1296:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 1302;
    D.Invoke(D.Target(4),4);
    Exit;
  B1302:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1303, B1316, B1323, B1328, B1340, B1345, B1346, B1347, B1353;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1303: goto B1303;
      1316: goto B1316;
      1323: goto B1323;
      1328: goto B1328;
      1340: goto B1340;
      1345: goto B1345;
      1346: goto B1346;
      1347: goto B1347;
      1353: goto B1353;
    else D.Trap('invalid continuation') end;
  B1303:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1316;
    D.Invoke(D.Target(4),33);
    Exit;
  B1316:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(4),8);
    if v1=0 then begin D.Step(1340); goto B1340 end else begin D.Step(1323); goto B1323 end;
  B1323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (3);
    if v2=0 then begin D.Step(1340); goto B1340 end else begin D.Step(1328); goto B1328 end;
  B1328:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (3);
    v6 := LongInt(Int64(4) - (v5));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1340;
    D.Invoke(D.Target(4),31);
    Exit;
  B1340:
    v1 := D.ExternalWord(D.Target(4),8);
    if v1=0 then begin D.Step(1346); goto B1346 end else begin D.Step(1345); goto B1345 end;
  B1345:
    D.ReturnFrame();
    Exit;
  B1346:
    PC := 1347;
    D.Enter(8,D.Frame^);
    Exit;
  B1347:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 1353;
    D.Invoke(D.Target(4),4);
    Exit;
  B1353:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1354, B1370, B1379, B1381, B1382, B1383, B1396, B1402, B1419, B1421, B1427, B1428, B1429, B1437, B1488, B1494, B1495, B1511, B1517, B1521, B1522, B1528, B1532, B1533, B1540, B1544, B1545, B1552, B1556, B1557, B1568, B1572, B1573, B1582, B1586, B1587, B1593, B1599, B1603, B1604, B1610, B1614, B1615, B1621, B1625, B1631, B1632, B1637, B1638, B1643, B1649, B1650;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1354: goto B1354;
      1370: goto B1370;
      1379: goto B1379;
      1381: goto B1381;
      1382: goto B1382;
      1383: goto B1383;
      1396: goto B1396;
      1402: goto B1402;
      1419: goto B1419;
      1421: goto B1421;
      1427: goto B1427;
      1428: goto B1428;
      1429: goto B1429;
      1437: goto B1437;
      1488: goto B1488;
      1494: goto B1494;
      1495: goto B1495;
      1511: goto B1511;
      1517: goto B1517;
      1521: goto B1521;
      1522: goto B1522;
      1528: goto B1528;
      1532: goto B1532;
      1533: goto B1533;
      1540: goto B1540;
      1544: goto B1544;
      1545: goto B1545;
      1552: goto B1552;
      1556: goto B1556;
      1557: goto B1557;
      1568: goto B1568;
      1572: goto B1572;
      1573: goto B1573;
      1582: goto B1582;
      1586: goto B1586;
      1587: goto B1587;
      1593: goto B1593;
      1599: goto B1599;
      1603: goto B1603;
      1604: goto B1604;
      1610: goto B1610;
      1614: goto B1614;
      1615: goto B1615;
      1621: goto B1621;
      1625: goto B1625;
      1631: goto B1631;
      1632: goto B1632;
      1637: goto B1637;
      1638: goto B1638;
      1643: goto B1643;
      1649: goto B1649;
      1650: goto B1650;
    else D.Trap('invalid continuation') end;
  B1354:
    D.Reserve(7);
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
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v8 = 2147483520);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(1379); goto B1379 end end else begin D.Step(1370); goto B1370 end;
  B1370:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 1953394534);
    D.ResultWord(v3);
    begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1383); goto B1383 end else begin D.Step(1381); goto B1381 end;
  B1381:
    PC := 1382;
    D.Enter(11,D.Frame^);
    Exit;
  B1382:
    D.ReturnFrame();
    Exit;
  B1383:
    D.Words[D.Global(3)] := 1;
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+4;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 1396;
    D.Invoke(D.Target(4),1);
    Exit;
  B1396:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1421); goto B1421 end else begin D.Step(1402); goto B1402 end;
  B1402:
    v1 := D.Check(D.Frame^+7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+5;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v7);
    PC := 1419;
    D.Invoke(D.Target(4),2);
    Exit;
  B1419:
    D.Release(1);
    begin D.Step(1421); goto B1421 end;
  B1421:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1429); goto B1429 end else begin D.Step(1427); goto B1427 end;
  B1427:
    PC := 1428;
    D.Enter(8,D.Frame^);
    Exit;
  B1428:
    D.ReturnFrame();
    Exit;
  B1429:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 1437;
    D.Invoke(D.Target(4),28);
    Exit;
  B1437:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(10);
    D.Words[D.Check(Int64(v2)+0)] := 1414418246;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v2)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v2)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    D.Words[D.Check(Int64(v2)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+11)];
    D.Words[D.Check(Int64(v2)+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    D.Words[D.Check(Int64(v2)+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    D.Words[D.Check(Int64(v2)+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Words[D.Check(Int64(v17)+6)];
    D.Words[D.Check(Int64(v2)+8)] := v18;
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(Int64(v19)+9)];
    D.Words[D.Check(Int64(v2)+9)] := v20;
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 1488;
    D.Enter(17,D.Frame^);
    Exit;
  B1488:
    D.Release(10);
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1495); goto B1495 end else begin D.Step(1494); goto B1494 end;
  B1494:
    D.ReturnFrame();
    Exit;
  B1495:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := v9 and (4);
    if v10=0 then begin D.Step(1573); goto B1573 end else begin D.Step(1511); goto B1511 end;
  B1511:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1517;
    D.Enter(18,D.Frame^);
    Exit;
  B1517:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1522); goto B1522 end else begin D.Step(1521); goto B1521 end;
  B1521:
    D.ReturnFrame();
    Exit;
  B1522:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1528;
    D.Enter(18,D.Frame^);
    Exit;
  B1528:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1533); goto B1533 end else begin D.Step(1532); goto B1532 end;
  B1532:
    D.ReturnFrame();
    Exit;
  B1533:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1540;
    D.Enter(18,D.Frame^);
    Exit;
  B1540:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1545); goto B1545 end else begin D.Step(1544); goto B1544 end;
  B1544:
    D.ReturnFrame();
    Exit;
  B1545:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1552;
    D.Enter(18,D.Frame^);
    Exit;
  B1552:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1557); goto B1557 end else begin D.Step(1556); goto B1556 end;
  B1556:
    D.ReturnFrame();
    Exit;
  B1557:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1568;
    D.Enter(18,D.Frame^);
    Exit;
  B1568:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1573); goto B1573 end else begin D.Step(1572); goto B1572 end;
  B1572:
    D.ReturnFrame();
    Exit;
  B1573:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 1582;
    D.Enter(18,D.Frame^);
    Exit;
  B1582:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1587); goto B1587 end else begin D.Step(1586); goto B1586 end;
  B1586:
    D.ReturnFrame();
    Exit;
  B1587:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(1615); goto B1615 end else begin D.Step(1593); goto B1593 end;
  B1593:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1599;
    D.Enter(18,D.Frame^);
    Exit;
  B1599:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1604); goto B1604 end else begin D.Step(1603); goto B1603 end;
  B1603:
    D.ReturnFrame();
    Exit;
  B1604:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1610;
    D.Enter(18,D.Frame^);
    Exit;
  B1610:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1615); goto B1615 end else begin D.Step(1614); goto B1614 end;
  B1614:
    D.ReturnFrame();
    Exit;
  B1615:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    PC := 1621;
    D.Invoke(D.Target(4),17);
    Exit;
  B1621:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1625;
    D.Invoke(D.Target(4),20);
    Exit;
  B1625:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1638); goto B1638 end else begin D.Step(1631); goto B1631 end;
  B1631:
    PC := 1632;
    D.Enter(8,D.Frame^);
    Exit;
  B1632:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 1637;
    D.Invoke(D.Target(4),3);
    Exit;
  B1637:
    D.ReturnFrame();
    Exit;
  B1638:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 1643;
    D.Invoke(D.Target(4),3);
    Exit;
  B1643:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1650); goto B1650 end else begin D.Step(1649); goto B1649 end;
  B1649:
    PC := 1650;
    D.Enter(8,D.Frame^);
    Exit;
  B1650:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1651, B1662, B1672, B1682, B1692, B1702, B1713;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1651: goto B1651;
      1662: goto B1662;
      1672: goto B1672;
      1682: goto B1682;
      1692: goto B1692;
      1702: goto B1702;
      1713: goto B1713;
    else D.Trap('invalid continuation') end;
  B1651:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+18);
    D.ResultWord(v3);
    D.ResultWord(256);
    PC := 1662;
    D.Invoke(D.Target(6),5);
    Exit;
  B1662:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (15));
    D.ResultWord(v3);
    D.ResultWord(64);
    PC := 1672;
    D.Invoke(D.Target(6),5);
    Exit;
  B1672:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+17);
    D.ResultWord(v3);
    D.ResultWord(64);
    PC := 1682;
    D.Invoke(D.Target(6),5);
    Exit;
  B1682:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    D.ResultWord(64);
    PC := 1692;
    D.Invoke(D.Target(6),5);
    Exit;
  B1692:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (14));
    D.ResultWord(v3);
    D.ResultWord(64);
    PC := 1702;
    D.Invoke(D.Target(6),5);
    Exit;
  B1702:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (13));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1713;
    D.Invoke(D.Target(6),6);
    Exit;
  B1713:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1714, B1735, B1744, B1746, B1747, B1748, B1757, B1758, B1766, B1772, B1774, B1775, B1776, B1823, B1829, B1830, B1832, B1833, B1842, B1848, B1849, B1851, B1852, B1861, B1867, B1868, B1870, B1871, B1880, B1886, B1887, B1889, B1890, B1899, B1905, B1906, B1908, B1909, B1920, B1926, B1927, B1929, B1930, B1939, B1949, B1958, B1968, B1973, B1985, B2010, B2033, B2050, B2055, B2061, B2088, B2092, B2118, B2140, B2146, B2153, B2156, B2177, B2183, B2191, B2204, B2215, B2228, B2245, B2252, B2260, B2265, B2271, B2281, B2286, B2292, B2295, B2359, B2364, B2368, B2382, B2396, B2417, B2423, B2426, B2432, B2446, B2474, B2478, B2483, B2486, B2508, B2524, B2546, B2552, B2553, B2555;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      1714: goto B1714;
      1735: goto B1735;
      1744: goto B1744;
      1746: goto B1746;
      1747: goto B1747;
      1748: goto B1748;
      1757: goto B1757;
      1758: goto B1758;
      1766: goto B1766;
      1772: goto B1772;
      1774: goto B1774;
      1775: goto B1775;
      1776: goto B1776;
      1823: goto B1823;
      1829: goto B1829;
      1830: goto B1830;
      1832: goto B1832;
      1833: goto B1833;
      1842: goto B1842;
      1848: goto B1848;
      1849: goto B1849;
      1851: goto B1851;
      1852: goto B1852;
      1861: goto B1861;
      1867: goto B1867;
      1868: goto B1868;
      1870: goto B1870;
      1871: goto B1871;
      1880: goto B1880;
      1886: goto B1886;
      1887: goto B1887;
      1889: goto B1889;
      1890: goto B1890;
      1899: goto B1899;
      1905: goto B1905;
      1906: goto B1906;
      1908: goto B1908;
      1909: goto B1909;
      1920: goto B1920;
      1926: goto B1926;
      1927: goto B1927;
      1929: goto B1929;
      1930: goto B1930;
      1939: goto B1939;
      1949: goto B1949;
      1958: goto B1958;
      1968: goto B1968;
      1973: goto B1973;
      1985: goto B1985;
      2010: goto B2010;
      2033: goto B2033;
      2050: goto B2050;
      2055: goto B2055;
      2061: goto B2061;
      2088: goto B2088;
      2092: goto B2092;
      2118: goto B2118;
      2140: goto B2140;
      2146: goto B2146;
      2153: goto B2153;
      2156: goto B2156;
      2177: goto B2177;
      2183: goto B2183;
      2191: goto B2191;
      2204: goto B2204;
      2215: goto B2215;
      2228: goto B2228;
      2245: goto B2245;
      2252: goto B2252;
      2260: goto B2260;
      2265: goto B2265;
      2271: goto B2271;
      2281: goto B2281;
      2286: goto B2286;
      2292: goto B2292;
      2295: goto B2295;
      2359: goto B2359;
      2364: goto B2364;
      2368: goto B2368;
      2382: goto B2382;
      2396: goto B2396;
      2417: goto B2417;
      2423: goto B2423;
      2426: goto B2426;
      2432: goto B2432;
      2446: goto B2446;
      2474: goto B2474;
      2478: goto B2478;
      2483: goto B2483;
      2486: goto B2486;
      2508: goto B2508;
      2524: goto B2524;
      2546: goto B2546;
      2552: goto B2552;
      2553: goto B2553;
      2555: goto B2555;
    else D.Trap('invalid continuation') end;
  B1714:
    D.Reserve(24);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+24)] := v3;
    v4 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+25)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1744); goto B1744 end end else begin D.Step(1735); goto B1735 end;
  B1735:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 1953394534);
    D.ResultWord(v3);
    begin D.Step(1744); goto B1744 end;
  B1744:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1748); goto B1748 end else begin D.Step(1746); goto B1746 end;
  B1746:
    PC := 1747;
    D.Enter(11,D.Frame^);
    Exit;
  B1747:
    D.ReturnFrame();
    Exit;
  B1748:
    D.Words[D.Global(3)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(1758); goto B1758 end else begin D.Step(1757); goto B1757 end;
  B1757:
    D.ReturnFrame();
    Exit;
  B1758:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 32);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1772); goto B1772 end end else begin D.Step(1766); goto B1766 end;
  B1766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 32);
    D.ResultWord(v3);
    begin D.Step(1772); goto B1772 end;
  B1772:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1776); goto B1776 end else begin D.Step(1774); goto B1774 end;
  B1774:
    PC := 1775;
    D.Enter(10,D.Frame^);
    Exit;
  B1775:
    D.ReturnFrame();
    Exit;
  B1776:
    D.Words[D.Check(D.Frame^+20)] := 0;
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+17)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+18)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+15)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v7)+16)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+14)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Check(Int64(v9)+18);
    D.ResultWord(v10);
    D.ResultWord(256);
    PC := 1823;
    D.Invoke(D.Target(6),4);
    Exit;
  B1823:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1833); goto B1833 end else begin D.Step(1829); goto B1829 end;
  B1829:
    PC := 1830;
    D.Enter(9,D.Frame^);
    Exit;
  B1830:
    PC := 1832;
    D.Enter(19,D.Frame^);
    Exit;
  B1832:
    D.ReturnFrame();
    Exit;
  B1833:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 1842;
    D.Invoke(D.Target(6),4);
    Exit;
  B1842:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1852); goto B1852 end else begin D.Step(1848); goto B1848 end;
  B1848:
    PC := 1849;
    D.Enter(9,D.Frame^);
    Exit;
  B1849:
    PC := 1851;
    D.Enter(19,D.Frame^);
    Exit;
  B1851:
    D.ReturnFrame();
    Exit;
  B1852:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+17);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 1861;
    D.Invoke(D.Target(6),4);
    Exit;
  B1861:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1871); goto B1871 end else begin D.Step(1867); goto B1867 end;
  B1867:
    PC := 1868;
    D.Enter(9,D.Frame^);
    Exit;
  B1868:
    PC := 1870;
    D.Enter(19,D.Frame^);
    Exit;
  B1870:
    D.ReturnFrame();
    Exit;
  B1871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (15));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 1880;
    D.Invoke(D.Target(6),4);
    Exit;
  B1880:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1890); goto B1890 end else begin D.Step(1886); goto B1886 end;
  B1886:
    PC := 1887;
    D.Enter(9,D.Frame^);
    Exit;
  B1887:
    PC := 1889;
    D.Enter(19,D.Frame^);
    Exit;
  B1889:
    D.ReturnFrame();
    Exit;
  B1890:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (14));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 1899;
    D.Invoke(D.Target(6),4);
    Exit;
  B1899:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1909); goto B1909 end else begin D.Step(1905); goto B1905 end;
  B1905:
    PC := 1906;
    D.Enter(9,D.Frame^);
    Exit;
  B1906:
    PC := 1908;
    D.Enter(19,D.Frame^);
    Exit;
  B1908:
    D.ReturnFrame();
    Exit;
  B1909:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1920;
    D.Invoke(D.Target(6),6);
    Exit;
  B1920:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1930); goto B1930 end else begin D.Step(1926); goto B1926 end;
  B1926:
    PC := 1927;
    D.Enter(9,D.Frame^);
    Exit;
  B1927:
    PC := 1929;
    D.Enter(19,D.Frame^);
    Exit;
  B1929:
    D.ReturnFrame();
    Exit;
  B1930:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 1939;
    D.Invoke(D.Target(2),5);
    Exit;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 1949;
    D.Invoke(D.Target(2),5);
    Exit;
  B1949:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 1958;
    D.Invoke(D.Target(2),5);
    Exit;
  B1958:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 1968;
    D.Invoke(D.Target(2),5);
    Exit;
  B1968:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1973;
    D.Invoke(D.Target(2),5);
    Exit;
  B1973:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 1985;
    D.Invoke(D.Target(2),6);
    Exit;
  B1985:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.Words[D.Check(D.Frame^+14)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+11)];
    D.Words[D.Check(D.Frame^+26)] := v8;
    v9 := Ord(v6 <= v8);
    if v9=0 then begin PC := 2612; Exit end else begin D.Step(2010); goto B2010 end;
  B2010:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) * (v8));
    v10 := LongInt(Int64(v2) + (v9));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := 3 and (v12);
    v14 := Ord(v13 = 1);
    if v14=0 then begin D.Step(2092); goto B2092 end else begin D.Step(2033); goto B2033 end;
  B2033:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+14)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+22)] := v4;
    v5 := Ord(v4 > 32);
    if v5=0 then begin D.Step(2055); goto B2055 end else begin D.Step(2050); goto B2050 end;
  B2050:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(2118); goto B2118 end;
  B2055:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2088); goto B2088 end else begin D.Step(2061); goto B2061 end;
  B2061:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := LongInt(Int64(v1) - (1));
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Store(v2);
    v3 := LongInt(Int64(v2) - (0));
    v4 := Ord(v3 >= 0);
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    v6 := SarLongInt(v5,v3 and 31);
    v7 := D.Take();
    v8 := LongInt(Int64(31) - (v7));
    v9 := LongInt(RorDWord(Cardinal(v6),v8 and 31));
    D.Words[D.Check(D.Frame^+10)] := v9;
    begin D.Step(2118); goto B2118 end;
  B2088:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2118); goto B2118 end;
  B2092:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Store(v3);
    v4 := LongInt(Int64(v3) - (0));
    v5 := Ord(v4 >= 0);
    v6 := LongInt(RorDWord(Cardinal(v5),1 and 31));
    v7 := SarLongInt(v6,v4 and 31);
    v8 := D.Take();
    v9 := LongInt(Int64(31) - (v8));
    v10 := LongInt(RorDWord(Cardinal(v7),v9 and 31));
    D.Words[D.Check(D.Frame^+10)] := v10;
    begin D.Step(2118); goto B2118 end;
  B2118:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+27)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(2177); goto B2177 end else begin D.Step(2140); goto B2140 end;
  B2140:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2156); goto B2156 end else begin D.Step(2146); goto B2146 end;
  B2146:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := v2 and (v3);
    if v4=0 then begin D.Step(2156); goto B2156 end else begin D.Step(2153); goto B2153 end;
  B2153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+18)] := v1;
    begin D.Step(2156); goto B2156 end;
  B2156:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := v3 and (v4);
    v6 := v1 or (v5);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+27)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(2140); goto B2140 end else begin D.Step(2177); goto B2177 end;
  B2177:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2204); goto B2204 end else begin D.Step(2183); goto B2183 end;
  B2183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := 1 and (v2);
    if v3=0 then begin PC := 2601; Exit end else begin D.Step(2191); goto B2191 end;
  B2191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+14)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    begin PC := 2601; Exit end;
  B2204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(2215); goto B2215 end;
  B2215:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+19);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := v4 and (v5);
    if v6=0 then begin D.Step(2215); goto B2215 end else begin D.Step(2228); goto B2228 end;
  B2228:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+23)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+22)] := v6;
    D.Words[D.Check(D.Frame^+21)] := 0;
    begin D.Step(2245); goto B2245 end;
  B2245:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2265); goto B2265 end else begin D.Step(2252); goto B2252 end;
  B2252:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    v4 := v1 and (v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2265); goto B2265 end else begin D.Step(2260); goto B2260 end;
  B2260:
    v1 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2245); goto B2245 end;
  B2265:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2286); goto B2286 end else begin D.Step(2271); goto B2271 end;
  B2271:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := LongInt(Int64(v2) - (1));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := v1 and (v4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2286); goto B2286 end else begin D.Step(2281); goto B2281 end;
  B2281:
    v1 := D.Check(D.Frame^+22);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2265); goto B2265 end;
  B2286:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2295); goto B2295 end else begin D.Step(2292); goto B2292 end;
  B2292:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    begin D.Step(2295); goto B2295 end;
  B2295:
    v1 := D.Check(D.Frame^+22);
    v2 := D.Words[D.Check(D.Frame^+21)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+17)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+14)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+21)];
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+14)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+14)];
    if (v9<0) or (v9>255) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^+22)];
    D.Bytes[D.ByteIndex(v8,v9)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+16)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(D.Frame^+14)];
    if (v13<0) or (v13>255) then D.Trap('range');
    v14 := D.Words[D.Check(D.Frame^+4)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v15) - (1));
    v17 := D.Words[D.Check(D.Frame^+19)];
    v18 := LongInt(Int64(v16) - (v17));
    D.Bytes[D.ByteIndex(v12,v13)] := Byte(v18);
    v19 := D.Words[D.Check(D.Frame^+4)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+15)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Words[D.Check(D.Frame^+14)];
    if (v21<0) or (v21>255) then D.Trap('range');
    v22 := D.Words[D.Check(D.Frame^+23)];
    D.Bytes[D.ByteIndex(v20,v21)] := Byte(v22);
    v23 := D.Words[D.Check(D.Frame^+4)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Words[D.Check(Int64(v23)+10)];
    D.Words[D.Check(D.Frame^+15)] := v24;
    v25 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+17)] := v25;
    begin D.Step(2359); goto B2359 end;
  B2359:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2368); goto B2368 end else begin D.Step(2364); goto B2364 end;
  B2364:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(2483); goto B2483 end;
  B2368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+15)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := D.Words[D.Check(D.Frame^+22)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2478); goto B2478 end else begin D.Step(2382); goto B2382 end;
  B2382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+15)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := D.Words[D.Check(D.Frame^+23)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2478); goto B2478 end else begin D.Step(2396); goto B2396 end;
  B2396:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+15)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.Words[D.Check(D.Frame^+9)] := 1;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    begin D.Step(2417); goto B2417 end;
  B2417:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2474); goto B2474 end else begin D.Step(2423); goto B2423 end;
  B2423:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(2474); goto B2474 end else begin D.Step(2426); goto B2426 end;
  B2426:
    v1 := D.Words[D.Check(D.Frame^+24)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2432;
    D.Invoke(D.Target(2),5);
    Exit;
  B2432:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.BitTransfer(False);
    v5 := D.Words[D.Check(D.Frame^+25)];
    D.ResultWord(v5);
    D.ResultWord(8);
    PC := 2446;
    D.Invoke(D.Target(2),5);
    Exit;
  B2446:
    v1 := D.Words[D.Check(D.Frame^+25)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.BitTransfer(False);
    v4 := D.Words[D.Check(D.Frame^+24)];
    v5 := D.Words[D.Check(D.Frame^+25)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+6);
    v11 := D.Words[D.Check(D.Frame^+22)];
    Inc(D.Words[D.Check(v10)],v11);
    v12 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v12)],1);
    begin D.Step(2417); goto B2417 end;
  B2474:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2483); goto B2483 end else begin D.Step(2478); goto B2478 end;
  B2478:
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2359); goto B2359 end;
  B2483:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(2508); goto B2508 end else begin D.Step(2486); goto B2486 end;
  B2486:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+14)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+18)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+15)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(Int64(v2)+(v3))] := v7;
    begin PC := 2601; Exit end;
  B2508:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := LongInt(Cardinal(v7) shl (5 and 31));
    v9 := Ord(v5 > v8);
    if v9=0 then begin PC := 2556; Exit end else begin D.Step(2524); goto B2524 end;
  B2524:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(D.Frame^+22)];
    v5 := D.Words[D.Check(D.Frame^+23)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Check(Int64(v7)+31);
    v9 := SarLongInt(v8,5 and 31);
    v10 := D.Check(Int64(v9)+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 2546;
    D.Invoke(D.Target(6),6);
    Exit;
  B2546:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin PC := 2556; Exit end else begin D.Step(2552); goto B2552 end;
  B2552:
    PC := 2553;
    D.Enter(9,D.Frame^);
    Exit;
  B2553:
    PC := 2555;
    D.Enter(19,D.Frame^);
    Exit;
  B2555:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5_1;
  label B2556, B2578, B2601, B2612, B2626, B2632, B2633, B2635, B2636, B2646, B2653, B2656;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2556: goto B2556;
      2578: goto B2578;
      2601: goto B2601;
      2612: goto B2612;
      2626: goto B2626;
      2632: goto B2632;
      2633: goto B2633;
      2635: goto B2635;
      2636: goto B2636;
      2646: goto B2646;
      2653: goto B2653;
      2656: goto B2656;
    else D.Trap('invalid continuation') end;
  B2556:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+14)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+23)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+5)] := v9;
    begin D.Step(2578); goto B2578 end;
  B2578:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+21)];
    v5 := D.Words[D.Check(D.Frame^+22)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Check(D.Frame^+20);
    v7 := D.Words[D.Check(D.Frame^+22)];
    Inc(D.Words[D.Check(v6)],v7);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(2578); goto B2578 end else begin D.Step(2601); goto B2601 end;
  B2601:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin PC := 2010; Exit end else begin D.Step(2612); goto B2612 end;
  B2612:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Check(Int64(v3)+31);
    v5 := SarLongInt(v4,5 and 31);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 2626;
    D.Invoke(D.Target(6),6);
    Exit;
  B2626:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2636); goto B2636 end else begin D.Step(2632); goto B2632 end;
  B2632:
    PC := 2633;
    D.Enter(9,D.Frame^);
    Exit;
  B2633:
    PC := 2635;
    D.Enter(19,D.Frame^);
    Exit;
  B2635:
    D.ReturnFrame();
    Exit;
  B2636:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2646;
    D.Invoke(D.Target(6),5);
    Exit;
  B2646:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2656); goto B2656 end else begin D.Step(2653); goto B2653 end;
  B2653:
    D.Trap('TRAP 72');
    Exit;
  B2656:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v3)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v6)+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v8)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := v12 or (4);
    D.Words[D.Check(Int64(v10)+5)] := v13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2685, B2693, B2702, B2704, B2705, B2706, B2716, B2717, B2725, B2731, B2733, B2734, B2754, B2760, B2761, B2762, B2767, B2782, B2850, B2854, B2875, B2877, B2884, B2888, B2898, B2911, B2918, B2921, B2926, B2936, B2946;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      2685: goto B2685;
      2693: goto B2693;
      2702: goto B2702;
      2704: goto B2704;
      2705: goto B2705;
      2706: goto B2706;
      2716: goto B2716;
      2717: goto B2717;
      2725: goto B2725;
      2731: goto B2731;
      2733: goto B2733;
      2734: goto B2734;
      2754: goto B2754;
      2760: goto B2760;
      2761: goto B2761;
      2762: goto B2762;
      2767: goto B2767;
      2782: goto B2782;
      2850: goto B2850;
      2854: goto B2854;
      2875: goto B2875;
      2877: goto B2877;
      2884: goto B2884;
      2888: goto B2888;
      2898: goto B2898;
      2911: goto B2911;
      2918: goto B2918;
      2921: goto B2921;
      2926: goto B2926;
      2936: goto B2936;
      2946: goto B2946;
    else D.Trap('invalid continuation') end;
  B2685:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2702); goto B2702 end end else begin D.Step(2693); goto B2693 end;
  B2693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 1953394534);
    D.ResultWord(v3);
    begin D.Step(2702); goto B2702 end;
  B2702:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2706); goto B2706 end else begin D.Step(2704); goto B2704 end;
  B2704:
    PC := 2705;
    D.Enter(11,D.Frame^);
    Exit;
  B2705:
    D.ReturnFrame();
    Exit;
  B2706:
    D.Words[D.Global(3)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (4);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2717); goto B2717 end else begin D.Step(2716); goto B2716 end;
  B2716:
    D.ReturnFrame();
    Exit;
  B2717:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 32);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2731); goto B2731 end end else begin D.Step(2725); goto B2725 end;
  B2725:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 32);
    D.ResultWord(v3);
    begin D.Step(2731); goto B2731 end;
  B2731:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2734); goto B2734 end else begin D.Step(2733); goto B2733 end;
  B2733:
    D.ReturnFrame();
    Exit;
  B2734:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) * (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Check(D.Frame^+14);
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 2754;
    D.Invoke(D.Target(6),4);
    Exit;
  B2754:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2762); goto B2762 end else begin D.Step(2760); goto B2760 end;
  B2760:
    PC := 2761;
    D.Enter(9,D.Frame^);
    Exit;
  B2761:
    D.ReturnFrame();
    Exit;
  B2762:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2767;
    D.Invoke(D.Target(2),3);
    Exit;
  B2767:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+11)];
    D.Words[D.Check(D.Frame^+15)] := v5;
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(2911); goto B2911 end else begin D.Step(2782); goto B2782 end;
  B2782:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+14)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+18)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+5)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v10)+(v11))];
    D.Words[D.Check(D.Frame^+11)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+16)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(D.Frame^+5)];
    if (v15<0) or (v15>255) then D.Trap('range');
    v16 := D.Bytes[D.ByteIndex(v14,v15)];
    D.Words[D.Check(D.Frame^+10)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+15)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(D.Frame^+5)];
    if (v19<0) or (v19>255) then D.Trap('range');
    v20 := D.Bytes[D.ByteIndex(v18,v19)];
    D.Words[D.Check(D.Frame^+9)] := v20;
    v21 := D.Check(D.Frame^+12);
    v22 := D.Words[D.Check(D.Frame^+4)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := D.Words[D.Check(D.Frame^+9)];
    v25 := LongInt(Int64(v23) - (v24));
    v26 := D.Words[D.Check(D.Frame^+10)];
    v27 := LongInt(Int64(v25) - (v26));
    Inc(D.Words[D.Check(v21)],v27);
    v28 := D.Words[D.Check(D.Frame^+9)];
    v29 := Ord(v28 > 0);
    if v29=0 then begin D.Step(2877); goto B2877 end else begin D.Step(2850); goto B2850 end;
  B2850:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(2854); goto B2854 end;
  B2854:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.BitTransfer(False);
    v7 := D.Check(D.Frame^+11);
    v8 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(2854); goto B2854 end else begin D.Step(2875); goto B2875 end;
  B2875:
    begin D.Step(2898); goto B2898 end;
  B2877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := 1 and (v2);
    if v3=0 then begin D.Step(2898); goto B2898 end else begin D.Step(2884); goto B2884 end;
  B2884:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2898); goto B2898 end else begin D.Step(2888); goto B2888 end;
  B2888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    begin D.Step(2898); goto B2898 end;
  B2898:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2782); goto B2782 end else begin D.Step(2911); goto B2911 end;
  B2911:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 <> v4);
    if v5=0 then begin D.Step(2921); goto B2921 end else begin D.Step(2918); goto B2918 end;
  B2918:
    D.Trap('TRAP 72');
    Exit;
  B2921:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2946); goto B2946 end else begin D.Step(2926); goto B2926 end;
  B2926:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    D.ResultWord(256);
    PC := 2936;
    D.Invoke(D.Target(6),5);
    Exit;
  B2936:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2946;
    D.Invoke(D.Target(6),5);
    Exit;
  B2946:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := v3 and not (4);
    D.Words[D.Check(Int64(v1)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+6)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B2963, B2969, B2978, B2980, B2981, B2982, B2987, B2996, B2998, B2999, B3000, B3003;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2963: goto B2963;
      2969: goto B2969;
      2978: goto B2978;
      2980: goto B2980;
      2981: goto B2981;
      2982: goto B2982;
      2987: goto B2987;
      2996: goto B2996;
      2998: goto B2998;
      2999: goto B2999;
      3000: goto B3000;
      3003: goto B3003;
    else D.Trap('invalid continuation') end;
  B2963:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2978); goto B2978 end end else begin D.Step(2969); goto B2969 end;
  B2969:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 1953394534);
    D.ResultWord(v3);
    begin D.Step(2978); goto B2978 end;
  B2978:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2982); goto B2982 end else begin D.Step(2980); goto B2980 end;
  B2980:
    PC := 2981;
    D.Enter(11,D.Frame^);
    Exit;
  B2981:
    D.ReturnFrame();
    Exit;
  B2982:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2996); goto B2996 end end else begin D.Step(2987); goto B2987 end;
  B2987:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 1953394534);
    D.ResultWord(v3);
    begin D.Step(2996); goto B2996 end;
  B2996:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3000); goto B3000 end else begin D.Step(2998); goto B2998 end;
  B2998:
    PC := 2999;
    D.Enter(11,D.Frame^);
    Exit;
  B2999:
    D.ReturnFrame();
    Exit;
  B3000:
    D.Trap('TRAP 72');
    Exit;
  B3003:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B3004;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3004: goto B3004;
    else D.Trap('invalid continuation') end;
  B3004:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3010, B3046, B3057, B3068, B3079, B3091, B3103;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3010: goto B3010;
      3046: goto B3046;
      3057: goto B3057;
      3068: goto B3068;
      3079: goto B3079;
      3091: goto B3091;
      3103: goto B3103;
    else D.Trap('invalid continuation') end;
  B3010:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 1;
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Global(6)] := v2;
    D.Words[D.Check(Int64(v2)+5)] := 4;
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v3)+0)] := 6;
    v4 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v4)+1)] := 14;
    v5 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v5)+4)] := 1953394534;
    v6 := D.Words[D.Global(6)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Pool()+6;
    D.ResultWord(v7);
    D.ResultWord(333);
    PC := 3046;
    D.Enter(20,D.Frame^);
    Exit;
  B3046:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Pool()+340;
    D.ResultWord(v5);
    D.ResultWord(63);
    PC := 3057;
    D.Enter(20,D.Frame^);
    Exit;
  B3057:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+14)] := v2;
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Pool()+468;
    D.ResultWord(v5);
    D.ResultWord(63);
    PC := 3068;
    D.Enter(20,D.Frame^);
    Exit;
  B3068:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+15)] := v2;
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Pool()+532;
    D.ResultWord(v5);
    D.ResultWord(63);
    PC := 3079;
    D.Enter(20,D.Frame^);
    Exit;
  B3079:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+16)] := v2;
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Pool()+596;
    D.ResultWord(v5);
    D.ResultWord(255);
    PC := 3091;
    D.Enter(20,D.Frame^);
    Exit;
  B3091:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+18)] := v2;
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Pool()+404;
    D.ResultWord(v5);
    D.ResultWord(63);
    PC := 3103;
    D.Enter(20,D.Frame^);
    Exit;
  B3103:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+17)] := v2;
    v4 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v4)+12)] := 2147483520;
    v5 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v5)+13)] := 2147483520;
    v6 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v6)+6)] := 334;
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v7)+9)] := v8;
    v9 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v9)+8)] := 0;
    v10 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v10)+7)] := 0;
    v11 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v11)+10)] := 0;
    v12 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v12)+11)] := 255;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    84..84: Routine8;
    91..91: Routine9;
    98..98: Routine10;
    104..104: Routine11;
    110..193: Routine12;
    194..583: Routine1;
    588..709: Routine2;
    710..731: Routine13;
    732..748: Routine15;
    749..811: Routine16;
    812..1233: Routine14;
    1234..1272: Routine3;
    1273..1302: Routine17;
    1303..1353: Routine18;
    1354..1650: Routine4;
    1651..1713: Routine19;
    1714..2555: Routine5;
    2556..2656: Routine5_1;
    2685..2946: Routine6;
    2963..3003: Routine7;
    3004..3004: Routine20;
    3010..3103: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

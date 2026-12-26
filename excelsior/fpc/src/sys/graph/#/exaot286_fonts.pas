unit ExAot286_Fonts;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from #/Fonts.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init286(var Image: TCodeModule);
procedure Run286(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init286(var Image: TCodeModule);
  const DataBytes: array[0..3495] of Byte = (
    70,111,110,116,115,0,0,0,70,78,84,0,114,0,0,0,119,0,0,0,38,165,100,0,96,82,74,102,82,74,6,0,
    196,16,226,38,165,100,0,96,18,17,111,82,74,6,0,38,145,100,38,165,100,0,144,210,67,104,82,74,6,0,47,28,
    116,38,165,100,0,224,194,73,70,136,83,74,237,79,196,17,98,8,113,0,96,82,74,38,134,16,7,0,196,16,226,98,
    8,113,0,96,18,17,47,134,16,7,0,38,145,100,98,8,113,0,144,210,67,40,134,16,7,0,47,28,116,98,8,113,
    0,224,194,73,38,134,16,7,0,15,17,33,38,17,241,0,96,82,74,102,18,17,15,0,196,16,226,38,17,241,0,96,
    18,17,111,18,17,15,0,7,25,116,38,17,241,0,144,210,67,104,18,17,15,0,47,28,116,38,17,241,0,224,194,73,
    102,18,17,15,0,15,17,33,38,145,100,0,96,82,74,102,18,73,6,0,196,16,226,38,145,100,0,96,18,17,111,18,
    73,6,0,38,145,100,38,145,100,0,144,210,67,104,18,73,6,0,47,28,116,38,145,100,0,224,194,73,102,18,73,6,
    0,15,17,33,36,73,2,84,85,234,43,245,149,114,181,20,71,105,117,82,34,68,136,148,68,41,69,84,74,213,146,66,
    18,17,17,66,33,68,68,36,81,228,19,69,8,249,132,144,207,140,72,36,18,225,98,204,117,198,232,200,136,136,136,220,
    69,8,153,8,225,187,8,33,131,48,58,166,82,74,31,33,244,67,120,16,194,232,92,12,47,198,24,221,135,16,33,66,
    132,112,49,70,23,99,116,46,198,232,33,140,142,4,72,68,0,64,36,36,9,33,124,128,23,4,65,68,132,139,16,34,
    2,0,113,177,215,218,67,240,46,198,248,99,140,241,197,24,95,140,241,185,24,66,8,33,186,23,99,140,49,198,247,67,
    8,47,132,240,127,8,225,133,16,130,139,33,132,30,163,139,49,198,31,99,140,159,16,66,8,33,223,35,132,16,66,201,
    196,152,202,40,41,198,16,66,8,33,132,31,247,174,53,198,24,99,156,181,214,28,163,139,49,198,24,163,123,49,198,23,
    66,8,46,198,24,99,77,22,190,24,227,43,41,70,23,67,112,16,70,247,9,33,132,16,66,98,140,49,198,24,93,140,
    49,70,165,8,137,181,214,90,107,85,49,42,69,148,138,49,70,165,8,33,132,124,136,16,17,34,124,38,34,34,34,14,
    65,8,130,16,132,140,136,136,136,76,84,36,66,7,130,188,40,114,67,120,49,198,24,159,139,33,132,232,32,244,49,198,
    24,189,139,241,135,224,48,33,158,16,66,8,116,49,70,7,97,116,33,188,24,99,140,145,8,140,136,136,28,17,28,17,
    17,49,45,132,152,202,40,41,26,17,17,17,249,171,181,214,90,95,140,49,198,232,98,140,49,186,23,99,140,241,133,224,
    99,140,49,122,8,219,12,33,132,224,98,112,48,58,66,60,33,132,16,28,99,140,49,186,24,163,82,132,196,90,107,173,
    42,70,69,84,140,49,198,232,33,140,238,67,68,68,248,72,68,66,68,72,146,36,73,33,34,36,34,17,21,253,255,255,
    255,255,255,255,161,148,82,74,41,165,148,82,138,66,11,45,180,208,66,11,45,84,38,153,100,146,73,38,153,100,34,73,
    146,36,73,146,36,201,147,36,73,146,228,121,146,36,85,85,85,87,85,85,85,95,85,85,85,207,147,36,169,170,170,139,
    171,170,170,170,170,170,170,170,170,170,250,184,170,170,170,170,170,186,248,170,170,170,79,146,60,127,146,36,73,16,4,65,
    16,60,65,16,4,65,252,63,65,16,4,65,16,4,65,16,4,193,19,4,65,16,4,241,19,4,65,16,196,79,16,4,
    65,16,4,65,16,4,193,19,60,65,16,4,65,40,138,162,40,138,174,40,138,162,40,138,162,40,138,162,11,190,47,232,
    138,162,40,138,162,40,138,162,236,192,255,3,187,162,40,138,162,40,138,162,40,186,160,43,138,162,40,202,15,252,138,162,
    40,202,14,236,138,162,40,138,66,16,4,65,252,192,175,40,138,162,40,191,162,40,138,162,248,191,162,40,138,162,40,63,
    240,19,4,65,16,4,65,16,4,193,19,60,79,240,4,65,16,4,225,43,138,162,40,138,162,40,138,162,40,191,162,40,
    138,162,40,4,65,16,196,79,252,4,65,16,4,65,146,228,121,130,32,8,130,32,254,255,255,255,255,255,255,255,255,255,
    255,255,255,255,255,255,255,255,255,255,255,113,28,199,113,28,199,113,28,199,113,220,11,219,178,108,67,207,11,219,182,172,
    67,239,255,255,227,56,142,227,56,78,220,223,196,17,71,254,38,142,184,239,200,254,142,16,244,17,33,226,11,66,136,115,
    191,18,66,8,33,164,126,231,8,33,226,75,10,33,172,212,74,173,212,74,173,212,74,173,212,84,235,173,53,57,17,102,
    69,153,249,66,120,49,190,148,82,74,233,67,196,148,82,74,253,232,98,124,33,58,226,106,173,213,17,242,67,8,33,132,
    152,115,157,51,18,18,115,174,115,198,24,211,73,49,122,41,165,148,49,238,90,99,140,49,198,31,99,252,49,198,24,163,
    143,209,83,25,95,140,49,190,16,124,8,33,4,255,9,33,132,144,24,99,244,16,38,83,107,117,181,214,23,227,139,241,
    133,16,94,140,47,198,56,107,157,46,66,6,163,139,181,214,90,191,139,144,195,232,98,173,181,214,15,81,140,209,67,8,
    135,16,78,74,151,106,173,183,214,154,184,140,49,198,31,227,15,33,188,24,227,139,49,198,24,99,252,16,49,165,148,82,
    74,253,232,106,173,181,214,234,8,249,82,8,33,132,56,49,70,69,84,140,49,198,156,235,156,49,214,152,115,157,51,70,
    46,165,148,82,202,24,99,252,49,198,24,127,140,49,198,24,163,143,49,122,42,99,172,181,86,87,107,173,33,132,240,98,
    140,47,198,56,107,173,117,186,8,145,65,48,186,88,107,173,181,214,239,34,132,30,194,232,98,173,181,214,90,63,68,49,
    198,232,33,132,112,8,33,156,148,210,1,0,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,
    5,5,5,5,5,5,5,5,5,5,5,5,0,3,4,5,5,5,5,3,4,4,5,5,3,5,4,4,5,4,5,5,
    5,5,5,5,5,5,3,4,4,4,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,
    5,5,5,5,5,5,5,4,5,4,5,5,4,6,5,5,5,5,5,5,5,4,4,5,4,5,5,5,5,5,5,5,
    5,5,5,5,5,5,5,4,3,4,5,5,5,5,5,3,3,3,4,4,3,4,4,4,4,4,3,3,6,6,6,6,
    6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,3,6,6,6,3,6,6,6,6,3,6,
    6,3,5,5,5,5,5,5,5,5,5,6,5,6,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,
    5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,5,
    5,5,5,5,5,5,5,5,5,5,5,5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,
    12,12,12,12,12,12,12,12,12,12,12,12,0,9,2,8,9,8,10,3,9,9,5,7,3,1,2,8,9,9,9,9,
    9,9,9,9,9,9,6,8,7,4,7,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,9,10,9,9,
    9,9,9,9,9,9,9,9,9,9,3,1,3,7,9,7,9,7,9,10,9,10,12,9,9,7,7,7,9,9,7,7,
    9,7,7,7,7,9,7,9,9,9,3,11,14,14,14,14,14,14,14,8,9,14,14,9,8,7,8,8,7,7,8,14,
    1,14,14,14,8,9,8,9,14,3,14,8,7,7,8,9,8,9,8,14,14,7,8,14,7,14,14,7,8,8,7,7,
    7,7,6,7,5,4,5,5,10,9,8,14,7,7,7,9,8,7,9,7,7,7,9,7,7,7,7,7,7,7,8,7,
    7,9,7,7,7,7,7,7,7,9,7,7,9,9,9,11,10,9,11,9,9,9,9,9,9,9,9,9,9,9,9,9,
    9,9,9,9,9,9,9,9,9,11,9,9,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,
    2,2,2,2,2,2,2,2,2,2,2,2,0,3,10,3,3,3,2,9,3,3,5,4,2,7,3,3,3,3,3,3,
    3,3,3,3,3,3,4,2,4,5,4,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,3,2,3,3,
    3,3,3,3,3,3,3,3,3,3,9,2,9,3,3,3,3,3,3,1,3,3,1,3,3,3,3,3,1,1,3,3,
    3,3,3,3,3,1,3,3,3,3,9,2,0,0,0,0,0,0,0,0,0,0,0,0,6,7,6,0,7,7,0,0,
    7,0,0,0,6,0,6,0,0,6,0,6,7,7,0,0,6,0,0,0,0,7,0,0,0,0,0,7,2,2,0,7,
    0,7,3,3,4,4,5,5,2,2,1,0,3,3,3,1,2,3,2,3,3,3,3,3,3,3,3,3,3,3,2,3,
    3,1,3,3,3,3,3,3,3,1,3,3,3,3,3,1,2,3,1,3,3,3,3,3,3,3,3,3,3,3,3,3,
    3,3,3,3,3,3,3,3,3,1,3,3,0,0,0,0,60,0,0,0,120,0,0,0,180,0,0,0,240,0,0,0,
    44,1,0,0,104,1,0,0,164,1,0,0,224,1,0,0,28,2,0,0,88,2,0,0,148,2,0,0,208,2,0,0,
    12,3,0,0,72,3,0,0,132,3,0,0,192,3,0,0,252,3,0,0,56,4,0,0,116,4,0,0,176,4,0,0,
    236,4,0,0,40,5,0,0,100,5,0,0,160,5,0,0,220,5,0,0,24,6,0,0,84,6,0,0,144,6,0,0,
    204,6,0,0,8,7,0,0,68,7,0,0,255,255,255,255,128,7,0,0,155,7,0,0,163,7,0,0,203,7,0,0,
    248,7,0,0,32,8,0,0,82,8,0,0,91,8,0,0,127,8,0,0,163,8,0,0,188,8,0,0,82,8,0,0,
    223,8,0,0,228,8,0,0,236,8,0,0,12,9,0,0,57,9,0,0,93,9,0,0,138,9,0,0,183,9,0,0,
    228,9,0,0,17,10,0,0,62,10,0,0,107,10,0,0,152,10,0,0,197,10,0,0,215,10,0,0,247,10,0,0,
    19,11,0,0,35,11,0,0,70,11,0,0,115,11,0,0,160,11,0,0,205,11,0,0,250,11,0,0,39,12,0,0,
    84,12,0,0,129,12,0,0,174,12,0,0,219,12,0,0,8,13,0,0,53,13,0,0,98,13,0,0,143,13,0,0,
    188,13,0,0,233,13,0,0,22,14,0,0,67,14,0,0,112,14,0,0,162,14,0,0,207,14,0,0,252,14,0,0,
    41,15,0,0,86,15,0,0,131,15,0,0,176,15,0,0,221,15,0,0,10,16,0,0,55,16,0,0,91,16,0,0,
    136,16,0,0,172,16,0,0,223,8,0,0,187,16,0,0,199,16,0,0,241,16,0,0,30,17,0,0,65,17,0,0,
    110,17,0,0,145,17,0,0,190,17,0,0,240,17,0,0,29,18,0,0,69,18,0,0,117,18,0,0,162,18,0,0,
    198,18,0,0,233,18,0,0,12,19,0,0,47,19,0,0,92,19,0,0,137,19,0,0,172,19,0,0,207,19,0,0,
    252,19,0,0,31,20,0,0,66,20,0,0,101,20,0,0,136,20,0,0,181,20,0,0,216,20,0,0,252,20,0,0,
    23,21,0,0,59,21,0,0,74,21,0,0,129,21,0,0,199,21,0,0,13,22,0,0,83,22,0,0,125,22,0,0,
    167,22,0,0,209,22,0,0,9,23,0,0,41,23,0,0,68,23,0,0,124,23,0,0,180,23,0,0,216,23,0,0,
    248,23,0,0,20,24,0,0,44,24,0,0,68,24,0,0,110,24,0,0,152,24,0,0,200,24,0,0,28,25,0,0,
    34,25,0,0,118,25,0,0,202,25,0,0,30,26,0,0,78,26,0,0,132,26,0,0,180,26,0,0,234,26,0,0,
    62,27,0,0,80,27,0,0,164,27,0,0,212,27,0,0,254,27,0,0,40,28,0,0,88,28,0,0,142,28,0,0,
    190,28,0,0,244,28,0,0,36,29,0,0,120,29,0,0,204,29,0,0,225,29,0,0,17,30,0,0,101,30,0,0,
    143,30,0,0,185,30,0,0,101,30,0,0,13,31,0,0,61,31,0,0,109,31,0,0,130,31,0,0,130,31,0,0,
    109,31,0,0,172,31,0,0,202,31,0,0,237,31,0,0,6,32,0,0,26,32,0,0,51,32,0,0,76,32,0,0,
    126,32,0,0,171,32,0,0,211,32,0,0,39,33,0,0,74,33,0,0,116,33,0,0,151,33,0,0,196,33,0,0,
    236,33,0,0,15,34,0,0,60,34,0,0,101,20,0,0,95,34,0,0,130,34,0,0,175,34,0,0,210,34,0,0,
    245,34,0,0,24,35,0,0,12,19,0,0,59,35,0,0,94,35,0,0,129,35,0,0,169,35,0,0,204,35,0,0,
    239,35,0,0,28,36,0,0,63,36,0,0,98,36,0,0,133,36,0,0,168,36,0,0,203,36,0,0,238,36,0,0,
    17,37,0,0,62,37,0,0,97,37,0,0,132,37,0,0,177,37,0,0,222,37,0,0,11,38,0,0,66,38,0,0,
    84,12,0,0,116,38,0,0,171,38,0,0,216,38,0,0,5,39,0,0,50,39,0,0,98,13,0,0,95,39,0,0,
    188,13,0,0,140,39,0,0,22,14,0,0,185,39,0,0,230,39,0,0,67,14,0,0,250,11,0,0,252,14,0,0,
    136,20,0,0,19,40,0,0,205,11,0,0,64,40,0,0,109,40,0,0,154,40,0,0,199,40,0,0,244,40,0,0,
    33,41,0,0,88,41,0,0,133,41,0,0,123,11,0,0,194,0,0,0,76,2,0,0,195,4,0,0,43,5,0,0,
    112,6,0,0,59,10,0,0,76,11,0,0,84,0,0,0,91,0,0,0,98,0,0,0,104,0,0,0,110,0,0,0,
    198,2,0,0,29,3,0,0,220,2,0,0,237,2,0,0,234,4,0,0,8,5,0,0,49,6,0,0,117,11,0,0,
    5,0,0,0,19,0,0,0);

  begin with Image do begin
    Name := 'Fonts'; Path := Name+'.pas';
    Pool := 851; Procs := 21; Code := Procs;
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

procedure Run286(var PC: Integer; const D: TDirectContext);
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
  label B749, B755, B761, B762, B763, B770, B788, B794, B795, B796;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      749: goto B749;
      755: goto B755;
      761: goto B761;
      762: goto B762;
      763: goto B763;
      770: goto B770;
      788: goto B788;
      794: goto B794;
      795: goto B795;
      796: goto B796;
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
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 788;
    D.Invoke(D.Target(4),32);
    Exit;
  B788:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(796); goto B796 end else begin D.Step(794); goto B794 end;
  B794:
    PC := 795;
    D.Enter(8,D.Frame^);
    Exit;
  B795:
    D.ReturnFrame();
    Exit;
  B796:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B797, B809, B815, B820, B837, B845, B846, B847, B853, B859, B860, B861, B870, B877, B883, B884, B885, B945, B949, B950, B959, B960, B961, B965, B969, B970, B972, B976, B977, B981, B985, B986, B990, B994, B995, B999, B1003, B1004, B1008, B1012, B1013, B1017, B1021, B1022, B1026, B1030, B1031, B1035, B1039, B1040, B1056, B1066, B1070, B1071, B1081, B1085, B1086, B1096, B1100, B1101, B1111, B1115, B1116, B1132, B1136, B1139, B1140, B1153, B1157, B1158, B1164, B1174, B1178, B1179, B1189, B1193, B1194, B1200, B1208, B1212, B1218;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      797: goto B797;
      809: goto B809;
      815: goto B815;
      820: goto B820;
      837: goto B837;
      845: goto B845;
      846: goto B846;
      847: goto B847;
      853: goto B853;
      859: goto B859;
      860: goto B860;
      861: goto B861;
      870: goto B870;
      877: goto B877;
      883: goto B883;
      884: goto B884;
      885: goto B885;
      945: goto B945;
      949: goto B949;
      950: goto B950;
      959: goto B959;
      960: goto B960;
      961: goto B961;
      965: goto B965;
      969: goto B969;
      970: goto B970;
      972: goto B972;
      976: goto B976;
      977: goto B977;
      981: goto B981;
      985: goto B985;
      986: goto B986;
      990: goto B990;
      994: goto B994;
      995: goto B995;
      999: goto B999;
      1003: goto B1003;
      1004: goto B1004;
      1008: goto B1008;
      1012: goto B1012;
      1013: goto B1013;
      1017: goto B1017;
      1021: goto B1021;
      1022: goto B1022;
      1026: goto B1026;
      1030: goto B1030;
      1031: goto B1031;
      1035: goto B1035;
      1039: goto B1039;
      1040: goto B1040;
      1056: goto B1056;
      1066: goto B1066;
      1070: goto B1070;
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
      1132: goto B1132;
      1136: goto B1136;
      1139: goto B1139;
      1140: goto B1140;
      1153: goto B1153;
      1157: goto B1157;
      1158: goto B1158;
      1164: goto B1164;
      1174: goto B1174;
      1178: goto B1178;
      1179: goto B1179;
      1189: goto B1189;
      1193: goto B1193;
      1194: goto B1194;
      1200: goto B1200;
      1208: goto B1208;
      1212: goto B1212;
      1218: goto B1218;
    else D.Trap('invalid continuation') end;
  B797:
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Pool()+2;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 809;
    D.Invoke(D.Target(4),62);
    Exit;
  B809:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(820); goto B820 end else begin D.Step(815); goto B815 end;
  B815:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(820); goto B820 end;
  B820:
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
    PC := 837;
    D.Invoke(D.Target(4),63);
    Exit;
  B837:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(847); goto B847 end else begin D.Step(845); goto B845 end;
  B845:
    PC := 846;
    D.Enter(8,D.Frame^);
    Exit;
  B846:
    D.ReturnFrame();
    Exit;
  B847:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 853;
    D.Invoke(D.Target(4),61);
    Exit;
  B853:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(861); goto B861 end else begin D.Step(859); goto B859 end;
  B859:
    PC := 860;
    D.Enter(8,D.Frame^);
    Exit;
  B860:
    D.ReturnFrame();
    Exit;
  B861:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 870;
    D.Invoke(D.Target(4),28);
    Exit;
  B870:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 877;
    D.Invoke(D.Target(6),4);
    Exit;
  B877:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(885); goto B885 end else begin D.Step(883); goto B883 end;
  B883:
    PC := 884;
    D.Enter(9,D.Frame^);
    Exit;
  B884:
    D.ReturnFrame();
    Exit;
  B885:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+7)] := 0;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+6)] := 0;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+8)] := 0;
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v9)+2)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v10)+18)] := 2147483520;
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v11)+12)] := 2147483520;
    v12 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v12)+16)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v13)+13)] := 2147483520;
    v14 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v14)+17)] := 2147483520;
    v15 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v15)+15)] := 2147483520;
    v16 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v16)+14)] := 2147483520;
    v17 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v17)+4)] := 1953394534;
    v18 := D.Check(D.Frame^+4);
    D.ResultWord(v18);
    PC := 945;
    D.Enter(15,D.Frame^);
    Exit;
  B945:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(950); goto B950 end else begin D.Step(949); goto B949 end;
  B949:
    D.ReturnFrame();
    Exit;
  B950:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 1414418246);
    if v2=0 then begin D.Step(961); goto B961 end else begin D.Step(959); goto B959 end;
  B959:
    PC := 960;
    D.Enter(11,D.Frame^);
    Exit;
  B960:
    D.ReturnFrame();
    Exit;
  B961:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 965;
    D.Enter(15,D.Frame^);
    Exit;
  B965:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(970); goto B970 end else begin D.Step(969); goto B969 end;
  B969:
    D.ReturnFrame();
    Exit;
  B970:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 972;
    D.Enter(15,D.Frame^);
    Exit;
  B972:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(977); goto B977 end else begin D.Step(976); goto B976 end;
  B976:
    D.ReturnFrame();
    Exit;
  B977:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 981;
    D.Enter(15,D.Frame^);
    Exit;
  B981:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(986); goto B986 end else begin D.Step(985); goto B985 end;
  B985:
    D.ReturnFrame();
    Exit;
  B986:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (10));
    D.ResultWord(v2);
    PC := 990;
    D.Enter(15,D.Frame^);
    Exit;
  B990:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(995); goto B995 end else begin D.Step(994); goto B994 end;
  B994:
    D.ReturnFrame();
    Exit;
  B995:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    PC := 999;
    D.Enter(15,D.Frame^);
    Exit;
  B999:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1004); goto B1004 end else begin D.Step(1003); goto B1003 end;
  B1003:
    D.ReturnFrame();
    Exit;
  B1004:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 1008;
    D.Enter(15,D.Frame^);
    Exit;
  B1008:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1013); goto B1013 end else begin D.Step(1012); goto B1012 end;
  B1012:
    D.ReturnFrame();
    Exit;
  B1013:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 1017;
    D.Enter(15,D.Frame^);
    Exit;
  B1017:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1022); goto B1022 end else begin D.Step(1021); goto B1021 end;
  B1021:
    D.ReturnFrame();
    Exit;
  B1022:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 1026;
    D.Enter(15,D.Frame^);
    Exit;
  B1026:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1031); goto B1031 end else begin D.Step(1030); goto B1030 end;
  B1030:
    D.ReturnFrame();
    Exit;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 1035;
    D.Enter(15,D.Frame^);
    Exit;
  B1035:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1040); goto B1040 end else begin D.Step(1039); goto B1039 end;
  B1039:
    D.ReturnFrame();
    Exit;
  B1040:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := v9 and (4);
    if v10=0 then begin D.Step(1140); goto B1140 end else begin D.Step(1056); goto B1056 end;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(64);
    D.ResultWord(0);
    PC := 1066;
    D.Enter(16,D.Frame^);
    Exit;
  B1066:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1071); goto B1071 end else begin D.Step(1070); goto B1070 end;
  B1070:
    D.ReturnFrame();
    Exit;
  B1071:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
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
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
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
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(Int64(v1)+17);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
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
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(Int64(v1)+18);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(256);
    D.ResultWord(v7);
    PC := 1132;
    D.Enter(16,D.Frame^);
    Exit;
  B1132:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1140); goto B1140 end else begin D.Step(1136); goto B1136 end;
  B1136:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1139;
    D.Enter(13,v1);
    Exit;
  B1139:
    D.ReturnFrame();
    Exit;
  B1140:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 1153;
    D.Enter(16,D.Frame^);
    Exit;
  B1153:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1158); goto B1158 end else begin D.Step(1157); goto B1157 end;
  B1157:
    D.ReturnFrame();
    Exit;
  B1158:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(1194); goto B1194 end else begin D.Step(1164); goto B1164 end;
  B1164:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(64);
    D.ResultWord(0);
    PC := 1174;
    D.Enter(16,D.Frame^);
    Exit;
  B1174:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1179); goto B1179 end else begin D.Step(1178); goto B1178 end;
  B1178:
    D.ReturnFrame();
    Exit;
  B1179:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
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
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := 1 and (v2);
    if v3=0 then begin D.Step(1208); goto B1208 end else begin D.Step(1200); goto B1200 end;
  B1200:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(Int64(v1)+9)] := v3;
    begin D.Step(1212); goto B1212 end;
  B1208:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(1212); goto B1212 end;
  B1212:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 1218;
    D.Invoke(D.Target(4),3);
    Exit;
  B1218:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1219, B1252, B1256, B1257;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1219: goto B1219;
      1252: goto B1252;
      1256: goto B1256;
      1257: goto B1257;
    else D.Trap('invalid continuation') end;
  B1219:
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
    PC := 1252;
    D.Enter(14,D.Frame^);
    Exit;
  B1252:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1257); goto B1257 end else begin D.Step(1256); goto B1256 end;
  B1256:
    PC := 1257;
    D.Enter(13,D.Frame^);
    Exit;
  B1257:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1258, B1274, B1279, B1280, B1281, B1287;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1258: goto B1258;
      1274: goto B1274;
      1279: goto B1279;
      1280: goto B1280;
      1281: goto B1281;
      1287: goto B1287;
    else D.Trap('invalid continuation') end;
  B1258:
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
    PC := 1274;
    D.Invoke(D.Target(4),35);
    Exit;
  B1274:
    v1 := D.ExternalWord(D.Target(4),8);
    if v1=0 then begin D.Step(1280); goto B1280 end else begin D.Step(1279); goto B1279 end;
  B1279:
    D.ReturnFrame();
    Exit;
  B1280:
    PC := 1281;
    D.Enter(8,D.Frame^);
    Exit;
  B1281:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 1287;
    D.Invoke(D.Target(4),4);
    Exit;
  B1287:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1288, B1309, B1314, B1315, B1316, B1322;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1288: goto B1288;
      1309: goto B1309;
      1314: goto B1314;
      1315: goto B1315;
      1316: goto B1316;
      1322: goto B1322;
    else D.Trap('invalid continuation') end;
  B1288:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := SarLongInt(v5,2 and 31);
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1309;
    D.Invoke(D.Target(4),33);
    Exit;
  B1309:
    v1 := D.ExternalWord(D.Target(4),8);
    if v1=0 then begin D.Step(1315); goto B1315 end else begin D.Step(1314); goto B1314 end;
  B1314:
    D.ReturnFrame();
    Exit;
  B1315:
    PC := 1316;
    D.Enter(8,D.Frame^);
    Exit;
  B1316:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 1322;
    D.Invoke(D.Target(4),4);
    Exit;
  B1322:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1323, B1339, B1348, B1350, B1351, B1352, B1371, B1379, B1380, B1381, B1389, B1440, B1446, B1447, B1463, B1469, B1473, B1474, B1480, B1484, B1485, B1492, B1496, B1497, B1504, B1508, B1509, B1520, B1524, B1525, B1534, B1538, B1539, B1545, B1551, B1555, B1556, B1562, B1566, B1567, B1572, B1578, B1579, B1584;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1323: goto B1323;
      1339: goto B1339;
      1348: goto B1348;
      1350: goto B1350;
      1351: goto B1351;
      1352: goto B1352;
      1371: goto B1371;
      1379: goto B1379;
      1380: goto B1380;
      1381: goto B1381;
      1389: goto B1389;
      1440: goto B1440;
      1446: goto B1446;
      1447: goto B1447;
      1463: goto B1463;
      1469: goto B1469;
      1473: goto B1473;
      1474: goto B1474;
      1480: goto B1480;
      1484: goto B1484;
      1485: goto B1485;
      1492: goto B1492;
      1496: goto B1496;
      1497: goto B1497;
      1504: goto B1504;
      1508: goto B1508;
      1509: goto B1509;
      1520: goto B1520;
      1524: goto B1524;
      1525: goto B1525;
      1534: goto B1534;
      1538: goto B1538;
      1539: goto B1539;
      1545: goto B1545;
      1551: goto B1551;
      1555: goto B1555;
      1556: goto B1556;
      1562: goto B1562;
      1566: goto B1566;
      1567: goto B1567;
      1572: goto B1572;
      1578: goto B1578;
      1579: goto B1579;
      1584: goto B1584;
    else D.Trap('invalid continuation') end;
  B1323:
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
    if v9<>0 then begin D.ResultWord(1); begin D.Step(1348); goto B1348 end end else begin D.Step(1339); goto B1339 end;
  B1339:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 1953394534);
    D.ResultWord(v3);
    begin D.Step(1348); goto B1348 end;
  B1348:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1352); goto B1352 end else begin D.Step(1350); goto B1350 end;
  B1350:
    PC := 1351;
    D.Enter(11,D.Frame^);
    Exit;
  B1351:
    D.ReturnFrame();
    Exit;
  B1352:
    D.Words[D.Global(3)] := 1;
    v1 := D.Check(D.Frame^+7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v7);
    PC := 1371;
    D.Invoke(D.Target(4),2);
    Exit;
  B1371:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1381); goto B1381 end else begin D.Step(1379); goto B1379 end;
  B1379:
    PC := 1380;
    D.Enter(8,D.Frame^);
    Exit;
  B1380:
    D.ReturnFrame();
    Exit;
  B1381:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 1389;
    D.Invoke(D.Target(4),28);
    Exit;
  B1389:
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
    PC := 1440;
    D.Enter(17,D.Frame^);
    Exit;
  B1440:
    D.Release(10);
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1447); goto B1447 end else begin D.Step(1446); goto B1446 end;
  B1446:
    D.ReturnFrame();
    Exit;
  B1447:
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
    if v10=0 then begin D.Step(1525); goto B1525 end else begin D.Step(1463); goto B1463 end;
  B1463:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1469;
    D.Enter(18,D.Frame^);
    Exit;
  B1469:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1474); goto B1474 end else begin D.Step(1473); goto B1473 end;
  B1473:
    D.ReturnFrame();
    Exit;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1480;
    D.Enter(18,D.Frame^);
    Exit;
  B1480:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1485); goto B1485 end else begin D.Step(1484); goto B1484 end;
  B1484:
    D.ReturnFrame();
    Exit;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1492;
    D.Enter(18,D.Frame^);
    Exit;
  B1492:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1497); goto B1497 end else begin D.Step(1496); goto B1496 end;
  B1496:
    D.ReturnFrame();
    Exit;
  B1497:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1504;
    D.Enter(18,D.Frame^);
    Exit;
  B1504:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1509); goto B1509 end else begin D.Step(1508); goto B1508 end;
  B1508:
    D.ReturnFrame();
    Exit;
  B1509:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1520;
    D.Enter(18,D.Frame^);
    Exit;
  B1520:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1525); goto B1525 end else begin D.Step(1524); goto B1524 end;
  B1524:
    D.ReturnFrame();
    Exit;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 1534;
    D.Enter(18,D.Frame^);
    Exit;
  B1534:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1539); goto B1539 end else begin D.Step(1538); goto B1538 end;
  B1538:
    D.ReturnFrame();
    Exit;
  B1539:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1545); goto B1545 end;
  B1545:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1551;
    D.Enter(18,D.Frame^);
    Exit;
  B1551:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1556); goto B1556 end else begin D.Step(1555); goto B1555 end;
  B1555:
    D.ReturnFrame();
    Exit;
  B1556:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1562;
    D.Enter(18,D.Frame^);
    Exit;
  B1562:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1566); goto B1566 end;
  B1566:
    D.ReturnFrame();
    Exit;
  B1567:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 1572;
    D.Invoke(D.Target(4),3);
    Exit;
  B1572:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1584); goto B1584 end else begin D.Step(1578); goto B1578 end;
  B1578:
    PC := 1579;
    D.Enter(8,D.Frame^);
    Exit;
  B1579:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 1584;
    D.Invoke(D.Target(4),4);
    Exit;
  B1584:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1585, B1596, B1606, B1616, B1626, B1636, B1647;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1585: goto B1585;
      1596: goto B1596;
      1606: goto B1606;
      1616: goto B1616;
      1626: goto B1626;
      1636: goto B1636;
      1647: goto B1647;
    else D.Trap('invalid continuation') end;
  B1585:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+18);
    D.ResultWord(v3);
    D.ResultWord(256);
    PC := 1596;
    D.Invoke(D.Target(6),5);
    Exit;
  B1596:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (15));
    D.ResultWord(v3);
    D.ResultWord(64);
    PC := 1606;
    D.Invoke(D.Target(6),5);
    Exit;
  B1606:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+17);
    D.ResultWord(v3);
    D.ResultWord(64);
    PC := 1616;
    D.Invoke(D.Target(6),5);
    Exit;
  B1616:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    D.ResultWord(64);
    PC := 1626;
    D.Invoke(D.Target(6),5);
    Exit;
  B1626:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (14));
    D.ResultWord(v3);
    D.ResultWord(64);
    PC := 1636;
    D.Invoke(D.Target(6),5);
    Exit;
  B1636:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (13));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1647;
    D.Invoke(D.Target(6),6);
    Exit;
  B1647:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1648, B1669, B1678, B1680, B1681, B1682, B1691, B1692, B1700, B1706, B1708, B1709, B1710, B1757, B1763, B1764, B1766, B1767, B1776, B1782, B1783, B1785, B1786, B1795, B1801, B1802, B1804, B1805, B1814, B1820, B1821, B1823, B1824, B1833, B1839, B1840, B1842, B1843, B1854, B1860, B1861, B1863, B1864, B1873, B1883, B1892, B1902, B1907, B1919, B1944, B1967, B1984, B1989, B1995, B2022, B2026, B2052, B2074, B2080, B2087, B2090, B2111, B2117, B2125, B2138, B2149, B2162, B2179, B2186, B2194, B2199, B2205, B2215, B2220, B2226, B2229, B2293, B2298, B2302, B2316, B2330, B2351, B2357, B2360, B2366, B2380, B2408, B2412, B2417, B2420, B2442, B2458, B2480, B2486, B2487, B2489;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      1648: goto B1648;
      1669: goto B1669;
      1678: goto B1678;
      1680: goto B1680;
      1681: goto B1681;
      1682: goto B1682;
      1691: goto B1691;
      1692: goto B1692;
      1700: goto B1700;
      1706: goto B1706;
      1708: goto B1708;
      1709: goto B1709;
      1710: goto B1710;
      1757: goto B1757;
      1763: goto B1763;
      1764: goto B1764;
      1766: goto B1766;
      1767: goto B1767;
      1776: goto B1776;
      1782: goto B1782;
      1783: goto B1783;
      1785: goto B1785;
      1786: goto B1786;
      1795: goto B1795;
      1801: goto B1801;
      1802: goto B1802;
      1804: goto B1804;
      1805: goto B1805;
      1814: goto B1814;
      1820: goto B1820;
      1821: goto B1821;
      1823: goto B1823;
      1824: goto B1824;
      1833: goto B1833;
      1839: goto B1839;
      1840: goto B1840;
      1842: goto B1842;
      1843: goto B1843;
      1854: goto B1854;
      1860: goto B1860;
      1861: goto B1861;
      1863: goto B1863;
      1864: goto B1864;
      1873: goto B1873;
      1883: goto B1883;
      1892: goto B1892;
      1902: goto B1902;
      1907: goto B1907;
      1919: goto B1919;
      1944: goto B1944;
      1967: goto B1967;
      1984: goto B1984;
      1989: goto B1989;
      1995: goto B1995;
      2022: goto B2022;
      2026: goto B2026;
      2052: goto B2052;
      2074: goto B2074;
      2080: goto B2080;
      2087: goto B2087;
      2090: goto B2090;
      2111: goto B2111;
      2117: goto B2117;
      2125: goto B2125;
      2138: goto B2138;
      2149: goto B2149;
      2162: goto B2162;
      2179: goto B2179;
      2186: goto B2186;
      2194: goto B2194;
      2199: goto B2199;
      2205: goto B2205;
      2215: goto B2215;
      2220: goto B2220;
      2226: goto B2226;
      2229: goto B2229;
      2293: goto B2293;
      2298: goto B2298;
      2302: goto B2302;
      2316: goto B2316;
      2330: goto B2330;
      2351: goto B2351;
      2357: goto B2357;
      2360: goto B2360;
      2366: goto B2366;
      2380: goto B2380;
      2408: goto B2408;
      2412: goto B2412;
      2417: goto B2417;
      2420: goto B2420;
      2442: goto B2442;
      2458: goto B2458;
      2480: goto B2480;
      2486: goto B2486;
      2487: goto B2487;
      2489: goto B2489;
    else D.Trap('invalid continuation') end;
  B1648:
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
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1678); goto B1678 end end else begin D.Step(1669); goto B1669 end;
  B1669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 1953394534);
    D.ResultWord(v3);
    begin D.Step(1678); goto B1678 end;
  B1678:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1682); goto B1682 end else begin D.Step(1680); goto B1680 end;
  B1680:
    PC := 1681;
    D.Enter(11,D.Frame^);
    Exit;
  B1681:
    D.ReturnFrame();
    Exit;
  B1682:
    D.Words[D.Global(3)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(1692); goto B1692 end else begin D.Step(1691); goto B1691 end;
  B1691:
    D.ReturnFrame();
    Exit;
  B1692:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 32);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1706); goto B1706 end end else begin D.Step(1700); goto B1700 end;
  B1700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 32);
    D.ResultWord(v3);
    begin D.Step(1706); goto B1706 end;
  B1706:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1710); goto B1710 end else begin D.Step(1708); goto B1708 end;
  B1708:
    PC := 1709;
    D.Enter(10,D.Frame^);
    Exit;
  B1709:
    D.ReturnFrame();
    Exit;
  B1710:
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
    PC := 1757;
    D.Invoke(D.Target(6),4);
    Exit;
  B1757:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1767); goto B1767 end else begin D.Step(1763); goto B1763 end;
  B1763:
    PC := 1764;
    D.Enter(9,D.Frame^);
    Exit;
  B1764:
    PC := 1766;
    D.Enter(19,D.Frame^);
    Exit;
  B1766:
    D.ReturnFrame();
    Exit;
  B1767:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 1776;
    D.Invoke(D.Target(6),4);
    Exit;
  B1776:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1786); goto B1786 end else begin D.Step(1782); goto B1782 end;
  B1782:
    PC := 1783;
    D.Enter(9,D.Frame^);
    Exit;
  B1783:
    PC := 1785;
    D.Enter(19,D.Frame^);
    Exit;
  B1785:
    D.ReturnFrame();
    Exit;
  B1786:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+17);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 1795;
    D.Invoke(D.Target(6),4);
    Exit;
  B1795:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1805); goto B1805 end else begin D.Step(1801); goto B1801 end;
  B1801:
    PC := 1802;
    D.Enter(9,D.Frame^);
    Exit;
  B1802:
    PC := 1804;
    D.Enter(19,D.Frame^);
    Exit;
  B1804:
    D.ReturnFrame();
    Exit;
  B1805:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (15));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 1814;
    D.Invoke(D.Target(6),4);
    Exit;
  B1814:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1824); goto B1824 end else begin D.Step(1820); goto B1820 end;
  B1820:
    PC := 1821;
    D.Enter(9,D.Frame^);
    Exit;
  B1821:
    PC := 1823;
    D.Enter(19,D.Frame^);
    Exit;
  B1823:
    D.ReturnFrame();
    Exit;
  B1824:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (14));
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 1833;
    D.Invoke(D.Target(6),4);
    Exit;
  B1833:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1843); goto B1843 end else begin D.Step(1839); goto B1839 end;
  B1839:
    PC := 1840;
    D.Enter(9,D.Frame^);
    Exit;
  B1840:
    PC := 1842;
    D.Enter(19,D.Frame^);
    Exit;
  B1842:
    D.ReturnFrame();
    Exit;
  B1843:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1854;
    D.Invoke(D.Target(6),6);
    Exit;
  B1854:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1864); goto B1864 end else begin D.Step(1860); goto B1860 end;
  B1860:
    PC := 1861;
    D.Enter(9,D.Frame^);
    Exit;
  B1861:
    PC := 1863;
    D.Enter(19,D.Frame^);
    Exit;
  B1863:
    D.ReturnFrame();
    Exit;
  B1864:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 1873;
    D.Invoke(D.Target(2),5);
    Exit;
  B1873:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 1883;
    D.Invoke(D.Target(2),5);
    Exit;
  B1883:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 1892;
    D.Invoke(D.Target(2),5);
    Exit;
  B1892:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+17)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 1902;
    D.Invoke(D.Target(2),5);
    Exit;
  B1902:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1907;
    D.Invoke(D.Target(2),5);
    Exit;
  B1907:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+18)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 1919;
    D.Invoke(D.Target(2),6);
    Exit;
  B1919:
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
    if v9=0 then begin PC := 2546; Exit end else begin D.Step(1944); goto B1944 end;
  B1944:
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
    if v14=0 then begin D.Step(2026); goto B2026 end else begin D.Step(1967); goto B1967 end;
  B1967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+14)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+22)] := v4;
    v5 := Ord(v4 > 32);
    if v5=0 then begin D.Step(1989); goto B1989 end else begin D.Step(1984); goto B1984 end;
  B1984:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(2052); goto B2052 end;
  B1989:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2022); goto B2022 end else begin D.Step(1995); goto B1995 end;
  B1995:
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
    begin D.Step(2052); goto B2052 end;
  B2022:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2052); goto B2052 end;
  B2026:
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
    begin D.Step(2052); goto B2052 end;
  B2052:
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
    if v6=0 then begin D.Step(2111); goto B2111 end else begin D.Step(2074); goto B2074 end;
  B2074:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2090); goto B2090 end else begin D.Step(2080); goto B2080 end;
  B2080:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := v2 and (v3);
    if v4=0 then begin D.Step(2090); goto B2090 end else begin D.Step(2087); goto B2087 end;
  B2087:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+18)] := v1;
    begin D.Step(2090); goto B2090 end;
  B2090:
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
    if v11=0 then begin D.Step(2074); goto B2074 end else begin D.Step(2111); goto B2111 end;
  B2111:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2138); goto B2138 end else begin D.Step(2117); goto B2117 end;
  B2117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := 1 and (v2);
    if v3=0 then begin PC := 2535; Exit end else begin D.Step(2125); goto B2125 end;
  B2125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+14)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    begin PC := 2535; Exit end;
  B2138:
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
    begin D.Step(2149); goto B2149 end;
  B2149:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+19);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := v4 and (v5);
    if v6=0 then begin D.Step(2149); goto B2149 end else begin D.Step(2162); goto B2162 end;
  B2162:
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
    begin D.Step(2179); goto B2179 end;
  B2179:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2199); goto B2199 end else begin D.Step(2186); goto B2186 end;
  B2186:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    v4 := v1 and (v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2199); goto B2199 end else begin D.Step(2194); goto B2194 end;
  B2194:
    v1 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2179); goto B2179 end;
  B2199:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2220); goto B2220 end else begin D.Step(2205); goto B2205 end;
  B2205:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := LongInt(Int64(v2) - (1));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := v1 and (v4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2220); goto B2220 end else begin D.Step(2215); goto B2215 end;
  B2215:
    v1 := D.Check(D.Frame^+22);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2199); goto B2199 end;
  B2220:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2229); goto B2229 end else begin D.Step(2226); goto B2226 end;
  B2226:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    begin D.Step(2229); goto B2229 end;
  B2229:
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
    begin D.Step(2293); goto B2293 end;
  B2293:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2302); goto B2302 end else begin D.Step(2298); goto B2298 end;
  B2298:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(2417); goto B2417 end;
  B2302:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+15)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := D.Words[D.Check(D.Frame^+22)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2412); goto B2412 end else begin D.Step(2316); goto B2316 end;
  B2316:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+15)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := D.Words[D.Check(D.Frame^+23)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2412); goto B2412 end else begin D.Step(2330); goto B2330 end;
  B2330:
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
    begin D.Step(2351); goto B2351 end;
  B2351:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2408); goto B2408 end else begin D.Step(2357); goto B2357 end;
  B2357:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(2408); goto B2408 end else begin D.Step(2360); goto B2360 end;
  B2360:
    v1 := D.Words[D.Check(D.Frame^+24)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2366;
    D.Invoke(D.Target(2),5);
    Exit;
  B2366:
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
    PC := 2380;
    D.Invoke(D.Target(2),5);
    Exit;
  B2380:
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
    begin D.Step(2351); goto B2351 end;
  B2408:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2417); goto B2417 end else begin D.Step(2412); goto B2412 end;
  B2412:
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2293); goto B2293 end;
  B2417:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(2442); goto B2442 end else begin D.Step(2420); goto B2420 end;
  B2420:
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
    begin PC := 2535; Exit end;
  B2442:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := LongInt(Cardinal(v7) shl (5 and 31));
    v9 := Ord(v5 > v8);
    if v9=0 then begin PC := 2490; Exit end else begin D.Step(2458); goto B2458 end;
  B2458:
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
    PC := 2480;
    D.Invoke(D.Target(6),6);
    Exit;
  B2480:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin PC := 2490; Exit end else begin D.Step(2486); goto B2486 end;
  B2486:
    PC := 2487;
    D.Enter(9,D.Frame^);
    Exit;
  B2487:
    PC := 2489;
    D.Enter(19,D.Frame^);
    Exit;
  B2489:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5_1;
  label B2490, B2512, B2535, B2546, B2560, B2566, B2567, B2569, B2570, B2580, B2587, B2590;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2490: goto B2490;
      2512: goto B2512;
      2535: goto B2535;
      2546: goto B2546;
      2560: goto B2560;
      2566: goto B2566;
      2567: goto B2567;
      2569: goto B2569;
      2570: goto B2570;
      2580: goto B2580;
      2587: goto B2587;
      2590: goto B2590;
    else D.Trap('invalid continuation') end;
  B2490:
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
    begin D.Step(2512); goto B2512 end;
  B2512:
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
    if v11=0 then begin D.Step(2512); goto B2512 end else begin D.Step(2535); goto B2535 end;
  B2535:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin PC := 1944; Exit end else begin D.Step(2546); goto B2546 end;
  B2546:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Check(Int64(v3)+31);
    v5 := SarLongInt(v4,5 and 31);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 2560;
    D.Invoke(D.Target(6),6);
    Exit;
  B2560:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2570); goto B2570 end else begin D.Step(2566); goto B2566 end;
  B2566:
    PC := 2567;
    D.Enter(9,D.Frame^);
    Exit;
  B2567:
    PC := 2569;
    D.Enter(19,D.Frame^);
    Exit;
  B2569:
    D.ReturnFrame();
    Exit;
  B2570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2580;
    D.Invoke(D.Target(6),5);
    Exit;
  B2580:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2590); goto B2590 end else begin D.Step(2587); goto B2587 end;
  B2587:
    D.Trap('TRAP 72');
    Exit;
  B2590:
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
  label B2619, B2627, B2636, B2638, B2639, B2640, B2650, B2651, B2659, B2665, B2667, B2668, B2688, B2694, B2695, B2696, B2701, B2716, B2784, B2789, B2793, B2814, B2816, B2823, B2827, B2837, B2850, B2855, B2865, B2875;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      2619: goto B2619;
      2627: goto B2627;
      2636: goto B2636;
      2638: goto B2638;
      2639: goto B2639;
      2640: goto B2640;
      2650: goto B2650;
      2651: goto B2651;
      2659: goto B2659;
      2665: goto B2665;
      2667: goto B2667;
      2668: goto B2668;
      2688: goto B2688;
      2694: goto B2694;
      2695: goto B2695;
      2696: goto B2696;
      2701: goto B2701;
      2716: goto B2716;
      2784: goto B2784;
      2789: goto B2789;
      2793: goto B2793;
      2814: goto B2814;
      2816: goto B2816;
      2823: goto B2823;
      2827: goto B2827;
      2837: goto B2837;
      2850: goto B2850;
      2855: goto B2855;
      2865: goto B2865;
      2875: goto B2875;
    else D.Trap('invalid continuation') end;
  B2619:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2636); goto B2636 end end else begin D.Step(2627); goto B2627 end;
  B2627:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 1953394534);
    D.ResultWord(v3);
    begin D.Step(2636); goto B2636 end;
  B2636:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2640); goto B2640 end else begin D.Step(2638); goto B2638 end;
  B2638:
    PC := 2639;
    D.Enter(11,D.Frame^);
    Exit;
  B2639:
    D.ReturnFrame();
    Exit;
  B2640:
    D.Words[D.Global(3)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (4);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2651); goto B2651 end else begin D.Step(2650); goto B2650 end;
  B2650:
    D.ReturnFrame();
    Exit;
  B2651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 32);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2665); goto B2665 end end else begin D.Step(2659); goto B2659 end;
  B2659:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 32);
    D.ResultWord(v3);
    begin D.Step(2665); goto B2665 end;
  B2665:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2668); goto B2668 end else begin D.Step(2667); goto B2667 end;
  B2667:
    D.ReturnFrame();
    Exit;
  B2668:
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
    PC := 2688;
    D.Invoke(D.Target(6),4);
    Exit;
  B2688:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2696); goto B2696 end else begin D.Step(2694); goto B2694 end;
  B2694:
    PC := 2695;
    D.Enter(9,D.Frame^);
    Exit;
  B2695:
    D.ReturnFrame();
    Exit;
  B2696:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2701;
    D.Invoke(D.Target(2),3);
    Exit;
  B2701:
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
    if v6=0 then begin D.Step(2850); goto B2850 end else begin D.Step(2716); goto B2716 end;
  B2716:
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
    if v29=0 then begin D.Step(2816); goto B2816 end else begin D.Step(2784); goto B2784 end;
  B2784:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2816); goto B2816 end else begin D.Step(2789); goto B2789 end;
  B2789:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(2793); goto B2793 end;
  B2793:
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
    if v12=0 then begin D.Step(2793); goto B2793 end else begin D.Step(2814); goto B2814 end;
  B2814:
    begin D.Step(2837); goto B2837 end;
  B2816:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := 1 and (v2);
    if v3=0 then begin D.Step(2837); goto B2837 end else begin D.Step(2823); goto B2823 end;
  B2823:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2837); goto B2837 end else begin D.Step(2827); goto B2827 end;
  B2827:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    begin D.Step(2837); goto B2837 end;
  B2837:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2716); goto B2716 end else begin D.Step(2850); goto B2850 end;
  B2850:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2875); goto B2875 end else begin D.Step(2855); goto B2855 end;
  B2855:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    D.ResultWord(256);
    PC := 2865;
    D.Invoke(D.Target(6),5);
    Exit;
  B2865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2875;
    D.Invoke(D.Target(6),5);
    Exit;
  B2875:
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
  label B2892, B2898, B2907, B2909, B2910, B2911, B2916, B2925, B2927, B2928, B2929, B2932;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2892: goto B2892;
      2898: goto B2898;
      2907: goto B2907;
      2909: goto B2909;
      2910: goto B2910;
      2911: goto B2911;
      2916: goto B2916;
      2925: goto B2925;
      2927: goto B2927;
      2928: goto B2928;
      2929: goto B2929;
      2932: goto B2932;
    else D.Trap('invalid continuation') end;
  B2892:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2907); goto B2907 end end else begin D.Step(2898); goto B2898 end;
  B2898:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 1953394534);
    D.ResultWord(v3);
    begin D.Step(2907); goto B2907 end;
  B2907:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2911); goto B2911 end else begin D.Step(2909); goto B2909 end;
  B2909:
    PC := 2910;
    D.Enter(11,D.Frame^);
    Exit;
  B2910:
    D.ReturnFrame();
    Exit;
  B2911:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2925); goto B2925 end end else begin D.Step(2916); goto B2916 end;
  B2916:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 1953394534);
    D.ResultWord(v3);
    begin D.Step(2925); goto B2925 end;
  B2925:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2929); goto B2929 end else begin D.Step(2927); goto B2927 end;
  B2927:
    PC := 2928;
    D.Enter(11,D.Frame^);
    Exit;
  B2928:
    D.ReturnFrame();
    Exit;
  B2929:
    D.Trap('TRAP 72');
    Exit;
  B2932:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2933;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2933: goto B2933;
    else D.Trap('invalid continuation') end;
  B2933:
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
  label B2939, B2975, B2986, B2997, B3008, B3020, B3032;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2939: goto B2939;
      2975: goto B2975;
      2986: goto B2986;
      2997: goto B2997;
      3008: goto B3008;
      3020: goto B3020;
      3032: goto B3032;
    else D.Trap('invalid continuation') end;
  B2939:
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
    v7 := D.Pool()+5;
    D.ResultWord(v7);
    D.ResultWord(333);
    PC := 2975;
    D.Enter(20,D.Frame^);
    Exit;
  B2975:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Pool()+339;
    D.ResultWord(v5);
    D.ResultWord(63);
    PC := 2986;
    D.Enter(20,D.Frame^);
    Exit;
  B2986:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+14)] := v2;
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Pool()+467;
    D.ResultWord(v5);
    D.ResultWord(63);
    PC := 2997;
    D.Enter(20,D.Frame^);
    Exit;
  B2997:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+15)] := v2;
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Pool()+531;
    D.ResultWord(v5);
    D.ResultWord(63);
    PC := 3008;
    D.Enter(20,D.Frame^);
    Exit;
  B3008:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+16)] := v2;
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Pool()+595;
    D.ResultWord(v5);
    D.ResultWord(255);
    PC := 3020;
    D.Enter(20,D.Frame^);
    Exit;
  B3020:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+18)] := v2;
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Pool()+403;
    D.ResultWord(v5);
    D.ResultWord(63);
    PC := 3032;
    D.Enter(20,D.Frame^);
    Exit;
  B3032:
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
    749..796: Routine16;
    797..1218: Routine14;
    1219..1257: Routine3;
    1258..1287: Routine17;
    1288..1322: Routine18;
    1323..1584: Routine4;
    1585..1647: Routine19;
    1648..2489: Routine5;
    2490..2590: Routine5_1;
    2619..2875: Routine6;
    2892..2932: Routine7;
    2933..2933: Routine20;
    2939..3032: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

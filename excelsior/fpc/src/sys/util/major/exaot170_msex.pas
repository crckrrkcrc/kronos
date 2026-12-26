unit ExAot170_msex;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/msex.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init170(var Image: TCodeModule);
procedure Run170(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init170(var Image: TCodeModule);
  const DataBytes: array[0..3943] of Byte = (
    109,115,101,120,0,0,0,0,37,37,115,92,110,0,0,0,37,37,124,52,56,46,52,56,115,0,0,0,37,124,52,56,
    46,52,56,115,0,0,0,0,37,124,52,56,46,52,56,115,0,0,0,0,37,115,0,0,37,115,0,0,200,2,0,0,
    205,2,0,0,210,2,0,0,0,0,0,0,37,115,32,32,0,0,0,0,47,0,0,0,37,45,42,46,42,115,0,0,
    37,45,42,46,42,115,0,0,0,0,0,0,37,99,0,0,37,99,0,0,37,99,0,0,47,100,101,118,47,102,100,48,
    0,0,0,0,114,119,0,0,105,115,110,96,116,32,100,105,115,107,32,100,101,118,105,99,101,32,34,37,115,34,0,0,
    114,101,97,100,32,34,37,115,34,0,0,0,73,108,108,101,103,97,108,32,77,83,68,79,83,32,104,101,97,100,101,114,
    32,37,48,51,104,104,32,40,69,66,104,32,111,114,32,69,57,104,32,101,120,112,101,99,116,101,100,41,0,0,0,0,
    235,62,144,80,67,32,84,111,111,108,115,0,2,2,1,0,2,112,0,208,2,253,2,0,9,0,2,0,0,0,0,0,
    0,0,0,0,15,0,0,0,0,1,0,0,0,0,0,0,0,0,6,0,1,4,12,0,0,0,0,0,0,0,0,0,
    250,252,51,192,142,208,188,0,124,54,197,54,120,0,30,86,142,192,141,62,32,124,185,11,0,172,38,128,61,0,116,3,
    38,138,5,170,226,243,51,192,142,216,163,122,0,199,6,120,0,32,124,251,205,19,115,3,233,180,0,138,46,48,124,138,
    14,50,124,138,54,49,124,178,0,187,0,5,184,1,2,205,19,114,229,141,54,98,125,139,251,185,11,0,243,166,117,13,
    191,32,5,185,11,0,243,166,116,26,233,137,0,141,54,120,125,139,251,185,11,0,243,166,117,124,191,32,5,185,11,0,
    243,166,117,114,51,210,161,28,5,247,54,11,124,254,192,162,56,124,187,0,7,138,46,51,124,138,14,53,124,138,54,52,
    124,178,0,161,24,124,42,193,254,192,80,180,2,205,19,88,114,61,40,6,56,124,118,26,180,0,82,247,38,11,124,90,
    3,216,177,1,254,198,58,54,26,124,114,215,254,197,182,0,235,209,205,17,208,192,208,192,37,3,0,117,1,64,64,139,
    200,184,0,0,178,0,139,30,54,124,234,0,0,112,0,141,54,142,125,235,5,144,141,54,162,125,172,10,192,116,9,187,
    7,0,180,14,205,16,235,242,141,30,194,125,59,243,119,4,139,243,235,230,50,228,205,22,143,6,120,0,143,6,122,0,
    205,25,73,66,77,66,73,79,32,32,67,79,77,73,66,77,68,79,83,32,32,67,79,77,73,79,32,32,32,32,32,32,
    83,89,83,77,83,68,79,83,32,32,32,83,89,83,10,13,68,105,115,107,32,66,111,111,116,32,70,97,105,108,117,114,
    101,0,10,13,78,111,110,45,83,121,115,116,101,109,32,100,105,115,107,32,111,114,32,100,105,115,107,32,101,114,114,111,
    114,0,10,13,82,101,112,108,97,99,101,32,97,110,100,32,112,114,101,115,115,32,97,110,121,32,107,101,121,32,119,104,
    101,110,32,114,101,97,100,121,10,13,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,85,170,
    253,255,255,3,64,0,5,96,0,7,128,0,9,160,0,11,192,0,13,224,0,15,0,1,17,32,1,19,64,1,21,96,
    1,23,128,1,25,160,1,27,192,1,29,224,1,31,0,2,33,32,2,35,64,2,37,96,2,255,143,2,41,160,2,43,
    192,2,45,224,2,47,0,3,49,32,3,51,64,3,53,96,3,55,128,3,57,160,3,59,192,3,61,224,3,63,0,4,
    65,32,4,67,64,4,69,96,4,71,128,4,73,160,4,75,240,255,255,255,255,79,176,7,81,32,5,111,144,7,85,96,
    5,255,143,5,89,160,5,91,192,5,93,224,5,255,15,6,97,32,6,99,64,6,101,96,6,103,128,6,105,160,6,107,
    224,6,109,240,255,255,15,7,113,240,255,255,255,255,117,240,255,119,128,7,255,175,7,255,207,7,125,240,255,0,0,0,
    253,255,255,3,64,0,5,96,0,7,128,0,9,160,0,11,192,0,13,224,0,15,0,1,17,32,1,19,64,1,21,96,
    1,23,128,1,25,160,1,27,192,1,29,224,1,31,0,2,33,32,2,35,64,2,37,96,2,255,143,2,41,160,2,43,
    192,2,45,224,2,47,0,3,49,32,3,51,64,3,53,96,3,55,128,3,57,160,3,59,192,3,61,224,3,63,0,4,
    65,32,4,67,64,4,69,96,4,71,128,4,73,160,4,75,240,255,255,255,255,79,176,7,81,32,5,111,144,7,85,96,
    5,255,143,5,89,160,5,91,192,5,93,224,5,255,15,6,97,32,6,99,64,6,101,96,6,103,128,6,105,160,6,107,
    224,6,109,240,255,255,15,7,113,240,255,255,255,255,117,240,255,119,128,7,255,175,7,255,207,7,125,240,255,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    83,101,108,101,99,116,32,100,105,115,107,32,100,101,110,115,105,116,121,0,0,0,0,0,91,51,54,48,75,93,0,0,
    91,55,50,48,75,93,0,0,65,108,108,32,100,97,116,97,32,111,110,32,116,104,101,32,100,105,115,107,32,119,105,108,
    108,32,98,101,32,100,101,115,116,114,111,105,101,100,0,0,97,114,101,32,121,111,117,32,114,101,97,108,121,32,115,117,
    114,101,63,0,91,89,101,115,93,0,0,0,91,78,111,93,0,0,0,0,37,124,52,56,115,0,0,0,73,108,108,101,
    103,97,108,32,70,105,108,101,115,32,65,108,108,111,99,97,116,105,111,110,32,84,97,98,108,101,33,0,0,0,0,0,
    0,0,0,0,32,37,45,51,50,115,0,0,32,37,51,50,115,0,0,0,32,32,0,0,60,32,0,0,32,62,0,0,
    60,0,0,0,62,0,0,0,0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,
    24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,
    56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,
    88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,
    120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,
    152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,
    184,185,186,187,188,189,190,191,238,160,161,230,164,165,228,163,229,168,169,170,171,172,173,174,175,239,224,225,226,227,166,162,
    236,235,167,232,237,233,231,234,158,128,129,150,132,133,148,131,149,136,137,138,139,140,141,142,143,159,144,145,146,147,134,130,
    156,155,135,152,157,153,151,154,0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,
    24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,
    56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,
    88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,
    120,121,122,123,124,125,126,127,225,226,247,231,228,229,246,250,233,234,235,236,237,238,239,240,242,243,244,245,230,232,227,254,
    251,253,255,249,248,252,224,241,193,194,215,199,196,197,214,218,201,202,203,204,205,206,207,208,176,177,178,179,180,181,182,183,
    184,185,186,187,188,189,190,191,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,
    216,217,218,219,220,221,222,223,210,211,212,213,198,200,195,222,219,221,223,217,216,220,192,209,240,241,242,243,244,245,246,247,
    248,249,250,251,252,253,254,255,0,0,0,0,119,0,0,0,83,117,99,104,32,102,105,108,101,32,97,108,114,101,97,100,
    121,32,101,120,105,115,116,0,91,79,118,101,114,119,114,105,116,101,93,0,91,83,107,105,112,93,0,0,0,0,0,0,
    119,0,0,0,114,0,0,0,0,0,0,0,114,0,0,0,111,112,101,110,32,34,37,115,34,0,0,0,83,117,99,104,
    32,102,105,108,101,32,97,108,114,101,97,100,121,32,101,120,105,115,116,0,91,79,118,101,114,119,114,105,116,101,93,0,
    91,83,107,105,112,93,0,0,0,0,0,0,110,111,32,102,114,101,101,32,101,110,116,114,121,32,102,111,114,32,34,37,
    115,34,0,0,110,111,32,115,112,97,99,101,32,102,111,114,32,34,37,115,34,0,0,0,110,111,32,115,112,97,99,101,
    32,102,111,114,32,34,37,115,34,0,0,0,32,37,51,100,0,0,0,0,32,37,51,100,44,37,48,51,100,0,0,0,
    32,37,100,44,37,48,51,100,44,37,48,51,100,0,0,0,37,115,32,98,121,116,101,115,32,105,110,32,37,100,32,102,
    105,108,101,115,0,0,0,0,37,115,32,98,121,116,101,115,32,102,114,101,101,0,0,0,110,111,32,118,111,108,117,109,
    101,0,0,0,37,45,51,50,46,51,50,115,0,0,0,0,67,111,112,121,32,37,100,32,115,101,108,101,99,116,101,100,
    32,102,105,108,101,115,63,0,40,116,101,120,116,41,0,0,91,89,101,115,93,0,0,0,91,78,111,93,0,0,0,0,
    40,98,105,110,41,0,0,0,91,89,101,115,93,0,0,0,91,78,111,93,0,0,0,0,77,83,47,68,79,83,0,0,
    69,120,99,101,108,115,105,111,114,0,0,0,67,111,112,121,32,37,115,32,102,105,108,101,32,34,37,115,34,32,116,111,
    32,40,116,101,120,116,41,0,67,111,112,121,32,37,115,32,102,105,108,101,32,34,37,115,34,32,116,111,32,40,98,105,
    110,41,0,0,91,89,101,115,93,0,0,0,91,78,111,93,0,0,0,0,99,97,110,96,116,32,108,111,111,107,117,112,
    32,34,37,115,34,0,0,0,99,97,110,96,116,32,114,101,109,111,118,101,32,34,37,115,34,0,0,0,82,101,109,111,
    118,101,32,37,100,32,115,101,108,101,99,116,101,100,32,102,105,108,101,115,63,32,0,0,0,0,0,0,91,89,101,115,
    93,0,0,0,91,78,111,93,0,0,0,0,82,101,109,111,118,101,32,102,105,108,101,32,34,37,115,34,63,32,0,0,
    0,0,0,0,91,89,101,115,93,0,0,0,91,78,111,93,0,0,0,0,0,0,0,0,47,0,0,0,37,45,42,46,
    42,115,0,0,73,32,119,111,110,100,101,114,32,89,111,117,32,114,101,97,108,121,32,40,33,41,32,119,97,110,116,32,
    116,111,32,81,85,73,84,0,116,104,105,115,32,98,101,97,117,116,105,102,117,108,108,32,97,110,100,32,112,111,119,101,
    114,102,117,108,108,32,116,111,111,108,33,0,91,89,101,115,93,0,0,0,91,83,111,114,114,121,93,0,91,78,101,118,
    101,114,93,0,46,46,0,0,0,0,0,0,114,119,120,0,0,0,0,0,37,115,0,0,32,37,45,51,50,115,0,0,
    32,32,0,0,32,37,45,51,50,115,0,0,0,0,0,0,32,0,0,0,59,39,0,0,195,38,0,0,195,38,0,0,
    195,38,0,0,55,39,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,
    195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,59,39,0,0,
    195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,
    195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,51,39,0,0,195,38,0,0,
    195,38,0,0,40,39,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,
    195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,
    195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,
    195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,34,39,0,0,195,38,0,0,195,38,0,0,
    195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,
    195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,
    195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,
    195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,34,39,0,0,195,38,0,0,195,38,0,0,
    195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,
    195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,
    195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,75,39,0,0,71,39,0,0,113,39,0,0,109,39,0,0,
    79,39,0,0,92,39,0,0,63,39,0,0,67,39,0,0,195,38,0,0,105,39,0,0,195,38,0,0,195,38,0,0,
    195,38,0,0,195,38,0,0,195,38,0,0,195,38,0,0,6,39,0,0,16,39,0,0,195,38,0,0,20,39,0,0,
    25,39,0,0,195,38,0,0,195,38,0,0,30,39,0,0,195,38,0,0,117,39,0,0,195,38,0,0,195,38,0,0,
    195,38,0,0,195,38,0,0,195,38,0,0,55,39,0,0,77,83,47,68,79,83,0,0,69,120,99,101,108,115,105,111,
    114,0,0,0,77,83,47,68,79,83,32,60,45,32,101,120,99,104,97,110,103,101,32,45,62,32,69,120,99,101,108,115,
    105,111,114,0,73,110,115,0,115,101,108,101,99,116,47,100,101,115,101,108,101,99,116,0,32,42,32,0,115,101,108,101,
    99,116,32,97,108,108,0,0,32,45,32,0,100,101,115,101,108,101,99,116,32,97,108,108,0,0,0,0,84,65,66,0,
    99,104,97,110,103,101,32,112,97,110,101,108,0,0,0,0,32,73,32,0,105,110,105,116,105,97,108,105,122,101,32,118,
    111,108,117,109,101,0,0,0,104,97,99,107,101,100,32,98,121,32,76,101,111,32,49,49,45,65,112,114,45,57,49,0,
    70,49,0,0,32,72,101,108,112,32,0,0,70,50,0,0,32,72,105,100,100,101,110,32,0,0,0,0,70,52,0,0,
    32,67,111,112,121,84,120,116,32,0,0,0,70,53,0,0,32,67,111,112,121,32,0,0,70,54,0,0,32,82,101,110,
    97,109,101,32,0,0,0,0,70,55,0,0,32,77,107,100,105,114,32,0,70,56,0,0,32,68,101,108,32,0,0,0,
    70,49,48,0,32,81,117,105,116,32,0,0,248,42,0,0,0,43,0,0,8,43,0,0,27,43,0,0,27,43,0,0,
    27,43,0,0,17,43,0,0,186,42,0,0,88,1,0,0,130,1,0,0,192,1,0,0,182,2,0,0,220,2,0,0,
    233,2,0,0,239,2,0,0,1,3,0,0,205,3,0,0,37,3,0,0,218,3,0,0,100,4,0,0,163,4,0,0,
    188,4,0,0,125,6,0,0,149,6,0,0,173,6,0,0,206,6,0,0,251,6,0,0,29,7,0,0,75,7,0,0,
    195,7,0,0,162,7,0,0,172,7,0,0,55,9,0,0,49,9,0,0,55,10,0,0,116,10,0,0,240,10,0,0,
    10,11,0,0,87,11,0,0,122,11,0,0,144,11,0,0,206,11,0,0,255,12,0,0,108,13,0,0,81,14,0,0,
    213,14,0,0,26,15,0,0,127,15,0,0,224,15,0,0,118,16,0,0,152,16,0,0,186,16,0,0,90,18,0,0,
    230,17,0,0,218,20,0,0,112,20,0,0,36,24,0,0,173,24,0,0,100,25,0,0,75,25,0,0,41,27,0,0,
    104,27,0,0,139,27,0,0,212,28,0,0,79,29,0,0,129,29,0,0,45,30,0,0,65,30,0,0,181,38,0,0,
    205,30,0,0,67,31,0,0,196,31,0,0,47,32,0,0,173,32,0,0,19,33,0,0,112,33,0,0,104,34,0,0,
    142,34,0,0,237,34,0,0,100,35,0,0,205,35,0,0,13,36,0,0,47,36,0,0,99,36,0,0,146,36,0,0,
    224,36,0,0,31,37,0,0,187,37,0,0,65,38,0,0,127,38,0,0,155,38,0,0,129,39,0,0,127,41,0,0,
    33,0,0,0,14,0,0,0,30,0,0,0,0,32,0,0,29,0,0,0,1,16,0,0,5,0,0,0,9,0,0,0,
    4,0,0,0,9,0,0,0);

  begin with Image do begin
    Name := 'msex'; Path := Name+'.pas';
    Pool := 890; Procs := 86; Code := Procs;
    Multi := 5; Extra := 12321;
    Globals := 48; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 10;
    Imports[1].Target := 35;
    Imports[2].Target := 45;
    Imports[3].Target := 6;
    Imports[4].Target := 7;
    Imports[5].Target := 43;
    Imports[6].Target := 34;
    Imports[7].Target := 56;
    Imports[8].Target := 58;
    Imports[9].Target := 36;
    Imports[10].Target := 37;
    Imports[11].Target := 32;
  end end;

procedure Run170(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B344, B348, B359, B363, B370, B381, B385;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      344: goto B344;
      348: goto B348;
      359: goto B359;
      363: goto B363;
      370: goto B370;
      381: goto B381;
      385: goto B385;
    else D.Trap('invalid continuation') end;
  B344:
    D.SaveValues();
    PC := 348;
    D.Invoke(D.Target(8),41);
    Exit;
  B348:
    v1 := D.ExternalWord(D.Target(8),5);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 359;
    D.Invoke(D.Target(8),8);
    Exit;
  B359:
    D.ResultWord(0);
    PC := 363;
    D.Invoke(D.Target(8),12);
    Exit;
  B363:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 370;
    D.Invoke(D.Target(8),5);
    Exit;
  B370:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 381;
    D.Invoke(D.Target(8),7);
    Exit;
  B381:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B385:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B386, B392, B398, B406, B409, B415, B428, B430, B434, B438, B443, B447;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      386: goto B386;
      392: goto B392;
      398: goto B398;
      406: goto B406;
      409: goto B409;
      415: goto B415;
      428: goto B428;
      430: goto B430;
      434: goto B434;
      438: goto B438;
      443: goto B443;
      447: goto B447;
    else D.Trap('invalid continuation') end;
  B386:
    D.SaveValues();
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 392;
    D.Invoke(D.Target(12),25);
    Exit;
  B392:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(5);
    PC := 398;
    D.Invoke(D.Target(12),13);
    Exit;
  B398:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 406;
    D.Invoke(D.Target(12),18);
    Exit;
  B406:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(430); goto B430 end else begin D.Step(409); goto B409 end;
  B409:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 415;
    D.Invoke(D.Target(12),13);
    Exit;
  B415:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Pool()+4;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 428;
    D.Invoke(D.Target(12),19);
    Exit;
  B428:
    D.Release(1);
    begin D.Step(430); goto B430 end;
  B430:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 434;
    D.Invoke(D.Target(12),9);
    Exit;
  B434:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 438;
    D.Invoke(D.Target(12),3);
    Exit;
  B438:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 443;
    D.Invoke(D.Target(9),1);
    Exit;
  B443:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 447;
    D.Invoke(D.Target(12),4);
    Exit;
  B447:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B448, B456, B461, B467, B485, B492, B498, B516, B523, B529, B552, B556, B563, B569, B586, B593, B599, B616, B623, B628, B640, B644, B646, B658, B662, B664, B669, B673, B676, B682, B686, B688;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      448: goto B448;
      456: goto B456;
      461: goto B461;
      467: goto B467;
      485: goto B485;
      492: goto B492;
      498: goto B498;
      516: goto B516;
      523: goto B523;
      529: goto B529;
      552: goto B552;
      556: goto B556;
      563: goto B563;
      569: goto B569;
      586: goto B586;
      593: goto B593;
      599: goto B599;
      616: goto B616;
      623: goto B623;
      628: goto B628;
      640: goto B640;
      644: goto B644;
      646: goto B646;
      658: goto B658;
      662: goto B662;
      664: goto B664;
      669: goto B669;
      673: goto B673;
      676: goto B676;
      682: goto B682;
      686: goto B686;
      688: goto B688;
    else D.Trap('invalid continuation') end;
  B448:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 456;
    D.Invoke(D.Target(12),25);
    Exit;
  B456:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 461;
    D.Invoke(D.Target(12),34);
    Exit;
  B461:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 467;
    D.Invoke(D.Target(12),13);
    Exit;
  B467:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+7;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 485;
    D.Invoke(D.Target(12),18);
    Exit;
  B485:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 492;
    D.Invoke(D.Target(12),34);
    Exit;
  B492:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 498;
    D.Invoke(D.Target(12),13);
    Exit;
  B498:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+10;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 516;
    D.Invoke(D.Target(12),18);
    Exit;
  B516:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 523;
    D.Invoke(D.Target(6),1);
    Exit;
  B523:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 529;
    D.Invoke(D.Target(6),1);
    Exit;
  B529:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(48) - (v4));
    v6 := KronosDivide(v5,3,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := LongInt(Int64(48) - (v7));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+12)] := v10;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v11 := D.Words[D.Global(3)];
    D.ResultWord(v11);
    PC := 552;
    D.Invoke(D.Target(12),9);
    Exit;
  B552:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 556;
    D.Invoke(D.Target(12),3);
    Exit;
  B556:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(1) - (v2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 563;
    D.Invoke(D.Target(12),32);
    Exit;
  B563:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 569;
    D.Invoke(D.Target(12),13);
    Exit;
  B569:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+13;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 586;
    D.Invoke(D.Target(12),18);
    Exit;
  B586:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 593;
    D.Invoke(D.Target(12),32);
    Exit;
  B593:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 599;
    D.Invoke(D.Target(12),13);
    Exit;
  B599:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+14;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 616;
    D.Invoke(D.Target(12),18);
    Exit;
  B616:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 623;
    D.Invoke(D.Target(12),32);
    Exit;
  B623:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 628;
    D.Invoke(D.Target(9),1);
    Exit;
  B628:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and not (32);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (1<0) or (1>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,1)];
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(646); goto B646 end else begin D.Step(640); goto B640 end;
  B640:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 644;
    D.Invoke(D.Target(12),4);
    Exit;
  B644:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B646:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and not (32);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,1)];
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(664); goto B664 end else begin D.Step(658); goto B658 end;
  B658:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 662;
    D.Invoke(D.Target(12),4);
    Exit;
  B662:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B664:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(676); goto B676 end else begin D.Step(669); goto B669 end;
  B669:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 673;
    D.Invoke(D.Target(12),4);
    Exit;
  B673:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B676:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(688); goto B688 end else begin D.Step(682); goto B682 end;
  B682:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 686;
    D.Invoke(D.Target(12),4);
    Exit;
  B686:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B688:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(1) - (v1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(556); goto B556 end;
  end;
  procedure Routine4;
  label B694, B709, B712, B716, B717, B721, B722, B726, B727, B731;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      694: goto B694;
      709: goto B709;
      712: goto B712;
      716: goto B716;
      717: goto B717;
      721: goto B721;
      722: goto B722;
      726: goto B726;
      727: goto B727;
      731: goto B731;
    else D.Trap('invalid continuation') end;
  B694:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+15;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := Ord((v4>=0) and (v4<=2));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(727); goto B727 end else begin D.Step(709); goto B709 end;
  B709:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B712:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 716;
    D.Invoke(D.Target(8),37);
    Exit;
  B716:
    D.ReturnFrame();
    Exit;
  B717:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 721;
    D.Invoke(D.Target(8),37);
    Exit;
  B721:
    D.ReturnFrame();
    Exit;
  B722:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 726;
    D.Invoke(D.Target(8),37);
    Exit;
  B726:
    D.ReturnFrame();
    Exit;
  B727:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B731:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B732, B744;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      732: goto B732;
      744: goto B744;
    else D.Trap('invalid continuation') end;
  B732:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(8),5);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 744;
    D.Invoke(D.Target(8),8);
    Exit;
  B744:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B745, B750;
  var v1, v2: LongInt;
  begin
    case PC of
      745: goto B745;
      750: goto B750;
    else D.Trap('invalid continuation') end;
  B745:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 750;
    D.Invoke(D.Target(8),28);
    Exit;
  B750:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B751, B757, B768;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      751: goto B751;
      757: goto B757;
      768: goto B768;
    else D.Trap('invalid continuation') end;
  B751:
    v1 := D.ExternalWord(D.Target(12),9);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(768); goto B768 end else begin D.Step(757); goto B757 end;
  B757:
    v1 := D.ExternalWord(D.Target(12),10);
    v2 := D.Pool()+18;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 768;
    D.Enter(1,D.Frame^);
    Exit;
  B768:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B769, B777, B798, B804;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      769: goto B769;
      777: goto B777;
      798: goto B798;
      804: goto B804;
    else D.Trap('invalid continuation') end;
  B769:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(804); goto B804 end else begin D.Step(777); goto B777 end;
  B777:
    v1 := D.ExternalWord(D.Target(3),9);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+19;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.ExternalWord(D.Target(3),10);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 798;
    D.Enter(2,D.Frame^);
    Exit;
  B798:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B804:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B805, B832, B846, B853, B857, B861, B867, B881, B888, B892, B896, B902, B907, B947, B952, B957, B962, B967, B972;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      805: goto B805;
      832: goto B832;
      846: goto B846;
      853: goto B853;
      857: goto B857;
      861: goto B861;
      867: goto B867;
      881: goto B881;
      888: goto B888;
      892: goto B892;
      896: goto B896;
      902: goto B902;
      907: goto B907;
      947: goto B947;
      952: goto B952;
      957: goto B957;
      962: goto B962;
      967: goto B967;
      972: goto B972;
    else D.Trap('invalid continuation') end;
  B805:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := SarLongInt(v12,1 and 31);
    v14 := D.Check(v9);
    if (v13<0) or (v13>D.Words[D.Check(v14+1)]) then D.Trap('dynamic array range');
    v15 := D.Words[v14];
    v16 := D.Check(Int64(v15)+Int64(v13)*13);
    D.ForwardWords(v7,v16,13);
    begin D.Step(832); goto B832 end;
  B832:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := Ord(v7 > v9);
    if v10<>0 then begin D.ResultWord(1); begin D.Step(857); goto B857 end end else begin D.Step(846); goto B846 end;
  B846:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(857); goto B857 end end else begin D.Step(853); goto B853 end;
  B853:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 < v4);
    D.ResultWord(v5);
    begin D.Step(857); goto B857 end;
  B857:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(867); goto B867 end else begin D.Step(861); goto B861 end;
  B861:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(832); goto B832 end;
  B867:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := Ord(v8 > v10);
    if v11<>0 then begin D.ResultWord(1); begin D.Step(892); goto B892 end end else begin D.Step(881); goto B881 end;
  B881:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(892); goto B892 end end else begin D.Step(888); goto B888 end;
  B888:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 < v4);
    D.ResultWord(v5);
    begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(902); goto B902 end else begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(867); goto B867 end;
  B902:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(947); goto B947 end else begin D.Step(907); goto B907 end;
  B907:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    D.ForwardWords(v1,v7,13);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := D.Check(Int64(v12)+Int64(v10)*13);
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+4)];
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Check(v15);
    if (v16<0) or (v16>D.Words[D.Check(v17+1)]) then D.Trap('dynamic array range');
    v18 := D.Words[v17];
    v19 := D.Check(Int64(v18)+Int64(v16)*13);
    D.ForwardWords(v13,v19,13);
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := D.Words[D.Check(Int64(v20)+4)];
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := D.Check(v21);
    if (v22<0) or (v22>D.Words[D.Check(v23+1)]) then D.Trap('dynamic array range');
    v24 := D.Words[v23];
    v25 := D.Check(Int64(v24)+Int64(v22)*13);
    v26 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v25,v26,13);
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := LongInt(Int64(v27) + (1));
    D.Words[D.Check(D.Frame^+8)] := v28;
    v29 := D.Words[D.Check(D.Frame^+9)];
    v30 := LongInt(Int64(v29) - (1));
    D.Words[D.Check(D.Frame^+9)] := v30;
    begin D.Step(947); goto B947 end;
  B947:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(832); goto B832 end else begin D.Step(952); goto B952 end;
  B952:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(962); goto B962 end else begin D.Step(957); goto B957 end;
  B957:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 962;
    D.Enter(10,v3);
    Exit;
  B962:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(972); goto B972 end else begin D.Step(967); goto B967 end;
  B967:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 972;
    D.Enter(10,v3);
    Exit;
  B972:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B973, B980, B981, B985;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      973: goto B973;
      980: goto B980;
      981: goto B981;
      985: goto B985;
    else D.Trap('invalid continuation') end;
  B973:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(981); goto B981 end else begin D.Step(980); goto B980 end;
  B980:
    D.ReturnFrame();
    Exit;
  B981:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 985;
    D.Enter(10,D.Frame^);
    Exit;
  B985:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B986, B999, B1000, B1002, B1013, B1015, B1018, B1024, B1027, B1029, B1035, B1047, B1083, B1092, B1099, B1104, B1114, B1120, B1121, B1123;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      986: goto B986;
      999: goto B999;
      1000: goto B1000;
      1002: goto B1002;
      1013: goto B1013;
      1015: goto B1015;
      1018: goto B1018;
      1024: goto B1024;
      1027: goto B1027;
      1029: goto B1029;
      1035: goto B1035;
      1047: goto B1047;
      1083: goto B1083;
      1092: goto B1092;
      1099: goto B1099;
      1104: goto B1104;
      1114: goto B1114;
      1120: goto B1120;
      1121: goto B1121;
      1123: goto B1123;
    else D.Trap('invalid continuation') end;
  B986:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.ExternalWord(D.Target(3),3);
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 999;
    D.Invoke(D.Target(3),64);
    Exit;
  B999:
    PC := 1000;
    D.Enter(8,D.Frame^);
    Exit;
  B1000:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1002); goto B1002 end;
  B1002:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 1013;
    D.Invoke(D.Target(3),65);
    Exit;
  B1013:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1104); goto B1104 end else begin D.Step(1015); goto B1015 end;
  B1015:
    v1 := D.Words[D.Global(9)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1027); goto B1027 end end else begin D.Step(1018); goto B1018 end;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (2);
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1027); goto B1027 end end else begin D.Step(1024); goto B1024 end;
  B1024:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (1);
    D.ResultWord(v2);
    begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1002); goto B1002 end else begin D.Step(1029); goto B1029 end;
  B1029:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(1047); goto B1047 end else begin D.Step(1035); goto B1035 end;
  B1035:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(52);
    PC := 1047;
    D.Invoke(D.Target(2),3);
    Exit;
  B1047:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*13);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Check(v7);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Check(Int64(v10)+Int64(v8)*13);
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v11,v12,8);
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Check(v13);
    if (v14<0) or (v14>D.Words[D.Check(v15+1)]) then D.Trap('dynamic array range');
    v16 := D.Words[v15];
    v17 := D.Check(Int64(v16)+Int64(v14)*13);
    D.Words[D.Check(Int64(v17)+12)] := 0;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Check(v18);
    if (v19<0) or (v19>D.Words[D.Check(v20+1)]) then D.Trap('dynamic array range');
    v21 := D.Words[v20];
    v22 := D.Check(Int64(v21)+Int64(v19)*13);
    v23 := -(1);
    D.Words[D.Check(Int64(v22)+9)] := v23;
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := 1 and (v24);
    if v25=0 then begin D.Step(1092); goto B1092 end else begin D.Step(1083); goto B1083 end;
  B1083:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*13);
    D.Words[D.Check(Int64(v5)+8)] := 1;
    begin D.Step(1099); goto B1099 end;
  B1092:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*13);
    D.Words[D.Check(Int64(v5)+8)] := 0;
    begin D.Step(1099); goto B1099 end;
  B1099:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1002); goto B1002 end;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(52);
    PC := 1114;
    D.Invoke(D.Target(2),3);
    Exit;
  B1114:
    v1 := D.ExternalWord(D.Target(3),3);
    D.ResultWord(v1);
    PC := 1120;
    D.Invoke(D.Target(3),67);
    Exit;
  B1120:
    PC := 1121;
    D.Enter(8,D.Frame^);
    Exit;
  B1121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1123;
    D.Enter(9,D.Frame^);
    Exit;
  B1123:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1124, B1133, B1137, B1139, B1140, B1149, B1159, B1165, B1166, B1172, B1173, B1186;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1124: goto B1124;
      1133: goto B1133;
      1137: goto B1137;
      1139: goto B1139;
      1140: goto B1140;
      1149: goto B1149;
      1159: goto B1159;
      1165: goto B1165;
      1166: goto B1166;
      1172: goto B1172;
      1173: goto B1173;
      1186: goto B1186;
    else D.Trap('invalid continuation') end;
  B1124:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1137); goto B1137 end end else begin D.Step(1133); goto B1133 end;
  B1133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(1137); goto B1137 end;
  B1137:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1140); goto B1140 end else begin D.Step(1139); goto B1139 end;
  B1139:
    D.ReturnFrame();
    Exit;
  B1140:
    v1 := D.ExternalWord(D.Target(8),5);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1173); goto B1173 end else begin D.Step(1149); goto B1149 end;
  B1149:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    v7 := D.Words[D.Check(Int64(v6)+12)];
    if v7=0 then begin D.Step(1166); goto B1166 end else begin D.Step(1159); goto B1159 end;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1165;
    D.Invoke(D.Target(12),34);
    Exit;
  B1165:
    D.ReturnFrame();
    Exit;
  B1166:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1172;
    D.Invoke(D.Target(12),34);
    Exit;
  B1172:
    D.ReturnFrame();
    Exit;
  B1173:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*13);
    v9 := D.Words[D.Check(Int64(v8)+12)];
    D.ResultWord(v2);
    D.ResultWord(v9);
    PC := 1186;
    D.Invoke(D.Target(12),33);
    Exit;
  B1186:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1187, B1198, B1204, B1205, B1211;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1187: goto B1187;
      1198: goto B1198;
      1204: goto B1204;
      1205: goto B1205;
      1211: goto B1211;
    else D.Trap('invalid continuation') end;
  B1187:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(8),5);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := -(1);
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(1205); goto B1205 end else begin D.Step(1198); goto B1198 end;
  B1198:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1204;
    D.Invoke(D.Target(12),34);
    Exit;
  B1204:
    D.ReturnFrame();
    Exit;
  B1205:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1211;
    D.Invoke(D.Target(12),33);
    Exit;
  B1211:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1212, B1263, B1270, B1271, B1277, B1280, B1300, B1318, B1320, B1344, B1348, B1350, B1376, B1378, B1386, B1394, B1395, B1404, B1415, B1421, B1428, B1429, B1451, B1454, B1469, B1478, B1484, B1519, B1522, B1537, B1543, B1582, B1585, B1600, B1609, B1611, B1616, B1618, B1623, B1624, B1631, B1637, B1643, B1646, B1656, B1660;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      1212: goto B1212;
      1263: goto B1263;
      1270: goto B1270;
      1271: goto B1271;
      1277: goto B1277;
      1280: goto B1280;
      1300: goto B1300;
      1318: goto B1318;
      1320: goto B1320;
      1344: goto B1344;
      1348: goto B1348;
      1350: goto B1350;
      1376: goto B1376;
      1378: goto B1378;
      1386: goto B1386;
      1394: goto B1394;
      1395: goto B1395;
      1404: goto B1404;
      1415: goto B1415;
      1421: goto B1421;
      1428: goto B1428;
      1429: goto B1429;
      1451: goto B1451;
      1454: goto B1454;
      1469: goto B1469;
      1478: goto B1478;
      1484: goto B1484;
      1519: goto B1519;
      1522: goto B1522;
      1537: goto B1537;
      1543: goto B1543;
      1582: goto B1582;
      1585: goto B1585;
      1600: goto B1600;
      1609: goto B1609;
      1611: goto B1611;
      1616: goto B1616;
      1618: goto B1618;
      1623: goto B1623;
      1624: goto B1624;
      1631: goto B1631;
      1637: goto B1637;
      1643: goto B1643;
      1646: goto B1646;
      1656: goto B1656;
      1660: goto B1660;
    else D.Trap('invalid continuation') end;
  B1212:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.ExternalAddress(D.Target(12),11)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v5) - (2));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v9) - (2));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := LongInt(Int64(v10) - (2));
    v12 := KronosDivide(v11,3,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v12;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    D.Words[D.Check(D.Frame^+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+4)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := LongInt(Int64(v17) * (3));
    v19 := LongInt(Int64(v16) + (v18));
    v20 := LongInt(Int64(v19) - (1));
    D.Words[D.Check(D.Frame^+12)] := v20;
    v21 := Ord(v14 <= v20);
    if v21=0 then begin D.Step(1404); goto B1404 end else begin D.Step(1263); goto B1263 end;
  B1263:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1270;
    D.Invoke(D.Target(12),13);
    Exit;
  B1270:
    PC := 1271;
    D.Enter(7,D.Frame^);
    Exit;
  B1271:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(1350); goto B1350 end else begin D.Step(1277); goto B1277 end;
  B1277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1280;
    D.Enter(12,D.Frame^);
    Exit;
  B1280:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    D.ForwardWords(v1,v7,8);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (2));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := D.Check(Int64(v12)+Int64(v10)*13);
    v14 := D.Words[D.Check(Int64(v13)+8)];
    if v14=0 then begin D.Step(1320); goto B1320 end else begin D.Step(1300); goto B1300 end;
  B1300:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.Pool()+21;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1318;
    D.Invoke(D.Target(6),5);
    Exit;
  B1318:
    D.Release(2);
    begin D.Step(1320); goto B1320 end;
  B1320:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+22;
    v4 := D.Reserve(3);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 1344;
    D.Invoke(D.Target(12),18);
    Exit;
  B1344:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1348;
    D.Enter(13,D.Frame^);
    Exit;
  B1348:
    begin D.Step(1378); goto B1378 end;
  B1350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+24;
    v4 := D.Reserve(3);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Pool()+26;
    D.Words[D.Check(Int64(v5)+2)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 1376;
    D.Invoke(D.Target(12),18);
    Exit;
  B1376:
    D.Release(3);
    begin D.Step(1378); goto B1378 end;
  B1378:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1394); goto B1394 end else begin D.Step(1386); goto B1386 end;
  B1386:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (1));
    Inc(D.Words[D.Check(v1)],v3);
    begin D.Step(1394); goto B1394 end;
  B1394:
    PC := 1395;
    D.Enter(7,D.Frame^);
    Exit;
  B1395:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1263); goto B1263 end else begin D.Step(1404); goto B1404 end;
  B1404:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1478); goto B1478 end else begin D.Step(1415); goto B1415 end;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+13)] := 2;
    begin D.Step(1421); goto B1421 end;
  B1421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1428;
    D.Invoke(D.Target(12),13);
    Exit;
  B1428:
    PC := 1429;
    D.Enter(7,D.Frame^);
    Exit;
  B1429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+27;
    v4 := D.Reserve(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.ExternalWord(D.Target(8),5);
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1451;
    D.Invoke(D.Target(12),18);
    Exit;
  B1451:
    D.Release(1);
    PC := 1454;
    D.Enter(7,D.Frame^);
    Exit;
  B1454:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (1));
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1421); goto B1421 end else begin D.Step(1469); goto B1469 end;
  B1469:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1415); goto B1415 end else begin D.Step(1478); goto B1478 end;
  B1478:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+12)] := 2;
    begin D.Step(1484); goto B1484 end;
  B1484:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Pool()+28;
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(2);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.ExternalWord(D.Target(8),5);
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := LongInt(Int64(v9) + (5));
    v11 := D.Bytes[D.ByteIndex(v10,1)];
    D.Words[D.Check(Int64(v8)+0)] := v11;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 1519;
    D.Invoke(D.Target(12),36);
    Exit;
  B1519:
    D.Release(3);
    PC := 1522;
    D.Enter(7,D.Frame^);
    Exit;
  B1522:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (1));
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1484); goto B1484 end else begin D.Step(1537); goto B1537 end;
  B1537:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+12)] := 2;
    begin D.Step(1543); goto B1543 end;
  B1543:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(Int64(v2)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Pool()+29;
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(2);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.ExternalWord(D.Target(8),5);
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := LongInt(Int64(v11) + (5));
    v13 := LongInt(Int64(v12) + (2));
    v14 := D.Bytes[D.ByteIndex(v13,1)];
    D.Words[D.Check(Int64(v10)+0)] := v14;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 1582;
    D.Invoke(D.Target(12),36);
    Exit;
  B1582:
    D.Release(3);
    PC := 1585;
    D.Enter(7,D.Frame^);
    Exit;
  B1585:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (1));
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1543); goto B1543 end else begin D.Step(1600); goto B1600 end;
  B1600:
    D.Words[D.ExternalAddress(D.Target(12),11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1609;
    D.Invoke(D.Target(12),5);
    Exit;
  B1609:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1618); goto B1618 end else begin D.Step(1611); goto B1611 end;
  B1611:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1616;
    D.Invoke(D.Target(12),3);
    Exit;
  B1616:
    begin D.Step(1623); goto B1623 end;
  B1618:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1623;
    D.Invoke(D.Target(12),40);
    Exit;
  B1623:
    PC := 1624;
    D.Enter(7,D.Frame^);
    Exit;
  B1624:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(1637); goto B1637 end else begin D.Step(1631); goto B1631 end;
  B1631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    begin D.Step(1646); goto B1646 end;
  B1637:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1646); goto B1646 end else begin D.Step(1643); goto B1643 end;
  B1643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.ExternalWord(D.Target(8),5);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1660); goto B1660 end else begin D.Step(1656); goto B1656 end;
  B1656:
    D.ResultWord(0);
    PC := 1660;
    D.Invoke(D.Target(8),29);
    Exit;
  B1660:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1661, B1674, B1675, B1683, B1684;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1661: goto B1661;
      1674: goto B1674;
      1675: goto B1675;
      1683: goto B1683;
      1684: goto B1684;
    else D.Trap('invalid continuation') end;
  B1661:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Cardinal(v5) shl (9 and 31));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 1674;
    D.Invoke(D.Target(3),16);
    Exit;
  B1674:
    PC := 1675;
    D.Enter(8,D.Frame^);
    Exit;
  B1675:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (9 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1683;
    D.Invoke(D.Target(3),30);
    Exit;
  B1683:
    PC := 1684;
    D.Enter(8,D.Frame^);
    Exit;
  B1684:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1685, B1698, B1699, B1707, B1708;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1685: goto B1685;
      1698: goto B1698;
      1699: goto B1699;
      1707: goto B1707;
      1708: goto B1708;
    else D.Trap('invalid continuation') end;
  B1685:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Cardinal(v5) shl (9 and 31));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 1698;
    D.Invoke(D.Target(3),16);
    Exit;
  B1698:
    PC := 1699;
    D.Enter(8,D.Frame^);
    Exit;
  B1699:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (9 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1707;
    D.Invoke(D.Target(3),31);
    Exit;
  B1707:
    PC := 1708;
    D.Enter(8,D.Frame^);
    Exit;
  B1708:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1709, B1718, B1722, B1725, B1728, B1741;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1709: goto B1709;
      1718: goto B1718;
      1722: goto B1722;
      1725: goto B1725;
      1728: goto B1728;
      1741: goto B1741;
    else D.Trap('invalid continuation') end;
  B1709:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(2 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1722); goto B1722 end end else begin D.Step(1718); goto B1718 end;
  B1718:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(28)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(1722); goto B1722 end;
  B1722:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1728); goto B1728 end else begin D.Step(1725); goto B1725 end;
  B1725:
    D.Trap('TRAP 72');
    Exit;
  B1728:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Global(16)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(16)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1741;
    D.Enter(15,D.Frame^);
    Exit;
  B1741:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1742, B1752, B1757, B1765, B1768, B1771, B1786;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1742: goto B1742;
      1752: goto B1752;
      1757: goto B1757;
      1765: goto B1765;
      1768: goto B1768;
      1771: goto B1771;
      1786: goto B1786;
    else D.Trap('invalid continuation') end;
  B1742:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1765); goto B1765 end end else begin D.Step(1752); goto B1752 end;
  B1752:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(2 <= v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1765); goto B1765 end end else begin D.Step(1757); goto B1757 end;
  B1757:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Global(28)];
    v6 := Ord(v4 <= v5);
    D.ResultWord(v6);
    begin D.Step(1765); goto B1765 end;
  B1765:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1771); goto B1771 end else begin D.Step(1768); goto B1768 end;
  B1768:
    D.Trap('TRAP 72');
    Exit;
  B1771:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Global(16)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(16)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1786;
    D.Enter(15,D.Frame^);
    Exit;
  B1786:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1787, B1796, B1800, B1803, B1806, B1820;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1787: goto B1787;
      1796: goto B1796;
      1800: goto B1800;
      1803: goto B1803;
      1806: goto B1806;
      1820: goto B1820;
    else D.Trap('invalid continuation') end;
  B1787:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(2 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1800); goto B1800 end end else begin D.Step(1796); goto B1796 end;
  B1796:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(28)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(1800); goto B1800 end;
  B1800:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1806); goto B1806 end else begin D.Step(1803); goto B1803 end;
  B1803:
    D.Trap('TRAP 72');
    Exit;
  B1806:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Global(16)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(16)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1820;
    D.Enter(16,D.Frame^);
    Exit;
  B1820:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1821, B1831, B1836, B1844, B1847, B1850, B1866;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1821: goto B1821;
      1831: goto B1831;
      1836: goto B1836;
      1844: goto B1844;
      1847: goto B1847;
      1850: goto B1850;
      1866: goto B1866;
    else D.Trap('invalid continuation') end;
  B1821:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1844); goto B1844 end end else begin D.Step(1831); goto B1831 end;
  B1831:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(2 <= v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1844); goto B1844 end end else begin D.Step(1836); goto B1836 end;
  B1836:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Global(28)];
    v6 := Ord(v4 <= v5);
    D.ResultWord(v6);
    begin D.Step(1844); goto B1844 end;
  B1844:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1850); goto B1850 end else begin D.Step(1847); goto B1847 end;
  B1847:
    D.Trap('TRAP 72');
    Exit;
  B1850:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Global(16)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(16)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1866;
    D.Enter(16,D.Frame^);
    Exit;
  B1866:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1867, B1880, B1888, B1910, B1922, B1923, B1927, B1932, B1948, B1953;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1867: goto B1867;
      1880: goto B1880;
      1888: goto B1888;
      1910: goto B1910;
      1922: goto B1922;
      1923: goto B1923;
      1927: goto B1927;
      1932: goto B1932;
      1948: goto B1948;
      1953: goto B1953;
    else D.Trap('invalid continuation') end;
  B1867:
    D.Reserve(1);
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(10),3);
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1888); goto B1888 end else begin D.Step(1880); goto B1880 end;
  B1880:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+30;
    D.ForwardWords(v1,v2,3);
    begin D.Step(1910); goto B1910 end;
  B1888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(10),2);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1910;
    D.Invoke(D.Target(6),3);
    Exit;
  B1910:
    v1 := D.Global(13);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+33;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 1922;
    D.Invoke(D.Target(3),1);
    Exit;
  B1922:
    PC := 1923;
    D.Enter(8,D.Frame^);
    Exit;
  B1923:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 1927;
    D.Invoke(D.Target(3),22);
    Exit;
  B1927:
    v1 := D.Argument();
    v2 := v1 and (4);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1953); goto B1953 end else begin D.Step(1932); goto B1932 end;
  B1932:
    v1 := D.Pool()+34;
    v2 := D.Reserve(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 1948;
    D.Enter(2,D.Frame^);
    Exit;
  B1948:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B1953:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1954;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1954: goto B1954;
    else D.Trap('invalid continuation') end;
  B1954:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>1023) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1964;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1964: goto B1964;
    else D.Trap('invalid continuation') end;
  B1964:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>1023) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    if (v9<0) or (v9>1023) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v9)];
    v11 := LongInt(Cardinal(v10) shl (8 and 31));
    v12 := LongInt(Int64(v5) + (v11));
    D.ResultWord(v12);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1987, B2012, B2017, B2018, B2020, B2029, B2030, B2070, B2071, B2124, B2130, B2149, B2154, B2158, B2166, B2172, B2176, B2194, B2198, B2201, B2205, B2210, B2216, B2222, B2228, B2234, B2240, B2246, B2252, B2258, B2260, B2303, B2304, B2312, B2321, B2322, B2335, B2336, B2341, B2343, B2351, B2352;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1987: goto B1987;
      2012: goto B2012;
      2017: goto B2017;
      2018: goto B2018;
      2020: goto B2020;
      2029: goto B2029;
      2030: goto B2030;
      2070: goto B2070;
      2071: goto B2071;
      2124: goto B2124;
      2130: goto B2130;
      2149: goto B2149;
      2154: goto B2154;
      2158: goto B2158;
      2166: goto B2166;
      2172: goto B2172;
      2176: goto B2176;
      2194: goto B2194;
      2198: goto B2198;
      2201: goto B2201;
      2205: goto B2205;
      2210: goto B2210;
      2216: goto B2216;
      2222: goto B2222;
      2228: goto B2228;
      2234: goto B2234;
      2240: goto B2240;
      2246: goto B2246;
      2252: goto B2252;
      2258: goto B2258;
      2260: goto B2260;
      2303: goto B2303;
      2304: goto B2304;
      2312: goto B2312;
      2321: goto B2321;
      2322: goto B2322;
      2335: goto B2335;
      2336: goto B2336;
      2341: goto B2341;
      2343: goto B2343;
      2351: goto B2351;
      2352: goto B2352;
    else D.Trap('invalid continuation') end;
  B1987:
    D.Reserve(4);
    v1 := D.Reserve(256);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+8)] := v5;
    v6 := D.Words[D.Global(13)];
    v7 := D.ExternalWord(D.Target(3),2);
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(2018); goto B2018 end else begin D.Step(2012); goto B2012 end;
  B2012:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 2017;
    D.Invoke(D.Target(3),3);
    Exit;
  B2017:
    PC := 2018;
    D.Enter(8,D.Frame^);
    Exit;
  B2018:
    PC := 2020;
    D.Enter(21,D.Frame^);
    Exit;
  B2020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 2029;
    D.Invoke(D.Target(3),69);
    Exit;
  B2029:
    PC := 2030;
    D.Enter(8,D.Frame^);
    Exit;
  B2030:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(Int64(v2)+4)] := 720;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+5)] := 9;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+6)] := 512;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+7)] := 40;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+8)] := 2;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+9)] := 1;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+10)] := 9;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+11)] := 0;
    v10 := D.Words[D.Global(13)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(13);
    PC := 2070;
    D.Invoke(D.Target(3),69);
    Exit;
  B2070:
    PC := 2071;
    D.Enter(8,D.Frame^);
    Exit;
  B2071:
    D.Words[D.Global(14)] := 512;
    D.Words[D.Global(16)] := 2;
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(16)];
    v3 := LongInt(Int64(v1) * (v2));
    D.Words[D.Global(15)] := v3;
    D.Words[D.Global(17)] := 1;
    D.Words[D.Global(18)] := 1;
    D.Words[D.Global(19)] := 112;
    D.Words[D.Global(20)] := 720;
    D.Words[D.Global(21)] := 253;
    D.Words[D.Global(22)] := 2;
    D.Words[D.Global(23)] := 9;
    D.Words[D.Global(24)] := 2;
    D.Words[D.Global(25)] := 0;
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(255);
    D.ResultWord(512);
    PC := 2124;
    D.Invoke(D.Target(3),34);
    Exit;
  B2124:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2154); goto B2154 end else begin D.Step(2130); goto B2130 end;
  B2130:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Pool()+40;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.ExternalWord(D.Target(3),10);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 2149;
    D.Enter(2,D.Frame^);
    Exit;
  B2149:
    D.Release(1);
    D.Words[D.Global(11)] := 1;
    D.ReturnFrame();
    Exit;
  B2154:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 2158;
    D.Enter(15,D.Frame^);
    Exit;
  B2158:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 233);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2172); goto B2172 end end else begin D.Step(2166); goto B2166 end;
  B2166:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 235);
    D.ResultWord(v3);
    begin D.Step(2172); goto B2172 end;
  B2172:
    v1 := D.Argument();
    D.Words[D.Global(11)] := v1;
    if v1=0 then begin D.Step(2198); goto B2198 end else begin D.Step(2176); goto B2176 end;
  B2176:
    v1 := D.Pool()+43;
    v2 := D.Reserve(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 2194;
    D.Enter(2,D.Frame^);
    Exit;
  B2194:
    D.Release(1);
    begin D.Step(2260); goto B2260 end;
  B2198:
    D.ResultWord(11);
    PC := 2201;
    D.Enter(24,D.Frame^);
    Exit;
  B2201:
    v1 := D.Argument();
    D.Words[D.Global(14)] := v1;
    D.ResultWord(13);
    PC := 2205;
    D.Enter(23,D.Frame^);
    Exit;
  B2205:
    v1 := D.Argument();
    D.Words[D.Global(16)] := v1;
    D.ResultWord(14);
    PC := 2210;
    D.Enter(24,D.Frame^);
    Exit;
  B2210:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    D.ResultWord(16);
    PC := 2216;
    D.Enter(23,D.Frame^);
    Exit;
  B2216:
    v1 := D.Argument();
    D.Words[D.Global(18)] := v1;
    D.ResultWord(17);
    PC := 2222;
    D.Enter(24,D.Frame^);
    Exit;
  B2222:
    v1 := D.Argument();
    D.Words[D.Global(19)] := v1;
    D.ResultWord(19);
    PC := 2228;
    D.Enter(24,D.Frame^);
    Exit;
  B2228:
    v1 := D.Argument();
    D.Words[D.Global(20)] := v1;
    D.ResultWord(21);
    PC := 2234;
    D.Enter(23,D.Frame^);
    Exit;
  B2234:
    v1 := D.Argument();
    D.Words[D.Global(21)] := v1;
    D.ResultWord(22);
    PC := 2240;
    D.Enter(24,D.Frame^);
    Exit;
  B2240:
    v1 := D.Argument();
    D.Words[D.Global(22)] := v1;
    D.ResultWord(24);
    PC := 2246;
    D.Enter(24,D.Frame^);
    Exit;
  B2246:
    v1 := D.Argument();
    D.Words[D.Global(23)] := v1;
    D.ResultWord(26);
    PC := 2252;
    D.Enter(24,D.Frame^);
    Exit;
  B2252:
    v1 := D.Argument();
    D.Words[D.Global(24)] := v1;
    D.ResultWord(28);
    PC := 2258;
    D.Enter(24,D.Frame^);
    Exit;
  B2258:
    v1 := D.Argument();
    D.Words[D.Global(25)] := v1;
    begin D.Step(2260); goto B2260 end;
  B2260:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(16)];
    v3 := LongInt(Int64(v1) * (v2));
    D.Words[D.Global(15)] := v3;
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Global(16)];
    v6 := LongInt(Int64(v4) * (v5));
    D.Words[D.Global(26)] := v6;
    v7 := D.Words[D.Global(17)];
    v8 := D.Words[D.Global(22)];
    v9 := D.Words[D.Global(18)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v7) + (v10));
    v12 := D.Words[D.Global(19)];
    v13 := LongInt(Cardinal(v12) shl (5 and 31));
    v14 := D.Words[D.Global(14)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v13,v14,kdDiv);
    v16 := LongInt(Int64(v11) + (v15));
    D.Words[D.Global(27)] := v16;
    v17 := D.Words[D.Global(20)];
    v18 := D.Words[D.Global(27)];
    v19 := LongInt(Int64(v17) - (v18));
    v20 := D.Words[D.Global(16)];
    if v20=0 then D.Trap('division by zero');
    v21 := KronosDivide(v19,v20,kdDiv);
    v22 := LongInt(Int64(v21) + (1));
    D.Words[D.Global(28)] := v22;
    v23 := D.Words[D.Global(11)];
    if v23=0 then begin D.Step(2304); goto B2304 end else begin D.Step(2303); goto B2303 end;
  B2303:
    D.ReturnFrame();
    Exit;
  B2304:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 > 720);
    if v2=0 then begin D.Step(2336); goto B2336 end else begin D.Step(2312); goto B2312 end;
  B2312:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 2321;
    D.Invoke(D.Target(3),69);
    Exit;
  B2321:
    PC := 2322;
    D.Enter(8,D.Frame^);
    Exit;
  B2322:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+7)] := 80;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(13);
    PC := 2335;
    D.Invoke(D.Target(3),69);
    Exit;
  B2335:
    PC := 2336;
    D.Enter(8,D.Frame^);
    Exit;
  B2336:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 2341;
    D.Invoke(D.Target(3),3);
    Exit;
  B2341:
    PC := 2343;
    D.Enter(21,D.Frame^);
    Exit;
  B2343:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4096);
    PC := 2351;
    D.Invoke(D.Target(3),28);
    Exit;
  B2351:
    PC := 2352;
    D.Enter(8,D.Frame^);
    Exit;
  B2352:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2353;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2353: goto B2353;
    else D.Trap('invalid continuation') end;
  B2353:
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
  procedure Routine25;
  label B2359, B2396, B2400, B2409, B2416, B2444, B2449, B2450, B2459, B2460, B2494, B2495, B2502, B2511, B2517, B2530, B2536, B2544, B2562, B2570, B2587, B2593, B2594, B2605, B2606, B2611, B2612, B2614;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2359: goto B2359;
      2396: goto B2396;
      2400: goto B2400;
      2409: goto B2409;
      2416: goto B2416;
      2444: goto B2444;
      2449: goto B2449;
      2450: goto B2450;
      2459: goto B2459;
      2460: goto B2460;
      2494: goto B2494;
      2495: goto B2495;
      2502: goto B2502;
      2511: goto B2511;
      2517: goto B2517;
      2530: goto B2530;
      2536: goto B2536;
      2544: goto B2544;
      2562: goto B2562;
      2570: goto B2570;
      2587: goto B2587;
      2593: goto B2593;
      2594: goto B2594;
      2605: goto B2605;
      2606: goto B2606;
      2611: goto B2611;
      2612: goto B2612;
      2614: goto B2614;
    else D.Trap('invalid continuation') end;
  B2359:
    D.Reserve(6);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Reserve(4);
    v4 := D.Pool()+296;
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 19;
    v5 := D.Pool()+301;
    D.Words[D.Check(Int64(v3)+3)] := v5;
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v6 := D.Pool()+302;
    v7 := D.Pool()+304;
    D.ResultWord(v6);
    D.ResultWord(6);
    D.ResultWord(v7);
    D.ResultWord(6);
    PC := 2396;
    D.Enter(3,D.Frame^);
    Exit;
  B2396:
    D.Release(4);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2409); goto B2409 end else begin D.Step(2400); goto B2400 end;
  B2400:
    D.Words[D.Check(D.Frame^+5)] := 360;
    D.Words[D.Check(D.Frame^+6)] := 40;
    begin D.Step(2416); goto B2416 end;
  B2409:
    D.Words[D.Check(D.Frame^+5)] := 720;
    D.Words[D.Check(D.Frame^+6)] := 80;
    begin D.Step(2416); goto B2416 end;
  B2416:
    v1 := D.Reserve(4);
    v2 := D.Pool()+306;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 38;
    v3 := D.Pool()+316;
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 19;
    v4 := D.Pool()+321;
    v5 := D.Pool()+323;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 2444;
    D.Enter(3,D.Frame^);
    Exit;
  B2444:
    D.Release(4);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2450); goto B2450 end else begin D.Step(2449); goto B2449 end;
  B2449:
    D.ReturnFrame();
    Exit;
  B2450:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 2459;
    D.Invoke(D.Target(3),69);
    Exit;
  B2459:
    PC := 2460;
    D.Enter(8,D.Frame^);
    Exit;
  B2460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(Int64(v2)+5)] := 9;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+6)] := 512;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+8)] := 2;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+9)] := 1;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+10)] := 9;
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v9)+11)] := 0;
    v10 := D.Words[D.Global(13)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(13);
    PC := 2494;
    D.Invoke(D.Target(3),69);
    Exit;
  B2494:
    PC := 2495;
    D.Enter(8,D.Frame^);
    Exit;
  B2495:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1023);
    PC := 2502;
    D.Invoke(D.Target(11),5);
    Exit;
  B2502:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+56;
    D.ResultWord(v2);
    D.ResultWord(175);
    PC := 2511;
    D.Enter(26,D.Frame^);
    Exit;
  B2511:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(176);
    PC := 2517;
    D.Invoke(D.Target(11),1);
    Exit;
  B2517:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (384));
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Pool()+232;
    D.ResultWord(v3);
    D.ResultWord(63);
    PC := 2530;
    D.Enter(26,D.Frame^);
    Exit;
  B2530:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(64);
    PC := 2536;
    D.Invoke(D.Target(11),1);
    Exit;
  B2536:
    D.Words[D.Check(D.Frame^+5)] := 2560;
    D.Words[D.Check(D.Frame^+9)] := 4095;
    begin D.Step(2544); goto B2544 end;
  B2544:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(246);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2544); goto B2544 end else begin D.Step(2562); goto B2562 end;
  B2562:
    D.Words[D.Check(D.Frame^+5)] := 2560;
    D.Words[D.Check(D.Frame^+9)] := 4095;
    begin D.Step(2570); goto B2570 end;
  B2570:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+32);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2570); goto B2570 end else begin D.Step(2587); goto B2587 end;
  B2587:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2593;
    D.Invoke(D.Target(3),16);
    Exit;
  B2593:
    PC := 2594;
    D.Enter(8,D.Frame^);
    Exit;
  B2594:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1023);
    D.ResultWord(4096);
    PC := 2605;
    D.Invoke(D.Target(3),35);
    Exit;
  B2605:
    PC := 2606;
    D.Enter(8,D.Frame^);
    Exit;
  B2606:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 2611;
    D.Invoke(D.Target(3),3);
    Exit;
  B2611:
    PC := 2612;
    D.Enter(8,D.Frame^);
    Exit;
  B2612:
    PC := 2614;
    D.Enter(22,D.Frame^);
    Exit;
  B2614:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2615, B2623, B2627, B2630, B2633, B2666, B2670;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2615: goto B2615;
      2623: goto B2623;
      2627: goto B2627;
      2630: goto B2630;
      2633: goto B2633;
      2666: goto B2666;
      2670: goto B2670;
    else D.Trap('invalid continuation') end;
  B2615:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(2 <= v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2627); goto B2627 end end else begin D.Step(2623); goto B2623 end;
  B2623:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(28)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(2627); goto B2627 end;
  B2627:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2633); goto B2633 end else begin D.Step(2630); goto B2630 end;
  B2630:
    D.Trap('TRAP 72');
    Exit;
  B2633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,1 and 31);
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(29)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>16384) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := D.Words[D.Global(29)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) + (1));
    if (v9<0) or (v9>16384) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v9)];
    v11 := LongInt(Cardinal(v10) shl (8 and 31));
    v12 := LongInt(Int64(v6) + (v11));
    D.Words[D.Check(D.Frame^+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := v13 and (1);
    if v14=0 then begin D.Step(2670); goto B2670 end else begin D.Step(2666); goto B2666 end;
  B2666:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,4 and 31);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B2670:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (4095);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2676, B2685, B2689, B2692, B2695, B2700, B2705, B2708, B2711, B2722, B2760;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2676: goto B2676;
      2685: goto B2685;
      2689: goto B2689;
      2692: goto B2692;
      2695: goto B2695;
      2700: goto B2700;
      2705: goto B2705;
      2708: goto B2708;
      2711: goto B2711;
      2722: goto B2722;
      2760: goto B2760;
    else D.Trap('invalid continuation') end;
  B2676:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(2 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(2689); goto B2689 end end else begin D.Step(2685); goto B2685 end;
  B2685:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(28)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(2689); goto B2689 end;
  B2689:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2695); goto B2695 end else begin D.Step(2692); goto B2692 end;
  B2692:
    D.Trap('TRAP 72');
    Exit;
  B2695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(0 <= v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2705); goto B2705 end end else begin D.Step(2700); goto B2700 end;
  B2700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 4095);
    D.ResultWord(v2);
    begin D.Step(2705); goto B2705 end;
  B2705:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2711); goto B2711 end else begin D.Step(2708); goto B2708 end;
  B2708:
    D.Trap('TRAP 72');
    Exit;
  B2711:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,1 and 31);
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := v4 and (1);
    if v5=0 then begin D.Step(2760); goto B2760 end else begin D.Step(2722); goto B2722 end;
  B2722:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>16384) then D.Trap('range');
    v3 := D.Words[D.Global(29)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>16384) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := v5 and (15);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := v7 and (15);
    v9 := LongInt(Cardinal(v8) shl (4 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v10);
    v11 := D.Words[D.Global(29)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(v12) + (1));
    if (v13<0) or (v13>16384) then D.Trap('range');
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := SarLongInt(v14,4 and 31);
    D.Bytes[D.ByteIndex(v11,v13)] := Byte(v15);
    D.ReturnFrame();
    Exit;
  B2760:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>16384) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (255);
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Global(29)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    if (v7<0) or (v7>16384) then D.Trap('range');
    v8 := D.Words[D.Global(29)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    if (v10<0) or (v10>16384) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v8,v10)];
    v12 := v11 and (240);
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := SarLongInt(v13,8 and 31);
    v15 := v12 or (v14);
    D.Bytes[D.ByteIndex(v5,v7)] := Byte(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2800, B2803, B2806, B2813, B2816, B2821, B2825;
  var v1, v2: LongInt;
  begin
    case PC of
      2800: goto B2800;
      2803: goto B2803;
      2806: goto B2806;
      2813: goto B2813;
      2816: goto B2816;
      2821: goto B2821;
      2825: goto B2825;
    else D.Trap('invalid continuation') end;
  B2800:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2803); goto B2803 end;
  B2803:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2825); goto B2825 end else begin D.Step(2806); goto B2806 end;
  B2806:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 4095);
    if v2=0 then begin D.Step(2825); goto B2825 end else begin D.Step(2813); goto B2813 end;
  B2813:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2816;
    D.Enter(27,D.Frame^);
    Exit;
  B2816:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2821;
    D.Enter(28,D.Frame^);
    Exit;
  B2821:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2803); goto B2803 end;
  B2825:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2826, B2835, B2838, B2843, B2846, B2849, B2854, B2859, B2863, B2868, B2875, B2879, B2881, B2885, B2891, B2893, B2897, B2901;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2826: goto B2826;
      2835: goto B2835;
      2838: goto B2838;
      2843: goto B2843;
      2846: goto B2846;
      2849: goto B2849;
      2854: goto B2854;
      2859: goto B2859;
      2863: goto B2863;
      2868: goto B2868;
      2875: goto B2875;
      2879: goto B2879;
      2881: goto B2881;
      2885: goto B2885;
      2891: goto B2891;
      2893: goto B2893;
      2897: goto B2897;
      2901: goto B2901;
    else D.Trap('invalid continuation') end;
  B2826:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(2838); goto B2838 end else begin D.Step(2835); goto B2835 end;
  B2835:
    D.Trap('TRAP 72');
    Exit;
  B2838:
    D.Words[D.Check(D.Frame^+6)] := 2;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(2843); goto B2843 end;
  B2843:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2846;
    D.Enter(27,D.Frame^);
    Exit;
  B2846:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2868); goto B2868 end else begin D.Step(2849); goto B2849 end;
  B2849:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2859); goto B2859 end else begin D.Step(2854); goto B2854 end;
  B2854:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(2863); goto B2863 end;
  B2859:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2863;
    D.Enter(28,D.Frame^);
    Exit;
  B2863:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(2868); goto B2868 end;
  B2868:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2879); goto B2879 end end else begin D.Step(2875); goto B2875 end;
  B2875:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(28)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(2879); goto B2879 end;
  B2879:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2843); goto B2843 end else begin D.Step(2881); goto B2881 end;
  B2881:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2893); goto B2893 end else begin D.Step(2885); goto B2885 end;
  B2885:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4095);
    PC := 2891;
    D.Enter(28,D.Frame^);
    Exit;
  B2891:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2893:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(2901); goto B2901 end else begin D.Step(2897); goto B2897 end;
  B2897:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2901;
    D.Enter(29,D.Frame^);
    Exit;
  B2901:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2903, B2908, B2911, B2915, B2918, B2921, B2924, B2933;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2903: goto B2903;
      2908: goto B2908;
      2911: goto B2911;
      2915: goto B2915;
      2918: goto B2918;
      2921: goto B2921;
      2924: goto B2924;
      2933: goto B2933;
    else D.Trap('invalid continuation') end;
  B2903:
    D.Reserve(2);
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(2911); goto B2911 end else begin D.Step(2908); goto B2908 end;
  B2908:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2911:
    D.Words[D.Check(D.Frame^+4)] := 2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(2915); goto B2915 end;
  B2915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2918;
    D.Enter(27,D.Frame^);
    Exit;
  B2918:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2924); goto B2924 end else begin D.Step(2921); goto B2921 end;
  B2921:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2924); goto B2924 end;
  B2924:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2915); goto B2915 end else begin D.Step(2933); goto B2933 end;
  B2933:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(26)];
    v3 := LongInt(Int64(v1) * (v2));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2938, B2941, B2942, B2949, B2959;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2938: goto B2938;
      2941: goto B2941;
      2942: goto B2942;
      2949: goto B2949;
      2959: goto B2959;
    else D.Trap('invalid continuation') end;
  B2938:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(2942); goto B2942 end else begin D.Step(2941); goto B2941 end;
  B2941:
    D.ReturnFrame();
    Exit;
  B2942:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(29)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2949;
    D.Enter(16,D.Frame^);
    Exit;
  B2949:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Global(29)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2959;
    D.Enter(16,D.Frame^);
    Exit;
  B2959:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2960, B2965, B2966, B2976, B2979, B2985, B2994, B3011, B3015, B3019;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2960: goto B2960;
      2965: goto B2965;
      2966: goto B2966;
      2976: goto B2976;
      2979: goto B2979;
      2985: goto B2985;
      2994: goto B2994;
      3011: goto B3011;
      3015: goto B3015;
      3019: goto B3019;
    else D.Trap('invalid continuation') end;
  B2960:
    D.Reserve(1);
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(2966); goto B2966 end else begin D.Step(2965); goto B2965 end;
  B2965:
    D.ReturnFrame();
    Exit;
  B2966:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Cardinal(v1) shl (9 and 31));
    v3 := Ord(16388 < v2);
    if v3=0 then begin D.Step(2979); goto B2979 end else begin D.Step(2976); goto B2976 end;
  B2976:
    D.Trap('TRAP 72');
    Exit;
  B2979:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(29)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2985;
    D.Enter(15,D.Frame^);
    Exit;
  B2985:
    v1 := D.Words[D.Global(29)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := D.Words[D.Global(21)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3015); goto B3015 end else begin D.Step(2994); goto B2994 end;
  B2994:
    v1 := D.Pool()+325;
    v2 := D.Reserve(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Pool()+327;
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 3011;
    D.Enter(2,D.Frame^);
    Exit;
  B3011:
    D.Release(1);
    D.Words[D.Global(11)] := 1;
    begin D.Step(3015); goto B3015 end;
  B3015:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 3019;
    D.Enter(31,D.Frame^);
    Exit;
  B3019:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B3022, B3066, B3067, B3075, B3076, B3080, B3097, B3101, B3122, B3131, B3156, B3167, B3170, B3252, B3260, B3267, B3276, B3288;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      3022: goto B3022;
      3066: goto B3066;
      3067: goto B3067;
      3075: goto B3075;
      3076: goto B3076;
      3080: goto B3080;
      3097: goto B3097;
      3101: goto B3101;
      3122: goto B3122;
      3131: goto B3131;
      3156: goto B3156;
      3167: goto B3167;
      3170: goto B3170;
      3252: goto B3252;
      3260: goto B3260;
      3267: goto B3267;
      3276: goto B3276;
      3288: goto B3288;
    else D.Trap('invalid continuation') end;
  B3022:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Global(30)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>1023) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.ForwardWords(v3,v7,8);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Pool()+335;
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+8)] := 0;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+9)] := 0;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+10)] := 0;
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+12)] := 0;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Bytes[D.ByteIndex(v15,0)];
    v17 := Ord(v16=0);
    if v17=0 then begin D.Step(3067); goto B3067 end else begin D.Step(3066); goto B3066 end;
  B3066:
    D.ReturnFrame();
    Exit;
  B3067:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 229);
    if v3=0 then begin D.Step(3076); goto B3076 end else begin D.Step(3075); goto B3075 end;
  B3075:
    D.ReturnFrame();
    Exit;
  B3076:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 11;
    begin D.Step(3080); goto B3080 end;
  B3080:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(3080); goto B3080 end else begin D.Step(3097); goto B3097 end;
  B3097:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 7;
    begin D.Step(3101); goto B3101 end;
  B3101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(3101); goto B3101 end else begin D.Step(3122); goto B3122 end;
  B3122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,8)] := Byte(46);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 2;
    begin D.Step(3131); goto B3131 end;
  B3131:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (9));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (8));
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(3131); goto B3131 end else begin D.Step(3156); goto B3156 end;
  B3156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,12)] := Byte(0);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Bytes[D.ByteIndex(v2,11)];
    v4 := Ord((Cardinal(4)<32) and Odd(Cardinal(v3) shr (4 and 31)));
    if v4=0 then begin D.Step(3170); goto B3170 end else begin D.Step(3167); goto B3167 end;
  B3167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(3170); goto B3170 end;
  B3170:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Bytes[D.ByteIndex(v1,22)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Bytes[D.ByteIndex(v3,23)];
    v5 := LongInt(Cardinal(v4) shl (8 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := v6 and (31);
    v8 := LongInt(Int64(v7) + (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := SarLongInt(v9,5 and 31);
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := v10 and (63);
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := SarLongInt(v12,6 and 31);
    D.Words[D.Check(D.Frame^+6)] := v13;
    v14 := v13 and (31);
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Bytes[D.ByteIndex(v15,24)];
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Bytes[D.ByteIndex(v17,25)];
    v19 := LongInt(Cardinal(v18) shl (8 and 31));
    v20 := LongInt(Int64(v16) + (v19));
    D.Words[D.Check(D.Frame^+6)] := v20;
    v21 := v20 and (31);
    D.Words[D.Check(D.Frame^+11)] := v21;
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := SarLongInt(v22,5 and 31);
    D.Words[D.Check(D.Frame^+6)] := v23;
    v24 := v23 and (15);
    D.Words[D.Check(D.Frame^+12)] := v24;
    v25 := D.Words[D.Check(D.Frame^+6)];
    v26 := SarLongInt(v25,4 and 31);
    D.Words[D.Check(D.Frame^+6)] := v26;
    v27 := v26 and (127);
    v28 := LongInt(Int64(v27) + (1980));
    D.Words[D.Check(D.Frame^+13)] := v28;
    v29 := Ord(v28 < 1986);
    if v29=0 then begin D.Step(3260); goto B3260 end else begin D.Step(3252); goto B3252 end;
  B3252:
    D.Words[D.Check(D.Frame^+11)] := 1;
    D.Words[D.Check(D.Frame^+12)] := 1;
    D.Words[D.Check(D.Frame^+13)] := 1986;
    begin D.Step(3260); goto B3260 end;
  B3260:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 2017);
    if v2=0 then begin D.Step(3276); goto B3276 end else begin D.Step(3267); goto B3267 end;
  B3267:
    D.Words[D.Check(D.Frame^+11)] := 31;
    D.Words[D.Check(D.Frame^+12)] := 12;
    D.Words[D.Check(D.Frame^+13)] := 2017;
    begin D.Step(3276); goto B3276 end;
  B3276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3288;
    D.Invoke(D.Target(7),8);
    Exit;
  B3288:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+10)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Bytes[D.ByteIndex(v5,26)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Bytes[D.ByteIndex(v7,27)];
    v9 := LongInt(Cardinal(v8) shl (8 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    D.Words[D.Check(Int64(v4)+11)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Bytes[D.ByteIndex(v12,28)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Bytes[D.ByteIndex(v14,29)];
    v16 := LongInt(Cardinal(v15) shl (8 and 31));
    v17 := LongInt(Int64(v13) + (v16));
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Bytes[D.ByteIndex(v18,30)];
    v20 := LongInt(Cardinal(v19) shl (16 and 31));
    v21 := LongInt(Int64(v17) + (v20));
    D.Words[D.Check(Int64(v11)+9)] := v21;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B3327, B3337, B3338, B3344, B3346, B3362, B3378, B3381, B3385, B3425;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      3327: goto B3327;
      3337: goto B3337;
      3338: goto B3338;
      3344: goto B3344;
      3346: goto B3346;
      3362: goto B3362;
      3378: goto B3378;
      3381: goto B3381;
      3385: goto B3385;
      3425: goto B3425;
    else D.Trap('invalid continuation') end;
  B3327:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    begin D.Step(3337); goto B3337 end;
  B3337:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    begin D.Step(3338); goto B3338 end;
  B3338:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(32)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3346); goto B3346 end else begin D.Step(3344); goto B3344 end;
  B3344:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3346:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    v7 := Ord(v6=0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(3378); goto B3378 end end else begin D.Step(3362); goto B3362 end;
  B3362:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    v7 := Ord(v6 = 229);
    D.ResultWord(v7);
    begin D.Step(3378); goto B3378 end;
  B3378:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3385); goto B3385 end else begin D.Step(3381); goto B3381 end;
  B3381:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3337); goto B3337 end;
  B3385:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(30)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>1023) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    D.ForwardWords(v1,v6,8);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Pool()+336;
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+8)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+9)] := 0;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+10)] := 0;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+12)] := 0;
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+8)] := 0;
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v15);
    D.SaveValues();
    PC := 3425;
    D.Invoke(D.Target(7),1);
    Exit;
  B3425:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+10)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+9)] := 0;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B3436, B3447, B3464, B3468, B3489, B3493, B3518, B3527, B3532, B3539, B3557;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50: LongInt;
  begin
    case PC of
      3436: goto B3436;
      3447: goto B3447;
      3464: goto B3464;
      3468: goto B3468;
      3489: goto B3489;
      3493: goto B3493;
      3518: goto B3518;
      3527: goto B3527;
      3532: goto B3532;
      3539: goto B3539;
      3557: goto B3557;
    else D.Trap('invalid continuation') end;
  B3436:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 10;
    begin D.Step(3447); goto B3447 end;
  B3447:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(3447); goto B3447 end else begin D.Step(3464); goto B3464 end;
  B3464:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 7;
    begin D.Step(3468); goto B3468 end;
  B3468:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(3468); goto B3468 end else begin D.Step(3489); goto B3489 end;
  B3489:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 2;
    begin D.Step(3493); goto B3493 end;
  B3493:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (8));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (9));
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(3493); goto B3493 end else begin D.Step(3518); goto B3518 end;
  B3518:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v1,11)] := Byte(32);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=0 then begin D.Step(3532); goto B3532 end else begin D.Step(3527); goto B3527 end;
  B3527:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v1,11)] := Byte(48);
    begin D.Step(3532); goto B3532 end;
  B3532:
    v1 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 3539;
    D.Invoke(D.Target(7),1);
    Exit;
  B3539:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Check(D.Frame^+13);
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+1)] := v4;
    v6 := D.Check(D.Frame^+12);
    v7 := D.Check(D.Frame^+11);
    v8 := D.Check(D.Frame^+9);
    v9 := D.Check(D.Frame^+8);
    v10 := D.Check(D.Frame^+7);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3557;
    D.Invoke(D.Target(7),9);
    Exit;
  B3557:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) - (1980));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Cardinal(v5) shl (6 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Cardinal(v7) shl (5 and 31));
    v9 := LongInt(Int64(v3) + (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v10,22)] := Byte(v11);
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := SarLongInt(v13,8 and 31);
    D.Bytes[D.ByteIndex(v12,23)] := Byte(v14);
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := D.Words[D.Check(D.Frame^+13)];
    v18 := LongInt(Cardinal(v17) shl (4 and 31));
    v19 := LongInt(Int64(v16) + (v18));
    v20 := LongInt(Cardinal(v19) shl (5 and 31));
    v21 := LongInt(Int64(v15) + (v20));
    D.Words[D.Check(D.Frame^+11)] := v21;
    v22 := D.Words[D.Check(D.Frame^+10)];
    v23 := D.Words[D.Check(D.Frame^+11)];
    D.Bytes[D.ByteIndex(v22,24)] := Byte(v23);
    v24 := D.Words[D.Check(D.Frame^+10)];
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := SarLongInt(v25,8 and 31);
    D.Bytes[D.ByteIndex(v24,25)] := Byte(v26);
    v27 := D.Words[D.Check(D.Frame^+10)];
    v28 := D.Words[D.Check(D.Frame^+4)];
    v29 := D.Words[D.Check(Int64(v28)+11)];
    D.Bytes[D.ByteIndex(v27,26)] := Byte(v29);
    v30 := D.Words[D.Check(D.Frame^+10)];
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := D.Words[D.Check(Int64(v31)+11)];
    v33 := SarLongInt(v32,8 and 31);
    D.Bytes[D.ByteIndex(v30,27)] := Byte(v33);
    v34 := D.Words[D.Check(D.Frame^+10)];
    v35 := D.Words[D.Check(D.Frame^+4)];
    v36 := D.Words[D.Check(Int64(v35)+9)];
    D.Bytes[D.ByteIndex(v34,28)] := Byte(v36);
    v37 := D.Words[D.Check(D.Frame^+10)];
    v38 := D.Words[D.Check(D.Frame^+4)];
    v39 := D.Words[D.Check(Int64(v38)+9)];
    v40 := SarLongInt(v39,8 and 31);
    D.Bytes[D.ByteIndex(v37,29)] := Byte(v40);
    v41 := D.Words[D.Check(D.Frame^+10)];
    v42 := D.Words[D.Check(D.Frame^+4)];
    v43 := D.Words[D.Check(Int64(v42)+9)];
    v44 := SarLongInt(v43,16 and 31);
    D.Bytes[D.ByteIndex(v41,30)] := Byte(v44);
    v45 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v45,31)] := Byte(0);
    v46 := D.Words[D.Global(30)];
    v47 := D.Words[D.Check(D.Frame^+5)];
    if (v47<0) or (v47>1023) then D.Trap('range');
    v48 := LongInt(Cardinal(v47) shl (3 and 31));
    v49 := LongInt(Int64(v46) + (v48));
    v50 := D.Words[D.Check(D.Frame^+10)];
    D.ForwardWords(v49,v50,8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3665, B3671, B3672, B3680, B3685, B3689, B3694, B3701, B3707, B3710, B3719, B3726, B3729, B3734, B3754, B3759, B3767, B3772, B3779, B3783, B3793, B3796;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3665: goto B3665;
      3671: goto B3671;
      3672: goto B3672;
      3680: goto B3680;
      3685: goto B3685;
      3689: goto B3689;
      3694: goto B3694;
      3701: goto B3701;
      3707: goto B3707;
      3710: goto B3710;
      3719: goto B3719;
      3726: goto B3726;
      3729: goto B3729;
      3734: goto B3734;
      3754: goto B3754;
      3759: goto B3759;
      3767: goto B3767;
      3772: goto B3772;
      3779: goto B3779;
      3783: goto B3783;
      3793: goto B3793;
      3796: goto B3796;
    else D.Trap('invalid continuation') end;
  B3665:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(11)];
    if v2=0 then begin D.Step(3672); goto B3672 end else begin D.Step(3671); goto B3671 end;
  B3671:
    D.ReturnFrame();
    Exit;
  B3672:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(31)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(3685); goto B3685 end else begin D.Step(3680); goto B3680 end;
  B3680:
    v1 := D.Words[D.Global(19)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3719); goto B3719 end;
  B3685:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(3689); goto B3689 end;
  B3689:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(1 < v1);
    if v2=0 then begin D.Step(3710); goto B3710 end else begin D.Step(3694); goto B3694 end;
  B3694:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 4095);
    if v2=0 then begin D.Step(3710); goto B3710 end else begin D.Step(3701); goto B3701 end;
  B3701:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 3707;
    D.Enter(27,D.Frame^);
    Exit;
  B3707:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(3689); goto B3689 end;
  B3710:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(16)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Global(14)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := SarLongInt(v5,5 and 31);
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(3719); goto B3719 end;
  B3719:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 1024);
    if v2=0 then begin D.Step(3729); goto B3729 end else begin D.Step(3726); goto B3726 end;
  B3726:
    D.Trap('TRAP 72');
    Exit;
  B3729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(3759); goto B3759 end else begin D.Step(3734); goto B3734 end;
  B3734:
    v1 := D.Words[D.Global(19)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Words[D.Global(14)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(18)];
    v6 := D.Words[D.Global(22)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Global(30)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3754;
    D.Enter(15,D.Frame^);
    Exit;
  B3754:
    v1 := D.Words[D.Global(19)];
    D.Words[D.Global(32)] := v1;
    D.ReturnFrame();
    Exit;
  B3759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(32)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(30)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3767); goto B3767 end;
  B3767:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(1 < v1);
    if v2=0 then begin D.Step(3796); goto B3796 end else begin D.Step(3772); goto B3772 end;
  B3772:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 4095);
    if v2=0 then begin D.Step(3796); goto B3796 end else begin D.Step(3779); goto B3779 end;
  B3779:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3783;
    D.Enter(17,D.Frame^);
    Exit;
  B3783:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Global(26)];
    v3 := SarLongInt(v2,2 and 31);
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    PC := 3793;
    D.Enter(27,D.Frame^);
    Exit;
  B3793:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(3767); goto B3767 end;
  B3796:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3797, B3802, B3803, B3812, B3832, B3833, B3836, B3841, B3848, B3852, B3862, B3865;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3797: goto B3797;
      3802: goto B3802;
      3803: goto B3803;
      3812: goto B3812;
      3832: goto B3832;
      3833: goto B3833;
      3836: goto B3836;
      3841: goto B3841;
      3848: goto B3848;
      3852: goto B3852;
      3862: goto B3862;
      3865: goto B3865;
    else D.Trap('invalid continuation') end;
  B3797:
    D.Reserve(4);
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(3803); goto B3803 end else begin D.Step(3802); goto B3802 end;
  B3802:
    D.ReturnFrame();
    Exit;
  B3803:
    v1 := D.Words[D.Global(30)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(31)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(3833); goto B3833 end else begin D.Step(3812); goto B3812 end;
  B3812:
    v1 := D.Words[D.Global(19)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Words[D.Global(14)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(18)];
    v6 := D.Words[D.Global(22)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3832;
    D.Enter(16,D.Frame^);
    Exit;
  B3832:
    D.ReturnFrame();
    Exit;
  B3833:
    v1 := D.Words[D.Global(31)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3836); goto B3836 end;
  B3836:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(1 < v1);
    if v2=0 then begin D.Step(3865); goto B3865 end else begin D.Step(3841); goto B3841 end;
  B3841:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 4095);
    if v2=0 then begin D.Step(3865); goto B3865 end else begin D.Step(3848); goto B3848 end;
  B3848:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3852;
    D.Enter(19,D.Frame^);
    Exit;
  B3852:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Global(26)];
    v3 := SarLongInt(v2,2 and 31);
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 3862;
    D.Enter(27,D.Frame^);
    Exit;
  B3862:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3836); goto B3836 end;
  B3865:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3866, B3882, B3903, B3915, B3933, B3941, B3951, B3956, B3965;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3866: goto B3866;
      3882: goto B3882;
      3903: goto B3903;
      3915: goto B3915;
      3933: goto B3933;
      3941: goto B3941;
      3951: goto B3951;
      3956: goto B3956;
      3965: goto B3965;
    else D.Trap('invalid continuation') end;
  B3866:
    D.Reserve(7);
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
    v8 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v8;
    D.Words[D.Check(D.Frame^+7)] := 8;
    D.Words[D.Check(D.Frame^+10)] := 10;
    begin D.Step(3882); goto B3882 end;
  B3882:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v4,v6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(3882); goto B3882 end else begin D.Step(3903); goto B3903 end;
  B3903:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (11<0) or (11>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,11)] := Byte(0);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 1023;
    begin D.Step(3915); goto B3915 end;
  B3915:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(30)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ForwardWords(v1,v5,8);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Bytes[D.ByteIndex(v6,0)];
    if v7=0 then begin D.Step(3956); goto B3956 end else begin D.Step(3933); goto B3933 end;
  B3933:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 229);
    if v3=0 then begin D.Step(3956); goto B3956 end else begin D.Step(3941); goto B3941 end;
  B3941:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v1,11)] := Byte(0);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(3956); goto B3956 end else begin D.Step(3951); goto B3951 end;
  B3951:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3956:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3915); goto B3915 end else begin D.Step(3965); goto B3965 end;
  B3965:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3967, B3972, B3977, B3987, B4002, B4012, B4024, B4029, B4039, B4057;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3967: goto B3967;
      3972: goto B3972;
      3977: goto B3977;
      3987: goto B3987;
      4002: goto B4002;
      4012: goto B4012;
      4024: goto B4024;
      4029: goto B4029;
      4039: goto B4039;
      4057: goto B4057;
    else D.Trap('invalid continuation') end;
  B3967:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(3972); goto B3972 end;
  B3972:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 7);
    if v2=0 then begin D.Step(4002); goto B4002 end else begin D.Step(3977); goto B3977 end;
  B3977:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    if v5=0 then begin D.Step(4002); goto B4002 end else begin D.Step(3987); goto B3987 end;
  B3987:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(3972); goto B3972 end;
  B4002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (9<0) or (9>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,9)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(4057); goto B4057 end else begin D.Step(4012); goto B4012 end;
  B4012:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(46);
    v4 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v4)],1);
    D.Words[D.Check(D.Frame^+9)] := 9;
    begin D.Step(4024); goto B4024 end;
  B4024:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 11);
    if v2=0 then begin D.Step(4057); goto B4057 end else begin D.Step(4029); goto B4029 end;
  B4029:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    if v5=0 then begin D.Step(4057); goto B4057 end else begin D.Step(4039); goto B4039 end;
  B4039:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(4024); goto B4024 end;
  B4057:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4064, B4071, B4087, B4102, B4107, B4114, B4124, B4142, B4149, B4159, B4164, B4172, B4173, B4178, B4183, B4190, B4213;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4064: goto B4064;
      4071: goto B4071;
      4087: goto B4087;
      4102: goto B4102;
      4107: goto B4107;
      4114: goto B4114;
      4124: goto B4124;
      4142: goto B4142;
      4149: goto B4149;
      4159: goto B4159;
      4164: goto B4164;
      4172: goto B4172;
      4173: goto B4173;
      4178: goto B4178;
      4183: goto B4183;
      4190: goto B4190;
      4213: goto B4213;
    else D.Trap('invalid continuation') end;
  B4064:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 11;
    begin D.Step(4071); goto B4071 end;
  B4071:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(4071); goto B4071 end else begin D.Step(4087); goto B4087 end;
  B4087:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (8<0) or (8>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,8)] := Byte(46);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (12<0) or (12>v4) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,12)] := Byte(0);
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(4102); goto B4102 end;
  B4102:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 7);
    if v2=0 then begin D.Step(4142); goto B4142 end else begin D.Step(4107); goto B4107 end;
  B4107:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(4142); goto B4142 end else begin D.Step(4114); goto B4114 end;
  B4114:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(4142); goto B4142 end else begin D.Step(4124); goto B4124 end;
  B4124:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    v8 := v7 and (127);
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v8);
    v9 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(4102); goto B4102 end;
  B4142:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(4164); goto B4164 end else begin D.Step(4149); goto B4149 end;
  B4149:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(4164); goto B4164 end else begin D.Step(4159); goto B4159 end;
  B4159:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4142); goto B4142 end;
  B4164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(4173); goto B4173 end else begin D.Step(4172); goto B4172 end;
  B4172:
    D.ReturnFrame();
    Exit;
  B4173:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(4178); goto B4178 end;
  B4178:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 3);
    if v2=0 then begin D.Step(4213); goto B4213 end else begin D.Step(4183); goto B4183 end;
  B4183:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(4213); goto B4213 end else begin D.Step(4190); goto B4190 end;
  B4190:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(9) + (v2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    v9 := v8 and (127);
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v9);
    v10 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v11)],1);
    begin D.Step(4178); goto B4178 end;
  B4213:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4214, B4220, B4227, B4240, B4247;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4214: goto B4214;
      4220: goto B4220;
      4227: goto B4227;
      4240: goto B4240;
      4247: goto B4247;
    else D.Trap('invalid continuation') end;
  B4214:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(4220); goto B4220 end;
  B4220:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(4247); goto B4247 end else begin D.Step(4227); goto B4227 end;
  B4227:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.ResultWord(v7);
    PC := 4240;
    D.Invoke(D.Target(1),2);
    Exit;
  B4240:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(4220); goto B4220 end;
  B4247:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B4248, B4254, B4261, B4274, B4281;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4248: goto B4248;
      4254: goto B4254;
      4261: goto B4261;
      4274: goto B4274;
      4281: goto B4281;
    else D.Trap('invalid continuation') end;
  B4248:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(4254); goto B4254 end;
  B4254:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(4281); goto B4281 end else begin D.Step(4261); goto B4261 end;
  B4261:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.ResultWord(v7);
    PC := 4274;
    D.Invoke(D.Target(1),3);
    Exit;
  B4274:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(4254); goto B4254 end;
  B4281:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B4282, B4292, B4294, B4299, B4303, B4305, B4309, B4312, B4314, B4335, B4347, B4370, B4384, B4388, B4390, B4394, B4403, B4405, B4411, B4415, B4420, B4446, B4456, B4458, B4484, B4494, B4496, B4501, B4527, B4537, B4539, B4563, B4573, B4577, B4579, B4581;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4282: goto B4282;
      4292: goto B4292;
      4294: goto B4294;
      4299: goto B4299;
      4303: goto B4303;
      4305: goto B4305;
      4309: goto B4309;
      4312: goto B4312;
      4314: goto B4314;
      4335: goto B4335;
      4347: goto B4347;
      4370: goto B4370;
      4384: goto B4384;
      4388: goto B4388;
      4390: goto B4390;
      4394: goto B4394;
      4403: goto B4403;
      4405: goto B4405;
      4411: goto B4411;
      4415: goto B4415;
      4420: goto B4420;
      4446: goto B4446;
      4456: goto B4456;
      4458: goto B4458;
      4484: goto B4484;
      4494: goto B4494;
      4496: goto B4496;
      4501: goto B4501;
      4527: goto B4527;
      4537: goto B4537;
      4539: goto B4539;
      4563: goto B4563;
      4573: goto B4573;
      4577: goto B4577;
      4579: goto B4579;
      4581: goto B4581;
    else D.Trap('invalid continuation') end;
  B4282:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(4294); goto B4294 end else begin D.Step(4292); goto B4292 end;
  B4292:
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(4294); goto B4294 end;
  B4294:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4303); goto B4303 end else begin D.Step(4299); goto B4299 end;
  B4299:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(4305); goto B4305 end;
  B4303:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(4305); goto B4305 end;
  B4305:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4394); goto B4394 end else begin D.Step(4309); goto B4309 end;
  B4309:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 4312;
    D.Enter(4,D.Frame^);
    Exit;
  B4312:
    D.ResultWord(1);
    PC := 4314;
    D.Enter(6,D.Frame^);
    Exit;
  B4314:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Global(7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 4335;
    D.Invoke(D.Target(8),8);
    Exit;
  B4335:
    v1 := D.Pool()+337;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4347;
    D.Invoke(D.Target(8),5);
    Exit;
  B4347:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 4370;
    D.Invoke(D.Target(8),8);
    Exit;
  B4370:
    v1 := D.Pool()+339;
    v2 := D.Reserve(0);
    v3 := D.Pool()+341;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4384;
    D.Invoke(D.Target(8),5);
    Exit;
  B4384:
    D.Release(1);
    D.ResultWord(0);
    PC := 4388;
    D.Enter(4,D.Frame^);
    Exit;
  B4388:
    D.ResultWord(0);
    PC := 4390;
    D.Enter(6,D.Frame^);
    Exit;
  B4390:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4394:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (33));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.ResultWord(1);
    PC := 4403;
    D.Enter(4,D.Frame^);
    Exit;
  B4403:
    D.ResultWord(1);
    PC := 4405;
    D.Enter(6,D.Frame^);
    Exit;
  B4405:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(4577); goto B4577 end else begin D.Step(4411); goto B4411 end;
  B4411:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(4496); goto B4496 end else begin D.Step(4415); goto B4415 end;
  B4415:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4458); goto B4458 end else begin D.Step(4420); goto B4420 end;
  B4420:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Check(Int64(v11)+32);
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := LongInt(Int64(v12) - (v14));
    D.ResultWord(v7);
    D.ResultWord(v15);
    PC := 4446;
    D.Invoke(D.Target(8),8);
    Exit;
  B4446:
    v1 := D.Pool()+342;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4456;
    D.Invoke(D.Target(8),5);
    Exit;
  B4456:
    begin D.Step(4573); goto B4573 end;
  B4458:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := LongInt(Int64(v14) - (1));
    D.ResultWord(v7);
    D.ResultWord(v15);
    PC := 4484;
    D.Invoke(D.Target(8),8);
    Exit;
  B4484:
    v1 := D.Pool()+343;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4494;
    D.Invoke(D.Target(8),5);
    Exit;
  B4494:
    begin D.Step(4573); goto B4573 end;
  B4496:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4539); goto B4539 end else begin D.Step(4501); goto B4501 end;
  B4501:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Check(Int64(v11)+32);
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := LongInt(Int64(v12) - (v14));
    D.ResultWord(v7);
    D.ResultWord(v15);
    PC := 4527;
    D.Invoke(D.Target(8),8);
    Exit;
  B4527:
    v1 := D.Pool()+344;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4537;
    D.Invoke(D.Target(8),5);
    Exit;
  B4537:
    begin D.Step(4573); goto B4573 end;
  B4539:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v11) + (v13));
    D.ResultWord(v7);
    D.ResultWord(v14);
    PC := 4563;
    D.Invoke(D.Target(8),8);
    Exit;
  B4563:
    v1 := D.Pool()+345;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4573;
    D.Invoke(D.Target(8),5);
    Exit;
  B4573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4405); goto B4405 end;
  B4577:
    D.ResultWord(0);
    PC := 4579;
    D.Enter(4,D.Frame^);
    Exit;
  B4579:
    D.ResultWord(0);
    PC := 4581;
    D.Enter(6,D.Frame^);
    Exit;
  B4581:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B4582, B4595, B4618, B4623, B4629, B4637, B4645, B4659, B4665, B4672, B4678, B4693, B4697;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      4582: goto B4582;
      4595: goto B4595;
      4618: goto B4618;
      4623: goto B4623;
      4629: goto B4629;
      4637: goto B4637;
      4645: goto B4645;
      4659: goto B4659;
      4665: goto B4665;
      4672: goto B4672;
      4678: goto B4678;
      4693: goto B4693;
      4697: goto B4697;
    else D.Trap('invalid continuation') end;
  B4582:
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 1;
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.ResultWord(v5);
    PC := 4595;
    D.Enter(27,D.Frame^);
    Exit;
  B4595:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+10)] := v2;
    v4 := D.Words[D.Global(23)];
    v5 := D.Words[D.Global(24)];
    v6 := LongInt(Int64(v4) * (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Global(27)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+10)];
    v10 := LongInt(Int64(v9) - (2));
    v11 := D.Words[D.Global(16)];
    v12 := LongInt(Int64(v10) * (v11));
    v13 := LongInt(Int64(v7) + (v12));
    v14 := D.Words[D.Check(D.Frame^+6)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v13,v14,kdMod);
    v16 := LongInt(Int64(v6) - (v15));
    D.Words[D.Check(D.Frame^+6)] := v16;
    begin D.Step(4618); goto B4618 end;
  B4618:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4672); goto B4672 end else begin D.Step(4623); goto B4623 end;
  B4623:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(1 < v2);
    if v3=0 then begin D.Step(4672); goto B4672 end else begin D.Step(4629); goto B4629 end;
  B4629:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 < 4095);
    if v3=0 then begin D.Step(4672); goto B4672 end else begin D.Step(4637); goto B4637 end;
  B4637:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(4672); goto B4672 end else begin D.Step(4645); goto B4645 end;
  B4645:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(26)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+16)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := Ord(v4 <= v7);
    if v8=0 then begin D.Step(4672); goto B4672 end else begin D.Step(4659); goto B4659 end;
  B4659:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.ResultWord(v3);
    PC := 4665;
    D.Enter(27,D.Frame^);
    Exit;
  B4665:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+10)] := v2;
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(4618); goto B4618 end;
  B4672:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4678;
    D.Enter(18,D.Frame^);
    Exit;
  B4678:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Global(26)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) * (v3));
    D.Words[D.Check(Int64(v1)+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    v7 := D.Words[D.Global(26)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := Ord(v6 < v9);
    if v10=0 then begin D.Step(4697); goto B4697 end else begin D.Step(4693); goto B4693 end;
  B4693:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    D.Words[D.Check(Int64(v1)+13)] := v3;
    begin D.Step(4697); goto B4697 end;
  B4697:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B4698, B4729, B4730, B4739, B4754, B4760, B4773, B4778, B4784, B4786, B4791, B4818, B4823, B4834, B4835, B4851, B4854, B4862, B4863, B4884, B4887, B4908, B4913, B4920, B4922, B4931, B4941, B4950, B4955, B4970, B4990, B4995, B5009, B5014, B5032, B5039, B5053, B5054, B5071, B5079, B5082, B5096, B5097, B5101, B5110, B5112, B5118, B5123, B5130, B5141, B5143, B5157, B5158, B5168, B5177, B5189, B5194, B5195, B5208, B5209, B5216, B5217, B5224, B5225, B5230, B5231;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4698: goto B4698;
      4729: goto B4729;
      4730: goto B4730;
      4739: goto B4739;
      4754: goto B4754;
      4760: goto B4760;
      4773: goto B4773;
      4778: goto B4778;
      4784: goto B4784;
      4786: goto B4786;
      4791: goto B4791;
      4818: goto B4818;
      4823: goto B4823;
      4834: goto B4834;
      4835: goto B4835;
      4851: goto B4851;
      4854: goto B4854;
      4862: goto B4862;
      4863: goto B4863;
      4884: goto B4884;
      4887: goto B4887;
      4908: goto B4908;
      4913: goto B4913;
      4920: goto B4920;
      4922: goto B4922;
      4931: goto B4931;
      4941: goto B4941;
      4950: goto B4950;
      4955: goto B4955;
      4970: goto B4970;
      4990: goto B4990;
      4995: goto B4995;
      5009: goto B5009;
      5014: goto B5014;
      5032: goto B5032;
      5039: goto B5039;
      5053: goto B5053;
      5054: goto B5054;
      5071: goto B5071;
      5079: goto B5079;
      5082: goto B5082;
      5096: goto B5096;
      5097: goto B5097;
      5101: goto B5101;
      5110: goto B5110;
      5112: goto B5112;
      5118: goto B5118;
      5123: goto B5123;
      5130: goto B5130;
      5141: goto B5141;
      5143: goto B5143;
      5157: goto B5157;
      5158: goto B5158;
      5168: goto B5168;
      5177: goto B5177;
      5189: goto B5189;
      5194: goto B5194;
      5195: goto B5195;
      5208: goto B5208;
      5209: goto B5209;
      5216: goto B5216;
      5217: goto B5217;
      5224: goto B5224;
      5225: goto B5225;
      5230: goto B5230;
      5231: goto B5231;
    else D.Trap('invalid continuation') end;
  B4698:
    D.Reserve(16);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+17)] := v4;
    D.Words[D.Check(D.Frame^+18)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+19)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Pool()+474;
    D.CompareText(v6,v7,v8,v9);
    v10 := Ord(v8 = v9);
    if v10=0 then begin D.Step(4730); goto B4730 end else begin D.Step(4729); goto B4729 end;
  B4729:
    D.ReturnFrame();
    Exit;
  B4730:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 4739;
    D.Enter(40,D.Frame^);
    Exit;
  B4739:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4754;
    D.Enter(44,D.Frame^);
    Exit;
  B4754:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 4760;
    D.Enter(42,D.Frame^);
    Exit;
  B4760:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Pool()+475;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 4773;
    D.Invoke(D.Target(3),1);
    Exit;
  B4773:
    v1 := D.ExternalWord(D.Target(3),8);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4784); goto B4784 end end else begin D.Step(4778); goto B4778 end;
  B4778:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := Ord(v1 = 137);
    D.ResultWord(v2);
    begin D.Step(4784); goto B4784 end;
  B4784:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4835); goto B4835 end else begin D.Step(4786); goto B4786 end;
  B4786:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4791;
    D.Invoke(D.Target(3),3);
    Exit;
  B4791:
    v1 := D.Reserve(4);
    v2 := D.Pool()+476;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 23;
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 31;
    v4 := D.Pool()+482;
    v5 := D.Pool()+485;
    D.ResultWord(v4);
    D.ResultWord(11);
    D.ResultWord(v5);
    D.ResultWord(6);
    PC := 4818;
    D.Enter(3,D.Frame^);
    Exit;
  B4818:
    D.Release(4);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4835); goto B4835 end else begin D.Step(4823); goto B4823 end;
  B4823:
    v1 := D.Pool()+487;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4834;
    D.Enter(44,D.Frame^);
    Exit;
  B4834:
    D.ReturnFrame();
    Exit;
  B4835:
    v1 := D.Check(D.Frame^+6);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Pool()+488;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 4851;
    D.Invoke(D.Target(3),2);
    Exit;
  B4851:
    D.Release(1);
    PC := 4854;
    D.Enter(8,D.Frame^);
    Exit;
  B4854:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 4862;
    D.Invoke(D.Target(3),28);
    Exit;
  B4862:
    PC := 4863;
    D.Enter(8,D.Frame^);
    Exit;
  B4863:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Check(D.Frame^+16);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(23)];
    v5 := D.Words[D.Global(24)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := D.Words[D.Global(14)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := LongInt(Int64(v8) + (v8));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 4884;
    D.Invoke(D.Target(2),3);
    Exit;
  B4884:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5112); goto B5112 end else begin D.Step(4887); goto B4887 end;
  B4887:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Check(D.Frame^+18);
    v6 := D.Check(D.Frame^+19);
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 4908;
    D.Invoke(D.Target(2),3);
    Exit;
  B4908:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(1 < v1);
    if v2=0 then begin D.Step(4941); goto B4941 end else begin D.Step(4913); goto B4913 end;
  B4913:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 4095);
    if v2=0 then begin D.Step(4941); goto B4941 end else begin D.Step(4920); goto B4920 end;
  B4920:
    PC := 4922;
    D.Enter(46,D.Frame^);
    Exit;
  B4922:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 4931;
    D.Invoke(D.Target(11),2);
    Exit;
  B4931:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+13)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+11);
    v4 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(4908); goto B4908 end;
  B4941:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    begin D.Step(4950); goto B4950 end;
  B4950:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5079); goto B5079 end else begin D.Step(4955); goto B4955 end;
  B4955:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 >= 32);
    if v5=0 then begin D.Step(4990); goto B4990 end else begin D.Step(4970); goto B4970 end;
  B4970:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Pool()+410;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(5032); goto B5032 end;
  B4990:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 10);
    if v2=0 then begin D.Step(5009); goto B5009 end else begin D.Step(4995); goto B4995 end;
  B4995:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(30);
    v4 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(5032); goto B5032 end;
  B5009:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 13);
    if v2=0 then begin D.Step(5032); goto B5032 end else begin D.Step(5014); goto B5014 end;
  B5014:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Pool()+410;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(5032); goto B5032 end;
  B5032:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 4096);
    if v2=0 then begin D.Step(5071); goto B5071 end else begin D.Step(5039); goto B5039 end;
  B5039:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5053;
    D.Invoke(D.Target(3),35);
    Exit;
  B5053:
    PC := 5054;
    D.Enter(8,D.Frame^);
    Exit;
  B5054:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+9)] := 0;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Check(D.Frame^+12);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5071;
    D.Enter(44,D.Frame^);
    Exit;
  B5071:
    v1 := D.Check(D.Frame^+14);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(4950); goto B4950 end;
  B5079:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5101); goto B5101 end else begin D.Step(5082); goto B5082 end;
  B5082:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5096;
    D.Invoke(D.Target(3),35);
    Exit;
  B5096:
    PC := 5097;
    D.Enter(8,D.Frame^);
    Exit;
  B5097:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(5101); goto B5101 end;
  B5101:
    v1 := D.Check(D.Frame^+18);
    v2 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 5110;
    D.Invoke(D.Target(2),3);
    Exit;
  B5110:
    begin D.Step(5168); goto B5168 end;
  B5112:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(5118); goto B5118 end;
  B5118:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(1 < v1);
    if v2=0 then begin D.Step(5168); goto B5168 end else begin D.Step(5123); goto B5123 end;
  B5123:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 4095);
    if v2=0 then begin D.Step(5168); goto B5168 end else begin D.Step(5130); goto B5130 end;
  B5130:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5141;
    D.Enter(44,D.Frame^);
    Exit;
  B5141:
    PC := 5143;
    D.Enter(46,D.Frame^);
    Exit;
  B5143:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5157;
    D.Invoke(D.Target(3),35);
    Exit;
  B5157:
    PC := 5158;
    D.Enter(8,D.Frame^);
    Exit;
  B5158:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+13)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+11);
    v4 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(5118); goto B5118 end;
  B5168:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 5177;
    D.Invoke(D.Target(2),3);
    Exit;
  B5177:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5189;
    D.Enter(44,D.Frame^);
    Exit;
  B5189:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5194;
    D.Invoke(D.Target(3),3);
    Exit;
  B5194:
    PC := 5195;
    D.Enter(8,D.Frame^);
    Exit;
  B5195:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Pool()+489;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 5208;
    D.Invoke(D.Target(3),1);
    Exit;
  B5208:
    PC := 5209;
    D.Enter(8,D.Frame^);
    Exit;
  B5209:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 5216;
    D.Invoke(D.Target(3),25);
    Exit;
  B5216:
    PC := 5217;
    D.Enter(8,D.Frame^);
    Exit;
  B5217:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 5224;
    D.Invoke(D.Target(3),25);
    Exit;
  B5224:
    PC := 5225;
    D.Enter(8,D.Frame^);
    Exit;
  B5225:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5230;
    D.Invoke(D.Target(3),3);
    Exit;
  B5230:
    PC := 5231;
    D.Enter(8,D.Frame^);
    Exit;
  B5231:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B5232, B5247, B5270, B5276, B5282, B5290, B5300, B5315, B5321, B5329;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      5232: goto B5232;
      5247: goto B5247;
      5270: goto B5270;
      5276: goto B5276;
      5282: goto B5282;
      5290: goto B5290;
      5300: goto B5300;
      5315: goto B5315;
      5321: goto B5321;
      5329: goto B5329;
    else D.Trap('invalid continuation') end;
  B5232:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.Words[D.Check(Int64(v1)+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+14)] := 1;
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+12)];
    D.ResultWord(v7);
    PC := 5247;
    D.Enter(27,D.Frame^);
    Exit;
  B5247:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+12)] := v2;
    v4 := D.Words[D.Global(23)];
    v5 := D.Words[D.Global(24)];
    v6 := LongInt(Int64(v4) * (v5));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Global(27)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+12)];
    v10 := LongInt(Int64(v9) - (2));
    v11 := D.Words[D.Global(16)];
    v12 := LongInt(Int64(v10) * (v11));
    v13 := LongInt(Int64(v7) + (v12));
    v14 := D.Words[D.Check(D.Frame^+4)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v13,v14,kdMod);
    v16 := LongInt(Int64(v6) - (v15));
    D.Words[D.Check(D.Frame^+4)] := v16;
    begin D.Step(5270); goto B5270 end;
  B5270:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(5329); goto B5329 end else begin D.Step(5276); goto B5276 end;
  B5276:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(1 < v2);
    if v3=0 then begin D.Step(5329); goto B5329 end else begin D.Step(5282); goto B5282 end;
  B5282:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 < 4095);
    if v3=0 then begin D.Step(5329); goto B5329 end else begin D.Step(5290); goto B5290 end;
  B5290:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := Ord(v5 = v7);
    if v8=0 then begin D.Step(5329); goto B5329 end else begin D.Step(5300); goto B5300 end;
  B5300:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(26)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+21)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := Ord(v5 <= v8);
    if v9=0 then begin D.Step(5329); goto B5329 end else begin D.Step(5315); goto B5315 end;
  B5315:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.ResultWord(v3);
    PC := 5321;
    D.Enter(27,D.Frame^);
    Exit;
  B5321:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+12)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (14));
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(5270); goto B5270 end;
  B5329:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Global(26)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := LongInt(Int64(v2) * (v4));
    D.Words[D.Check(Int64(v1)+18)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B5338, B5373, B5374, B5383, B5394, B5405, B5417, B5423, B5441, B5444, B5452, B5453, B5459, B5462, B5470, B5472, B5499, B5504, B5515, B5520, B5521, B5525, B5529, B5536, B5538, B5540, B5542, B5547, B5550, B5567, B5574, B5575, B5585, B5602, B5609, B5610, B5613, B5627, B5643, B5644, B5657, B5686, B5691, B5703, B5706, B5717, B5731, B5743, B5754, B5769, B5772, B5789, B5796, B5797, B5804, B5823, B5826, B5839, B5845, B5860, B5881, B5887, B5892, B5896, B5901, B5913, B5915, B5933, B5939, B5941, B5959, B5973, B5992, B5998, B6004, B6006, B6024, B6032, B6035, B6041, B6045, B6058, B6060, B6067, B6073, B6084, B6086, B6093, B6099, B6103, B6119, B6120, B6126, B6138, B6142, B6151;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      5338: goto B5338;
      5373: goto B5373;
      5374: goto B5374;
      5383: goto B5383;
      5394: goto B5394;
      5405: goto B5405;
      5417: goto B5417;
      5423: goto B5423;
      5441: goto B5441;
      5444: goto B5444;
      5452: goto B5452;
      5453: goto B5453;
      5459: goto B5459;
      5462: goto B5462;
      5470: goto B5470;
      5472: goto B5472;
      5499: goto B5499;
      5504: goto B5504;
      5515: goto B5515;
      5520: goto B5520;
      5521: goto B5521;
      5525: goto B5525;
      5529: goto B5529;
      5536: goto B5536;
      5538: goto B5538;
      5540: goto B5540;
      5542: goto B5542;
      5547: goto B5547;
      5550: goto B5550;
      5567: goto B5567;
      5574: goto B5574;
      5575: goto B5575;
      5585: goto B5585;
      5602: goto B5602;
      5609: goto B5609;
      5610: goto B5610;
      5613: goto B5613;
      5627: goto B5627;
      5643: goto B5643;
      5644: goto B5644;
      5657: goto B5657;
      5686: goto B5686;
      5691: goto B5691;
      5703: goto B5703;
      5706: goto B5706;
      5717: goto B5717;
      5731: goto B5731;
      5743: goto B5743;
      5754: goto B5754;
      5769: goto B5769;
      5772: goto B5772;
      5789: goto B5789;
      5796: goto B5796;
      5797: goto B5797;
      5804: goto B5804;
      5823: goto B5823;
      5826: goto B5826;
      5839: goto B5839;
      5845: goto B5845;
      5860: goto B5860;
      5881: goto B5881;
      5887: goto B5887;
      5892: goto B5892;
      5896: goto B5896;
      5901: goto B5901;
      5913: goto B5913;
      5915: goto B5915;
      5933: goto B5933;
      5939: goto B5939;
      5941: goto B5941;
      5959: goto B5959;
      5973: goto B5973;
      5992: goto B5992;
      5998: goto B5998;
      6004: goto B6004;
      6006: goto B6006;
      6024: goto B6024;
      6032: goto B6032;
      6035: goto B6035;
      6041: goto B6041;
      6045: goto B6045;
      6058: goto B6058;
      6060: goto B6060;
      6067: goto B6067;
      6073: goto B6073;
      6084: goto B6084;
      6086: goto B6086;
      6093: goto B6093;
      6099: goto B6099;
      6103: goto B6103;
      6119: goto B6119;
      6120: goto B6120;
      6126: goto B6126;
      6138: goto B6138;
      6142: goto B6142;
      6151: goto B6151;
    else D.Trap('invalid continuation') end;
  B5338:
    D.Reserve(22);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+20)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+21)] := v4;
    D.Words[D.Check(D.Frame^+22)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+23)] := v5;
    v6 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+24)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Pool()+490;
    D.CompareText(v7,v8,v9,v10);
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(5374); goto B5374 end else begin D.Step(5373); goto B5373 end;
  B5373:
    D.ReturnFrame();
    Exit;
  B5374:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 5383;
    D.Enter(41,D.Frame^);
    Exit;
  B5383:
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+24)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 5394;
    D.Enter(43,D.Frame^);
    Exit;
  B5394:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5405;
    D.Enter(44,D.Frame^);
    Exit;
  B5405:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+491;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 5417;
    D.Invoke(D.Target(3),1);
    Exit;
  B5417:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5444); goto B5444 end else begin D.Step(5423); goto B5423 end;
  B5423:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Pool()+492;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+24)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 5441;
    D.Enter(2,D.Frame^);
    Exit;
  B5441:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B5444:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 5452;
    D.Invoke(D.Target(3),28);
    Exit;
  B5452:
    PC := 5453;
    D.Enter(8,D.Frame^);
    Exit;
  B5453:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    PC := 5459;
    D.Invoke(D.Target(3),18);
    Exit;
  B5459:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    PC := 5462;
    D.Enter(8,D.Frame^);
    Exit;
  B5462:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 5470;
    D.Enter(39,D.Frame^);
    Exit;
  B5470:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5542); goto B5542 end else begin D.Step(5472); goto B5472 end;
  B5472:
    v1 := D.Reserve(4);
    v2 := D.Pool()+495;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 23;
    v3 := D.Words[D.Check(D.Frame^+24)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 31;
    v4 := D.Pool()+501;
    v5 := D.Pool()+504;
    D.ResultWord(v4);
    D.ResultWord(11);
    D.ResultWord(v5);
    D.ResultWord(6);
    PC := 5499;
    D.Enter(3,D.Frame^);
    Exit;
  B5499:
    D.Release(4);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5521); goto B5521 end else begin D.Step(5504); goto B5504 end;
  B5504:
    v1 := D.Pool()+506;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5515;
    D.Enter(44,D.Frame^);
    Exit;
  B5515:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 5520;
    D.Invoke(D.Target(3),3);
    Exit;
  B5520:
    D.ReturnFrame();
    Exit;
  B5521:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5525;
    D.Enter(34,D.Frame^);
    Exit;
  B5525:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    PC := 5529;
    D.Enter(29,D.Frame^);
    Exit;
  B5529:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5536;
    D.Enter(36,D.Frame^);
    Exit;
  B5536:
    PC := 5538;
    D.Enter(38,D.Frame^);
    Exit;
  B5538:
    PC := 5540;
    D.Enter(32,D.Frame^);
    Exit;
  B5540:
    begin D.Step(5575); goto B5575 end;
  B5542:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5547;
    D.Enter(35,D.Frame^);
    Exit;
  B5547:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5575); goto B5575 end else begin D.Step(5550); goto B5550 end;
  B5550:
    v1 := D.Pool()+507;
    v2 := D.Reserve(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+24)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 5567;
    D.Enter(2,D.Frame^);
    Exit;
  B5567:
    D.Release(1);
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 5574;
    D.Invoke(D.Target(3),3);
    Exit;
  B5574:
    D.ReturnFrame();
    Exit;
  B5575:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(5610); goto B5610 end else begin D.Step(5585); goto B5585 end;
  B5585:
    v1 := D.Pool()+513;
    v2 := D.Reserve(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+24)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 5602;
    D.Enter(2,D.Frame^);
    Exit;
  B5602:
    D.Release(1);
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 5609;
    D.Invoke(D.Target(3),3);
    Exit;
  B5609:
    D.ReturnFrame();
    Exit;
  B5610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5754); goto B5754 end else begin D.Step(5613); goto B5613 end;
  B5613:
    v1 := D.Check(D.Frame^+22);
    v2 := D.Check(D.Frame^+23);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 5627;
    D.Invoke(D.Target(2),3);
    Exit;
  B5627:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5643;
    D.Invoke(D.Target(3),34);
    Exit;
  B5643:
    PC := 5644;
    D.Enter(8,D.Frame^);
    Exit;
  B5644:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(D.Frame^+25)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5686); goto B5686 end else begin D.Step(5657); goto B5657 end;
  B5657:
    v1 := D.Words[D.Check(D.Frame^+22)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Check(D.Frame^+19);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 = 30);
    Inc(D.Words[D.Check(v4)],v6);
    v7 := D.Check(D.Frame^+11);
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := Ord(v8 = 10);
    Inc(D.Words[D.Check(v7)],v9);
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+10)] := v11;
    v12 := D.Words[D.Check(D.Frame^+25)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(5657); goto B5657 end else begin D.Step(5686); goto B5686 end;
  B5686:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5754); goto B5754 end else begin D.Step(5691); goto B5691 end;
  B5691:
    v1 := D.Words[D.Check(D.Frame^+22)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+23)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(5706); goto B5706 end else begin D.Step(5703); goto B5703 end;
  B5703:
    v1 := D.Check(D.Frame^+19);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(5706); goto B5706 end;
  B5706:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(D.Frame^+25)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(5754); goto B5754 end else begin D.Step(5717); goto B5717 end;
  B5717:
    v1 := D.Check(D.Frame^+19);
    v2 := D.Words[D.Check(D.Frame^+22)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+23)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    v6 := Ord(v5 = 10);
    D.ResultWord(v1);
    if v6=0 then begin D.ResultWord(0); begin D.Step(5743); goto B5743 end end else begin D.Step(5731); goto B5731 end;
  B5731:
    v1 := D.Words[D.Check(D.Frame^+22)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+23)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 13);
    D.ResultWord(v6);
    begin D.Step(5743); goto B5743 end;
  B5743:
    v1 := D.Argument();
    v2 := D.Argument();
    Inc(D.Words[D.Check(v2)],v1);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+25)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(5717); goto B5717 end else begin D.Step(5754); goto B5754 end;
  B5754:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Global(26)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Global(26)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdDiv);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (11));
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 5769;
    D.Enter(30,D.Frame^);
    Exit;
  B5769:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5797); goto B5797 end else begin D.Step(5772); goto B5772 end;
  B5772:
    v1 := D.Pool()+518;
    v2 := D.Reserve(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+24)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 5789;
    D.Enter(2,D.Frame^);
    Exit;
  B5789:
    D.Release(1);
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 5796;
    D.Invoke(D.Target(3),3);
    Exit;
  B5796:
    D.ReturnFrame();
    Exit;
  B5797:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    D.ForwardWords(v1,v2,8);
    PC := 5804;
    D.Enter(32,D.Frame^);
    Exit;
  B5804:
    v1 := D.Check(D.Frame^+20);
    v2 := D.Check(D.Frame^+21);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(23)];
    v5 := D.Words[D.Global(24)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := D.Words[D.Global(14)];
    v8 := LongInt(Int64(v6) * (v7));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 5823;
    D.Invoke(D.Target(2),3);
    Exit;
  B5823:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(6060); goto B6060 end else begin D.Step(5826); goto B5826 end;
  B5826:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    PC := 5839;
    D.Enter(48,D.Frame^);
    Exit;
  B5839:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6032); goto B6032 end else begin D.Step(5845); goto B5845 end;
  B5845:
    v1 := D.Words[D.Check(D.Frame^+22)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+23)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 >= 32);
    if v5=0 then begin D.Step(5881); goto B5881 end else begin D.Step(5860); goto B5860 end;
  B5860:
    v1 := D.Words[D.Check(D.Frame^+20)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Pool()+346;
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(5992); goto B5992 end;
  B5881:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 30);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5913); goto B5913 end end else begin D.Step(5887); goto B5887 end;
  B5887:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 10);
    if v2=0 then begin D.Step(5973); goto B5973 end else begin D.Step(5892); goto B5892 end;
  B5892:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5913); goto B5913 end end else begin D.Step(5896); goto B5896 end;
  B5896:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5973); goto B5973 end else begin D.Step(5901); goto B5901 end;
  B5901:
    v1 := D.Words[D.Check(D.Frame^+22)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+23)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 13);
    D.ResultWord(v6);
    begin D.Step(5913); goto B5913 end;
  B5913:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5973); goto B5973 end else begin D.Step(5915); goto B5915 end;
  B5915:
    v1 := D.Words[D.Check(D.Frame^+20)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(13);
    v4 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(5959); goto B5959 end else begin D.Step(5933); goto B5933 end;
  B5933:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5939;
    D.Enter(20,D.Frame^);
    Exit;
  B5939:
    PC := 5941;
    D.Enter(48,D.Frame^);
    Exit;
  B5941:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Words[D.Check(D.Frame^+18)];
    Inc(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+11)] := 0;
    v3 := D.Words[D.Check(D.Frame^+24)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Check(D.Frame^+16);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5959;
    D.Enter(44,D.Frame^);
    Exit;
  B5959:
    v1 := D.Words[D.Check(D.Frame^+20)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(10);
    v4 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(5992); goto B5992 end;
  B5973:
    v1 := D.Words[D.Check(D.Frame^+20)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Pool()+346;
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(5992); goto B5992 end;
  B5992:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6024); goto B6024 end else begin D.Step(5998); goto B5998 end;
  B5998:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6004;
    D.Enter(20,D.Frame^);
    Exit;
  B6004:
    PC := 6006;
    D.Enter(48,D.Frame^);
    Exit;
  B6006:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Words[D.Check(D.Frame^+18)];
    Inc(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+11)] := 0;
    v3 := D.Words[D.Check(D.Frame^+24)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Check(D.Frame^+16);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6024;
    D.Enter(44,D.Frame^);
    Exit;
  B6024:
    v1 := D.Check(D.Frame^+17);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(5839); goto B5839 end;
  B6032:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(6045); goto B6045 end else begin D.Step(6035); goto B6035 end;
  B6035:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6041;
    D.Enter(20,D.Frame^);
    Exit;
  B6041:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(6045); goto B6045 end;
  B6045:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Check(D.Frame^+22);
    v4 := D.Check(D.Frame^+23);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6058;
    D.Invoke(D.Target(2),3);
    Exit;
  B6058:
    begin D.Step(6142); goto B6142 end;
  B6060:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    begin D.Step(6067); goto B6067 end;
  B6067:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6138); goto B6138 end else begin D.Step(6073); goto B6073 end;
  B6073:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6084;
    D.Enter(44,D.Frame^);
    Exit;
  B6084:
    PC := 6086;
    D.Enter(48,D.Frame^);
    Exit;
  B6086:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(6099); goto B6099 end else begin D.Step(6093); goto B6093 end;
  B6093:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    begin D.Step(6103); goto B6103 end;
  B6099:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    begin D.Step(6103); goto B6103 end;
  B6103:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6119;
    D.Invoke(D.Target(3),34);
    Exit;
  B6119:
    PC := 6120;
    D.Enter(8,D.Frame^);
    Exit;
  B6120:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6126;
    D.Enter(20,D.Frame^);
    Exit;
  B6126:
    v1 := D.Check(D.Frame^+19);
    v2 := D.Words[D.Check(D.Frame^+17)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+15);
    v4 := D.Words[D.Check(D.Frame^+17)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(6067); goto B6067 end;
  B6138:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+9)] := v3;
    begin D.Step(6142); goto B6142 end;
  B6142:
    v1 := D.Check(D.Frame^+20);
    v2 := D.Check(D.Frame^+21);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6151;
    D.Invoke(D.Target(2),3);
    Exit;
  B6151:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6163;
    D.Enter(44,D.Frame^);
    Exit;
  end;
  procedure Routine47_1;
  label B6163, B6168, B6169, B6177, B6179;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6163: goto B6163;
      6168: goto B6168;
      6169: goto B6169;
      6177: goto B6177;
      6179: goto B6179;
    else D.Trap('invalid continuation') end;
  B6163:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 6168;
    D.Invoke(D.Target(3),3);
    Exit;
  B6168:
    PC := 6169;
    D.Enter(8,D.Frame^);
    Exit;
  B6169:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6177;
    D.Enter(36,D.Frame^);
    Exit;
  B6177:
    PC := 6179;
    D.Enter(38,D.Frame^);
    Exit;
  B6179:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B6180, B6192, B6216, B6219, B6228, B6263, B6266, B6314;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      6180: goto B6180;
      6192: goto B6192;
      6216: goto B6216;
      6219: goto B6219;
      6228: goto B6228;
      6263: goto B6263;
      6266: goto B6266;
      6314: goto B6314;
    else D.Trap('invalid continuation') end;
  B6180:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 999);
    if v5=0 then begin D.Step(6219); goto B6219 end else begin D.Step(6192); goto B6192 end;
  B6192:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+523;
    D.ResultWord(v5);
    D.ResultWord(4);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 6216;
    D.Invoke(D.Target(6),4);
    Exit;
  B6216:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B6219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 999999);
    if v2=0 then begin D.Step(6266); goto B6266 end else begin D.Step(6228); goto B6228 end;
  B6228:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+525;
    D.ResultWord(v5);
    D.ResultWord(9);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := KronosDivide(v7,1000,kdDiv);
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := KronosDivide(v9,1000,kdMod);
    D.Words[D.Check(Int64(v6)+1)] := v10;
    D.RestoreValues(v6);
    D.ResultWord(1);
    PC := 6263;
    D.Invoke(D.Target(6),4);
    Exit;
  B6263:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  B6266:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+528;
    D.ResultWord(v5);
    D.ResultWord(13);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := KronosDivide(v7,1000000,kdDiv);
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := KronosDivide(v9,1000,kdDiv);
    v11 := KronosDivide(v10,1000,kdMod);
    D.Words[D.Check(Int64(v6)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := KronosDivide(v12,1000,kdMod);
    D.Words[D.Check(Int64(v6)+2)] := v13;
    D.RestoreValues(v6);
    D.ResultWord(2);
    PC := 6314;
    D.Invoke(D.Target(6),4);
    Exit;
  B6314:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B6317, B6346, B6349, B6355, B6362, B6392, B6396, B6402, B6409, B6434, B6438, B6456, B6458, B6470, B6474;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      6317: goto B6317;
      6346: goto B6346;
      6349: goto B6349;
      6355: goto B6355;
      6362: goto B6362;
      6392: goto B6392;
      6396: goto B6396;
      6402: goto B6402;
      6409: goto B6409;
      6434: goto B6434;
      6438: goto B6438;
      6456: goto B6456;
      6458: goto B6458;
      6470: goto B6470;
      6474: goto B6474;
    else D.Trap('invalid continuation') end;
  B6317:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v6) + (v9));
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v14) + (1));
    D.ResultWord(v11);
    D.ResultWord(v15);
    PC := 6346;
    D.Invoke(D.Target(8),8);
    Exit;
  B6346:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 6349;
    D.Enter(4,D.Frame^);
    Exit;
  B6349:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(6396); goto B6396 end else begin D.Step(6355); goto B6355 end;
  B6355:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 6362;
    D.Enter(49,D.Frame^);
    Exit;
  B6362:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+532;
    D.ResultWord(v4);
    D.ResultWord(20);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.Words[D.Check(Int64(v5)+1)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 6392;
    D.Invoke(D.Target(6),4);
    Exit;
  B6392:
    D.Release(4);
    begin D.Step(6458); goto B6458 end;
  B6396:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6438); goto B6438 end else begin D.Step(6402); goto B6402 end;
  B6402:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 6409;
    D.Enter(49,D.Frame^);
    Exit;
  B6409:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+538;
    D.ResultWord(v4);
    D.ResultWord(13);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 6434;
    D.Invoke(D.Target(6),4);
    Exit;
  B6434:
    D.Release(3);
    begin D.Step(6458); goto B6458 end;
  B6438:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.Pool()+542;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6456;
    D.Invoke(D.Target(6),4);
    Exit;
  B6456:
    D.Release(2);
    begin D.Step(6458); goto B6458 end;
  B6458:
    v1 := D.Pool()+545;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6470;
    D.Invoke(D.Target(8),5);
    Exit;
  B6470:
    D.Release(1);
    D.ResultWord(0);
    PC := 6474;
    D.Enter(4,D.Frame^);
    Exit;
  B6474:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B6475, B6489, B6490, B6494, B6499;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6475: goto B6475;
      6489: goto B6489;
      6490: goto B6490;
      6494: goto B6494;
      6499: goto B6499;
    else D.Trap('invalid continuation') end;
  B6475:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(3),3);
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6489;
    D.Invoke(D.Target(3),26);
    Exit;
  B6489:
    PC := 6490;
    D.Enter(8,D.Frame^);
    Exit;
  B6490:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 6494;
    D.Enter(31,D.Frame^);
    Exit;
  B6494:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 6499;
    D.Enter(50,D.Frame^);
    Exit;
  B6499:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B6500, B6523, B6525, B6529, B6536, B6553, B6558, B6584, B6589, B6614, B6619, B6621, B6646, B6651, B6653, B6660, B6669, B6680, B6682, B6684, B6689, B6706, B6715, B6723, B6744, B6749, B6755, B6758, B6787, B6791, B6820, B6822, B6846, B6851, B6853, B6858, B6860, B6867, B6878, B6883, B6894, B6897, B6899, B6910, B6913, B6918, B6923, B6936, B6938, B6951;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6500: goto B6500;
      6523: goto B6523;
      6525: goto B6525;
      6529: goto B6529;
      6536: goto B6536;
      6553: goto B6553;
      6558: goto B6558;
      6584: goto B6584;
      6589: goto B6589;
      6614: goto B6614;
      6619: goto B6619;
      6621: goto B6621;
      6646: goto B6646;
      6651: goto B6651;
      6653: goto B6653;
      6660: goto B6660;
      6669: goto B6669;
      6680: goto B6680;
      6682: goto B6682;
      6684: goto B6684;
      6689: goto B6689;
      6706: goto B6706;
      6715: goto B6715;
      6723: goto B6723;
      6744: goto B6744;
      6749: goto B6749;
      6755: goto B6755;
      6758: goto B6758;
      6787: goto B6787;
      6791: goto B6791;
      6820: goto B6820;
      6822: goto B6822;
      6846: goto B6846;
      6851: goto B6851;
      6853: goto B6853;
      6858: goto B6858;
      6860: goto B6860;
      6867: goto B6867;
      6878: goto B6878;
      6883: goto B6883;
      6894: goto B6894;
      6897: goto B6897;
      6899: goto B6899;
      6910: goto B6910;
      6913: goto B6913;
      6918: goto B6918;
      6923: goto B6923;
      6936: goto B6936;
      6938: goto B6938;
      6951: goto B6951;
    else D.Trap('invalid continuation') end;
  B6500:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Global(7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := Ord(v7 < 0);
    if v8=0 then begin D.Step(6525); goto B6525 end else begin D.Step(6523); goto B6523 end;
  B6523:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6525:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(6529); goto B6529 end;
  B6529:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(6553); goto B6553 end else begin D.Step(6536); goto B6536 end;
  B6536:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    v8 := D.Words[D.Check(Int64(v7)+12)];
    Inc(D.Words[D.Check(v1)],v8);
    v9 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(6529); goto B6529 end;
  B6553:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6653); goto B6653 end else begin D.Step(6558); goto B6558 end;
  B6558:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+548;
    D.ResultWord(v4);
    D.ResultWord(23);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 6584;
    D.Invoke(D.Target(6),4);
    Exit;
  B6584:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(6621); goto B6621 end else begin D.Step(6589); goto B6589 end;
  B6589:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+554;
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 6;
    v4 := D.Pool()+556;
    v5 := D.Pool()+558;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 6614;
    D.Enter(3,D.Frame^);
    Exit;
  B6614:
    D.Release(4);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6853); goto B6853 end else begin D.Step(6619); goto B6619 end;
  B6619:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6621:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+560;
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 5;
    v4 := D.Pool()+562;
    v5 := D.Pool()+564;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 6646;
    D.Enter(3,D.Frame^);
    Exit;
  B6646:
    D.Release(4);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6853); goto B6853 end else begin D.Step(6651); goto B6651 end;
  B6651:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6653:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6680); goto B6680 end end else begin D.Step(6660); goto B6660 end;
  B6660:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(6684); goto B6684 end else begin D.Step(6669); goto B6669 end;
  B6669:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.ResultWord(v8);
    begin D.Step(6680); goto B6680 end;
  B6680:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6684); goto B6684 end else begin D.Step(6682); goto B6682 end;
  B6682:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6684:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6723); goto B6723 end else begin D.Step(6689); goto B6689 end;
  B6689:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Global(7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*13);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v8);
    D.ResultWord(31);
    PC := 6706;
    D.Enter(40,D.Frame^);
    Exit;
  B6706:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v1,v2,8);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 6715;
    D.Enter(42,D.Frame^);
    Exit;
  B6715:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+566;
    D.ForwardWords(v1,v2,2);
    begin D.Step(6755); goto B6755 end;
  B6723:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Global(7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*13);
    D.ForwardWords(v1,v8,8);
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v9);
    D.ResultWord(31);
    D.ResultWord(v10);
    D.ResultWord(31);
    PC := 6744;
    D.Enter(41,D.Frame^);
    Exit;
  B6744:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 6749;
    D.Enter(43,D.Frame^);
    Exit;
  B6749:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+568;
    D.ForwardWords(v1,v2,3);
    begin D.Step(6755); goto B6755 end;
  B6755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(6791); goto B6791 end else begin D.Step(6758); goto B6758 end;
  B6758:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+571;
    D.ResultWord(v4);
    D.ResultWord(27);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 6787;
    D.Invoke(D.Target(6),4);
    Exit;
  B6787:
    D.Release(4);
    begin D.Step(6822); goto B6822 end;
  B6791:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+578;
    D.ResultWord(v4);
    D.ResultWord(26);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 6820;
    D.Invoke(D.Target(6),4);
    Exit;
  B6820:
    D.Release(4);
    begin D.Step(6822); goto B6822 end;
  B6822:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 31;
    v4 := D.Pool()+585;
    v5 := D.Pool()+587;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 6846;
    D.Enter(3,D.Frame^);
    Exit;
  B6846:
    D.Release(4);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6853); goto B6853 end else begin D.Step(6851); goto B6851 end;
  B6851:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6853:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6918); goto B6918 end else begin D.Step(6858); goto B6858 end;
  B6858:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(6860); goto B6860 end;
  B6860:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(6951); goto B6951 end else begin D.Step(6867); goto B6867 end;
  B6867:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    v7 := D.Words[D.Check(Int64(v6)+12)];
    if v7=0 then begin D.Step(6913); goto B6913 end else begin D.Step(6878); goto B6878 end;
  B6878:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6899); goto B6899 end else begin D.Step(6883); goto B6883 end;
  B6883:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6894;
    D.Enter(45,D.Frame^);
    Exit;
  B6894:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 6897;
    D.Enter(52,D.Frame^);
    Exit;
  B6897:
    begin D.Step(6913); goto B6913 end;
  B6899:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6910;
    D.Enter(47,D.Frame^);
    Exit;
  B6910:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 6913;
    D.Enter(52,D.Frame^);
    Exit;
  B6913:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6860); goto B6860 end;
  B6918:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6938); goto B6938 end else begin D.Step(6923); goto B6923 end;
  B6923:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 6936;
    D.Enter(45,D.Frame^);
    Exit;
  B6936:
    begin D.Step(6951); goto B6951 end;
  B6938:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 6951;
    D.Enter(47,D.Frame^);
    Exit;
  B6951:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B6953, B6967, B6970, B6986, B6989, B6993, B6997, B6998, B7007, B7011, B7013, B7015;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6953: goto B6953;
      6967: goto B6967;
      6970: goto B6970;
      6986: goto B6986;
      6989: goto B6989;
      6993: goto B6993;
      6997: goto B6997;
      6998: goto B6998;
      7007: goto B7007;
      7011: goto B7011;
      7013: goto B7013;
      7015: goto B7015;
    else D.Trap('invalid continuation') end;
  B6953:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 12+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v5);
    D.ResultWord(31);
    D.ResultWord(v6);
    PC := 6967;
    D.Enter(39,D.Frame^);
    Exit;
  B6967:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6989); goto B6989 end else begin D.Step(6970); goto B6970 end;
  B6970:
    v1 := D.Pool()+589;
    v2 := D.Reserve(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 6986;
    D.Enter(2,D.Frame^);
    Exit;
  B6986:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B6989:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6993;
    D.Enter(34,D.Frame^);
    Exit;
  B6993:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(6998); goto B6998 end else begin D.Step(6997); goto B6997 end;
  B6997:
    D.ReturnFrame();
    Exit;
  B6998:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(229);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.ResultWord(v3);
    PC := 7007;
    D.Enter(29,D.Frame^);
    Exit;
  B7007:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7011;
    D.Enter(36,D.Frame^);
    Exit;
  B7011:
    PC := 7013;
    D.Enter(32,D.Frame^);
    Exit;
  B7013:
    PC := 7015;
    D.Enter(38,D.Frame^);
    Exit;
  B7015:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B7016, B7023, B7029, B7047, B7050;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7016: goto B7016;
      7023: goto B7023;
      7029: goto B7029;
      7047: goto B7047;
      7050: goto B7050;
    else D.Trap('invalid continuation') end;
  B7016:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 7023;
    D.Invoke(D.Target(3),7);
    Exit;
  B7023:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7050); goto B7050 end else begin D.Step(7029); goto B7029 end;
  B7029:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Pool()+594;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 7047;
    D.Enter(2,D.Frame^);
    Exit;
  B7047:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B7050:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B7051, B7067, B7069, B7073, B7080, B7097, B7102, B7128, B7155, B7160, B7162, B7169, B7178, B7189, B7191, B7193, B7198, B7215, B7217, B7230, B7256, B7283, B7288, B7290, B7295, B7297, B7304, B7315, B7320, B7330, B7332, B7342, B7347, B7352, B7364, B7366, B7378;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7051: goto B7051;
      7067: goto B7067;
      7069: goto B7069;
      7073: goto B7073;
      7080: goto B7080;
      7097: goto B7097;
      7102: goto B7102;
      7128: goto B7128;
      7155: goto B7155;
      7160: goto B7160;
      7162: goto B7162;
      7169: goto B7169;
      7178: goto B7178;
      7189: goto B7189;
      7191: goto B7191;
      7193: goto B7193;
      7198: goto B7198;
      7215: goto B7215;
      7217: goto B7217;
      7230: goto B7230;
      7256: goto B7256;
      7283: goto B7283;
      7288: goto B7288;
      7290: goto B7290;
      7295: goto B7295;
      7297: goto B7297;
      7304: goto B7304;
      7315: goto B7315;
      7320: goto B7320;
      7330: goto B7330;
      7332: goto B7332;
      7342: goto B7342;
      7347: goto B7347;
      7352: goto B7352;
      7364: goto B7364;
      7366: goto B7366;
      7378: goto B7378;
    else D.Trap('invalid continuation') end;
  B7051:
    D.Reserve(5);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(7069); goto B7069 end else begin D.Step(7067); goto B7067 end;
  B7067:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7069:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(7073); goto B7073 end;
  B7073:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(7097); goto B7097 end else begin D.Step(7080); goto B7080 end;
  B7080:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    v8 := D.Words[D.Check(Int64(v7)+12)];
    Inc(D.Words[D.Check(v1)],v8);
    v9 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(7073); goto B7073 end;
  B7097:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7162); goto B7162 end else begin D.Step(7102); goto B7102 end;
  B7102:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+599;
    D.ResultWord(v4);
    D.ResultWord(26);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 7128;
    D.Invoke(D.Target(6),4);
    Exit;
  B7128:
    D.Release(3);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+606;
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v4 := D.Pool()+607;
    v5 := D.Pool()+609;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 7155;
    D.Enter(3,D.Frame^);
    Exit;
  B7155:
    D.Release(4);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7290); goto B7290 end else begin D.Step(7160); goto B7160 end;
  B7160:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7162:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7189); goto B7189 end end else begin D.Step(7169); goto B7169 end;
  B7169:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(7193); goto B7193 end else begin D.Step(7178); goto B7178 end;
  B7178:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.ResultWord(v8);
    begin D.Step(7189); goto B7189 end;
  B7189:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7193); goto B7193 end else begin D.Step(7191); goto B7191 end;
  B7191:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7193:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(7217); goto B7217 end else begin D.Step(7198); goto B7198 end;
  B7198:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Global(7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*13);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v8);
    D.ResultWord(31);
    PC := 7215;
    D.Enter(40,D.Frame^);
    Exit;
  B7215:
    begin D.Step(7230); goto B7230 end;
  B7217:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Global(7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*13);
    D.ForwardWords(v1,v8,8);
    begin D.Step(7230); goto B7230 end;
  B7230:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+611;
    D.ResultWord(v4);
    D.ResultWord(18);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 7256;
    D.Invoke(D.Target(6),4);
    Exit;
  B7256:
    D.Release(3);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+616;
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v4 := D.Pool()+617;
    v5 := D.Pool()+619;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 7283;
    D.Enter(3,D.Frame^);
    Exit;
  B7283:
    D.Release(4);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7290); goto B7290 end else begin D.Step(7288); goto B7288 end;
  B7288:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7290:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7347); goto B7347 end else begin D.Step(7295); goto B7295 end;
  B7295:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(7297); goto B7297 end;
  B7297:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(7378); goto B7378 end else begin D.Step(7304); goto B7304 end;
  B7304:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    v7 := D.Words[D.Check(Int64(v6)+12)];
    if v7=0 then begin D.Step(7342); goto B7342 end else begin D.Step(7315); goto B7315 end;
  B7315:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(7332); goto B7332 end else begin D.Step(7320); goto B7320 end;
  B7320:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    D.ResultWord(v6);
    PC := 7330;
    D.Enter(53,D.Frame^);
    Exit;
  B7330:
    begin D.Step(7342); goto B7342 end;
  B7332:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    D.ResultWord(v6);
    PC := 7342;
    D.Enter(54,D.Frame^);
    Exit;
  B7342:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7297); goto B7297 end;
  B7347:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(7366); goto B7366 end else begin D.Step(7352); goto B7352 end;
  B7352:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    D.ResultWord(v7);
    PC := 7364;
    D.Enter(53,D.Frame^);
    Exit;
  B7364:
    begin D.Step(7378); goto B7378 end;
  B7366:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    D.ResultWord(v7);
    PC := 7378;
    D.Enter(54,D.Frame^);
    Exit;
  B7378:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B7380, B7393, B7395, B7398, B7401, B7403, B7406, B7409, B7417, B7421, B7433, B7447, B7464, B7481, B7489, B7498, B7500;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7380: goto B7380;
      7393: goto B7393;
      7395: goto B7395;
      7398: goto B7398;
      7401: goto B7401;
      7403: goto B7403;
      7406: goto B7406;
      7409: goto B7409;
      7417: goto B7417;
      7421: goto B7421;
      7433: goto B7433;
      7447: goto B7447;
      7464: goto B7464;
      7481: goto B7481;
      7489: goto B7489;
      7498: goto B7498;
      7500: goto B7500;
    else D.Trap('invalid continuation') end;
  B7380:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(52);
    PC := 7393;
    D.Invoke(D.Target(2),3);
    Exit;
  B7393:
    PC := 7395;
    D.Enter(22,D.Frame^);
    Exit;
  B7395:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(7401); goto B7401 end else begin D.Step(7398); goto B7398 end;
  B7398:
    D.Words[D.Global(12)] := 0;
    D.ReturnFrame();
    Exit;
  B7401:
    PC := 7403;
    D.Enter(33,D.Frame^);
    Exit;
  B7403:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(7409); goto B7409 end else begin D.Step(7406); goto B7406 end;
  B7406:
    D.Words[D.Global(12)] := 0;
    D.ReturnFrame();
    Exit;
  B7409:
    v1 := D.Words[D.Global(30)];
    D.ResultWord(v1);
    D.ResultWord(8191);
    PC := 7417;
    D.Invoke(D.Target(11),5);
    Exit;
  B7417:
    v1 := D.Words[D.Global(31)];
    D.ResultWord(v1);
    PC := 7421;
    D.Enter(37,D.Frame^);
    Exit;
  B7421:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(32)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7498); goto B7498 end else begin D.Step(7433); goto B7433 end;
  B7433:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    if v5=0 then begin D.Step(7489); goto B7489 end else begin D.Step(7447); goto B7447 end;
  B7447:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 <> 229);
    if v6=0 then begin D.Step(7489); goto B7489 end else begin D.Step(7464); goto B7464 end;
  B7464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(52);
    PC := 7481;
    D.Invoke(D.Target(2),3);
    Exit;
  B7481:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 7489;
    D.Enter(34,D.Frame^);
    Exit;
  B7489:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7433); goto B7433 end else begin D.Step(7498); goto B7498 end;
  B7498:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7500;
    D.Enter(9,D.Frame^);
    Exit;
  B7500:
    D.Words[D.Global(12)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B7503, B7515, B7521, B7522, B7524, B7525, B7529, B7537, B7540, B7542, B7543, B7552;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7503: goto B7503;
      7515: goto B7515;
      7521: goto B7521;
      7522: goto B7522;
      7524: goto B7524;
      7525: goto B7525;
      7529: goto B7529;
      7537: goto B7537;
      7540: goto B7540;
      7542: goto B7542;
      7543: goto B7543;
      7552: goto B7552;
    else D.Trap('invalid continuation') end;
  B7503:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(12)] := 0;
    v4 := D.Words[D.Global(11)];
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7522); goto B7522 end end else begin D.Step(7515); goto B7515 end;
  B7515:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7521;
    D.Enter(39,D.Frame^);
    Exit;
  B7521:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(7522); goto B7522 end;
  B7522:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7525); goto B7525 end else begin D.Step(7524); goto B7524 end;
  B7524:
    D.ReturnFrame();
    Exit;
  B7525:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7529;
    D.Enter(34,D.Frame^);
    Exit;
  B7529:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+621;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(7540); goto B7540 end end else begin D.Step(7537); goto B7537 end;
  B7537:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(7540); goto B7540 end;
  B7540:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7543); goto B7543 end else begin D.Step(7542); goto B7542 end;
  B7542:
    D.ReturnFrame();
    Exit;
  B7543:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Global(31)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v4);
    PC := 7552;
    D.Enter(56,D.Frame^);
    Exit;
  B7552:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B7553, B7566, B7571, B7573, B7574, B7624, B7625, B7641, B7652, B7670, B7672, B7676, B7679, B7685, B7709, B7714, B7720, B7722, B7724;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      7553: goto B7553;
      7566: goto B7566;
      7571: goto B7571;
      7573: goto B7573;
      7574: goto B7574;
      7624: goto B7624;
      7625: goto B7625;
      7641: goto B7641;
      7652: goto B7652;
      7670: goto B7670;
      7672: goto B7672;
      7676: goto B7676;
      7679: goto B7679;
      7685: goto B7685;
      7709: goto B7709;
      7714: goto B7714;
      7720: goto B7720;
      7722: goto B7722;
      7724: goto B7724;
    else D.Trap('invalid continuation') end;
  B7553:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 < 0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(7571); goto B7571 end end else begin D.Step(7566); goto B7566 end;
  B7566:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(7571); goto B7571 end;
  B7571:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7574); goto B7574 end else begin D.Step(7573); goto B7573 end;
  B7573:
    D.ReturnFrame();
    Exit;
  B7574:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Int64(v8) - (2));
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v5,v9,kdMod);
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := LongInt(Int64(v14) - (2));
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v11,v15,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+4)];
    v20 := LongInt(Int64(v19) - (2));
    D.Words[D.Check(D.Frame^+10)] := v20;
    v21 := LongInt(Int64(v20) - (2));
    v22 := KronosDivide(v21,3,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v22;
    v23 := D.Words[D.Check(D.Frame^+9)];
    v24 := D.Words[D.Check(D.Frame^+10)];
    v25 := LongInt(Int64(v24) + (1));
    v26 := LongInt(Int64(v23) * (v25));
    D.Words[D.Check(D.Frame^+9)] := v26;
    v27 := D.Words[D.Check(D.Frame^+5)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := D.Words[D.Check(D.Frame^+8)];
    v30 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v28);
    D.ResultWord(v29);
    D.ResultWord(v30);
    PC := 7624;
    D.Invoke(D.Target(12),13);
    Exit;
  B7624:
    PC := 7625;
    D.Enter(7,D.Frame^);
    Exit;
  B7625:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*13);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v8);
    D.ResultWord(31);
    PC := 7641;
    D.Invoke(D.Target(6),3);
    Exit;
  B7641:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    v8 := D.Words[D.Check(Int64(v7)+8)];
    if v8=0 then begin D.Step(7672); goto B7672 end else begin D.Step(7652); goto B7652 end;
  B7652:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.Pool()+622;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7670;
    D.Invoke(D.Target(6),5);
    Exit;
  B7670:
    D.Release(2);
    begin D.Step(7672); goto B7672 end;
  B7672:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7676;
    D.Enter(12,D.Frame^);
    Exit;
  B7676:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(7685); goto B7685 end else begin D.Step(7679); goto B7679 end;
  B7679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 7685;
    D.Invoke(D.Target(12),32);
    Exit;
  B7685:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+623;
    v4 := D.Reserve(3);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 7709;
    D.Invoke(D.Target(12),18);
    Exit;
  B7709:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(7722); goto B7722 end else begin D.Step(7714); goto B7714 end;
  B7714:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7720;
    D.Invoke(D.Target(12),32);
    Exit;
  B7720:
    D.ResultWord(0);
    PC := 7722;
    D.Enter(6,D.Frame^);
    Exit;
  B7722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7724;
    D.Enter(13,D.Frame^);
    Exit;
  B7724:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B7725, B7731, B7735, B7740, B7744;
  var v1: LongInt;
  begin
    case PC of
      7725: goto B7725;
      7731: goto B7731;
      7735: goto B7735;
      7740: goto B7740;
      7744: goto B7744;
    else D.Trap('invalid continuation') end;
  B7725:
    D.Reserve(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 7731;
    D.Invoke(D.Target(12),9);
    Exit;
  B7731:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 7735;
    D.Invoke(D.Target(12),3);
    Exit;
  B7735:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 7740;
    D.Invoke(D.Target(9),1);
    Exit;
  B7740:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 7744;
    D.Invoke(D.Target(12),4);
    Exit;
  B7744:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B7745, B7752, B7756, B7762, B7774, B7780, B7792, B7797, B7802, B7808, B7819, B7824, B7831, B7842, B7847, B7854, B7865, B7869, B7874, B7878, B7880, B7884;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7745: goto B7745;
      7752: goto B7752;
      7756: goto B7756;
      7762: goto B7762;
      7774: goto B7774;
      7780: goto B7780;
      7792: goto B7792;
      7797: goto B7797;
      7802: goto B7802;
      7808: goto B7808;
      7819: goto B7819;
      7824: goto B7824;
      7831: goto B7831;
      7842: goto B7842;
      7847: goto B7847;
      7854: goto B7854;
      7865: goto B7865;
      7869: goto B7869;
      7874: goto B7874;
      7878: goto B7878;
      7880: goto B7880;
      7884: goto B7884;
    else D.Trap('invalid continuation') end;
  B7745:
    D.Reserve(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 7752;
    D.Invoke(D.Target(12),25);
    Exit;
  B7752:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 7756;
    D.Invoke(D.Target(12),9);
    Exit;
  B7756:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(6);
    PC := 7762;
    D.Invoke(D.Target(12),13);
    Exit;
  B7762:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+625;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(35);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7774;
    D.Invoke(D.Target(12),18);
    Exit;
  B7774:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(6);
    PC := 7780;
    D.Invoke(D.Target(12),13);
    Exit;
  B7780:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+634;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(35);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7792;
    D.Invoke(D.Target(12),18);
    Exit;
  B7792:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7797;
    D.Invoke(D.Target(12),34);
    Exit;
  B7797:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 7802;
    D.Invoke(D.Target(12),32);
    Exit;
  B7802:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(9);
    PC := 7808;
    D.Invoke(D.Target(12),13);
    Exit;
  B7808:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+643;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7819;
    D.Invoke(D.Target(12),18);
    Exit;
  B7819:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7824;
    D.Invoke(D.Target(12),34);
    Exit;
  B7824:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(20);
    PC := 7831;
    D.Invoke(D.Target(12),13);
    Exit;
  B7831:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+645;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7842;
    D.Invoke(D.Target(12),18);
    Exit;
  B7842:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7847;
    D.Invoke(D.Target(12),34);
    Exit;
  B7847:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(31);
    PC := 7854;
    D.Invoke(D.Target(12),13);
    Exit;
  B7854:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+647;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7865;
    D.Invoke(D.Target(12),18);
    Exit;
  B7865:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 7869;
    D.Invoke(D.Target(12),3);
    Exit;
  B7869:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 7874;
    D.Invoke(D.Target(9),1);
    Exit;
  B7874:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 7878;
    D.Invoke(D.Target(12),4);
    Exit;
  B7878:
    D.ResultWord(0);
    PC := 7880;
    D.Enter(5,D.Frame^);
    Exit;
  B7880:
    D.ResultWord(0);
    PC := 7884;
    D.Invoke(D.Target(8),12);
    Exit;
  B7884:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B7885, B7892, B7899, B7901, B7902, B7907, B7913, B7938, B7946, B7955, B7962, B7985, B7989, B7997, B8002;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      7885: goto B7885;
      7892: goto B7892;
      7899: goto B7899;
      7901: goto B7901;
      7902: goto B7902;
      7907: goto B7907;
      7913: goto B7913;
      7938: goto B7938;
      7946: goto B7946;
      7955: goto B7955;
      7962: goto B7962;
      7985: goto B7985;
      7989: goto B7989;
      7997: goto B7997;
      8002: goto B8002;
    else D.Trap('invalid continuation') end;
  B7885:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7899); goto B7899 end end else begin D.Step(7892); goto B7892 end;
  B7892:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(7899); goto B7899 end;
  B7899:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7902); goto B7902 end else begin D.Step(7901); goto B7901 end;
  B7901:
    D.ReturnFrame();
    Exit;
  B7902:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7907;
    D.Enter(58,D.Frame^);
    Exit;
  B7907:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7946); goto B7946 end else begin D.Step(7913); goto B7913 end;
  B7913:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := LongInt(Int64(v7) - (2));
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(Int64(v1)+5)] := v9;
    v10 := D.Words[D.Global(7)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := D.Words[D.Global(7)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := Ord(v11 > v13);
    if v14=0 then begin D.Step(7997); goto B7997 end else begin D.Step(7938); goto B7938 end;
  B7938:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    begin D.Step(7997); goto B7997 end;
  B7946:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(7962); goto B7962 end else begin D.Step(7955); goto B7955 end;
  B7955:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(7997); goto B7997 end;
  B7962:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v6) - (2));
    v8 := SarLongInt(v7,1 and 31);
    v9 := LongInt(Int64(v3) - (v8));
    D.Words[D.Check(Int64(v1)+4)] := v9;
    v10 := D.Words[D.Global(7)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := Ord(v11 < 0);
    if v12=0 then begin D.Step(7989); goto B7989 end else begin D.Step(7985); goto B7985 end;
  B7985:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(7989); goto B7989 end;
  B7989:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    PC := 7997;
    D.Enter(14,D.Frame^);
    Exit;
  B7997:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 8002;
    D.Enter(58,D.Frame^);
    Exit;
  B8002:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B8003, B8012, B8019, B8021, B8022, B8037, B8038, B8043, B8050, B8060, B8069, B8079, B8090, B8098, B8113, B8117, B8126, B8131;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8003: goto B8003;
      8012: goto B8012;
      8019: goto B8019;
      8021: goto B8021;
      8022: goto B8022;
      8037: goto B8037;
      8038: goto B8038;
      8043: goto B8043;
      8050: goto B8050;
      8060: goto B8060;
      8069: goto B8069;
      8079: goto B8079;
      8090: goto B8090;
      8098: goto B8098;
      8113: goto B8113;
      8117: goto B8117;
      8126: goto B8126;
      8131: goto B8131;
    else D.Trap('invalid continuation') end;
  B8003:
    D.Reserve(1);
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8019); goto B8019 end end else begin D.Step(8012); goto B8012 end;
  B8012:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(8019); goto B8019 end;
  B8019:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8022); goto B8022 end else begin D.Step(8021); goto B8021 end;
  B8021:
    D.ReturnFrame();
    Exit;
  B8022:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) - (2));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 < v7);
    if v8=0 then begin D.Step(8038); goto B8038 end else begin D.Step(8037); goto B8037 end;
  B8037:
    D.ReturnFrame();
    Exit;
  B8038:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8043;
    D.Enter(58,D.Frame^);
    Exit;
  B8043:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(8079); goto B8079 end else begin D.Step(8050); goto B8050 end;
  B8050:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(Int64(v1)+5)] := v6;
    begin D.Step(8060); goto B8060 end;
  B8060:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(8126); goto B8126 end else begin D.Step(8069); goto B8069 end;
  B8069:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(Int64(v1)+5)] := v5;
    begin D.Step(8060); goto B8060 end;
  B8079:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Global(7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v4 >= v6);
    if v7=0 then begin D.Step(8098); goto B8098 end else begin D.Step(8090); goto B8090 end;
  B8090:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v2)],v3);
    begin D.Step(8126); goto B8126 end;
  B8098:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(Int64(v1)+4)] := v5;
    v6 := D.Words[D.Global(7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := Ord(v7 < 0);
    if v8=0 then begin D.Step(8117); goto B8117 end else begin D.Step(8113); goto B8113 end;
  B8113:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(8117); goto B8117 end;
  B8117:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Global(7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v4);
    PC := 8126;
    D.Enter(14,D.Frame^);
    Exit;
  B8126:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 8131;
    D.Enter(58,D.Frame^);
    Exit;
  B8131:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B8132, B8141, B8148, B8150, B8151, B8156, B8173, B8193, B8208, B8215, B8224, B8233, B8238;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      8132: goto B8132;
      8141: goto B8141;
      8148: goto B8148;
      8150: goto B8150;
      8151: goto B8151;
      8156: goto B8156;
      8173: goto B8173;
      8193: goto B8193;
      8208: goto B8208;
      8215: goto B8215;
      8224: goto B8224;
      8233: goto B8233;
      8238: goto B8238;
    else D.Trap('invalid continuation') end;
  B8132:
    D.Reserve(1);
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8148); goto B8148 end end else begin D.Step(8141); goto B8141 end;
  B8141:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(8148); goto B8148 end;
  B8148:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8151); goto B8151 end else begin D.Step(8150); goto B8150 end;
  B8150:
    D.ReturnFrame();
    Exit;
  B8151:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8156;
    D.Enter(58,D.Frame^);
    Exit;
  B8156:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) - (2));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Global(7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := Ord(v6 = v8);
    if v9=0 then begin D.Step(8193); goto B8193 end else begin D.Step(8173); goto B8173 end;
  B8173:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Global(7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) - (v7));
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v8,v9,kdDiv);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v10) * (v11));
    v13 := LongInt(Int64(v3) + (v12));
    D.Words[D.Check(Int64(v1)+5)] := v13;
    begin D.Step(8233); goto B8233 end;
  B8193:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) * (3));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    v9 := Ord(v2 < v8);
    if v9=0 then begin D.Step(8215); goto B8215 end else begin D.Step(8208); goto B8208 end;
  B8208:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(8233); goto B8233 end;
  B8215:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,1 and 31);
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v6);
    begin D.Step(8224); goto B8224 end;
  B8224:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+4)] := v1;
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (5));
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    PC := 8233;
    D.Enter(14,D.Frame^);
    Exit;
  B8233:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 8238;
    D.Enter(58,D.Frame^);
    Exit;
  B8238:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B8239, B8248, B8252, B8255, B8257, B8258, B8273, B8274, B8279, B8290, B8300, B8304, B8309, B8313, B8317, B8334, B8342, B8359, B8364;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      8239: goto B8239;
      8248: goto B8248;
      8252: goto B8252;
      8255: goto B8255;
      8257: goto B8257;
      8258: goto B8258;
      8273: goto B8273;
      8274: goto B8274;
      8279: goto B8279;
      8290: goto B8290;
      8300: goto B8300;
      8304: goto B8304;
      8309: goto B8309;
      8313: goto B8313;
      8317: goto B8317;
      8334: goto B8334;
      8342: goto B8342;
      8359: goto B8359;
      8364: goto B8364;
    else D.Trap('invalid continuation') end;
  B8239:
    D.Reserve(1);
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8255); goto B8255 end end else begin D.Step(8248); goto B8248 end;
  B8248:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    begin D.Step(8252); goto B8252 end;
  B8252:
    v1 := D.Argument();
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Argument();
    v4 := Ord(v3 > v2);
    D.ResultWord(v4);
    begin D.Step(8255); goto B8255 end;
  B8255:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8258); goto B8258 end else begin D.Step(8257); goto B8257 end;
  B8257:
    D.ReturnFrame();
    Exit;
  B8258:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) - (2));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 < v7);
    if v8=0 then begin D.Step(8274); goto B8274 end else begin D.Step(8273); goto B8273 end;
  B8273:
    D.ReturnFrame();
    Exit;
  B8274:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8279;
    D.Enter(58,D.Frame^);
    Exit;
  B8279:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := Ord(v2 > v6);
    if v7=0 then begin D.Step(8317); goto B8317 end else begin D.Step(8290); goto B8290 end;
  B8290:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+5)] := v6;
    begin D.Step(8300); goto B8300 end;
  B8300:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    begin D.Step(8304); goto B8304 end;
  B8304:
    v1 := D.Argument();
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    if v4=0 then begin D.Step(8359); goto B8359 end else begin D.Step(8309); goto B8309 end;
  B8309:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    begin D.Step(8313); goto B8313 end;
  B8313:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    Inc(D.Words[D.Check(v2)],v1);
    begin D.Step(8300); goto B8300 end;
  B8317:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) * (3));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    v11 := Ord(v4 <= v10);
    if v11=0 then begin D.Step(8342); goto B8342 end else begin D.Step(8334); goto B8334 end;
  B8334:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],v3);
    begin D.Step(8359); goto B8359 end;
  B8342:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(Int64(v1)+4)] := v5;
    v6 := D.Words[D.Global(7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (5));
    v8 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Global(7)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v9);
    PC := 8359;
    D.Enter(14,D.Frame^);
    Exit;
  B8359:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 8364;
    D.Enter(58,D.Frame^);
    Exit;
  B8364:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B8365, B8372, B8379, B8380, B8385, B8396, B8407, B8408, B8414, B8423, B8424, B8443, B8447, B8454, B8458, B8461, B8466;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8365: goto B8365;
      8372: goto B8372;
      8379: goto B8379;
      8380: goto B8380;
      8385: goto B8385;
      8396: goto B8396;
      8407: goto B8407;
      8408: goto B8408;
      8414: goto B8414;
      8423: goto B8423;
      8424: goto B8424;
      8443: goto B8443;
      8447: goto B8447;
      8454: goto B8454;
      8458: goto B8458;
      8461: goto B8461;
      8466: goto B8466;
    else D.Trap('invalid continuation') end;
  B8365:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8380); goto B8380 end else begin D.Step(8372); goto B8372 end;
  B8372:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(8380); goto B8380 end else begin D.Step(8379); goto B8379 end;
  B8379:
    D.ReturnFrame();
    Exit;
  B8380:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8385;
    D.Enter(58,D.Frame^);
    Exit;
  B8385:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Global(7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v4 >= v6);
    if v7=0 then begin D.Step(8408); goto B8408 end else begin D.Step(8396); goto B8396 end;
  B8396:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Global(7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 8407;
    D.Enter(58,D.Frame^);
    Exit;
  B8407:
    D.ReturnFrame();
    Exit;
  B8408:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8424); goto B8424 end else begin D.Step(8414); goto B8414 end;
  B8414:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 8423;
    D.Enter(58,D.Frame^);
    Exit;
  B8423:
    D.ReturnFrame();
    Exit;
  B8424:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Global(7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v5)],v6);
    v7 := D.Words[D.Global(7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(8447); goto B8447 end else begin D.Step(8443); goto B8443 end;
  B8443:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(8447); goto B8447 end;
  B8447:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(8458); goto B8458 end else begin D.Step(8454); goto B8454 end;
  B8454:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+5)] := 0;
    begin D.Step(8458); goto B8458 end;
  B8458:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    PC := 8461;
    D.Enter(14,D.Frame^);
    Exit;
  B8461:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 8466;
    D.Enter(58,D.Frame^);
    Exit;
  B8466:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B8467, B8487, B8488, B8493, B8504, B8512, B8527, B8538, B8539, B8554, B8559;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      8467: goto B8467;
      8487: goto B8487;
      8488: goto B8488;
      8493: goto B8493;
      8504: goto B8504;
      8512: goto B8512;
      8527: goto B8527;
      8538: goto B8538;
      8539: goto B8539;
      8554: goto B8554;
      8559: goto B8559;
    else D.Trap('invalid continuation') end;
  B8467:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) - (2));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Global(7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Global(7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := Ord(v7 = v9);
    if v10=0 then begin D.Step(8488); goto B8488 end else begin D.Step(8487); goto B8487 end;
  B8487:
    D.ReturnFrame();
    Exit;
  B8488:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8493;
    D.Enter(58,D.Frame^);
    Exit;
  B8493:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(8512); goto B8512 end else begin D.Step(8504); goto B8504 end;
  B8504:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(8512); goto B8512 end;
  B8512:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) * (3));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := Ord(v4 < v9);
    if v10=0 then begin D.Step(8539); goto B8539 end else begin D.Step(8527); goto B8527 end;
  B8527:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Global(7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 8538;
    D.Enter(58,D.Frame^);
    Exit;
  B8538:
    D.ReturnFrame();
    Exit;
  B8539:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Global(7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (5));
    v6 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Words[D.Global(7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v7);
    PC := 8554;
    D.Enter(14,D.Frame^);
    Exit;
  B8554:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 8559;
    D.Enter(58,D.Frame^);
    Exit;
  B8559:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B8560, B8578, B8585, B8587, B8588, B8604, B8605, B8610, B8618, B8627, B8636, B8638, B8644, B8656, B8662, B8663, B8668, B8674, B8680, B8681, B8686, B8694, B8696, B8703, B8716, B8721, B8727, B8734, B8759, B8765, B8775, B8780, B8784, B8785, B8799, B8802, B8807;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      8560: goto B8560;
      8578: goto B8578;
      8585: goto B8585;
      8587: goto B8587;
      8588: goto B8588;
      8604: goto B8604;
      8605: goto B8605;
      8610: goto B8610;
      8618: goto B8618;
      8627: goto B8627;
      8636: goto B8636;
      8638: goto B8638;
      8644: goto B8644;
      8656: goto B8656;
      8662: goto B8662;
      8663: goto B8663;
      8668: goto B8668;
      8674: goto B8674;
      8680: goto B8680;
      8681: goto B8681;
      8686: goto B8686;
      8694: goto B8694;
      8696: goto B8696;
      8703: goto B8703;
      8716: goto B8716;
      8721: goto B8721;
      8727: goto B8727;
      8734: goto B8734;
      8759: goto B8759;
      8765: goto B8765;
      8775: goto B8775;
      8780: goto B8780;
      8784: goto B8784;
      8785: goto B8785;
      8799: goto B8799;
      8802: goto B8802;
      8807: goto B8807;
    else D.Trap('invalid continuation') end;
  B8560:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(8585); goto B8585 end end else begin D.Step(8578); goto B8578 end;
  B8578:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(8585); goto B8585 end;
  B8585:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8588); goto B8588 end else begin D.Step(8587); goto B8587 end;
  B8587:
    D.ReturnFrame();
    Exit;
  B8588:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(8605); goto B8605 end else begin D.Step(8604); goto B8604 end;
  B8604:
    D.ReturnFrame();
    Exit;
  B8605:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8775); goto B8775 end else begin D.Step(8610); goto B8610 end;
  B8610:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+649;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(8638); goto B8638 end else begin D.Step(8618); goto B8618 end;
  B8618:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 8627;
    D.Invoke(D.Target(3),11);
    Exit;
  B8627:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 8636;
    D.Invoke(D.Target(3),55);
    Exit;
  B8636:
    begin D.Step(8644); goto B8644 end;
  B8638:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+650;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(8644); goto B8644 end;
  B8644:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Pool()+651;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 8656;
    D.Invoke(D.Target(3),1);
    Exit;
  B8656:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8663); goto B8663 end else begin D.Step(8662); goto B8662 end;
  B8662:
    D.ReturnFrame();
    Exit;
  B8663:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 8668;
    D.Invoke(D.Target(3),3);
    Exit;
  B8668:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 8674;
    D.Invoke(D.Target(3),58);
    Exit;
  B8674:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8681); goto B8681 end else begin D.Step(8680); goto B8680 end;
  B8680:
    D.ReturnFrame();
    Exit;
  B8681:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 8686;
    D.Enter(11,D.Frame^);
    Exit;
  B8686:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+652;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(8721); goto B8721 end else begin D.Step(8694); goto B8694 end;
  B8694:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(8696); goto B8696 end;
  B8696:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(8727); goto B8727 end else begin D.Step(8703); goto B8703 end;
  B8703:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v6,v7,v8,v9);
    v10 := Ord(v8 <> v9);
    if v10=0 then begin D.Step(8727); goto B8727 end else begin D.Step(8716); goto B8716 end;
  B8716:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(8696); goto B8696 end;
  B8721:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(8727); goto B8727 end;
  B8727:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(8765); goto B8765 end else begin D.Step(8734); goto B8734 end;
  B8734:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v4) - (v7));
    v9 := LongInt(Int64(v8) - (2));
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(Int64(v3)+4)] := v10;
    v11 := D.Words[D.Global(7)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := Ord(v12 < 0);
    if v13=0 then begin D.Step(8799); goto B8799 end else begin D.Step(8759); goto B8759 end;
  B8759:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(8799); goto B8799 end;
  B8765:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+5)] := 0;
    begin D.Step(8799); goto B8799 end;
  B8775:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 8780;
    D.Enter(57,D.Frame^);
    Exit;
  B8780:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8785); goto B8785 end else begin D.Step(8784); goto B8784 end;
  B8784:
    D.ReturnFrame();
    Exit;
  B8785:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+4)] := 0;
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v4);
    PC := 8799;
    D.Enter(56,D.Frame^);
    Exit;
  B8799:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    PC := 8802;
    D.Enter(14,D.Frame^);
    Exit;
  B8802:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 8807;
    D.Enter(58,D.Frame^);
    Exit;
  B8807:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B8808, B8816, B8819, B8842, B8845;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      8808: goto B8808;
      8816: goto B8816;
      8819: goto B8819;
      8842: goto B8842;
      8845: goto B8845;
    else D.Trap('invalid continuation') end;
  B8808:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(8845); goto B8845 end else begin D.Step(8816); goto B8816 end;
  B8816:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    begin D.Step(8819); goto B8819 end;
  B8819:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+5)] := v1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Global(7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) - (2));
    v9 := LongInt(Int64(v8) * (3));
    v10 := LongInt(Int64(v4) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(Int64(v3)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    v14 := Ord(v13 < 0);
    if v14=0 then begin D.Step(8845); goto B8845 end else begin D.Step(8842); goto B8842 end;
  B8842:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(8845); goto B8845 end;
  B8845:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B8846, B8858, B8863, B8865, B8866, B8881, B8882, B8888, B8912, B8917, B8920, B8922, B8934, B8938, B8940;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      8846: goto B8846;
      8858: goto B8858;
      8863: goto B8863;
      8865: goto B8865;
      8866: goto B8866;
      8881: goto B8881;
      8882: goto B8882;
      8888: goto B8888;
      8912: goto B8912;
      8917: goto B8917;
      8920: goto B8920;
      8922: goto B8922;
      8934: goto B8934;
      8938: goto B8938;
      8940: goto B8940;
    else D.Trap('invalid continuation') end;
  B8846:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(8863); goto B8863 end end else begin D.Step(8858); goto B8858 end;
  B8858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(8863); goto B8863 end;
  B8863:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8866); goto B8866 end else begin D.Step(8865); goto B8865 end;
  B8865:
    D.ReturnFrame();
    Exit;
  B8866:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(8882); goto B8882 end else begin D.Step(8881); goto B8881 end;
  B8881:
    D.ReturnFrame();
    Exit;
  B8882:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 8888;
    D.Enter(49,D.Frame^);
    Exit;
  B8888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Check(Int64(v11)+32);
    D.ResultWord(v7);
    D.ResultWord(v12);
    D.SaveValues();
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v13);
    D.ResultWord(31);
    PC := 8912;
    D.Invoke(D.Target(6),1);
    Exit;
  B8912:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.ResultWord(v4);
    PC := 8917;
    D.Invoke(D.Target(8),8);
    Exit;
  B8917:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 8920;
    D.Enter(4,D.Frame^);
    Exit;
  B8920:
    D.ResultWord(1);
    PC := 8922;
    D.Enter(6,D.Frame^);
    Exit;
  B8922:
    v1 := D.Pool()+653;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 8934;
    D.Invoke(D.Target(8),5);
    Exit;
  B8934:
    D.Release(1);
    D.ResultWord(0);
    PC := 8938;
    D.Enter(4,D.Frame^);
    Exit;
  B8938:
    D.ResultWord(0);
    PC := 8940;
    D.Enter(6,D.Frame^);
    Exit;
  B8940:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B8941, B8965, B8968, B8970, B8976, B8981, B8983, B8997, B9001, B9003, B9004, B9009, B9024, B9026, B9037, B9049, B9053, B9055, B9059;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      8941: goto B8941;
      8965: goto B8965;
      8968: goto B8968;
      8970: goto B8970;
      8976: goto B8976;
      8981: goto B8981;
      8983: goto B8983;
      8997: goto B8997;
      9001: goto B9001;
      9003: goto B9003;
      9004: goto B9004;
      9009: goto B9009;
      9024: goto B9024;
      9026: goto B9026;
      9037: goto B9037;
      9049: goto B9049;
      9053: goto B9053;
      9055: goto B9055;
      9059: goto B9059;
    else D.Trap('invalid continuation') end;
  B8941:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Int64(v5) + (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v12) + (1));
    D.ResultWord(v9);
    D.ResultWord(v13);
    PC := 8965;
    D.Invoke(D.Target(8),8);
    Exit;
  B8965:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 8968;
    D.Enter(4,D.Frame^);
    Exit;
  B8968:
    D.ResultWord(1);
    PC := 8970;
    D.Enter(6,D.Frame^);
    Exit;
  B8970:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8981); goto B8981 end end else begin D.Step(8976); goto B8976 end;
  B8976:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(8981); goto B8981 end;
  B8981:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9004); goto B9004 end else begin D.Step(8983); goto B8983 end;
  B8983:
    v1 := D.Pool()+654;
    v2 := D.Reserve(0);
    v3 := D.Pool()+656;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 8997;
    D.Invoke(D.Target(8),5);
    Exit;
  B8997:
    D.Release(1);
    D.ResultWord(0);
    PC := 9001;
    D.Enter(6,D.Frame^);
    Exit;
  B9001:
    D.ResultWord(0);
    PC := 9003;
    D.Enter(4,D.Frame^);
    Exit;
  B9003:
    D.ReturnFrame();
    Exit;
  B9004:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9026); goto B9026 end else begin D.Step(9009); goto B9009 end;
  B9009:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*13);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v8);
    D.ResultWord(31);
    PC := 9024;
    D.Enter(40,D.Frame^);
    Exit;
  B9024:
    begin D.Step(9037); goto B9037 end;
  B9026:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*13);
    D.ForwardWords(v1,v8,8);
    begin D.Step(9037); goto B9037 end;
  B9037:
    v1 := D.Pool()+657;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 9049;
    D.Invoke(D.Target(8),5);
    Exit;
  B9049:
    D.Release(1);
    D.ResultWord(0);
    PC := 9053;
    D.Enter(6,D.Frame^);
    Exit;
  B9053:
    D.ResultWord(0);
    PC := 9055;
    D.Enter(4,D.Frame^);
    Exit;
  B9055:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9059;
    D.Enter(70,v2);
    Exit;
  B9059:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B9060, B9070, B9071, B9076, B9080, B9082, B9083, B9095, B9096, B9114, B9120, B9121, B9133, B9149, B9155, B9159, B9164;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      9060: goto B9060;
      9070: goto B9070;
      9071: goto B9071;
      9076: goto B9076;
      9080: goto B9080;
      9082: goto B9082;
      9083: goto B9083;
      9095: goto B9095;
      9096: goto B9096;
      9114: goto B9114;
      9120: goto B9120;
      9121: goto B9121;
      9133: goto B9133;
      9149: goto B9149;
      9155: goto B9155;
      9159: goto B9159;
      9164: goto B9164;
    else D.Trap('invalid continuation') end;
  B9060:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(9071); goto B9071 end else begin D.Step(9070); goto B9070 end;
  B9070:
    D.ReturnFrame();
    Exit;
  B9071:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(9080); goto B9080 end end else begin D.Step(9076); goto B9076 end;
  B9076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(9080); goto B9080 end;
  B9080:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9083); goto B9083 end else begin D.Step(9082); goto B9082 end;
  B9082:
    D.ReturnFrame();
    Exit;
  B9083:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(9096); goto B9096 end else begin D.Step(9095); goto B9095 end;
  B9095:
    D.ReturnFrame();
    Exit;
  B9096:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    v8 := D.Pool()+659;
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(31);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 9114;
    D.Invoke(D.Target(3),1);
    Exit;
  B9114:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9121); goto B9121 end else begin D.Step(9120); goto B9120 end;
  B9120:
    D.ReturnFrame();
    Exit;
  B9121:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    PC := 9133;
    D.Invoke(D.Target(3),18);
    Exit;
  B9133:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(5)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Check(Int64(v9)+Int64(v7)*13);
    v11 := LongInt(Int64(v10) + (10));
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(v11);
    PC := 9149;
    D.Invoke(D.Target(3),24);
    Exit;
  B9149:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(9159); goto B9159 end else begin D.Step(9155); goto B9155 end;
  B9155:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9159;
    D.Enter(71,v2);
    Exit;
  B9159:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 9164;
    D.Invoke(D.Target(3),3);
    Exit;
  B9164:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B9165, B9172, B9177, B9179, B9181, B9197, B9207, B9212, B9217, B9221, B9223, B9225, B9228;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      9165: goto B9165;
      9172: goto B9172;
      9177: goto B9177;
      9179: goto B9179;
      9181: goto B9181;
      9197: goto B9197;
      9207: goto B9207;
      9212: goto B9212;
      9217: goto B9217;
      9221: goto B9221;
      9223: goto B9223;
      9225: goto B9225;
      9228: goto B9228;
    else D.Trap('invalid continuation') end;
  B9165:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 9172;
    D.Enter(58,D.Frame^);
    Exit;
  B9172:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9181); goto B9181 end else begin D.Step(9177); goto B9177 end;
  B9177:
    D.ResultWord(1);
    PC := 9179;
    D.Enter(4,D.Frame^);
    Exit;
  B9179:
    D.ResultWord(1);
    PC := 9181;
    D.Enter(6,D.Frame^);
    Exit;
  B9181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 9197;
    D.Invoke(D.Target(8),8);
    Exit;
  B9197:
    v1 := D.Pool()+660;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 9207;
    D.Invoke(D.Target(8),5);
    Exit;
  B9207:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9217); goto B9217 end else begin D.Step(9212); goto B9212 end;
  B9212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 9217;
    D.Enter(72,v3);
    Exit;
  B9217:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9221;
    D.Enter(71,v2);
    Exit;
  B9221:
    D.ResultWord(0);
    PC := 9223;
    D.Enter(6,D.Frame^);
    Exit;
  B9223:
    D.ResultWord(0);
    PC := 9225;
    D.Enter(4,D.Frame^);
    Exit;
  B9225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9228;
    D.Enter(50,D.Frame^);
    Exit;
  B9228:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B9229, B9234, B9247, B9251, B9253, B9257, B9262;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      9229: goto B9229;
      9234: goto B9234;
      9247: goto B9247;
      9251: goto B9251;
      9253: goto B9253;
      9257: goto B9257;
      9262: goto B9262;
    else D.Trap('invalid continuation') end;
  B9229:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9234;
    D.Enter(58,D.Frame^);
    Exit;
  B9234:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    D.Words[D.Global(9)] := v2;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v4)+7)] := 0;
    v5 := D.Words[D.Global(5)];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v6);
    PC := 9247;
    D.Enter(11,D.Frame^);
    Exit;
  B9247:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9251;
    D.Enter(69,v2);
    Exit;
  B9251:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 9253;
    D.Enter(14,D.Frame^);
    Exit;
  B9253:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9257;
    D.Enter(73,v2);
    Exit;
  B9257:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9262;
    D.Enter(58,D.Frame^);
    Exit;
  B9262:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B9263, B9266, B9271, B9276, B9278, B9281, B9285, B9289, B9290, B9295, B9300, B9304, B9306, B9310, B9314;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      9263: goto B9263;
      9266: goto B9266;
      9271: goto B9271;
      9276: goto B9276;
      9278: goto B9278;
      9281: goto B9281;
      9285: goto B9285;
      9289: goto B9289;
      9290: goto B9290;
      9295: goto B9295;
      9300: goto B9300;
      9304: goto B9304;
      9306: goto B9306;
      9310: goto B9310;
      9314: goto B9314;
    else D.Trap('invalid continuation') end;
  B9263:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(9290); goto B9290 end else begin D.Step(9266); goto B9266 end;
  B9266:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9290); goto B9290 end else begin D.Step(9271); goto B9271 end;
  B9271:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 9276;
    D.Enter(56,D.Frame^);
    Exit;
  B9276:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 9278;
    D.Enter(14,D.Frame^);
    Exit;
  B9278:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(9290); goto B9290 end else begin D.Step(9281); goto B9281 end;
  B9281:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9285;
    D.Enter(73,v2);
    Exit;
  B9285:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9289;
    D.Enter(73,v2);
    Exit;
  B9289:
    D.ReturnFrame();
    Exit;
  B9290:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9295;
    D.Enter(58,D.Frame^);
    Exit;
  B9295:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9304); goto B9304 end else begin D.Step(9300); goto B9300 end;
  B9300:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(7)] := v1;
    begin D.Step(9306); goto B9306 end;
  B9304:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(7)] := v1;
    begin D.Step(9306); goto B9306 end;
  B9306:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9310;
    D.Enter(73,v2);
    Exit;
  B9310:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9314;
    D.Enter(73,v2);
    Exit;
  B9314:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B9315, B9321, B9327, B9328, B9333, B9339, B9345, B9356, B9361;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      9315: goto B9315;
      9321: goto B9321;
      9327: goto B9327;
      9328: goto B9328;
      9333: goto B9333;
      9339: goto B9339;
      9345: goto B9345;
      9356: goto B9356;
      9361: goto B9361;
    else D.Trap('invalid continuation') end;
  B9315:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9328); goto B9328 end else begin D.Step(9321); goto B9321 end;
  B9321:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9328); goto B9328 end else begin D.Step(9327); goto B9327 end;
  B9327:
    D.ReturnFrame();
    Exit;
  B9328:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9333;
    D.Enter(58,D.Frame^);
    Exit;
  B9333:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9345); goto B9345 end else begin D.Step(9339); goto B9339 end;
  B9339:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+5)] := 0;
    begin D.Step(9356); goto B9356 end;
  B9345:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    PC := 9356;
    D.Enter(14,D.Frame^);
    Exit;
  B9356:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9361;
    D.Enter(58,D.Frame^);
    Exit;
  B9361:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B9362, B9381, B9382, B9387, B9408, B9427, B9431, B9434, B9439;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      9362: goto B9362;
      9381: goto B9381;
      9382: goto B9382;
      9387: goto B9387;
      9408: goto B9408;
      9427: goto B9427;
      9431: goto B9431;
      9434: goto B9434;
      9439: goto B9439;
    else D.Trap('invalid continuation') end;
  B9362:
    D.Reserve(1);
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) - (2));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Global(7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := Ord(v6 = v8);
    if v9=0 then begin D.Step(9382); goto B9382 end else begin D.Step(9381); goto B9381 end;
  B9381:
    D.ReturnFrame();
    Exit;
  B9382:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9387;
    D.Enter(58,D.Frame^);
    Exit;
  B9387:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Global(7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Global(7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) * (3));
    v10 := LongInt(Int64(v7) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    v12 := Ord(v5 < v11);
    if v12=0 then begin D.Step(9434); goto B9434 end else begin D.Step(9408); goto B9408 end;
  B9408:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) * (3));
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v1)+4)] := v7;
    v8 := D.Words[D.Global(7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := Ord(v9 < 0);
    if v10=0 then begin D.Step(9431); goto B9431 end else begin D.Step(9427); goto B9427 end;
  B9427:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(9431); goto B9431 end;
  B9431:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    PC := 9434;
    D.Enter(14,D.Frame^);
    Exit;
  B9434:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9439;
    D.Enter(58,D.Frame^);
    Exit;
  B9439:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B9440, B9455, B9465, B9467, B9485, B9495, B9496, B9498, B9502;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      9440: goto B9440;
      9455: goto B9455;
      9465: goto B9465;
      9467: goto B9467;
      9485: goto B9485;
      9495: goto B9495;
      9496: goto B9496;
      9498: goto B9498;
      9502: goto B9502;
    else D.Trap('invalid continuation') end;
  B9440:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(9485); goto B9485 end else begin D.Step(9455); goto B9455 end;
  B9455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    v7 := D.Words[D.Check(Int64(v6)+12)];
    if v7=0 then begin D.Step(9467); goto B9467 end else begin D.Step(9465); goto B9465 end;
  B9465:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(9467); goto B9467 end;
  B9467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    D.Words[D.Check(Int64(v6)+12)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(9455); goto B9455 end else begin D.Step(9485); goto B9485 end;
  B9485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+7)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9496); goto B9496 end else begin D.Step(9495); goto B9495 end;
  B9495:
    D.ReturnFrame();
    Exit;
  B9496:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9498;
    D.Enter(14,D.Frame^);
    Exit;
  B9498:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9502;
    D.Enter(73,v2);
    Exit;
  B9502:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B9503, B9512, B9519, B9521, B9522, B9537, B9540, B9541, B9546, B9552, B9562, B9578, B9589, B9593, B9606, B9617, B9621, B9626, B9630, B9632, B9636, B9640, B9649, B9652, B9653, B9658;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9503: goto B9503;
      9512: goto B9512;
      9519: goto B9519;
      9521: goto B9521;
      9522: goto B9522;
      9537: goto B9537;
      9540: goto B9540;
      9541: goto B9541;
      9546: goto B9546;
      9552: goto B9552;
      9562: goto B9562;
      9578: goto B9578;
      9589: goto B9589;
      9593: goto B9593;
      9606: goto B9606;
      9617: goto B9617;
      9621: goto B9621;
      9626: goto B9626;
      9630: goto B9630;
      9632: goto B9632;
      9636: goto B9636;
      9640: goto B9640;
      9649: goto B9649;
      9652: goto B9652;
      9653: goto B9653;
      9658: goto B9658;
    else D.Trap('invalid continuation') end;
  B9503:
    D.Reserve(2);
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9519); goto B9519 end end else begin D.Step(9512); goto B9512 end;
  B9512:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(9519); goto B9519 end;
  B9519:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9522); goto B9522 end else begin D.Step(9521); goto B9521 end;
  B9521:
    D.ReturnFrame();
    Exit;
  B9522:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+8)];
    if v8=0 then begin D.Step(9541); goto B9541 end else begin D.Step(9537); goto B9537 end;
  B9537:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 9540;
    D.Enter(64,v1);
    Exit;
  B9540:
    D.ReturnFrame();
    Exit;
  B9541:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9552); goto B9552 end else begin D.Step(9546); goto B9546 end;
  B9546:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 9552;
    D.Enter(72,v3);
    Exit;
  B9552:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2=0);
    D.Words[D.Check(Int64(v1)+12)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(5)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(9578); goto B9578 end else begin D.Step(9562); goto B9562 end;
  B9562:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Global(26)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Global(26)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v5,v6,kdDiv);
    v8 := D.Words[D.Global(26)];
    v9 := LongInt(Int64(v7) * (v8));
    D.Words[D.Check(D.Frame^+4)] := v9;
    begin D.Step(9589); goto B9589 end;
  B9578:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) + (4095));
    v4 := SarLongInt(v3,12 and 31);
    v5 := LongInt(Cardinal(v4) shl (12 and 31));
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(9589); goto B9589 end;
  B9589:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    if v2=0 then begin D.Step(9606); goto B9606 end else begin D.Step(9593); goto B9593 end;
  B9593:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v4)],v5);
    begin D.Step(9617); goto B9617 end;
  B9606:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v4)],v5);
    begin D.Step(9617); goto B9617 end;
  B9617:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    if v2=0 then begin D.Step(9636); goto B9636 end else begin D.Step(9621); goto B9621 end;
  B9621:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9632); goto B9632 end else begin D.Step(9626); goto B9626 end;
  B9626:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9630;
    D.Enter(78,v2);
    Exit;
  B9630:
    begin D.Step(9636); goto B9636 end;
  B9632:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9636;
    D.Enter(78,v2);
    Exit;
  B9636:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    PC := 9640;
    D.Enter(50,D.Frame^);
    Exit;
  B9640:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(9653); goto B9653 end else begin D.Step(9649); goto B9649 end;
  B9649:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 9652;
    D.Enter(64,v1);
    Exit;
  B9652:
    D.ReturnFrame();
    Exit;
  B9653:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9658;
    D.Enter(58,D.Frame^);
    Exit;
  B9658:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B9659, B9674, B9688, B9693, B9703, B9707, B9712, B9728, B9739, B9750, B9759, B9763, B9764, B9769, B9773, B9775, B9779, B9782, B9787, B9792;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9659: goto B9659;
      9674: goto B9674;
      9688: goto B9688;
      9693: goto B9693;
      9703: goto B9703;
      9707: goto B9707;
      9712: goto B9712;
      9728: goto B9728;
      9739: goto B9739;
      9750: goto B9750;
      9759: goto B9759;
      9763: goto B9763;
      9764: goto B9764;
      9769: goto B9769;
      9773: goto B9773;
      9775: goto B9775;
      9779: goto B9779;
      9782: goto B9782;
      9787: goto B9787;
      9792: goto B9792;
    else D.Trap('invalid continuation') end;
  B9659:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(9759); goto B9759 end else begin D.Step(9674); goto B9674 end;
  B9674:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(9750); goto B9750 end else begin D.Step(9688); goto B9688 end;
  B9688:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9750); goto B9750 end else begin D.Step(9693); goto B9693 end;
  B9693:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+12)] := 1;
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(9707); goto B9707 end else begin D.Step(9703); goto B9703 end;
  B9703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9707;
    D.Enter(72,v2);
    Exit;
  B9707:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9728); goto B9728 end else begin D.Step(9712); goto B9712 end;
  B9712:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Global(26)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Global(26)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v5,v6,kdDiv);
    v8 := D.Words[D.Global(26)];
    v9 := LongInt(Int64(v7) * (v8));
    D.Words[D.Check(D.Frame^+5)] := v9;
    begin D.Step(9739); goto B9739 end;
  B9728:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) + (4095));
    v4 := SarLongInt(v3,12 and 31);
    v5 := LongInt(Cardinal(v4) shl (12 and 31));
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(9739); goto B9739 end;
  B9739:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (6));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v4)],v5);
    begin D.Step(9750); goto B9750 end;
  B9750:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(9674); goto B9674 end else begin D.Step(9759); goto B9759 end;
  B9759:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9764); goto B9764 end else begin D.Step(9763); goto B9763 end;
  B9763:
    D.ReturnFrame();
    Exit;
  B9764:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9775); goto B9775 end else begin D.Step(9769); goto B9769 end;
  B9769:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9773;
    D.Enter(78,v2);
    Exit;
  B9773:
    begin D.Step(9779); goto B9779 end;
  B9775:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9779;
    D.Enter(78,v2);
    Exit;
  B9779:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    PC := 9782;
    D.Enter(14,D.Frame^);
    Exit;
  B9782:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9787;
    D.Enter(73,v2);
    Exit;
  B9787:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9792;
    D.Enter(58,D.Frame^);
    Exit;
  B9792:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B9793, B9812, B9816, B9818, B9822, B9826, B9828, B9839, B9840, B9844, B9850, B9854;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      9793: goto B9793;
      9812: goto B9812;
      9816: goto B9816;
      9818: goto B9818;
      9822: goto B9822;
      9826: goto B9826;
      9828: goto B9828;
      9839: goto B9839;
      9840: goto B9840;
      9844: goto B9844;
      9850: goto B9850;
      9854: goto B9854;
    else D.Trap('invalid continuation') end;
  B9793:
    D.Reserve(1);
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+7)] := 0;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v4)+7)] := 0;
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v6);
    PC := 9812;
    D.Enter(56,D.Frame^);
    Exit;
  B9812:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9816;
    D.Enter(69,v2);
    Exit;
  B9816:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 9818;
    D.Enter(14,D.Frame^);
    Exit;
  B9818:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 9822;
    D.Enter(11,D.Frame^);
    Exit;
  B9822:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9826;
    D.Enter(69,v2);
    Exit;
  B9826:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 9828;
    D.Enter(14,D.Frame^);
    Exit;
  B9828:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9839;
    D.Invoke(D.Target(3),26);
    Exit;
  B9839:
    PC := 9840;
    D.Enter(8,D.Frame^);
    Exit;
  B9840:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 9844;
    D.Enter(31,D.Frame^);
    Exit;
  B9844:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    PC := 9850;
    D.Enter(73,v5);
    Exit;
  B9850:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9854;
    D.Enter(73,v2);
    Exit;
  B9854:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B9855, B9863, B9866, B9870, B9873, B9874, B9878, B9882;
  var v1, v2: LongInt;
  begin
    case PC of
      9855: goto B9855;
      9863: goto B9863;
      9866: goto B9866;
      9870: goto B9870;
      9873: goto B9873;
      9874: goto B9874;
      9878: goto B9878;
      9882: goto B9882;
    else D.Trap('invalid continuation') end;
  B9855:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 9863;
    D.Enter(58,D.Frame^);
    Exit;
  B9863:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9866;
    D.Enter(51,D.Frame^);
    Exit;
  B9866:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(9874); goto B9874 end else begin D.Step(9870); goto B9870 end;
  B9870:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 9873;
    D.Enter(81,v1);
    Exit;
  B9873:
    D.ReturnFrame();
    Exit;
  B9874:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9878;
    D.Enter(73,v2);
    Exit;
  B9878:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9882;
    D.Enter(73,v2);
    Exit;
  B9882:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B9883, B9890, B9892, B9896, B9899, B9900, B9904, B9908;
  var v1, v2: LongInt;
  begin
    case PC of
      9883: goto B9883;
      9890: goto B9890;
      9892: goto B9892;
      9896: goto B9896;
      9899: goto B9899;
      9900: goto B9900;
      9904: goto B9904;
      9908: goto B9908;
    else D.Trap('invalid continuation') end;
  B9883:
    D.Reserve(1);
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9890;
    D.Enter(58,D.Frame^);
    Exit;
  B9890:
    PC := 9892;
    D.Enter(55,D.Frame^);
    Exit;
  B9892:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(9900); goto B9900 end else begin D.Step(9896); goto B9896 end;
  B9896:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 9899;
    D.Enter(81,v1);
    Exit;
  B9899:
    D.ReturnFrame();
    Exit;
  B9900:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9904;
    D.Enter(73,v2);
    Exit;
  B9904:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9908;
    D.Enter(73,v2);
    Exit;
  B9908:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B9909, B9917, B9919, B9923, B9930, B9939, B9942, B9945, B9949, B9954, B9957, B9962, B9967, B9971, B9973, B9978, B9987, B9990, B9992, B9995, B9998, B10000, B10002, B10004, B10007, B10009, B10012, B10014, B10016, B10018, B10020, B10022, B10024, B10028, B10033, B10035, B10037, B10039, B10041, B10043, B10045, B10047, B10049, B10051, B10053, B10055, B10057, B10059, B10061, B10063, B10074, B10076, B10087, B10089, B10091, B10093, B10095, B10097, B10099, B10101, B10103, B10106, B10109, B10110;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      9909: goto B9909;
      9917: goto B9917;
      9919: goto B9919;
      9923: goto B9923;
      9930: goto B9930;
      9939: goto B9939;
      9942: goto B9942;
      9945: goto B9945;
      9949: goto B9949;
      9954: goto B9954;
      9957: goto B9957;
      9962: goto B9962;
      9967: goto B9967;
      9971: goto B9971;
      9973: goto B9973;
      9978: goto B9978;
      9987: goto B9987;
      9990: goto B9990;
      9992: goto B9992;
      9995: goto B9995;
      9998: goto B9998;
      10000: goto B10000;
      10002: goto B10002;
      10004: goto B10004;
      10007: goto B10007;
      10009: goto B10009;
      10012: goto B10012;
      10014: goto B10014;
      10016: goto B10016;
      10018: goto B10018;
      10020: goto B10020;
      10022: goto B10022;
      10024: goto B10024;
      10028: goto B10028;
      10033: goto B10033;
      10035: goto B10035;
      10037: goto B10037;
      10039: goto B10039;
      10041: goto B10041;
      10043: goto B10043;
      10045: goto B10045;
      10047: goto B10047;
      10049: goto B10049;
      10051: goto B10051;
      10053: goto B10053;
      10055: goto B10055;
      10057: goto B10057;
      10059: goto B10059;
      10061: goto B10061;
      10063: goto B10063;
      10074: goto B10074;
      10076: goto B10076;
      10087: goto B10087;
      10089: goto B10089;
      10091: goto B10091;
      10093: goto B10093;
      10095: goto B10095;
      10097: goto B10097;
      10099: goto B10099;
      10101: goto B10101;
      10103: goto B10103;
      10106: goto B10106;
      10109: goto B10109;
      10110: goto B10110;
    else D.Trap('invalid continuation') end;
  B9909:
    D.Reserve(2);
    v1 := D.Pool()+661;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    PC := 9917;
    D.Enter(14,D.Frame^);
    Exit;
  B9917:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 9919;
    D.Enter(14,D.Frame^);
    Exit;
  B9919:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(7)] := v1;
    PC := 9923;
    D.Enter(81,D.Frame^);
    Exit;
  B9923:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(9949); goto B9949 end else begin D.Step(9930); goto B9930 end;
  B9930:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(9949); goto B9949 end else begin D.Step(9939); goto B9939 end;
  B9939:
    PC := 9942;
    D.Invoke(D.Target(9),5);
    Exit;
  B9942:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9949); goto B9949 end else begin D.Step(9945); goto B9945 end;
  B9945:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    PC := 9949;
    D.Enter(71,D.Frame^);
    Exit;
  B9949:
    D.ResultWord(200);
    PC := 9954;
    D.Invoke(D.Target(9),6);
    Exit;
  B9954:
    PC := 9957;
    D.Invoke(D.Target(9),5);
    Exit;
  B9957:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9973); goto B9973 end else begin D.Step(9962); goto B9962 end;
  B9962:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 9967;
    D.Enter(72,D.Frame^);
    Exit;
  B9967:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 9971;
    D.Invoke(D.Target(3),5);
    Exit;
  B9971:
    begin D.Step(9949); goto B9949 end;
  B9973:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 9978;
    D.Invoke(D.Target(9),1);
    Exit;
  B9978:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (9));
    v3 := Ord((v2>=0) and (v2<=150));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(10110); goto B10110 end else begin D.Step(9987); goto B9987 end;
  B9987:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9990:
    PC := 9992;
    D.Enter(59,D.Frame^);
    Exit;
  B9992:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 9995;
    D.Enter(73,D.Frame^);
    Exit;
  B9995:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 9998;
    D.Enter(73,D.Frame^);
    Exit;
  B9998:
    begin D.Step(9923); goto B9923 end;
  B10000:
    PC := 10002;
    D.Enter(74,D.Frame^);
    Exit;
  B10002:
    begin D.Step(9923); goto B9923 end;
  B10004:
    D.ResultWord(1);
    PC := 10007;
    D.Enter(82,D.Frame^);
    Exit;
  B10007:
    begin D.Step(9923); goto B9923 end;
  B10009:
    D.ResultWord(0);
    PC := 10012;
    D.Enter(82,D.Frame^);
    Exit;
  B10012:
    begin D.Step(9923); goto B9923 end;
  B10014:
    PC := 10016;
    D.Enter(83,D.Frame^);
    Exit;
  B10016:
    begin D.Step(9923); goto B9923 end;
  B10018:
    PC := 10020;
    D.Enter(25,D.Frame^);
    Exit;
  B10020:
    PC := 10022;
    D.Enter(81,D.Frame^);
    Exit;
  B10022:
    begin D.Step(9923); goto B9923 end;
  B10024:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    PC := 10028;
    D.Enter(78,D.Frame^);
    Exit;
  B10028:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 10033;
    D.Enter(58,D.Frame^);
    Exit;
  B10033:
    begin D.Step(9923); goto B9923 end;
  B10035:
    PC := 10037;
    D.Enter(80,D.Frame^);
    Exit;
  B10037:
    begin D.Step(9923); goto B9923 end;
  B10039:
    PC := 10041;
    D.Enter(68,D.Frame^);
    Exit;
  B10041:
    begin D.Step(9923); goto B9923 end;
  B10043:
    PC := 10045;
    D.Enter(75,D.Frame^);
    Exit;
  B10045:
    begin D.Step(9923); goto B9923 end;
  B10047:
    PC := 10049;
    D.Enter(76,D.Frame^);
    Exit;
  B10049:
    begin D.Step(9923); goto B9923 end;
  B10051:
    PC := 10053;
    D.Enter(77,D.Frame^);
    Exit;
  B10053:
    begin D.Step(9923); goto B9923 end;
  B10055:
    PC := 10057;
    D.Enter(64,D.Frame^);
    Exit;
  B10057:
    begin D.Step(9923); goto B9923 end;
  B10059:
    PC := 10061;
    D.Enter(62,D.Frame^);
    Exit;
  B10061:
    begin D.Step(9923); goto B9923 end;
  B10063:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := SarLongInt(v4,1 and 31);
    D.ResultWord(v5);
    PC := 10074;
    D.Enter(66,D.Frame^);
    Exit;
  B10074:
    begin D.Step(9923); goto B9923 end;
  B10076:
    v1 := D.Words[D.Global(7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := SarLongInt(v4,1 and 31);
    D.ResultWord(v5);
    PC := 10087;
    D.Enter(67,D.Frame^);
    Exit;
  B10087:
    begin D.Step(9923); goto B9923 end;
  B10089:
    PC := 10091;
    D.Enter(79,D.Frame^);
    Exit;
  B10091:
    begin D.Step(9923); goto B9923 end;
  B10093:
    PC := 10095;
    D.Enter(63,D.Frame^);
    Exit;
  B10095:
    begin D.Step(9923); goto B9923 end;
  B10097:
    PC := 10099;
    D.Enter(65,D.Frame^);
    Exit;
  B10099:
    begin D.Step(9923); goto B9923 end;
  B10101:
    PC := 10103;
    D.Enter(60,D.Frame^);
    Exit;
  B10103:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 10106;
    D.Enter(73,D.Frame^);
    Exit;
  B10106:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 10109;
    D.Enter(73,D.Frame^);
    Exit;
  B10109:
    D.ReturnFrame();
    Exit;
  B10110:
    v1 := D.Argument();
    begin D.Step(9923); goto B9923 end;
  end;
  procedure Routine84;
  label B10113, B10136, B10137, B10146, B10147, B10154, B10155, B10161, B10162, B10168, B10169, B10188, B10191, B10199, B10200, B10223, B10224, B10233, B10234, B10242, B10243, B10249, B10250, B10256, B10257, B10276, B10279, B10287, B10288, B10293, B10294, B10301, B10302, B10308, B10309, B10314, B10315, B10320, B10321, B10326, B10327, B10334, B10335, B10341, B10342, B10347, B10348, B10353, B10354, B10360, B10365, B10377, B10383, B10388, B10399, B10405, B10410, B10421, B10427, B10432, B10443, B10449, B10454, B10465, B10471, B10476, B10487, B10493, B10498, B10509, B10515, B10520, B10531, B10537, B10542, B10553, B10559, B10564, B10575, B10581, B10586, B10598, B10605, B10606, B10610, B10622;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      10113: goto B10113;
      10136: goto B10136;
      10137: goto B10137;
      10146: goto B10146;
      10147: goto B10147;
      10154: goto B10154;
      10155: goto B10155;
      10161: goto B10161;
      10162: goto B10162;
      10168: goto B10168;
      10169: goto B10169;
      10188: goto B10188;
      10191: goto B10191;
      10199: goto B10199;
      10200: goto B10200;
      10223: goto B10223;
      10224: goto B10224;
      10233: goto B10233;
      10234: goto B10234;
      10242: goto B10242;
      10243: goto B10243;
      10249: goto B10249;
      10250: goto B10250;
      10256: goto B10256;
      10257: goto B10257;
      10276: goto B10276;
      10279: goto B10279;
      10287: goto B10287;
      10288: goto B10288;
      10293: goto B10293;
      10294: goto B10294;
      10301: goto B10301;
      10302: goto B10302;
      10308: goto B10308;
      10309: goto B10309;
      10314: goto B10314;
      10315: goto B10315;
      10320: goto B10320;
      10321: goto B10321;
      10326: goto B10326;
      10327: goto B10327;
      10334: goto B10334;
      10335: goto B10335;
      10341: goto B10341;
      10342: goto B10342;
      10347: goto B10347;
      10348: goto B10348;
      10353: goto B10353;
      10354: goto B10354;
      10360: goto B10360;
      10365: goto B10365;
      10377: goto B10377;
      10383: goto B10383;
      10388: goto B10388;
      10399: goto B10399;
      10405: goto B10405;
      10410: goto B10410;
      10421: goto B10421;
      10427: goto B10427;
      10432: goto B10432;
      10443: goto B10443;
      10449: goto B10449;
      10454: goto B10454;
      10465: goto B10465;
      10471: goto B10471;
      10476: goto B10476;
      10487: goto B10487;
      10493: goto B10493;
      10498: goto B10498;
      10509: goto B10509;
      10515: goto B10515;
      10520: goto B10520;
      10531: goto B10531;
      10537: goto B10537;
      10542: goto B10542;
      10553: goto B10553;
      10559: goto B10559;
      10564: goto B10564;
      10575: goto B10575;
      10581: goto B10581;
      10586: goto B10586;
      10598: goto B10598;
      10605: goto B10605;
      10606: goto B10606;
      10610: goto B10610;
      10622: goto B10622;
    else D.Trap('invalid continuation') end;
  B10113:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v6)+5)] := 0;
    v7 := D.Words[D.Global(4)];
    D.ResultWord(v7);
    PC := 10136;
    D.Invoke(D.Target(12),1);
    Exit;
  B10136:
    PC := 10137;
    D.Enter(7,D.Frame^);
    Exit;
  B10137:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(40);
    D.ResultWord(16);
    PC := 10146;
    D.Invoke(D.Target(12),8);
    Exit;
  B10146:
    PC := 10147;
    D.Enter(7,D.Frame^);
    Exit;
  B10147:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 10154;
    D.Invoke(D.Target(12),7);
    Exit;
  B10154:
    PC := 10155;
    D.Enter(7,D.Frame^);
    Exit;
  B10155:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 10161;
    D.Invoke(D.Target(12),29);
    Exit;
  B10161:
    PC := 10162;
    D.Enter(7,D.Frame^);
    Exit;
  B10162:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 10168;
    D.Invoke(D.Target(12),28);
    Exit;
  B10168:
    PC := 10169;
    D.Enter(7,D.Frame^);
    Exit;
  B10169:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v4 := D.Pool()+812;
    v5 := -(1);
    D.ResultWord(2);
    D.ResultWord(v4);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 10188;
    D.Invoke(D.Target(12),36);
    Exit;
  B10188:
    D.Release(2);
    PC := 10191;
    D.Enter(7,D.Frame^);
    Exit;
  B10191:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 10199;
    D.Invoke(D.Target(12),41);
    Exit;
  B10199:
    PC := 10200;
    D.Enter(7,D.Frame^);
    Exit;
  B10200:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v6)+5)] := 0;
    v7 := D.Words[D.Global(5)];
    D.ResultWord(v7);
    PC := 10223;
    D.Invoke(D.Target(12),1);
    Exit;
  B10223:
    PC := 10224;
    D.Enter(7,D.Frame^);
    Exit;
  B10224:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(37);
    D.ResultWord(16);
    PC := 10233;
    D.Invoke(D.Target(12),8);
    Exit;
  B10233:
    PC := 10234;
    D.Enter(7,D.Frame^);
    Exit;
  B10234:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(43);
    PC := 10242;
    D.Invoke(D.Target(12),7);
    Exit;
  B10242:
    PC := 10243;
    D.Enter(7,D.Frame^);
    Exit;
  B10243:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 10249;
    D.Invoke(D.Target(12),29);
    Exit;
  B10249:
    PC := 10250;
    D.Enter(7,D.Frame^);
    Exit;
  B10250:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 10256;
    D.Invoke(D.Target(12),28);
    Exit;
  B10256:
    PC := 10257;
    D.Enter(7,D.Frame^);
    Exit;
  B10257:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v4 := D.Pool()+814;
    v5 := -(1);
    D.ResultWord(2);
    D.ResultWord(v4);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 10276;
    D.Invoke(D.Target(12),36);
    Exit;
  B10276:
    D.Release(2);
    PC := 10279;
    D.Enter(7,D.Frame^);
    Exit;
  B10279:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 10287;
    D.Invoke(D.Target(12),41);
    Exit;
  B10287:
    PC := 10288;
    D.Enter(7,D.Frame^);
    Exit;
  B10288:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 10293;
    D.Invoke(D.Target(12),1);
    Exit;
  B10293:
    PC := 10294;
    D.Enter(7,D.Frame^);
    Exit;
  B10294:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(50);
    D.ResultWord(12);
    PC := 10301;
    D.Invoke(D.Target(12),8);
    Exit;
  B10301:
    PC := 10302;
    D.Enter(7,D.Frame^);
    Exit;
  B10302:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(15);
    PC := 10308;
    D.Invoke(D.Target(12),7);
    Exit;
  B10308:
    PC := 10309;
    D.Enter(7,D.Frame^);
    Exit;
  B10309:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 10314;
    D.Invoke(D.Target(12),29);
    Exit;
  B10314:
    PC := 10315;
    D.Enter(7,D.Frame^);
    Exit;
  B10315:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 10320;
    D.Invoke(D.Target(12),28);
    Exit;
  B10320:
    PC := 10321;
    D.Enter(7,D.Frame^);
    Exit;
  B10321:
    v1 := D.Global(3);
    D.ResultWord(v1);
    PC := 10326;
    D.Invoke(D.Target(12),1);
    Exit;
  B10326:
    PC := 10327;
    D.Enter(7,D.Frame^);
    Exit;
  B10327:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(50);
    D.ResultWord(5);
    PC := 10334;
    D.Invoke(D.Target(12),8);
    Exit;
  B10334:
    PC := 10335;
    D.Enter(7,D.Frame^);
    Exit;
  B10335:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(15);
    PC := 10341;
    D.Invoke(D.Target(12),7);
    Exit;
  B10341:
    PC := 10342;
    D.Enter(7,D.Frame^);
    Exit;
  B10342:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 10347;
    D.Invoke(D.Target(12),29);
    Exit;
  B10347:
    PC := 10348;
    D.Enter(7,D.Frame^);
    Exit;
  B10348:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 10353;
    D.Invoke(D.Target(12),28);
    Exit;
  B10353:
    PC := 10354;
    D.Enter(7,D.Frame^);
    Exit;
  B10354:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(10);
    PC := 10360;
    D.Invoke(D.Target(12),13);
    Exit;
  B10360:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10365;
    D.Invoke(D.Target(12),34);
    Exit;
  B10365:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+817;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10377;
    D.Invoke(D.Target(12),18);
    Exit;
  B10377:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(3);
    PC := 10383;
    D.Invoke(D.Target(12),13);
    Exit;
  B10383:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10388;
    D.Invoke(D.Target(12),34);
    Exit;
  B10388:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+825;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10399;
    D.Invoke(D.Target(12),18);
    Exit;
  B10399:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(10);
    PC := 10405;
    D.Invoke(D.Target(12),13);
    Exit;
  B10405:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10410;
    D.Invoke(D.Target(12),34);
    Exit;
  B10410:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+826;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10421;
    D.Invoke(D.Target(12),18);
    Exit;
  B10421:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 10427;
    D.Invoke(D.Target(12),13);
    Exit;
  B10427:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10432;
    D.Invoke(D.Target(12),34);
    Exit;
  B10432:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+830;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10443;
    D.Invoke(D.Target(12),18);
    Exit;
  B10443:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(10);
    PC := 10449;
    D.Invoke(D.Target(12),13);
    Exit;
  B10449:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10454;
    D.Invoke(D.Target(12),34);
    Exit;
  B10454:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+831;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10465;
    D.Invoke(D.Target(12),18);
    Exit;
  B10465:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(3);
    PC := 10471;
    D.Invoke(D.Target(12),13);
    Exit;
  B10471:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10476;
    D.Invoke(D.Target(12),34);
    Exit;
  B10476:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+834;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10487;
    D.Invoke(D.Target(12),18);
    Exit;
  B10487:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(10);
    PC := 10493;
    D.Invoke(D.Target(12),13);
    Exit;
  B10493:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10498;
    D.Invoke(D.Target(12),34);
    Exit;
  B10498:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+835;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10509;
    D.Invoke(D.Target(12),18);
    Exit;
  B10509:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(3);
    PC := 10515;
    D.Invoke(D.Target(12),13);
    Exit;
  B10515:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10520;
    D.Invoke(D.Target(12),34);
    Exit;
  B10520:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+839;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10531;
    D.Invoke(D.Target(12),18);
    Exit;
  B10531:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(10);
    PC := 10537;
    D.Invoke(D.Target(12),13);
    Exit;
  B10537:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10542;
    D.Invoke(D.Target(12),34);
    Exit;
  B10542:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+840;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10553;
    D.Invoke(D.Target(12),18);
    Exit;
  B10553:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(3);
    PC := 10559;
    D.Invoke(D.Target(12),13);
    Exit;
  B10559:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10564;
    D.Invoke(D.Target(12),34);
    Exit;
  B10564:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+844;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10575;
    D.Invoke(D.Target(12),18);
    Exit;
  B10575:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(10);
    PC := 10581;
    D.Invoke(D.Target(12),13);
    Exit;
  B10581:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10586;
    D.Invoke(D.Target(12),34);
    Exit;
  B10586:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+845;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10598;
    D.Invoke(D.Target(12),18);
    Exit;
  B10598:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(19);
    PC := 10605;
    D.Invoke(D.Target(12),13);
    Exit;
  B10605:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    begin D.Step(10606); goto B10606 end;
  B10606:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 10610;
    D.Invoke(D.Target(12),34);
    Exit;
  B10610:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+850;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10622;
    D.Invoke(D.Target(12),18);
    Exit;
  B10622:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B10623, B10625, B10629, B10631, B10633, B10643, B10645, B10647, B10650, B10652, B10662, B10664, B10666, B10668, B10670, B10680, B10682, B10684, B10687, B10689, B10699, B10701, B10703, B10706, B10708, B10718, B10720, B10723, B10726, B10728, B10738, B10740, B10742, B10745, B10747, B10757, B10759, B10762, B10765, B10767, B10777, B10779, B10781, B10784, B10786, B10796, B10798, B10801, B10804, B10806, B10816, B10818, B10820, B10823, B10825, B10835, B10837, B10840, B10843, B10845, B10855, B10857, B10859, B10862, B10864, B10874, B10876, B10879, B10882, B10884, B10894, B10896, B10898, B10901, B10903, B10913, B10915, B10918, B10921, B10923, B10933, B10935, B10937;
  var v1, v2: LongInt;
  begin
    case PC of
      10623: goto B10623;
      10625: goto B10625;
      10629: goto B10629;
      10631: goto B10631;
      10633: goto B10633;
      10643: goto B10643;
      10645: goto B10645;
      10647: goto B10647;
      10650: goto B10650;
      10652: goto B10652;
      10662: goto B10662;
      10664: goto B10664;
      10666: goto B10666;
      10668: goto B10668;
      10670: goto B10670;
      10680: goto B10680;
      10682: goto B10682;
      10684: goto B10684;
      10687: goto B10687;
      10689: goto B10689;
      10699: goto B10699;
      10701: goto B10701;
      10703: goto B10703;
      10706: goto B10706;
      10708: goto B10708;
      10718: goto B10718;
      10720: goto B10720;
      10723: goto B10723;
      10726: goto B10726;
      10728: goto B10728;
      10738: goto B10738;
      10740: goto B10740;
      10742: goto B10742;
      10745: goto B10745;
      10747: goto B10747;
      10757: goto B10757;
      10759: goto B10759;
      10762: goto B10762;
      10765: goto B10765;
      10767: goto B10767;
      10777: goto B10777;
      10779: goto B10779;
      10781: goto B10781;
      10784: goto B10784;
      10786: goto B10786;
      10796: goto B10796;
      10798: goto B10798;
      10801: goto B10801;
      10804: goto B10804;
      10806: goto B10806;
      10816: goto B10816;
      10818: goto B10818;
      10820: goto B10820;
      10823: goto B10823;
      10825: goto B10825;
      10835: goto B10835;
      10837: goto B10837;
      10840: goto B10840;
      10843: goto B10843;
      10845: goto B10845;
      10855: goto B10855;
      10857: goto B10857;
      10859: goto B10859;
      10862: goto B10862;
      10864: goto B10864;
      10874: goto B10874;
      10876: goto B10876;
      10879: goto B10879;
      10882: goto B10882;
      10884: goto B10884;
      10894: goto B10894;
      10896: goto B10896;
      10898: goto B10898;
      10901: goto B10901;
      10903: goto B10903;
      10913: goto B10913;
      10915: goto B10915;
      10918: goto B10918;
      10921: goto B10921;
      10923: goto B10923;
      10933: goto B10933;
      10935: goto B10935;
      10937: goto B10937;
    else D.Trap('invalid continuation') end;
  B10623:
    D.ResultWord(0);
    PC := 10625;
    D.Enter(5,D.Frame^);
    Exit;
  B10625:
    D.ResultWord(0);
    PC := 10629;
    D.Invoke(D.Target(8),13);
    Exit;
  B10629:
    D.ResultWord(1);
    PC := 10631;
    D.Enter(5,D.Frame^);
    Exit;
  B10631:
    D.ResultWord(1);
    PC := 10633;
    D.Enter(4,D.Frame^);
    Exit;
  B10633:
    v1 := D.Pool()+856;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10643;
    D.Invoke(D.Target(8),5);
    Exit;
  B10643:
    D.ResultWord(0);
    PC := 10645;
    D.Enter(4,D.Frame^);
    Exit;
  B10645:
    D.ResultWord(3);
    PC := 10647;
    D.Enter(5,D.Frame^);
    Exit;
  B10647:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 10650;
    D.Enter(4,D.Frame^);
    Exit;
  B10650:
    D.ResultWord(1);
    PC := 10652;
    D.Enter(6,D.Frame^);
    Exit;
  B10652:
    v1 := D.Pool()+857;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10662;
    D.Invoke(D.Target(8),5);
    Exit;
  B10662:
    D.ResultWord(0);
    PC := 10664;
    D.Enter(6,D.Frame^);
    Exit;
  B10664:
    D.ResultWord(0);
    PC := 10666;
    D.Enter(4,D.Frame^);
    Exit;
  B10666:
    D.ResultWord(10);
    PC := 10668;
    D.Enter(5,D.Frame^);
    Exit;
  B10668:
    D.ResultWord(1);
    PC := 10670;
    D.Enter(4,D.Frame^);
    Exit;
  B10670:
    v1 := D.Pool()+859;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10680;
    D.Invoke(D.Target(8),5);
    Exit;
  B10680:
    D.ResultWord(0);
    PC := 10682;
    D.Enter(4,D.Frame^);
    Exit;
  B10682:
    D.ResultWord(12);
    PC := 10684;
    D.Enter(5,D.Frame^);
    Exit;
  B10684:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 10687;
    D.Enter(4,D.Frame^);
    Exit;
  B10687:
    D.ResultWord(1);
    PC := 10689;
    D.Enter(6,D.Frame^);
    Exit;
  B10689:
    v1 := D.Pool()+860;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10699;
    D.Invoke(D.Target(8),5);
    Exit;
  B10699:
    D.ResultWord(0);
    PC := 10701;
    D.Enter(6,D.Frame^);
    Exit;
  B10701:
    D.ResultWord(0);
    PC := 10703;
    D.Enter(4,D.Frame^);
    Exit;
  B10703:
    D.ResultWord(21);
    PC := 10706;
    D.Enter(5,D.Frame^);
    Exit;
  B10706:
    D.ResultWord(1);
    PC := 10708;
    D.Enter(4,D.Frame^);
    Exit;
  B10708:
    v1 := D.Pool()+863;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10718;
    D.Invoke(D.Target(8),5);
    Exit;
  B10718:
    D.ResultWord(0);
    PC := 10720;
    D.Enter(4,D.Frame^);
    Exit;
  B10720:
    D.ResultWord(23);
    PC := 10723;
    D.Enter(5,D.Frame^);
    Exit;
  B10723:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 10726;
    D.Enter(4,D.Frame^);
    Exit;
  B10726:
    D.ResultWord(1);
    PC := 10728;
    D.Enter(6,D.Frame^);
    Exit;
  B10728:
    v1 := D.Pool()+864;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10738;
    D.Invoke(D.Target(8),5);
    Exit;
  B10738:
    D.ResultWord(0);
    PC := 10740;
    D.Enter(6,D.Frame^);
    Exit;
  B10740:
    D.ResultWord(0);
    PC := 10742;
    D.Enter(4,D.Frame^);
    Exit;
  B10742:
    D.ResultWord(33);
    PC := 10745;
    D.Enter(5,D.Frame^);
    Exit;
  B10745:
    D.ResultWord(1);
    PC := 10747;
    D.Enter(4,D.Frame^);
    Exit;
  B10747:
    v1 := D.Pool()+867;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10757;
    D.Invoke(D.Target(8),5);
    Exit;
  B10757:
    D.ResultWord(0);
    PC := 10759;
    D.Enter(4,D.Frame^);
    Exit;
  B10759:
    D.ResultWord(35);
    PC := 10762;
    D.Enter(5,D.Frame^);
    Exit;
  B10762:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 10765;
    D.Enter(4,D.Frame^);
    Exit;
  B10765:
    D.ResultWord(1);
    PC := 10767;
    D.Enter(6,D.Frame^);
    Exit;
  B10767:
    v1 := D.Pool()+868;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10777;
    D.Invoke(D.Target(8),5);
    Exit;
  B10777:
    D.ResultWord(0);
    PC := 10779;
    D.Enter(6,D.Frame^);
    Exit;
  B10779:
    D.ResultWord(0);
    PC := 10781;
    D.Enter(4,D.Frame^);
    Exit;
  B10781:
    D.ResultWord(42);
    PC := 10784;
    D.Enter(5,D.Frame^);
    Exit;
  B10784:
    D.ResultWord(1);
    PC := 10786;
    D.Enter(4,D.Frame^);
    Exit;
  B10786:
    v1 := D.Pool()+870;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10796;
    D.Invoke(D.Target(8),5);
    Exit;
  B10796:
    D.ResultWord(0);
    PC := 10798;
    D.Enter(4,D.Frame^);
    Exit;
  B10798:
    D.ResultWord(44);
    PC := 10801;
    D.Enter(5,D.Frame^);
    Exit;
  B10801:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 10804;
    D.Enter(4,D.Frame^);
    Exit;
  B10804:
    D.ResultWord(1);
    PC := 10806;
    D.Enter(6,D.Frame^);
    Exit;
  B10806:
    v1 := D.Pool()+871;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10816;
    D.Invoke(D.Target(8),5);
    Exit;
  B10816:
    D.ResultWord(0);
    PC := 10818;
    D.Enter(6,D.Frame^);
    Exit;
  B10818:
    D.ResultWord(0);
    PC := 10820;
    D.Enter(4,D.Frame^);
    Exit;
  B10820:
    D.ResultWord(53);
    PC := 10823;
    D.Enter(5,D.Frame^);
    Exit;
  B10823:
    D.ResultWord(1);
    PC := 10825;
    D.Enter(4,D.Frame^);
    Exit;
  B10825:
    v1 := D.Pool()+874;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10835;
    D.Invoke(D.Target(8),5);
    Exit;
  B10835:
    D.ResultWord(0);
    PC := 10837;
    D.Enter(4,D.Frame^);
    Exit;
  B10837:
    D.ResultWord(55);
    PC := 10840;
    D.Enter(5,D.Frame^);
    Exit;
  B10840:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 10843;
    D.Enter(4,D.Frame^);
    Exit;
  B10843:
    D.ResultWord(1);
    PC := 10845;
    D.Enter(6,D.Frame^);
    Exit;
  B10845:
    v1 := D.Pool()+875;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10855;
    D.Invoke(D.Target(8),5);
    Exit;
  B10855:
    D.ResultWord(0);
    PC := 10857;
    D.Enter(6,D.Frame^);
    Exit;
  B10857:
    D.ResultWord(0);
    PC := 10859;
    D.Enter(4,D.Frame^);
    Exit;
  B10859:
    D.ResultWord(63);
    PC := 10862;
    D.Enter(5,D.Frame^);
    Exit;
  B10862:
    D.ResultWord(1);
    PC := 10864;
    D.Enter(4,D.Frame^);
    Exit;
  B10864:
    v1 := D.Pool()+877;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10874;
    D.Invoke(D.Target(8),5);
    Exit;
  B10874:
    D.ResultWord(0);
    PC := 10876;
    D.Enter(4,D.Frame^);
    Exit;
  B10876:
    D.ResultWord(65);
    PC := 10879;
    D.Enter(5,D.Frame^);
    Exit;
  B10879:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 10882;
    D.Enter(4,D.Frame^);
    Exit;
  B10882:
    D.ResultWord(1);
    PC := 10884;
    D.Enter(6,D.Frame^);
    Exit;
  B10884:
    v1 := D.Pool()+878;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10894;
    D.Invoke(D.Target(8),5);
    Exit;
  B10894:
    D.ResultWord(0);
    PC := 10896;
    D.Enter(6,D.Frame^);
    Exit;
  B10896:
    D.ResultWord(0);
    PC := 10898;
    D.Enter(4,D.Frame^);
    Exit;
  B10898:
    D.ResultWord(71);
    PC := 10901;
    D.Enter(5,D.Frame^);
    Exit;
  B10901:
    D.ResultWord(1);
    PC := 10903;
    D.Enter(4,D.Frame^);
    Exit;
  B10903:
    v1 := D.Pool()+880;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10913;
    D.Invoke(D.Target(8),5);
    Exit;
  B10913:
    D.ResultWord(0);
    PC := 10915;
    D.Enter(4,D.Frame^);
    Exit;
  B10915:
    D.ResultWord(74);
    PC := 10918;
    D.Enter(5,D.Frame^);
    Exit;
  B10918:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 10921;
    D.Enter(4,D.Frame^);
    Exit;
  B10921:
    D.ResultWord(1);
    PC := 10923;
    D.Enter(6,D.Frame^);
    Exit;
  B10923:
    v1 := D.Pool()+881;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10933;
    D.Invoke(D.Target(8),5);
    Exit;
  B10933:
    D.ResultWord(0);
    PC := 10935;
    D.Enter(6,D.Frame^);
    Exit;
  B10935:
    D.ResultWord(0);
    PC := 10937;
    D.Enter(4,D.Frame^);
    Exit;
  B10937:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B10938, B10956, B10960, B10972, B10976, B10996, B11000, B11008, B11016, B11025, B11034, B11035, B11041, B11047, B11049, B11051, B11062, B11063, B11068, B11070, B11075, B11077, B11088, B11089, B11094;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      10938: goto B10938;
      10956: goto B10956;
      10960: goto B10960;
      10972: goto B10972;
      10976: goto B10976;
      10996: goto B10996;
      11000: goto B11000;
      11008: goto B11008;
      11016: goto B11016;
      11025: goto B11025;
      11034: goto B11034;
      11035: goto B11035;
      11041: goto B11041;
      11047: goto B11047;
      11049: goto B11049;
      11051: goto B11051;
      11062: goto B11062;
      11063: goto B11063;
      11068: goto B11068;
      11070: goto B11070;
      11075: goto B11075;
      11077: goto B11077;
      11088: goto B11088;
      11089: goto B11089;
      11094: goto B11094;
    else D.Trap('invalid continuation') end;
  B10938:
    v1 := D.Pool()+883;
    D.Words[D.Global(34)] := v1;
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 10956;
    D.Invoke(D.Target(8),8);
    Exit;
  B10956:
    D.ResultWord(0);
    PC := 10960;
    D.Invoke(D.Target(8),12);
    Exit;
  B10960:
    v1 := -(1);
    D.Words[D.Global(31)] := v1;
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Global(13)] := v2;
    D.ResultWord(0);
    PC := 10972;
    D.Invoke(D.Target(8),43);
    Exit;
  B10972:
    D.ResultWord(0);
    PC := 10976;
    D.Invoke(D.Target(8),27);
    Exit;
  B10976:
    v1 := D.ExternalWord(D.Target(8),5);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.ExternalWord(D.Target(8),5);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Int64(v6) - (2));
    v8 := Ord((v7>=0) and (v7<=6));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(11034); goto B11034 end else begin D.Step(10996); goto B10996 end;
  B10996:
    v1 := D.Words[D.Global(34)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B11000:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(10)] := 0;
    begin D.Step(11041); goto B11041 end;
  B11008:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(10)] := 1;
    begin D.Step(11041); goto B11041 end;
  B11016:
    v1 := -(1);
    D.Words[D.Global(6)] := v1;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(10)] := 1;
    begin D.Step(11041); goto B11041 end;
  B11025:
    v1 := -(1);
    D.Words[D.Global(6)] := v1;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(10)] := 3;
    begin D.Step(11041); goto B11041 end;
  B11034:
    v1 := D.Argument();
    begin D.Step(11035); goto B11035 end;
  B11035:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(10)] := 0;
    begin D.Step(11041); goto B11041 end;
  B11041:
    D.Words[D.Global(12)] := 1;
    D.Words[D.Global(9)] := 0;
    PC := 11047;
    D.Enter(84,D.Frame^);
    Exit;
  B11047:
    PC := 11049;
    D.Enter(85,D.Frame^);
    Exit;
  B11049:
    PC := 11051;
    D.Enter(21,D.Frame^);
    Exit;
  B11051:
    v1 := D.Words[D.Global(33)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(33)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 11062;
    D.Invoke(D.Target(3),69);
    Exit;
  B11062:
    PC := 11063;
    D.Enter(8,D.Frame^);
    Exit;
  B11063:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 11068;
    D.Invoke(D.Target(3),3);
    Exit;
  B11068:
    PC := 11070;
    D.Enter(61,D.Frame^);
    Exit;
  B11070:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 11075;
    D.Invoke(D.Target(3),3);
    Exit;
  B11075:
    PC := 11077;
    D.Enter(21,D.Frame^);
    Exit;
  B11077:
    v1 := D.Words[D.Global(33)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(33)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 11088;
    D.Invoke(D.Target(3),69);
    Exit;
  B11088:
    PC := 11089;
    D.Enter(8,D.Frame^);
    Exit;
  B11089:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 11094;
    D.Invoke(D.Target(3),3);
    Exit;
  B11094:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    344..385: Routine1;
    386..447: Routine2;
    448..688: Routine3;
    694..731: Routine4;
    732..744: Routine5;
    745..750: Routine6;
    751..768: Routine7;
    769..804: Routine8;
    805..972: Routine10;
    973..985: Routine9;
    986..1123: Routine11;
    1124..1186: Routine12;
    1187..1211: Routine13;
    1212..1660: Routine14;
    1661..1684: Routine15;
    1685..1708: Routine16;
    1709..1741: Routine17;
    1742..1786: Routine18;
    1787..1820: Routine19;
    1821..1866: Routine20;
    1867..1953: Routine21;
    1954..1954: Routine23;
    1964..1964: Routine24;
    1987..2352: Routine22;
    2353..2353: Routine26;
    2359..2614: Routine25;
    2615..2670: Routine27;
    2676..2760: Routine28;
    2800..2825: Routine29;
    2826..2901: Routine30;
    2903..2933: Routine31;
    2938..2959: Routine32;
    2960..3019: Routine33;
    3022..3288: Routine34;
    3327..3425: Routine35;
    3436..3557: Routine36;
    3665..3796: Routine37;
    3797..3865: Routine38;
    3866..3965: Routine39;
    3967..4057: Routine40;
    4064..4213: Routine41;
    4214..4247: Routine42;
    4248..4281: Routine43;
    4282..4581: Routine44;
    4582..4697: Routine46;
    4698..5231: Routine45;
    5232..5329: Routine48;
    5338..6151: Routine47;
    6163..6179: Routine47_1;
    6180..6314: Routine49;
    6317..6474: Routine50;
    6475..6499: Routine52;
    6500..6951: Routine51;
    6953..7015: Routine53;
    7016..7050: Routine54;
    7051..7378: Routine55;
    7380..7500: Routine56;
    7503..7552: Routine57;
    7553..7724: Routine58;
    7725..7744: Routine59;
    7745..7884: Routine60;
    7885..8002: Routine62;
    8003..8131: Routine63;
    8132..8238: Routine64;
    8239..8364: Routine65;
    8365..8466: Routine66;
    8467..8559: Routine67;
    8560..8807: Routine68;
    8808..8845: Routine69;
    8846..8940: Routine70;
    8941..9059: Routine71;
    9060..9164: Routine72;
    9165..9228: Routine73;
    9229..9262: Routine74;
    9263..9314: Routine75;
    9315..9361: Routine76;
    9362..9439: Routine77;
    9440..9502: Routine78;
    9503..9658: Routine79;
    9659..9792: Routine80;
    9793..9854: Routine81;
    9855..9882: Routine82;
    9883..9908: Routine83;
    9909..10110: Routine61;
    10113..10622: Routine84;
    10623..10937: Routine85;
    10938..11094: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

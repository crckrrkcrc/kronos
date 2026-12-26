unit ExAot336_msex;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from msex/msex.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init336(var Image: TCodeModule);
procedure Run336(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init336(var Image: TCodeModule);
  const DataBytes: array[0..3939] of Byte = (
    109,115,101,120,0,0,0,0,37,37,115,92,110,0,0,0,37,37,124,52,56,46,52,56,115,0,0,0,37,124,52,56,
    46,52,56,115,0,0,0,0,37,124,52,56,46,52,56,115,0,0,0,0,37,115,0,0,37,115,0,0,199,2,0,0,
    204,2,0,0,209,2,0,0,0,0,0,0,37,115,32,32,0,0,0,0,47,0,0,0,37,45,42,46,42,115,0,0,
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
    119,0,0,0,0,0,0,0,114,0,0,0,111,112,101,110,32,34,37,115,34,0,0,0,83,117,99,104,32,102,105,108,
    101,32,97,108,114,101,97,100,121,32,101,120,105,115,116,0,91,79,118,101,114,119,114,105,116,101,93,0,91,83,107,105,
    112,93,0,0,0,0,0,0,110,111,32,102,114,101,101,32,101,110,116,114,121,32,102,111,114,32,34,37,115,34,0,0,
    110,111,32,115,112,97,99,101,32,102,111,114,32,34,37,115,34,0,0,0,110,111,32,115,112,97,99,101,32,102,111,114,
    32,34,37,115,34,0,0,0,32,37,51,100,0,0,0,0,32,37,51,100,44,37,48,51,100,0,0,0,32,37,100,44,
    37,48,51,100,44,37,48,51,100,0,0,0,37,115,32,98,121,116,101,115,32,105,110,32,37,100,32,102,105,108,101,115,
    0,0,0,0,37,115,32,98,121,116,101,115,32,102,114,101,101,0,0,0,110,111,32,118,111,108,117,109,101,0,0,0,
    37,45,51,50,46,51,50,115,0,0,0,0,67,111,112,121,32,37,100,32,115,101,108,101,99,116,101,100,32,102,105,108,
    101,115,63,0,40,116,101,120,116,41,0,0,91,89,101,115,93,0,0,0,91,78,111,93,0,0,0,0,40,98,105,110,
    41,0,0,0,91,89,101,115,93,0,0,0,91,78,111,93,0,0,0,0,77,83,47,68,79,83,0,0,69,120,99,101,
    108,115,105,111,114,0,0,0,67,111,112,121,32,37,115,32,102,105,108,101,32,34,37,115,34,32,116,111,32,40,116,101,
    120,116,41,0,67,111,112,121,32,37,115,32,102,105,108,101,32,34,37,115,34,32,116,111,32,40,98,105,110,41,0,0,
    91,89,101,115,93,0,0,0,91,78,111,93,0,0,0,0,99,97,110,96,116,32,108,111,111,107,117,112,32,34,37,115,
    34,0,0,0,99,97,110,96,116,32,114,101,109,111,118,101,32,34,37,115,34,0,0,0,82,101,109,111,118,101,32,37,
    100,32,115,101,108,101,99,116,101,100,32,102,105,108,101,115,63,32,0,0,0,0,0,0,91,89,101,115,93,0,0,0,
    91,78,111,93,0,0,0,0,82,101,109,111,118,101,32,102,105,108,101,32,34,37,115,34,63,32,0,0,0,0,0,0,
    91,89,101,115,93,0,0,0,91,78,111,93,0,0,0,0,0,0,0,0,47,0,0,0,37,45,42,46,42,115,0,0,
    73,32,119,111,110,100,101,114,32,89,111,117,32,114,101,97,108,121,32,40,33,41,32,119,97,110,116,32,116,111,32,81,
    85,73,84,0,116,104,105,115,32,98,101,97,117,116,105,102,117,108,108,32,97,110,100,32,112,111,119,101,114,102,117,108,
    108,32,116,111,111,108,33,0,91,89,101,115,93,0,0,0,91,83,111,114,114,121,93,0,91,78,101,118,101,114,93,0,
    46,46,0,0,0,0,0,0,114,119,120,0,0,0,0,0,37,115,0,0,32,37,45,51,50,115,0,0,32,32,0,0,
    32,37,45,51,50,115,0,0,0,0,0,0,32,0,0,0,207,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,
    203,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,
    94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,207,37,0,0,94,37,0,0,
    94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,
    94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,199,37,0,0,94,37,0,0,94,37,0,0,
    190,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,
    94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,
    94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,
    94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,184,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,
    94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,
    94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,
    94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,
    94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,184,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,
    94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,
    94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,
    94,37,0,0,94,37,0,0,94,37,0,0,223,37,0,0,219,37,0,0,1,38,0,0,253,37,0,0,227,37,0,0,
    238,37,0,0,211,37,0,0,215,37,0,0,94,37,0,0,249,37,0,0,94,37,0,0,94,37,0,0,94,37,0,0,
    94,37,0,0,94,37,0,0,94,37,0,0,156,37,0,0,166,37,0,0,94,37,0,0,170,37,0,0,175,37,0,0,
    94,37,0,0,94,37,0,0,180,37,0,0,94,37,0,0,5,38,0,0,94,37,0,0,94,37,0,0,94,37,0,0,
    94,37,0,0,94,37,0,0,203,37,0,0,77,83,47,68,79,83,0,0,69,120,99,101,108,115,105,111,114,0,0,0,
    77,83,47,68,79,83,32,60,45,32,101,120,99,104,97,110,103,101,32,45,62,32,69,120,99,101,108,115,105,111,114,0,
    73,110,115,0,115,101,108,101,99,116,47,100,101,115,101,108,101,99,116,0,32,42,32,0,115,101,108,101,99,116,32,97,
    108,108,0,0,32,45,32,0,100,101,115,101,108,101,99,116,32,97,108,108,0,0,0,0,84,65,66,0,99,104,97,110,
    103,101,32,112,97,110,101,108,0,0,0,0,32,73,32,0,105,110,105,116,105,97,108,105,122,101,32,118,111,108,117,109,
    101,0,0,0,104,97,99,107,101,100,32,98,121,32,76,101,111,32,49,49,45,65,112,114,45,57,49,0,70,49,0,0,
    32,72,101,108,112,32,0,0,70,50,0,0,32,72,105,100,100,101,110,32,0,0,0,0,70,52,0,0,32,67,111,112,
    121,84,120,116,32,0,0,0,70,53,0,0,32,67,111,112,121,32,0,0,70,54,0,0,32,82,101,110,97,109,101,32,
    0,0,0,0,70,55,0,0,32,77,107,100,105,114,32,0,70,56,0,0,32,68,101,108,32,0,0,0,70,49,48,0,
    32,81,117,105,116,32,0,0,125,41,0,0,133,41,0,0,141,41,0,0,160,41,0,0,160,41,0,0,160,41,0,0,
    150,41,0,0,74,41,0,0,88,1,0,0,129,1,0,0,191,1,0,0,181,2,0,0,219,2,0,0,231,2,0,0,
    237,2,0,0,255,2,0,0,203,3,0,0,35,3,0,0,216,3,0,0,98,4,0,0,160,4,0,0,184,4,0,0,
    115,6,0,0,139,6,0,0,163,6,0,0,196,6,0,0,241,6,0,0,19,7,0,0,65,7,0,0,184,7,0,0,
    151,7,0,0,161,7,0,0,44,9,0,0,38,9,0,0,44,10,0,0,105,10,0,0,229,10,0,0,255,10,0,0,
    76,11,0,0,111,11,0,0,133,11,0,0,195,11,0,0,244,12,0,0,97,13,0,0,70,14,0,0,202,14,0,0,
    15,15,0,0,116,15,0,0,213,15,0,0,107,16,0,0,141,16,0,0,175,16,0,0,43,18,0,0,183,17,0,0,
    131,20,0,0,25,20,0,0,191,23,0,0,72,24,0,0,252,24,0,0,227,24,0,0,173,26,0,0,236,26,0,0,
    15,27,0,0,68,28,0,0,191,28,0,0,241,28,0,0,154,29,0,0,174,29,0,0,80,37,0,0,58,30,0,0,
    151,30,0,0,0,31,0,0,87,31,0,0,191,31,0,0,19,32,0,0,95,32,0,0,64,33,0,0,100,33,0,0,
    192,33,0,0,52,34,0,0,157,34,0,0,218,34,0,0,250,34,0,0,45,35,0,0,83,35,0,0,146,35,0,0,
    209,35,0,0,95,36,0,0,222,36,0,0,28,37,0,0,55,37,0,0,17,38,0,0,15,40,0,0,33,0,0,0,
    14,0,0,0,30,0,0,0,0,32,0,0,29,0,0,0,1,16,0,0,5,0,0,0,9,0,0,0,4,0,0,0,
    9,0,0,0);

  begin with Image do begin
    Name := 'msex'; Path := Name+'.pas';
    Pool := 889; Procs := 86; Code := Procs;
    Multi := 5; Extra := 12321;
    Globals := 48; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 337;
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

procedure Run336(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B344, B348, B358, B362, B369, B380, B384;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      344: goto B344;
      348: goto B348;
      358: goto B358;
      362: goto B362;
      369: goto B369;
      380: goto B380;
      384: goto B384;
    else D.Trap('invalid continuation') end;
  B344:
    D.SaveValues();
    PC := 348;
    D.Invoke(D.Target(8),41);
    Exit;
  B348:
    v1 := D.ExternalWord(D.Target(8),5);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 358;
    D.Invoke(D.Target(8),8);
    Exit;
  B358:
    D.ResultWord(0);
    PC := 362;
    D.Invoke(D.Target(8),12);
    Exit;
  B362:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 369;
    D.Invoke(D.Target(8),5);
    Exit;
  B369:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 380;
    D.Invoke(D.Target(8),7);
    Exit;
  B380:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B384:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B385, B391, B397, B405, B408, B414, B427, B429, B433, B437, B442, B446;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      385: goto B385;
      391: goto B391;
      397: goto B397;
      405: goto B405;
      408: goto B408;
      414: goto B414;
      427: goto B427;
      429: goto B429;
      433: goto B433;
      437: goto B437;
      442: goto B442;
      446: goto B446;
    else D.Trap('invalid continuation') end;
  B385:
    D.SaveValues();
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 391;
    D.Invoke(D.Target(12),25);
    Exit;
  B391:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(5);
    PC := 397;
    D.Invoke(D.Target(12),13);
    Exit;
  B397:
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
    PC := 405;
    D.Invoke(D.Target(12),18);
    Exit;
  B405:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(429); goto B429 end else begin D.Step(408); goto B408 end;
  B408:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 414;
    D.Invoke(D.Target(12),13);
    Exit;
  B414:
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
    PC := 427;
    D.Invoke(D.Target(12),19);
    Exit;
  B427:
    D.Release(1);
    begin D.Step(429); goto B429 end;
  B429:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 433;
    D.Invoke(D.Target(12),9);
    Exit;
  B433:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 437;
    D.Invoke(D.Target(12),3);
    Exit;
  B437:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 442;
    D.Invoke(D.Target(9),1);
    Exit;
  B442:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 446;
    D.Invoke(D.Target(12),4);
    Exit;
  B446:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B447, B455, B460, B466, B484, B491, B497, B515, B522, B528, B551, B555, B562, B568, B585, B592, B598, B615, B622, B627, B639, B643, B645, B657, B661, B663, B668, B672, B675, B681, B685, B687;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      447: goto B447;
      455: goto B455;
      460: goto B460;
      466: goto B466;
      484: goto B484;
      491: goto B491;
      497: goto B497;
      515: goto B515;
      522: goto B522;
      528: goto B528;
      551: goto B551;
      555: goto B555;
      562: goto B562;
      568: goto B568;
      585: goto B585;
      592: goto B592;
      598: goto B598;
      615: goto B615;
      622: goto B622;
      627: goto B627;
      639: goto B639;
      643: goto B643;
      645: goto B645;
      657: goto B657;
      661: goto B661;
      663: goto B663;
      668: goto B668;
      672: goto B672;
      675: goto B675;
      681: goto B681;
      685: goto B685;
      687: goto B687;
    else D.Trap('invalid continuation') end;
  B447:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 455;
    D.Invoke(D.Target(12),25);
    Exit;
  B455:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 460;
    D.Invoke(D.Target(12),34);
    Exit;
  B460:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 466;
    D.Invoke(D.Target(12),13);
    Exit;
  B466:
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
    PC := 484;
    D.Invoke(D.Target(12),18);
    Exit;
  B484:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 491;
    D.Invoke(D.Target(12),34);
    Exit;
  B491:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 497;
    D.Invoke(D.Target(12),13);
    Exit;
  B497:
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
    PC := 515;
    D.Invoke(D.Target(12),18);
    Exit;
  B515:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 522;
    D.Invoke(D.Target(6),1);
    Exit;
  B522:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 528;
    D.Invoke(D.Target(6),1);
    Exit;
  B528:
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
    PC := 551;
    D.Invoke(D.Target(12),9);
    Exit;
  B551:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 555;
    D.Invoke(D.Target(12),3);
    Exit;
  B555:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(1) - (v2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 562;
    D.Invoke(D.Target(12),32);
    Exit;
  B562:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 568;
    D.Invoke(D.Target(12),13);
    Exit;
  B568:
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
    PC := 585;
    D.Invoke(D.Target(12),18);
    Exit;
  B585:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 592;
    D.Invoke(D.Target(12),32);
    Exit;
  B592:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 598;
    D.Invoke(D.Target(12),13);
    Exit;
  B598:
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
    PC := 615;
    D.Invoke(D.Target(12),18);
    Exit;
  B615:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 622;
    D.Invoke(D.Target(12),32);
    Exit;
  B622:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 627;
    D.Invoke(D.Target(9),1);
    Exit;
  B627:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and not (32);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (1<0) or (1>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,1)];
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(645); goto B645 end else begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 643;
    D.Invoke(D.Target(12),4);
    Exit;
  B643:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B645:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and not (32);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,1)];
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(663); goto B663 end else begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 661;
    D.Invoke(D.Target(12),4);
    Exit;
  B661:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B663:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(675); goto B675 end else begin D.Step(668); goto B668 end;
  B668:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 672;
    D.Invoke(D.Target(12),4);
    Exit;
  B672:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B675:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(687); goto B687 end else begin D.Step(681); goto B681 end;
  B681:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 685;
    D.Invoke(D.Target(12),4);
    Exit;
  B685:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B687:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(1) - (v1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(555); goto B555 end;
  end;
  procedure Routine4;
  label B693, B708, B711, B715, B716, B720, B721, B725, B726, B730;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      693: goto B693;
      708: goto B708;
      711: goto B711;
      715: goto B715;
      716: goto B716;
      720: goto B720;
      721: goto B721;
      725: goto B725;
      726: goto B726;
      730: goto B730;
    else D.Trap('invalid continuation') end;
  B693:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+15;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := Ord((v4>=0) and (v4<=2));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(726); goto B726 end else begin D.Step(708); goto B708 end;
  B708:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B711:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 715;
    D.Invoke(D.Target(8),37);
    Exit;
  B715:
    D.ReturnFrame();
    Exit;
  B716:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 720;
    D.Invoke(D.Target(8),37);
    Exit;
  B720:
    D.ReturnFrame();
    Exit;
  B721:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 725;
    D.Invoke(D.Target(8),37);
    Exit;
  B725:
    D.ReturnFrame();
    Exit;
  B726:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B730:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B731, B742;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      731: goto B731;
      742: goto B742;
    else D.Trap('invalid continuation') end;
  B731:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(8),5);
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 742;
    D.Invoke(D.Target(8),8);
    Exit;
  B742:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B743, B748;
  var v1, v2: LongInt;
  begin
    case PC of
      743: goto B743;
      748: goto B748;
    else D.Trap('invalid continuation') end;
  B743:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 748;
    D.Invoke(D.Target(8),28);
    Exit;
  B748:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B749, B755, B766;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      749: goto B749;
      755: goto B755;
      766: goto B766;
    else D.Trap('invalid continuation') end;
  B749:
    v1 := D.ExternalWord(D.Target(12),9);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(766); goto B766 end else begin D.Step(755); goto B755 end;
  B755:
    v1 := D.ExternalWord(D.Target(12),10);
    v2 := D.Pool()+18;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 766;
    D.Enter(1,D.Frame^);
    Exit;
  B766:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B767, B775, B796, B802;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      767: goto B767;
      775: goto B775;
      796: goto B796;
      802: goto B802;
    else D.Trap('invalid continuation') end;
  B767:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(802); goto B802 end else begin D.Step(775); goto B775 end;
  B775:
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
    PC := 796;
    D.Enter(2,D.Frame^);
    Exit;
  B796:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B802:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B803, B830, B844, B851, B855, B859, B865, B879, B886, B890, B894, B900, B905, B945, B950, B955, B960, B965, B970;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      803: goto B803;
      830: goto B830;
      844: goto B844;
      851: goto B851;
      855: goto B855;
      859: goto B859;
      865: goto B865;
      879: goto B879;
      886: goto B886;
      890: goto B890;
      894: goto B894;
      900: goto B900;
      905: goto B905;
      945: goto B945;
      950: goto B950;
      955: goto B955;
      960: goto B960;
      965: goto B965;
      970: goto B970;
    else D.Trap('invalid continuation') end;
  B803:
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
    begin D.Step(830); goto B830 end;
  B830:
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
    if v10<>0 then begin D.ResultWord(1); begin D.Step(855); goto B855 end end else begin D.Step(844); goto B844 end;
  B844:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(855); goto B855 end end else begin D.Step(851); goto B851 end;
  B851:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 < v4);
    D.ResultWord(v5);
    begin D.Step(855); goto B855 end;
  B855:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(865); goto B865 end else begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(830); goto B830 end;
  B865:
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
    if v11<>0 then begin D.ResultWord(1); begin D.Step(890); goto B890 end end else begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(890); goto B890 end end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 < v4);
    D.ResultWord(v5);
    begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(900); goto B900 end else begin D.Step(894); goto B894 end;
  B894:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(865); goto B865 end;
  B900:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(945); goto B945 end else begin D.Step(905); goto B905 end;
  B905:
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
    begin D.Step(945); goto B945 end;
  B945:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(830); goto B830 end else begin D.Step(950); goto B950 end;
  B950:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(960); goto B960 end else begin D.Step(955); goto B955 end;
  B955:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 960;
    D.Enter(10,v3);
    Exit;
  B960:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(970); goto B970 end else begin D.Step(965); goto B965 end;
  B965:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 970;
    D.Enter(10,v3);
    Exit;
  B970:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B971, B978, B979, B983;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      971: goto B971;
      978: goto B978;
      979: goto B979;
      983: goto B983;
    else D.Trap('invalid continuation') end;
  B971:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(979); goto B979 end else begin D.Step(978); goto B978 end;
  B978:
    D.ReturnFrame();
    Exit;
  B979:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 983;
    D.Enter(10,D.Frame^);
    Exit;
  B983:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B984, B997, B998, B1000, B1011, B1013, B1016, B1022, B1025, B1027, B1033, B1045, B1081, B1090, B1097, B1102, B1112, B1118, B1119, B1121;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      984: goto B984;
      997: goto B997;
      998: goto B998;
      1000: goto B1000;
      1011: goto B1011;
      1013: goto B1013;
      1016: goto B1016;
      1022: goto B1022;
      1025: goto B1025;
      1027: goto B1027;
      1033: goto B1033;
      1045: goto B1045;
      1081: goto B1081;
      1090: goto B1090;
      1097: goto B1097;
      1102: goto B1102;
      1112: goto B1112;
      1118: goto B1118;
      1119: goto B1119;
      1121: goto B1121;
    else D.Trap('invalid continuation') end;
  B984:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.ExternalWord(D.Target(3),3);
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 997;
    D.Invoke(D.Target(3),64);
    Exit;
  B997:
    PC := 998;
    D.Enter(8,D.Frame^);
    Exit;
  B998:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1000); goto B1000 end;
  B1000:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 1011;
    D.Invoke(D.Target(3),65);
    Exit;
  B1011:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1102); goto B1102 end else begin D.Step(1013); goto B1013 end;
  B1013:
    v1 := D.Words[D.Global(9)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1025); goto B1025 end end else begin D.Step(1016); goto B1016 end;
  B1016:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (2);
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1025); goto B1025 end end else begin D.Step(1022); goto B1022 end;
  B1022:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (1);
    D.ResultWord(v2);
    begin D.Step(1025); goto B1025 end;
  B1025:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1000); goto B1000 end else begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(1045); goto B1045 end else begin D.Step(1033); goto B1033 end;
  B1033:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(52);
    PC := 1045;
    D.Invoke(D.Target(2),3);
    Exit;
  B1045:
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
    if v25=0 then begin D.Step(1090); goto B1090 end else begin D.Step(1081); goto B1081 end;
  B1081:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*13);
    D.Words[D.Check(Int64(v5)+8)] := 1;
    begin D.Step(1097); goto B1097 end;
  B1090:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(v2)*13);
    D.Words[D.Check(Int64(v5)+8)] := 0;
    begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1000); goto B1000 end;
  B1102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(52);
    PC := 1112;
    D.Invoke(D.Target(2),3);
    Exit;
  B1112:
    v1 := D.ExternalWord(D.Target(3),3);
    D.ResultWord(v1);
    PC := 1118;
    D.Invoke(D.Target(3),67);
    Exit;
  B1118:
    PC := 1119;
    D.Enter(8,D.Frame^);
    Exit;
  B1119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1121;
    D.Enter(9,D.Frame^);
    Exit;
  B1121:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1122, B1131, B1135, B1137, B1138, B1146, B1156, B1162, B1163, B1169, B1170, B1183;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1122: goto B1122;
      1131: goto B1131;
      1135: goto B1135;
      1137: goto B1137;
      1138: goto B1138;
      1146: goto B1146;
      1156: goto B1156;
      1162: goto B1162;
      1163: goto B1163;
      1169: goto B1169;
      1170: goto B1170;
      1183: goto B1183;
    else D.Trap('invalid continuation') end;
  B1122:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1135); goto B1135 end end else begin D.Step(1131); goto B1131 end;
  B1131:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(1135); goto B1135 end;
  B1135:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1138); goto B1138 end else begin D.Step(1137); goto B1137 end;
  B1137:
    D.ReturnFrame();
    Exit;
  B1138:
    v1 := D.ExternalWord(D.Target(8),5);
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1170); goto B1170 end else begin D.Step(1146); goto B1146 end;
  B1146:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    v7 := D.Words[D.Check(Int64(v6)+12)];
    if v7=0 then begin D.Step(1163); goto B1163 end else begin D.Step(1156); goto B1156 end;
  B1156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1162;
    D.Invoke(D.Target(12),34);
    Exit;
  B1162:
    D.ReturnFrame();
    Exit;
  B1163:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1169;
    D.Invoke(D.Target(12),34);
    Exit;
  B1169:
    D.ReturnFrame();
    Exit;
  B1170:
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
    PC := 1183;
    D.Invoke(D.Target(12),33);
    Exit;
  B1183:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1184, B1194, B1200, B1201, B1207;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1184: goto B1184;
      1194: goto B1194;
      1200: goto B1200;
      1201: goto B1201;
      1207: goto B1207;
    else D.Trap('invalid continuation') end;
  B1184:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(8),5);
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := -(1);
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1194); goto B1194 end;
  B1194:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1200;
    D.Invoke(D.Target(12),34);
    Exit;
  B1200:
    D.ReturnFrame();
    Exit;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1207;
    D.Invoke(D.Target(12),33);
    Exit;
  B1207:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1208, B1257, B1264, B1265, B1271, B1274, B1294, B1312, B1314, B1338, B1342, B1344, B1370, B1372, B1380, B1388, B1389, B1398, B1409, B1415, B1422, B1423, B1444, B1447, B1462, B1471, B1477, B1511, B1514, B1529, B1535, B1573, B1576, B1591, B1600, B1602, B1607, B1609, B1614, B1615, B1622, B1628, B1634, B1637, B1646, B1650;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      1208: goto B1208;
      1257: goto B1257;
      1264: goto B1264;
      1265: goto B1265;
      1271: goto B1271;
      1274: goto B1274;
      1294: goto B1294;
      1312: goto B1312;
      1314: goto B1314;
      1338: goto B1338;
      1342: goto B1342;
      1344: goto B1344;
      1370: goto B1370;
      1372: goto B1372;
      1380: goto B1380;
      1388: goto B1388;
      1389: goto B1389;
      1398: goto B1398;
      1409: goto B1409;
      1415: goto B1415;
      1422: goto B1422;
      1423: goto B1423;
      1444: goto B1444;
      1447: goto B1447;
      1462: goto B1462;
      1471: goto B1471;
      1477: goto B1477;
      1511: goto B1511;
      1514: goto B1514;
      1529: goto B1529;
      1535: goto B1535;
      1573: goto B1573;
      1576: goto B1576;
      1591: goto B1591;
      1600: goto B1600;
      1602: goto B1602;
      1607: goto B1607;
      1609: goto B1609;
      1614: goto B1614;
      1615: goto B1615;
      1622: goto B1622;
      1628: goto B1628;
      1634: goto B1634;
      1637: goto B1637;
      1646: goto B1646;
      1650: goto B1650;
    else D.Trap('invalid continuation') end;
  B1208:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.ExternalAddress(D.Target(12),11)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v5) - (2));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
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
    if v21=0 then begin D.Step(1398); goto B1398 end else begin D.Step(1257); goto B1257 end;
  B1257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1264;
    D.Invoke(D.Target(12),13);
    Exit;
  B1264:
    PC := 1265;
    D.Enter(7,D.Frame^);
    Exit;
  B1265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(1344); goto B1344 end else begin D.Step(1271); goto B1271 end;
  B1271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1274;
    D.Enter(12,D.Frame^);
    Exit;
  B1274:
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
    if v14=0 then begin D.Step(1314); goto B1314 end else begin D.Step(1294); goto B1294 end;
  B1294:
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
    PC := 1312;
    D.Invoke(D.Target(6),5);
    Exit;
  B1312:
    D.Release(2);
    begin D.Step(1314); goto B1314 end;
  B1314:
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
    PC := 1338;
    D.Invoke(D.Target(12),18);
    Exit;
  B1338:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1342;
    D.Enter(13,D.Frame^);
    Exit;
  B1342:
    begin D.Step(1372); goto B1372 end;
  B1344:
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
    PC := 1370;
    D.Invoke(D.Target(12),18);
    Exit;
  B1370:
    D.Release(3);
    begin D.Step(1372); goto B1372 end;
  B1372:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1380); goto B1380 end;
  B1380:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (1));
    Inc(D.Words[D.Check(v1)],v3);
    begin D.Step(1388); goto B1388 end;
  B1388:
    PC := 1389;
    D.Enter(7,D.Frame^);
    Exit;
  B1389:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1257); goto B1257 end else begin D.Step(1398); goto B1398 end;
  B1398:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1471); goto B1471 end else begin D.Step(1409); goto B1409 end;
  B1409:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+13)] := 2;
    begin D.Step(1415); goto B1415 end;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1422;
    D.Invoke(D.Target(12),13);
    Exit;
  B1422:
    PC := 1423;
    D.Enter(7,D.Frame^);
    Exit;
  B1423:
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
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1444;
    D.Invoke(D.Target(12),18);
    Exit;
  B1444:
    D.Release(1);
    PC := 1447;
    D.Enter(7,D.Frame^);
    Exit;
  B1447:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (1));
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1415); goto B1415 end else begin D.Step(1462); goto B1462 end;
  B1462:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1409); goto B1409 end else begin D.Step(1471); goto B1471 end;
  B1471:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+12)] := 2;
    begin D.Step(1477); goto B1477 end;
  B1477:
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
    v10 := LongInt(Int64(v9) + (5));
    v11 := D.Bytes[D.ByteIndex(v10,1)];
    D.Words[D.Check(Int64(v8)+0)] := v11;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 1511;
    D.Invoke(D.Target(12),36);
    Exit;
  B1511:
    D.Release(3);
    PC := 1514;
    D.Enter(7,D.Frame^);
    Exit;
  B1514:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (1));
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1477); goto B1477 end else begin D.Step(1529); goto B1529 end;
  B1529:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+12)] := 2;
    begin D.Step(1535); goto B1535 end;
  B1535:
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
    v12 := LongInt(Int64(v11) + (5));
    v13 := LongInt(Int64(v12) + (2));
    v14 := D.Bytes[D.ByteIndex(v13,1)];
    D.Words[D.Check(Int64(v10)+0)] := v14;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 1573;
    D.Invoke(D.Target(12),36);
    Exit;
  B1573:
    D.Release(3);
    PC := 1576;
    D.Enter(7,D.Frame^);
    Exit;
  B1576:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (1));
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1535); goto B1535 end else begin D.Step(1591); goto B1591 end;
  B1591:
    D.Words[D.ExternalAddress(D.Target(12),11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1600;
    D.Invoke(D.Target(12),5);
    Exit;
  B1600:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1609); goto B1609 end else begin D.Step(1602); goto B1602 end;
  B1602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1607;
    D.Invoke(D.Target(12),3);
    Exit;
  B1607:
    begin D.Step(1614); goto B1614 end;
  B1609:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1614;
    D.Invoke(D.Target(12),40);
    Exit;
  B1614:
    PC := 1615;
    D.Enter(7,D.Frame^);
    Exit;
  B1615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(1628); goto B1628 end else begin D.Step(1622); goto B1622 end;
  B1622:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    begin D.Step(1637); goto B1637 end;
  B1628:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1637); goto B1637 end else begin D.Step(1634); goto B1634 end;
  B1634:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    begin D.Step(1637); goto B1637 end;
  B1637:
    v1 := D.ExternalWord(D.Target(8),5);
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1650); goto B1650 end else begin D.Step(1646); goto B1646 end;
  B1646:
    D.ResultWord(0);
    PC := 1650;
    D.Invoke(D.Target(8),29);
    Exit;
  B1650:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1651, B1664, B1665, B1673, B1674;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1651: goto B1651;
      1664: goto B1664;
      1665: goto B1665;
      1673: goto B1673;
      1674: goto B1674;
    else D.Trap('invalid continuation') end;
  B1651:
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
    PC := 1664;
    D.Invoke(D.Target(3),16);
    Exit;
  B1664:
    PC := 1665;
    D.Enter(8,D.Frame^);
    Exit;
  B1665:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (9 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1673;
    D.Invoke(D.Target(3),30);
    Exit;
  B1673:
    PC := 1674;
    D.Enter(8,D.Frame^);
    Exit;
  B1674:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1675, B1688, B1689, B1697, B1698;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1675: goto B1675;
      1688: goto B1688;
      1689: goto B1689;
      1697: goto B1697;
      1698: goto B1698;
    else D.Trap('invalid continuation') end;
  B1675:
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
    PC := 1688;
    D.Invoke(D.Target(3),16);
    Exit;
  B1688:
    PC := 1689;
    D.Enter(8,D.Frame^);
    Exit;
  B1689:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (9 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1697;
    D.Invoke(D.Target(3),31);
    Exit;
  B1697:
    PC := 1698;
    D.Enter(8,D.Frame^);
    Exit;
  B1698:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1699, B1708, B1712, B1715, B1718, B1731;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1699: goto B1699;
      1708: goto B1708;
      1712: goto B1712;
      1715: goto B1715;
      1718: goto B1718;
      1731: goto B1731;
    else D.Trap('invalid continuation') end;
  B1699:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(2 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1712); goto B1712 end end else begin D.Step(1708); goto B1708 end;
  B1708:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(28)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(1712); goto B1712 end;
  B1712:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1718); goto B1718 end else begin D.Step(1715); goto B1715 end;
  B1715:
    D.Trap('TRAP 72');
    Exit;
  B1718:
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
    PC := 1731;
    D.Enter(15,D.Frame^);
    Exit;
  B1731:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1732, B1742, B1747, B1755, B1758, B1761, B1776;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1732: goto B1732;
      1742: goto B1742;
      1747: goto B1747;
      1755: goto B1755;
      1758: goto B1758;
      1761: goto B1761;
      1776: goto B1776;
    else D.Trap('invalid continuation') end;
  B1732:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1755); goto B1755 end end else begin D.Step(1742); goto B1742 end;
  B1742:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(2 <= v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1755); goto B1755 end end else begin D.Step(1747); goto B1747 end;
  B1747:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Global(28)];
    v6 := Ord(v4 <= v5);
    D.ResultWord(v6);
    begin D.Step(1755); goto B1755 end;
  B1755:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1761); goto B1761 end else begin D.Step(1758); goto B1758 end;
  B1758:
    D.Trap('TRAP 72');
    Exit;
  B1761:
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
    PC := 1776;
    D.Enter(15,D.Frame^);
    Exit;
  B1776:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1777, B1786, B1790, B1793, B1796, B1810;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1777: goto B1777;
      1786: goto B1786;
      1790: goto B1790;
      1793: goto B1793;
      1796: goto B1796;
      1810: goto B1810;
    else D.Trap('invalid continuation') end;
  B1777:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(2 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1790); goto B1790 end end else begin D.Step(1786); goto B1786 end;
  B1786:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(28)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(1790); goto B1790 end;
  B1790:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1796); goto B1796 end else begin D.Step(1793); goto B1793 end;
  B1793:
    D.Trap('TRAP 72');
    Exit;
  B1796:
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
    PC := 1810;
    D.Enter(16,D.Frame^);
    Exit;
  B1810:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1811, B1821, B1826, B1834, B1837, B1840, B1856;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1811: goto B1811;
      1821: goto B1821;
      1826: goto B1826;
      1834: goto B1834;
      1837: goto B1837;
      1840: goto B1840;
      1856: goto B1856;
    else D.Trap('invalid continuation') end;
  B1811:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1834); goto B1834 end end else begin D.Step(1821); goto B1821 end;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(2 <= v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1834); goto B1834 end end else begin D.Step(1826); goto B1826 end;
  B1826:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Global(28)];
    v6 := Ord(v4 <= v5);
    D.ResultWord(v6);
    begin D.Step(1834); goto B1834 end;
  B1834:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1840); goto B1840 end else begin D.Step(1837); goto B1837 end;
  B1837:
    D.Trap('TRAP 72');
    Exit;
  B1840:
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
    PC := 1856;
    D.Enter(16,D.Frame^);
    Exit;
  B1856:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1857, B1870, B1878, B1899, B1911, B1912, B1916, B1921, B1937, B1942;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1857: goto B1857;
      1870: goto B1870;
      1878: goto B1878;
      1899: goto B1899;
      1911: goto B1911;
      1912: goto B1912;
      1916: goto B1916;
      1921: goto B1921;
      1937: goto B1937;
      1942: goto B1942;
    else D.Trap('invalid continuation') end;
  B1857:
    D.Reserve(1);
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(10),3);
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1878); goto B1878 end else begin D.Step(1870); goto B1870 end;
  B1870:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+30;
    D.ForwardWords(v1,v2,3);
    begin D.Step(1899); goto B1899 end;
  B1878:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(10),2);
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
    PC := 1899;
    D.Invoke(D.Target(6),3);
    Exit;
  B1899:
    v1 := D.Global(13);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+33;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 1911;
    D.Invoke(D.Target(3),1);
    Exit;
  B1911:
    PC := 1912;
    D.Enter(8,D.Frame^);
    Exit;
  B1912:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 1916;
    D.Invoke(D.Target(3),22);
    Exit;
  B1916:
    v1 := D.Argument();
    v2 := v1 and (4);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1942); goto B1942 end else begin D.Step(1921); goto B1921 end;
  B1921:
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
    PC := 1937;
    D.Enter(2,D.Frame^);
    Exit;
  B1937:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B1942:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1943;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1943: goto B1943;
    else D.Trap('invalid continuation') end;
  B1943:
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
  label B1953;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1953: goto B1953;
    else D.Trap('invalid continuation') end;
  B1953:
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
  label B1976, B2001, B2006, B2007, B2009, B2018, B2019, B2059, B2060, B2113, B2119, B2138, B2143, B2147, B2155, B2161, B2165, B2183, B2187, B2190, B2194, B2199, B2205, B2211, B2217, B2223, B2229, B2235, B2241, B2247, B2249, B2292, B2293, B2301, B2310, B2311, B2324, B2325, B2330, B2332, B2340, B2341;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1976: goto B1976;
      2001: goto B2001;
      2006: goto B2006;
      2007: goto B2007;
      2009: goto B2009;
      2018: goto B2018;
      2019: goto B2019;
      2059: goto B2059;
      2060: goto B2060;
      2113: goto B2113;
      2119: goto B2119;
      2138: goto B2138;
      2143: goto B2143;
      2147: goto B2147;
      2155: goto B2155;
      2161: goto B2161;
      2165: goto B2165;
      2183: goto B2183;
      2187: goto B2187;
      2190: goto B2190;
      2194: goto B2194;
      2199: goto B2199;
      2205: goto B2205;
      2211: goto B2211;
      2217: goto B2217;
      2223: goto B2223;
      2229: goto B2229;
      2235: goto B2235;
      2241: goto B2241;
      2247: goto B2247;
      2249: goto B2249;
      2292: goto B2292;
      2293: goto B2293;
      2301: goto B2301;
      2310: goto B2310;
      2311: goto B2311;
      2324: goto B2324;
      2325: goto B2325;
      2330: goto B2330;
      2332: goto B2332;
      2340: goto B2340;
      2341: goto B2341;
    else D.Trap('invalid continuation') end;
  B1976:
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
    if v8=0 then begin D.Step(2007); goto B2007 end else begin D.Step(2001); goto B2001 end;
  B2001:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 2006;
    D.Invoke(D.Target(3),3);
    Exit;
  B2006:
    PC := 2007;
    D.Enter(8,D.Frame^);
    Exit;
  B2007:
    PC := 2009;
    D.Enter(21,D.Frame^);
    Exit;
  B2009:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 2018;
    D.Invoke(D.Target(3),69);
    Exit;
  B2018:
    PC := 2019;
    D.Enter(8,D.Frame^);
    Exit;
  B2019:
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
    PC := 2059;
    D.Invoke(D.Target(3),69);
    Exit;
  B2059:
    PC := 2060;
    D.Enter(8,D.Frame^);
    Exit;
  B2060:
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
    PC := 2113;
    D.Invoke(D.Target(3),34);
    Exit;
  B2113:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2143); goto B2143 end else begin D.Step(2119); goto B2119 end;
  B2119:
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
    PC := 2138;
    D.Enter(2,D.Frame^);
    Exit;
  B2138:
    D.Release(1);
    D.Words[D.Global(11)] := 1;
    D.ReturnFrame();
    Exit;
  B2143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 2147;
    D.Enter(15,D.Frame^);
    Exit;
  B2147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 233);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2161); goto B2161 end end else begin D.Step(2155); goto B2155 end;
  B2155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 235);
    D.ResultWord(v3);
    begin D.Step(2161); goto B2161 end;
  B2161:
    v1 := D.Argument();
    D.Words[D.Global(11)] := v1;
    if v1=0 then begin D.Step(2187); goto B2187 end else begin D.Step(2165); goto B2165 end;
  B2165:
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
    PC := 2183;
    D.Enter(2,D.Frame^);
    Exit;
  B2183:
    D.Release(1);
    begin D.Step(2249); goto B2249 end;
  B2187:
    D.ResultWord(11);
    PC := 2190;
    D.Enter(24,D.Frame^);
    Exit;
  B2190:
    v1 := D.Argument();
    D.Words[D.Global(14)] := v1;
    D.ResultWord(13);
    PC := 2194;
    D.Enter(23,D.Frame^);
    Exit;
  B2194:
    v1 := D.Argument();
    D.Words[D.Global(16)] := v1;
    D.ResultWord(14);
    PC := 2199;
    D.Enter(24,D.Frame^);
    Exit;
  B2199:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    D.ResultWord(16);
    PC := 2205;
    D.Enter(23,D.Frame^);
    Exit;
  B2205:
    v1 := D.Argument();
    D.Words[D.Global(18)] := v1;
    D.ResultWord(17);
    PC := 2211;
    D.Enter(24,D.Frame^);
    Exit;
  B2211:
    v1 := D.Argument();
    D.Words[D.Global(19)] := v1;
    D.ResultWord(19);
    PC := 2217;
    D.Enter(24,D.Frame^);
    Exit;
  B2217:
    v1 := D.Argument();
    D.Words[D.Global(20)] := v1;
    D.ResultWord(21);
    PC := 2223;
    D.Enter(23,D.Frame^);
    Exit;
  B2223:
    v1 := D.Argument();
    D.Words[D.Global(21)] := v1;
    D.ResultWord(22);
    PC := 2229;
    D.Enter(24,D.Frame^);
    Exit;
  B2229:
    v1 := D.Argument();
    D.Words[D.Global(22)] := v1;
    D.ResultWord(24);
    PC := 2235;
    D.Enter(24,D.Frame^);
    Exit;
  B2235:
    v1 := D.Argument();
    D.Words[D.Global(23)] := v1;
    D.ResultWord(26);
    PC := 2241;
    D.Enter(24,D.Frame^);
    Exit;
  B2241:
    v1 := D.Argument();
    D.Words[D.Global(24)] := v1;
    D.ResultWord(28);
    PC := 2247;
    D.Enter(24,D.Frame^);
    Exit;
  B2247:
    v1 := D.Argument();
    D.Words[D.Global(25)] := v1;
    begin D.Step(2249); goto B2249 end;
  B2249:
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
    if v23=0 then begin D.Step(2293); goto B2293 end else begin D.Step(2292); goto B2292 end;
  B2292:
    D.ReturnFrame();
    Exit;
  B2293:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 > 720);
    if v2=0 then begin D.Step(2325); goto B2325 end else begin D.Step(2301); goto B2301 end;
  B2301:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 2310;
    D.Invoke(D.Target(3),69);
    Exit;
  B2310:
    PC := 2311;
    D.Enter(8,D.Frame^);
    Exit;
  B2311:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+7)] := 80;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(13);
    PC := 2324;
    D.Invoke(D.Target(3),69);
    Exit;
  B2324:
    PC := 2325;
    D.Enter(8,D.Frame^);
    Exit;
  B2325:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 2330;
    D.Invoke(D.Target(3),3);
    Exit;
  B2330:
    PC := 2332;
    D.Enter(21,D.Frame^);
    Exit;
  B2332:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4096);
    PC := 2340;
    D.Invoke(D.Target(3),28);
    Exit;
  B2340:
    PC := 2341;
    D.Enter(8,D.Frame^);
    Exit;
  B2341:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2342;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2342: goto B2342;
    else D.Trap('invalid continuation') end;
  B2342:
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
  label B2348, B2385, B2389, B2398, B2405, B2433, B2438, B2439, B2448, B2449, B2483, B2484, B2491, B2500, B2506, B2519, B2525, B2533, B2551, B2559, B2576, B2582, B2583, B2594, B2595, B2600, B2601, B2603;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2348: goto B2348;
      2385: goto B2385;
      2389: goto B2389;
      2398: goto B2398;
      2405: goto B2405;
      2433: goto B2433;
      2438: goto B2438;
      2439: goto B2439;
      2448: goto B2448;
      2449: goto B2449;
      2483: goto B2483;
      2484: goto B2484;
      2491: goto B2491;
      2500: goto B2500;
      2506: goto B2506;
      2519: goto B2519;
      2525: goto B2525;
      2533: goto B2533;
      2551: goto B2551;
      2559: goto B2559;
      2576: goto B2576;
      2582: goto B2582;
      2583: goto B2583;
      2594: goto B2594;
      2595: goto B2595;
      2600: goto B2600;
      2601: goto B2601;
      2603: goto B2603;
    else D.Trap('invalid continuation') end;
  B2348:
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
    PC := 2385;
    D.Enter(3,D.Frame^);
    Exit;
  B2385:
    D.Release(4);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2398); goto B2398 end else begin D.Step(2389); goto B2389 end;
  B2389:
    D.Words[D.Check(D.Frame^+5)] := 360;
    D.Words[D.Check(D.Frame^+6)] := 40;
    begin D.Step(2405); goto B2405 end;
  B2398:
    D.Words[D.Check(D.Frame^+5)] := 720;
    D.Words[D.Check(D.Frame^+6)] := 80;
    begin D.Step(2405); goto B2405 end;
  B2405:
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
    PC := 2433;
    D.Enter(3,D.Frame^);
    Exit;
  B2433:
    D.Release(4);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2439); goto B2439 end else begin D.Step(2438); goto B2438 end;
  B2438:
    D.ReturnFrame();
    Exit;
  B2439:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 2448;
    D.Invoke(D.Target(3),69);
    Exit;
  B2448:
    PC := 2449;
    D.Enter(8,D.Frame^);
    Exit;
  B2449:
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
    PC := 2483;
    D.Invoke(D.Target(3),69);
    Exit;
  B2483:
    PC := 2484;
    D.Enter(8,D.Frame^);
    Exit;
  B2484:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1023);
    PC := 2491;
    D.Invoke(D.Target(11),5);
    Exit;
  B2491:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+56;
    D.ResultWord(v2);
    D.ResultWord(175);
    PC := 2500;
    D.Enter(26,D.Frame^);
    Exit;
  B2500:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(176);
    PC := 2506;
    D.Invoke(D.Target(11),1);
    Exit;
  B2506:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (384));
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Pool()+232;
    D.ResultWord(v3);
    D.ResultWord(63);
    PC := 2519;
    D.Enter(26,D.Frame^);
    Exit;
  B2519:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(64);
    PC := 2525;
    D.Invoke(D.Target(11),1);
    Exit;
  B2525:
    D.Words[D.Check(D.Frame^+5)] := 2560;
    D.Words[D.Check(D.Frame^+9)] := 4095;
    begin D.Step(2533); goto B2533 end;
  B2533:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(246);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2533); goto B2533 end else begin D.Step(2551); goto B2551 end;
  B2551:
    D.Words[D.Check(D.Frame^+5)] := 2560;
    D.Words[D.Check(D.Frame^+9)] := 4095;
    begin D.Step(2559); goto B2559 end;
  B2559:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+32);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2559); goto B2559 end else begin D.Step(2576); goto B2576 end;
  B2576:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2582;
    D.Invoke(D.Target(3),16);
    Exit;
  B2582:
    PC := 2583;
    D.Enter(8,D.Frame^);
    Exit;
  B2583:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1023);
    D.ResultWord(4096);
    PC := 2594;
    D.Invoke(D.Target(3),35);
    Exit;
  B2594:
    PC := 2595;
    D.Enter(8,D.Frame^);
    Exit;
  B2595:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 2600;
    D.Invoke(D.Target(3),3);
    Exit;
  B2600:
    PC := 2601;
    D.Enter(8,D.Frame^);
    Exit;
  B2601:
    PC := 2603;
    D.Enter(22,D.Frame^);
    Exit;
  B2603:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2604, B2612, B2616, B2619, B2622, B2655, B2659;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2604: goto B2604;
      2612: goto B2612;
      2616: goto B2616;
      2619: goto B2619;
      2622: goto B2622;
      2655: goto B2655;
      2659: goto B2659;
    else D.Trap('invalid continuation') end;
  B2604:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(2 <= v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2616); goto B2616 end end else begin D.Step(2612); goto B2612 end;
  B2612:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(28)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(2616); goto B2616 end;
  B2616:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2622); goto B2622 end else begin D.Step(2619); goto B2619 end;
  B2619:
    D.Trap('TRAP 72');
    Exit;
  B2622:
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
    if v14=0 then begin D.Step(2659); goto B2659 end else begin D.Step(2655); goto B2655 end;
  B2655:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,4 and 31);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B2659:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (4095);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2665, B2674, B2678, B2681, B2684, B2689, B2694, B2697, B2700, B2711, B2749;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2665: goto B2665;
      2674: goto B2674;
      2678: goto B2678;
      2681: goto B2681;
      2684: goto B2684;
      2689: goto B2689;
      2694: goto B2694;
      2697: goto B2697;
      2700: goto B2700;
      2711: goto B2711;
      2749: goto B2749;
    else D.Trap('invalid continuation') end;
  B2665:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(2 <= v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(2678); goto B2678 end end else begin D.Step(2674); goto B2674 end;
  B2674:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(28)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(2678); goto B2678 end;
  B2678:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2684); goto B2684 end else begin D.Step(2681); goto B2681 end;
  B2681:
    D.Trap('TRAP 72');
    Exit;
  B2684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(0 <= v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2694); goto B2694 end end else begin D.Step(2689); goto B2689 end;
  B2689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 4095);
    D.ResultWord(v2);
    begin D.Step(2694); goto B2694 end;
  B2694:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2700); goto B2700 end else begin D.Step(2697); goto B2697 end;
  B2697:
    D.Trap('TRAP 72');
    Exit;
  B2700:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,1 and 31);
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := v4 and (1);
    if v5=0 then begin D.Step(2749); goto B2749 end else begin D.Step(2711); goto B2711 end;
  B2711:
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
  B2749:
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
  label B2789, B2792, B2795, B2802, B2805, B2810, B2814;
  var v1, v2: LongInt;
  begin
    case PC of
      2789: goto B2789;
      2792: goto B2792;
      2795: goto B2795;
      2802: goto B2802;
      2805: goto B2805;
      2810: goto B2810;
      2814: goto B2814;
    else D.Trap('invalid continuation') end;
  B2789:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2792); goto B2792 end;
  B2792:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2814); goto B2814 end else begin D.Step(2795); goto B2795 end;
  B2795:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 4095);
    if v2=0 then begin D.Step(2814); goto B2814 end else begin D.Step(2802); goto B2802 end;
  B2802:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2805;
    D.Enter(27,D.Frame^);
    Exit;
  B2805:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2810;
    D.Enter(28,D.Frame^);
    Exit;
  B2810:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2792); goto B2792 end;
  B2814:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2815, B2824, B2827, B2832, B2835, B2838, B2843, B2848, B2852, B2857, B2864, B2868, B2870, B2874, B2880, B2882, B2886, B2890;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2815: goto B2815;
      2824: goto B2824;
      2827: goto B2827;
      2832: goto B2832;
      2835: goto B2835;
      2838: goto B2838;
      2843: goto B2843;
      2848: goto B2848;
      2852: goto B2852;
      2857: goto B2857;
      2864: goto B2864;
      2868: goto B2868;
      2870: goto B2870;
      2874: goto B2874;
      2880: goto B2880;
      2882: goto B2882;
      2886: goto B2886;
      2890: goto B2890;
    else D.Trap('invalid continuation') end;
  B2815:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(2827); goto B2827 end else begin D.Step(2824); goto B2824 end;
  B2824:
    D.Trap('TRAP 72');
    Exit;
  B2827:
    D.Words[D.Check(D.Frame^+6)] := 2;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(2832); goto B2832 end;
  B2832:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2835;
    D.Enter(27,D.Frame^);
    Exit;
  B2835:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2857); goto B2857 end else begin D.Step(2838); goto B2838 end;
  B2838:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2848); goto B2848 end else begin D.Step(2843); goto B2843 end;
  B2843:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(2852); goto B2852 end;
  B2848:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2852;
    D.Enter(28,D.Frame^);
    Exit;
  B2852:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(2857); goto B2857 end;
  B2857:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2868); goto B2868 end end else begin D.Step(2864); goto B2864 end;
  B2864:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(28)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(2868); goto B2868 end;
  B2868:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2832); goto B2832 end else begin D.Step(2870); goto B2870 end;
  B2870:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2882); goto B2882 end else begin D.Step(2874); goto B2874 end;
  B2874:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4095);
    PC := 2880;
    D.Enter(28,D.Frame^);
    Exit;
  B2880:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2882:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(2890); goto B2890 end else begin D.Step(2886); goto B2886 end;
  B2886:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2890;
    D.Enter(29,D.Frame^);
    Exit;
  B2890:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2892, B2897, B2900, B2904, B2907, B2910, B2913, B2922;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2892: goto B2892;
      2897: goto B2897;
      2900: goto B2900;
      2904: goto B2904;
      2907: goto B2907;
      2910: goto B2910;
      2913: goto B2913;
      2922: goto B2922;
    else D.Trap('invalid continuation') end;
  B2892:
    D.Reserve(2);
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(2900); goto B2900 end else begin D.Step(2897); goto B2897 end;
  B2897:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2900:
    D.Words[D.Check(D.Frame^+4)] := 2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(2904); goto B2904 end;
  B2904:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2907;
    D.Enter(27,D.Frame^);
    Exit;
  B2907:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2913); goto B2913 end else begin D.Step(2910); goto B2910 end;
  B2910:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2913); goto B2913 end;
  B2913:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2904); goto B2904 end else begin D.Step(2922); goto B2922 end;
  B2922:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(26)];
    v3 := LongInt(Int64(v1) * (v2));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2927, B2930, B2931, B2938, B2948;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2927: goto B2927;
      2930: goto B2930;
      2931: goto B2931;
      2938: goto B2938;
      2948: goto B2948;
    else D.Trap('invalid continuation') end;
  B2927:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(2931); goto B2931 end else begin D.Step(2930); goto B2930 end;
  B2930:
    D.ReturnFrame();
    Exit;
  B2931:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(29)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2938;
    D.Enter(16,D.Frame^);
    Exit;
  B2938:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Global(29)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2948;
    D.Enter(16,D.Frame^);
    Exit;
  B2948:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2949, B2954, B2955, B2965, B2968, B2974, B2983, B3000, B3004, B3008;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2949: goto B2949;
      2954: goto B2954;
      2955: goto B2955;
      2965: goto B2965;
      2968: goto B2968;
      2974: goto B2974;
      2983: goto B2983;
      3000: goto B3000;
      3004: goto B3004;
      3008: goto B3008;
    else D.Trap('invalid continuation') end;
  B2949:
    D.Reserve(1);
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(2955); goto B2955 end else begin D.Step(2954); goto B2954 end;
  B2954:
    D.ReturnFrame();
    Exit;
  B2955:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Cardinal(v1) shl (9 and 31));
    v3 := Ord(16388 < v2);
    if v3=0 then begin D.Step(2968); goto B2968 end else begin D.Step(2965); goto B2965 end;
  B2965:
    D.Trap('TRAP 72');
    Exit;
  B2968:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(29)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2974;
    D.Enter(15,D.Frame^);
    Exit;
  B2974:
    v1 := D.Words[D.Global(29)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := D.Words[D.Global(21)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3004); goto B3004 end else begin D.Step(2983); goto B2983 end;
  B2983:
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
    PC := 3000;
    D.Enter(2,D.Frame^);
    Exit;
  B3000:
    D.Release(1);
    D.Words[D.Global(11)] := 1;
    begin D.Step(3004); goto B3004 end;
  B3004:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 3008;
    D.Enter(31,D.Frame^);
    Exit;
  B3008:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B3011, B3055, B3056, B3064, B3065, B3069, B3086, B3090, B3111, B3120, B3145, B3156, B3159, B3241, B3249, B3256, B3265, B3277;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      3011: goto B3011;
      3055: goto B3055;
      3056: goto B3056;
      3064: goto B3064;
      3065: goto B3065;
      3069: goto B3069;
      3086: goto B3086;
      3090: goto B3090;
      3111: goto B3111;
      3120: goto B3120;
      3145: goto B3145;
      3156: goto B3156;
      3159: goto B3159;
      3241: goto B3241;
      3249: goto B3249;
      3256: goto B3256;
      3265: goto B3265;
      3277: goto B3277;
    else D.Trap('invalid continuation') end;
  B3011:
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
    if v17=0 then begin D.Step(3056); goto B3056 end else begin D.Step(3055); goto B3055 end;
  B3055:
    D.ReturnFrame();
    Exit;
  B3056:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 229);
    if v3=0 then begin D.Step(3065); goto B3065 end else begin D.Step(3064); goto B3064 end;
  B3064:
    D.ReturnFrame();
    Exit;
  B3065:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 11;
    begin D.Step(3069); goto B3069 end;
  B3069:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(3069); goto B3069 end else begin D.Step(3086); goto B3086 end;
  B3086:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 7;
    begin D.Step(3090); goto B3090 end;
  B3090:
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
    if v9=0 then begin D.Step(3090); goto B3090 end else begin D.Step(3111); goto B3111 end;
  B3111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,8)] := Byte(46);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 2;
    begin D.Step(3120); goto B3120 end;
  B3120:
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
    if v11=0 then begin D.Step(3120); goto B3120 end else begin D.Step(3145); goto B3145 end;
  B3145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,12)] := Byte(0);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Bytes[D.ByteIndex(v2,11)];
    v4 := Ord((Cardinal(4)<32) and Odd(Cardinal(v3) shr (4 and 31)));
    if v4=0 then begin D.Step(3159); goto B3159 end else begin D.Step(3156); goto B3156 end;
  B3156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(3159); goto B3159 end;
  B3159:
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
    if v29=0 then begin D.Step(3249); goto B3249 end else begin D.Step(3241); goto B3241 end;
  B3241:
    D.Words[D.Check(D.Frame^+11)] := 1;
    D.Words[D.Check(D.Frame^+12)] := 1;
    D.Words[D.Check(D.Frame^+13)] := 1986;
    begin D.Step(3249); goto B3249 end;
  B3249:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 2017);
    if v2=0 then begin D.Step(3265); goto B3265 end else begin D.Step(3256); goto B3256 end;
  B3256:
    D.Words[D.Check(D.Frame^+11)] := 31;
    D.Words[D.Check(D.Frame^+12)] := 12;
    D.Words[D.Check(D.Frame^+13)] := 2017;
    begin D.Step(3265); goto B3265 end;
  B3265:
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
    PC := 3277;
    D.Invoke(D.Target(7),8);
    Exit;
  B3277:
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
  label B3316, B3326, B3333, B3335, B3338, B3351, B3367, B3370, B3374, B3414;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      3316: goto B3316;
      3326: goto B3326;
      3333: goto B3333;
      3335: goto B3335;
      3338: goto B3338;
      3351: goto B3351;
      3367: goto B3367;
      3370: goto B3370;
      3374: goto B3374;
      3414: goto B3414;
    else D.Trap('invalid continuation') end;
  B3316:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    begin D.Step(3326); goto B3326 end;
  B3326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(32)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3335); goto B3335 end else begin D.Step(3333); goto B3333 end;
  B3333:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3335:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    begin D.Step(3338); goto B3338 end;
  B3338:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    v7 := Ord(v6=0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(3367); goto B3367 end end else begin D.Step(3351); goto B3351 end;
  B3351:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    v7 := Ord(v6 = 229);
    D.ResultWord(v7);
    begin D.Step(3367); goto B3367 end;
  B3367:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3374); goto B3374 end else begin D.Step(3370); goto B3370 end;
  B3370:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3326); goto B3326 end;
  B3374:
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
    PC := 3414;
    D.Invoke(D.Target(7),1);
    Exit;
  B3414:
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
  label B3425, B3436, B3453, B3457, B3478, B3482, B3507, B3516, B3521, B3528, B3546;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50: LongInt;
  begin
    case PC of
      3425: goto B3425;
      3436: goto B3436;
      3453: goto B3453;
      3457: goto B3457;
      3478: goto B3478;
      3482: goto B3482;
      3507: goto B3507;
      3516: goto B3516;
      3521: goto B3521;
      3528: goto B3528;
      3546: goto B3546;
    else D.Trap('invalid continuation') end;
  B3425:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 10;
    begin D.Step(3436); goto B3436 end;
  B3436:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(3436); goto B3436 end else begin D.Step(3453); goto B3453 end;
  B3453:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 7;
    begin D.Step(3457); goto B3457 end;
  B3457:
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
    if v9=0 then begin D.Step(3457); goto B3457 end else begin D.Step(3478); goto B3478 end;
  B3478:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 2;
    begin D.Step(3482); goto B3482 end;
  B3482:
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
    if v11=0 then begin D.Step(3482); goto B3482 end else begin D.Step(3507); goto B3507 end;
  B3507:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v1,11)] := Byte(32);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=0 then begin D.Step(3521); goto B3521 end else begin D.Step(3516); goto B3516 end;
  B3516:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v1,11)] := Byte(48);
    begin D.Step(3521); goto B3521 end;
  B3521:
    v1 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 3528;
    D.Invoke(D.Target(7),1);
    Exit;
  B3528:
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
    PC := 3546;
    D.Invoke(D.Target(7),9);
    Exit;
  B3546:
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
  label B3654, B3660, B3661, B3669, B3674, B3678, B3683, B3690, B3696, B3699, B3708, B3715, B3718, B3723, B3743, B3748, B3756, B3761, B3768, B3772, B3782, B3785;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3654: goto B3654;
      3660: goto B3660;
      3661: goto B3661;
      3669: goto B3669;
      3674: goto B3674;
      3678: goto B3678;
      3683: goto B3683;
      3690: goto B3690;
      3696: goto B3696;
      3699: goto B3699;
      3708: goto B3708;
      3715: goto B3715;
      3718: goto B3718;
      3723: goto B3723;
      3743: goto B3743;
      3748: goto B3748;
      3756: goto B3756;
      3761: goto B3761;
      3768: goto B3768;
      3772: goto B3772;
      3782: goto B3782;
      3785: goto B3785;
    else D.Trap('invalid continuation') end;
  B3654:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(11)];
    if v2=0 then begin D.Step(3661); goto B3661 end else begin D.Step(3660); goto B3660 end;
  B3660:
    D.ReturnFrame();
    Exit;
  B3661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(31)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(3674); goto B3674 end else begin D.Step(3669); goto B3669 end;
  B3669:
    v1 := D.Words[D.Global(19)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3708); goto B3708 end;
  B3674:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(3678); goto B3678 end;
  B3678:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(1 < v1);
    if v2=0 then begin D.Step(3699); goto B3699 end else begin D.Step(3683); goto B3683 end;
  B3683:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 4095);
    if v2=0 then begin D.Step(3699); goto B3699 end else begin D.Step(3690); goto B3690 end;
  B3690:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 3696;
    D.Enter(27,D.Frame^);
    Exit;
  B3696:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(3678); goto B3678 end;
  B3699:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(16)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Global(14)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := SarLongInt(v5,5 and 31);
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(3708); goto B3708 end;
  B3708:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 1024);
    if v2=0 then begin D.Step(3718); goto B3718 end else begin D.Step(3715); goto B3715 end;
  B3715:
    D.Trap('TRAP 72');
    Exit;
  B3718:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(3748); goto B3748 end else begin D.Step(3723); goto B3723 end;
  B3723:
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
    PC := 3743;
    D.Enter(15,D.Frame^);
    Exit;
  B3743:
    v1 := D.Words[D.Global(19)];
    D.Words[D.Global(32)] := v1;
    D.ReturnFrame();
    Exit;
  B3748:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(32)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(30)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3756); goto B3756 end;
  B3756:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(1 < v1);
    if v2=0 then begin D.Step(3785); goto B3785 end else begin D.Step(3761); goto B3761 end;
  B3761:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 4095);
    if v2=0 then begin D.Step(3785); goto B3785 end else begin D.Step(3768); goto B3768 end;
  B3768:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3772;
    D.Enter(17,D.Frame^);
    Exit;
  B3772:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Global(26)];
    v3 := SarLongInt(v2,2 and 31);
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    PC := 3782;
    D.Enter(27,D.Frame^);
    Exit;
  B3782:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(3756); goto B3756 end;
  B3785:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3786, B3791, B3792, B3801, B3821, B3822, B3825, B3830, B3837, B3841, B3851, B3854;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3786: goto B3786;
      3791: goto B3791;
      3792: goto B3792;
      3801: goto B3801;
      3821: goto B3821;
      3822: goto B3822;
      3825: goto B3825;
      3830: goto B3830;
      3837: goto B3837;
      3841: goto B3841;
      3851: goto B3851;
      3854: goto B3854;
    else D.Trap('invalid continuation') end;
  B3786:
    D.Reserve(4);
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(3792); goto B3792 end else begin D.Step(3791); goto B3791 end;
  B3791:
    D.ReturnFrame();
    Exit;
  B3792:
    v1 := D.Words[D.Global(30)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(31)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(3822); goto B3822 end else begin D.Step(3801); goto B3801 end;
  B3801:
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
    PC := 3821;
    D.Enter(16,D.Frame^);
    Exit;
  B3821:
    D.ReturnFrame();
    Exit;
  B3822:
    v1 := D.Words[D.Global(31)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3825); goto B3825 end;
  B3825:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(1 < v1);
    if v2=0 then begin D.Step(3854); goto B3854 end else begin D.Step(3830); goto B3830 end;
  B3830:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 4095);
    if v2=0 then begin D.Step(3854); goto B3854 end else begin D.Step(3837); goto B3837 end;
  B3837:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3841;
    D.Enter(19,D.Frame^);
    Exit;
  B3841:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Global(26)];
    v3 := SarLongInt(v2,2 and 31);
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 3851;
    D.Enter(27,D.Frame^);
    Exit;
  B3851:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3825); goto B3825 end;
  B3854:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3855, B3871, B3892, B3904, B3922, B3930, B3940, B3945, B3954;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3855: goto B3855;
      3871: goto B3871;
      3892: goto B3892;
      3904: goto B3904;
      3922: goto B3922;
      3930: goto B3930;
      3940: goto B3940;
      3945: goto B3945;
      3954: goto B3954;
    else D.Trap('invalid continuation') end;
  B3855:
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
    begin D.Step(3871); goto B3871 end;
  B3871:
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
    if v12=0 then begin D.Step(3871); goto B3871 end else begin D.Step(3892); goto B3892 end;
  B3892:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (11<0) or (11>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,11)] := Byte(0);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 1023;
    begin D.Step(3904); goto B3904 end;
  B3904:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(30)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ForwardWords(v1,v5,8);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Bytes[D.ByteIndex(v6,0)];
    if v7=0 then begin D.Step(3945); goto B3945 end else begin D.Step(3922); goto B3922 end;
  B3922:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 229);
    if v3=0 then begin D.Step(3945); goto B3945 end else begin D.Step(3930); goto B3930 end;
  B3930:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v1,11)] := Byte(0);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(3945); goto B3945 end else begin D.Step(3940); goto B3940 end;
  B3940:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3945:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3904); goto B3904 end else begin D.Step(3954); goto B3954 end;
  B3954:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3956, B3961, B3966, B3976, B3991, B4001, B4013, B4018, B4028, B4046;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3956: goto B3956;
      3961: goto B3961;
      3966: goto B3966;
      3976: goto B3976;
      3991: goto B3991;
      4001: goto B4001;
      4013: goto B4013;
      4018: goto B4018;
      4028: goto B4028;
      4046: goto B4046;
    else D.Trap('invalid continuation') end;
  B3956:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(3961); goto B3961 end;
  B3961:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 7);
    if v2=0 then begin D.Step(3991); goto B3991 end else begin D.Step(3966); goto B3966 end;
  B3966:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    if v5=0 then begin D.Step(3991); goto B3991 end else begin D.Step(3976); goto B3976 end;
  B3976:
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
    begin D.Step(3961); goto B3961 end;
  B3991:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (9<0) or (9>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,9)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(4046); goto B4046 end else begin D.Step(4001); goto B4001 end;
  B4001:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(46);
    v4 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v4)],1);
    D.Words[D.Check(D.Frame^+9)] := 9;
    begin D.Step(4013); goto B4013 end;
  B4013:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 11);
    if v2=0 then begin D.Step(4046); goto B4046 end else begin D.Step(4018); goto B4018 end;
  B4018:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    if v5=0 then begin D.Step(4046); goto B4046 end else begin D.Step(4028); goto B4028 end;
  B4028:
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
    begin D.Step(4013); goto B4013 end;
  B4046:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4053, B4060, B4076, B4091, B4096, B4103, B4113, B4131, B4138, B4148, B4153, B4161, B4162, B4167, B4172, B4179, B4202;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4053: goto B4053;
      4060: goto B4060;
      4076: goto B4076;
      4091: goto B4091;
      4096: goto B4096;
      4103: goto B4103;
      4113: goto B4113;
      4131: goto B4131;
      4138: goto B4138;
      4148: goto B4148;
      4153: goto B4153;
      4161: goto B4161;
      4162: goto B4162;
      4167: goto B4167;
      4172: goto B4172;
      4179: goto B4179;
      4202: goto B4202;
    else D.Trap('invalid continuation') end;
  B4053:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 11;
    begin D.Step(4060); goto B4060 end;
  B4060:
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
    if v7=0 then begin D.Step(4060); goto B4060 end else begin D.Step(4076); goto B4076 end;
  B4076:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (8<0) or (8>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,8)] := Byte(46);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (12<0) or (12>v4) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,12)] := Byte(0);
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(4091); goto B4091 end;
  B4091:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 7);
    if v2=0 then begin D.Step(4131); goto B4131 end else begin D.Step(4096); goto B4096 end;
  B4096:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(4131); goto B4131 end else begin D.Step(4103); goto B4103 end;
  B4103:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(4131); goto B4131 end else begin D.Step(4113); goto B4113 end;
  B4113:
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
    begin D.Step(4091); goto B4091 end;
  B4131:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(4153); goto B4153 end else begin D.Step(4138); goto B4138 end;
  B4138:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(4153); goto B4153 end else begin D.Step(4148); goto B4148 end;
  B4148:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4131); goto B4131 end;
  B4153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(4162); goto B4162 end else begin D.Step(4161); goto B4161 end;
  B4161:
    D.ReturnFrame();
    Exit;
  B4162:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(4167); goto B4167 end;
  B4167:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 3);
    if v2=0 then begin D.Step(4202); goto B4202 end else begin D.Step(4172); goto B4172 end;
  B4172:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(4202); goto B4202 end else begin D.Step(4179); goto B4179 end;
  B4179:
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
    begin D.Step(4167); goto B4167 end;
  B4202:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4203, B4209, B4216, B4229, B4236;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4203: goto B4203;
      4209: goto B4209;
      4216: goto B4216;
      4229: goto B4229;
      4236: goto B4236;
    else D.Trap('invalid continuation') end;
  B4203:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(4209); goto B4209 end;
  B4209:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(4236); goto B4236 end else begin D.Step(4216); goto B4216 end;
  B4216:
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
    PC := 4229;
    D.Invoke(D.Target(1),2);
    Exit;
  B4229:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(4209); goto B4209 end;
  B4236:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B4237, B4243, B4250, B4263, B4270;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4237: goto B4237;
      4243: goto B4243;
      4250: goto B4250;
      4263: goto B4263;
      4270: goto B4270;
    else D.Trap('invalid continuation') end;
  B4237:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(4243); goto B4243 end;
  B4243:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(4270); goto B4270 end else begin D.Step(4250); goto B4250 end;
  B4250:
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
    PC := 4263;
    D.Invoke(D.Target(1),3);
    Exit;
  B4263:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(4243); goto B4243 end;
  B4270:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B4271, B4281, B4283, B4288, B4292, B4294, B4298, B4301, B4303, B4318, B4330, B4347, B4361, B4365, B4367, B4371, B4380, B4382, B4388, B4392, B4397, B4417, B4427, B4429, B4449, B4459, B4461, B4466, B4486, B4496, B4498, B4516, B4526, B4530, B4532, B4534;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4271: goto B4271;
      4281: goto B4281;
      4283: goto B4283;
      4288: goto B4288;
      4292: goto B4292;
      4294: goto B4294;
      4298: goto B4298;
      4301: goto B4301;
      4303: goto B4303;
      4318: goto B4318;
      4330: goto B4330;
      4347: goto B4347;
      4361: goto B4361;
      4365: goto B4365;
      4367: goto B4367;
      4371: goto B4371;
      4380: goto B4380;
      4382: goto B4382;
      4388: goto B4388;
      4392: goto B4392;
      4397: goto B4397;
      4417: goto B4417;
      4427: goto B4427;
      4429: goto B4429;
      4449: goto B4449;
      4459: goto B4459;
      4461: goto B4461;
      4466: goto B4466;
      4486: goto B4486;
      4496: goto B4496;
      4498: goto B4498;
      4516: goto B4516;
      4526: goto B4526;
      4530: goto B4530;
      4532: goto B4532;
      4534: goto B4534;
    else D.Trap('invalid continuation') end;
  B4271:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(4283); goto B4283 end else begin D.Step(4281); goto B4281 end;
  B4281:
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(4283); goto B4283 end;
  B4283:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4292); goto B4292 end else begin D.Step(4288); goto B4288 end;
  B4288:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(4294); goto B4294 end;
  B4292:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(4294); goto B4294 end;
  B4294:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4371); goto B4371 end else begin D.Step(4298); goto B4298 end;
  B4298:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 4301;
    D.Enter(4,D.Frame^);
    Exit;
  B4301:
    D.ResultWord(1);
    PC := 4303;
    D.Enter(6,D.Frame^);
    Exit;
  B4303:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Global(7)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 4318;
    D.Invoke(D.Target(8),8);
    Exit;
  B4318:
    v1 := D.Pool()+337;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4330;
    D.Invoke(D.Target(8),5);
    Exit;
  B4330:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 4347;
    D.Invoke(D.Target(8),8);
    Exit;
  B4347:
    v1 := D.Pool()+339;
    v2 := D.Reserve(0);
    v3 := D.Pool()+341;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4361;
    D.Invoke(D.Target(8),5);
    Exit;
  B4361:
    D.Release(1);
    D.ResultWord(0);
    PC := 4365;
    D.Enter(4,D.Frame^);
    Exit;
  B4365:
    D.ResultWord(0);
    PC := 4367;
    D.Enter(6,D.Frame^);
    Exit;
  B4367:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4371:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (33));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.ResultWord(1);
    PC := 4380;
    D.Enter(4,D.Frame^);
    Exit;
  B4380:
    D.ResultWord(1);
    PC := 4382;
    D.Enter(6,D.Frame^);
    Exit;
  B4382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(4530); goto B4530 end else begin D.Step(4388); goto B4388 end;
  B4388:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(4461); goto B4461 end else begin D.Step(4392); goto B4392 end;
  B4392:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4429); goto B4429 end else begin D.Step(4397); goto B4397 end;
  B4397:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Check(Int64(v11)+32);
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := LongInt(Int64(v12) - (v14));
    D.ResultWord(v7);
    D.ResultWord(v15);
    PC := 4417;
    D.Invoke(D.Target(8),8);
    Exit;
  B4417:
    v1 := D.Pool()+342;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4427;
    D.Invoke(D.Target(8),5);
    Exit;
  B4427:
    begin D.Step(4526); goto B4526 end;
  B4429:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := LongInt(Int64(v14) - (1));
    D.ResultWord(v7);
    D.ResultWord(v15);
    PC := 4449;
    D.Invoke(D.Target(8),8);
    Exit;
  B4449:
    v1 := D.Pool()+343;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4459;
    D.Invoke(D.Target(8),5);
    Exit;
  B4459:
    begin D.Step(4526); goto B4526 end;
  B4461:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4498); goto B4498 end else begin D.Step(4466); goto B4466 end;
  B4466:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Check(Int64(v11)+32);
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := LongInt(Int64(v12) - (v14));
    D.ResultWord(v7);
    D.ResultWord(v15);
    PC := 4486;
    D.Invoke(D.Target(8),8);
    Exit;
  B4486:
    v1 := D.Pool()+344;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4496;
    D.Invoke(D.Target(8),5);
    Exit;
  B4496:
    begin D.Step(4526); goto B4526 end;
  B4498:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v11) + (v13));
    D.ResultWord(v7);
    D.ResultWord(v14);
    PC := 4516;
    D.Invoke(D.Target(8),8);
    Exit;
  B4516:
    v1 := D.Pool()+345;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4526;
    D.Invoke(D.Target(8),5);
    Exit;
  B4526:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4382); goto B4382 end;
  B4530:
    D.ResultWord(0);
    PC := 4532;
    D.Enter(4,D.Frame^);
    Exit;
  B4532:
    D.ResultWord(0);
    PC := 4534;
    D.Enter(6,D.Frame^);
    Exit;
  B4534:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B4535, B4548, B4571, B4576, B4582, B4590, B4598, B4612, B4618, B4625, B4631, B4646, B4650;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      4535: goto B4535;
      4548: goto B4548;
      4571: goto B4571;
      4576: goto B4576;
      4582: goto B4582;
      4590: goto B4590;
      4598: goto B4598;
      4612: goto B4612;
      4618: goto B4618;
      4625: goto B4625;
      4631: goto B4631;
      4646: goto B4646;
      4650: goto B4650;
    else D.Trap('invalid continuation') end;
  B4535:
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
    PC := 4548;
    D.Enter(27,D.Frame^);
    Exit;
  B4548:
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
    begin D.Step(4571); goto B4571 end;
  B4571:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4625); goto B4625 end else begin D.Step(4576); goto B4576 end;
  B4576:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(1 < v2);
    if v3=0 then begin D.Step(4625); goto B4625 end else begin D.Step(4582); goto B4582 end;
  B4582:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 < 4095);
    if v3=0 then begin D.Step(4625); goto B4625 end else begin D.Step(4590); goto B4590 end;
  B4590:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(4625); goto B4625 end else begin D.Step(4598); goto B4598 end;
  B4598:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(26)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+16)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := Ord(v4 <= v7);
    if v8=0 then begin D.Step(4625); goto B4625 end else begin D.Step(4612); goto B4612 end;
  B4612:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.ResultWord(v3);
    PC := 4618;
    D.Enter(27,D.Frame^);
    Exit;
  B4618:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+10)] := v2;
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(4571); goto B4571 end;
  B4625:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4631;
    D.Enter(18,D.Frame^);
    Exit;
  B4631:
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
    if v10=0 then begin D.Step(4650); goto B4650 end else begin D.Step(4646); goto B4646 end;
  B4646:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    D.Words[D.Check(Int64(v1)+13)] := v3;
    begin D.Step(4650); goto B4650 end;
  B4650:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B4651, B4682, B4683, B4692, B4707, B4713, B4726, B4731, B4737, B4739, B4744, B4771, B4776, B4787, B4788, B4804, B4807, B4815, B4816, B4837, B4840, B4861, B4866, B4873, B4875, B4884, B4894, B4903, B4908, B4922, B4941, B4946, B4959, B4964, B4981, B4988, B5002, B5003, B5020, B5028, B5031, B5045, B5046, B5050, B5059, B5061, B5067, B5072, B5079, B5090, B5092, B5106, B5107, B5117, B5126, B5138, B5143, B5144;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4651: goto B4651;
      4682: goto B4682;
      4683: goto B4683;
      4692: goto B4692;
      4707: goto B4707;
      4713: goto B4713;
      4726: goto B4726;
      4731: goto B4731;
      4737: goto B4737;
      4739: goto B4739;
      4744: goto B4744;
      4771: goto B4771;
      4776: goto B4776;
      4787: goto B4787;
      4788: goto B4788;
      4804: goto B4804;
      4807: goto B4807;
      4815: goto B4815;
      4816: goto B4816;
      4837: goto B4837;
      4840: goto B4840;
      4861: goto B4861;
      4866: goto B4866;
      4873: goto B4873;
      4875: goto B4875;
      4884: goto B4884;
      4894: goto B4894;
      4903: goto B4903;
      4908: goto B4908;
      4922: goto B4922;
      4941: goto B4941;
      4946: goto B4946;
      4959: goto B4959;
      4964: goto B4964;
      4981: goto B4981;
      4988: goto B4988;
      5002: goto B5002;
      5003: goto B5003;
      5020: goto B5020;
      5028: goto B5028;
      5031: goto B5031;
      5045: goto B5045;
      5046: goto B5046;
      5050: goto B5050;
      5059: goto B5059;
      5061: goto B5061;
      5067: goto B5067;
      5072: goto B5072;
      5079: goto B5079;
      5090: goto B5090;
      5092: goto B5092;
      5106: goto B5106;
      5107: goto B5107;
      5117: goto B5117;
      5126: goto B5126;
      5138: goto B5138;
      5143: goto B5143;
      5144: goto B5144;
    else D.Trap('invalid continuation') end;
  B4651:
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
    if v10=0 then begin D.Step(4683); goto B4683 end else begin D.Step(4682); goto B4682 end;
  B4682:
    D.ReturnFrame();
    Exit;
  B4683:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 4692;
    D.Enter(40,D.Frame^);
    Exit;
  B4692:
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
    PC := 4707;
    D.Enter(44,D.Frame^);
    Exit;
  B4707:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 4713;
    D.Enter(42,D.Frame^);
    Exit;
  B4713:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Pool()+475;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 4726;
    D.Invoke(D.Target(3),1);
    Exit;
  B4726:
    v1 := D.ExternalWord(D.Target(3),8);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4737); goto B4737 end end else begin D.Step(4731); goto B4731 end;
  B4731:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := Ord(v1 = 137);
    D.ResultWord(v2);
    begin D.Step(4737); goto B4737 end;
  B4737:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4788); goto B4788 end else begin D.Step(4739); goto B4739 end;
  B4739:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4744;
    D.Invoke(D.Target(3),3);
    Exit;
  B4744:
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
    PC := 4771;
    D.Enter(3,D.Frame^);
    Exit;
  B4771:
    D.Release(4);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4788); goto B4788 end else begin D.Step(4776); goto B4776 end;
  B4776:
    v1 := D.Pool()+487;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4787;
    D.Enter(44,D.Frame^);
    Exit;
  B4787:
    D.ReturnFrame();
    Exit;
  B4788:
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
    PC := 4804;
    D.Invoke(D.Target(3),2);
    Exit;
  B4804:
    D.Release(1);
    PC := 4807;
    D.Enter(8,D.Frame^);
    Exit;
  B4807:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 4815;
    D.Invoke(D.Target(3),28);
    Exit;
  B4815:
    PC := 4816;
    D.Enter(8,D.Frame^);
    Exit;
  B4816:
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
    PC := 4837;
    D.Invoke(D.Target(2),3);
    Exit;
  B4837:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5061); goto B5061 end else begin D.Step(4840); goto B4840 end;
  B4840:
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
    PC := 4861;
    D.Invoke(D.Target(2),3);
    Exit;
  B4861:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(1 < v1);
    if v2=0 then begin D.Step(4894); goto B4894 end else begin D.Step(4866); goto B4866 end;
  B4866:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 4095);
    if v2=0 then begin D.Step(4894); goto B4894 end else begin D.Step(4873); goto B4873 end;
  B4873:
    PC := 4875;
    D.Enter(46,D.Frame^);
    Exit;
  B4875:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 4884;
    D.Invoke(D.Target(11),2);
    Exit;
  B4884:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+13)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+11);
    v4 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(4861); goto B4861 end;
  B4894:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    begin D.Step(4903); goto B4903 end;
  B4903:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5028); goto B5028 end else begin D.Step(4908); goto B4908 end;
  B4908:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 >= 32);
    if v5=0 then begin D.Step(4941); goto B4941 end else begin D.Step(4922); goto B4922 end;
  B4922:
    v1 := D.Words[D.Check(D.Frame^+15)];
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
    begin D.Step(4981); goto B4981 end;
  B4941:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 10);
    if v2=0 then begin D.Step(4959); goto B4959 end else begin D.Step(4946); goto B4946 end;
  B4946:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(30);
    v4 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(4981); goto B4981 end;
  B4959:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 13);
    if v2=0 then begin D.Step(4981); goto B4981 end else begin D.Step(4964); goto B4964 end;
  B4964:
    v1 := D.Words[D.Check(D.Frame^+15)];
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
    begin D.Step(4981); goto B4981 end;
  B4981:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 4096);
    if v2=0 then begin D.Step(5020); goto B5020 end else begin D.Step(4988); goto B4988 end;
  B4988:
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
    PC := 5002;
    D.Invoke(D.Target(3),35);
    Exit;
  B5002:
    PC := 5003;
    D.Enter(8,D.Frame^);
    Exit;
  B5003:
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
    PC := 5020;
    D.Enter(44,D.Frame^);
    Exit;
  B5020:
    v1 := D.Check(D.Frame^+14);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(4903); goto B4903 end;
  B5028:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5050); goto B5050 end else begin D.Step(5031); goto B5031 end;
  B5031:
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
    PC := 5045;
    D.Invoke(D.Target(3),35);
    Exit;
  B5045:
    PC := 5046;
    D.Enter(8,D.Frame^);
    Exit;
  B5046:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(5050); goto B5050 end;
  B5050:
    v1 := D.Check(D.Frame^+18);
    v2 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 5059;
    D.Invoke(D.Target(2),3);
    Exit;
  B5059:
    begin D.Step(5117); goto B5117 end;
  B5061:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(5067); goto B5067 end;
  B5067:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(1 < v1);
    if v2=0 then begin D.Step(5117); goto B5117 end else begin D.Step(5072); goto B5072 end;
  B5072:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 4095);
    if v2=0 then begin D.Step(5117); goto B5117 end else begin D.Step(5079); goto B5079 end;
  B5079:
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
    PC := 5090;
    D.Enter(44,D.Frame^);
    Exit;
  B5090:
    PC := 5092;
    D.Enter(46,D.Frame^);
    Exit;
  B5092:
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
    PC := 5106;
    D.Invoke(D.Target(3),35);
    Exit;
  B5106:
    PC := 5107;
    D.Enter(8,D.Frame^);
    Exit;
  B5107:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+13)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+11);
    v4 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(5067); goto B5067 end;
  B5117:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 5126;
    D.Invoke(D.Target(2),3);
    Exit;
  B5126:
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
    PC := 5138;
    D.Enter(44,D.Frame^);
    Exit;
  B5138:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5143;
    D.Invoke(D.Target(3),3);
    Exit;
  B5143:
    PC := 5144;
    D.Enter(8,D.Frame^);
    Exit;
  B5144:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B5145, B5160, B5183, B5189, B5195, B5203, B5213, B5228, B5234, B5242;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      5145: goto B5145;
      5160: goto B5160;
      5183: goto B5183;
      5189: goto B5189;
      5195: goto B5195;
      5203: goto B5203;
      5213: goto B5213;
      5228: goto B5228;
      5234: goto B5234;
      5242: goto B5242;
    else D.Trap('invalid continuation') end;
  B5145:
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
    PC := 5160;
    D.Enter(27,D.Frame^);
    Exit;
  B5160:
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
    begin D.Step(5183); goto B5183 end;
  B5183:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(5242); goto B5242 end else begin D.Step(5189); goto B5189 end;
  B5189:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(1 < v2);
    if v3=0 then begin D.Step(5242); goto B5242 end else begin D.Step(5195); goto B5195 end;
  B5195:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 < 4095);
    if v3=0 then begin D.Step(5242); goto B5242 end else begin D.Step(5203); goto B5203 end;
  B5203:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := Ord(v5 = v7);
    if v8=0 then begin D.Step(5242); goto B5242 end else begin D.Step(5213); goto B5213 end;
  B5213:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(26)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+21)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := Ord(v5 <= v8);
    if v9=0 then begin D.Step(5242); goto B5242 end else begin D.Step(5228); goto B5228 end;
  B5228:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.ResultWord(v3);
    PC := 5234;
    D.Enter(27,D.Frame^);
    Exit;
  B5234:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+12)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (14));
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(5183); goto B5183 end;
  B5242:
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
  label B5251, B5286, B5287, B5296, B5307, B5318, B5330, B5336, B5354, B5357, B5365, B5366, B5372, B5375, B5383, B5385, B5412, B5417, B5428, B5433, B5434, B5438, B5442, B5449, B5451, B5453, B5455, B5460, B5463, B5480, B5487, B5488, B5498, B5515, B5522, B5523, B5526, B5540, B5556, B5557, B5570, B5598, B5603, B5614, B5617, B5628, B5641, B5652, B5663, B5678, B5681, B5698, B5705, B5706, B5713, B5732, B5735, B5748, B5754, B5768, B5788, B5794, B5799, B5803, B5808, B5819, B5821, B5838, B5844, B5846, B5864, B5877, B5895, B5901, B5907, B5909, B5927, B5935, B5938, B5944, B5948, B5961, B5963, B5970, B5976, B5987, B5989, B5996, B6002, B6006, B6022, B6023, B6029, B6041, B6045, B6054;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      5251: goto B5251;
      5286: goto B5286;
      5287: goto B5287;
      5296: goto B5296;
      5307: goto B5307;
      5318: goto B5318;
      5330: goto B5330;
      5336: goto B5336;
      5354: goto B5354;
      5357: goto B5357;
      5365: goto B5365;
      5366: goto B5366;
      5372: goto B5372;
      5375: goto B5375;
      5383: goto B5383;
      5385: goto B5385;
      5412: goto B5412;
      5417: goto B5417;
      5428: goto B5428;
      5433: goto B5433;
      5434: goto B5434;
      5438: goto B5438;
      5442: goto B5442;
      5449: goto B5449;
      5451: goto B5451;
      5453: goto B5453;
      5455: goto B5455;
      5460: goto B5460;
      5463: goto B5463;
      5480: goto B5480;
      5487: goto B5487;
      5488: goto B5488;
      5498: goto B5498;
      5515: goto B5515;
      5522: goto B5522;
      5523: goto B5523;
      5526: goto B5526;
      5540: goto B5540;
      5556: goto B5556;
      5557: goto B5557;
      5570: goto B5570;
      5598: goto B5598;
      5603: goto B5603;
      5614: goto B5614;
      5617: goto B5617;
      5628: goto B5628;
      5641: goto B5641;
      5652: goto B5652;
      5663: goto B5663;
      5678: goto B5678;
      5681: goto B5681;
      5698: goto B5698;
      5705: goto B5705;
      5706: goto B5706;
      5713: goto B5713;
      5732: goto B5732;
      5735: goto B5735;
      5748: goto B5748;
      5754: goto B5754;
      5768: goto B5768;
      5788: goto B5788;
      5794: goto B5794;
      5799: goto B5799;
      5803: goto B5803;
      5808: goto B5808;
      5819: goto B5819;
      5821: goto B5821;
      5838: goto B5838;
      5844: goto B5844;
      5846: goto B5846;
      5864: goto B5864;
      5877: goto B5877;
      5895: goto B5895;
      5901: goto B5901;
      5907: goto B5907;
      5909: goto B5909;
      5927: goto B5927;
      5935: goto B5935;
      5938: goto B5938;
      5944: goto B5944;
      5948: goto B5948;
      5961: goto B5961;
      5963: goto B5963;
      5970: goto B5970;
      5976: goto B5976;
      5987: goto B5987;
      5989: goto B5989;
      5996: goto B5996;
      6002: goto B6002;
      6006: goto B6006;
      6022: goto B6022;
      6023: goto B6023;
      6029: goto B6029;
      6041: goto B6041;
      6045: goto B6045;
      6054: goto B6054;
    else D.Trap('invalid continuation') end;
  B5251:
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
    v8 := D.Pool()+489;
    D.CompareText(v7,v8,v9,v10);
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(5287); goto B5287 end else begin D.Step(5286); goto B5286 end;
  B5286:
    D.ReturnFrame();
    Exit;
  B5287:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 5296;
    D.Enter(41,D.Frame^);
    Exit;
  B5296:
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+24)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 5307;
    D.Enter(43,D.Frame^);
    Exit;
  B5307:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5318;
    D.Enter(44,D.Frame^);
    Exit;
  B5318:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+490;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 5330;
    D.Invoke(D.Target(3),1);
    Exit;
  B5330:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5357); goto B5357 end else begin D.Step(5336); goto B5336 end;
  B5336:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Pool()+491;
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
    PC := 5354;
    D.Enter(2,D.Frame^);
    Exit;
  B5354:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B5357:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 5365;
    D.Invoke(D.Target(3),28);
    Exit;
  B5365:
    PC := 5366;
    D.Enter(8,D.Frame^);
    Exit;
  B5366:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    PC := 5372;
    D.Invoke(D.Target(3),18);
    Exit;
  B5372:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    PC := 5375;
    D.Enter(8,D.Frame^);
    Exit;
  B5375:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 5383;
    D.Enter(39,D.Frame^);
    Exit;
  B5383:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5455); goto B5455 end else begin D.Step(5385); goto B5385 end;
  B5385:
    v1 := D.Reserve(4);
    v2 := D.Pool()+494;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 23;
    v3 := D.Words[D.Check(D.Frame^+24)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 31;
    v4 := D.Pool()+500;
    v5 := D.Pool()+503;
    D.ResultWord(v4);
    D.ResultWord(11);
    D.ResultWord(v5);
    D.ResultWord(6);
    PC := 5412;
    D.Enter(3,D.Frame^);
    Exit;
  B5412:
    D.Release(4);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5434); goto B5434 end else begin D.Step(5417); goto B5417 end;
  B5417:
    v1 := D.Pool()+505;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5428;
    D.Enter(44,D.Frame^);
    Exit;
  B5428:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 5433;
    D.Invoke(D.Target(3),3);
    Exit;
  B5433:
    D.ReturnFrame();
    Exit;
  B5434:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5438;
    D.Enter(34,D.Frame^);
    Exit;
  B5438:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    PC := 5442;
    D.Enter(29,D.Frame^);
    Exit;
  B5442:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5449;
    D.Enter(36,D.Frame^);
    Exit;
  B5449:
    PC := 5451;
    D.Enter(38,D.Frame^);
    Exit;
  B5451:
    PC := 5453;
    D.Enter(32,D.Frame^);
    Exit;
  B5453:
    begin D.Step(5488); goto B5488 end;
  B5455:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5460;
    D.Enter(35,D.Frame^);
    Exit;
  B5460:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5488); goto B5488 end else begin D.Step(5463); goto B5463 end;
  B5463:
    v1 := D.Pool()+506;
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
    PC := 5480;
    D.Enter(2,D.Frame^);
    Exit;
  B5480:
    D.Release(1);
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 5487;
    D.Invoke(D.Target(3),3);
    Exit;
  B5487:
    D.ReturnFrame();
    Exit;
  B5488:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(5523); goto B5523 end else begin D.Step(5498); goto B5498 end;
  B5498:
    v1 := D.Pool()+512;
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
    PC := 5515;
    D.Enter(2,D.Frame^);
    Exit;
  B5515:
    D.Release(1);
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 5522;
    D.Invoke(D.Target(3),3);
    Exit;
  B5522:
    D.ReturnFrame();
    Exit;
  B5523:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5663); goto B5663 end else begin D.Step(5526); goto B5526 end;
  B5526:
    v1 := D.Check(D.Frame^+22);
    v2 := D.Check(D.Frame^+23);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 5540;
    D.Invoke(D.Target(2),3);
    Exit;
  B5540:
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
    PC := 5556;
    D.Invoke(D.Target(3),34);
    Exit;
  B5556:
    PC := 5557;
    D.Enter(8,D.Frame^);
    Exit;
  B5557:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(D.Frame^+25)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5598); goto B5598 end else begin D.Step(5570); goto B5570 end;
  B5570:
    v1 := D.Words[D.Check(D.Frame^+22)];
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
    if v13=0 then begin D.Step(5570); goto B5570 end else begin D.Step(5598); goto B5598 end;
  B5598:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5663); goto B5663 end else begin D.Step(5603); goto B5603 end;
  B5603:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(D.Frame^+23)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(5617); goto B5617 end else begin D.Step(5614); goto B5614 end;
  B5614:
    v1 := D.Check(D.Frame^+19);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(5617); goto B5617 end;
  B5617:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(D.Frame^+25)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(5663); goto B5663 end else begin D.Step(5628); goto B5628 end;
  B5628:
    v1 := D.Check(D.Frame^+19);
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+23)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    v6 := Ord(v5 = 10);
    D.ResultWord(v1);
    if v6=0 then begin D.ResultWord(0); begin D.Step(5652); goto B5652 end end else begin D.Step(5641); goto B5641 end;
  B5641:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+23)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 13);
    D.ResultWord(v6);
    begin D.Step(5652); goto B5652 end;
  B5652:
    v1 := D.Argument();
    v2 := D.Argument();
    Inc(D.Words[D.Check(v2)],v1);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+25)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(5628); goto B5628 end else begin D.Step(5663); goto B5663 end;
  B5663:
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
    PC := 5678;
    D.Enter(30,D.Frame^);
    Exit;
  B5678:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5706); goto B5706 end else begin D.Step(5681); goto B5681 end;
  B5681:
    v1 := D.Pool()+517;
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
    PC := 5698;
    D.Enter(2,D.Frame^);
    Exit;
  B5698:
    D.Release(1);
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 5705;
    D.Invoke(D.Target(3),3);
    Exit;
  B5705:
    D.ReturnFrame();
    Exit;
  B5706:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+24)];
    D.ForwardWords(v1,v2,8);
    PC := 5713;
    D.Enter(32,D.Frame^);
    Exit;
  B5713:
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
    PC := 5732;
    D.Invoke(D.Target(2),3);
    Exit;
  B5732:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5963); goto B5963 end else begin D.Step(5735); goto B5735 end;
  B5735:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    PC := 5748;
    D.Enter(48,D.Frame^);
    Exit;
  B5748:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5935); goto B5935 end else begin D.Step(5754); goto B5754 end;
  B5754:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+23)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 >= 32);
    if v5=0 then begin D.Step(5788); goto B5788 end else begin D.Step(5768); goto B5768 end;
  B5768:
    v1 := D.Words[D.Check(D.Frame^+20)];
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
    begin D.Step(5895); goto B5895 end;
  B5788:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 30);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5819); goto B5819 end end else begin D.Step(5794); goto B5794 end;
  B5794:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 10);
    if v2=0 then begin D.Step(5877); goto B5877 end else begin D.Step(5799); goto B5799 end;
  B5799:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5819); goto B5819 end end else begin D.Step(5803); goto B5803 end;
  B5803:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5877); goto B5877 end else begin D.Step(5808); goto B5808 end;
  B5808:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+23)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 13);
    D.ResultWord(v6);
    begin D.Step(5819); goto B5819 end;
  B5819:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5877); goto B5877 end else begin D.Step(5821); goto B5821 end;
  B5821:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(13);
    v4 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(5864); goto B5864 end else begin D.Step(5838); goto B5838 end;
  B5838:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5844;
    D.Enter(20,D.Frame^);
    Exit;
  B5844:
    PC := 5846;
    D.Enter(48,D.Frame^);
    Exit;
  B5846:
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
    PC := 5864;
    D.Enter(44,D.Frame^);
    Exit;
  B5864:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(10);
    v4 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(5895); goto B5895 end;
  B5877:
    v1 := D.Words[D.Check(D.Frame^+20)];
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
    begin D.Step(5895); goto B5895 end;
  B5895:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5927); goto B5927 end else begin D.Step(5901); goto B5901 end;
  B5901:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5907;
    D.Enter(20,D.Frame^);
    Exit;
  B5907:
    PC := 5909;
    D.Enter(48,D.Frame^);
    Exit;
  B5909:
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
    PC := 5927;
    D.Enter(44,D.Frame^);
    Exit;
  B5927:
    v1 := D.Check(D.Frame^+17);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(5748); goto B5748 end;
  B5935:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(5948); goto B5948 end else begin D.Step(5938); goto B5938 end;
  B5938:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5944;
    D.Enter(20,D.Frame^);
    Exit;
  B5944:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(5948); goto B5948 end;
  B5948:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Check(D.Frame^+22);
    v4 := D.Check(D.Frame^+23);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 5961;
    D.Invoke(D.Target(2),3);
    Exit;
  B5961:
    begin D.Step(6045); goto B6045 end;
  B5963:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    begin D.Step(5970); goto B5970 end;
  B5970:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6041); goto B6041 end else begin D.Step(5976); goto B5976 end;
  B5976:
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
    PC := 5987;
    D.Enter(44,D.Frame^);
    Exit;
  B5987:
    PC := 5989;
    D.Enter(48,D.Frame^);
    Exit;
  B5989:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(6002); goto B6002 end else begin D.Step(5996); goto B5996 end;
  B5996:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    begin D.Step(6006); goto B6006 end;
  B6002:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    begin D.Step(6006); goto B6006 end;
  B6006:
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
    PC := 6022;
    D.Invoke(D.Target(3),34);
    Exit;
  B6022:
    PC := 6023;
    D.Enter(8,D.Frame^);
    Exit;
  B6023:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6029;
    D.Enter(20,D.Frame^);
    Exit;
  B6029:
    v1 := D.Check(D.Frame^+19);
    v2 := D.Words[D.Check(D.Frame^+17)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+15);
    v4 := D.Words[D.Check(D.Frame^+17)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(5970); goto B5970 end;
  B6041:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+9)] := v3;
    begin D.Step(6045); goto B6045 end;
  B6045:
    v1 := D.Check(D.Frame^+20);
    v2 := D.Check(D.Frame^+21);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6054;
    D.Invoke(D.Target(2),3);
    Exit;
  B6054:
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
    PC := 6066;
    D.Enter(44,D.Frame^);
    Exit;
  end;
  procedure Routine47_1;
  label B6066, B6071, B6072, B6076, B6078;
  var v1, v2: LongInt;
  begin
    case PC of
      6066: goto B6066;
      6071: goto B6071;
      6072: goto B6072;
      6076: goto B6076;
      6078: goto B6078;
    else D.Trap('invalid continuation') end;
  B6066:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 6071;
    D.Invoke(D.Target(3),3);
    Exit;
  B6071:
    PC := 6072;
    D.Enter(8,D.Frame^);
    Exit;
  B6072:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6076;
    D.Enter(36,D.Frame^);
    Exit;
  B6076:
    PC := 6078;
    D.Enter(38,D.Frame^);
    Exit;
  B6078:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B6079, B6091, B6115, B6118, B6127, B6162, B6165, B6213;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      6079: goto B6079;
      6091: goto B6091;
      6115: goto B6115;
      6118: goto B6118;
      6127: goto B6127;
      6162: goto B6162;
      6165: goto B6165;
      6213: goto B6213;
    else D.Trap('invalid continuation') end;
  B6079:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 999);
    if v5=0 then begin D.Step(6118); goto B6118 end else begin D.Step(6091); goto B6091 end;
  B6091:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+522;
    D.ResultWord(v5);
    D.ResultWord(4);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 6115;
    D.Invoke(D.Target(6),4);
    Exit;
  B6115:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B6118:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 999999);
    if v2=0 then begin D.Step(6165); goto B6165 end else begin D.Step(6127); goto B6127 end;
  B6127:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+524;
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
    PC := 6162;
    D.Invoke(D.Target(6),4);
    Exit;
  B6162:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  B6165:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+527;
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
    PC := 6213;
    D.Invoke(D.Target(6),4);
    Exit;
  B6213:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B6216, B6242, B6245, B6251, B6258, B6288, B6292, B6298, B6305, B6330, B6334, B6352, B6354, B6366, B6370;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      6216: goto B6216;
      6242: goto B6242;
      6245: goto B6245;
      6251: goto B6251;
      6258: goto B6258;
      6288: goto B6288;
      6292: goto B6292;
      6298: goto B6298;
      6305: goto B6305;
      6330: goto B6330;
      6334: goto B6334;
      6352: goto B6352;
      6354: goto B6354;
      6366: goto B6366;
      6370: goto B6370;
    else D.Trap('invalid continuation') end;
  B6216:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v6) + (v9));
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v14) + (1));
    D.ResultWord(v11);
    D.ResultWord(v15);
    PC := 6242;
    D.Invoke(D.Target(8),8);
    Exit;
  B6242:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 6245;
    D.Enter(4,D.Frame^);
    Exit;
  B6245:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(6292); goto B6292 end else begin D.Step(6251); goto B6251 end;
  B6251:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 6258;
    D.Enter(49,D.Frame^);
    Exit;
  B6258:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+531;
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
    PC := 6288;
    D.Invoke(D.Target(6),4);
    Exit;
  B6288:
    D.Release(4);
    begin D.Step(6354); goto B6354 end;
  B6292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6334); goto B6334 end else begin D.Step(6298); goto B6298 end;
  B6298:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 6305;
    D.Enter(49,D.Frame^);
    Exit;
  B6305:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+537;
    D.ResultWord(v4);
    D.ResultWord(13);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 6330;
    D.Invoke(D.Target(6),4);
    Exit;
  B6330:
    D.Release(3);
    begin D.Step(6354); goto B6354 end;
  B6334:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.Pool()+541;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6352;
    D.Invoke(D.Target(6),4);
    Exit;
  B6352:
    D.Release(2);
    begin D.Step(6354); goto B6354 end;
  B6354:
    v1 := D.Pool()+544;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6366;
    D.Invoke(D.Target(8),5);
    Exit;
  B6366:
    D.Release(1);
    D.ResultWord(0);
    PC := 6370;
    D.Enter(4,D.Frame^);
    Exit;
  B6370:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B6371, B6385, B6386, B6390, B6395;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6371: goto B6371;
      6385: goto B6385;
      6386: goto B6386;
      6390: goto B6390;
      6395: goto B6395;
    else D.Trap('invalid continuation') end;
  B6371:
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
    PC := 6385;
    D.Invoke(D.Target(3),26);
    Exit;
  B6385:
    PC := 6386;
    D.Enter(8,D.Frame^);
    Exit;
  B6386:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 6390;
    D.Enter(31,D.Frame^);
    Exit;
  B6390:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 6395;
    D.Enter(50,D.Frame^);
    Exit;
  B6395:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B6396, B6418, B6420, B6424, B6430, B6446, B6451, B6477, B6482, B6507, B6512, B6514, B6539, B6544, B6546, B6552, B6559, B6568, B6570, B6572, B6577, B6592, B6601, B6609, B6628, B6633, B6639, B6642, B6671, B6675, B6704, B6706, B6730, B6735, B6737, B6742, B6744, B6750, B6760, B6765, B6775, B6778, B6780, B6790, B6793, B6798, B6803, B6814, B6816, B6827;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6396: goto B6396;
      6418: goto B6418;
      6420: goto B6420;
      6424: goto B6424;
      6430: goto B6430;
      6446: goto B6446;
      6451: goto B6451;
      6477: goto B6477;
      6482: goto B6482;
      6507: goto B6507;
      6512: goto B6512;
      6514: goto B6514;
      6539: goto B6539;
      6544: goto B6544;
      6546: goto B6546;
      6552: goto B6552;
      6559: goto B6559;
      6568: goto B6568;
      6570: goto B6570;
      6572: goto B6572;
      6577: goto B6577;
      6592: goto B6592;
      6601: goto B6601;
      6609: goto B6609;
      6628: goto B6628;
      6633: goto B6633;
      6639: goto B6639;
      6642: goto B6642;
      6671: goto B6671;
      6675: goto B6675;
      6704: goto B6704;
      6706: goto B6706;
      6730: goto B6730;
      6735: goto B6735;
      6737: goto B6737;
      6742: goto B6742;
      6744: goto B6744;
      6750: goto B6750;
      6760: goto B6760;
      6765: goto B6765;
      6775: goto B6775;
      6778: goto B6778;
      6780: goto B6780;
      6790: goto B6790;
      6793: goto B6793;
      6798: goto B6798;
      6803: goto B6803;
      6814: goto B6814;
      6816: goto B6816;
      6827: goto B6827;
    else D.Trap('invalid continuation') end;
  B6396:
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
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := Ord(v7 < 0);
    if v8=0 then begin D.Step(6420); goto B6420 end else begin D.Step(6418); goto B6418 end;
  B6418:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6420:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(6424); goto B6424 end;
  B6424:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(6446); goto B6446 end else begin D.Step(6430); goto B6430 end;
  B6430:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Global(7)];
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
    begin D.Step(6424); goto B6424 end;
  B6446:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6546); goto B6546 end else begin D.Step(6451); goto B6451 end;
  B6451:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+547;
    D.ResultWord(v4);
    D.ResultWord(23);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 6477;
    D.Invoke(D.Target(6),4);
    Exit;
  B6477:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(6514); goto B6514 end else begin D.Step(6482); goto B6482 end;
  B6482:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+553;
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 6;
    v4 := D.Pool()+555;
    v5 := D.Pool()+557;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 6507;
    D.Enter(3,D.Frame^);
    Exit;
  B6507:
    D.Release(4);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6737); goto B6737 end else begin D.Step(6512); goto B6512 end;
  B6512:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6514:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+559;
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 5;
    v4 := D.Pool()+561;
    v5 := D.Pool()+563;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 6539;
    D.Enter(3,D.Frame^);
    Exit;
  B6539:
    D.Release(4);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6737); goto B6737 end else begin D.Step(6544); goto B6544 end;
  B6544:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6546:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6568); goto B6568 end end else begin D.Step(6552); goto B6552 end;
  B6552:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(6572); goto B6572 end else begin D.Step(6559); goto B6559 end;
  B6559:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.ResultWord(v8);
    begin D.Step(6568); goto B6568 end;
  B6568:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6572); goto B6572 end else begin D.Step(6570); goto B6570 end;
  B6570:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6572:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6609); goto B6609 end else begin D.Step(6577); goto B6577 end;
  B6577:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*13);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v8);
    D.ResultWord(31);
    PC := 6592;
    D.Enter(40,D.Frame^);
    Exit;
  B6592:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v1,v2,8);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 6601;
    D.Enter(42,D.Frame^);
    Exit;
  B6601:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+565;
    D.ForwardWords(v1,v2,2);
    begin D.Step(6639); goto B6639 end;
  B6609:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Global(7)];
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
    PC := 6628;
    D.Enter(41,D.Frame^);
    Exit;
  B6628:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 6633;
    D.Enter(43,D.Frame^);
    Exit;
  B6633:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+567;
    D.ForwardWords(v1,v2,3);
    begin D.Step(6639); goto B6639 end;
  B6639:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(6675); goto B6675 end else begin D.Step(6642); goto B6642 end;
  B6642:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+570;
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
    PC := 6671;
    D.Invoke(D.Target(6),4);
    Exit;
  B6671:
    D.Release(4);
    begin D.Step(6706); goto B6706 end;
  B6675:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+577;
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
    PC := 6704;
    D.Invoke(D.Target(6),4);
    Exit;
  B6704:
    D.Release(4);
    begin D.Step(6706); goto B6706 end;
  B6706:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 31;
    v4 := D.Pool()+584;
    v5 := D.Pool()+586;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 6730;
    D.Enter(3,D.Frame^);
    Exit;
  B6730:
    D.Release(4);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6737); goto B6737 end else begin D.Step(6735); goto B6735 end;
  B6735:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6737:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6798); goto B6798 end else begin D.Step(6742); goto B6742 end;
  B6742:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(6744); goto B6744 end;
  B6744:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(6827); goto B6827 end else begin D.Step(6750); goto B6750 end;
  B6750:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    v7 := D.Words[D.Check(Int64(v6)+12)];
    if v7=0 then begin D.Step(6793); goto B6793 end else begin D.Step(6760); goto B6760 end;
  B6760:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6780); goto B6780 end else begin D.Step(6765); goto B6765 end;
  B6765:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6775;
    D.Enter(45,D.Frame^);
    Exit;
  B6775:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 6778;
    D.Enter(52,D.Frame^);
    Exit;
  B6778:
    begin D.Step(6793); goto B6793 end;
  B6780:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6790;
    D.Enter(47,D.Frame^);
    Exit;
  B6790:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 6793;
    D.Enter(52,D.Frame^);
    Exit;
  B6793:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6744); goto B6744 end;
  B6798:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6816); goto B6816 end else begin D.Step(6803); goto B6803 end;
  B6803:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 6814;
    D.Enter(45,D.Frame^);
    Exit;
  B6814:
    begin D.Step(6827); goto B6827 end;
  B6816:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 6827;
    D.Enter(47,D.Frame^);
    Exit;
  B6827:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B6829, B6843, B6846, B6862, B6865, B6869, B6873, B6874, B6883, B6887, B6889, B6891;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6829: goto B6829;
      6843: goto B6843;
      6846: goto B6846;
      6862: goto B6862;
      6865: goto B6865;
      6869: goto B6869;
      6873: goto B6873;
      6874: goto B6874;
      6883: goto B6883;
      6887: goto B6887;
      6889: goto B6889;
      6891: goto B6891;
    else D.Trap('invalid continuation') end;
  B6829:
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
    PC := 6843;
    D.Enter(39,D.Frame^);
    Exit;
  B6843:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6865); goto B6865 end else begin D.Step(6846); goto B6846 end;
  B6846:
    v1 := D.Pool()+588;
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
    PC := 6862;
    D.Enter(2,D.Frame^);
    Exit;
  B6862:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B6865:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6869;
    D.Enter(34,D.Frame^);
    Exit;
  B6869:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(6874); goto B6874 end else begin D.Step(6873); goto B6873 end;
  B6873:
    D.ReturnFrame();
    Exit;
  B6874:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(229);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.ResultWord(v3);
    PC := 6883;
    D.Enter(29,D.Frame^);
    Exit;
  B6883:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6887;
    D.Enter(36,D.Frame^);
    Exit;
  B6887:
    PC := 6889;
    D.Enter(32,D.Frame^);
    Exit;
  B6889:
    PC := 6891;
    D.Enter(38,D.Frame^);
    Exit;
  B6891:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B6892, B6899, B6905, B6923, B6926;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6892: goto B6892;
      6899: goto B6899;
      6905: goto B6905;
      6923: goto B6923;
      6926: goto B6926;
    else D.Trap('invalid continuation') end;
  B6892:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 6899;
    D.Invoke(D.Target(3),7);
    Exit;
  B6899:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6926); goto B6926 end else begin D.Step(6905); goto B6905 end;
  B6905:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Pool()+593;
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
    PC := 6923;
    D.Enter(2,D.Frame^);
    Exit;
  B6923:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B6926:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B6927, B6942, B6944, B6948, B6954, B6970, B6975, B7001, B7028, B7033, B7035, B7041, B7048, B7057, B7059, B7061, B7066, B7081, B7083, B7094, B7120, B7147, B7152, B7154, B7159, B7161, B7167, B7177, B7182, B7191, B7193, B7202, B7207, B7212, B7222, B7224, B7234;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      6927: goto B6927;
      6942: goto B6942;
      6944: goto B6944;
      6948: goto B6948;
      6954: goto B6954;
      6970: goto B6970;
      6975: goto B6975;
      7001: goto B7001;
      7028: goto B7028;
      7033: goto B7033;
      7035: goto B7035;
      7041: goto B7041;
      7048: goto B7048;
      7057: goto B7057;
      7059: goto B7059;
      7061: goto B7061;
      7066: goto B7066;
      7081: goto B7081;
      7083: goto B7083;
      7094: goto B7094;
      7120: goto B7120;
      7147: goto B7147;
      7152: goto B7152;
      7154: goto B7154;
      7159: goto B7159;
      7161: goto B7161;
      7167: goto B7167;
      7177: goto B7177;
      7182: goto B7182;
      7191: goto B7191;
      7193: goto B7193;
      7202: goto B7202;
      7207: goto B7207;
      7212: goto B7212;
      7222: goto B7222;
      7224: goto B7224;
      7234: goto B7234;
    else D.Trap('invalid continuation') end;
  B6927:
    D.Reserve(5);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(6944); goto B6944 end else begin D.Step(6942); goto B6942 end;
  B6942:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6944:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6948); goto B6948 end;
  B6948:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(6970); goto B6970 end else begin D.Step(6954); goto B6954 end;
  B6954:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Global(7)];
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
    begin D.Step(6948); goto B6948 end;
  B6970:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7035); goto B7035 end else begin D.Step(6975); goto B6975 end;
  B6975:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+598;
    D.ResultWord(v4);
    D.ResultWord(26);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 7001;
    D.Invoke(D.Target(6),4);
    Exit;
  B7001:
    D.Release(3);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+605;
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v4 := D.Pool()+606;
    v5 := D.Pool()+608;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 7028;
    D.Enter(3,D.Frame^);
    Exit;
  B7028:
    D.Release(4);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7154); goto B7154 end else begin D.Step(7033); goto B7033 end;
  B7033:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7035:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7057); goto B7057 end end else begin D.Step(7041); goto B7041 end;
  B7041:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(7061); goto B7061 end else begin D.Step(7048); goto B7048 end;
  B7048:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.ResultWord(v8);
    begin D.Step(7057); goto B7057 end;
  B7057:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7061); goto B7061 end else begin D.Step(7059); goto B7059 end;
  B7059:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7061:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(7083); goto B7083 end else begin D.Step(7066); goto B7066 end;
  B7066:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*13);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v8);
    D.ResultWord(31);
    PC := 7081;
    D.Enter(40,D.Frame^);
    Exit;
  B7081:
    begin D.Step(7094); goto B7094 end;
  B7083:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*13);
    D.ForwardWords(v1,v8,8);
    begin D.Step(7094); goto B7094 end;
  B7094:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+610;
    D.ResultWord(v4);
    D.ResultWord(18);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 7120;
    D.Invoke(D.Target(6),4);
    Exit;
  B7120:
    D.Release(3);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+615;
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v4 := D.Pool()+616;
    v5 := D.Pool()+618;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 7147;
    D.Enter(3,D.Frame^);
    Exit;
  B7147:
    D.Release(4);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7154); goto B7154 end else begin D.Step(7152); goto B7152 end;
  B7152:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7154:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7207); goto B7207 end else begin D.Step(7159); goto B7159 end;
  B7159:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(7161); goto B7161 end;
  B7161:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(7234); goto B7234 end else begin D.Step(7167); goto B7167 end;
  B7167:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    v7 := D.Words[D.Check(Int64(v6)+12)];
    if v7=0 then begin D.Step(7202); goto B7202 end else begin D.Step(7177); goto B7177 end;
  B7177:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(7193); goto B7193 end else begin D.Step(7182); goto B7182 end;
  B7182:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    D.ResultWord(v6);
    PC := 7191;
    D.Enter(53,D.Frame^);
    Exit;
  B7191:
    begin D.Step(7202); goto B7202 end;
  B7193:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    D.ResultWord(v6);
    PC := 7202;
    D.Enter(54,D.Frame^);
    Exit;
  B7202:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7161); goto B7161 end;
  B7207:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(7224); goto B7224 end else begin D.Step(7212); goto B7212 end;
  B7212:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    D.ResultWord(v7);
    PC := 7222;
    D.Enter(53,D.Frame^);
    Exit;
  B7222:
    begin D.Step(7234); goto B7234 end;
  B7224:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    D.ResultWord(v7);
    PC := 7234;
    D.Enter(54,D.Frame^);
    Exit;
  B7234:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B7236, B7249, B7251, B7254, B7257, B7259, B7262, B7265, B7273, B7277, B7289, B7303, B7320, B7337, B7345, B7354, B7356;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7236: goto B7236;
      7249: goto B7249;
      7251: goto B7251;
      7254: goto B7254;
      7257: goto B7257;
      7259: goto B7259;
      7262: goto B7262;
      7265: goto B7265;
      7273: goto B7273;
      7277: goto B7277;
      7289: goto B7289;
      7303: goto B7303;
      7320: goto B7320;
      7337: goto B7337;
      7345: goto B7345;
      7354: goto B7354;
      7356: goto B7356;
    else D.Trap('invalid continuation') end;
  B7236:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(52);
    PC := 7249;
    D.Invoke(D.Target(2),3);
    Exit;
  B7249:
    PC := 7251;
    D.Enter(22,D.Frame^);
    Exit;
  B7251:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(7257); goto B7257 end else begin D.Step(7254); goto B7254 end;
  B7254:
    D.Words[D.Global(12)] := 0;
    D.ReturnFrame();
    Exit;
  B7257:
    PC := 7259;
    D.Enter(33,D.Frame^);
    Exit;
  B7259:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(7265); goto B7265 end else begin D.Step(7262); goto B7262 end;
  B7262:
    D.Words[D.Global(12)] := 0;
    D.ReturnFrame();
    Exit;
  B7265:
    v1 := D.Words[D.Global(30)];
    D.ResultWord(v1);
    D.ResultWord(8191);
    PC := 7273;
    D.Invoke(D.Target(11),5);
    Exit;
  B7273:
    v1 := D.Words[D.Global(31)];
    D.ResultWord(v1);
    PC := 7277;
    D.Enter(37,D.Frame^);
    Exit;
  B7277:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(32)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7354); goto B7354 end else begin D.Step(7289); goto B7289 end;
  B7289:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    if v5=0 then begin D.Step(7345); goto B7345 end else begin D.Step(7303); goto B7303 end;
  B7303:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 <> 229);
    if v6=0 then begin D.Step(7345); goto B7345 end else begin D.Step(7320); goto B7320 end;
  B7320:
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
    PC := 7337;
    D.Invoke(D.Target(2),3);
    Exit;
  B7337:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 7345;
    D.Enter(34,D.Frame^);
    Exit;
  B7345:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7289); goto B7289 end else begin D.Step(7354); goto B7354 end;
  B7354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7356;
    D.Enter(9,D.Frame^);
    Exit;
  B7356:
    D.Words[D.Global(12)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B7359, B7371, B7377, B7378, B7380, B7381, B7385, B7393, B7396, B7398, B7399, B7408;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7359: goto B7359;
      7371: goto B7371;
      7377: goto B7377;
      7378: goto B7378;
      7380: goto B7380;
      7381: goto B7381;
      7385: goto B7385;
      7393: goto B7393;
      7396: goto B7396;
      7398: goto B7398;
      7399: goto B7399;
      7408: goto B7408;
    else D.Trap('invalid continuation') end;
  B7359:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(12)] := 0;
    v4 := D.Words[D.Global(11)];
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7378); goto B7378 end end else begin D.Step(7371); goto B7371 end;
  B7371:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7377;
    D.Enter(39,D.Frame^);
    Exit;
  B7377:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(7378); goto B7378 end;
  B7378:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7381); goto B7381 end else begin D.Step(7380); goto B7380 end;
  B7380:
    D.ReturnFrame();
    Exit;
  B7381:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7385;
    D.Enter(34,D.Frame^);
    Exit;
  B7385:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+620;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(7396); goto B7396 end end else begin D.Step(7393); goto B7393 end;
  B7393:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(7396); goto B7396 end;
  B7396:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7399); goto B7399 end else begin D.Step(7398); goto B7398 end;
  B7398:
    D.ReturnFrame();
    Exit;
  B7399:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Global(31)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v4);
    PC := 7408;
    D.Enter(56,D.Frame^);
    Exit;
  B7408:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B7409, B7422, B7427, B7429, B7430, B7477, B7478, B7494, B7505, B7523, B7525, B7529, B7532, B7538, B7562, B7567, B7573, B7575, B7577;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      7409: goto B7409;
      7422: goto B7422;
      7427: goto B7427;
      7429: goto B7429;
      7430: goto B7430;
      7477: goto B7477;
      7478: goto B7478;
      7494: goto B7494;
      7505: goto B7505;
      7523: goto B7523;
      7525: goto B7525;
      7529: goto B7529;
      7532: goto B7532;
      7538: goto B7538;
      7562: goto B7562;
      7567: goto B7567;
      7573: goto B7573;
      7575: goto B7575;
      7577: goto B7577;
    else D.Trap('invalid continuation') end;
  B7409:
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
    if v6<>0 then begin D.ResultWord(1); begin D.Step(7427); goto B7427 end end else begin D.Step(7422); goto B7422 end;
  B7422:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(7427); goto B7427 end;
  B7427:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7430); goto B7430 end else begin D.Step(7429); goto B7429 end;
  B7429:
    D.ReturnFrame();
    Exit;
  B7430:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Int64(v8) - (2));
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v5,v9,kdMod);
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := LongInt(Int64(v14) - (2));
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v11,v15,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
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
    PC := 7477;
    D.Invoke(D.Target(12),13);
    Exit;
  B7477:
    PC := 7478;
    D.Enter(7,D.Frame^);
    Exit;
  B7478:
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
    PC := 7494;
    D.Invoke(D.Target(6),3);
    Exit;
  B7494:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    v8 := D.Words[D.Check(Int64(v7)+8)];
    if v8=0 then begin D.Step(7525); goto B7525 end else begin D.Step(7505); goto B7505 end;
  B7505:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.Pool()+621;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7523;
    D.Invoke(D.Target(6),5);
    Exit;
  B7523:
    D.Release(2);
    begin D.Step(7525); goto B7525 end;
  B7525:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7529;
    D.Enter(12,D.Frame^);
    Exit;
  B7529:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(7538); goto B7538 end else begin D.Step(7532); goto B7532 end;
  B7532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 7538;
    D.Invoke(D.Target(12),32);
    Exit;
  B7538:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+622;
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
    PC := 7562;
    D.Invoke(D.Target(12),18);
    Exit;
  B7562:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(7575); goto B7575 end else begin D.Step(7567); goto B7567 end;
  B7567:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7573;
    D.Invoke(D.Target(12),32);
    Exit;
  B7573:
    D.ResultWord(0);
    PC := 7575;
    D.Enter(6,D.Frame^);
    Exit;
  B7575:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 7577;
    D.Enter(13,D.Frame^);
    Exit;
  B7577:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B7578, B7584, B7588, B7593, B7597;
  var v1: LongInt;
  begin
    case PC of
      7578: goto B7578;
      7584: goto B7584;
      7588: goto B7588;
      7593: goto B7593;
      7597: goto B7597;
    else D.Trap('invalid continuation') end;
  B7578:
    D.Reserve(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 7584;
    D.Invoke(D.Target(12),9);
    Exit;
  B7584:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 7588;
    D.Invoke(D.Target(12),3);
    Exit;
  B7588:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 7593;
    D.Invoke(D.Target(9),1);
    Exit;
  B7593:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 7597;
    D.Invoke(D.Target(12),4);
    Exit;
  B7597:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B7598, B7605, B7609, B7615, B7627, B7633, B7645, B7650, B7655, B7661, B7672, B7677, B7684, B7695, B7700, B7707, B7718, B7722, B7727, B7731, B7733, B7737;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7598: goto B7598;
      7605: goto B7605;
      7609: goto B7609;
      7615: goto B7615;
      7627: goto B7627;
      7633: goto B7633;
      7645: goto B7645;
      7650: goto B7650;
      7655: goto B7655;
      7661: goto B7661;
      7672: goto B7672;
      7677: goto B7677;
      7684: goto B7684;
      7695: goto B7695;
      7700: goto B7700;
      7707: goto B7707;
      7718: goto B7718;
      7722: goto B7722;
      7727: goto B7727;
      7731: goto B7731;
      7733: goto B7733;
      7737: goto B7737;
    else D.Trap('invalid continuation') end;
  B7598:
    D.Reserve(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 7605;
    D.Invoke(D.Target(12),25);
    Exit;
  B7605:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 7609;
    D.Invoke(D.Target(12),9);
    Exit;
  B7609:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(6);
    PC := 7615;
    D.Invoke(D.Target(12),13);
    Exit;
  B7615:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+624;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(35);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7627;
    D.Invoke(D.Target(12),18);
    Exit;
  B7627:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(6);
    PC := 7633;
    D.Invoke(D.Target(12),13);
    Exit;
  B7633:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+633;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(35);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7645;
    D.Invoke(D.Target(12),18);
    Exit;
  B7645:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7650;
    D.Invoke(D.Target(12),34);
    Exit;
  B7650:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 7655;
    D.Invoke(D.Target(12),32);
    Exit;
  B7655:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(9);
    PC := 7661;
    D.Invoke(D.Target(12),13);
    Exit;
  B7661:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+642;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7672;
    D.Invoke(D.Target(12),18);
    Exit;
  B7672:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7677;
    D.Invoke(D.Target(12),34);
    Exit;
  B7677:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(20);
    PC := 7684;
    D.Invoke(D.Target(12),13);
    Exit;
  B7684:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+644;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7695;
    D.Invoke(D.Target(12),18);
    Exit;
  B7695:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7700;
    D.Invoke(D.Target(12),34);
    Exit;
  B7700:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(31);
    PC := 7707;
    D.Invoke(D.Target(12),13);
    Exit;
  B7707:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+646;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7718;
    D.Invoke(D.Target(12),18);
    Exit;
  B7718:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 7722;
    D.Invoke(D.Target(12),3);
    Exit;
  B7722:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 7727;
    D.Invoke(D.Target(9),1);
    Exit;
  B7727:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 7731;
    D.Invoke(D.Target(12),4);
    Exit;
  B7731:
    D.ResultWord(0);
    PC := 7733;
    D.Enter(5,D.Frame^);
    Exit;
  B7733:
    D.ResultWord(0);
    PC := 7737;
    D.Invoke(D.Target(8),12);
    Exit;
  B7737:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B7738, B7744, B7749, B7751, B7752, B7756, B7761, B7780, B7786, B7793, B7799, B7817, B7820, B7826, B7830;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      7738: goto B7738;
      7744: goto B7744;
      7749: goto B7749;
      7751: goto B7751;
      7752: goto B7752;
      7756: goto B7756;
      7761: goto B7761;
      7780: goto B7780;
      7786: goto B7786;
      7793: goto B7793;
      7799: goto B7799;
      7817: goto B7817;
      7820: goto B7820;
      7826: goto B7826;
      7830: goto B7830;
    else D.Trap('invalid continuation') end;
  B7738:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7749); goto B7749 end end else begin D.Step(7744); goto B7744 end;
  B7744:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(7749); goto B7749 end;
  B7749:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7752); goto B7752 end else begin D.Step(7751); goto B7751 end;
  B7751:
    D.ReturnFrame();
    Exit;
  B7752:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7756;
    D.Enter(58,D.Frame^);
    Exit;
  B7756:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7786); goto B7786 end else begin D.Step(7761); goto B7761 end;
  B7761:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v2) + (v5));
    v7 := LongInt(Int64(v6) - (2));
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(Int64(v1)+5)] := v8;
    v9 := D.Words[D.Global(7)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Global(7)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := Ord(v10 > v12);
    if v13=0 then begin D.Step(7826); goto B7826 end else begin D.Step(7780); goto B7780 end;
  B7780:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    begin D.Step(7826); goto B7826 end;
  B7786:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(7799); goto B7799 end else begin D.Step(7793); goto B7793 end;
  B7793:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (5));
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(7826); goto B7826 end;
  B7799:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v5) - (2));
    v7 := SarLongInt(v6,1 and 31);
    v8 := LongInt(Int64(v2) - (v7));
    D.Words[D.Check(Int64(v1)+4)] := v8;
    v9 := D.Words[D.Global(7)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := Ord(v10 < 0);
    if v11=0 then begin D.Step(7820); goto B7820 end else begin D.Step(7817); goto B7817 end;
  B7817:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(7820); goto B7820 end;
  B7820:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (5));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(7)];
    D.ResultWord(v3);
    PC := 7826;
    D.Enter(14,D.Frame^);
    Exit;
  B7826:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 7830;
    D.Enter(58,D.Frame^);
    Exit;
  B7830:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B7831, B7839, B7844, B7846, B7847, B7859, B7860, B7864, B7870, B7878, B7885, B7893, B7902, B7909, B7921, B7924, B7931, B7935;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      7831: goto B7831;
      7839: goto B7839;
      7844: goto B7844;
      7846: goto B7846;
      7847: goto B7847;
      7859: goto B7859;
      7860: goto B7860;
      7864: goto B7864;
      7870: goto B7870;
      7878: goto B7878;
      7885: goto B7885;
      7893: goto B7893;
      7902: goto B7902;
      7909: goto B7909;
      7921: goto B7921;
      7924: goto B7924;
      7931: goto B7931;
      7935: goto B7935;
    else D.Trap('invalid continuation') end;
  B7831:
    D.Reserve(1);
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7844); goto B7844 end end else begin D.Step(7839); goto B7839 end;
  B7839:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(7844); goto B7844 end;
  B7844:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7847); goto B7847 end else begin D.Step(7846); goto B7846 end;
  B7846:
    D.ReturnFrame();
    Exit;
  B7847:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) - (2));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 < v7);
    if v8=0 then begin D.Step(7860); goto B7860 end else begin D.Step(7859); goto B7859 end;
  B7859:
    D.ReturnFrame();
    Exit;
  B7860:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7864;
    D.Enter(58,D.Frame^);
    Exit;
  B7864:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(7893); goto B7893 end else begin D.Step(7870); goto B7870 end;
  B7870:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+5)] := v5;
    begin D.Step(7878); goto B7878 end;
  B7878:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(7931); goto B7931 end else begin D.Step(7885); goto B7885 end;
  B7885:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+5)] := v4;
    begin D.Step(7878); goto B7878 end;
  B7893:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v4 >= v6);
    if v7=0 then begin D.Step(7909); goto B7909 end else begin D.Step(7902); goto B7902 end;
  B7902:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v2)],v3);
    begin D.Step(7931); goto B7931 end;
  B7909:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+4)] := v4;
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(7924); goto B7924 end else begin D.Step(7921); goto B7921 end;
  B7921:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(7924); goto B7924 end;
  B7924:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Global(7)];
    D.ResultWord(v4);
    PC := 7931;
    D.Enter(14,D.Frame^);
    Exit;
  B7931:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 7935;
    D.Enter(58,D.Frame^);
    Exit;
  B7935:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B7936, B7944, B7949, B7951, B7952, B7956, B7969, B7985, B7998, B8004, B8018, B8022;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      7936: goto B7936;
      7944: goto B7944;
      7949: goto B7949;
      7951: goto B7951;
      7952: goto B7952;
      7956: goto B7956;
      7969: goto B7969;
      7985: goto B7985;
      7998: goto B7998;
      8004: goto B8004;
      8018: goto B8018;
      8022: goto B8022;
    else D.Trap('invalid continuation') end;
  B7936:
    D.Reserve(1);
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7949); goto B7949 end end else begin D.Step(7944); goto B7944 end;
  B7944:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(7949); goto B7949 end;
  B7949:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7952); goto B7952 end else begin D.Step(7951); goto B7951 end;
  B7951:
    D.ReturnFrame();
    Exit;
  B7952:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7956;
    D.Enter(58,D.Frame^);
    Exit;
  B7956:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) - (2));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Global(7)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := Ord(v6 = v8);
    if v9=0 then begin D.Step(7985); goto B7985 end else begin D.Step(7969); goto B7969 end;
  B7969:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v7,v8,kdDiv);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := LongInt(Int64(v2) + (v11));
    D.Words[D.Check(Int64(v1)+5)] := v12;
    begin D.Step(8018); goto B8018 end;
  B7985:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) * (3));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    v9 := Ord(v2 < v8);
    if v9=0 then begin D.Step(8004); goto B8004 end else begin D.Step(7998); goto B7998 end;
  B7998:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(8018); goto B8018 end;
  B8004:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+4)] := v5;
    v6 := D.Words[D.Global(7)];
    v7 := LongInt(Int64(v6) + (5));
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Global(7)];
    D.ResultWord(v8);
    PC := 8018;
    D.Enter(14,D.Frame^);
    Exit;
  B8018:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 8022;
    D.Enter(58,D.Frame^);
    Exit;
  B8022:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B8023, B8031, B8036, B8038, B8039, B8051, B8052, B8056, B8065, B8073, B8080, B8087, B8102, B8109, B8122, B8126;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      8023: goto B8023;
      8031: goto B8031;
      8036: goto B8036;
      8038: goto B8038;
      8039: goto B8039;
      8051: goto B8051;
      8052: goto B8052;
      8056: goto B8056;
      8065: goto B8065;
      8073: goto B8073;
      8080: goto B8080;
      8087: goto B8087;
      8102: goto B8102;
      8109: goto B8109;
      8122: goto B8122;
      8126: goto B8126;
    else D.Trap('invalid continuation') end;
  B8023:
    D.Reserve(1);
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8036); goto B8036 end end else begin D.Step(8031); goto B8031 end;
  B8031:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(8036); goto B8036 end;
  B8036:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8039); goto B8039 end else begin D.Step(8038); goto B8038 end;
  B8038:
    D.ReturnFrame();
    Exit;
  B8039:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) - (2));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 < v7);
    if v8=0 then begin D.Step(8052); goto B8052 end else begin D.Step(8051); goto B8051 end;
  B8051:
    D.ReturnFrame();
    Exit;
  B8052:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8056;
    D.Enter(58,D.Frame^);
    Exit;
  B8056:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := Ord(v2 > v6);
    if v7=0 then begin D.Step(8087); goto B8087 end else begin D.Step(8065); goto B8065 end;
  B8065:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+5)] := v5;
    begin D.Step(8073); goto B8073 end;
  B8073:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(8122); goto B8122 end else begin D.Step(8080); goto B8080 end;
  B8080:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],v3);
    begin D.Step(8073); goto B8073 end;
  B8087:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) * (3));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    v11 := Ord(v4 <= v10);
    if v11=0 then begin D.Step(8109); goto B8109 end else begin D.Step(8102); goto B8102 end;
  B8102:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],v3);
    begin D.Step(8122); goto B8122 end;
  B8109:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+4)] := v4;
    v5 := D.Words[D.Global(7)];
    v6 := LongInt(Int64(v5) + (5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v6)],v7);
    v8 := D.Words[D.Global(7)];
    D.ResultWord(v8);
    PC := 8122;
    D.Enter(14,D.Frame^);
    Exit;
  B8122:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 8126;
    D.Enter(58,D.Frame^);
    Exit;
  B8126:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B8127, B8133, B8139, B8140, B8144, B8153, B8162, B8163, B8168, B8175, B8176, B8192, B8195, B8201, B8204, B8206, B8210;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8127: goto B8127;
      8133: goto B8133;
      8139: goto B8139;
      8140: goto B8140;
      8144: goto B8144;
      8153: goto B8153;
      8162: goto B8162;
      8163: goto B8163;
      8168: goto B8168;
      8175: goto B8175;
      8176: goto B8176;
      8192: goto B8192;
      8195: goto B8195;
      8201: goto B8201;
      8204: goto B8204;
      8206: goto B8206;
      8210: goto B8210;
    else D.Trap('invalid continuation') end;
  B8127:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8140); goto B8140 end else begin D.Step(8133); goto B8133 end;
  B8133:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(8140); goto B8140 end else begin D.Step(8139); goto B8139 end;
  B8139:
    D.ReturnFrame();
    Exit;
  B8140:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8144;
    D.Enter(58,D.Frame^);
    Exit;
  B8144:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v4 >= v6);
    if v7=0 then begin D.Step(8163); goto B8163 end else begin D.Step(8153); goto B8153 end;
  B8153:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Global(7)];
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 8162;
    D.Enter(58,D.Frame^);
    Exit;
  B8162:
    D.ReturnFrame();
    Exit;
  B8163:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8176); goto B8176 end else begin D.Step(8168); goto B8168 end;
  B8168:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 8175;
    D.Enter(58,D.Frame^);
    Exit;
  B8175:
    D.ReturnFrame();
    Exit;
  B8176:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v5)],v6);
    v7 := D.Words[D.Global(7)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(8195); goto B8195 end else begin D.Step(8192); goto B8192 end;
  B8192:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(8195); goto B8195 end;
  B8195:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(8204); goto B8204 end else begin D.Step(8201); goto B8201 end;
  B8201:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    begin D.Step(8204); goto B8204 end;
  B8204:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 8206;
    D.Enter(14,D.Frame^);
    Exit;
  B8206:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 8210;
    D.Enter(58,D.Frame^);
    Exit;
  B8210:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B8211, B8224, B8227, B8228, B8232, B8241, B8247, B8252, B8255, B8260, B8269, B8270, B8282, B8286;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8211: goto B8211;
      8224: goto B8224;
      8227: goto B8227;
      8228: goto B8228;
      8232: goto B8232;
      8241: goto B8241;
      8247: goto B8247;
      8252: goto B8252;
      8255: goto B8255;
      8260: goto B8260;
      8269: goto B8269;
      8270: goto B8270;
      8282: goto B8282;
      8286: goto B8286;
    else D.Trap('invalid continuation') end;
  B8211:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v4) - (2));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Global(7)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    begin D.Step(8224); goto B8224 end;
  B8224:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.Step(8228); goto B8228 end else begin D.Step(8227); goto B8227 end;
  B8227:
    D.ReturnFrame();
    Exit;
  B8228:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8232;
    D.Enter(58,D.Frame^);
    Exit;
  B8232:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(8247); goto B8247 end else begin D.Step(8241); goto B8241 end;
  B8241:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(8247); goto B8247 end;
  B8247:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    begin D.Step(8252); goto B8252 end;
  B8252:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    begin D.Step(8255); goto B8255 end;
  B8255:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) * (v1));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Argument();
    v7 := Ord(v6 < v5);
    if v7=0 then begin D.Step(8270); goto B8270 end else begin D.Step(8260); goto B8260 end;
  B8260:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Global(7)];
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 8269;
    D.Enter(58,D.Frame^);
    Exit;
  B8269:
    D.ReturnFrame();
    Exit;
  B8270:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v4) + (5));
    v6 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Words[D.Global(7)];
    D.ResultWord(v7);
    PC := 8282;
    D.Enter(14,D.Frame^);
    Exit;
  B8282:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 8286;
    D.Enter(58,D.Frame^);
    Exit;
  B8286:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B8287, B8304, B8308, B8309, B8311, B8312, B8313, B8326, B8327, B8332, B8340, B8349, B8358, B8360, B8366, B8378, B8384, B8385, B8390, B8396, B8402, B8403, B8407, B8415, B8417, B8423, B8435, B8440, B8445, B8451, B8471, B8476, B8484, B8489, B8493, B8494, B8505, B8507, B8511;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      8287: goto B8287;
      8304: goto B8304;
      8308: goto B8308;
      8309: goto B8309;
      8311: goto B8311;
      8312: goto B8312;
      8313: goto B8313;
      8326: goto B8326;
      8327: goto B8327;
      8332: goto B8332;
      8340: goto B8340;
      8349: goto B8349;
      8358: goto B8358;
      8360: goto B8360;
      8366: goto B8366;
      8378: goto B8378;
      8384: goto B8384;
      8385: goto B8385;
      8390: goto B8390;
      8396: goto B8396;
      8402: goto B8402;
      8403: goto B8403;
      8407: goto B8407;
      8415: goto B8415;
      8417: goto B8417;
      8423: goto B8423;
      8435: goto B8435;
      8440: goto B8440;
      8445: goto B8445;
      8451: goto B8451;
      8471: goto B8471;
      8476: goto B8476;
      8484: goto B8484;
      8489: goto B8489;
      8493: goto B8493;
      8494: goto B8494;
      8505: goto B8505;
      8507: goto B8507;
      8511: goto B8511;
    else D.Trap('invalid continuation') end;
  B8287:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(8309); goto B8309 end end else begin D.Step(8304); goto B8304 end;
  B8304:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    begin D.Step(8308); goto B8308 end;
  B8308:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord(v2 > v1);
    D.ResultWord(v3);
    begin D.Step(8309); goto B8309 end;
  B8309:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8312); goto B8312 end else begin D.Step(8311); goto B8311 end;
  B8311:
    D.ReturnFrame();
    Exit;
  B8312:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    begin D.Step(8313); goto B8313 end;
  B8313:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(8327); goto B8327 end else begin D.Step(8326); goto B8326 end;
  B8326:
    D.ReturnFrame();
    Exit;
  B8327:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8484); goto B8484 end else begin D.Step(8332); goto B8332 end;
  B8332:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+648;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(8360); goto B8360 end else begin D.Step(8340); goto B8340 end;
  B8340:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 8349;
    D.Invoke(D.Target(3),11);
    Exit;
  B8349:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 8358;
    D.Invoke(D.Target(3),55);
    Exit;
  B8358:
    begin D.Step(8366); goto B8366 end;
  B8360:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+649;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(8366); goto B8366 end;
  B8366:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Pool()+650;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 8378;
    D.Invoke(D.Target(3),1);
    Exit;
  B8378:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8385); goto B8385 end else begin D.Step(8384); goto B8384 end;
  B8384:
    D.ReturnFrame();
    Exit;
  B8385:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 8390;
    D.Invoke(D.Target(3),3);
    Exit;
  B8390:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 8396;
    D.Invoke(D.Target(3),58);
    Exit;
  B8396:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8403); goto B8403 end else begin D.Step(8402); goto B8402 end;
  B8402:
    D.ReturnFrame();
    Exit;
  B8403:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 8407;
    D.Enter(11,D.Frame^);
    Exit;
  B8407:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+651;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(8440); goto B8440 end else begin D.Step(8415); goto B8415 end;
  B8415:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(8417); goto B8417 end;
  B8417:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(8445); goto B8445 end else begin D.Step(8423); goto B8423 end;
  B8423:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v6,v7,v8,v9);
    v10 := Ord(v8 <> v9);
    if v10=0 then begin D.Step(8445); goto B8445 end else begin D.Step(8435); goto B8435 end;
  B8435:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(8417); goto B8417 end;
  B8440:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(8445); goto B8445 end;
  B8445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(8476); goto B8476 end else begin D.Step(8451); goto B8451 end;
  B8451:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v4) - (v7));
    v9 := LongInt(Int64(v8) - (2));
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(Int64(v3)+4)] := v10;
    v11 := D.Words[D.Global(7)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := Ord(v12 < 0);
    if v13=0 then begin D.Step(8505); goto B8505 end else begin D.Step(8471); goto B8471 end;
  B8471:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(8505); goto B8505 end;
  B8476:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    begin D.Step(8505); goto B8505 end;
  B8484:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 8489;
    D.Enter(57,D.Frame^);
    Exit;
  B8489:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8494); goto B8494 end else begin D.Step(8493); goto B8493 end;
  B8493:
    D.ReturnFrame();
    Exit;
  B8494:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v4);
    PC := 8505;
    D.Enter(56,D.Frame^);
    Exit;
  B8505:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 8507;
    D.Enter(14,D.Frame^);
    Exit;
  B8507:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 8511;
    D.Enter(58,D.Frame^);
    Exit;
  B8511:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B8512, B8520, B8544, B8547;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      8512: goto B8512;
      8520: goto B8520;
      8544: goto B8544;
      8547: goto B8547;
    else D.Trap('invalid continuation') end;
  B8512:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(8547); goto B8547 end else begin D.Step(8520); goto B8520 end;
  B8520:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Int64(v8) - (2));
    v10 := LongInt(Int64(v9) * (3));
    v11 := LongInt(Int64(v5) - (v10));
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(Int64(v4)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    v15 := Ord(v14 < 0);
    if v15=0 then begin D.Step(8547); goto B8547 end else begin D.Step(8544); goto B8544 end;
  B8544:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(8547); goto B8547 end;
  B8547:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B8548, B8560, B8565, B8567, B8568, B8583, B8584, B8590, B8611, B8616, B8619, B8621, B8633, B8637, B8639;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      8548: goto B8548;
      8560: goto B8560;
      8565: goto B8565;
      8567: goto B8567;
      8568: goto B8568;
      8583: goto B8583;
      8584: goto B8584;
      8590: goto B8590;
      8611: goto B8611;
      8616: goto B8616;
      8619: goto B8619;
      8621: goto B8621;
      8633: goto B8633;
      8637: goto B8637;
      8639: goto B8639;
    else D.Trap('invalid continuation') end;
  B8548:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(8565); goto B8565 end end else begin D.Step(8560); goto B8560 end;
  B8560:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(8565); goto B8565 end;
  B8565:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8568); goto B8568 end else begin D.Step(8567); goto B8567 end;
  B8567:
    D.ReturnFrame();
    Exit;
  B8568:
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
    if v9=0 then begin D.Step(8584); goto B8584 end else begin D.Step(8583); goto B8583 end;
  B8583:
    D.ReturnFrame();
    Exit;
  B8584:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    PC := 8590;
    D.Enter(49,D.Frame^);
    Exit;
  B8590:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Check(Int64(v11)+32);
    D.ResultWord(v7);
    D.ResultWord(v12);
    D.SaveValues();
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v13);
    D.ResultWord(31);
    PC := 8611;
    D.Invoke(D.Target(6),1);
    Exit;
  B8611:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.ResultWord(v4);
    PC := 8616;
    D.Invoke(D.Target(8),8);
    Exit;
  B8616:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 8619;
    D.Enter(4,D.Frame^);
    Exit;
  B8619:
    D.ResultWord(1);
    PC := 8621;
    D.Enter(6,D.Frame^);
    Exit;
  B8621:
    v1 := D.Pool()+652;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 8633;
    D.Invoke(D.Target(8),5);
    Exit;
  B8633:
    D.Release(1);
    D.ResultWord(0);
    PC := 8637;
    D.Enter(4,D.Frame^);
    Exit;
  B8637:
    D.ResultWord(0);
    PC := 8639;
    D.Enter(6,D.Frame^);
    Exit;
  B8639:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B8640, B8661, B8664, B8666, B8672, B8677, B8679, B8693, B8697, B8699, B8700, B8705, B8720, B8722, B8733, B8745, B8749, B8751, B8755;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      8640: goto B8640;
      8661: goto B8661;
      8664: goto B8664;
      8666: goto B8666;
      8672: goto B8672;
      8677: goto B8677;
      8679: goto B8679;
      8693: goto B8693;
      8697: goto B8697;
      8699: goto B8699;
      8700: goto B8700;
      8705: goto B8705;
      8720: goto B8720;
      8722: goto B8722;
      8733: goto B8733;
      8745: goto B8745;
      8749: goto B8749;
      8751: goto B8751;
      8755: goto B8755;
    else D.Trap('invalid continuation') end;
  B8640:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Int64(v5) + (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v12) + (1));
    D.ResultWord(v9);
    D.ResultWord(v13);
    PC := 8661;
    D.Invoke(D.Target(8),8);
    Exit;
  B8661:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 8664;
    D.Enter(4,D.Frame^);
    Exit;
  B8664:
    D.ResultWord(1);
    PC := 8666;
    D.Enter(6,D.Frame^);
    Exit;
  B8666:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8677); goto B8677 end end else begin D.Step(8672); goto B8672 end;
  B8672:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(8677); goto B8677 end;
  B8677:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8700); goto B8700 end else begin D.Step(8679); goto B8679 end;
  B8679:
    v1 := D.Pool()+653;
    v2 := D.Reserve(0);
    v3 := D.Pool()+655;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 8693;
    D.Invoke(D.Target(8),5);
    Exit;
  B8693:
    D.Release(1);
    D.ResultWord(0);
    PC := 8697;
    D.Enter(6,D.Frame^);
    Exit;
  B8697:
    D.ResultWord(0);
    PC := 8699;
    D.Enter(4,D.Frame^);
    Exit;
  B8699:
    D.ReturnFrame();
    Exit;
  B8700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8722); goto B8722 end else begin D.Step(8705); goto B8705 end;
  B8705:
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
    PC := 8720;
    D.Enter(40,D.Frame^);
    Exit;
  B8720:
    begin D.Step(8733); goto B8733 end;
  B8722:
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
    begin D.Step(8733); goto B8733 end;
  B8733:
    v1 := D.Pool()+656;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 8745;
    D.Invoke(D.Target(8),5);
    Exit;
  B8745:
    D.Release(1);
    D.ResultWord(0);
    PC := 8749;
    D.Enter(6,D.Frame^);
    Exit;
  B8749:
    D.ResultWord(0);
    PC := 8751;
    D.Enter(4,D.Frame^);
    Exit;
  B8751:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8755;
    D.Enter(70,v2);
    Exit;
  B8755:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B8756, B8766, B8767, B8772, B8776, B8778, B8779, B8791, B8792, B8810, B8816, B8817, B8819, B8829, B8845, B8851, B8855, B8860;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      8756: goto B8756;
      8766: goto B8766;
      8767: goto B8767;
      8772: goto B8772;
      8776: goto B8776;
      8778: goto B8778;
      8779: goto B8779;
      8791: goto B8791;
      8792: goto B8792;
      8810: goto B8810;
      8816: goto B8816;
      8817: goto B8817;
      8819: goto B8819;
      8829: goto B8829;
      8845: goto B8845;
      8851: goto B8851;
      8855: goto B8855;
      8860: goto B8860;
    else D.Trap('invalid continuation') end;
  B8756:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(8767); goto B8767 end else begin D.Step(8766); goto B8766 end;
  B8766:
    D.ReturnFrame();
    Exit;
  B8767:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8776); goto B8776 end end else begin D.Step(8772); goto B8772 end;
  B8772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(8776); goto B8776 end;
  B8776:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8779); goto B8779 end else begin D.Step(8778); goto B8778 end;
  B8778:
    D.ReturnFrame();
    Exit;
  B8779:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(8792); goto B8792 end else begin D.Step(8791); goto B8791 end;
  B8791:
    D.ReturnFrame();
    Exit;
  B8792:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    v8 := D.Pool()+658;
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(31);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 8810;
    D.Invoke(D.Target(3),1);
    Exit;
  B8810:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8817); goto B8817 end else begin D.Step(8816); goto B8816 end;
  B8816:
    D.ReturnFrame();
    Exit;
  B8817:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    begin D.Step(8819); goto B8819 end;
  B8819:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    PC := 8829;
    D.Invoke(D.Target(3),18);
    Exit;
  B8829:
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
    PC := 8845;
    D.Invoke(D.Target(3),24);
    Exit;
  B8845:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(8855); goto B8855 end else begin D.Step(8851); goto B8851 end;
  B8851:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8855;
    D.Enter(71,v2);
    Exit;
  B8855:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 8860;
    D.Invoke(D.Target(3),3);
    Exit;
  B8860:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B8861, B8868, B8873, B8875, B8877, B8890, B8900, B8905, B8910, B8914, B8916, B8918, B8921;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      8861: goto B8861;
      8868: goto B8868;
      8873: goto B8873;
      8875: goto B8875;
      8877: goto B8877;
      8890: goto B8890;
      8900: goto B8900;
      8905: goto B8905;
      8910: goto B8910;
      8914: goto B8914;
      8916: goto B8916;
      8918: goto B8918;
      8921: goto B8921;
    else D.Trap('invalid continuation') end;
  B8861:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 8868;
    D.Enter(58,D.Frame^);
    Exit;
  B8868:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8877); goto B8877 end else begin D.Step(8873); goto B8873 end;
  B8873:
    D.ResultWord(1);
    PC := 8875;
    D.Enter(4,D.Frame^);
    Exit;
  B8875:
    D.ResultWord(1);
    PC := 8877;
    D.Enter(6,D.Frame^);
    Exit;
  B8877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 8890;
    D.Invoke(D.Target(8),8);
    Exit;
  B8890:
    v1 := D.Pool()+659;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 8900;
    D.Invoke(D.Target(8),5);
    Exit;
  B8900:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8910); goto B8910 end else begin D.Step(8905); goto B8905 end;
  B8905:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 8910;
    D.Enter(72,v3);
    Exit;
  B8910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8914;
    D.Enter(71,v2);
    Exit;
  B8914:
    D.ResultWord(0);
    PC := 8916;
    D.Enter(6,D.Frame^);
    Exit;
  B8916:
    D.ResultWord(0);
    PC := 8918;
    D.Enter(4,D.Frame^);
    Exit;
  B8918:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8921;
    D.Enter(50,D.Frame^);
    Exit;
  B8921:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B8922, B8926, B8939, B8943, B8945, B8949, B8953;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8922: goto B8922;
      8926: goto B8926;
      8939: goto B8939;
      8943: goto B8943;
      8945: goto B8945;
      8949: goto B8949;
      8953: goto B8953;
    else D.Trap('invalid continuation') end;
  B8922:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8926;
    D.Enter(58,D.Frame^);
    Exit;
  B8926:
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
    PC := 8939;
    D.Enter(11,D.Frame^);
    Exit;
  B8939:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8943;
    D.Enter(69,v2);
    Exit;
  B8943:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 8945;
    D.Enter(14,D.Frame^);
    Exit;
  B8945:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8949;
    D.Enter(73,v2);
    Exit;
  B8949:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 8953;
    D.Enter(58,D.Frame^);
    Exit;
  B8953:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B8954, B8957, B8962, B8967, B8969, B8972, B8976, B8980, B8981, B8985, B8990, B8994, B8996, B9000, B9004;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8954: goto B8954;
      8957: goto B8957;
      8962: goto B8962;
      8967: goto B8967;
      8969: goto B8969;
      8972: goto B8972;
      8976: goto B8976;
      8980: goto B8980;
      8981: goto B8981;
      8985: goto B8985;
      8990: goto B8990;
      8994: goto B8994;
      8996: goto B8996;
      9000: goto B9000;
      9004: goto B9004;
    else D.Trap('invalid continuation') end;
  B8954:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(8981); goto B8981 end else begin D.Step(8957); goto B8957 end;
  B8957:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8981); goto B8981 end else begin D.Step(8962); goto B8962 end;
  B8962:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 8967;
    D.Enter(56,D.Frame^);
    Exit;
  B8967:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 8969;
    D.Enter(14,D.Frame^);
    Exit;
  B8969:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(8981); goto B8981 end else begin D.Step(8972); goto B8972 end;
  B8972:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8976;
    D.Enter(73,v2);
    Exit;
  B8976:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8980;
    D.Enter(73,v2);
    Exit;
  B8980:
    D.ReturnFrame();
    Exit;
  B8981:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8985;
    D.Enter(58,D.Frame^);
    Exit;
  B8985:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8994); goto B8994 end else begin D.Step(8990); goto B8990 end;
  B8990:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(7)] := v1;
    begin D.Step(8996); goto B8996 end;
  B8994:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(7)] := v1;
    begin D.Step(8996); goto B8996 end;
  B8996:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9000;
    D.Enter(73,v2);
    Exit;
  B9000:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9004;
    D.Enter(73,v2);
    Exit;
  B9004:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B9005, B9010, B9015, B9016, B9020, B9025, B9030, B9038, B9042;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      9005: goto B9005;
      9010: goto B9010;
      9015: goto B9015;
      9016: goto B9016;
      9020: goto B9020;
      9025: goto B9025;
      9030: goto B9030;
      9038: goto B9038;
      9042: goto B9042;
    else D.Trap('invalid continuation') end;
  B9005:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9016); goto B9016 end else begin D.Step(9010); goto B9010 end;
  B9010:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9016); goto B9016 end else begin D.Step(9015); goto B9015 end;
  B9015:
    D.ReturnFrame();
    Exit;
  B9016:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9020;
    D.Enter(58,D.Frame^);
    Exit;
  B9020:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9030); goto B9030 end else begin D.Step(9025); goto B9025 end;
  B9025:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    begin D.Step(9038); goto B9038 end;
  B9030:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Global(7)];
    D.ResultWord(v3);
    PC := 9038;
    D.Enter(14,D.Frame^);
    Exit;
  B9038:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9042;
    D.Enter(58,D.Frame^);
    Exit;
  B9042:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B9043, B9058, B9059, B9063, B9080, B9096, B9099, B9101, B9105;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      9043: goto B9043;
      9058: goto B9058;
      9059: goto B9059;
      9063: goto B9063;
      9080: goto B9080;
      9096: goto B9096;
      9099: goto B9099;
      9101: goto B9101;
      9105: goto B9105;
    else D.Trap('invalid continuation') end;
  B9043:
    D.Reserve(1);
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) - (2));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Global(7)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := Ord(v6 = v8);
    if v9=0 then begin D.Step(9059); goto B9059 end else begin D.Step(9058); goto B9058 end;
  B9058:
    D.ReturnFrame();
    Exit;
  B9059:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9063;
    D.Enter(58,D.Frame^);
    Exit;
  B9063:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) * (3));
    v10 := LongInt(Int64(v7) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    v12 := Ord(v5 < v11);
    if v12=0 then begin D.Step(9101); goto B9101 end else begin D.Step(9080); goto B9080 end;
  B9080:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) * (3));
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Words[D.Global(7)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(9099); goto B9099 end else begin D.Step(9096); goto B9096 end;
  B9096:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(9099); goto B9099 end;
  B9099:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 9101;
    D.Enter(14,D.Frame^);
    Exit;
  B9101:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9105;
    D.Enter(58,D.Frame^);
    Exit;
  B9105:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B9106, B9121, B9131, B9133, B9151, B9161, B9162, B9164, B9168;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      9106: goto B9106;
      9121: goto B9121;
      9131: goto B9131;
      9133: goto B9133;
      9151: goto B9151;
      9161: goto B9161;
      9162: goto B9162;
      9164: goto B9164;
      9168: goto B9168;
    else D.Trap('invalid continuation') end;
  B9106:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(9151); goto B9151 end else begin D.Step(9121); goto B9121 end;
  B9121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    v7 := D.Words[D.Check(Int64(v6)+12)];
    if v7=0 then begin D.Step(9133); goto B9133 end else begin D.Step(9131); goto B9131 end;
  B9131:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(9133); goto B9133 end;
  B9133:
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
    if v10=0 then begin D.Step(9121); goto B9121 end else begin D.Step(9151); goto B9151 end;
  B9151:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+7)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9162); goto B9162 end else begin D.Step(9161); goto B9161 end;
  B9161:
    D.ReturnFrame();
    Exit;
  B9162:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9164;
    D.Enter(14,D.Frame^);
    Exit;
  B9164:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9168;
    D.Enter(73,v2);
    Exit;
  B9168:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B9169, B9177, B9182, B9184, B9185, B9198, B9201, B9202, B9207, B9212, B9222, B9238, B9249, B9253, B9264, B9273, B9277, B9282, B9286, B9288, B9292, B9295, B9302, B9305, B9306, B9310;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9169: goto B9169;
      9177: goto B9177;
      9182: goto B9182;
      9184: goto B9184;
      9185: goto B9185;
      9198: goto B9198;
      9201: goto B9201;
      9202: goto B9202;
      9207: goto B9207;
      9212: goto B9212;
      9222: goto B9222;
      9238: goto B9238;
      9249: goto B9249;
      9253: goto B9253;
      9264: goto B9264;
      9273: goto B9273;
      9277: goto B9277;
      9282: goto B9282;
      9286: goto B9286;
      9288: goto B9288;
      9292: goto B9292;
      9295: goto B9295;
      9302: goto B9302;
      9305: goto B9305;
      9306: goto B9306;
      9310: goto B9310;
    else D.Trap('invalid continuation') end;
  B9169:
    D.Reserve(2);
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9182); goto B9182 end end else begin D.Step(9177); goto B9177 end;
  B9177:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(9182); goto B9182 end;
  B9182:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9185); goto B9185 end else begin D.Step(9184); goto B9184 end;
  B9184:
    D.ReturnFrame();
    Exit;
  B9185:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+8)];
    if v8=0 then begin D.Step(9202); goto B9202 end else begin D.Step(9198); goto B9198 end;
  B9198:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 9201;
    D.Enter(64,v1);
    Exit;
  B9201:
    D.ReturnFrame();
    Exit;
  B9202:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9212); goto B9212 end else begin D.Step(9207); goto B9207 end;
  B9207:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 9212;
    D.Enter(72,v3);
    Exit;
  B9212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2=0);
    D.Words[D.Check(Int64(v1)+12)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Global(5)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(9238); goto B9238 end else begin D.Step(9222); goto B9222 end;
  B9222:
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
    begin D.Step(9249); goto B9249 end;
  B9238:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) + (4095));
    v4 := SarLongInt(v3,12 and 31);
    v5 := LongInt(Cardinal(v4) shl (12 and 31));
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(9249); goto B9249 end;
  B9249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    if v2=0 then begin D.Step(9264); goto B9264 end else begin D.Step(9253); goto B9253 end;
  B9253:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (6));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v4)],v5);
    begin D.Step(9273); goto B9273 end;
  B9264:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (6));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v4)],v5);
    begin D.Step(9273); goto B9273 end;
  B9273:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    if v2=0 then begin D.Step(9292); goto B9292 end else begin D.Step(9277); goto B9277 end;
  B9277:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9288); goto B9288 end else begin D.Step(9282); goto B9282 end;
  B9282:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9286;
    D.Enter(78,v2);
    Exit;
  B9286:
    begin D.Step(9292); goto B9292 end;
  B9288:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9292;
    D.Enter(78,v2);
    Exit;
  B9292:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 9295;
    D.Enter(50,D.Frame^);
    Exit;
  B9295:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(9306); goto B9306 end else begin D.Step(9302); goto B9302 end;
  B9302:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 9305;
    D.Enter(64,v1);
    Exit;
  B9305:
    D.ReturnFrame();
    Exit;
  B9306:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9310;
    D.Enter(58,D.Frame^);
    Exit;
  B9310:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B9311, B9325, B9338, B9343, B9353, B9357, B9362, B9378, B9389, B9398, B9407, B9411, B9412, B9417, B9421, B9423, B9427, B9429, B9433, B9437;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9311: goto B9311;
      9325: goto B9325;
      9338: goto B9338;
      9343: goto B9343;
      9353: goto B9353;
      9357: goto B9357;
      9362: goto B9362;
      9378: goto B9378;
      9389: goto B9389;
      9398: goto B9398;
      9407: goto B9407;
      9411: goto B9411;
      9412: goto B9412;
      9417: goto B9417;
      9421: goto B9421;
      9423: goto B9423;
      9427: goto B9427;
      9429: goto B9429;
      9433: goto B9433;
      9437: goto B9437;
    else D.Trap('invalid continuation') end;
  B9311:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(9407); goto B9407 end else begin D.Step(9325); goto B9325 end;
  B9325:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*13);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(9398); goto B9398 end else begin D.Step(9338); goto B9338 end;
  B9338:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9398); goto B9398 end else begin D.Step(9343); goto B9343 end;
  B9343:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+12)] := 1;
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(9357); goto B9357 end else begin D.Step(9353); goto B9353 end;
  B9353:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9357;
    D.Enter(72,v2);
    Exit;
  B9357:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9378); goto B9378 end else begin D.Step(9362); goto B9362 end;
  B9362:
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
    begin D.Step(9389); goto B9389 end;
  B9378:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) + (4095));
    v4 := SarLongInt(v3,12 and 31);
    v5 := LongInt(Cardinal(v4) shl (12 and 31));
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(9389); goto B9389 end;
  B9389:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (6));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v4)],v5);
    begin D.Step(9398); goto B9398 end;
  B9398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(9325); goto B9325 end else begin D.Step(9407); goto B9407 end;
  B9407:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9412); goto B9412 end else begin D.Step(9411); goto B9411 end;
  B9411:
    D.ReturnFrame();
    Exit;
  B9412:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9423); goto B9423 end else begin D.Step(9417); goto B9417 end;
  B9417:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9421;
    D.Enter(78,v2);
    Exit;
  B9421:
    begin D.Step(9427); goto B9427 end;
  B9423:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9427;
    D.Enter(78,v2);
    Exit;
  B9427:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 9429;
    D.Enter(14,D.Frame^);
    Exit;
  B9429:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9433;
    D.Enter(73,v2);
    Exit;
  B9433:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9437;
    D.Enter(58,D.Frame^);
    Exit;
  B9437:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B9438, B9457, B9461, B9463, B9467, B9471, B9473, B9484, B9485, B9489, B9495, B9499;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      9438: goto B9438;
      9457: goto B9457;
      9461: goto B9461;
      9463: goto B9463;
      9467: goto B9467;
      9471: goto B9471;
      9473: goto B9473;
      9484: goto B9484;
      9485: goto B9485;
      9489: goto B9489;
      9495: goto B9495;
      9499: goto B9499;
    else D.Trap('invalid continuation') end;
  B9438:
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
    PC := 9457;
    D.Enter(56,D.Frame^);
    Exit;
  B9457:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9461;
    D.Enter(69,v2);
    Exit;
  B9461:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 9463;
    D.Enter(14,D.Frame^);
    Exit;
  B9463:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 9467;
    D.Enter(11,D.Frame^);
    Exit;
  B9467:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9471;
    D.Enter(69,v2);
    Exit;
  B9471:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 9473;
    D.Enter(14,D.Frame^);
    Exit;
  B9473:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9484;
    D.Invoke(D.Target(3),26);
    Exit;
  B9484:
    PC := 9485;
    D.Enter(8,D.Frame^);
    Exit;
  B9485:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 9489;
    D.Enter(31,D.Frame^);
    Exit;
  B9489:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    PC := 9495;
    D.Enter(73,v5);
    Exit;
  B9495:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9499;
    D.Enter(73,v2);
    Exit;
  B9499:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B9500, B9507, B9510, B9514, B9517, B9518, B9522, B9526;
  var v1, v2: LongInt;
  begin
    case PC of
      9500: goto B9500;
      9507: goto B9507;
      9510: goto B9510;
      9514: goto B9514;
      9517: goto B9517;
      9518: goto B9518;
      9522: goto B9522;
      9526: goto B9526;
    else D.Trap('invalid continuation') end;
  B9500:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 9507;
    D.Enter(58,D.Frame^);
    Exit;
  B9507:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9510;
    D.Enter(51,D.Frame^);
    Exit;
  B9510:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(9518); goto B9518 end else begin D.Step(9514); goto B9514 end;
  B9514:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 9517;
    D.Enter(81,v1);
    Exit;
  B9517:
    D.ReturnFrame();
    Exit;
  B9518:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9522;
    D.Enter(73,v2);
    Exit;
  B9522:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9526;
    D.Enter(73,v2);
    Exit;
  B9526:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B9527, B9533, B9535, B9539, B9542, B9543, B9547, B9551;
  var v1, v2: LongInt;
  begin
    case PC of
      9527: goto B9527;
      9533: goto B9533;
      9535: goto B9535;
      9539: goto B9539;
      9542: goto B9542;
      9543: goto B9543;
      9547: goto B9547;
      9551: goto B9551;
    else D.Trap('invalid continuation') end;
  B9527:
    D.Reserve(1);
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9533;
    D.Enter(58,D.Frame^);
    Exit;
  B9533:
    PC := 9535;
    D.Enter(55,D.Frame^);
    Exit;
  B9535:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(9543); goto B9543 end else begin D.Step(9539); goto B9539 end;
  B9539:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 9542;
    D.Enter(81,v1);
    Exit;
  B9542:
    D.ReturnFrame();
    Exit;
  B9543:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9547;
    D.Enter(73,v2);
    Exit;
  B9547:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9551;
    D.Enter(73,v2);
    Exit;
  B9551:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B9552, B9560, B9562, B9566, B9572, B9579, B9582, B9585, B9588, B9593, B9596, B9601, B9605, B9609, B9611, B9616, B9625, B9628, B9630, B9633, B9636, B9638, B9640, B9642, B9645, B9647, B9650, B9652, B9654, B9656, B9658, B9660, B9662, B9665, B9669, B9671, B9673, B9675, B9677, B9679, B9681, B9683, B9685, B9687, B9689, B9691, B9693, B9695, B9697, B9699, B9708, B9710, B9719, B9721, B9723, B9725, B9727, B9729, B9731, B9733, B9735, B9738, B9741, B9742;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      9552: goto B9552;
      9560: goto B9560;
      9562: goto B9562;
      9566: goto B9566;
      9572: goto B9572;
      9579: goto B9579;
      9582: goto B9582;
      9585: goto B9585;
      9588: goto B9588;
      9593: goto B9593;
      9596: goto B9596;
      9601: goto B9601;
      9605: goto B9605;
      9609: goto B9609;
      9611: goto B9611;
      9616: goto B9616;
      9625: goto B9625;
      9628: goto B9628;
      9630: goto B9630;
      9633: goto B9633;
      9636: goto B9636;
      9638: goto B9638;
      9640: goto B9640;
      9642: goto B9642;
      9645: goto B9645;
      9647: goto B9647;
      9650: goto B9650;
      9652: goto B9652;
      9654: goto B9654;
      9656: goto B9656;
      9658: goto B9658;
      9660: goto B9660;
      9662: goto B9662;
      9665: goto B9665;
      9669: goto B9669;
      9671: goto B9671;
      9673: goto B9673;
      9675: goto B9675;
      9677: goto B9677;
      9679: goto B9679;
      9681: goto B9681;
      9683: goto B9683;
      9685: goto B9685;
      9687: goto B9687;
      9689: goto B9689;
      9691: goto B9691;
      9693: goto B9693;
      9695: goto B9695;
      9697: goto B9697;
      9699: goto B9699;
      9708: goto B9708;
      9710: goto B9710;
      9719: goto B9719;
      9721: goto B9721;
      9723: goto B9723;
      9725: goto B9725;
      9727: goto B9727;
      9729: goto B9729;
      9731: goto B9731;
      9733: goto B9733;
      9735: goto B9735;
      9738: goto B9738;
      9741: goto B9741;
      9742: goto B9742;
    else D.Trap('invalid continuation') end;
  B9552:
    D.Reserve(2);
    v1 := D.Pool()+660;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    PC := 9560;
    D.Enter(14,D.Frame^);
    Exit;
  B9560:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 9562;
    D.Enter(14,D.Frame^);
    Exit;
  B9562:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(7)] := v1;
    PC := 9566;
    D.Enter(81,D.Frame^);
    Exit;
  B9566:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(9588); goto B9588 end else begin D.Step(9572); goto B9572 end;
  B9572:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(9588); goto B9588 end else begin D.Step(9579); goto B9579 end;
  B9579:
    PC := 9582;
    D.Invoke(D.Target(9),5);
    Exit;
  B9582:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9588); goto B9588 end else begin D.Step(9585); goto B9585 end;
  B9585:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 9588;
    D.Enter(71,D.Frame^);
    Exit;
  B9588:
    D.ResultWord(200);
    PC := 9593;
    D.Invoke(D.Target(9),6);
    Exit;
  B9593:
    PC := 9596;
    D.Invoke(D.Target(9),5);
    Exit;
  B9596:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9611); goto B9611 end else begin D.Step(9601); goto B9601 end;
  B9601:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 9605;
    D.Enter(72,D.Frame^);
    Exit;
  B9605:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 9609;
    D.Invoke(D.Target(3),5);
    Exit;
  B9609:
    begin D.Step(9588); goto B9588 end;
  B9611:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 9616;
    D.Invoke(D.Target(9),1);
    Exit;
  B9616:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (9));
    v3 := Ord((v2>=0) and (v2<=150));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(9742); goto B9742 end else begin D.Step(9625); goto B9625 end;
  B9625:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9628:
    PC := 9630;
    D.Enter(59,D.Frame^);
    Exit;
  B9630:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 9633;
    D.Enter(73,D.Frame^);
    Exit;
  B9633:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 9636;
    D.Enter(73,D.Frame^);
    Exit;
  B9636:
    begin D.Step(9566); goto B9566 end;
  B9638:
    PC := 9640;
    D.Enter(74,D.Frame^);
    Exit;
  B9640:
    begin D.Step(9566); goto B9566 end;
  B9642:
    D.ResultWord(1);
    PC := 9645;
    D.Enter(82,D.Frame^);
    Exit;
  B9645:
    begin D.Step(9566); goto B9566 end;
  B9647:
    D.ResultWord(0);
    PC := 9650;
    D.Enter(82,D.Frame^);
    Exit;
  B9650:
    begin D.Step(9566); goto B9566 end;
  B9652:
    PC := 9654;
    D.Enter(83,D.Frame^);
    Exit;
  B9654:
    begin D.Step(9566); goto B9566 end;
  B9656:
    PC := 9658;
    D.Enter(25,D.Frame^);
    Exit;
  B9658:
    PC := 9660;
    D.Enter(81,D.Frame^);
    Exit;
  B9660:
    begin D.Step(9566); goto B9566 end;
  B9662:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 9665;
    D.Enter(78,D.Frame^);
    Exit;
  B9665:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9669;
    D.Enter(58,D.Frame^);
    Exit;
  B9669:
    begin D.Step(9566); goto B9566 end;
  B9671:
    PC := 9673;
    D.Enter(80,D.Frame^);
    Exit;
  B9673:
    begin D.Step(9566); goto B9566 end;
  B9675:
    PC := 9677;
    D.Enter(68,D.Frame^);
    Exit;
  B9677:
    begin D.Step(9566); goto B9566 end;
  B9679:
    PC := 9681;
    D.Enter(75,D.Frame^);
    Exit;
  B9681:
    begin D.Step(9566); goto B9566 end;
  B9683:
    PC := 9685;
    D.Enter(76,D.Frame^);
    Exit;
  B9685:
    begin D.Step(9566); goto B9566 end;
  B9687:
    PC := 9689;
    D.Enter(77,D.Frame^);
    Exit;
  B9689:
    begin D.Step(9566); goto B9566 end;
  B9691:
    PC := 9693;
    D.Enter(64,D.Frame^);
    Exit;
  B9693:
    begin D.Step(9566); goto B9566 end;
  B9695:
    PC := 9697;
    D.Enter(62,D.Frame^);
    Exit;
  B9697:
    begin D.Step(9566); goto B9566 end;
  B9699:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := SarLongInt(v4,1 and 31);
    D.ResultWord(v5);
    PC := 9708;
    D.Enter(66,D.Frame^);
    Exit;
  B9708:
    begin D.Step(9566); goto B9566 end;
  B9710:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := SarLongInt(v4,1 and 31);
    D.ResultWord(v5);
    PC := 9719;
    D.Enter(67,D.Frame^);
    Exit;
  B9719:
    begin D.Step(9566); goto B9566 end;
  B9721:
    PC := 9723;
    D.Enter(79,D.Frame^);
    Exit;
  B9723:
    begin D.Step(9566); goto B9566 end;
  B9725:
    PC := 9727;
    D.Enter(63,D.Frame^);
    Exit;
  B9727:
    begin D.Step(9566); goto B9566 end;
  B9729:
    PC := 9731;
    D.Enter(65,D.Frame^);
    Exit;
  B9731:
    begin D.Step(9566); goto B9566 end;
  B9733:
    PC := 9735;
    D.Enter(60,D.Frame^);
    Exit;
  B9735:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 9738;
    D.Enter(73,D.Frame^);
    Exit;
  B9738:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 9741;
    D.Enter(73,D.Frame^);
    Exit;
  B9741:
    D.ReturnFrame();
    Exit;
  B9742:
    v1 := D.Argument();
    begin D.Step(9566); goto B9566 end;
  end;
  procedure Routine84;
  label B9745, B9768, B9769, B9778, B9779, B9786, B9787, B9793, B9794, B9800, B9801, B9820, B9823, B9831, B9832, B9855, B9856, B9865, B9866, B9874, B9875, B9881, B9882, B9888, B9889, B9908, B9911, B9919, B9920, B9925, B9926, B9933, B9934, B9940, B9941, B9946, B9947, B9952, B9953, B9958, B9959, B9966, B9967, B9973, B9974, B9979, B9980, B9985, B9986, B9992, B9997, B10009, B10015, B10020, B10031, B10037, B10042, B10053, B10059, B10064, B10075, B10081, B10086, B10097, B10103, B10108, B10119, B10125, B10130, B10141, B10147, B10152, B10163, B10169, B10174, B10185, B10191, B10196, B10207, B10213, B10218, B10230, B10237, B10242, B10254;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      9745: goto B9745;
      9768: goto B9768;
      9769: goto B9769;
      9778: goto B9778;
      9779: goto B9779;
      9786: goto B9786;
      9787: goto B9787;
      9793: goto B9793;
      9794: goto B9794;
      9800: goto B9800;
      9801: goto B9801;
      9820: goto B9820;
      9823: goto B9823;
      9831: goto B9831;
      9832: goto B9832;
      9855: goto B9855;
      9856: goto B9856;
      9865: goto B9865;
      9866: goto B9866;
      9874: goto B9874;
      9875: goto B9875;
      9881: goto B9881;
      9882: goto B9882;
      9888: goto B9888;
      9889: goto B9889;
      9908: goto B9908;
      9911: goto B9911;
      9919: goto B9919;
      9920: goto B9920;
      9925: goto B9925;
      9926: goto B9926;
      9933: goto B9933;
      9934: goto B9934;
      9940: goto B9940;
      9941: goto B9941;
      9946: goto B9946;
      9947: goto B9947;
      9952: goto B9952;
      9953: goto B9953;
      9958: goto B9958;
      9959: goto B9959;
      9966: goto B9966;
      9967: goto B9967;
      9973: goto B9973;
      9974: goto B9974;
      9979: goto B9979;
      9980: goto B9980;
      9985: goto B9985;
      9986: goto B9986;
      9992: goto B9992;
      9997: goto B9997;
      10009: goto B10009;
      10015: goto B10015;
      10020: goto B10020;
      10031: goto B10031;
      10037: goto B10037;
      10042: goto B10042;
      10053: goto B10053;
      10059: goto B10059;
      10064: goto B10064;
      10075: goto B10075;
      10081: goto B10081;
      10086: goto B10086;
      10097: goto B10097;
      10103: goto B10103;
      10108: goto B10108;
      10119: goto B10119;
      10125: goto B10125;
      10130: goto B10130;
      10141: goto B10141;
      10147: goto B10147;
      10152: goto B10152;
      10163: goto B10163;
      10169: goto B10169;
      10174: goto B10174;
      10185: goto B10185;
      10191: goto B10191;
      10196: goto B10196;
      10207: goto B10207;
      10213: goto B10213;
      10218: goto B10218;
      10230: goto B10230;
      10237: goto B10237;
      10242: goto B10242;
      10254: goto B10254;
    else D.Trap('invalid continuation') end;
  B9745:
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
    PC := 9768;
    D.Invoke(D.Target(12),1);
    Exit;
  B9768:
    PC := 9769;
    D.Enter(7,D.Frame^);
    Exit;
  B9769:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(40);
    D.ResultWord(16);
    PC := 9778;
    D.Invoke(D.Target(12),8);
    Exit;
  B9778:
    PC := 9779;
    D.Enter(7,D.Frame^);
    Exit;
  B9779:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 9786;
    D.Invoke(D.Target(12),7);
    Exit;
  B9786:
    PC := 9787;
    D.Enter(7,D.Frame^);
    Exit;
  B9787:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 9793;
    D.Invoke(D.Target(12),29);
    Exit;
  B9793:
    PC := 9794;
    D.Enter(7,D.Frame^);
    Exit;
  B9794:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 9800;
    D.Invoke(D.Target(12),28);
    Exit;
  B9800:
    PC := 9801;
    D.Enter(7,D.Frame^);
    Exit;
  B9801:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v4 := D.Pool()+811;
    v5 := -(1);
    D.ResultWord(2);
    D.ResultWord(v4);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 9820;
    D.Invoke(D.Target(12),36);
    Exit;
  B9820:
    D.Release(2);
    PC := 9823;
    D.Enter(7,D.Frame^);
    Exit;
  B9823:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 9831;
    D.Invoke(D.Target(12),41);
    Exit;
  B9831:
    PC := 9832;
    D.Enter(7,D.Frame^);
    Exit;
  B9832:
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
    PC := 9855;
    D.Invoke(D.Target(12),1);
    Exit;
  B9855:
    PC := 9856;
    D.Enter(7,D.Frame^);
    Exit;
  B9856:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(37);
    D.ResultWord(16);
    PC := 9865;
    D.Invoke(D.Target(12),8);
    Exit;
  B9865:
    PC := 9866;
    D.Enter(7,D.Frame^);
    Exit;
  B9866:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(43);
    PC := 9874;
    D.Invoke(D.Target(12),7);
    Exit;
  B9874:
    PC := 9875;
    D.Enter(7,D.Frame^);
    Exit;
  B9875:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 9881;
    D.Invoke(D.Target(12),29);
    Exit;
  B9881:
    PC := 9882;
    D.Enter(7,D.Frame^);
    Exit;
  B9882:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 9888;
    D.Invoke(D.Target(12),28);
    Exit;
  B9888:
    PC := 9889;
    D.Enter(7,D.Frame^);
    Exit;
  B9889:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v4 := D.Pool()+813;
    v5 := -(1);
    D.ResultWord(2);
    D.ResultWord(v4);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 9908;
    D.Invoke(D.Target(12),36);
    Exit;
  B9908:
    D.Release(2);
    PC := 9911;
    D.Enter(7,D.Frame^);
    Exit;
  B9911:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 9919;
    D.Invoke(D.Target(12),41);
    Exit;
  B9919:
    PC := 9920;
    D.Enter(7,D.Frame^);
    Exit;
  B9920:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 9925;
    D.Invoke(D.Target(12),1);
    Exit;
  B9925:
    PC := 9926;
    D.Enter(7,D.Frame^);
    Exit;
  B9926:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(50);
    D.ResultWord(12);
    PC := 9933;
    D.Invoke(D.Target(12),8);
    Exit;
  B9933:
    PC := 9934;
    D.Enter(7,D.Frame^);
    Exit;
  B9934:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(15);
    PC := 9940;
    D.Invoke(D.Target(12),7);
    Exit;
  B9940:
    PC := 9941;
    D.Enter(7,D.Frame^);
    Exit;
  B9941:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9946;
    D.Invoke(D.Target(12),29);
    Exit;
  B9946:
    PC := 9947;
    D.Enter(7,D.Frame^);
    Exit;
  B9947:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9952;
    D.Invoke(D.Target(12),28);
    Exit;
  B9952:
    PC := 9953;
    D.Enter(7,D.Frame^);
    Exit;
  B9953:
    v1 := D.Global(3);
    D.ResultWord(v1);
    PC := 9958;
    D.Invoke(D.Target(12),1);
    Exit;
  B9958:
    PC := 9959;
    D.Enter(7,D.Frame^);
    Exit;
  B9959:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(50);
    D.ResultWord(5);
    PC := 9966;
    D.Invoke(D.Target(12),8);
    Exit;
  B9966:
    PC := 9967;
    D.Enter(7,D.Frame^);
    Exit;
  B9967:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(15);
    PC := 9973;
    D.Invoke(D.Target(12),7);
    Exit;
  B9973:
    PC := 9974;
    D.Enter(7,D.Frame^);
    Exit;
  B9974:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 9979;
    D.Invoke(D.Target(12),29);
    Exit;
  B9979:
    PC := 9980;
    D.Enter(7,D.Frame^);
    Exit;
  B9980:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9985;
    D.Invoke(D.Target(12),28);
    Exit;
  B9985:
    PC := 9986;
    D.Enter(7,D.Frame^);
    Exit;
  B9986:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(10);
    PC := 9992;
    D.Invoke(D.Target(12),13);
    Exit;
  B9992:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9997;
    D.Invoke(D.Target(12),34);
    Exit;
  B9997:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+816;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10009;
    D.Invoke(D.Target(12),18);
    Exit;
  B10009:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(3);
    PC := 10015;
    D.Invoke(D.Target(12),13);
    Exit;
  B10015:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10020;
    D.Invoke(D.Target(12),34);
    Exit;
  B10020:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+824;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10031;
    D.Invoke(D.Target(12),18);
    Exit;
  B10031:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(10);
    PC := 10037;
    D.Invoke(D.Target(12),13);
    Exit;
  B10037:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10042;
    D.Invoke(D.Target(12),34);
    Exit;
  B10042:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+825;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10053;
    D.Invoke(D.Target(12),18);
    Exit;
  B10053:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 10059;
    D.Invoke(D.Target(12),13);
    Exit;
  B10059:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10064;
    D.Invoke(D.Target(12),34);
    Exit;
  B10064:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+829;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10075;
    D.Invoke(D.Target(12),18);
    Exit;
  B10075:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(10);
    PC := 10081;
    D.Invoke(D.Target(12),13);
    Exit;
  B10081:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10086;
    D.Invoke(D.Target(12),34);
    Exit;
  B10086:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+830;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10097;
    D.Invoke(D.Target(12),18);
    Exit;
  B10097:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(3);
    PC := 10103;
    D.Invoke(D.Target(12),13);
    Exit;
  B10103:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10108;
    D.Invoke(D.Target(12),34);
    Exit;
  B10108:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+833;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10119;
    D.Invoke(D.Target(12),18);
    Exit;
  B10119:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(10);
    PC := 10125;
    D.Invoke(D.Target(12),13);
    Exit;
  B10125:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10130;
    D.Invoke(D.Target(12),34);
    Exit;
  B10130:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+834;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10141;
    D.Invoke(D.Target(12),18);
    Exit;
  B10141:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(3);
    PC := 10147;
    D.Invoke(D.Target(12),13);
    Exit;
  B10147:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10152;
    D.Invoke(D.Target(12),34);
    Exit;
  B10152:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+838;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10163;
    D.Invoke(D.Target(12),18);
    Exit;
  B10163:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(10);
    PC := 10169;
    D.Invoke(D.Target(12),13);
    Exit;
  B10169:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10174;
    D.Invoke(D.Target(12),34);
    Exit;
  B10174:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+839;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10185;
    D.Invoke(D.Target(12),18);
    Exit;
  B10185:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(3);
    PC := 10191;
    D.Invoke(D.Target(12),13);
    Exit;
  B10191:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10196;
    D.Invoke(D.Target(12),34);
    Exit;
  B10196:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+843;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10207;
    D.Invoke(D.Target(12),18);
    Exit;
  B10207:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(10);
    PC := 10213;
    D.Invoke(D.Target(12),13);
    Exit;
  B10213:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10218;
    D.Invoke(D.Target(12),34);
    Exit;
  B10218:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+844;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10230;
    D.Invoke(D.Target(12),18);
    Exit;
  B10230:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(19);
    PC := 10237;
    D.Invoke(D.Target(12),13);
    Exit;
  B10237:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10242;
    D.Invoke(D.Target(12),34);
    Exit;
  B10242:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+849;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10254;
    D.Invoke(D.Target(12),18);
    Exit;
  B10254:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B10255, B10257, B10261, B10263, B10265, B10275, B10277, B10279, B10282, B10284, B10294, B10296, B10298, B10300, B10302, B10312, B10314, B10316, B10319, B10321, B10331, B10333, B10335, B10338, B10340, B10350, B10352, B10355, B10358, B10360, B10370, B10372, B10374, B10377, B10379, B10389, B10391, B10394, B10397, B10399, B10409, B10411, B10413, B10416, B10418, B10428, B10430, B10433, B10436, B10438, B10448, B10450, B10452, B10455, B10457, B10467, B10469, B10472, B10475, B10477, B10487, B10489, B10491, B10494, B10496, B10506, B10508, B10511, B10514, B10516, B10526, B10528, B10530, B10533, B10535, B10545, B10547, B10550, B10553, B10555, B10565, B10567, B10569;
  var v1, v2: LongInt;
  begin
    case PC of
      10255: goto B10255;
      10257: goto B10257;
      10261: goto B10261;
      10263: goto B10263;
      10265: goto B10265;
      10275: goto B10275;
      10277: goto B10277;
      10279: goto B10279;
      10282: goto B10282;
      10284: goto B10284;
      10294: goto B10294;
      10296: goto B10296;
      10298: goto B10298;
      10300: goto B10300;
      10302: goto B10302;
      10312: goto B10312;
      10314: goto B10314;
      10316: goto B10316;
      10319: goto B10319;
      10321: goto B10321;
      10331: goto B10331;
      10333: goto B10333;
      10335: goto B10335;
      10338: goto B10338;
      10340: goto B10340;
      10350: goto B10350;
      10352: goto B10352;
      10355: goto B10355;
      10358: goto B10358;
      10360: goto B10360;
      10370: goto B10370;
      10372: goto B10372;
      10374: goto B10374;
      10377: goto B10377;
      10379: goto B10379;
      10389: goto B10389;
      10391: goto B10391;
      10394: goto B10394;
      10397: goto B10397;
      10399: goto B10399;
      10409: goto B10409;
      10411: goto B10411;
      10413: goto B10413;
      10416: goto B10416;
      10418: goto B10418;
      10428: goto B10428;
      10430: goto B10430;
      10433: goto B10433;
      10436: goto B10436;
      10438: goto B10438;
      10448: goto B10448;
      10450: goto B10450;
      10452: goto B10452;
      10455: goto B10455;
      10457: goto B10457;
      10467: goto B10467;
      10469: goto B10469;
      10472: goto B10472;
      10475: goto B10475;
      10477: goto B10477;
      10487: goto B10487;
      10489: goto B10489;
      10491: goto B10491;
      10494: goto B10494;
      10496: goto B10496;
      10506: goto B10506;
      10508: goto B10508;
      10511: goto B10511;
      10514: goto B10514;
      10516: goto B10516;
      10526: goto B10526;
      10528: goto B10528;
      10530: goto B10530;
      10533: goto B10533;
      10535: goto B10535;
      10545: goto B10545;
      10547: goto B10547;
      10550: goto B10550;
      10553: goto B10553;
      10555: goto B10555;
      10565: goto B10565;
      10567: goto B10567;
      10569: goto B10569;
    else D.Trap('invalid continuation') end;
  B10255:
    D.ResultWord(0);
    PC := 10257;
    D.Enter(5,D.Frame^);
    Exit;
  B10257:
    D.ResultWord(0);
    PC := 10261;
    D.Invoke(D.Target(8),13);
    Exit;
  B10261:
    D.ResultWord(1);
    PC := 10263;
    D.Enter(5,D.Frame^);
    Exit;
  B10263:
    D.ResultWord(1);
    PC := 10265;
    D.Enter(4,D.Frame^);
    Exit;
  B10265:
    v1 := D.Pool()+855;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10275;
    D.Invoke(D.Target(8),5);
    Exit;
  B10275:
    D.ResultWord(0);
    PC := 10277;
    D.Enter(4,D.Frame^);
    Exit;
  B10277:
    D.ResultWord(3);
    PC := 10279;
    D.Enter(5,D.Frame^);
    Exit;
  B10279:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 10282;
    D.Enter(4,D.Frame^);
    Exit;
  B10282:
    D.ResultWord(1);
    PC := 10284;
    D.Enter(6,D.Frame^);
    Exit;
  B10284:
    v1 := D.Pool()+856;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10294;
    D.Invoke(D.Target(8),5);
    Exit;
  B10294:
    D.ResultWord(0);
    PC := 10296;
    D.Enter(6,D.Frame^);
    Exit;
  B10296:
    D.ResultWord(0);
    PC := 10298;
    D.Enter(4,D.Frame^);
    Exit;
  B10298:
    D.ResultWord(10);
    PC := 10300;
    D.Enter(5,D.Frame^);
    Exit;
  B10300:
    D.ResultWord(1);
    PC := 10302;
    D.Enter(4,D.Frame^);
    Exit;
  B10302:
    v1 := D.Pool()+858;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10312;
    D.Invoke(D.Target(8),5);
    Exit;
  B10312:
    D.ResultWord(0);
    PC := 10314;
    D.Enter(4,D.Frame^);
    Exit;
  B10314:
    D.ResultWord(12);
    PC := 10316;
    D.Enter(5,D.Frame^);
    Exit;
  B10316:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 10319;
    D.Enter(4,D.Frame^);
    Exit;
  B10319:
    D.ResultWord(1);
    PC := 10321;
    D.Enter(6,D.Frame^);
    Exit;
  B10321:
    v1 := D.Pool()+859;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10331;
    D.Invoke(D.Target(8),5);
    Exit;
  B10331:
    D.ResultWord(0);
    PC := 10333;
    D.Enter(6,D.Frame^);
    Exit;
  B10333:
    D.ResultWord(0);
    PC := 10335;
    D.Enter(4,D.Frame^);
    Exit;
  B10335:
    D.ResultWord(21);
    PC := 10338;
    D.Enter(5,D.Frame^);
    Exit;
  B10338:
    D.ResultWord(1);
    PC := 10340;
    D.Enter(4,D.Frame^);
    Exit;
  B10340:
    v1 := D.Pool()+862;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10350;
    D.Invoke(D.Target(8),5);
    Exit;
  B10350:
    D.ResultWord(0);
    PC := 10352;
    D.Enter(4,D.Frame^);
    Exit;
  B10352:
    D.ResultWord(23);
    PC := 10355;
    D.Enter(5,D.Frame^);
    Exit;
  B10355:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 10358;
    D.Enter(4,D.Frame^);
    Exit;
  B10358:
    D.ResultWord(1);
    PC := 10360;
    D.Enter(6,D.Frame^);
    Exit;
  B10360:
    v1 := D.Pool()+863;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10370;
    D.Invoke(D.Target(8),5);
    Exit;
  B10370:
    D.ResultWord(0);
    PC := 10372;
    D.Enter(6,D.Frame^);
    Exit;
  B10372:
    D.ResultWord(0);
    PC := 10374;
    D.Enter(4,D.Frame^);
    Exit;
  B10374:
    D.ResultWord(33);
    PC := 10377;
    D.Enter(5,D.Frame^);
    Exit;
  B10377:
    D.ResultWord(1);
    PC := 10379;
    D.Enter(4,D.Frame^);
    Exit;
  B10379:
    v1 := D.Pool()+866;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10389;
    D.Invoke(D.Target(8),5);
    Exit;
  B10389:
    D.ResultWord(0);
    PC := 10391;
    D.Enter(4,D.Frame^);
    Exit;
  B10391:
    D.ResultWord(35);
    PC := 10394;
    D.Enter(5,D.Frame^);
    Exit;
  B10394:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 10397;
    D.Enter(4,D.Frame^);
    Exit;
  B10397:
    D.ResultWord(1);
    PC := 10399;
    D.Enter(6,D.Frame^);
    Exit;
  B10399:
    v1 := D.Pool()+867;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10409;
    D.Invoke(D.Target(8),5);
    Exit;
  B10409:
    D.ResultWord(0);
    PC := 10411;
    D.Enter(6,D.Frame^);
    Exit;
  B10411:
    D.ResultWord(0);
    PC := 10413;
    D.Enter(4,D.Frame^);
    Exit;
  B10413:
    D.ResultWord(42);
    PC := 10416;
    D.Enter(5,D.Frame^);
    Exit;
  B10416:
    D.ResultWord(1);
    PC := 10418;
    D.Enter(4,D.Frame^);
    Exit;
  B10418:
    v1 := D.Pool()+869;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10428;
    D.Invoke(D.Target(8),5);
    Exit;
  B10428:
    D.ResultWord(0);
    PC := 10430;
    D.Enter(4,D.Frame^);
    Exit;
  B10430:
    D.ResultWord(44);
    PC := 10433;
    D.Enter(5,D.Frame^);
    Exit;
  B10433:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 10436;
    D.Enter(4,D.Frame^);
    Exit;
  B10436:
    D.ResultWord(1);
    PC := 10438;
    D.Enter(6,D.Frame^);
    Exit;
  B10438:
    v1 := D.Pool()+870;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10448;
    D.Invoke(D.Target(8),5);
    Exit;
  B10448:
    D.ResultWord(0);
    PC := 10450;
    D.Enter(6,D.Frame^);
    Exit;
  B10450:
    D.ResultWord(0);
    PC := 10452;
    D.Enter(4,D.Frame^);
    Exit;
  B10452:
    D.ResultWord(53);
    PC := 10455;
    D.Enter(5,D.Frame^);
    Exit;
  B10455:
    D.ResultWord(1);
    PC := 10457;
    D.Enter(4,D.Frame^);
    Exit;
  B10457:
    v1 := D.Pool()+873;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10467;
    D.Invoke(D.Target(8),5);
    Exit;
  B10467:
    D.ResultWord(0);
    PC := 10469;
    D.Enter(4,D.Frame^);
    Exit;
  B10469:
    D.ResultWord(55);
    PC := 10472;
    D.Enter(5,D.Frame^);
    Exit;
  B10472:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 10475;
    D.Enter(4,D.Frame^);
    Exit;
  B10475:
    D.ResultWord(1);
    PC := 10477;
    D.Enter(6,D.Frame^);
    Exit;
  B10477:
    v1 := D.Pool()+874;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10487;
    D.Invoke(D.Target(8),5);
    Exit;
  B10487:
    D.ResultWord(0);
    PC := 10489;
    D.Enter(6,D.Frame^);
    Exit;
  B10489:
    D.ResultWord(0);
    PC := 10491;
    D.Enter(4,D.Frame^);
    Exit;
  B10491:
    D.ResultWord(63);
    PC := 10494;
    D.Enter(5,D.Frame^);
    Exit;
  B10494:
    D.ResultWord(1);
    PC := 10496;
    D.Enter(4,D.Frame^);
    Exit;
  B10496:
    v1 := D.Pool()+876;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10506;
    D.Invoke(D.Target(8),5);
    Exit;
  B10506:
    D.ResultWord(0);
    PC := 10508;
    D.Enter(4,D.Frame^);
    Exit;
  B10508:
    D.ResultWord(65);
    PC := 10511;
    D.Enter(5,D.Frame^);
    Exit;
  B10511:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 10514;
    D.Enter(4,D.Frame^);
    Exit;
  B10514:
    D.ResultWord(1);
    PC := 10516;
    D.Enter(6,D.Frame^);
    Exit;
  B10516:
    v1 := D.Pool()+877;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10526;
    D.Invoke(D.Target(8),5);
    Exit;
  B10526:
    D.ResultWord(0);
    PC := 10528;
    D.Enter(6,D.Frame^);
    Exit;
  B10528:
    D.ResultWord(0);
    PC := 10530;
    D.Enter(4,D.Frame^);
    Exit;
  B10530:
    D.ResultWord(71);
    PC := 10533;
    D.Enter(5,D.Frame^);
    Exit;
  B10533:
    D.ResultWord(1);
    PC := 10535;
    D.Enter(4,D.Frame^);
    Exit;
  B10535:
    v1 := D.Pool()+879;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10545;
    D.Invoke(D.Target(8),5);
    Exit;
  B10545:
    D.ResultWord(0);
    PC := 10547;
    D.Enter(4,D.Frame^);
    Exit;
  B10547:
    D.ResultWord(74);
    PC := 10550;
    D.Enter(5,D.Frame^);
    Exit;
  B10550:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 10553;
    D.Enter(4,D.Frame^);
    Exit;
  B10553:
    D.ResultWord(1);
    PC := 10555;
    D.Enter(6,D.Frame^);
    Exit;
  B10555:
    v1 := D.Pool()+880;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 10565;
    D.Invoke(D.Target(8),5);
    Exit;
  B10565:
    D.ResultWord(0);
    PC := 10567;
    D.Enter(6,D.Frame^);
    Exit;
  B10567:
    D.ResultWord(0);
    PC := 10569;
    D.Enter(4,D.Frame^);
    Exit;
  B10569:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B10570, B10595, B10599, B10606, B10612, B10617, B10621, B10629, B10637, B10646, B10655, B10656, B10662, B10668, B10670, B10672, B10683, B10684, B10689, B10691, B10696, B10698, B10709, B10710, B10715;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      10570: goto B10570;
      10595: goto B10595;
      10599: goto B10599;
      10606: goto B10606;
      10612: goto B10612;
      10617: goto B10617;
      10621: goto B10621;
      10629: goto B10629;
      10637: goto B10637;
      10646: goto B10646;
      10655: goto B10655;
      10656: goto B10656;
      10662: goto B10662;
      10668: goto B10668;
      10670: goto B10670;
      10672: goto B10672;
      10683: goto B10683;
      10684: goto B10684;
      10689: goto B10689;
      10691: goto B10691;
      10696: goto B10696;
      10698: goto B10698;
      10709: goto B10709;
      10710: goto B10710;
      10715: goto B10715;
    else D.Trap('invalid continuation') end;
  B10570:
    v1 := D.Pool()+882;
    D.Words[D.Global(34)] := v1;
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(31)] := v2;
    v3 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Global(13)] := v3;
    D.ResultWord(0);
    PC := 10595;
    D.Invoke(D.Target(8),43);
    Exit;
  B10595:
    D.ResultWord(0);
    PC := 10599;
    D.Invoke(D.Target(8),27);
    Exit;
  B10599:
    v1 := D.ExternalWord(D.Target(8),5);
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.ExternalWord(D.Target(8),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    begin D.Step(10606); goto B10606 end;
  B10606:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) - (2));
    D.ResultWord(v6);
    begin D.Step(10612); goto B10612 end;
  B10612:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(10655); goto B10655 end else begin D.Step(10617); goto B10617 end;
  B10617:
    v1 := D.Words[D.Global(34)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B10621:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(10)] := 0;
    begin D.Step(10662); goto B10662 end;
  B10629:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(10)] := 1;
    begin D.Step(10662); goto B10662 end;
  B10637:
    v1 := -(1);
    D.Words[D.Global(6)] := v1;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(10)] := 1;
    begin D.Step(10662); goto B10662 end;
  B10646:
    v1 := -(1);
    D.Words[D.Global(6)] := v1;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(10)] := 3;
    begin D.Step(10662); goto B10662 end;
  B10655:
    v1 := D.Argument();
    begin D.Step(10656); goto B10656 end;
  B10656:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(10)] := 0;
    begin D.Step(10662); goto B10662 end;
  B10662:
    D.Words[D.Global(12)] := 1;
    D.Words[D.Global(9)] := 0;
    PC := 10668;
    D.Enter(84,D.Frame^);
    Exit;
  B10668:
    PC := 10670;
    D.Enter(85,D.Frame^);
    Exit;
  B10670:
    PC := 10672;
    D.Enter(21,D.Frame^);
    Exit;
  B10672:
    v1 := D.Words[D.Global(33)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(33)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 10683;
    D.Invoke(D.Target(3),69);
    Exit;
  B10683:
    PC := 10684;
    D.Enter(8,D.Frame^);
    Exit;
  B10684:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 10689;
    D.Invoke(D.Target(3),3);
    Exit;
  B10689:
    PC := 10691;
    D.Enter(61,D.Frame^);
    Exit;
  B10691:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 10696;
    D.Invoke(D.Target(3),3);
    Exit;
  B10696:
    PC := 10698;
    D.Enter(21,D.Frame^);
    Exit;
  B10698:
    v1 := D.Words[D.Global(33)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(33)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 10709;
    D.Invoke(D.Target(3),69);
    Exit;
  B10709:
    PC := 10710;
    D.Enter(8,D.Frame^);
    Exit;
  B10710:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 10715;
    D.Invoke(D.Target(3),3);
    Exit;
  B10715:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    344..384: Routine1;
    385..446: Routine2;
    447..687: Routine3;
    693..730: Routine4;
    731..742: Routine5;
    743..748: Routine6;
    749..766: Routine7;
    767..802: Routine8;
    803..970: Routine10;
    971..983: Routine9;
    984..1121: Routine11;
    1122..1183: Routine12;
    1184..1207: Routine13;
    1208..1650: Routine14;
    1651..1674: Routine15;
    1675..1698: Routine16;
    1699..1731: Routine17;
    1732..1776: Routine18;
    1777..1810: Routine19;
    1811..1856: Routine20;
    1857..1942: Routine21;
    1943..1943: Routine23;
    1953..1953: Routine24;
    1976..2341: Routine22;
    2342..2342: Routine26;
    2348..2603: Routine25;
    2604..2659: Routine27;
    2665..2749: Routine28;
    2789..2814: Routine29;
    2815..2890: Routine30;
    2892..2922: Routine31;
    2927..2948: Routine32;
    2949..3008: Routine33;
    3011..3277: Routine34;
    3316..3414: Routine35;
    3425..3546: Routine36;
    3654..3785: Routine37;
    3786..3854: Routine38;
    3855..3954: Routine39;
    3956..4046: Routine40;
    4053..4202: Routine41;
    4203..4236: Routine42;
    4237..4270: Routine43;
    4271..4534: Routine44;
    4535..4650: Routine46;
    4651..5144: Routine45;
    5145..5242: Routine48;
    5251..6054: Routine47;
    6066..6078: Routine47_1;
    6079..6213: Routine49;
    6216..6370: Routine50;
    6371..6395: Routine52;
    6396..6827: Routine51;
    6829..6891: Routine53;
    6892..6926: Routine54;
    6927..7234: Routine55;
    7236..7356: Routine56;
    7359..7408: Routine57;
    7409..7577: Routine58;
    7578..7597: Routine59;
    7598..7737: Routine60;
    7738..7830: Routine62;
    7831..7935: Routine63;
    7936..8022: Routine64;
    8023..8126: Routine65;
    8127..8210: Routine66;
    8211..8286: Routine67;
    8287..8511: Routine68;
    8512..8547: Routine69;
    8548..8639: Routine70;
    8640..8755: Routine71;
    8756..8860: Routine72;
    8861..8921: Routine73;
    8922..8953: Routine74;
    8954..9004: Routine75;
    9005..9042: Routine76;
    9043..9105: Routine77;
    9106..9168: Routine78;
    9169..9310: Routine79;
    9311..9437: Routine80;
    9438..9499: Routine81;
    9500..9526: Routine82;
    9527..9551: Routine83;
    9552..9742: Routine61;
    9745..10254: Routine84;
    10255..10569: Routine85;
    10570..10715: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

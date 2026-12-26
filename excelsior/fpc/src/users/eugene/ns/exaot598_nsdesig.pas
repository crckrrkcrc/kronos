unit ExAot598_nsDesig;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ns/nsDesig.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init598(var Image: TCodeModule);
procedure Run598(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init598(var Image: TCodeModule);
  const DataBytes: array[0..4031] of Byte = (
    110,115,68,101,115,105,103,0,112,97,110,105,99,58,32,101,114,114,111,114,32,105,110,32,99,111,109,112,105,108,101,114,
    0,0,0,0,114,97,110,103,101,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,65,68,82,58,32,105,108,108,
    101,103,97,108,32,112,97,114,97,109,101,116,101,114,0,0,77,73,78,58,32,105,108,108,101,103,97,108,32,116,121,112,
    101,0,0,0,88,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,185,7,0,0,123,7,0,0,
    206,7,0,0,143,7,0,0,164,7,0,0,132,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,
    216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,
    216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,
    216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,
    216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,
    216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,
    216,7,0,0,216,7,0,0,216,7,0,0,216,7,0,0,95,7,0,0,102,7,0,0,216,7,0,0,216,7,0,0,
    216,7,0,0,109,7,0,0,116,7,0,0,77,65,88,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,0,
    10,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,66,8,0,0,45,8,0,0,135,8,0,0,
    89,8,0,0,112,8,0,0,54,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,
    146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,
    146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,
    146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,
    146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,
    146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,
    146,8,0,0,146,8,0,0,146,8,0,0,17,8,0,0,24,8,0,0,146,8,0,0,146,8,0,0,146,8,0,0,
    31,8,0,0,38,8,0,0,76,79,87,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,0,25,9,0,0,
    246,8,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,
    33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,196,8,0,0,210,8,0,0,33,9,0,0,
    228,8,0,0,33,9,0,0,203,8,0,0,219,8,0,0,237,8,0,0,33,9,0,0,33,9,0,0,33,9,0,0,
    33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,
    33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,
    33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,
    33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,
    33,9,0,0,33,9,0,0,33,9,0,0,253,8,0,0,4,9,0,0,33,9,0,0,33,9,0,0,33,9,0,0,
    11,9,0,0,18,9,0,0,72,73,71,72,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,189,9,0,0,
    170,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,
    197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,156,9,0,0,197,9,0,0,197,9,0,0,
    197,9,0,0,197,9,0,0,163,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,
    197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,
    197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,
    197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,
    197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,
    197,9,0,0,197,9,0,0,197,9,0,0,173,9,0,0,176,9,0,0,197,9,0,0,197,9,0,0,197,9,0,0,
    179,9,0,0,182,9,0,0,76,69,78,58,32,105,110,116,101,103,101,114,32,111,118,101,114,102,108,111,119,0,0,0,
    76,69,78,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,0,91,11,0,0,72,11,0,0,99,11,0,0,
    99,11,0,0,99,11,0,0,99,11,0,0,49,11,0,0,17,11,0,0,26,11,0,0,52,11,0,0,55,11,0,0,
    37,11,0,0,99,11,0,0,99,11,0,0,58,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,
    65,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,
    99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,
    99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,
    99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,
    99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,
    99,11,0,0,75,11,0,0,78,11,0,0,99,11,0,0,99,11,0,0,99,11,0,0,81,11,0,0,84,11,0,0,
    114,101,99,111,114,100,32,102,105,101,108,100,32,115,105,122,101,32,109,117,115,116,32,98,101,32,99,111,110,115,116,97,
    110,116,0,0,184,13,0,0,254,13,0,0,170,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,
    8,13,0,0,71,13,0,0,80,13,0,0,29,13,0,0,50,13,0,0,89,13,0,0,107,13,0,0,211,13,0,0,
    201,13,0,0,125,13,0,0,143,13,0,0,152,13,0,0,191,13,0,0,206,13,0,0,134,13,0,0,161,13,0,0,
    196,13,0,0,98,13,0,0,116,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,
    254,13,0,0,237,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,244,13,0,0,
    254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,
    254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,
    254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,254,13,0,0,223,13,0,0,216,13,0,0,
    254,13,0,0,254,13,0,0,254,13,0,0,230,13,0,0,177,13,0,0,83,73,71,78,58,32,105,108,108,101,103,97,
    108,32,116,121,112,101,0,0,116,14,0,0,152,14,0,0,106,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,
    152,14,0,0,42,14,0,0,84,14,0,0,88,14,0,0,56,14,0,0,70,14,0,0,90,14,0,0,152,14,0,0,
    86,14,0,0,125,14,0,0,96,14,0,0,100,14,0,0,102,14,0,0,121,14,0,0,127,14,0,0,98,14,0,0,
    104,14,0,0,123,14,0,0,92,14,0,0,94,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,
    152,14,0,0,152,14,0,0,144,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,
    149,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,
    152,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,
    152,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,134,14,0,0,
    129,14,0,0,152,14,0,0,152,14,0,0,152,14,0,0,139,14,0,0,111,14,0,0,58,15,0,0,121,15,0,0,
    121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,
    121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,
    121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,
    121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,
    121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,
    121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,
    121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,
    121,15,0,0,58,15,0,0,58,15,0,0,121,15,0,0,121,15,0,0,121,15,0,0,58,15,0,0,157,15,0,0,
    16,16,0,0,16,16,0,0,170,15,0,0,183,15,0,0,203,15,0,0,223,15,0,0,243,15,0,0,0,16,0,0,
    19,16,0,0,19,16,0,0,19,16,0,0,16,16,0,0,19,16,0,0,19,16,0,0,19,16,0,0,19,16,0,0,
    52,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,
    75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,
    75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,
    75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,
    75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,
    75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,
    75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,
    75,16,0,0,75,16,0,0,75,16,0,0,52,16,0,0,52,16,0,0,75,16,0,0,75,16,0,0,75,16,0,0,
    52,16,0,0,109,117,115,116,32,98,101,32,97,114,114,97,121,0,0,0,109,117,115,116,32,98,101,32,97,114,114,97,
    121,0,0,0,49,20,0,0,163,20,0,0,163,20,0,0,54,20,0,0,63,20,0,0,72,20,0,0,81,20,0,0,
    163,20,0,0,90,20,0,0,99,20,0,0,163,20,0,0,108,20,0,0,117,20,0,0,126,20,0,0,135,20,0,0,
    144,20,0,0,153,20,0,0,54,22,0,0,205,22,0,0,205,22,0,0,72,22,0,0,83,22,0,0,94,22,0,0,
    105,22,0,0,61,22,0,0,116,22,0,0,127,22,0,0,205,22,0,0,138,22,0,0,149,22,0,0,160,22,0,0,
    171,22,0,0,182,22,0,0,193,22,0,0,109,117,115,116,32,98,101,32,100,121,110,97,114,114,0,0,109,117,115,116,
    32,98,101,32,100,121,110,97,114,114,0,0,102,111,114,109,97,108,32,112,114,111,99,101,100,117,114,101,115,32,117,110,
    114,101,97,108,105,115,101,100,0,0,0,0,123,105,32,46,46,32,106,125,32,45,32,117,110,114,101,97,108,105,122,101,
    100,0,0,0,97,103,103,114,101,103,97,116,101,32,115,105,122,101,32,109,117,115,116,32,98,101,32,99,111,110,115,116,
    97,110,116,0,97,103,103,114,101,103,97,116,101,32,115,105,122,101,32,109,117,115,116,32,98,101,32,99,111,110,115,116,
    97,110,116,0,117,110,114,101,97,108,105,122,101,100,0,0,109,117,115,116,32,98,101,32,100,101,115,105,103,110,97,116,
    111,114,0,0,81,28,0,0,86,28,0,0,135,28,0,0,135,28,0,0,111,28,0,0,135,28,0,0,135,28,0,0,
    135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,
    135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,
    135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,
    129,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,124,28,0,0,135,28,0,0,
    135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,
    135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,
    135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,135,28,0,0,96,28,0,0,106,28,0,0,135,28,0,0,
    135,28,0,0,135,28,0,0,101,28,0,0,91,28,0,0,109,117,115,116,32,98,101,32,100,101,115,105,103,110,97,116,
    111,114,0,0,24,29,0,0,138,29,0,0,138,29,0,0,29,29,0,0,38,29,0,0,47,29,0,0,56,29,0,0,
    138,29,0,0,65,29,0,0,74,29,0,0,138,29,0,0,83,29,0,0,92,29,0,0,101,29,0,0,110,29,0,0,
    119,29,0,0,128,29,0,0,178,28,0,0,183,28,0,0,238,28,0,0,238,28,0,0,213,28,0,0,238,28,0,0,
    238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,
    238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,
    238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,
    238,28,0,0,232,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,227,28,0,0,
    238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,
    238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,
    238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,238,28,0,0,195,28,0,0,207,28,0,0,
    238,28,0,0,238,28,0,0,238,28,0,0,201,28,0,0,189,28,0,0,162,29,0,0,97,1,0,0,202,2,0,0,
    135,2,0,0,65,2,0,0,246,1,0,0,156,1,0,0,253,2,0,0,104,6,0,0,159,6,0,0,146,6,0,0,
    125,6,0,0,227,6,0,0,239,6,0,0,5,14,0,0,244,3,0,0,230,5,0,0,32,5,0,0,80,16,0,0,
    40,4,0,0,45,9,0,0,45,3,0,0,96,3,0,0,238,26,0,0,172,3,0,0,208,3,0,0,50,7,0,0,
    228,7,0,0,158,8,0,0,118,9,0,0,235,10,0,0,226,12,0,0,228,14,0,0,167,14,0,0,33,15,0,0,
    126,15,0,0,30,16,0,0,245,19,0,0,178,21,0,0,54,28,0,0,147,28,0,0,20,1,0,0,21,4,0,0,
    251,6,0,0,83,9,0,0,209,9,0,0,16,10,0,0,30,12,0,0,111,11,0,0,199,11,0,0,156,11,0,0,
    51,12,0,0,146,12,0,0,170,16,0,0,70,18,0,0,92,18,0,0,42,19,0,0,4,22,0,0,209,22,0,0,
    53,23,0,0,83,23,0,0,117,23,0,0,133,23,0,0,41,24,0,0,229,23,0,0,11,24,0,0,198,25,0,0,
    68,27,0,0,145,29,0,0,35,0,0,0,7,0,0,0,34,0,0,0,7,0,0,0,33,0,0,0,7,0,0,0,
    32,0,0,0,7,0,0,0,31,0,0,0,7,0,0,0,30,0,0,0,4,0,0,0,2,0,0,0,5,0,0,0);

  begin with Image do begin
    Name := 'nsDesig'; Path := Name+'.pas';
    Pool := 925; Procs := 69; Code := Procs;
    Multi := 7; Extra := 44;
    Globals := 46; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 597;
    Imports[2].Target := 234;
    Imports[3].Target := 231;
    Imports[4].Target := 226;
    Imports[5].Target := 227;
    Imports[6].Target := 369;
  end end;

procedure Run598(var PC: Integer; const D: TDirectContext);
  procedure Routine41;
  label B276, B286, B293, B298, B300, B320, B324, B346, B348, B352;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      276: goto B276;
      286: goto B286;
      293: goto B293;
      298: goto B298;
      300: goto B300;
      320: goto B320;
      324: goto B324;
      346: goto B346;
      348: goto B348;
      352: goto B352;
    else D.Trap('invalid continuation') end;
  B276:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(298); goto B298 end end else begin D.Step(286); goto B286 end;
  B286:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(298); goto B298 end end else begin D.Step(293); goto B293 end;
  B293:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(298); goto B298 end;
  B298:
    v1 := D.Argument();
    if v1=0 then begin D.Step(324); goto B324 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := D.Words[D.Global(36)];
    v2 := SarLongInt(v1,12 and 31);
    D.Store(v2);
    v3 := D.Words[D.Global(36)];
    v4 := v3 and (4095);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.ExternalWord(D.Target(2),10);
    D.Store(v9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 320;
    D.IndirectCall();
    Exit;
  B320:
    D.Release(1);
    begin D.Step(348); goto B348 end;
  B324:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := SarLongInt(v2,12 and 31);
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := v5 and (4095);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.ExternalWord(D.Target(2),10);
    D.Store(v11);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 346;
    D.IndirectCall();
    Exit;
  B346:
    D.Release(1);
    begin D.Step(348); goto B348 end;
  B348:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B352:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B353, B361, B374;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      353: goto B353;
      361: goto B361;
      374: goto B374;
    else D.Trap('invalid continuation') end;
  B353:
    D.Reserve(1);
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(374); goto B374 end else begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Global(9);
    v2 := D.Global(10);
    v3 := D.Words[D.Global(21)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(28);
    PC := 374;
    D.Invoke(D.Target(3),10);
    Exit;
  B374:
    v1 := D.Words[D.Global(9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Global(10)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.Words[D.Check(Int64(v4)+0)] := 14;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+4)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+5)] := 0;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+6)] := 0;
    v11 := D.Global(21);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Global(21)];
    v13 := LongInt(Int64(v12) - (1));
    D.ResultWord(v13);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B412, B421, B434;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      412: goto B412;
      421: goto B421;
      434: goto B434;
    else D.Trap('invalid continuation') end;
  B412:
    D.Reserve(1);
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Global(18)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(434); goto B434 end else begin D.Step(421); goto B421 end;
  B421:
    v1 := D.Global(17);
    v2 := D.Global(18);
    v3 := D.Words[D.Global(24)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(64);
    PC := 434;
    D.Invoke(D.Target(3),10);
    Exit;
  B434:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(24)];
    v3 := D.Words[D.Global(18)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.Words[D.Check(Int64(v5)+0)] := 7;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+3)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+4)] := 0;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+5)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+6)] := 0;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+7)] := 7;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+8)] := 0;
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+9)] := 0;
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v15)+10)] := 0;
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v16)+11)] := 0;
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v17)+12)] := 0;
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v18)+13)] := 0;
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v19)+14)] := 1;
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v20)+15)] := 4;
    v21 := D.Global(24);
    Inc(D.Words[D.Check(v21)],1);
    v22 := D.Words[D.Global(24)];
    v23 := LongInt(Int64(v22) - (1));
    D.ResultWord(v23);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B502, B514, B527, B540, B569;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      502: goto B502;
      514: goto B514;
      527: goto B527;
      540: goto B540;
      569: goto B569;
    else D.Trap('invalid continuation') end;
  B502:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(527); goto B527 end else begin D.Step(514); goto B514 end;
  B514:
    v1 := D.Global(3);
    v2 := D.Global(4);
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(8);
    PC := 527;
    D.Invoke(D.Target(3),10);
    Exit;
  B527:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(569); goto B569 end else begin D.Step(540); goto B540 end;
  B540:
    v1 := D.Words[D.Global(3)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Global(3)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(4)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Int64(v7) + (v7));
    v10 := LongInt(Int64(v6) + (v9));
    D.Words[D.Check(Int64(v10)+1)] := 0;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(540); goto B540 end else begin D.Step(569); goto B569 end;
  B569:
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B577, B585, B588, B597, B610, B623, B639;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      577: goto B577;
      585: goto B585;
      588: goto B588;
      597: goto B597;
      610: goto B610;
      623: goto B623;
      639: goto B639;
    else D.Trap('invalid continuation') end;
  B577:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(588); goto B588 end else begin D.Step(585); goto B585 end;
  B585:
    D.Trap('TRAP 72');
    Exit;
  B588:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(610); goto B610 end else begin D.Step(597); goto B597 end;
  B597:
    v1 := D.Global(6);
    v2 := D.Global(7);
    v3 := D.Words[D.Global(8)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 610;
    D.Invoke(D.Target(3),10);
    Exit;
  B610:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(639); goto B639 end else begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Words[D.Global(6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(623); goto B623 end else begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Global(8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B647, B655, B667, B678;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      647: goto B647;
      655: goto B655;
      667: goto B667;
      678: goto B678;
    else D.Trap('invalid continuation') end;
  B647:
    D.Reserve(1);
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(678); goto B678 end else begin D.Step(655); goto B655 end;
  B655:
    v1 := D.Global(13);
    v2 := D.Global(14);
    v3 := D.Words[D.Global(23)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(8);
    PC := 667;
    D.Invoke(D.Target(3),10);
    Exit;
  B667:
    v1 := D.Global(15);
    v2 := D.Global(16);
    v3 := D.Words[D.Global(14)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 678;
    D.Invoke(D.Target(3),10);
    Exit;
  B678:
    v1 := D.Words[D.Global(13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(14)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Global(15)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Global(23)];
    v11 := D.Words[D.Global(16)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := -(1);
    D.Words[D.Check(Int64(v9)+(v10))] := v12;
    v13 := D.Global(23);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Global(23)];
    v15 := LongInt(Int64(v14) - (1));
    D.ResultWord(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B714, B722, B735;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      714: goto B714;
      722: goto B722;
      735: goto B735;
    else D.Trap('invalid continuation') end;
  B714:
    D.Reserve(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(735); goto B735 end else begin D.Step(722); goto B722 end;
  B722:
    v1 := D.Global(11);
    v2 := D.Global(12);
    v3 := D.Words[D.Global(22)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(16);
    PC := 735;
    D.Invoke(D.Target(3),10);
    Exit;
  B735:
    v1 := D.Words[D.Global(11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(12)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+3)] := 0;
    v9 := D.Global(22);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Global(22)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B765, B772, B784;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      765: goto B765;
      772: goto B772;
      784: goto B784;
    else D.Trap('invalid continuation') end;
  B765:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Global(20)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(784); goto B784 end else begin D.Step(772); goto B772 end;
  B772:
    v1 := D.Global(19);
    v2 := D.Global(20);
    v3 := D.Words[D.Global(25)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(8);
    PC := 784;
    D.Invoke(D.Target(3),10);
    Exit;
  B784:
    v1 := D.Words[D.Global(19)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Global(20)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Global(25);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Global(25)];
    v10 := LongInt(Int64(v9) - (1));
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B813, B826, B837, B851, B855;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      813: goto B813;
      826: goto B826;
      837: goto B837;
      851: goto B851;
      855: goto B855;
    else D.Trap('invalid continuation') end;
  B813:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(30)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v3 >= v5);
    if v6=0 then begin D.Step(837); goto B837 end else begin D.Step(826); goto B826 end;
  B826:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 837;
    D.Enter(41,D.Frame^);
    Exit;
  B837:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (7);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := Ord(v6 > v8);
    if v9=0 then begin D.Step(855); goto B855 end else begin D.Step(851); goto B851 end;
  B851:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(855); goto B855 end;
  B855:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(32)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B864, B877, B880, B887, B890, B897, B898, B910, B916, B917, B922, B926, B928, B934, B935;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      864: goto B864;
      877: goto B877;
      880: goto B880;
      887: goto B887;
      890: goto B890;
      897: goto B897;
      898: goto B898;
      910: goto B910;
      916: goto B916;
      917: goto B917;
      922: goto B922;
      926: goto B926;
      928: goto B928;
      934: goto B934;
      935: goto B935;
    else D.Trap('invalid continuation') end;
  B864:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(30)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (8));
    v7 := Ord(v3 < v6);
    if v7=0 then begin D.Step(880); goto B880 end else begin D.Step(877); goto B877 end;
  B877:
    D.Trap('TRAP 72');
    Exit;
  B880:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(30)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(890); goto B890 end else begin D.Step(887); goto B887 end;
  B887:
    D.Trap('TRAP 72');
    Exit;
  B890:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(898); goto B898 end else begin D.Step(897); goto B897 end;
  B897:
    D.ReturnFrame();
    Exit;
  B898:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := v3 and (7);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    if v6=0 then begin D.Step(917); goto B917 end else begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(917); goto B917 end else begin D.Step(916); goto B916 end;
  B916:
    D.ReturnFrame();
    Exit;
  B917:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(926); goto B926 end end else begin D.Step(922); goto B922 end;
  B922:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    D.ResultWord(v3);
    begin D.Step(926); goto B926 end;
  B926:
    v1 := D.Argument();
    if v1=0 then begin D.Step(935); goto B935 end else begin D.Step(928); goto B928 end;
  B928:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(935); goto B935 end else begin D.Step(934); goto B934 end;
  B934:
    D.ReturnFrame();
    Exit;
  B935:
    v1 := D.Words[D.Global(30)];
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(890); goto B890 end;
  end;
  procedure Routine24;
  label B940;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      940: goto B940;
    else D.Trap('invalid continuation') end;
  B940:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v10)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v12)+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v14)+6)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v16) + (7));
    v18 := D.Words[D.Global(30)];
    D.ForwardWords(v17,v18,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B976;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      976: goto B976;
    else D.Trap('invalid continuation') end;
  B976:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.ExternalAddress(D.Target(6),4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Global(8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Global(21)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.Words[D.Global(22)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.Words[D.Global(23)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.Words[D.Global(24)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    D.Words[D.Global(5)] := v15;
    v16 := D.Words[D.Global(30)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := LongInt(Int64(v17) + (7));
    D.ForwardWords(v16,v18,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1012, B1017, B1019, B1025, B1027, B1033, B1035, B1041, B1043;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1012: goto B1012;
      1017: goto B1017;
      1019: goto B1019;
      1025: goto B1025;
      1027: goto B1027;
      1033: goto B1033;
      1035: goto B1035;
      1041: goto B1041;
      1043: goto B1043;
    else D.Trap('invalid continuation') end;
  B1012:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if v3=0 then begin D.Step(1019); goto B1019 end else begin D.Step(1017); goto B1017 end;
  B1017:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1019:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(1027); goto B1027 end else begin D.Step(1025); goto B1025 end;
  B1025:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1027:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(1035); goto B1035 end else begin D.Step(1033); goto B1033 end;
  B1033:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1035:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(1043); goto B1043 end else begin D.Step(1041); goto B1041 end;
  B1041:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1043:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B1045, B1052, B1063;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1045: goto B1045;
      1052: goto B1052;
      1063: goto B1063;
    else D.Trap('invalid continuation') end;
  B1045:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 7);
    if v4=0 then begin D.Step(1063); goto B1063 end else begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1063;
    D.Enter(41,D.Frame^);
    Exit;
  B1063:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1064, B1073, B1077, B1079, B1086, B1087, B1096, B1107, B1111, B1128, B1141, B1160, B1169, B1178, B1184, B1191, B1192, B1196, B1205, B1223, B1225, B1242, B1255, B1274, B1283, B1303, B1311;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1064: goto B1064;
      1073: goto B1073;
      1077: goto B1077;
      1079: goto B1079;
      1086: goto B1086;
      1087: goto B1087;
      1096: goto B1096;
      1107: goto B1107;
      1111: goto B1111;
      1128: goto B1128;
      1141: goto B1141;
      1160: goto B1160;
      1169: goto B1169;
      1178: goto B1178;
      1184: goto B1184;
      1191: goto B1191;
      1192: goto B1192;
      1196: goto B1196;
      1205: goto B1205;
      1223: goto B1223;
      1225: goto B1225;
      1242: goto B1242;
      1255: goto B1255;
      1274: goto B1274;
      1283: goto B1283;
      1303: goto B1303;
      1311: goto B1311;
    else D.Trap('invalid continuation') end;
  B1064:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 11);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1077); goto B1077 end end else begin D.Step(1073); goto B1073 end;
  B1073:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 12);
    D.ResultWord(v3);
    begin D.Step(1077); goto B1077 end;
  B1077:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1178); goto B1178 end else begin D.Step(1079); goto B1079 end;
  B1079:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1087); goto B1087 end else begin D.Step(1086); goto B1086 end;
  B1086:
    D.ReturnFrame();
    Exit;
  B1087:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(28)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1107); goto B1107 end else begin D.Step(1096); goto B1096 end;
  B1096:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+4)] := 8;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v3)+6)] := v4;
    D.ReturnFrame();
    Exit;
  B1107:
    v1 := D.Words[D.Global(32)];
    D.ResultWord(v1);
    PC := 1111;
    D.Enter(21,D.Frame^);
    Exit;
  B1111:
    v1 := D.Words[D.Global(34)];
    D.Words[D.Check(Int64(v1)+4)] := 8;
    v2 := D.Words[D.Global(34)];
    D.Words[D.Check(Int64(v2)+5)] := 8;
    v3 := D.Words[D.Global(34)];
    v4 := D.Words[D.Global(32)];
    D.ResultWord(14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1128;
    D.Invoke(D.Target(6),9);
    Exit;
  B1128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(28)];
    v4 := LongInt(Int64(v3) - (3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(1169); goto B1169 end else begin D.Step(1141); goto B1141 end;
  B1141:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Global(32)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Global(35)];
    D.Words[D.Check(Int64(v4)+5)] := 8;
    v5 := D.Words[D.Global(35)];
    v6 := D.Words[D.Global(32)];
    D.ResultWord(14);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 1160;
    D.Invoke(D.Target(6),9);
    Exit;
  B1160:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1141); goto B1141 end else begin D.Step(1169); goto B1169 end;
  B1169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(32)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v2)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(1311); goto B1311 end else begin D.Step(1184); goto B1184 end;
  B1184:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1192); goto B1192 end else begin D.Step(1191); goto B1191 end;
  B1191:
    D.ReturnFrame();
    Exit;
  B1192:
    v1 := D.Words[D.Global(32)];
    D.ResultWord(v1);
    PC := 1196;
    D.Enter(21,D.Frame^);
    Exit;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(28)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1205); goto B1205 end;
  B1205:
    v1 := D.Words[D.Global(34)];
    D.Words[D.Check(Int64(v1)+4)] := 8;
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Global(34)];
    v6 := D.Words[D.Global(32)];
    D.ResultWord(14);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 1223;
    D.Invoke(D.Target(6),9);
    Exit;
  B1223:
    begin D.Step(1303); goto B1303 end;
  B1225:
    v1 := D.Words[D.Global(34)];
    D.Words[D.Check(Int64(v1)+4)] := 8;
    v2 := D.Words[D.Global(34)];
    D.Words[D.Check(Int64(v2)+5)] := 8;
    v3 := D.Words[D.Global(34)];
    v4 := D.Words[D.Global(32)];
    D.ResultWord(14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1242;
    D.Invoke(D.Target(6),9);
    Exit;
  B1242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(28)];
    v4 := LongInt(Int64(v3) - (3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(1283); goto B1283 end else begin D.Step(1255); goto B1255 end;
  B1255:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Global(32)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Global(35)];
    D.Words[D.Check(Int64(v4)+5)] := 8;
    v5 := D.Words[D.Global(35)];
    v6 := D.Words[D.Global(32)];
    D.ResultWord(14);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 1274;
    D.Invoke(D.Target(6),9);
    Exit;
  B1274:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1255); goto B1255 end else begin D.Step(1283); goto B1283 end;
  B1283:
    v1 := D.Words[D.Global(35)];
    v2 := D.Words[D.Global(32)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Global(35)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+5)] := v6;
    v7 := D.Words[D.Global(35)];
    v8 := D.Words[D.Global(32)];
    D.ResultWord(14);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 1303;
    D.Invoke(D.Target(6),9);
    Exit;
  B1303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(32)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(1311); goto B1311 end;
  B1311:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1312, B1327, B1330, B1334, B1339, B1346, B1349, B1356, B1357, B1364, B1365, B1371, B1392, B1398, B1406, B1412, B1415, B1420, B1427, B1430, B1437, B1438, B1445, B1446, B1451, B1454, B1464, B1487, B1509;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1312: goto B1312;
      1327: goto B1327;
      1330: goto B1330;
      1334: goto B1334;
      1339: goto B1339;
      1346: goto B1346;
      1349: goto B1349;
      1356: goto B1356;
      1357: goto B1357;
      1364: goto B1364;
      1365: goto B1365;
      1371: goto B1371;
      1392: goto B1392;
      1398: goto B1398;
      1406: goto B1406;
      1412: goto B1412;
      1415: goto B1415;
      1420: goto B1420;
      1427: goto B1427;
      1430: goto B1430;
      1437: goto B1437;
      1438: goto B1438;
      1445: goto B1445;
      1446: goto B1446;
      1451: goto B1451;
      1454: goto B1454;
      1464: goto B1464;
      1487: goto B1487;
      1509: goto B1509;
    else D.Trap('invalid continuation') end;
  B1312:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord((Cardinal(v5)<32) and Odd(Cardinal(22) shr (v5 and 31)));
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(1330); goto B1330 end else begin D.Step(1327); goto B1327 end;
  B1327:
    D.Trap('TRAP 72');
    Exit;
  B1330:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(1365); goto B1365 end else begin D.Step(1334); goto B1334 end;
  B1334:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 4);
    if v2=0 then begin D.Step(1364); goto B1364 end else begin D.Step(1339); goto B1339 end;
  B1339:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 1346;
    D.Enter(21,D.Frame^);
    Exit;
  B1346:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1357); goto B1357 end else begin D.Step(1349); goto B1349 end;
  B1349:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 1356;
    D.Invoke(D.Target(6),35);
    Exit;
  B1356:
    D.ReturnFrame();
    Exit;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 1364;
    D.Invoke(D.Target(6),36);
    Exit;
  B1364:
    D.ReturnFrame();
    Exit;
  B1365:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(1392); goto B1392 end else begin D.Step(1371); goto B1371 end;
  B1371:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Cardinal(v7) shl (3 and 31));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.BitTransfer(False);
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+0)] := 7;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+5)] := 0;
    begin D.Step(1446); goto B1446 end;
  B1392:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(1406); goto B1406 end else begin D.Step(1398); goto B1398 end;
  B1398:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    begin D.Step(1446); goto B1446 end;
  B1406:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3=0 then begin D.Step(1446); goto B1446 end else begin D.Step(1412); goto B1412 end;
  B1412:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1415;
    D.Enter(19,D.Frame^);
    Exit;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 4);
    if v2=0 then begin D.Step(1445); goto B1445 end else begin D.Step(1420); goto B1420 end;
  B1420:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 1427;
    D.Enter(21,D.Frame^);
    Exit;
  B1427:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1438); goto B1438 end else begin D.Step(1430); goto B1430 end;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 1437;
    D.Invoke(D.Target(6),35);
    Exit;
  B1437:
    D.ReturnFrame();
    Exit;
  B1438:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 1445;
    D.Invoke(D.Target(6),36);
    Exit;
  B1445:
    D.ReturnFrame();
    Exit;
  B1446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 4);
    if v2=0 then begin D.Step(1509); goto B1509 end else begin D.Step(1451); goto B1451 end;
  B1451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1487); goto B1487 end else begin D.Step(1454); goto B1454 end;
  B1454:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v5) shr (v3 and 31)));
    if v6=0 then begin D.Step(1487); goto B1487 end else begin D.Step(1464); goto B1464 end;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Int64(31) - (v4));
    v6 := Ord(v5 >= 0);
    v7 := LongInt(RorDWord(Cardinal(v6),1 and 31));
    v8 := SarLongInt(v7,v5 and 31);
    v9 := v2 or (v8);
    D.Words[D.Check(Int64(v1)+4)] := v9;
    D.ReturnFrame();
    Exit;
  B1487:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Int64(31) - (v4));
    v6 := Ord(v5 >= 0);
    v7 := LongInt(RorDWord(Cardinal(v6),1 and 31));
    v8 := SarLongInt(v7,v5 and 31);
    v9 := v2 and not (v8);
    D.Words[D.Check(Int64(v1)+4)] := v9;
    begin D.Step(1509); goto B1509 end;
  B1509:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1510, B1522, B1525, B1531, B1539, B1545, B1566, B1572, B1574, B1579, B1582, B1592, B1616, B1638;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1510: goto B1510;
      1522: goto B1522;
      1525: goto B1525;
      1531: goto B1531;
      1539: goto B1539;
      1545: goto B1545;
      1566: goto B1566;
      1572: goto B1572;
      1574: goto B1574;
      1579: goto B1579;
      1582: goto B1582;
      1592: goto B1592;
      1616: goto B1616;
      1638: goto B1638;
    else D.Trap('invalid continuation') end;
  B1510:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(22) shr (v4 and 31)));
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1525); goto B1525 end else begin D.Step(1522); goto B1522 end;
  B1522:
    D.Trap('TRAP 72');
    Exit;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(1539); goto B1539 end else begin D.Step(1531); goto B1531 end;
  B1531:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    begin D.Step(1574); goto B1574 end;
  B1539:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(1566); goto B1566 end else begin D.Step(1545); goto B1545 end;
  B1545:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Cardinal(v7) shl (3 and 31));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.BitTransfer(False);
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+0)] := 7;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+5)] := 0;
    begin D.Step(1574); goto B1574 end;
  B1566:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3=0 then begin D.Step(1574); goto B1574 end else begin D.Step(1572); goto B1572 end;
  B1572:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1574:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 4);
    if v2=0 then begin D.Step(1638); goto B1638 end else begin D.Step(1579); goto B1579 end;
  B1579:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1616); goto B1616 end else begin D.Step(1582); goto B1582 end;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v5) shr (v3 and 31)));
    if v6=0 then begin D.Step(1616); goto B1616 end else begin D.Step(1592); goto B1592 end;
  B1592:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Int64(31) - (v4));
    v6 := Ord(v5 >= 0);
    v7 := LongInt(RorDWord(Cardinal(v6),1 and 31));
    v8 := SarLongInt(v7,v5 and 31);
    v9 := v2 or (v8);
    D.Words[D.Check(Int64(v1)+4)] := v9;
    begin D.Step(1638); goto B1638 end;
  B1616:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    if (v4<0) or (v4>31) then D.Trap('range');
    v5 := LongInt(Int64(31) - (v4));
    v6 := Ord(v5 >= 0);
    v7 := LongInt(RorDWord(Cardinal(v6),1 and 31));
    v8 := SarLongInt(v7,v5 and 31);
    v9 := v2 and not (v8);
    D.Words[D.Check(Int64(v1)+4)] := v9;
    begin D.Step(1638); goto B1638 end;
  B1638:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1640, B1646, B1654, B1660;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1640: goto B1640;
      1646: goto B1646;
      1654: goto B1654;
      1660: goto B1660;
    else D.Trap('invalid continuation') end;
  B1640:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1660); goto B1660 end end else begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 17);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1660); goto B1660 end end else begin D.Step(1654); goto B1654 end;
  B1654:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 22);
    D.ResultWord(v3);
    begin D.Step(1660); goto B1660 end;
  B1660:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1661, B1667, B1675, B1681;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1661: goto B1661;
      1667: goto B1667;
      1675: goto B1675;
      1681: goto B1681;
    else D.Trap('invalid continuation') end;
  B1661:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1681); goto B1681 end end else begin D.Step(1667); goto B1667 end;
  B1667:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 19);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1681); goto B1681 end end else begin D.Step(1675); goto B1675 end;
  B1675:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    D.ResultWord(v3);
    begin D.Step(1681); goto B1681 end;
  B1681:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1682, B1688, B1694;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1682: goto B1682;
      1688: goto B1688;
      1694: goto B1694;
    else D.Trap('invalid continuation') end;
  B1682:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1694); goto B1694 end end else begin D.Step(1688); goto B1688 end;
  B1688:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 25);
    D.ResultWord(v3);
    begin D.Step(1694); goto B1694 end;
  B1694:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1695, B1705, B1707, B1715, B1723, B1731, B1733, B1737, B1742, B1744, B1751, B1757;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1695: goto B1695;
      1705: goto B1705;
      1707: goto B1707;
      1715: goto B1715;
      1723: goto B1723;
      1731: goto B1731;
      1733: goto B1733;
      1737: goto B1737;
      1742: goto B1742;
      1744: goto B1744;
      1751: goto B1751;
      1757: goto B1757;
    else D.Trap('invalid continuation') end;
  B1695:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1707); goto B1707 end else begin D.Step(1705); goto B1705 end;
  B1705:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1707:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 21);
    if v3=0 then begin D.Step(1733); goto B1733 end else begin D.Step(1715); goto B1715 end;
  B1715:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 22);
    if v3=0 then begin D.Step(1733); goto B1733 end else begin D.Step(1723); goto B1723 end;
  B1723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 23);
    if v3=0 then begin D.Step(1733); goto B1733 end else begin D.Step(1731); goto B1731 end;
  B1731:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1737); goto B1737 end;
  B1737:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1744); goto B1744 end else begin D.Step(1742); goto B1742 end;
  B1742:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1744:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(1757); goto B1757 end else begin D.Step(1751); goto B1751 end;
  B1751:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1737); goto B1737 end;
  B1757:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 10);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1763, B1769, B1774;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1763: goto B1763;
      1769: goto B1769;
      1774: goto B1774;
    else D.Trap('invalid continuation') end;
  B1763:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1774); goto B1774 end end else begin D.Step(1769); goto B1769 end;
  B1769:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 9);
    D.ResultWord(v3);
    begin D.Step(1774); goto B1774 end;
  B1774:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1775, B1781, B1786;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1775: goto B1775;
      1781: goto B1781;
      1786: goto B1786;
    else D.Trap('invalid continuation') end;
  B1775:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1786); goto B1786 end end else begin D.Step(1781); goto B1781 end;
  B1781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 15);
    D.ResultWord(v3);
    begin D.Step(1786); goto B1786 end;
  B1786:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B1787, B1794, B1801, B1807, B1826, B1832, B1836, B1838, B1841;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1787: goto B1787;
      1794: goto B1794;
      1801: goto B1801;
      1807: goto B1807;
      1826: goto B1826;
      1832: goto B1832;
      1836: goto B1836;
      1838: goto B1838;
      1841: goto B1841;
    else D.Trap('invalid continuation') end;
  B1787:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 12);
    if v4=0 then begin D.Step(1801); goto B1801 end else begin D.Step(1794); goto B1794 end;
  B1794:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B1801:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(1826); goto B1826 end else begin D.Step(1807); goto B1807 end;
  B1807:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(32);
    D.BitTransfer(False);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+0)] := 7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B1826:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 11);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1836); goto B1836 end end else begin D.Step(1832); goto B1832 end;
  B1832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    D.ResultWord(v3);
    begin D.Step(1836); goto B1836 end;
  B1836:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1841); goto B1841 end else begin D.Step(1838); goto B1838 end;
  B1838:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1841;
    D.Enter(19,D.Frame^);
    Exit;
  B1841:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1842, B1855, B1866, B1877, B1880, B1886, B1887, B1893, B1894, B1900, B1901, B1907, B1908, B1914, B1915, B1924, B1935, B1955, B1956, B1976, B1977, B1997, B1998, B2007, B2008, B2019;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1842: goto B1842;
      1855: goto B1855;
      1866: goto B1866;
      1877: goto B1877;
      1880: goto B1880;
      1886: goto B1886;
      1887: goto B1887;
      1893: goto B1893;
      1894: goto B1894;
      1900: goto B1900;
      1901: goto B1901;
      1907: goto B1907;
      1908: goto B1908;
      1914: goto B1914;
      1915: goto B1915;
      1924: goto B1924;
      1935: goto B1935;
      1955: goto B1955;
      1956: goto B1956;
      1976: goto B1976;
      1977: goto B1977;
      1997: goto B1997;
      1998: goto B1998;
      2007: goto B2007;
      2008: goto B2008;
      2019: goto B2019;
    else D.Trap('invalid continuation') end;
  B1842:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+25;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1866); goto B1866 end else begin D.Step(1855); goto B1855 end;
  B1855:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1866;
    D.Enter(41,D.Frame^);
    Exit;
  B1866:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2007); goto B2007 end else begin D.Step(1877); goto B1877 end;
  B1877:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1880:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1886;
    D.Enter(26,D.Frame^);
    Exit;
  B1886:
    D.ReturnFrame();
    Exit;
  B1887:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1893;
    D.Enter(26,D.Frame^);
    Exit;
  B1893:
    D.ReturnFrame();
    Exit;
  B1894:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1900;
    D.Enter(26,D.Frame^);
    Exit;
  B1900:
    D.ReturnFrame();
    Exit;
  B1901:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1907;
    D.Enter(26,D.Frame^);
    Exit;
  B1907:
    D.ReturnFrame();
    Exit;
  B1908:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1914;
    D.Enter(26,D.Frame^);
    Exit;
  B1914:
    D.ReturnFrame();
    Exit;
  B1915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B1924:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v3)+4)] := v4;
    D.ReturnFrame();
    Exit;
  B1935:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(18)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (4 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v7,v8,7);
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    PC := 1955;
    D.Enter(43,D.Frame^);
    Exit;
  B1955:
    D.ReturnFrame();
    Exit;
  B1956:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(18)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (4 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v7,v8,7);
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    PC := 1976;
    D.Enter(43,D.Frame^);
    Exit;
  B1976:
    D.ReturnFrame();
    Exit;
  B1977:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(18)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (4 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v7,v8,7);
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    PC := 1997;
    D.Enter(43,D.Frame^);
    Exit;
  B1997:
    D.ReturnFrame();
    Exit;
  B1998:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B2007:
    v1 := D.Argument();
    begin D.Step(2008); goto B2008 end;
  B2008:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+20;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2019;
    D.Enter(41,D.Frame^);
    Exit;
  B2019:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2020, B2033, B2044, B2055, B2058, B2064, B2065, B2071, B2072, B2078, B2079, B2085, B2086, B2092, B2093, B2102, B2114, B2136, B2137, B2159, B2160, B2182, B2183, B2193, B2194, B2205;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2020: goto B2020;
      2033: goto B2033;
      2044: goto B2044;
      2055: goto B2055;
      2058: goto B2058;
      2064: goto B2064;
      2065: goto B2065;
      2071: goto B2071;
      2072: goto B2072;
      2078: goto B2078;
      2079: goto B2079;
      2085: goto B2085;
      2086: goto B2086;
      2092: goto B2092;
      2093: goto B2093;
      2102: goto B2102;
      2114: goto B2114;
      2136: goto B2136;
      2137: goto B2137;
      2159: goto B2159;
      2160: goto B2160;
      2182: goto B2182;
      2183: goto B2183;
      2193: goto B2193;
      2194: goto B2194;
      2205: goto B2205;
    else D.Trap('invalid continuation') end;
  B2020:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+96;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(2044); goto B2044 end else begin D.Step(2033); goto B2033 end;
  B2033:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2044;
    D.Enter(41,D.Frame^);
    Exit;
  B2044:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2193); goto B2193 end else begin D.Step(2055); goto B2055 end;
  B2055:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2058:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2064;
    D.Enter(27,D.Frame^);
    Exit;
  B2064:
    D.ReturnFrame();
    Exit;
  B2065:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2071;
    D.Enter(27,D.Frame^);
    Exit;
  B2071:
    D.ReturnFrame();
    Exit;
  B2072:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2078;
    D.Enter(27,D.Frame^);
    Exit;
  B2078:
    D.ReturnFrame();
    Exit;
  B2079:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2085;
    D.Enter(27,D.Frame^);
    Exit;
  B2085:
    D.ReturnFrame();
    Exit;
  B2086:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2092;
    D.Enter(27,D.Frame^);
    Exit;
  B2092:
    D.ReturnFrame();
    Exit;
  B2093:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 1;
    D.ReturnFrame();
    Exit;
  B2102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := -(2);
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(Int64(v3)+4)] := v5;
    D.ReturnFrame();
    Exit;
  B2114:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(18)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (4 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (7));
    D.ForwardWords(v7,v9,7);
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    PC := 2136;
    D.Enter(43,D.Frame^);
    Exit;
  B2136:
    D.ReturnFrame();
    Exit;
  B2137:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(18)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (4 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (7));
    D.ForwardWords(v7,v9,7);
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    PC := 2159;
    D.Enter(43,D.Frame^);
    Exit;
  B2159:
    D.ReturnFrame();
    Exit;
  B2160:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(18)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (4 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (7));
    D.ForwardWords(v7,v9,7);
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    PC := 2182;
    D.Enter(43,D.Frame^);
    Exit;
  B2182:
    D.ReturnFrame();
    Exit;
  B2183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 255;
    D.ReturnFrame();
    Exit;
  B2193:
    v1 := D.Argument();
    begin D.Step(2194); goto B2194 end;
  B2194:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+91;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2205;
    D.Enter(41,D.Frame^);
    Exit;
  B2205:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2206, B2219, B2230, B2241, B2244, B2250, B2251, B2257, B2258, B2267, B2276, B2285, B2294, B2300, B2301, B2307, B2308, B2314, B2315, B2321, B2322, B2328, B2329, B2335, B2336, B2337, B2348;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2206: goto B2206;
      2219: goto B2219;
      2230: goto B2230;
      2241: goto B2241;
      2244: goto B2244;
      2250: goto B2250;
      2251: goto B2251;
      2257: goto B2257;
      2258: goto B2258;
      2267: goto B2267;
      2276: goto B2276;
      2285: goto B2285;
      2294: goto B2294;
      2300: goto B2300;
      2301: goto B2301;
      2307: goto B2307;
      2308: goto B2308;
      2314: goto B2314;
      2315: goto B2315;
      2321: goto B2321;
      2322: goto B2322;
      2328: goto B2328;
      2329: goto B2329;
      2335: goto B2335;
      2336: goto B2336;
      2337: goto B2337;
      2348: goto B2348;
    else D.Trap('invalid continuation') end;
  B2206:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+167;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(2230); goto B2230 end else begin D.Step(2219); goto B2219 end;
  B2219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2230;
    D.Enter(41,D.Frame^);
    Exit;
  B2230:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2336); goto B2336 end else begin D.Step(2241); goto B2241 end;
  B2241:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2250;
    D.Enter(26,D.Frame^);
    Exit;
  B2250:
    D.ReturnFrame();
    Exit;
  B2251:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2257;
    D.Enter(26,D.Frame^);
    Exit;
  B2257:
    D.ReturnFrame();
    Exit;
  B2258:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B2267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B2276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B2285:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B2294:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2300;
    D.Enter(28,D.Frame^);
    Exit;
  B2300:
    D.ReturnFrame();
    Exit;
  B2301:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2307;
    D.Enter(28,D.Frame^);
    Exit;
  B2307:
    D.ReturnFrame();
    Exit;
  B2308:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2314;
    D.Enter(28,D.Frame^);
    Exit;
  B2314:
    D.ReturnFrame();
    Exit;
  B2315:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2321;
    D.Enter(28,D.Frame^);
    Exit;
  B2321:
    D.ReturnFrame();
    Exit;
  B2322:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2328;
    D.Enter(28,D.Frame^);
    Exit;
  B2328:
    D.ReturnFrame();
    Exit;
  B2329:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2335;
    D.Enter(28,D.Frame^);
    Exit;
  B2335:
    D.ReturnFrame();
    Exit;
  B2336:
    v1 := D.Argument();
    begin D.Step(2337); goto B2337 end;
  B2337:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+162;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2348;
    D.Enter(41,D.Frame^);
    Exit;
  B2348:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2349, B2358, B2364, B2368, B2370, B2381;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2349: goto B2349;
      2358: goto B2358;
      2364: goto B2364;
      2368: goto B2368;
      2370: goto B2370;
      2381: goto B2381;
    else D.Trap('invalid continuation') end;
  B2349:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2368); goto B2368 end end else begin D.Step(2358); goto B2358 end;
  B2358:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2368); goto B2368 end end else begin D.Step(2364); goto B2364 end;
  B2364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 10);
    D.ResultWord(v3);
    begin D.Step(2368); goto B2368 end;
  B2368:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2381); goto B2381 end else begin D.Step(2370); goto B2370 end;
  B2370:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2381;
    D.Enter(41,D.Frame^);
    Exit;
  B2381:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B2387, B2392, B2394, B2399, B2401, B2407, B2412, B2413, B2421;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2387: goto B2387;
      2392: goto B2392;
      2394: goto B2394;
      2399: goto B2399;
      2401: goto B2401;
      2407: goto B2407;
      2412: goto B2412;
      2413: goto B2413;
      2421: goto B2421;
    else D.Trap('invalid continuation') end;
  B2387:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2392;
    D.Enter(8,D.Frame^);
    Exit;
  B2392:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2399); goto B2399 end end else begin D.Step(2394); goto B2394 end;
  B2394:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2399;
    D.Enter(11,D.Frame^);
    Exit;
  B2399:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2413); goto B2413 end else begin D.Step(2401); goto B2401 end;
  B2401:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2407;
    D.Enter(39,D.Frame^);
    Exit;
  B2407:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2412;
    D.Enter(20,D.Frame^);
    Exit;
  B2412:
    D.ReturnFrame();
    Exit;
  B2413:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2421;
    D.Enter(29,D.Frame^);
    Exit;
  B2421:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2422, B2435, B2446, B2457, B2460, B2466, B2467, B2473, B2474, B2476, B2477, B2479, B2480, B2482, B2483, B2485, B2486, B2492, B2493, B2499, B2500, B2501, B2512;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2422: goto B2422;
      2435: goto B2435;
      2446: goto B2446;
      2457: goto B2457;
      2460: goto B2460;
      2466: goto B2466;
      2467: goto B2467;
      2473: goto B2473;
      2474: goto B2474;
      2476: goto B2476;
      2477: goto B2477;
      2479: goto B2479;
      2480: goto B2480;
      2482: goto B2482;
      2483: goto B2483;
      2485: goto B2485;
      2486: goto B2486;
      2492: goto B2492;
      2493: goto B2493;
      2499: goto B2499;
      2500: goto B2500;
      2501: goto B2501;
      2512: goto B2512;
    else D.Trap('invalid continuation') end;
  B2422:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+239;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(2446); goto B2446 end else begin D.Step(2435); goto B2435 end;
  B2435:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2446;
    D.Enter(41,D.Frame^);
    Exit;
  B2446:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2500); goto B2500 end else begin D.Step(2457); goto B2457 end;
  B2457:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2460:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2466;
    D.Enter(27,D.Frame^);
    Exit;
  B2466:
    D.ReturnFrame();
    Exit;
  B2467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2473;
    D.Enter(27,D.Frame^);
    Exit;
  B2473:
    D.ReturnFrame();
    Exit;
  B2474:
    PC := 2476;
    D.Enter(44,D.Frame^);
    Exit;
  B2476:
    D.ReturnFrame();
    Exit;
  B2477:
    PC := 2479;
    D.Enter(44,D.Frame^);
    Exit;
  B2479:
    D.ReturnFrame();
    Exit;
  B2480:
    PC := 2482;
    D.Enter(44,D.Frame^);
    Exit;
  B2482:
    D.ReturnFrame();
    Exit;
  B2483:
    PC := 2485;
    D.Enter(44,D.Frame^);
    Exit;
  B2485:
    D.ReturnFrame();
    Exit;
  B2486:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2492;
    D.Enter(29,D.Frame^);
    Exit;
  B2492:
    D.ReturnFrame();
    Exit;
  B2493:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2499;
    D.Enter(29,D.Frame^);
    Exit;
  B2499:
    D.ReturnFrame();
    Exit;
  B2500:
    v1 := D.Argument();
    begin D.Step(2501); goto B2501 end;
  B2501:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+234;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2512;
    D.Enter(41,D.Frame^);
    Exit;
  B2512:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B2513, B2523, B2525, B2530, B2532, B2537, B2541, B2545, B2553, B2566, B2567, B2575;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2513: goto B2513;
      2523: goto B2523;
      2525: goto B2525;
      2530: goto B2530;
      2532: goto B2532;
      2537: goto B2537;
      2541: goto B2541;
      2545: goto B2545;
      2553: goto B2553;
      2566: goto B2566;
      2567: goto B2567;
      2575: goto B2575;
    else D.Trap('invalid continuation') end;
  B2513:
    D.Reserve(1);
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 2523;
    D.Enter(8,D.Frame^);
    Exit;
  B2523:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2530); goto B2530 end end else begin D.Step(2525); goto B2525 end;
  B2525:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2530;
    D.Enter(11,D.Frame^);
    Exit;
  B2530:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2567); goto B2567 end else begin D.Step(2532); goto B2532 end;
  B2532:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2537;
    D.Enter(39,D.Frame^);
    Exit;
  B2537:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2541;
    D.Enter(20,D.Frame^);
    Exit;
  B2541:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2545;
    D.Enter(21,D.Frame^);
    Exit;
  B2545:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2553;
    D.Invoke(D.Target(6),9);
    Exit;
  B2553:
    v1 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v1)+4)] := 1;
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 2566;
    D.Invoke(D.Target(6),9);
    Exit;
  B2566:
    D.ReturnFrame();
    Exit;
  B2567:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2575;
    D.Enter(30,D.Frame^);
    Exit;
  B2575:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B2576, B2611, B2614, B2621, B2628, B2634, B2640, B2657, B2663, B2668, B2690, B2691, B2697, B2701, B2709, B2726, B2727, B2732, B2750, B2759, B2760, B2764, B2772, B2781, B2794;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2576: goto B2576;
      2611: goto B2611;
      2614: goto B2614;
      2621: goto B2621;
      2628: goto B2628;
      2634: goto B2634;
      2640: goto B2640;
      2657: goto B2657;
      2663: goto B2663;
      2668: goto B2668;
      2690: goto B2690;
      2691: goto B2691;
      2697: goto B2697;
      2701: goto B2701;
      2709: goto B2709;
      2726: goto B2726;
      2727: goto B2727;
      2732: goto B2732;
      2750: goto B2750;
      2759: goto B2759;
      2760: goto B2760;
      2764: goto B2764;
      2772: goto B2772;
      2781: goto B2781;
      2794: goto B2794;
    else D.Trap('invalid continuation') end;
  B2576:
    D.Reserve(3);
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(17)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Global(18)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (4 and 31));
    v9 := LongInt(Int64(v3) + (v8));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v10,v11,7);
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) + (7));
    D.ForwardWords(v12,v14,7);
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v15);
    PC := 2611;
    D.Enter(43,D.Frame^);
    Exit;
  B2611:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2614;
    D.Enter(43,D.Frame^);
    Exit;
  B2614:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2621;
    D.Enter(17,D.Frame^);
    Exit;
  B2621:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2628;
    D.Enter(17,D.Frame^);
    Exit;
  B2628:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(2657); goto B2657 end else begin D.Step(2634); goto B2634 end;
  B2634:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(2657); goto B2657 end else begin D.Step(2640); goto B2640 end;
  B2640:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(31)];
    D.ForwardWords(v2,v3,7);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(Int64(v5)+4)] := v11;
    D.ReturnFrame();
    Exit;
  B2657:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(2691); goto B2691 end else begin D.Step(2663); goto B2663 end;
  B2663:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2691); goto B2691 end else begin D.Step(2668); goto B2668 end;
  B2668:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v2,v3,7);
    v4 := D.Words[D.Global(31)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(Int64(v4)+4)] := v7;
    v8 := D.Words[D.Global(31)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.ResultWord(16);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 2690;
    D.Invoke(D.Target(6),9);
    Exit;
  B2690:
    D.ReturnFrame();
    Exit;
  B2691:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(2727); goto B2727 end else begin D.Step(2697); goto B2697 end;
  B2697:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2701;
    D.Enter(21,D.Frame^);
    Exit;
  B2701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2709;
    D.Invoke(D.Target(6),9);
    Exit;
  B2709:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(Int64(v1)+4)] := v4;
    v5 := D.Words[D.Global(31)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(16);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 2726;
    D.Invoke(D.Target(6),9);
    Exit;
  B2726:
    D.ReturnFrame();
    Exit;
  B2727:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2760); goto B2760 end else begin D.Step(2732); goto B2732 end;
  B2732:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v2,v3,7);
    v4 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v4)+4)] := 1;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(16);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 2750;
    D.Invoke(D.Target(6),9);
    Exit;
  B2750:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2759;
    D.Invoke(D.Target(6),9);
    Exit;
  B2759:
    D.ReturnFrame();
    Exit;
  B2760:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2764;
    D.Enter(21,D.Frame^);
    Exit;
  B2764:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2772;
    D.Invoke(D.Target(6),9);
    Exit;
  B2772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2781;
    D.Invoke(D.Target(6),9);
    Exit;
  B2781:
    v1 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v1)+4)] := 1;
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 2794;
    D.Invoke(D.Target(6),9);
    Exit;
  B2794:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2795, B2808, B2819, B2830, B2833, B2842, B2853, B2864, B2865, B2867, B2868, B2870, B2871, B2873, B2874, B2880, B2881, B2887, B2888, B2890, B2891, B2893, B2894, B2896, B2897, B2899, B2900, B2906, B2907, B2913, B2914, B2915, B2926;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2795: goto B2795;
      2808: goto B2808;
      2819: goto B2819;
      2830: goto B2830;
      2833: goto B2833;
      2842: goto B2842;
      2853: goto B2853;
      2864: goto B2864;
      2865: goto B2865;
      2867: goto B2867;
      2868: goto B2868;
      2870: goto B2870;
      2871: goto B2871;
      2873: goto B2873;
      2874: goto B2874;
      2880: goto B2880;
      2881: goto B2881;
      2887: goto B2887;
      2888: goto B2888;
      2890: goto B2890;
      2891: goto B2891;
      2893: goto B2893;
      2894: goto B2894;
      2896: goto B2896;
      2897: goto B2897;
      2899: goto B2899;
      2900: goto B2900;
      2906: goto B2906;
      2907: goto B2907;
      2913: goto B2913;
      2914: goto B2914;
      2915: goto B2915;
      2926: goto B2926;
    else D.Trap('invalid continuation') end;
  B2795:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+317;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(2819); goto B2819 end else begin D.Step(2808); goto B2808 end;
  B2808:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2819;
    D.Enter(41,D.Frame^);
    Exit;
  B2819:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2914); goto B2914 end else begin D.Step(2830); goto B2830 end;
  B2830:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2833:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 2;
    D.ReturnFrame();
    Exit;
  B2842:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 256;
    D.ReturnFrame();
    Exit;
  B2853:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+306;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2864;
    D.Enter(41,D.Frame^);
    Exit;
  B2864:
    D.ReturnFrame();
    Exit;
  B2865:
    PC := 2867;
    D.Enter(46,D.Frame^);
    Exit;
  B2867:
    D.ReturnFrame();
    Exit;
  B2868:
    PC := 2870;
    D.Enter(46,D.Frame^);
    Exit;
  B2870:
    D.ReturnFrame();
    Exit;
  B2871:
    PC := 2873;
    D.Enter(46,D.Frame^);
    Exit;
  B2873:
    D.ReturnFrame();
    Exit;
  B2874:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2880;
    D.Enter(30,D.Frame^);
    Exit;
  B2880:
    D.ReturnFrame();
    Exit;
  B2881:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2887;
    D.Enter(30,D.Frame^);
    Exit;
  B2887:
    D.ReturnFrame();
    Exit;
  B2888:
    PC := 2890;
    D.Enter(45,D.Frame^);
    Exit;
  B2890:
    D.ReturnFrame();
    Exit;
  B2891:
    PC := 2893;
    D.Enter(45,D.Frame^);
    Exit;
  B2893:
    D.ReturnFrame();
    Exit;
  B2894:
    PC := 2896;
    D.Enter(45,D.Frame^);
    Exit;
  B2896:
    D.ReturnFrame();
    Exit;
  B2897:
    PC := 2899;
    D.Enter(45,D.Frame^);
    Exit;
  B2899:
    D.ReturnFrame();
    Exit;
  B2900:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2906;
    D.Enter(30,D.Frame^);
    Exit;
  B2906:
    D.ReturnFrame();
    Exit;
  B2907:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2913;
    D.Enter(30,D.Frame^);
    Exit;
  B2913:
    D.ReturnFrame();
    Exit;
  B2914:
    v1 := D.Argument();
    begin D.Step(2915); goto B2915 end;
  B2915:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+312;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2926;
    D.Enter(41,D.Frame^);
    Exit;
  B2926:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B2927, B2941, B2944, B2950, B2956, B2967;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2927: goto B2927;
      2941: goto B2941;
      2944: goto B2944;
      2950: goto B2950;
      2956: goto B2956;
      2967: goto B2967;
    else D.Trap('invalid continuation') end;
  B2927:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 6);
    if v6=0 then begin D.Step(2944); goto B2944 end else begin D.Step(2941); goto B2941 end;
  B2941:
    D.Trap('TRAP 72');
    Exit;
  B2944:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2950;
    D.Enter(31,D.Frame^);
    Exit;
  B2950:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3=0 then begin D.Step(2967); goto B2967 end else begin D.Step(2956); goto B2956 end;
  B2956:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+384;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2967;
    D.Enter(41,D.Frame^);
    Exit;
  B2967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    Inc(D.Words[D.Check(v1)],v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B2972, B2976, B2981, B2988, B2993, B2995, B3003, B3008, B3014;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2972: goto B2972;
      2976: goto B2976;
      2981: goto B2981;
      2988: goto B2988;
      2993: goto B2993;
      2995: goto B2995;
      3003: goto B3003;
      3008: goto B3008;
      3014: goto B3014;
    else D.Trap('invalid continuation') end;
  B2972:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2976); goto B2976 end;
  B2976:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3014); goto B3014 end else begin D.Step(2981); goto B2981 end;
  B2981:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(2995); goto B2995 end else begin D.Step(2988); goto B2988 end;
  B2988:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2993;
    D.Enter(48,v3);
    Exit;
  B2993:
    begin D.Step(3008); goto B3008 end;
  B2995:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 77);
    if v3=0 then begin D.Step(3008); goto B3008 end else begin D.Step(3003); goto B3003 end;
  B3003:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3008;
    D.Enter(49,v3);
    Exit;
  B3008:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2976); goto B2976 end;
  B3014:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B3015, B3030, B3037, B3047, B3052, B3060, B3067, B3073, B3076, B3085, B3092, B3098, B3101;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3015: goto B3015;
      3030: goto B3030;
      3037: goto B3037;
      3047: goto B3047;
      3052: goto B3052;
      3060: goto B3060;
      3067: goto B3067;
      3073: goto B3073;
      3076: goto B3076;
      3085: goto B3085;
      3092: goto B3092;
      3098: goto B3098;
      3101: goto B3101;
    else D.Trap('invalid continuation') end;
  B3015:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(3037); goto B3037 end else begin D.Step(3030); goto B3030 end;
  B3030:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3037;
    D.Enter(48,v4);
    Exit;
  B3037:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(3047); goto B3047 end;
  B3047:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3085); goto B3085 end else begin D.Step(3052); goto B3052 end;
  B3052:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 75);
    if v3=0 then begin D.Step(3067); goto B3067 end else begin D.Step(3060); goto B3060 end;
  B3060:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3067;
    D.Enter(50,v4);
    Exit;
  B3067:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3076); goto B3076 end else begin D.Step(3073); goto B3073 end;
  B3073:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3076); goto B3076 end;
  B3076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(3047); goto B3047 end;
  B3085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3092;
    D.Enter(50,v4);
    Exit;
  B3092:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(3101); goto B3101 end else begin D.Step(3098); goto B3098 end;
  B3098:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(3101); goto B3101 end;
  B3101:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B3102, B3122;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3102: goto B3102;
      3122: goto B3122;
    else D.Trap('invalid continuation') end;
  B3102:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(31)];
    D.ForwardWords(v3,v4,7);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (4));
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 3122;
    D.Enter(50,D.Frame^);
    Exit;
  B3122:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B3123, B3136, B3142, B3148, B3154, B3162, B3167, B3175, B3180, B3191, B3192, B3197, B3205, B3206, B3217;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3123: goto B3123;
      3136: goto B3136;
      3142: goto B3142;
      3148: goto B3148;
      3154: goto B3154;
      3162: goto B3162;
      3167: goto B3167;
      3175: goto B3175;
      3180: goto B3180;
      3191: goto B3191;
      3192: goto B3192;
      3197: goto B3197;
      3205: goto B3205;
      3206: goto B3206;
      3217: goto B3217;
    else D.Trap('invalid continuation') end;
  B3123:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3136;
    D.Enter(30,D.Frame^);
    Exit;
  B3136:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3142;
    D.Enter(31,D.Frame^);
    Exit;
  B3142:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(3192); goto B3192 end else begin D.Step(3148); goto B3148 end;
  B3148:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(3162); goto B3162 end else begin D.Step(3154); goto B3154 end;
  B3154:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) * (v4));
    D.Words[D.Check(Int64(v1)+4)] := v5;
    D.ReturnFrame();
    Exit;
  B3162:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3180); goto B3180 end else begin D.Step(3167); goto B3167 end;
  B3167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(38);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 3175;
    D.Invoke(D.Target(6),9);
    Exit;
  B3175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B3180:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3191;
    D.Enter(41,D.Frame^);
    Exit;
  B3191:
    D.ReturnFrame();
    Exit;
  B3192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3206); goto B3206 end else begin D.Step(3197); goto B3197 end;
  B3197:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(38);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 3205;
    D.Invoke(D.Target(6),9);
    Exit;
  B3205:
    D.ReturnFrame();
    Exit;
  B3206:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3217;
    D.Enter(41,D.Frame^);
    Exit;
  B3217:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B3218, B3231, B3237, B3251, B3255, B3260, B3272, B3285, B3286, B3297;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3218: goto B3218;
      3231: goto B3231;
      3237: goto B3237;
      3251: goto B3251;
      3255: goto B3255;
      3260: goto B3260;
      3272: goto B3272;
      3285: goto B3285;
      3286: goto B3286;
      3297: goto B3297;
    else D.Trap('invalid continuation') end;
  B3218:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3231;
    D.Enter(30,D.Frame^);
    Exit;
  B3231:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(3255); goto B3255 end else begin D.Step(3237); goto B3237 end;
  B3237:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (7));
    v4 := SarLongInt(v3,3 and 31);
    D.Words[D.Check(Int64(v1)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v6 = 3);
    if v7=0 then begin D.Step(3297); goto B3297 end else begin D.Step(3251); goto B3251 end;
  B3251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 4;
    D.ReturnFrame();
    Exit;
  B3255:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3286); goto B3286 end else begin D.Step(3260); goto B3260 end;
  B3260:
    v1 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v1)+4)] := 7;
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 3272;
    D.Invoke(D.Target(6),9);
    Exit;
  B3272:
    v1 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v1)+4)] := 8;
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 3285;
    D.Invoke(D.Target(6),9);
    Exit;
  B3285:
    D.ReturnFrame();
    Exit;
  B3286:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3297;
    D.Enter(41,D.Frame^);
    Exit;
  B3297:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3298, B3311, B3322, B3333, B3336, B3357, B3378, B3399, B3408, B3417, B3426, B3435, B3444, B3453, B3462, B3471, B3480, B3489, B3498, B3504, B3505, B3511, B3512, B3518, B3519, B3523, B3524, B3528, B3529, B3533, B3534, B3538, B3539, B3543, B3544, B3550, B3551, B3557, B3558, B3564, B3565, B3571, B3572, B3581, B3582, B3588;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3298: goto B3298;
      3311: goto B3311;
      3322: goto B3322;
      3333: goto B3333;
      3336: goto B3336;
      3357: goto B3357;
      3378: goto B3378;
      3399: goto B3399;
      3408: goto B3408;
      3417: goto B3417;
      3426: goto B3426;
      3435: goto B3435;
      3444: goto B3444;
      3453: goto B3453;
      3462: goto B3462;
      3471: goto B3471;
      3480: goto B3480;
      3489: goto B3489;
      3498: goto B3498;
      3504: goto B3504;
      3505: goto B3505;
      3511: goto B3511;
      3512: goto B3512;
      3518: goto B3518;
      3519: goto B3519;
      3523: goto B3523;
      3524: goto B3524;
      3528: goto B3528;
      3529: goto B3529;
      3533: goto B3533;
      3534: goto B3534;
      3538: goto B3538;
      3539: goto B3539;
      3543: goto B3543;
      3544: goto B3544;
      3550: goto B3550;
      3551: goto B3551;
      3557: goto B3557;
      3558: goto B3558;
      3564: goto B3564;
      3565: goto B3565;
      3571: goto B3571;
      3572: goto B3572;
      3581: goto B3581;
      3582: goto B3582;
      3588: goto B3588;
    else D.Trap('invalid continuation') end;
  B3298:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+393;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(3322); goto B3322 end else begin D.Step(3311); goto B3311 end;
  B3311:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3322;
    D.Enter(41,D.Frame^);
    Exit;
  B3322:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=67));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3581); goto B3581 end else begin D.Step(3333); goto B3333 end;
  B3333:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(17)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Global(18)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (4 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+15)];
    D.Words[D.Check(Int64(v3)+4)] := v10;
    D.ReturnFrame();
    Exit;
  B3357:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(17)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Global(18)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (4 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+15)];
    D.Words[D.Check(Int64(v3)+4)] := v10;
    D.ReturnFrame();
    Exit;
  B3378:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(17)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Global(18)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (4 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+15)];
    D.Words[D.Check(Int64(v3)+4)] := v10;
    D.ReturnFrame();
    Exit;
  B3399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 1;
    D.ReturnFrame();
    Exit;
  B3408:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 1;
    D.ReturnFrame();
    Exit;
  B3417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 4;
    D.ReturnFrame();
    Exit;
  B3426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 4;
    D.ReturnFrame();
    Exit;
  B3435:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 4;
    D.ReturnFrame();
    Exit;
  B3444:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 4;
    D.ReturnFrame();
    Exit;
  B3453:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 12;
    D.ReturnFrame();
    Exit;
  B3462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 12;
    D.ReturnFrame();
    Exit;
  B3471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 12;
    D.ReturnFrame();
    Exit;
  B3480:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 12;
    D.ReturnFrame();
    Exit;
  B3489:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 12;
    D.ReturnFrame();
    Exit;
  B3498:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3504;
    D.Enter(33,D.Frame^);
    Exit;
  B3504:
    D.ReturnFrame();
    Exit;
  B3505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3511;
    D.Enter(33,D.Frame^);
    Exit;
  B3511:
    D.ReturnFrame();
    Exit;
  B3512:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3518;
    D.Enter(33,D.Frame^);
    Exit;
  B3518:
    D.ReturnFrame();
    Exit;
  B3519:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3523;
    D.Enter(47,D.Frame^);
    Exit;
  B3523:
    D.ReturnFrame();
    Exit;
  B3524:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3528;
    D.Enter(47,D.Frame^);
    Exit;
  B3528:
    D.ReturnFrame();
    Exit;
  B3529:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3533;
    D.Enter(51,D.Frame^);
    Exit;
  B3533:
    D.ReturnFrame();
    Exit;
  B3534:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3538;
    D.Enter(51,D.Frame^);
    Exit;
  B3538:
    D.ReturnFrame();
    Exit;
  B3539:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3543;
    D.Enter(52,D.Frame^);
    Exit;
  B3543:
    D.ReturnFrame();
    Exit;
  B3544:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3550;
    D.Enter(31,D.Frame^);
    Exit;
  B3550:
    D.ReturnFrame();
    Exit;
  B3551:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3557;
    D.Enter(31,D.Frame^);
    Exit;
  B3557:
    D.ReturnFrame();
    Exit;
  B3558:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3564;
    D.Enter(31,D.Frame^);
    Exit;
  B3564:
    D.ReturnFrame();
    Exit;
  B3565:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3571;
    D.Enter(31,D.Frame^);
    Exit;
  B3571:
    D.ReturnFrame();
    Exit;
  B3572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 4;
    D.ReturnFrame();
    Exit;
  B3581:
    v1 := D.Argument();
    begin D.Step(3582); goto B3582 end;
  B3582:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3588;
    D.Enter(31,D.Frame^);
    Exit;
  B3588:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B3589, B3601, B3612, B3623, B3626, B3640, B3654, B3668, B3670, B3672, B3674, B3676, B3678, B3680, B3682, B3684, B3686, B3688, B3690, B3694, B3695, B3699, B3700, B3704, B3705, B3707, B3709, B3711, B3713, B3717, B3718, B3722, B3723, B3727, B3728, B3732, B3733, B3735, B3736, B3747, B3750;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3589: goto B3589;
      3601: goto B3601;
      3612: goto B3612;
      3623: goto B3623;
      3626: goto B3626;
      3640: goto B3640;
      3654: goto B3654;
      3668: goto B3668;
      3670: goto B3670;
      3672: goto B3672;
      3674: goto B3674;
      3676: goto B3676;
      3678: goto B3678;
      3680: goto B3680;
      3682: goto B3682;
      3684: goto B3684;
      3686: goto B3686;
      3688: goto B3688;
      3690: goto B3690;
      3694: goto B3694;
      3695: goto B3695;
      3699: goto B3699;
      3700: goto B3700;
      3704: goto B3704;
      3705: goto B3705;
      3707: goto B3707;
      3709: goto B3709;
      3711: goto B3711;
      3713: goto B3713;
      3717: goto B3717;
      3718: goto B3718;
      3722: goto B3722;
      3723: goto B3723;
      3727: goto B3727;
      3728: goto B3728;
      3732: goto B3732;
      3733: goto B3733;
      3735: goto B3735;
      3736: goto B3736;
      3747: goto B3747;
      3750: goto B3750;
    else D.Trap('invalid continuation') end;
  B3589:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+466;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3612); goto B3612 end else begin D.Step(3601); goto B3601 end;
  B3601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3612;
    D.Enter(41,D.Frame^);
    Exit;
  B3612:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=67));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3735); goto B3735 end else begin D.Step(3623); goto B3623 end;
  B3623:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3626:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(18)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (4 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+14)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B3640:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(18)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (4 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+14)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B3654:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(18)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (4 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+14)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B3668:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3670:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3672:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3674:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3676:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3678:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3680:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3682:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3684:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3686:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3688:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3690:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3694;
    D.Enter(14,D.Frame^);
    Exit;
  B3694:
    D.ReturnFrame();
    Exit;
  B3695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3699;
    D.Enter(14,D.Frame^);
    Exit;
  B3699:
    D.ReturnFrame();
    Exit;
  B3700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3704;
    D.Enter(14,D.Frame^);
    Exit;
  B3704:
    D.ReturnFrame();
    Exit;
  B3705:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3707:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3709:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3711:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3717;
    D.Enter(14,D.Frame^);
    Exit;
  B3717:
    D.ReturnFrame();
    Exit;
  B3718:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3722;
    D.Enter(14,D.Frame^);
    Exit;
  B3722:
    D.ReturnFrame();
    Exit;
  B3723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3727;
    D.Enter(14,D.Frame^);
    Exit;
  B3727:
    D.ReturnFrame();
    Exit;
  B3728:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3732;
    D.Enter(14,D.Frame^);
    Exit;
  B3732:
    D.ReturnFrame();
    Exit;
  B3733:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3735:
    v1 := D.Argument();
    begin D.Step(3736); goto B3736 end;
  B3736:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+461;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3747;
    D.Enter(41,D.Frame^);
    Exit;
  B3747:
    D.Trap('TRAP 70');
    Exit;
  B3750:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3751, B3759, B3765, B3774, B3779, B3791, B3799, B3800, B3811;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3751: goto B3751;
      3759: goto B3759;
      3765: goto B3765;
      3774: goto B3774;
      3779: goto B3779;
      3791: goto B3791;
      3799: goto B3799;
      3800: goto B3800;
      3811: goto B3811;
    else D.Trap('invalid continuation') end;
  B3751:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3759;
    D.Enter(31,D.Frame^);
    Exit;
  B3759:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(3774); goto B3774 end else begin D.Step(3765); goto B3765 end;
  B3765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := v3 and not (3);
    D.Words[D.Check(Int64(v1)+4)] := v4;
    D.ReturnFrame();
    Exit;
  B3774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3800); goto B3800 end else begin D.Step(3779); goto B3779 end;
  B3779:
    v1 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v1)+4)] := 3;
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 3791;
    D.Invoke(D.Target(6),9);
    Exit;
  B3791:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 3799;
    D.Invoke(D.Target(6),9);
    Exit;
  B3799:
    D.ReturnFrame();
    Exit;
  B3800:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3811;
    D.Enter(41,D.Frame^);
    Exit;
  B3811:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3812, B3820, B3826, B3835, B3840, B3852, B3860, B3861, B3872;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3812: goto B3812;
      3820: goto B3820;
      3826: goto B3826;
      3835: goto B3835;
      3840: goto B3840;
      3852: goto B3852;
      3860: goto B3860;
      3861: goto B3861;
      3872: goto B3872;
    else D.Trap('invalid continuation') end;
  B3812:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3820;
    D.Enter(31,D.Frame^);
    Exit;
  B3820:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(3835); goto B3835 end else begin D.Step(3826); goto B3826 end;
  B3826:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := v3 and not (1);
    D.Words[D.Check(Int64(v1)+4)] := v4;
    D.ReturnFrame();
    Exit;
  B3835:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3861); goto B3861 end else begin D.Step(3840); goto B3840 end;
  B3840:
    v1 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v1)+4)] := 1;
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 3852;
    D.Invoke(D.Target(6),9);
    Exit;
  B3852:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 3860;
    D.Invoke(D.Target(6),9);
    Exit;
  B3860:
    D.ReturnFrame();
    Exit;
  B3861:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3872;
    D.Enter(41,D.Frame^);
    Exit;
  B3872:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B3873, B3895, B3898, B3902, B3904, B3908, B3910, B3914, B3918, B3921, B3928, B3940, B3946, B3954, B3955, B3959, B3960, B3961, B3965;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3873: goto B3873;
      3895: goto B3895;
      3898: goto B3898;
      3902: goto B3902;
      3904: goto B3904;
      3908: goto B3908;
      3910: goto B3910;
      3914: goto B3914;
      3918: goto B3918;
      3921: goto B3921;
      3928: goto B3928;
      3940: goto B3940;
      3946: goto B3946;
      3954: goto B3954;
      3955: goto B3955;
      3959: goto B3959;
      3960: goto B3960;
      3961: goto B3961;
      3965: goto B3965;
    else D.Trap('invalid continuation') end;
  B3873:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+534;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := Ord((v7>=0) and (v7<=64));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(3960); goto B3960 end else begin D.Step(3895); goto B3895 end;
  B3895:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3898:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3902;
    D.Enter(8,D.Frame^);
    Exit;
  B3902:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3908); goto B3908 end end else begin D.Step(3904); goto B3904 end;
  B3904:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3908;
    D.Enter(11,D.Frame^);
    Exit;
  B3908:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3955); goto B3955 end else begin D.Step(3910); goto B3910 end;
  B3910:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3914;
    D.Enter(39,D.Frame^);
    Exit;
  B3914:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3918;
    D.Enter(20,D.Frame^);
    Exit;
  B3918:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3921;
    D.Enter(21,D.Frame^);
    Exit;
  B3921:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 3928;
    D.Invoke(D.Target(6),9);
    Exit;
  B3928:
    v1 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v1)+4)] := 1;
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 3940;
    D.Invoke(D.Target(6),9);
    Exit;
  B3940:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3946;
    D.Enter(31,D.Frame^);
    Exit;
  B3946:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(38);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 3954;
    D.Invoke(D.Target(6),9);
    Exit;
  B3954:
    D.ReturnFrame();
    Exit;
  B3955:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3959;
    D.Enter(31,D.Frame^);
    Exit;
  B3959:
    D.ReturnFrame();
    Exit;
  B3960:
    v1 := D.Argument();
    begin D.Step(3961); goto B3961 end;
  B3961:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3965;
    D.Enter(31,D.Frame^);
    Exit;
  B3965:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B3966, B3981, B3986, B3994, B3997, B4008, B4010, B4015, B4023, B4028, B4043, B4048, B4063, B4068, B4083, B4094, B4096, B4111, B4112, B4115, B4118, B4125;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3966: goto B3966;
      3981: goto B3981;
      3986: goto B3986;
      3994: goto B3994;
      3997: goto B3997;
      4008: goto B4008;
      4010: goto B4010;
      4015: goto B4015;
      4023: goto B4023;
      4028: goto B4028;
      4043: goto B4043;
      4048: goto B4048;
      4063: goto B4063;
      4068: goto B4068;
      4083: goto B4083;
      4094: goto B4094;
      4096: goto B4096;
      4111: goto B4111;
      4112: goto B4112;
      4115: goto B4115;
      4118: goto B4118;
      4125: goto B4125;
    else D.Trap('invalid continuation') end;
  B3966:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+599;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3981;
    D.Enter(39,D.Frame^);
    Exit;
  B3981:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4115); goto B4115 end else begin D.Step(3986); goto B3986 end;
  B3986:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=16));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(4111); goto B4111 end else begin D.Step(3994); goto B3994 end;
  B3994:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3997:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+14;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4008;
    D.Enter(41,D.Frame^);
    Exit;
  B4008:
    begin D.Step(4115); goto B4115 end;
  B4010:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4115); goto B4115 end else begin D.Step(4015); goto B4015 end;
  B4015:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4023:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4115); goto B4115 end else begin D.Step(4028); goto B4028 end;
  B4028:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 11;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B4043:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4115); goto B4115 end else begin D.Step(4048); goto B4048 end;
  B4048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 13;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B4063:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4115); goto B4115 end else begin D.Step(4068); goto B4068 end;
  B4068:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 14;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B4083:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+14;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4094;
    D.Enter(41,D.Frame^);
    Exit;
  B4094:
    begin D.Step(4115); goto B4115 end;
  B4096:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 7;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B4111:
    v1 := D.Argument();
    begin D.Step(4112); goto B4112 end;
  B4112:
    D.Trap('TRAP 69');
    Exit;
  B4115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4118;
    D.Enter(21,D.Frame^);
    Exit;
  B4118:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 4125;
    D.Invoke(D.Target(6),9);
    Exit;
  B4125:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B4126, B4145, B4148, B4152, B4154, B4158, B4160, B4164, B4165, B4169, B4170, B4171, B4175;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4126: goto B4126;
      4145: goto B4145;
      4148: goto B4148;
      4152: goto B4152;
      4154: goto B4154;
      4158: goto B4158;
      4160: goto B4160;
      4164: goto B4164;
      4165: goto B4165;
      4169: goto B4169;
      4170: goto B4170;
      4171: goto B4171;
      4175: goto B4175;
    else D.Trap('invalid continuation') end;
  B4126:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+616;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := Ord((v6>=0) and (v6<=64));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(4170); goto B4170 end else begin D.Step(4145); goto B4145 end;
  B4145:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4148:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4152;
    D.Enter(8,D.Frame^);
    Exit;
  B4152:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4158); goto B4158 end end else begin D.Step(4154); goto B4154 end;
  B4154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4158;
    D.Enter(11,D.Frame^);
    Exit;
  B4158:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4165); goto B4165 end else begin D.Step(4160); goto B4160 end;
  B4160:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4164;
    D.Enter(39,D.Frame^);
    Exit;
  B4164:
    D.ReturnFrame();
    Exit;
  B4165:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4169;
    D.Enter(35,D.Frame^);
    Exit;
  B4169:
    D.ReturnFrame();
    Exit;
  B4170:
    v1 := D.Argument();
    begin D.Step(4171); goto B4171 end;
  B4171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4175;
    D.Enter(35,D.Frame^);
    Exit;
  B4175:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B4176, B4186, B4190, B4195, B4202, B4208, B4213, B4215, B4223, B4228, B4237, B4238, B4242, B4250, B4260, B4265;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4176: goto B4176;
      4186: goto B4186;
      4190: goto B4190;
      4195: goto B4195;
      4202: goto B4202;
      4208: goto B4208;
      4213: goto B4213;
      4215: goto B4215;
      4223: goto B4223;
      4228: goto B4228;
      4237: goto B4237;
      4238: goto B4238;
      4242: goto B4242;
      4250: goto B4250;
      4260: goto B4260;
      4265: goto B4265;
    else D.Trap('invalid continuation') end;
  B4176:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 < 4);
    if v5=0 then begin D.Step(4265); goto B4265 end else begin D.Step(4186); goto B4186 end;
  B4186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4265); goto B4265 end else begin D.Step(4190); goto B4190 end;
  B4190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4202); goto B4202 end else begin D.Step(4195); goto B4195 end;
  B4195:
    v1 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v1)+4)] := 128;
    begin D.Step(4208); goto B4208 end;
  B4202:
    v1 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v1)+4)] := 32768;
    begin D.Step(4208); goto B4208 end;
  B4208:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 4213;
    D.Enter(16,D.Frame^);
    Exit;
  B4213:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4223); goto B4223 end else begin D.Step(4215); goto B4215 end;
  B4215:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Global(31)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    Dec(D.Words[D.Check(v2)],v4);
    D.ReturnFrame();
    Exit;
  B4223:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4238); goto B4238 end else begin D.Step(4228); goto B4228 end;
  B4228:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4237;
    D.Invoke(D.Target(6),9);
    Exit;
  B4237:
    D.ReturnFrame();
    Exit;
  B4238:
    v1 := D.Words[D.Global(32)];
    D.ResultWord(v1);
    PC := 4242;
    D.Enter(21,D.Frame^);
    Exit;
  B4242:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(32)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4250;
    D.Invoke(D.Target(6),9);
    Exit;
  B4250:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Global(32)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4260;
    D.Invoke(D.Target(6),9);
    Exit;
  B4260:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(32)];
    D.ForwardWords(v1,v2,7);
    begin D.Step(4265); goto B4265 end;
  B4265:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B4266, B4291, B4294, B4305, B4315, B4316, B4324, B4330, B4332, B4344, B4354, B4356, B4364, B4382, B4385, B4393, B4398, B4408, B4410, B4416, B4418, B4421, B4428, B4439, B4451, B4453, B4460, B4471, B4473, B4476, B4485, B4494, B4497, B4508, B4513, B4519, B4525, B4536, B4539, B4548, B4557, B4560, B4563, B4564, B4572, B4580, B4588, B4594, B4596, B4611, B4621, B4623, B4631, B4635, B4638, B4640, B4644, B4652, B4660, B4663, B4666, B4667, B4677;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4266: goto B4266;
      4291: goto B4291;
      4294: goto B4294;
      4305: goto B4305;
      4315: goto B4315;
      4316: goto B4316;
      4324: goto B4324;
      4330: goto B4330;
      4332: goto B4332;
      4344: goto B4344;
      4354: goto B4354;
      4356: goto B4356;
      4364: goto B4364;
      4382: goto B4382;
      4385: goto B4385;
      4393: goto B4393;
      4398: goto B4398;
      4408: goto B4408;
      4410: goto B4410;
      4416: goto B4416;
      4418: goto B4418;
      4421: goto B4421;
      4428: goto B4428;
      4439: goto B4439;
      4451: goto B4451;
      4453: goto B4453;
      4460: goto B4460;
      4471: goto B4471;
      4473: goto B4473;
      4476: goto B4476;
      4485: goto B4485;
      4494: goto B4494;
      4497: goto B4497;
      4508: goto B4508;
      4513: goto B4513;
      4519: goto B4519;
      4525: goto B4525;
      4536: goto B4536;
      4539: goto B4539;
      4548: goto B4548;
      4557: goto B4557;
      4560: goto B4560;
      4563: goto B4563;
      4564: goto B4564;
      4572: goto B4572;
      4580: goto B4580;
      4588: goto B4588;
      4594: goto B4594;
      4596: goto B4596;
      4611: goto B4611;
      4621: goto B4621;
      4623: goto B4623;
      4631: goto B4631;
      4635: goto B4635;
      4638: goto B4638;
      4640: goto B4640;
      4644: goto B4644;
      4652: goto B4652;
      4660: goto B4660;
      4663: goto B4663;
      4666: goto B4666;
      4667: goto B4667;
      4677: goto B4677;
    else D.Trap('invalid continuation') end;
  B4266:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 <> 62);
    if v7=0 then begin D.Step(4294); goto B4294 end else begin D.Step(4291); goto B4291 end;
  B4291:
    D.Trap('TRAP 72');
    Exit;
  B4294:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(4316); goto B4316 end else begin D.Step(4305); goto B4305 end;
  B4305:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+681;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4315;
    D.Enter(41,D.Frame^);
    Exit;
  B4315:
    D.ReturnFrame();
    Exit;
  B4316:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 16);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4330); goto B4330 end end else begin D.Step(4324); goto B4324 end;
  B4324:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 21);
    D.ResultWord(v3);
    begin D.Step(4330); goto B4330 end;
  B4330:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4564); goto B4564 end else begin D.Step(4332); goto B4332 end;
  B4332:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 31);
    D.Words[D.Check(D.Frame^+11)] := v4;
    if v4=0 then begin D.Step(4356); goto B4356 end else begin D.Step(4344); goto B4344 end;
  B4344:
    v1 := D.Words[D.Global(26)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4354;
    D.IndirectCall();
    Exit;
  B4354:
    begin D.Step(4364); goto B4364 end;
  B4356:
    v1 := D.Words[D.Global(26)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4364;
    D.IndirectCall();
    Exit;
  B4364:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(18)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (4 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(Int64(v7)+14)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(4385); goto B4385 end else begin D.Step(4382); goto B4382 end;
  B4382:
    D.Trap('TRAP 72');
    Exit;
  B4385:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 4393;
    D.Enter(14,D.Frame^);
    Exit;
  B4393:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.ResultWord(v3);
    PC := 4398;
    D.Enter(18,D.Frame^);
    Exit;
  B4398:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 4408;
    D.Enter(16,D.Frame^);
    Exit;
  B4408:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4508); goto B4508 end else begin D.Step(4410); goto B4410 end;
  B4410:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 4416;
    D.Enter(16,D.Frame^);
    Exit;
  B4416:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4508); goto B4508 end else begin D.Step(4418); goto B4418 end;
  B4418:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(4497); goto B4497 end else begin D.Step(4421); goto B4421 end;
  B4421:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(4439); goto B4439 end else begin D.Step(4428); goto B4428 end;
  B4428:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+9;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4439;
    D.Enter(41,D.Frame^);
    Exit;
  B4439:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (7));
    D.ForwardWords(v1,v3,7);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v6);
    PC := 4451;
    D.Enter(16,D.Frame^);
    Exit;
  B4451:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4473); goto B4473 end else begin D.Step(4453); goto B4453 end;
  B4453:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(4497); goto B4497 end else begin D.Step(4460); goto B4460 end;
  B4460:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+9;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4471;
    D.Enter(41,D.Frame^);
    Exit;
  B4471:
    begin D.Step(4497); goto B4497 end;
  B4473:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4476;
    D.Enter(21,D.Frame^);
    Exit;
  B4476:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (7));
    D.ForwardWords(v1,v3,7);
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    PC := 4485;
    D.Enter(19,D.Frame^);
    Exit;
  B4485:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 4494;
    D.Invoke(D.Target(6),18);
    Exit;
  B4494:
    PC := 4497;
    D.Invoke(D.Target(6),19);
    Exit;
  B4497:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    Dec(D.Words[D.Check(v2)],v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v5,v6,7);
    D.ReturnFrame();
    Exit;
  B4508:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4519); goto B4519 end else begin D.Step(4513); goto B4513 end;
  B4513:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1,v2,7);
    begin D.Step(4539); goto B4539 end;
  B4519:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(4536); goto B4536 end else begin D.Step(4525); goto B4525 end;
  B4525:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(32)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(Int64(v3)+2)] := v5;
    begin D.Step(4539); goto B4539 end;
  B4536:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4539;
    D.Enter(21,D.Frame^);
    Exit;
  B4539:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (7));
    D.ForwardWords(v1,v3,7);
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    PC := 4548;
    D.Enter(19,D.Frame^);
    Exit;
  B4548:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 4557;
    D.Invoke(D.Target(6),18);
    Exit;
  B4557:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(4677); goto B4677 end else begin D.Step(4560); goto B4560 end;
  B4560:
    PC := 4563;
    D.Invoke(D.Target(6),19);
    Exit;
  B4563:
    D.ReturnFrame();
    Exit;
  B4564:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 17);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4594); goto B4594 end end else begin D.Step(4572); goto B4572 end;
  B4572:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 22);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4594); goto B4594 end end else begin D.Step(4580); goto B4580 end;
  B4580:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 19);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4594); goto B4594 end end else begin D.Step(4588); goto B4588 end;
  B4588:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    D.ResultWord(v3);
    begin D.Step(4594); goto B4594 end;
  B4594:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4667); goto B4667 end else begin D.Step(4596); goto B4596 end;
  B4596:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 31);
    D.Words[D.Check(D.Frame^+11)] := v5;
    if v5=0 then begin D.Step(4623); goto B4623 end else begin D.Step(4611); goto B4611 end;
  B4611:
    v1 := D.Words[D.Global(26)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4621;
    D.IndirectCall();
    Exit;
  B4621:
    begin D.Step(4631); goto B4631 end;
  B4623:
    v1 := D.Words[D.Global(26)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4631;
    D.IndirectCall();
    Exit;
  B4631:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(4640); goto B4640 end else begin D.Step(4635); goto B4635 end;
  B4635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4638;
    D.Enter(21,D.Frame^);
    Exit;
  B4638:
    begin D.Step(4644); goto B4644 end;
  B4640:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1,v2,7);
    begin D.Step(4644); goto B4644 end;
  B4644:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 4652;
    D.Enter(20,D.Frame^);
    Exit;
  B4652:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4660;
    D.Invoke(D.Target(6),18);
    Exit;
  B4660:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(4677); goto B4677 end else begin D.Step(4663); goto B4663 end;
  B4663:
    PC := 4666;
    D.Invoke(D.Target(6),19);
    Exit;
  B4666:
    D.ReturnFrame();
    Exit;
  B4667:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+685;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4677;
    D.Enter(41,D.Frame^);
    Exit;
  B4677:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B4678, B4688, B4695;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4678: goto B4678;
      4688: goto B4688;
      4695: goto B4695;
    else D.Trap('invalid continuation') end;
  B4678:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(v3);
    PC := 4688;
    D.Enter(21,D.Frame^);
    Exit;
  B4688:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4695;
    D.Invoke(D.Target(6),9);
    Exit;
  B4695:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B4700, B4719, B4725, B4728, B4731, B4761, B4768, B4774, B4780, B4793, B4798, B4801, B4807, B4812, B4825, B4827, B4830, B4838, B4847, B4849, B4854, B4867, B4869, B4872, B4880, B4889, B4895, B4902;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      4700: goto B4700;
      4719: goto B4719;
      4725: goto B4725;
      4728: goto B4728;
      4731: goto B4731;
      4761: goto B4761;
      4768: goto B4768;
      4774: goto B4774;
      4780: goto B4780;
      4793: goto B4793;
      4798: goto B4798;
      4801: goto B4801;
      4807: goto B4807;
      4812: goto B4812;
      4825: goto B4825;
      4827: goto B4827;
      4830: goto B4830;
      4838: goto B4838;
      4847: goto B4847;
      4849: goto B4849;
      4854: goto B4854;
      4867: goto B4867;
      4869: goto B4869;
      4872: goto B4872;
      4880: goto B4880;
      4889: goto B4889;
      4895: goto B4895;
      4902: goto B4902;
    else D.Trap('invalid continuation') end;
  B4700:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v7 = 16);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(4725); goto B4725 end end else begin D.Step(4719); goto B4719 end;
  B4719:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 21);
    D.ResultWord(v3);
    begin D.Step(4725); goto B4725 end;
  B4725:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4731); goto B4731 end else begin D.Step(4728); goto B4728 end;
  B4728:
    D.Trap('TRAP 72');
    Exit;
  B4731:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(18)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (4 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v7,v8,7);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v10) + (7));
    D.ForwardWords(v9,v11,7);
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+14)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+15)];
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(v16);
    PC := 4761;
    D.Enter(17,D.Frame^);
    Exit;
  B4761:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4768;
    D.Enter(17,D.Frame^);
    Exit;
  B4768:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(4849); goto B4849 end else begin D.Step(4774); goto B4774 end;
  B4774:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(4793); goto B4793 end else begin D.Step(4780); goto B4780 end;
  B4780:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(Int64(v3)+4)] := v7;
    begin D.Step(4889); goto B4889 end;
  B4793:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4807); goto B4807 end else begin D.Step(4798); goto B4798 end;
  B4798:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4801;
    D.Enter(19,D.Frame^);
    Exit;
  B4801:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1,v2,7);
    begin D.Step(4889); goto B4889 end;
  B4807:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4827); goto B4827 end else begin D.Step(4812); goto B4812 end;
  B4812:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    D.ResultWord(16);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 4825;
    D.Invoke(D.Target(6),9);
    Exit;
  B4825:
    begin D.Step(4889); goto B4889 end;
  B4827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4830;
    D.Enter(21,D.Frame^);
    Exit;
  B4830:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4838;
    D.Invoke(D.Target(6),9);
    Exit;
  B4838:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4847;
    D.Invoke(D.Target(6),9);
    Exit;
  B4847:
    begin D.Step(4889); goto B4889 end;
  B4849:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4869); goto B4869 end else begin D.Step(4854); goto B4854 end;
  B4854:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    D.ResultWord(16);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 4867;
    D.Invoke(D.Target(6),9);
    Exit;
  B4867:
    begin D.Step(4889); goto B4889 end;
  B4869:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4872;
    D.Enter(21,D.Frame^);
    Exit;
  B4872:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4880;
    D.Invoke(D.Target(6),9);
    Exit;
  B4880:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4889;
    D.Invoke(D.Target(6),9);
    Exit;
  B4889:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := Ord(v2 < 4);
    if v3=0 then begin D.Step(4902); goto B4902 end else begin D.Step(4895); goto B4895 end;
  B4895:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := LongInt(Int64(v3) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B4902:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B4906, B4923, B4926, B4933, B4943, B4952, B4964, B4974, B4976, B4984, B4992, B4995, B4998, B5008, B5014, B5020, B5025, B5040, B5048, B5055, B5060, B5066, B5071, B5078, B5079, B5083, B5087, B5095, B5096, B5102, B5108;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4906: goto B4906;
      4923: goto B4923;
      4926: goto B4926;
      4933: goto B4933;
      4943: goto B4943;
      4952: goto B4952;
      4964: goto B4964;
      4974: goto B4974;
      4976: goto B4976;
      4984: goto B4984;
      4992: goto B4992;
      4995: goto B4995;
      4998: goto B4998;
      5008: goto B5008;
      5014: goto B5014;
      5020: goto B5020;
      5025: goto B5025;
      5040: goto B5040;
      5048: goto B5048;
      5055: goto B5055;
      5060: goto B5060;
      5066: goto B5066;
      5071: goto B5071;
      5078: goto B5078;
      5079: goto B5079;
      5083: goto B5083;
      5087: goto B5087;
      5095: goto B5095;
      5096: goto B5096;
      5102: goto B5102;
      5108: goto B5108;
    else D.Trap('invalid continuation') end;
  B4906:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 62);
    if v5=0 then begin D.Step(4926); goto B4926 end else begin D.Step(4923); goto B4923 end;
  B4923:
    D.Trap('TRAP 72');
    Exit;
  B4926:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(5096); goto B5096 end else begin D.Step(4933); goto B4933 end;
  B4933:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 62);
    if v4=0 then begin D.Step(5096); goto B5096 end else begin D.Step(4943); goto B4943 end;
  B4943:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(5096); goto B5096 end else begin D.Step(4952); goto B4952 end;
  B4952:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 16);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4974); goto B4974 end end else begin D.Step(4964); goto B4964 end;
  B4964:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 16);
    D.ResultWord(v5);
    begin D.Step(4974); goto B4974 end;
  B4974:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5096); goto B5096 end else begin D.Step(4976); goto B4976 end;
  B4976:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4984;
    D.Enter(56,D.Frame^);
    Exit;
  B4984:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4992;
    D.Enter(53,D.Frame^);
    Exit;
  B4992:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(4998); goto B4998 end else begin D.Step(4995); goto B4995 end;
  B4995:
    D.Trap('TRAP 72');
    Exit;
  B4998:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5008;
    D.Enter(55,D.Frame^);
    Exit;
  B5008:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(5060); goto B5060 end else begin D.Step(5014); goto B5014 end;
  B5014:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(5060); goto B5060 end else begin D.Step(5020); goto B5020 end;
  B5020:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 5025;
    D.Enter(17,D.Frame^);
    Exit;
  B5025:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v2) * (v5));
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v8 = 7);
    if v9=0 then begin D.Step(5048); goto B5048 end else begin D.Step(5040); goto B5040 end;
  B5040:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+4)] := v5;
    D.ReturnFrame();
    Exit;
  B5048:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 5055;
    D.Invoke(D.Target(6),9);
    Exit;
  B5055:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B5060:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(5079); goto B5079 end else begin D.Step(5066); goto B5066 end;
  B5066:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5079); goto B5079 end else begin D.Step(5071); goto B5071 end;
  B5071:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 5078;
    D.Invoke(D.Target(6),9);
    Exit;
  B5078:
    D.ReturnFrame();
    Exit;
  B5079:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(5087); goto B5087 end else begin D.Step(5083); goto B5083 end;
  B5083:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5087;
    D.Enter(54,D.Frame^);
    Exit;
  B5087:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5095;
    D.Invoke(D.Target(6),17);
    Exit;
  B5095:
    D.ReturnFrame();
    Exit;
  B5096:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5102;
    D.Enter(39,D.Frame^);
    Exit;
  B5102:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5108;
    D.Enter(53,D.Frame^);
    Exit;
  B5108:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B5109, B5137, B5140, B5147, B5150, B5154, B5158, B5166, B5169, B5174, B5178, B5183, B5187, B5192, B5196, B5201, B5205, B5210, B5214, B5219, B5223, B5228, B5237, B5246, B5255, B5264, B5273, B5277, B5282, B5283, B5286, B5289, B5299, B5305, B5311, B5323, B5324, B5330, B5338, B5343, B5347, B5350, B5364, B5368, B5374, B5378, B5384, B5388, B5394, B5398, B5404, B5410, B5423, B5426, B5433, B5441, B5443, B5448, B5460, B5462, B5473, B5479, B5484, B5494, B5502, B5508, B5524, B5529, B5532, B5539, B5546, B5553;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5109: goto B5109;
      5137: goto B5137;
      5140: goto B5140;
      5147: goto B5147;
      5150: goto B5150;
      5154: goto B5154;
      5158: goto B5158;
      5166: goto B5166;
      5169: goto B5169;
      5174: goto B5174;
      5178: goto B5178;
      5183: goto B5183;
      5187: goto B5187;
      5192: goto B5192;
      5196: goto B5196;
      5201: goto B5201;
      5205: goto B5205;
      5210: goto B5210;
      5214: goto B5214;
      5219: goto B5219;
      5223: goto B5223;
      5228: goto B5228;
      5237: goto B5237;
      5246: goto B5246;
      5255: goto B5255;
      5264: goto B5264;
      5273: goto B5273;
      5277: goto B5277;
      5282: goto B5282;
      5283: goto B5283;
      5286: goto B5286;
      5289: goto B5289;
      5299: goto B5299;
      5305: goto B5305;
      5311: goto B5311;
      5323: goto B5323;
      5324: goto B5324;
      5330: goto B5330;
      5338: goto B5338;
      5343: goto B5343;
      5347: goto B5347;
      5350: goto B5350;
      5364: goto B5364;
      5368: goto B5368;
      5374: goto B5374;
      5378: goto B5378;
      5384: goto B5384;
      5388: goto B5388;
      5394: goto B5394;
      5398: goto B5398;
      5404: goto B5404;
      5410: goto B5410;
      5423: goto B5423;
      5426: goto B5426;
      5433: goto B5433;
      5441: goto B5441;
      5443: goto B5443;
      5448: goto B5448;
      5460: goto B5460;
      5462: goto B5462;
      5473: goto B5473;
      5479: goto B5479;
      5484: goto B5484;
      5494: goto B5494;
      5502: goto B5502;
      5508: goto B5508;
      5524: goto B5524;
      5529: goto B5529;
      5532: goto B5532;
      5539: goto B5539;
      5546: goto B5546;
      5553: goto B5553;
    else D.Trap('invalid continuation') end;
  B5109:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+689;
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := Ord(v9 <> 62);
    if v10=0 then begin D.Step(5140); goto B5140 end else begin D.Step(5137); goto B5137 end;
  B5137:
    D.Trap('TRAP 72');
    Exit;
  B5140:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5147;
    D.Enter(56,D.Frame^);
    Exit;
  B5147:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(5289); goto B5289 end else begin D.Step(5150); goto B5150 end;
  B5150:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(5158); goto B5158 end else begin D.Step(5154); goto B5154 end;
  B5154:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5158;
    D.Enter(54,D.Frame^);
    Exit;
  B5158:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=16));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5282); goto B5282 end else begin D.Step(5166); goto B5166 end;
  B5166:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5169:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(5286); goto B5286 end;
  B5174:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5178;
    D.Enter(54,D.Frame^);
    Exit;
  B5178:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(5286); goto B5286 end;
  B5183:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5187;
    D.Enter(54,D.Frame^);
    Exit;
  B5187:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(5286); goto B5286 end;
  B5192:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5196;
    D.Enter(54,D.Frame^);
    Exit;
  B5196:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(5286); goto B5286 end;
  B5201:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5205;
    D.Enter(54,D.Frame^);
    Exit;
  B5205:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(5286); goto B5286 end;
  B5210:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5214;
    D.Enter(54,D.Frame^);
    Exit;
  B5214:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(5286); goto B5286 end;
  B5219:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5223;
    D.Enter(54,D.Frame^);
    Exit;
  B5223:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(5286); goto B5286 end;
  B5228:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    begin D.Step(5286); goto B5286 end;
  B5237:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    begin D.Step(5286); goto B5286 end;
  B5246:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    begin D.Step(5286); goto B5286 end;
  B5255:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    begin D.Step(5286); goto B5286 end;
  B5264:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    begin D.Step(5286); goto B5286 end;
  B5273:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5277;
    D.Enter(54,D.Frame^);
    Exit;
  B5277:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(5286); goto B5286 end;
  B5282:
    v1 := D.Argument();
    begin D.Step(5283); goto B5283 end;
  B5283:
    D.Trap('TRAP 69');
    Exit;
  B5286:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    begin D.Step(5289); goto B5289 end;
  B5289:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5299;
    D.Enter(31,D.Frame^);
    Exit;
  B5299:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(5324); goto B5324 end else begin D.Step(5305); goto B5305 end;
  B5305:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(5324); goto B5324 end else begin D.Step(5311); goto B5311 end;
  B5311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) * (v7));
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 5323;
    D.Enter(20,D.Frame^);
    Exit;
  B5323:
    D.ReturnFrame();
    Exit;
  B5324:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(5398); goto B5398 end else begin D.Step(5330); goto B5330 end;
  B5330:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(278) shr (v2 and 31)));
    if v3=0 then begin D.Step(5398); goto B5398 end else begin D.Step(5338); goto B5338 end;
  B5338:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5398); goto B5398 end else begin D.Step(5343); goto B5343 end;
  B5343:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(5350); goto B5350 end else begin D.Step(5347); goto B5347 end;
  B5347:
    D.Trap('TRAP 72');
    Exit;
  B5350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(Int64(v3)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := Ord(v7 = 1);
    if v8=0 then begin D.Step(5368); goto B5368 end else begin D.Step(5364); goto B5364 end;
  B5364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.ReturnFrame();
    Exit;
  B5368:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5378); goto B5378 end else begin D.Step(5374); goto B5374 end;
  B5374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 2;
    D.ReturnFrame();
    Exit;
  B5378:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(5388); goto B5388 end else begin D.Step(5384); goto B5384 end;
  B5384:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 3;
    D.ReturnFrame();
    Exit;
  B5388:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(5553); goto B5553 end else begin D.Step(5394); goto B5394 end;
  B5394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 4;
    D.ReturnFrame();
    Exit;
  B5398:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(5443); goto B5443 end else begin D.Step(5404); goto B5404 end;
  B5404:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(5423); goto B5423 end else begin D.Step(5410); goto B5410 end;
  B5410:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) * (v4));
    D.Words[D.Check(Int64(v1)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v6,v7,7);
    begin D.Step(5473); goto B5473 end;
  B5423:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5426;
    D.Enter(21,D.Frame^);
    Exit;
  B5426:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 5433;
    D.Invoke(D.Target(6),9);
    Exit;
  B5433:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(38);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 5441;
    D.Invoke(D.Target(6),9);
    Exit;
  B5441:
    begin D.Step(5473); goto B5473 end;
  B5443:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5462); goto B5462 end else begin D.Step(5448); goto B5448 end;
  B5448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(38);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 5460;
    D.Invoke(D.Target(6),9);
    Exit;
  B5460:
    begin D.Step(5473); goto B5473 end;
  B5462:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5473;
    D.Enter(41,D.Frame^);
    Exit;
  B5473:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(5502); goto B5502 end else begin D.Step(5479); goto B5479 end;
  B5479:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5502); goto B5502 end else begin D.Step(5484); goto B5484 end;
  B5484:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 5494;
    D.Invoke(D.Target(6),9);
    Exit;
  B5494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B5502:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5529); goto B5529 end else begin D.Step(5508); goto B5508 end;
  B5508:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(32)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(Int64(v3)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(8);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 5524;
    D.Invoke(D.Target(6),9);
    Exit;
  B5524:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,7);
    D.ReturnFrame();
    Exit;
  B5529:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 5532;
    D.Enter(21,D.Frame^);
    Exit;
  B5532:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 5539;
    D.Invoke(D.Target(6),9);
    Exit;
  B5539:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 5546;
    D.Invoke(D.Target(6),9);
    Exit;
  B5546:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 3;
    begin D.Step(5553); goto B5553 end;
  B5553:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B5554, B5566, B5573, B5580, B5582, B5593, B5599, B5617, B5630, B5635;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5554: goto B5554;
      5566: goto B5566;
      5573: goto B5573;
      5580: goto B5580;
      5582: goto B5582;
      5593: goto B5593;
      5599: goto B5599;
      5617: goto B5617;
      5630: goto B5630;
      5635: goto B5635;
    else D.Trap('invalid continuation') end;
  B5554:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 63);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(5580); goto B5580 end end else begin D.Step(5566); goto B5566 end;
  B5566:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5580); goto B5580 end end else begin D.Step(5573); goto B5573 end;
  B5573:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 6);
    D.ResultWord(v4);
    begin D.Step(5580); goto B5580 end;
  B5580:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5593); goto B5593 end else begin D.Step(5582); goto B5582 end;
  B5582:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5593;
    D.Enter(41,D.Frame^);
    Exit;
  B5593:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5599;
    D.Enter(39,D.Frame^);
    Exit;
  B5599:
    v1 := D.Words[D.Global(9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(10)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*7);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 <> 8);
    if v8=0 then begin D.Step(5630); goto B5630 end else begin D.Step(5617); goto B5617 end;
  B5617:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5630;
    D.Enter(41,D.Frame^);
    Exit;
  B5630:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 5635;
    D.Enter(20,D.Frame^);
    Exit;
  B5635:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B5636, B5650, B5652, B5658, B5659, B5667, B5671, B5675, B5683, B5686, B5693, B5704, B5708, B5715, B5719, B5726, B5730, B5737, B5741, B5748, B5752, B5759, B5763, B5770, B5781, B5792, B5803, B5814, B5825, B5829, B5836, B5837, B5840;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5636: goto B5636;
      5650: goto B5650;
      5652: goto B5652;
      5658: goto B5658;
      5659: goto B5659;
      5667: goto B5667;
      5671: goto B5671;
      5675: goto B5675;
      5683: goto B5683;
      5686: goto B5686;
      5693: goto B5693;
      5704: goto B5704;
      5708: goto B5708;
      5715: goto B5715;
      5719: goto B5719;
      5726: goto B5726;
      5730: goto B5730;
      5737: goto B5737;
      5741: goto B5741;
      5748: goto B5748;
      5752: goto B5752;
      5759: goto B5759;
      5763: goto B5763;
      5770: goto B5770;
      5781: goto B5781;
      5792: goto B5792;
      5803: goto B5803;
      5814: goto B5814;
      5825: goto B5825;
      5829: goto B5829;
      5836: goto B5836;
      5837: goto B5837;
      5840: goto B5840;
    else D.Trap('invalid continuation') end;
  B5636:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+706;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 5650;
    D.Enter(8,D.Frame^);
    Exit;
  B5650:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5659); goto B5659 end else begin D.Step(5652); goto B5652 end;
  B5652:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5658;
    D.Enter(39,D.Frame^);
    Exit;
  B5658:
    D.ReturnFrame();
    Exit;
  B5659:
    v1 := D.Words[D.Global(26)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5667;
    D.IndirectCall();
    Exit;
  B5667:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(5675); goto B5675 end else begin D.Step(5671); goto B5671 end;
  B5671:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5675;
    D.Enter(54,D.Frame^);
    Exit;
  B5675:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=16));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5836); goto B5836 end else begin D.Step(5683); goto B5683 end;
  B5683:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5686:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B5693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B5704:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5708;
    D.Enter(54,D.Frame^);
    Exit;
  B5708:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B5715:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5719;
    D.Enter(54,D.Frame^);
    Exit;
  B5719:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B5726:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5730;
    D.Enter(54,D.Frame^);
    Exit;
  B5730:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B5737:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5741;
    D.Enter(54,D.Frame^);
    Exit;
  B5741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B5748:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5752;
    D.Enter(54,D.Frame^);
    Exit;
  B5752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B5759:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5763;
    D.Enter(54,D.Frame^);
    Exit;
  B5763:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B5770:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B5781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B5792:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B5803:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B5814:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B5825:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5829;
    D.Enter(54,D.Frame^);
    Exit;
  B5829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B5836:
    v1 := D.Argument();
    begin D.Step(5837); goto B5837 end;
  B5837:
    D.Trap('TRAP 69');
    Exit;
  B5840:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B5841, B5857, B5867, B5874, B5896, B5901, B5917;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5841: goto B5841;
      5857: goto B5857;
      5867: goto B5867;
      5874: goto B5874;
      5896: goto B5896;
      5901: goto B5901;
      5917: goto B5917;
    else D.Trap('invalid continuation') end;
  B5841:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.ResultWord(v6);
    PC := 5857;
    D.Enter(4,D.Frame^);
    Exit;
  B5857:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Global(7)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(5867); goto B5867 end;
  B5867:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(5896); goto B5896 end else begin D.Step(5874); goto B5874 end;
  B5874:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>16777215) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Bytes[D.ByteIndex(v7,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v8);
    v9 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(5867); goto B5867 end;
  B5896:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (3);
    if v2=0 then begin D.Step(5917); goto B5917 end else begin D.Step(5901); goto B5901 end;
  B5901:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>16777215) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(5896); goto B5896 end;
  B5917:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Cardinal(v7) shl (2 and 31));
    D.Words[D.Check(Int64(v6)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+6)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B5941, B5951, B5954, B5964, B5970;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5941: goto B5941;
      5951: goto B5951;
      5954: goto B5954;
      5964: goto B5964;
      5970: goto B5970;
    else D.Trap('invalid continuation') end;
  B5941:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 5951;
    D.Enter(8,D.Frame^);
    Exit;
  B5951:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5964); goto B5964 end else begin D.Step(5954); goto B5954 end;
  B5954:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+723;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5964;
    D.Enter(41,D.Frame^);
    Exit;
  B5964:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5970;
    D.Enter(39,D.Frame^);
    Exit;
  B5970:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B5971, B5981, B5984, B5994, B6000, B6004;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5971: goto B5971;
      5981: goto B5981;
      5984: goto B5984;
      5994: goto B5994;
      6000: goto B6000;
      6004: goto B6004;
    else D.Trap('invalid continuation') end;
  B5971:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 5981;
    D.Enter(8,D.Frame^);
    Exit;
  B5981:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5994); goto B5994 end else begin D.Step(5984); goto B5984 end;
  B5984:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+727;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5994;
    D.Enter(41,D.Frame^);
    Exit;
  B5994:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6000;
    D.Enter(39,D.Frame^);
    Exit;
  B6000:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 6004;
    D.Enter(20,D.Frame^);
    Exit;
  B6004:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B6005, B6020;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6005: goto B6005;
      6020: goto B6020;
    else D.Trap('invalid continuation') end;
  B6005:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+731;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 6020;
    D.Enter(41,D.Frame^);
    Exit;
  B6020:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B6021, B6036, B6047, B6054, B6068, B6075, B6089, B6096, B6100, B6102, B6113, B6116;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6021: goto B6021;
      6036: goto B6036;
      6047: goto B6047;
      6054: goto B6054;
      6068: goto B6068;
      6075: goto B6075;
      6089: goto B6089;
      6096: goto B6096;
      6100: goto B6100;
      6102: goto B6102;
      6113: goto B6113;
      6116: goto B6116;
    else D.Trap('invalid continuation') end;
  B6021:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(6047); goto B6047 end else begin D.Step(6036); goto B6036 end;
  B6036:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6047;
    D.Enter(41,D.Frame^);
    Exit;
  B6047:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(6068); goto B6068 end else begin D.Step(6054); goto B6054 end;
  B6054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(10)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*7);
    D.ForwardWords(v1,v6,7);
    begin D.Step(6113); goto B6113 end;
  B6068:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(6089); goto B6089 end else begin D.Step(6075); goto B6075 end;
  B6075:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(10)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*7);
    D.ForwardWords(v1,v6,7);
    begin D.Step(6113); goto B6113 end;
  B6089:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(6102); goto B6102 end else begin D.Step(6096); goto B6096 end;
  B6096:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6100;
    D.Enter(61,D.Frame^);
    Exit;
  B6100:
    begin D.Step(6113); goto B6113 end;
  B6102:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6113;
    D.Enter(41,D.Frame^);
    Exit;
  B6113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6116;
    D.Enter(19,D.Frame^);
    Exit;
  B6116:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B6117, B6126, B6129, B6133, B6143, B6146, B6154;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6117: goto B6117;
      6126: goto B6126;
      6129: goto B6129;
      6133: goto B6133;
      6143: goto B6143;
      6146: goto B6146;
      6154: goto B6154;
    else D.Trap('invalid continuation') end;
  B6117:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(6129); goto B6129 end else begin D.Step(6126); goto B6126 end;
  B6126:
    D.Trap('TRAP 72');
    Exit;
  B6129:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 6133;
    D.Enter(19,D.Frame^);
    Exit;
  B6133:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 6143;
    D.Invoke(D.Target(6),18);
    Exit;
  B6143:
    PC := 6146;
    D.Invoke(D.Target(6),19);
    Exit;
  B6146:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(25);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 6154;
    D.Invoke(D.Target(6),9);
    Exit;
  B6154:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B6155, B6164, B6170, B6172, B6184;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6155: goto B6155;
      6164: goto B6164;
      6170: goto B6170;
      6172: goto B6172;
      6184: goto B6184;
    else D.Trap('invalid continuation') end;
  B6155:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v3 < v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(6170); goto B6170 end end else begin D.Step(6164); goto B6164 end;
  B6164:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v2 > v5);
    D.ResultWord(v6);
    begin D.Step(6170); goto B6170 end;
  B6170:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6184); goto B6184 end else begin D.Step(6172); goto B6172 end;
  B6172:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+9;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6184;
    D.Enter(41,D.Frame^);
    Exit;
  B6184:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B6185, B6262, B6265, B6272, B6275, B6286, B6293, B6296, B6307, B6319, B6324, B6331, B6337, B6348, B6352, B6360, B6368, B6376, B6378, B6386, B6388, B6395, B6398, B6401, B6440, B6451, B6453, B6457, B6466, B6470, B6476, B6484, B6486, B6499, B6505, B6512, B6517, B6520, B6523, B6536, B6544, B6546, B6553, B6558, B6563, B6569, B6575, B6580, B6584, B6597;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      6185: goto B6185;
      6262: goto B6262;
      6265: goto B6265;
      6272: goto B6272;
      6275: goto B6275;
      6286: goto B6286;
      6293: goto B6293;
      6296: goto B6296;
      6307: goto B6307;
      6319: goto B6319;
      6324: goto B6324;
      6331: goto B6331;
      6337: goto B6337;
      6348: goto B6348;
      6352: goto B6352;
      6360: goto B6360;
      6368: goto B6368;
      6376: goto B6376;
      6378: goto B6378;
      6386: goto B6386;
      6388: goto B6388;
      6395: goto B6395;
      6398: goto B6398;
      6401: goto B6401;
      6440: goto B6440;
      6451: goto B6451;
      6453: goto B6453;
      6457: goto B6457;
      6466: goto B6466;
      6470: goto B6470;
      6476: goto B6476;
      6484: goto B6484;
      6486: goto B6486;
      6499: goto B6499;
      6505: goto B6505;
      6512: goto B6512;
      6517: goto B6517;
      6520: goto B6520;
      6523: goto B6523;
      6536: goto B6536;
      6544: goto B6544;
      6546: goto B6546;
      6553: goto B6553;
      6558: goto B6558;
      6563: goto B6563;
      6569: goto B6569;
      6575: goto B6575;
      6580: goto B6580;
      6584: goto B6584;
      6597: goto B6597;
    else D.Trap('invalid continuation') end;
  B6185:
    D.Reserve(16);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+13)] := v9;
    v10 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+14)] := v10;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v11 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+18)] := v11;
    v12 := D.Words[D.Global(17)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(D.Frame^+6)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+5)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := D.Words[D.Global(18)];
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := LongInt(Cardinal(v15) shl (4 and 31));
    v18 := LongInt(Int64(v12) + (v17));
    D.Words[D.Check(D.Frame^+19)] := v18;
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Check(D.Frame^+19)];
    v21 := LongInt(Int64(v20) + (7));
    D.ForwardWords(v19,v21,7);
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(D.Frame^+19)];
    D.ForwardWords(v22,v23,7);
    v24 := D.Words[D.Check(D.Frame^+8)];
    v25 := D.Words[D.Check(D.Frame^+19)];
    v26 := LongInt(Int64(v25) + (7));
    D.ForwardWords(v24,v26,7);
    v27 := D.Words[D.Check(D.Frame^+19)];
    v28 := D.Words[D.Check(Int64(v27)+15)];
    D.Words[D.Check(D.Frame^+10)] := v28;
    v29 := D.Words[D.Check(D.Frame^+19)];
    v30 := D.Words[D.Check(Int64(v29)+14)];
    v31 := Ord(v30=0);
    if v31=0 then begin D.Step(6265); goto B6265 end else begin D.Step(6262); goto B6262 end;
  B6262:
    D.Trap('TRAP 72');
    Exit;
  B6265:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 6272;
    D.Enter(16,D.Frame^);
    Exit;
  B6272:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6286); goto B6286 end else begin D.Step(6275); goto B6275 end;
  B6275:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6286;
    D.Enter(41,D.Frame^);
    Exit;
  B6286:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 6293;
    D.Enter(16,D.Frame^);
    Exit;
  B6293:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6307); goto B6307 end else begin D.Step(6296); goto B6296 end;
  B6296:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6307;
    D.Enter(41,D.Frame^);
    Exit;
  B6307:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(31)];
    D.ForwardWords(v1,v2,7);
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+15)] := v4;
    D.Words[D.Check(D.Frame^+16)] := 0;
    begin D.Step(6319); goto B6319 end;
  B6319:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6569); goto B6569 end else begin D.Step(6324); goto B6324 end;
  B6324:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(6453); goto B6453 end else begin D.Step(6331); goto B6331 end;
  B6331:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 6337;
    D.Enter(14,D.Frame^);
    Exit;
  B6337:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6348;
    D.Enter(31,D.Frame^);
    Exit;
  B6348:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 6352;
    D.Enter(42,D.Frame^);
    Exit;
  B6352:
    v1 := D.Words[D.Global(26)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6360;
    D.IndirectCall();
    Exit;
  B6360:
    v1 := D.Words[D.Global(26)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6368;
    D.IndirectCall();
    Exit;
  B6368:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6376;
    D.Enter(16,D.Frame^);
    Exit;
  B6376:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6440); goto B6440 end else begin D.Step(6378); goto B6378 end;
  B6378:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6386;
    D.Enter(16,D.Frame^);
    Exit;
  B6386:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6440); goto B6440 end else begin D.Step(6388); goto B6388 end;
  B6388:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(6563); goto B6563 end else begin D.Step(6395); goto B6395 end;
  B6395:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 6398;
    D.Enter(65,D.Frame^);
    Exit;
  B6398:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 6401;
    D.Enter(65,D.Frame^);
    Exit;
  B6401:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := LongInt(Int64(v8) - (v10));
    if (v11<0) or (v11>31) then D.Trap('range');
    D.Store(v11);
    if (v6<0) or (v6>31) then D.Trap('range');
    v12 := LongInt(Int64(v11) - (v6));
    v13 := Ord(v12 >= 0);
    v14 := LongInt(RorDWord(Cardinal(v13),1 and 31));
    v15 := SarLongInt(v14,v12 and 31);
    v16 := D.Take();
    v17 := LongInt(Int64(31) - (v16));
    v18 := LongInt(RorDWord(Cardinal(v15),v17 and 31));
    v19 := v1 or (v18);
    D.Words[D.Check(D.Frame^+16)] := v19;
    begin D.Step(6563); goto B6563 end;
  B6440:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Pool()+739;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6451;
    D.Enter(41,D.Frame^);
    Exit;
  B6451:
    begin D.Step(6563); goto B6563 end;
  B6453:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 6457;
    D.Enter(14,D.Frame^);
    Exit;
  B6457:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6466;
    D.Enter(31,D.Frame^);
    Exit;
  B6466:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 6470;
    D.Enter(42,D.Frame^);
    Exit;
  B6470:
    v1 := D.Words[D.Global(26)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6476;
    D.IndirectCall();
    Exit;
  B6476:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 6484;
    D.Enter(16,D.Frame^);
    Exit;
  B6484:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6499); goto B6499 end else begin D.Step(6486); goto B6486 end;
  B6486:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v3) - (v5));
    if Cardinal(v6)>31 then D.Trap('set element');
    v7 := LongInt(Cardinal(1) shl v6);
    v8 := v1 or (v7);
    D.Words[D.Check(D.Frame^+16)] := v8;
    begin D.Step(6563); goto B6563 end;
  B6499:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(6546); goto B6546 end else begin D.Step(6505); goto B6505 end;
  B6505:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(6517); goto B6517 end else begin D.Step(6512); goto B6512 end;
  B6512:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 6517;
    D.Enter(17,D.Frame^);
    Exit;
  B6517:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6520;
    D.Enter(21,D.Frame^);
    Exit;
  B6520:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 6523;
    D.Enter(21,D.Frame^);
    Exit;
  B6523:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Global(31)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6536;
    D.Invoke(D.Target(6),9);
    Exit;
  B6536:
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6544;
    D.Enter(64,D.Frame^);
    Exit;
  B6544:
    begin D.Step(6563); goto B6563 end;
  B6546:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(6558); goto B6558 end else begin D.Step(6553); goto B6553 end;
  B6553:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 6558;
    D.Enter(17,D.Frame^);
    Exit;
  B6558:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6563;
    D.Enter(64,D.Frame^);
    Exit;
  B6563:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    begin D.Step(6319); goto B6319 end;
  B6569:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(6580); goto B6580 end else begin D.Step(6575); goto B6575 end;
  B6575:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.ReturnFrame();
    Exit;
  B6580:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(6597); goto B6597 end else begin D.Step(6584); goto B6584 end;
  B6584:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Global(31)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(15);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6597;
    D.Invoke(D.Target(6),9);
    Exit;
  B6597:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B6598, B6634, B6642, B6644, B6652, B6655, B6657, B6662, B6667, B6678, B6684, B6690, B6706, B6712, B6716, B6718, B6733, B6735, B6746, B6748, B6757, B6796, B6799, B6805, B6808, B6819, B6825, B6828, B6839, B6852, B6855, B6869, B6874, B6880, B6884, B6890, B6892;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      6598: goto B6598;
      6634: goto B6634;
      6642: goto B6642;
      6644: goto B6644;
      6652: goto B6652;
      6655: goto B6655;
      6657: goto B6657;
      6662: goto B6662;
      6667: goto B6667;
      6678: goto B6678;
      6684: goto B6684;
      6690: goto B6690;
      6706: goto B6706;
      6712: goto B6712;
      6716: goto B6716;
      6718: goto B6718;
      6733: goto B6733;
      6735: goto B6735;
      6746: goto B6746;
      6748: goto B6748;
      6757: goto B6757;
      6796: goto B6796;
      6799: goto B6799;
      6805: goto B6805;
      6808: goto B6808;
      6819: goto B6819;
      6825: goto B6825;
      6828: goto B6828;
      6839: goto B6839;
      6852: goto B6852;
      6855: goto B6855;
      6869: goto B6869;
      6874: goto B6874;
      6880: goto B6880;
      6884: goto B6884;
      6890: goto B6890;
      6892: goto B6892;
    else D.Trap('invalid continuation') end;
  B6598:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+5)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := Ord(v13 = 21);
    if v14<>0 then begin D.ResultWord(1); begin D.Step(6642); goto B6642 end end else begin D.Step(6634); goto B6634 end;
  B6634:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 16);
    D.ResultWord(v4);
    begin D.Step(6642); goto B6642 end;
  B6642:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6748); goto B6748 end else begin D.Step(6644); goto B6644 end;
  B6644:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6652;
    D.Enter(31,D.Frame^);
    Exit;
  B6652:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 6655;
    D.Enter(42,D.Frame^);
    Exit;
  B6655:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(6657); goto B6657 end;
  B6657:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6746); goto B6746 end else begin D.Step(6662); goto B6662 end;
  B6662:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(6678); goto B6678 end else begin D.Step(6667); goto B6667 end;
  B6667:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6678;
    D.Enter(41,D.Frame^);
    Exit;
  B6678:
    v1 := D.Words[D.Global(26)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6684;
    D.IndirectCall();
    Exit;
  B6684:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 15);
    if v3=0 then begin D.Step(6706); goto B6706 end else begin D.Step(6690); goto B6690 end;
  B6690:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Cardinal(v6) shl (3 and 31));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Cardinal(v9) shl (3 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.BitTransfer(False);
    begin D.Step(6735); goto B6735 end;
  B6706:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 12);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6716); goto B6716 end end else begin D.Step(6712); goto B6712 end;
  B6712:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 7);
    D.ResultWord(v3);
    begin D.Step(6716); goto B6716 end;
  B6716:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6733); goto B6733 end else begin D.Step(6718); goto B6718 end;
  B6718:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Cardinal(v7) shl (3 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.BitTransfer(False);
    begin D.Step(6735); goto B6735 end;
  B6733:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6735:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    Inc(D.Words[D.Check(v3)],v5);
    begin D.Step(6657); goto B6657 end;
  B6746:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6748:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(6892); goto B6892 end else begin D.Step(6757); goto B6757 end;
  B6757:
    v1 := D.Words[D.Global(17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(18)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (4 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.Check(D.Frame^+15)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := LongInt(Int64(v9) + (7));
    D.ForwardWords(v8,v10,7);
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(D.Frame^+15)];
    D.ForwardWords(v11,v12,7);
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Words[D.Check(D.Frame^+15)];
    v15 := LongInt(Int64(v14) + (7));
    D.ForwardWords(v13,v15,7);
    v16 := D.Words[D.Check(D.Frame^+15)];
    v17 := D.Words[D.Check(Int64(v16)+15)];
    D.Words[D.Check(D.Frame^+9)] := v17;
    v18 := D.Words[D.Check(D.Frame^+15)];
    v19 := D.Words[D.Check(Int64(v18)+14)];
    v20 := Ord(v19=0);
    if v20=0 then begin D.Step(6799); goto B6799 end else begin D.Step(6796); goto B6796 end;
  B6796:
    D.Trap('TRAP 72');
    Exit;
  B6799:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 6805;
    D.Enter(16,D.Frame^);
    Exit;
  B6805:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6819); goto B6819 end else begin D.Step(6808); goto B6808 end;
  B6808:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6819;
    D.Enter(41,D.Frame^);
    Exit;
  B6819:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 6825;
    D.Enter(16,D.Frame^);
    Exit;
  B6825:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6839); goto B6839 end else begin D.Step(6828); goto B6828 end;
  B6828:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6839;
    D.Enter(41,D.Frame^);
    Exit;
  B6839:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (8));
    v7 := SarLongInt(v6,3 and 31);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(6855); goto B6855 end else begin D.Step(6852); goto B6852 end;
  B6852:
    D.Trap('TRAP 72');
    Exit;
  B6855:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := SarLongInt(v6,2 and 31);
    D.ForwardWords(v3,v4,v7);
    begin D.Step(6869); goto B6869 end;
  B6869:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6890); goto B6890 end else begin D.Step(6874); goto B6874 end;
  B6874:
    v1 := D.Words[D.Global(26)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6880;
    D.IndirectCall();
    Exit;
  B6880:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B6884:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(6869); goto B6869 end;
  B6890:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6892:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B6894, B6903, B6906, B6934, B6943, B6948;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      6894: goto B6894;
      6903: goto B6903;
      6906: goto B6906;
      6934: goto B6934;
      6943: goto B6943;
      6948: goto B6948;
    else D.Trap('invalid continuation') end;
  B6894:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(6906); goto B6906 end else begin D.Step(6903); goto B6903 end;
  B6903:
    D.Trap('TRAP 72');
    Exit;
  B6906:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+3)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+4)] := 0;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+6)] := 0;
    v10 := D.Words[D.Global(28)];
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(6948); goto B6948 end else begin D.Step(6934); goto B6934 end;
  B6934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 14;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,2 and 31);
    D.ResultWord(v4);
    PC := 6943;
    D.Enter(4,D.Frame^);
    Exit;
  B6943:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+5)] := v3;
    D.ReturnFrame();
    Exit;
  B6948:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 11;
    v4 := D.Words[D.Global(11)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Global(29)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Global(12)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Cardinal(v7) shl (2 and 31));
    v10 := LongInt(Int64(v4) + (v9));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := LongInt(Int64(v10) + (3));
    v12 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v11)],v12);
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := -(v15);
    D.Words[D.Check(Int64(v13)+5)] := v16;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B6980, B7012, B7018, B7029, B7035, B7057, B7063, B7072, B7078, B7079, B7082, B7089, B7101, B7103, B7127, B7130, B7135, B7149, B7157, B7159, B7167, B7173, B7184, B7188, B7193, B7200, B7209, B7211, B7221;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      6980: goto B6980;
      7012: goto B7012;
      7018: goto B7018;
      7029: goto B7029;
      7035: goto B7035;
      7057: goto B7057;
      7063: goto B7063;
      7072: goto B7072;
      7078: goto B7078;
      7079: goto B7079;
      7082: goto B7082;
      7089: goto B7089;
      7101: goto B7101;
      7103: goto B7103;
      7127: goto B7127;
      7130: goto B7130;
      7135: goto B7135;
      7149: goto B7149;
      7157: goto B7157;
      7159: goto B7159;
      7167: goto B7167;
      7173: goto B7173;
      7184: goto B7184;
      7188: goto B7188;
      7193: goto B7193;
      7200: goto B7200;
      7209: goto B7209;
      7211: goto B7211;
      7221: goto B7221;
    else D.Trap('invalid continuation') end;
  B6980:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+14)] := v7;
    v8 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+15)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 7012;
    D.Enter(31,D.Frame^);
    Exit;
  B7012:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3=0 then begin D.Step(7029); goto B7029 end else begin D.Step(7018); goto B7018 end;
  B7018:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+745;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7029;
    D.Enter(41,D.Frame^);
    Exit;
  B7029:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(7057); goto B7057 end else begin D.Step(7035); goto B7035 end;
  B7035:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+5)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+6)] := 0;
    D.ReturnFrame();
    Exit;
  B7057:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <= 4);
    if v3=0 then begin D.Step(7079); goto B7079 end else begin D.Step(7063); goto B7063 end;
  B7063:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(7079); goto B7079 end else begin D.Step(7072); goto B7072 end;
  B7072:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7078;
    D.Enter(63,D.Frame^);
    Exit;
  B7078:
    D.ReturnFrame();
    Exit;
  B7079:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 7082;
    D.Enter(24,D.Frame^);
    Exit;
  B7082:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    D.ResultWord(v4);
    PC := 7089;
    D.Enter(4,D.Frame^);
    Exit;
  B7089:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Global(7)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v3) + (v4));
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 7101;
    D.Enter(66,D.Frame^);
    Exit;
  B7101:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7127); goto B7127 end else begin D.Step(7103); goto B7103 end;
  B7103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Cardinal(v7) shl (2 and 31));
    D.Words[D.Check(Int64(v6)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+6)] := 0;
    D.ReturnFrame();
    Exit;
  B7127:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 7130;
    D.Enter(25,D.Frame^);
    Exit;
  B7130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7135;
    D.Enter(23,D.Frame^);
    Exit;
  B7135:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 = 16);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(7157); goto B7157 end end else begin D.Step(7149); goto B7149 end;
  B7149:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 21);
    D.ResultWord(v4);
    begin D.Step(7157); goto B7157 end;
  B7157:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7211); goto B7211 end else begin D.Step(7159); goto B7159 end;
  B7159:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7167;
    D.Enter(31,D.Frame^);
    Exit;
  B7167:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 7);
    if v3=0 then begin D.Step(7184); goto B7184 end else begin D.Step(7173); goto B7173 end;
  B7173:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+753;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7184;
    D.Enter(41,D.Frame^);
    Exit;
  B7184:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,7);
    begin D.Step(7188); goto B7188 end;
  B7188:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7221); goto B7221 end else begin D.Step(7193); goto B7193 end;
  B7193:
    v1 := D.Words[D.Global(27)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7200;
    D.IndirectCall();
    Exit;
  B7200:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 7209;
    D.Enter(20,D.Frame^);
    Exit;
  B7209:
    begin D.Step(7188); goto B7188 end;
  B7211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+761;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7221;
    D.Enter(41,D.Frame^);
    Exit;
  B7221:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B7222, B7246, B7249, B7253, B7254, B7258, B7259, B7263, B7264, B7268, B7269, B7273, B7274, B7278, B7279, B7292, B7296, B7297, B7301, B7302, B7303, B7314;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7222: goto B7222;
      7246: goto B7246;
      7249: goto B7249;
      7253: goto B7253;
      7254: goto B7254;
      7258: goto B7258;
      7259: goto B7259;
      7263: goto B7263;
      7264: goto B7264;
      7268: goto B7268;
      7269: goto B7269;
      7273: goto B7273;
      7274: goto B7274;
      7278: goto B7278;
      7279: goto B7279;
      7292: goto B7292;
      7296: goto B7296;
      7297: goto B7297;
      7301: goto B7301;
      7302: goto B7302;
      7303: goto B7303;
      7314: goto B7314;
    else D.Trap('invalid continuation') end;
  B7222:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+769;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Global(36)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) - (2));
    v9 := Ord((v8>=0) and (v8<=66));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(7302); goto B7302 end else begin D.Step(7246); goto B7246 end;
  B7246:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7253;
    D.Enter(58,D.Frame^);
    Exit;
  B7253:
    D.ReturnFrame();
    Exit;
  B7254:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7258;
    D.Enter(62,D.Frame^);
    Exit;
  B7258:
    D.ReturnFrame();
    Exit;
  B7259:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7263;
    D.Enter(67,D.Frame^);
    Exit;
  B7263:
    D.ReturnFrame();
    Exit;
  B7264:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7268;
    D.Enter(37,D.Frame^);
    Exit;
  B7268:
    D.ReturnFrame();
    Exit;
  B7269:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7273;
    D.Enter(57,D.Frame^);
    Exit;
  B7273:
    D.ReturnFrame();
    Exit;
  B7274:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7278;
    D.Enter(38,D.Frame^);
    Exit;
  B7278:
    D.ReturnFrame();
    Exit;
  B7279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(10)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*7);
    D.ForwardWords(v1,v6,7);
    D.ReturnFrame();
    Exit;
  B7292:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7296;
    D.Enter(59,D.Frame^);
    Exit;
  B7296:
    D.ReturnFrame();
    Exit;
  B7297:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7301;
    D.Enter(60,D.Frame^);
    Exit;
  B7301:
    D.ReturnFrame();
    Exit;
  B7302:
    v1 := D.Argument();
    begin D.Step(7303); goto B7303 end;
  B7303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+764;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7314;
    D.Enter(41,D.Frame^);
    Exit;
  B7314:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B7315, B7343, B7346, B7350, B7351, B7355, B7357, B7361, B7363, B7367, B7369, B7373, B7375, B7379, B7381, B7395, B7399, B7400, B7404, B7405, B7406, B7417, B7421, B7423, B7427, B7429, B7433, B7437, B7445, B7448, B7453, B7457, B7462, B7466, B7471, B7475, B7480, B7484, B7489, B7493, B7498, B7502, B7507, B7516, B7525, B7534, B7543, B7552, B7556, B7561, B7562, B7565, B7568;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7315: goto B7315;
      7343: goto B7343;
      7346: goto B7346;
      7350: goto B7350;
      7351: goto B7351;
      7355: goto B7355;
      7357: goto B7357;
      7361: goto B7361;
      7363: goto B7363;
      7367: goto B7367;
      7369: goto B7369;
      7373: goto B7373;
      7375: goto B7375;
      7379: goto B7379;
      7381: goto B7381;
      7395: goto B7395;
      7399: goto B7399;
      7400: goto B7400;
      7404: goto B7404;
      7405: goto B7405;
      7406: goto B7406;
      7417: goto B7417;
      7421: goto B7421;
      7423: goto B7423;
      7427: goto B7427;
      7429: goto B7429;
      7433: goto B7433;
      7437: goto B7437;
      7445: goto B7445;
      7448: goto B7448;
      7453: goto B7453;
      7457: goto B7457;
      7462: goto B7462;
      7466: goto B7466;
      7471: goto B7471;
      7475: goto B7475;
      7480: goto B7480;
      7484: goto B7484;
      7489: goto B7489;
      7493: goto B7493;
      7498: goto B7498;
      7502: goto B7502;
      7507: goto B7507;
      7516: goto B7516;
      7525: goto B7525;
      7534: goto B7534;
      7543: goto B7543;
      7552: goto B7552;
      7556: goto B7556;
      7561: goto B7561;
      7562: goto B7562;
      7565: goto B7565;
      7568: goto B7568;
    else D.Trap('invalid continuation') end;
  B7315:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+841;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Pool()+858;
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Global(36)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v8) - (2));
    v10 := Ord((v9>=0) and (v9<=66));
    D.ResultWord(v9);
    if v10=0 then begin D.Step(7405); goto B7405 end else begin D.Step(7343); goto B7343 end;
  B7343:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7346:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7350;
    D.Enter(58,D.Frame^);
    Exit;
  B7350:
    D.ReturnFrame();
    Exit;
  B7351:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7355;
    D.Enter(62,D.Frame^);
    Exit;
  B7355:
    begin D.Step(7417); goto B7417 end;
  B7357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7361;
    D.Enter(67,D.Frame^);
    Exit;
  B7361:
    begin D.Step(7417); goto B7417 end;
  B7363:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7367;
    D.Enter(37,D.Frame^);
    Exit;
  B7367:
    begin D.Step(7417); goto B7417 end;
  B7369:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7373;
    D.Enter(57,D.Frame^);
    Exit;
  B7373:
    begin D.Step(7417); goto B7417 end;
  B7375:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7379;
    D.Enter(38,D.Frame^);
    Exit;
  B7379:
    begin D.Step(7417); goto B7417 end;
  B7381:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(10)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*7);
    D.ForwardWords(v1,v6,7);
    begin D.Step(7417); goto B7417 end;
  B7395:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7399;
    D.Enter(59,D.Frame^);
    Exit;
  B7399:
    D.ReturnFrame();
    Exit;
  B7400:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7404;
    D.Enter(60,D.Frame^);
    Exit;
  B7404:
    D.ReturnFrame();
    Exit;
  B7405:
    v1 := D.Argument();
    begin D.Step(7406); goto B7406 end;
  B7406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+836;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7417;
    D.Enter(41,D.Frame^);
    Exit;
  B7417:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 7421;
    D.Enter(8,D.Frame^);
    Exit;
  B7421:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7427); goto B7427 end end else begin D.Step(7423); goto B7423 end;
  B7423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 7427;
    D.Enter(11,D.Frame^);
    Exit;
  B7427:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7568); goto B7568 end else begin D.Step(7429); goto B7429 end;
  B7429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(7437); goto B7437 end else begin D.Step(7433); goto B7433 end;
  B7433:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 7437;
    D.Enter(54,D.Frame^);
    Exit;
  B7437:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=16));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(7561); goto B7561 end else begin D.Step(7445); goto B7445 end;
  B7445:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(7565); goto B7565 end;
  B7453:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 7457;
    D.Enter(54,D.Frame^);
    Exit;
  B7457:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(7565); goto B7565 end;
  B7462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 7466;
    D.Enter(54,D.Frame^);
    Exit;
  B7466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(7565); goto B7565 end;
  B7471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 7475;
    D.Enter(54,D.Frame^);
    Exit;
  B7475:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(7565); goto B7565 end;
  B7480:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 7484;
    D.Enter(54,D.Frame^);
    Exit;
  B7484:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(7565); goto B7565 end;
  B7489:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 7493;
    D.Enter(54,D.Frame^);
    Exit;
  B7493:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(7565); goto B7565 end;
  B7498:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 7502;
    D.Enter(54,D.Frame^);
    Exit;
  B7502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(7565); goto B7565 end;
  B7507:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    begin D.Step(7565); goto B7565 end;
  B7516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    begin D.Step(7565); goto B7565 end;
  B7525:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    begin D.Step(7565); goto B7565 end;
  B7534:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    begin D.Step(7565); goto B7565 end;
  B7543:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    begin D.Step(7565); goto B7565 end;
  B7552:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 7556;
    D.Enter(54,D.Frame^);
    Exit;
  B7556:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(7565); goto B7565 end;
  B7561:
    v1 := D.Argument();
    begin D.Step(7562); goto B7562 end;
  B7562:
    D.Trap('TRAP 69');
    Exit;
  B7565:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    begin D.Step(7568); goto B7568 end;
  B7568:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B7569, B7585;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7569: goto B7569;
      7585: goto B7585;
    else D.Trap('invalid continuation') end;
  B7569:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+2;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 7585;
    D.Enter(41,D.Frame^);
    Exit;
  B7585:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B7586;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40: LongInt;
  begin
    case PC of
      7586: goto B7586;
    else D.Trap('invalid continuation') end;
  B7586:
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(6)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(7)] := v2;
    D.Words[D.Global(9)] := 2147483520;
    v3 := -(1);
    D.Words[D.Global(10)] := v3;
    D.Words[D.Global(11)] := 2147483520;
    v4 := -(1);
    D.Words[D.Global(12)] := v4;
    D.Words[D.Global(13)] := 2147483520;
    v5 := -(1);
    D.Words[D.Global(14)] := v5;
    D.Words[D.Global(15)] := 2147483520;
    v6 := -(1);
    D.Words[D.Global(16)] := v6;
    D.Words[D.Global(17)] := 2147483520;
    v7 := -(1);
    D.Words[D.Global(18)] := v7;
    D.Words[D.Global(19)] := 2147483520;
    v8 := -(1);
    D.Words[D.Global(20)] := v8;
    D.Words[D.Global(29)] := 2147483520;
    v9 := D.Words[D.Global(31)];
    D.Words[D.Global(37)] := v9;
    D.Words[D.Check(Int64(v9)+0)] := 7;
    v10 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v10)+1)] := 0;
    v11 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v11)+2)] := 0;
    v12 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v12)+3)] := 0;
    v13 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v13)+5)] := 0;
    v14 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v14)+6)] := 0;
    v15 := D.Words[D.Global(32)];
    D.Words[D.Global(37)] := v15;
    D.Words[D.Check(Int64(v15)+0)] := 0;
    v16 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v16)+1)] := 0;
    v17 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v17)+3)] := 0;
    v18 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v18)+4)] := 0;
    v19 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v19)+5)] := 0;
    v20 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v20)+6)] := 0;
    v21 := D.Words[D.Global(35)];
    D.Words[D.Global(37)] := v21;
    D.Words[D.Check(Int64(v21)+0)] := 3;
    v22 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v22)+1)] := 0;
    v23 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v23)+3)] := 0;
    v24 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v24)+4)] := 0;
    v25 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v25)+5)] := 0;
    v26 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v26)+6)] := 0;
    v27 := D.Words[D.Global(33)];
    D.Words[D.Global(37)] := v27;
    D.Words[D.Check(Int64(v27)+0)] := 11;
    v28 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v28)+1)] := 0;
    v29 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v29)+2)] := 0;
    v30 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v30)+3)] := 0;
    v31 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v31)+4)] := 0;
    v32 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v32)+6)] := 0;
    v33 := D.Words[D.Global(34)];
    D.Words[D.Global(37)] := v33;
    D.Words[D.Check(Int64(v33)+0)] := 4;
    v34 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v34)+1)] := 0;
    v35 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v35)+2)] := 0;
    v36 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v36)+3)] := 0;
    v37 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v37)+5)] := 0;
    v38 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v38)+6)] := 0;
    v39 := D.Token(0,39);
    D.Words[D.Global(26)] := v39;
    v40 := D.Token(0,68);
    D.Words[D.Global(27)] := v40;
    D.Words[D.Global(28)] := 0;
    D.Words[D.Global(36)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    276..352: Routine41;
    353..374: Routine1;
    412..434: Routine6;
    502..569: Routine5;
    577..639: Routine4;
    647..678: Routine3;
    714..735: Routine2;
    765..784: Routine7;
    813..855: Routine21;
    864..935: Routine22;
    940..940: Routine24;
    976..976: Routine25;
    1012..1043: Routine15;
    1045..1063: Routine42;
    1064..1311: Routine19;
    1312..1509: Routine17;
    1510..1638: Routine16;
    1640..1660: Routine8;
    1661..1681: Routine11;
    1682..1694: Routine10;
    1695..1757: Routine9;
    1763..1774: Routine12;
    1775..1786: Routine13;
    1787..1841: Routine43;
    1842..2019: Routine26;
    2020..2205: Routine27;
    2206..2348: Routine28;
    2349..2381: Routine20;
    2387..2421: Routine44;
    2422..2512: Routine29;
    2513..2575: Routine45;
    2576..2794: Routine46;
    2795..2926: Routine30;
    2927..2967: Routine48;
    2972..3014: Routine50;
    3015..3101: Routine49;
    3102..3122: Routine47;
    3123..3217: Routine51;
    3218..3297: Routine52;
    3298..3588: Routine31;
    3589..3750: Routine14;
    3751..3811: Routine33;
    3812..3872: Routine32;
    3873..3965: Routine34;
    3966..4125: Routine35;
    4126..4175: Routine36;
    4176..4265: Routine18;
    4266..4677: Routine53;
    4678..4695: Routine54;
    4700..4902: Routine55;
    4906..5108: Routine56;
    5109..5553: Routine37;
    5554..5635: Routine38;
    5636..5840: Routine57;
    5841..5917: Routine58;
    5941..5970: Routine59;
    5971..6004: Routine60;
    6005..6020: Routine61;
    6021..6116: Routine62;
    6117..6154: Routine64;
    6155..6184: Routine65;
    6185..6597: Routine63;
    6598..6892: Routine66;
    6894..6948: Routine23;
    6980..7221: Routine67;
    7222..7314: Routine39;
    7315..7568: Routine40;
    7569..7585: Routine68;
    7586..7586: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

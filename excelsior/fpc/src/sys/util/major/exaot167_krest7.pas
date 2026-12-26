unit ExAot167_krest7;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/krest7.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init167(var Image: TCodeModule);
procedure Run167(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init167(var Image: TCodeModule);
  const DataBytes: array[0..4907] of Byte = (
    107,114,101,115,116,55,0,0,6,7,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4,4,4,0,4,0,0,10,10,0,0,0,
    0,0,10,31,10,31,10,0,0,14,5,14,20,14,0,0,17,8,4,2,17,0,0,2,5,22,9,22,0,0,8,4,
    0,0,0,0,0,8,4,4,4,8,0,0,2,4,4,4,2,0,0,0,10,4,10,0,0,0,4,4,31,4,4,0,
    0,0,0,0,0,8,4,0,0,0,31,0,0,0,0,0,0,0,0,8,8,0,16,8,4,2,1,0,0,14,17,21,
    17,14,0,0,4,6,4,4,14,0,0,15,16,14,1,31,0,0,31,16,14,16,15,0,0,10,9,31,8,28,0,0,
    31,1,15,16,15,0,0,14,1,15,17,14,0,0,31,16,8,4,4,0,0,14,17,14,17,14,0,0,14,17,30,16,
    14,0,0,0,4,0,4,0,0,0,0,8,0,8,4,0,0,8,4,2,4,8,0,0,0,31,0,31,0,0,0,2,
    4,8,4,2,0,0,14,17,8,0,4,0,0,14,21,29,1,30,0,0,14,17,31,17,17,0,0,15,17,15,17,15,
    0,0,30,1,1,1,30,0,0,15,17,17,17,15,0,0,31,1,15,1,31,0,0,31,1,15,1,1,0,0,14,1,
    29,17,14,0,0,17,17,31,17,17,0,0,14,4,4,4,14,0,0,28,8,8,10,4,0,0,17,9,7,9,17,0,
    0,1,1,1,1,31,0,0,17,27,21,17,17,0,0,17,19,21,25,17,0,0,14,17,17,17,14,0,0,15,17,15,
    1,1,0,0,14,17,17,9,22,16,0,15,17,15,9,17,0,0,14,1,14,16,14,0,0,31,4,4,4,4,0,0,
    17,17,17,17,14,0,0,17,17,17,10,4,0,0,17,17,21,21,10,0,0,17,10,4,10,17,0,0,17,10,4,4,
    4,0,0,31,8,4,2,31,0,0,14,2,2,2,14,0,0,1,2,4,8,16,0,0,14,8,8,8,14,0,0,4,
    10,17,0,0,0,0,0,0,0,0,31,0,0,4,8,0,0,0,0,0,14,17,31,17,17,0,0,15,17,15,17,15,
    0,0,30,1,1,1,30,0,0,15,17,17,17,15,0,0,31,1,15,1,31,0,0,31,1,15,1,1,0,0,14,1,
    29,17,14,0,0,17,17,31,17,17,0,0,14,4,4,4,14,0,0,28,8,8,10,4,0,0,17,9,7,9,17,0,
    0,1,1,1,1,31,0,0,17,27,21,17,17,0,0,17,19,21,25,17,0,0,14,17,17,17,14,0,0,15,17,15,
    1,1,0,0,14,17,17,9,22,16,0,15,17,15,9,17,0,0,14,1,14,16,14,0,0,31,4,4,4,4,0,0,
    17,17,17,17,14,0,0,17,17,17,10,4,0,0,17,17,21,21,10,0,0,17,10,4,10,17,0,0,17,10,4,4,
    4,0,0,31,8,4,2,31,0,0,8,4,6,4,8,0,0,8,8,8,8,8,0,0,2,4,12,4,2,0,0,2,
    21,8,0,0,0,63,63,63,63,63,63,63,13,10,0,0,45,50,49,52,55,52,56,51,54,52,56,0,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,75,82,69,83,84,32,118,48,46,48,46,48,32,32,104,97,99,107,101,100,32,
    98,121,32,76,101,111,112,111,108,100,32,47,49,57,56,56,32,77,97,114,99,104,32,49,52,47,0,0,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,40,99,41,
    32,32,75,82,79,78,79,83,0,0,0,0,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,45,45,45,32,32,32,112,114,101,108,105,109,105,110,97,114,121,32,116,101,115,116,32,102,105,110,105,115,104,101,100,
    32,45,45,45,0,0,0,0,84,69,83,84,32,0,0,0,32,45,45,32,0,0,0,0,73,108,108,101,103,97,108,32,
    111,114,100,101,114,32,111,102,32,116,101,115,116,115,0,0,74,70,76,67,44,32,74,70,76,44,32,74,70,83,67,44,
    32,74,70,83,44,32,74,66,76,67,44,32,74,66,76,44,32,74,66,83,67,44,32,74,66,83,44,32,79,82,74,80,
    44,32,65,78,68,74,80,44,32,78,79,84,0,0,0,0,67,79,80,84,44,32,68,82,79,80,44,32,76,73,48,46,
    46,76,73,48,70,44,32,76,73,66,44,32,76,73,68,44,32,76,73,87,0,0,0,0,83,84,65,67,75,32,98,105,
    116,115,0,0,83,84,65,67,75,32,112,111,115,105,116,105,111,110,115,0,83,84,65,67,75,32,116,111,112,0,0,0,
    76,76,87,52,46,46,48,70,44,32,83,76,87,52,46,46,48,70,44,32,76,76,65,44,32,76,71,65,44,32,76,80,
    65,0,0,0,76,76,87,52,46,46,48,70,44,32,83,76,87,52,46,46,48,70,32,112,111,115,105,116,105,111,110,115,
    0,0,0,0,76,76,87,32,49,48,46,46,70,70,44,32,83,76,87,32,49,48,46,46,70,70,32,112,111,115,105,116,
    105,111,110,115,0,0,0,0,76,71,87,50,46,46,48,70,32,83,71,87,50,46,46,48,70,0,0,0,76,71,87,50,
    46,46,48,70,32,83,71,87,50,46,46,48,70,32,112,111,115,105,116,105,111,110,115,0,76,71,87,32,49,48,46,46,
    70,70,44,32,83,71,87,32,49,48,46,46,70,70,32,32,112,111,115,105,116,105,111,110,115,0,0,0,65,76,76,79,
    67,44,32,68,69,67,83,44,32,67,76,48,49,46,46,67,76,48,70,44,32,82,84,78,0,0,0,0,67,76,0,0,
    83,84,79,84,44,32,76,79,68,84,44,32,83,87,65,80,44,32,83,84,79,82,69,44,32,76,79,68,70,86,0,0,
    83,84,79,82,69,44,32,76,79,68,70,86,32,119,104,111,108,101,32,115,116,97,99,107,0,0,0,0,83,84,79,70,
    86,44,32,76,79,68,70,86,32,119,104,111,108,101,32,115,116,97,99,107,0,0,0,0,76,88,66,44,32,83,88,66,
    44,32,76,88,87,44,32,83,88,87,0,0,79,82,44,32,65,78,68,44,32,88,79,82,44,32,66,73,67,0,0,0,
    82,79,76,44,32,82,79,82,44,32,73,78,44,32,66,73,84,0,0,0,76,83,87,44,32,83,83,87,44,32,76,83,
    87,48,46,46,48,70,44,32,83,83,87,48,46,46,48,70,0,0,0,0,73,78,67,44,32,68,69,67,44,32,73,78,
    67,49,44,32,68,69,67,49,0,0,0,0,76,83,84,65,0,0,0,0,81,73,78,44,32,81,79,85,84,0,0,0,
    83,69,84,77,58,32,77,97,115,107,32,110,111,116,32,115,97,118,101,100,32,105,110,32,51,45,114,100,32,108,111,99,
    97,108,32,119,111,114,100,0,82,84,78,58,32,78,111,116,32,114,101,115,116,111,114,101,32,115,97,118,101,100,32,109,
    97,115,107,0,83,69,84,77,47,71,69,84,77,58,32,73,108,108,101,103,97,108,32,109,97,115,107,0,71,69,84,77,
    44,32,83,69,84,77,0,0,85,110,101,120,99,112,101,99,116,101,100,32,105,110,116,101,114,114,117,112,116,58,32,0,
    65,68,68,44,32,83,85,66,0,0,0,0,0,0,0,0,65,68,68,47,83,85,66,58,32,0,0,0,45,49,0,0,
    65,68,68,47,83,85,66,32,112,111,105,110,116,32,48,58,32,0,0,0,65,68,68,58,32,78,111,116,32,114,97,105,
    115,101,100,32,105,110,116,101,114,114,117,112,116,32,52,49,104,32,111,110,32,111,118,101,114,102,108,111,119,58,32,0,
    43,48,48,48,48,48,48,48,49,0,0,0,65,68,68,32,112,111,105,110,116,32,51,58,32,0,0,0,83,85,66,58,
    32,78,111,116,32,114,97,105,115,101,100,32,105,110,116,101,114,114,117,112,116,32,52,49,104,32,111,110,32,111,118,101,
    114,102,108,111,119,58,32,0,45,48,48,48,48,48,48,48,49,0,0,0,83,85,66,32,112,111,105,110,116,32,50,58,
    32,0,0,0,61,84,82,85,69,0,0,0,61,70,65,76,83,69,0,0,76,83,83,58,0,0,0,0,60,0,0,0,
    76,69,81,58,0,0,0,0,60,61,0,0,71,84,82,58,0,0,0,0,62,0,0,0,71,69,81,58,0,0,0,0,
    62,61,0,0,69,81,85,58,0,0,0,0,61,0,0,0,78,69,81,58,0,0,0,0,35,0,0,0,76,83,83,44,
    32,76,69,81,44,32,71,84,82,44,32,71,69,81,44,32,69,81,85,44,32,78,69,81,0,0,0,0,0,0,0,0,
    76,83,83,46,46,78,69,81,58,32,0,0,76,83,83,46,46,78,69,81,58,32,0,0,69,81,85,58,0,0,0,0,
    61,0,0,0,78,69,81,58,0,0,0,0,35,0,0,0,65,66,83,44,32,78,69,71,0,0,0,0,0,0,0,0,
    65,66,83,58,32,65,66,83,40,0,0,0,41,35,48,48,48,48,48,48,48,48,45,0,65,66,83,58,32,0,0,0,
    65,66,83,58,32,65,66,83,40,0,0,0,41,35,0,0,65,66,83,58,32,0,0,0,65,66,83,58,32,78,111,116,
    32,114,97,105,115,101,100,32,105,110,116,101,114,114,117,112,116,32,52,49,104,32,111,110,32,111,118,101,114,102,108,111,
    119,58,32,65,66,83,40,0,41,0,0,0,65,66,83,58,32,0,0,0,78,69,71,58,32,45,0,0,35,48,48,48,
    48,48,48,48,48,45,0,0,78,69,71,58,32,45,0,0,35,0,0,0,78,69,71,58,32,0,0,0,78,69,71,58,
    32,78,111,116,32,114,97,105,115,101,100,32,105,110,116,101,114,114,117,112,116,32,52,49,104,32,111,110,32,111,118,101,
    114,102,108,111,119,58,32,45,0,0,0,0,78,69,71,58,32,0,0,0,73,108,108,101,103,97,108,32,98,97,115,101,
    32,97,102,116,101,114,32,76,80,67,0,0,73,108,108,101,103,97,108,32,112,114,111,99,46,110,111,46,32,97,102,116,
    101,114,32,76,80,67,0,0,76,80,67,0,73,78,67,76,44,32,69,88,67,76,0,0,73,78,67,76,0,0,0,0,
    73,108,108,101,103,97,108,32,73,78,67,76,0,0,0,0,69,88,67,76,0,0,0,0,73,108,108,101,103,97,108,32,
    69,88,67,76,0,0,0,0,76,80,87,44,32,83,80,87,0,0,0,0,73,108,108,101,103,97,108,32,76,80,87,32,
    111,114,32,83,80,87,0,0,0,0,0,0,32,77,85,76,32,0,0,0,32,61,32,0,44,32,109,117,115,116,32,98,
    101,32,0,0,32,68,73,86,32,0,0,0,32,61,32,0,44,32,109,117,115,116,32,98,101,32,0,0,32,77,79,68,
    32,0,0,0,32,61,32,0,44,32,109,117,115,116,32,98,101,32,0,0,32,68,73,86,32,0,0,0,32,61,32,0,
    44,32,109,117,115,116,32,98,101,32,0,0,32,77,79,68,32,0,0,0,32,61,32,0,44,32,109,117,115,116,32,98,
    101,32,0,0,32,81,85,79,84,32,0,0,32,61,32,0,44,32,109,117,115,116,32,98,101,32,0,0,32,82,69,77,
    32,0,0,0,32,61,32,0,44,32,109,117,115,116,32,98,101,32,0,0,77,85,76,47,68,73,86,32,112,111,105,110,
    116,32,48,58,32,0,0,0,77,85,76,44,32,68,73,86,44,32,81,85,79,84,0,0,85,110,101,120,112,101,99,116,
    101,100,32,115,111,102,116,32,105,110,116,101,114,114,117,112,116,0,0,0,73,108,108,101,103,97,108,32,116,114,97,112,
    110,111,32,105,110,32,84,32,114,101,103,105,115,116,101,114,0,0,0,0,115,111,102,116,32,84,82,65,80,0,0,0,
    76,111,115,116,32,115,111,102,116,32,105,110,116,101,114,114,117,112,116,32,114,97,105,115,101,100,32,98,121,32,84,82,
    65,80,0,0,67,76,79,67,75,0,0,0,76,111,115,116,32,84,73,77,69,82,32,105,110,116,101,114,114,117,112,116,
    115,0,0,0,116,105,109,101,114,58,32,0,32,32,32,32,32,32,32,32,32,32,32,32,32,32,13,0,73,78,67,76,
    44,32,69,88,67,76,32,116,114,97,112,115,32,52,65,0,67,72,75,44,32,67,72,75,90,0,0,0,67,72,75,90,
    32,117,110,101,120,112,101,99,116,101,100,32,116,114,97,112,32,52,65,104,32,114,97,105,115,101,100,0,67,72,75,32,
    117,110,101,120,112,101,99,116,101,100,32,116,114,97,112,32,52,65,104,32,114,97,105,115,101,100,0,0,67,72,75,90,
    32,116,114,97,112,32,52,65,104,32,110,111,116,32,114,97,105,115,101,100,0,0,0,0,67,72,75,32,32,116,114,97,
    112,32,52,65,104,32,110,111,116,32,114,97,105,115,101,100,0,0,0,0,83,76,69,81,44,32,83,71,69,81,0,0,
    73,108,108,101,103,97,108,32,83,71,69,81,0,0,0,0,73,108,108,101,103,97,108,32,83,76,69,81,0,0,0,0,
    67,79,77,80,32,40,115,108,111,119,41,0,73,108,108,101,103,97,108,32,67,79,77,80,0,0,0,0,1,2,1,2,
    0,0,0,0,77,79,86,69,0,0,0,0,73,108,108,101,103,97,108,32,77,79,86,69,0,0,0,0,73,108,108,101,
    103,97,108,32,77,79,86,69,0,0,0,0,73,108,108,101,103,97,108,32,77,79,86,69,0,0,0,0,71,66,44,32,
    71,66,49,32,111,114,32,67,73,32,101,114,114,111,114,0,67,73,44,32,71,66,44,32,71,66,49,0,73,108,108,101,
    103,97,108,32,70,79,82,49,32,111,114,32,70,79,82,50,0,0,0,0,73,108,108,101,103,97,108,32,70,79,82,50,
    0,0,0,0,70,79,82,49,44,32,70,79,82,50,0,0,69,78,84,67,44,32,88,73,84,0,0,0,73,108,108,101,
    103,97,108,32,69,78,84,67,32,111,114,32,88,73,84,0,61,41,0,0,65,41,0,0,69,41,0,0,73,41,0,0,
    77,41,0,0,81,41,0,0,85,41,0,0,89,41,0,0,93,41,0,0,97,41,0,0,101,41,0,0,105,41,0,0,
    109,41,0,0,113,41,0,0,117,41,0,0,121,41,0,0,125,41,0,0,130,41,0,0,135,41,0,0,140,41,0,0,
    145,41,0,0,150,41,0,0,155,41,0,0,160,41,0,0,165,41,0,0,170,41,0,0,175,41,0,0,180,41,0,0,
    185,41,0,0,190,41,0,0,195,41,0,0,200,41,0,0,205,41,0,0,210,41,0,0,215,41,0,0,220,41,0,0,
    225,41,0,0,230,41,0,0,235,41,0,0,240,41,0,0,245,41,0,0,250,41,0,0,255,41,0,0,4,42,0,0,
    9,42,0,0,14,42,0,0,19,42,0,0,24,42,0,0,29,42,0,0,34,42,0,0,39,42,0,0,44,42,0,0,
    49,42,0,0,54,42,0,0,59,42,0,0,64,42,0,0,69,42,0,0,74,42,0,0,79,42,0,0,84,42,0,0,
    89,42,0,0,94,42,0,0,99,42,0,0,104,42,0,0,109,42,0,0,114,42,0,0,119,42,0,0,124,42,0,0,
    129,42,0,0,134,42,0,0,139,42,0,0,144,42,0,0,149,42,0,0,154,42,0,0,159,42,0,0,164,42,0,0,
    169,42,0,0,174,42,0,0,179,42,0,0,184,42,0,0,189,42,0,0,194,42,0,0,199,42,0,0,204,42,0,0,
    209,42,0,0,214,42,0,0,219,42,0,0,224,42,0,0,229,42,0,0,234,42,0,0,239,42,0,0,244,42,0,0,
    249,42,0,0,254,42,0,0,3,43,0,0,8,43,0,0,13,43,0,0,18,43,0,0,23,43,0,0,28,43,0,0,
    33,43,0,0,38,43,0,0,43,43,0,0,48,43,0,0,53,43,0,0,58,43,0,0,63,43,0,0,68,43,0,0,
    73,43,0,0,78,43,0,0,83,43,0,0,88,43,0,0,93,43,0,0,98,43,0,0,103,43,0,0,108,43,0,0,
    113,43,0,0,118,43,0,0,123,43,0,0,128,43,0,0,133,43,0,0,138,43,0,0,143,43,0,0,148,43,0,0,
    153,43,0,0,158,43,0,0,163,43,0,0,168,43,0,0,173,43,0,0,178,43,0,0,183,43,0,0,188,43,0,0,
    193,43,0,0,198,43,0,0,203,43,0,0,208,43,0,0,213,43,0,0,218,43,0,0,223,43,0,0,228,43,0,0,
    233,43,0,0,238,43,0,0,243,43,0,0,248,43,0,0,253,43,0,0,2,44,0,0,7,44,0,0,12,44,0,0,
    17,44,0,0,22,44,0,0,27,44,0,0,32,44,0,0,37,44,0,0,42,44,0,0,47,44,0,0,52,44,0,0,
    57,44,0,0,62,44,0,0,67,44,0,0,72,44,0,0,77,44,0,0,82,44,0,0,87,44,0,0,92,44,0,0,
    97,44,0,0,102,44,0,0,107,44,0,0,112,44,0,0,117,44,0,0,122,44,0,0,127,44,0,0,132,44,0,0,
    137,44,0,0,142,44,0,0,147,44,0,0,152,44,0,0,157,44,0,0,162,44,0,0,167,44,0,0,172,44,0,0,
    177,44,0,0,182,44,0,0,187,44,0,0,192,44,0,0,197,44,0,0,202,44,0,0,207,44,0,0,212,44,0,0,
    217,44,0,0,222,44,0,0,227,44,0,0,232,44,0,0,237,44,0,0,242,44,0,0,246,44,0,0,250,44,0,0,
    254,44,0,0,2,45,0,0,6,45,0,0,10,45,0,0,14,45,0,0,18,45,0,0,22,45,0,0,26,45,0,0,
    30,45,0,0,34,45,0,0,38,45,0,0,42,45,0,0,46,45,0,0,50,45,0,0,54,45,0,0,58,45,0,0,
    62,45,0,0,66,45,0,0,70,45,0,0,74,45,0,0,78,45,0,0,82,45,0,0,86,45,0,0,90,45,0,0,
    94,45,0,0,98,45,0,0,102,45,0,0,106,45,0,0,110,45,0,0,114,45,0,0,118,45,0,0,122,45,0,0,
    126,45,0,0,130,45,0,0,134,45,0,0,138,45,0,0,142,45,0,0,146,45,0,0,150,45,0,0,154,45,0,0,
    158,45,0,0,162,45,0,0,166,45,0,0,170,45,0,0,174,45,0,0,178,45,0,0,182,45,0,0,186,45,0,0,
    190,45,0,0,194,45,0,0,198,45,0,0,202,45,0,0,206,45,0,0,210,45,0,0,214,45,0,0,218,45,0,0,
    222,45,0,0,226,45,0,0,230,45,0,0,234,45,0,0,67,70,0,0,73,108,108,101,103,97,108,32,67,70,0,0,
    75,82,69,83,84,32,70,73,78,73,83,72,69,68,0,0,134,46,0,0,172,1,0,0,196,1,0,0,220,1,0,0,
    244,1,0,0,12,2,0,0,36,2,0,0,60,2,0,0,84,2,0,0,108,2,0,0,132,2,0,0,156,2,0,0,
    180,2,0,0,204,2,0,0,228,2,0,0,252,2,0,0,20,3,0,0,46,3,0,0,53,3,0,0,174,3,0,0,
    65,7,0,0,231,7,0,0,7,11,0,0,149,12,0,0,27,13,0,0,239,13,0,0,134,13,0,0,179,13,0,0,
    150,14,0,0,54,15,0,0,101,15,0,0,124,15,0,0,145,15,0,0,176,15,0,0,242,15,0,0,190,17,0,0,
    46,16,0,0,157,16,0,0,63,17,0,0,84,17,0,0,105,17,0,0,5,18,0,0,112,18,0,0,123,18,0,0,
    187,18,0,0,28,19,0,0,125,19,0,0,99,19,0,0,228,19,0,0,241,19,0,0,254,19,0,0,24,20,0,0,
    43,20,0,0,50,20,0,0,61,20,0,0,105,20,0,0,152,20,0,0,238,20,0,0,10,21,0,0,19,21,0,0,
    36,21,0,0,43,21,0,0,67,21,0,0,175,21,0,0,225,21,0,0,9,22,0,0,12,23,0,0,50,23,0,0,
    2,24,0,0,14,25,0,0,120,26,0,0,234,27,0,0,135,28,0,0,252,28,0,0,63,29,0,0,108,29,0,0,
    248,29,0,0,116,30,0,0,128,30,0,0,140,30,0,0,224,31,0,0,155,32,0,0,162,32,0,0,233,32,0,0,
    16,33,0,0,43,33,0,0,55,33,0,0,96,33,0,0,118,33,0,0,170,33,0,0,45,34,0,0,55,34,0,0,
    191,34,0,0,198,34,0,0,239,34,0,0,182,35,0,0,146,36,0,0,125,37,0,0,67,38,0,0,219,38,0,0,
    188,38,0,0,136,38,0,0,74,38,0,0,15,39,0,0,6,41,0,0,23,46,0,0,27,46,0,0,188,0,0,0,
    50,0,0,0,187,0,0,0,80,0,0,0,186,0,0,0,16,0,0,0,182,0,0,0,5,0,0,0,181,0,0,0,
    5,0,0,0,180,0,0,0,3,0,0,0);

  begin with Image do begin
    Name := 'krest7'; Path := Name+'.pas';
    Pool := 1108; Procs := 107; Code := Procs;
    Multi := 6; Extra := 159;
    Globals := 206; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run167(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B428, B434, B440, B442, B446, B448, B451;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      428: goto B428;
      434: goto B434;
      440: goto B440;
      442: goto B442;
      446: goto B446;
      448: goto B448;
      451: goto B451;
    else D.Trap('invalid continuation') end;
  B428:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(442); goto B442 end else begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Words[D.Global(9)];
    v2 := D.Reserve(0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(442); goto B442 end else begin D.Step(440); goto B440 end;
  B440:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B442:
    D.Words[D.Global(3)] := 208;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B446:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B448:
    D.Trap('TRAP 70');
    Exit;
  B451:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B452, B458, B464, B466, B470, B472, B475;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      452: goto B452;
      458: goto B458;
      464: goto B464;
      466: goto B466;
      470: goto B470;
      472: goto B472;
      475: goto B475;
    else D.Trap('invalid continuation') end;
  B452:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(466); goto B466 end else begin D.Step(458); goto B458 end;
  B458:
    v1 := D.Words[D.Global(9)];
    v2 := D.Reserve(0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(466); goto B466 end else begin D.Step(464); goto B464 end;
  B464:
    D.ResultWord(2);
    D.ReturnFrame();
    Exit;
  B466:
    D.Words[D.Global(3)] := 208;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B470:
    D.ResultWord(2);
    D.ReturnFrame();
    Exit;
  B472:
    D.Trap('TRAP 70');
    Exit;
  B475:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B476, B482, B488, B490, B494, B496, B499;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      476: goto B476;
      482: goto B482;
      488: goto B488;
      490: goto B490;
      494: goto B494;
      496: goto B496;
      499: goto B499;
    else D.Trap('invalid continuation') end;
  B476:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(490); goto B490 end else begin D.Step(482); goto B482 end;
  B482:
    v1 := D.Words[D.Global(9)];
    v2 := D.Reserve(0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(490); goto B490 end else begin D.Step(488); goto B488 end;
  B488:
    D.ResultWord(3);
    D.ReturnFrame();
    Exit;
  B490:
    D.Words[D.Global(3)] := 208;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B494:
    D.ResultWord(3);
    D.ReturnFrame();
    Exit;
  B496:
    D.Trap('TRAP 70');
    Exit;
  B499:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B500, B506, B512, B514, B518, B520, B523;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      500: goto B500;
      506: goto B506;
      512: goto B512;
      514: goto B514;
      518: goto B518;
      520: goto B520;
      523: goto B523;
    else D.Trap('invalid continuation') end;
  B500:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(514); goto B514 end else begin D.Step(506); goto B506 end;
  B506:
    v1 := D.Words[D.Global(9)];
    v2 := D.Reserve(0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(514); goto B514 end else begin D.Step(512); goto B512 end;
  B512:
    D.ResultWord(4);
    D.ReturnFrame();
    Exit;
  B514:
    D.Words[D.Global(3)] := 208;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B518:
    D.ResultWord(4);
    D.ReturnFrame();
    Exit;
  B520:
    D.Trap('TRAP 70');
    Exit;
  B523:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B524, B530, B536, B538, B542, B544, B547;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      524: goto B524;
      530: goto B530;
      536: goto B536;
      538: goto B538;
      542: goto B542;
      544: goto B544;
      547: goto B547;
    else D.Trap('invalid continuation') end;
  B524:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(538); goto B538 end else begin D.Step(530); goto B530 end;
  B530:
    v1 := D.Words[D.Global(9)];
    v2 := D.Reserve(0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(538); goto B538 end else begin D.Step(536); goto B536 end;
  B536:
    D.ResultWord(5);
    D.ReturnFrame();
    Exit;
  B538:
    D.Words[D.Global(3)] := 208;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B542:
    D.ResultWord(5);
    D.ReturnFrame();
    Exit;
  B544:
    D.Trap('TRAP 70');
    Exit;
  B547:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B548, B554, B560, B562, B566, B568, B571;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      548: goto B548;
      554: goto B554;
      560: goto B560;
      562: goto B562;
      566: goto B566;
      568: goto B568;
      571: goto B571;
    else D.Trap('invalid continuation') end;
  B548:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(562); goto B562 end else begin D.Step(554); goto B554 end;
  B554:
    v1 := D.Words[D.Global(9)];
    v2 := D.Reserve(0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(562); goto B562 end else begin D.Step(560); goto B560 end;
  B560:
    D.ResultWord(6);
    D.ReturnFrame();
    Exit;
  B562:
    D.Words[D.Global(3)] := 208;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B566:
    D.ResultWord(6);
    D.ReturnFrame();
    Exit;
  B568:
    D.Trap('TRAP 70');
    Exit;
  B571:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B572, B578, B584, B586, B590, B592, B595;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      572: goto B572;
      578: goto B578;
      584: goto B584;
      586: goto B586;
      590: goto B590;
      592: goto B592;
      595: goto B595;
    else D.Trap('invalid continuation') end;
  B572:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(586); goto B586 end else begin D.Step(578); goto B578 end;
  B578:
    v1 := D.Words[D.Global(9)];
    v2 := D.Reserve(0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(586); goto B586 end else begin D.Step(584); goto B584 end;
  B584:
    D.ResultWord(7);
    D.ReturnFrame();
    Exit;
  B586:
    D.Words[D.Global(3)] := 208;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B590:
    D.ResultWord(7);
    D.ReturnFrame();
    Exit;
  B592:
    D.Trap('TRAP 70');
    Exit;
  B595:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B596, B602, B608, B610, B614, B616, B619;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      596: goto B596;
      602: goto B602;
      608: goto B608;
      610: goto B610;
      614: goto B614;
      616: goto B616;
      619: goto B619;
    else D.Trap('invalid continuation') end;
  B596:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(610); goto B610 end else begin D.Step(602); goto B602 end;
  B602:
    v1 := D.Words[D.Global(9)];
    v2 := D.Reserve(0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(610); goto B610 end else begin D.Step(608); goto B608 end;
  B608:
    D.ResultWord(8);
    D.ReturnFrame();
    Exit;
  B610:
    D.Words[D.Global(3)] := 208;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B614:
    D.ResultWord(8);
    D.ReturnFrame();
    Exit;
  B616:
    D.Trap('TRAP 70');
    Exit;
  B619:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B620, B626, B632, B634, B638, B640, B643;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      620: goto B620;
      626: goto B626;
      632: goto B632;
      634: goto B634;
      638: goto B638;
      640: goto B640;
      643: goto B643;
    else D.Trap('invalid continuation') end;
  B620:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(634); goto B634 end else begin D.Step(626); goto B626 end;
  B626:
    v1 := D.Words[D.Global(9)];
    v2 := D.Reserve(0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(634); goto B634 end else begin D.Step(632); goto B632 end;
  B632:
    D.ResultWord(9);
    D.ReturnFrame();
    Exit;
  B634:
    D.Words[D.Global(3)] := 208;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B638:
    D.ResultWord(9);
    D.ReturnFrame();
    Exit;
  B640:
    D.Trap('TRAP 70');
    Exit;
  B643:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B644, B650, B656, B658, B662, B664, B667;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      644: goto B644;
      650: goto B650;
      656: goto B656;
      658: goto B658;
      662: goto B662;
      664: goto B664;
      667: goto B667;
    else D.Trap('invalid continuation') end;
  B644:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(658); goto B658 end else begin D.Step(650); goto B650 end;
  B650:
    v1 := D.Words[D.Global(9)];
    v2 := D.Reserve(0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(658); goto B658 end else begin D.Step(656); goto B656 end;
  B656:
    D.ResultWord(10);
    D.ReturnFrame();
    Exit;
  B658:
    D.Words[D.Global(3)] := 208;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B662:
    D.ResultWord(10);
    D.ReturnFrame();
    Exit;
  B664:
    D.Trap('TRAP 70');
    Exit;
  B667:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B668, B674, B680, B682, B686, B688, B691;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      668: goto B668;
      674: goto B674;
      680: goto B680;
      682: goto B682;
      686: goto B686;
      688: goto B688;
      691: goto B691;
    else D.Trap('invalid continuation') end;
  B668:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(682); goto B682 end else begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Words[D.Global(9)];
    v2 := D.Reserve(0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(682); goto B682 end else begin D.Step(680); goto B680 end;
  B680:
    D.ResultWord(11);
    D.ReturnFrame();
    Exit;
  B682:
    D.Words[D.Global(3)] := 208;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B686:
    D.ResultWord(11);
    D.ReturnFrame();
    Exit;
  B688:
    D.Trap('TRAP 70');
    Exit;
  B691:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B692, B698, B704, B706, B710, B712, B715;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      692: goto B692;
      698: goto B698;
      704: goto B704;
      706: goto B706;
      710: goto B710;
      712: goto B712;
      715: goto B715;
    else D.Trap('invalid continuation') end;
  B692:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(706); goto B706 end else begin D.Step(698); goto B698 end;
  B698:
    v1 := D.Words[D.Global(9)];
    v2 := D.Reserve(0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(706); goto B706 end else begin D.Step(704); goto B704 end;
  B704:
    D.ResultWord(12);
    D.ReturnFrame();
    Exit;
  B706:
    D.Words[D.Global(3)] := 208;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B710:
    D.ResultWord(12);
    D.ReturnFrame();
    Exit;
  B712:
    D.Trap('TRAP 70');
    Exit;
  B715:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B716, B722, B728, B730, B734, B736, B739;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      716: goto B716;
      722: goto B722;
      728: goto B728;
      730: goto B730;
      734: goto B734;
      736: goto B736;
      739: goto B739;
    else D.Trap('invalid continuation') end;
  B716:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(730); goto B730 end else begin D.Step(722); goto B722 end;
  B722:
    v1 := D.Words[D.Global(9)];
    v2 := D.Reserve(0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(730); goto B730 end else begin D.Step(728); goto B728 end;
  B728:
    D.ResultWord(13);
    D.ReturnFrame();
    Exit;
  B730:
    D.Words[D.Global(3)] := 208;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B734:
    D.ResultWord(13);
    D.ReturnFrame();
    Exit;
  B736:
    D.Trap('TRAP 70');
    Exit;
  B739:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B740, B746, B752, B754, B758, B760, B763;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      740: goto B740;
      746: goto B746;
      752: goto B752;
      754: goto B754;
      758: goto B758;
      760: goto B760;
      763: goto B763;
    else D.Trap('invalid continuation') end;
  B740:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(754); goto B754 end else begin D.Step(746); goto B746 end;
  B746:
    v1 := D.Words[D.Global(9)];
    v2 := D.Reserve(0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(754); goto B754 end else begin D.Step(752); goto B752 end;
  B752:
    D.ResultWord(14);
    D.ReturnFrame();
    Exit;
  B754:
    D.Words[D.Global(3)] := 208;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B758:
    D.ResultWord(14);
    D.ReturnFrame();
    Exit;
  B760:
    D.Trap('TRAP 70');
    Exit;
  B763:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B764, B770, B776, B778, B782, B784, B787;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      764: goto B764;
      770: goto B770;
      776: goto B776;
      778: goto B778;
      782: goto B782;
      784: goto B784;
      787: goto B787;
    else D.Trap('invalid continuation') end;
  B764:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(778); goto B778 end else begin D.Step(770); goto B770 end;
  B770:
    v1 := D.Words[D.Global(9)];
    v2 := D.Reserve(0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(778); goto B778 end else begin D.Step(776); goto B776 end;
  B776:
    D.ResultWord(15);
    D.ReturnFrame();
    Exit;
  B778:
    D.Words[D.Global(3)] := 208;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B782:
    D.ResultWord(15);
    D.ReturnFrame();
    Exit;
  B784:
    D.Trap('TRAP 70');
    Exit;
  B787:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B788, B794, B800, B803, B807, B810, B813;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      788: goto B788;
      794: goto B794;
      800: goto B800;
      803: goto B803;
      807: goto B807;
      810: goto B810;
      813: goto B813;
    else D.Trap('invalid continuation') end;
  B788:
    v1 := D.Words[D.Global(8)];
    v2 := D.Check(D.Frame^+0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(803); goto B803 end else begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Words[D.Global(9)];
    v2 := D.Reserve(0);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(803); goto B803 end else begin D.Step(800); goto B800 end;
  B800:
    D.ResultWord(16);
    D.ReturnFrame();
    Exit;
  B803:
    D.Words[D.Global(3)] := 208;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B807:
    D.ResultWord(16);
    D.ReturnFrame();
    Exit;
  B810:
    D.Trap('TRAP 70');
    Exit;
  B813:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B814;
  begin
    case PC of
      814: goto B814;
    else D.Trap('invalid continuation') end;
  B814:
    D.Words[D.Global(2)] := 256;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B821, B842, B849, B852, B857, B866, B869, B874, B881, B885, B890, B893, B898, B912, B915, B920, B932, B936, B941;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      821: goto B821;
      842: goto B842;
      849: goto B849;
      852: goto B852;
      857: goto B857;
      866: goto B866;
      869: goto B869;
      874: goto B874;
      881: goto B881;
      885: goto B885;
      890: goto B890;
      893: goto B893;
      898: goto B898;
      912: goto B912;
      915: goto B915;
      920: goto B920;
      932: goto B932;
      936: goto B936;
      941: goto B941;
    else D.Trap('invalid continuation') end;
  B821:
    D.Reserve(3);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(256);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Global(0)+2;
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v4 <> 257);
    if v5=0 then begin D.Step(849); goto B849 end else begin D.Step(842); goto B842 end;
  B842:
    D.Words[D.Global(3)] := 65793;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B849:
    D.Words[D.Check(D.Frame^+4)] := 255;
    begin D.Step(852); goto B852 end;
  B852:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(866); goto B866 end else begin D.Step(857); goto B857 end;
  B857:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v2);
    v3 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(852); if D.Mask^ and 2<>0 then Exit; goto B852 end;
  B866:
    D.Words[D.Check(D.Frame^+4)] := 255;
    begin D.Step(869); goto B869 end;
  B869:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(890); goto B890 end else begin D.Step(874); goto B874 end;
  B874:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(885); goto B885 end else begin D.Step(881); goto B881 end;
  B881:
    D.Words[D.Global(3)] := 64;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B885:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(869); if D.Mask^ and 2<>0 then Exit; goto B869 end;
  B890:
    D.Words[D.Check(D.Frame^+4)] := 255;
    begin D.Step(893); goto B893 end;
  B893:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(912); goto B912 end else begin D.Step(898); goto B898 end;
  B898:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (31);
    v4 := LongInt(RolDWord(Cardinal(v2),v3 and 31));
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v5)],1);
    begin D.Step(893); if D.Mask^ and 2<>0 then Exit; goto B893 end;
  B912:
    D.Words[D.Check(D.Frame^+4)] := 255;
    begin D.Step(915); goto B915 end;
  B915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(941); goto B941 end else begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (31);
    v6 := LongInt(RolDWord(Cardinal(v4),v5 and 31));
    v7 := Ord(v3 <> v6);
    if v7=0 then begin D.Step(936); goto B936 end else begin D.Step(932); goto B932 end;
  B932:
    D.Words[D.Global(3)] := 65;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B936:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(915); if D.Mask^ and 2<>0 then Exit; goto B915 end;
  B941:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B942, B954, B961, B985, B989, B996, B1003, B1010, B1017, B1024, B1031, B1038, B1045, B1052, B1059, B1066, B1073, B1080, B1087, B1094, B1101, B1108, B1115, B1122, B1129, B1136, B1143, B1150, B1157, B1164, B1171, B1178, B1185, B1192, B1197, B1204, B1208, B1215, B1222, B1229, B1236, B1243, B1250, B1257, B1264, B1271, B1278, B1285, B1292, B1299, B1306, B1313, B1320, B1327, B1334, B1341, B1348, B1355, B1362, B1369, B1376, B1383, B1390, B1397, B1404, B1411, B1416, B1423, B1427, B1434, B1441, B1448, B1455, B1462, B1469, B1476, B1483, B1490, B1497, B1504, B1511, B1518, B1525, B1532, B1539, B1546, B1553, B1560, B1567, B1574, B1581, B1588, B1595, B1602, B1609, B1616;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      942: goto B942;
      954: goto B954;
      961: goto B961;
      985: goto B985;
      989: goto B989;
      996: goto B996;
      1003: goto B1003;
      1010: goto B1010;
      1017: goto B1017;
      1024: goto B1024;
      1031: goto B1031;
      1038: goto B1038;
      1045: goto B1045;
      1052: goto B1052;
      1059: goto B1059;
      1066: goto B1066;
      1073: goto B1073;
      1080: goto B1080;
      1087: goto B1087;
      1094: goto B1094;
      1101: goto B1101;
      1108: goto B1108;
      1115: goto B1115;
      1122: goto B1122;
      1129: goto B1129;
      1136: goto B1136;
      1143: goto B1143;
      1150: goto B1150;
      1157: goto B1157;
      1164: goto B1164;
      1171: goto B1171;
      1178: goto B1178;
      1185: goto B1185;
      1192: goto B1192;
      1197: goto B1197;
      1204: goto B1204;
      1208: goto B1208;
      1215: goto B1215;
      1222: goto B1222;
      1229: goto B1229;
      1236: goto B1236;
      1243: goto B1243;
      1250: goto B1250;
      1257: goto B1257;
      1264: goto B1264;
      1271: goto B1271;
      1278: goto B1278;
      1285: goto B1285;
      1292: goto B1292;
      1299: goto B1299;
      1306: goto B1306;
      1313: goto B1313;
      1320: goto B1320;
      1327: goto B1327;
      1334: goto B1334;
      1341: goto B1341;
      1348: goto B1348;
      1355: goto B1355;
      1362: goto B1362;
      1369: goto B1369;
      1376: goto B1376;
      1383: goto B1383;
      1390: goto B1390;
      1397: goto B1397;
      1404: goto B1404;
      1411: goto B1411;
      1416: goto B1416;
      1423: goto B1423;
      1427: goto B1427;
      1434: goto B1434;
      1441: goto B1441;
      1448: goto B1448;
      1455: goto B1455;
      1462: goto B1462;
      1469: goto B1469;
      1476: goto B1476;
      1483: goto B1483;
      1490: goto B1490;
      1497: goto B1497;
      1504: goto B1504;
      1511: goto B1511;
      1518: goto B1518;
      1525: goto B1525;
      1532: goto B1532;
      1539: goto B1539;
      1546: goto B1546;
      1553: goto B1553;
      1560: goto B1560;
      1567: goto B1567;
      1574: goto B1574;
      1581: goto B1581;
      1588: goto B1588;
      1595: goto B1595;
      1602: goto B1602;
      1609: goto B1609;
      1616: goto B1616;
    else D.Trap('invalid continuation') end;
  B942:
    D.Reserve(4);
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 258);
    if v3=0 then begin D.Step(961); goto B961 end else begin D.Step(954); goto B954 end;
  B954:
    D.Words[D.Global(3)] := 66049;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B961:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 1431655765;
    D.Words[D.Check(D.Frame^+6)] := -1431655766;
    v1 := LongInt(-(Int64(1)));
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 or (v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(989); goto B989 end else begin D.Step(985); goto B985 end;
  B985:
    D.Words[D.Global(3)] := 168;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B989:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1003); goto B1003 end else begin D.Step(996); goto B996 end;
  B996:
    D.Words[D.Global(3)] := 5592488;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1003:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1017); goto B1017 end else begin D.Step(1010); goto B1010 end;
  B1010:
    D.Words[D.Global(3)] := 11184808;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1017:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1031); goto B1031 end else begin D.Step(1024); goto B1024 end;
  B1024:
    D.Words[D.Global(3)] := 16777128;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1045); goto B1045 end else begin D.Step(1038); goto B1038 end;
  B1038:
    D.Words[D.Global(3)] := 1426085288;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1045:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 or (v1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1059); goto B1059 end else begin D.Step(1052); goto B1052 end;
  B1052:
    D.Words[D.Global(3)] := 1431655848;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1059:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1073); goto B1073 end else begin D.Step(1066); goto B1066 end;
  B1066:
    D.Words[D.Global(3)] := 1437269928;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1073:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1087); goto B1087 end else begin D.Step(1080); goto B1080 end;
  B1080:
    D.Words[D.Global(3)] := 1442840488;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1087:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1101); goto B1101 end else begin D.Step(1094); goto B1094 end;
  B1094:
    D.Words[D.Global(3)] := -1442796888;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1101:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1115); goto B1115 end else begin D.Step(1108); goto B1108 end;
  B1108:
    D.Words[D.Global(3)] := -1437204568;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1115:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 or (v1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1129); goto B1129 end else begin D.Step(1122); goto B1122 end;
  B1122:
    D.Words[D.Global(3)] := -1431655768;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1129:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1143); goto B1143 end else begin D.Step(1136); goto B1136 end;
  B1136:
    D.Words[D.Global(3)] := -1426063448;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1143:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1157); goto B1157 end else begin D.Step(1150); goto B1150 end;
  B1150:
    D.Words[D.Global(3)] := -16711768;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1157:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1171); goto B1171 end else begin D.Step(1164); goto B1164 end;
  B1164:
    D.Words[D.Global(3)] := -11141208;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1171:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1185); goto B1185 end else begin D.Step(1178); goto B1178 end;
  B1178:
    D.Words[D.Global(3)] := -5570648;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 or (v1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1192); goto B1192 end;
  B1192:
    v1 := LongInt(-(Int64(88)));
    D.Words[D.Global(3)] := v1;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (v1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1208); goto B1208 end else begin D.Step(1204); goto B1204 end;
  B1204:
    D.Words[D.Global(3)] := 169;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1208:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 and (v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1222); goto B1222 end else begin D.Step(1215); goto B1215 end;
  B1215:
    D.Words[D.Global(3)] := 5570729;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and (v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1236); goto B1236 end else begin D.Step(1229); goto B1229 end;
  B1229:
    D.Words[D.Global(3)] := 11141289;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v1 and (v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1250); goto B1250 end else begin D.Step(1243); goto B1243 end;
  B1243:
    D.Words[D.Global(3)] := 16711849;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1250:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v1 and (v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1264); goto B1264 end else begin D.Step(1257); goto B1257 end;
  B1257:
    D.Words[D.Global(3)] := 1426063529;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1264:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (v1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1278); goto B1278 end else begin D.Step(1271); goto B1271 end;
  B1271:
    D.Words[D.Global(3)] := 1431655849;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1278:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and (v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1292); goto B1292 end else begin D.Step(1285); goto B1285 end;
  B1285:
    D.Words[D.Global(3)] := 1437204649;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1292:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v1 and (v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1306); goto B1306 end else begin D.Step(1299); goto B1299 end;
  B1299:
    D.Words[D.Global(3)] := 1442796969;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v1 and (v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1320); goto B1320 end else begin D.Step(1313); goto B1313 end;
  B1313:
    D.Words[D.Global(3)] := -1442840407;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1320:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 and (v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1334); goto B1334 end else begin D.Step(1327); goto B1327 end;
  B1327:
    D.Words[D.Global(3)] := -1437269847;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1334:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (v1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1348); goto B1348 end else begin D.Step(1341); goto B1341 end;
  B1341:
    D.Words[D.Global(3)] := -1431655767;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1348:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v1 and (v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1362); goto B1362 end else begin D.Step(1355); goto B1355 end;
  B1355:
    D.Words[D.Global(3)] := -1426085207;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1362:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v1 and (v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1376); goto B1376 end else begin D.Step(1369); goto B1369 end;
  B1369:
    D.Words[D.Global(3)] := -16777047;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1376:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 and (v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1390); goto B1390 end else begin D.Step(1383); goto B1383 end;
  B1383:
    D.Words[D.Global(3)] := -11184727;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1390:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and (v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1404); goto B1404 end else begin D.Step(1397); goto B1397 end;
  B1397:
    D.Words[D.Global(3)] := -5592407;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1404:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (v1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1416); goto B1416 end else begin D.Step(1411); goto B1411 end;
  B1411:
    v1 := LongInt(-(Int64(87)));
    D.Words[D.Global(3)] := v1;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 xor (v1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1427); goto B1427 end else begin D.Step(1423); goto B1423 end;
  B1423:
    D.Words[D.Global(3)] := 170;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 xor (v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1434); goto B1434 end;
  B1434:
    D.Words[D.Global(3)] := 5592490;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 xor (v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1455); goto B1455 end else begin D.Step(1448); goto B1448 end;
  B1448:
    D.Words[D.Global(3)] := 11184810;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v1 xor (v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1469); goto B1469 end else begin D.Step(1462); goto B1462 end;
  B1462:
    D.Words[D.Global(3)] := 16777130;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1469:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v1 xor (v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1483); goto B1483 end else begin D.Step(1476); goto B1476 end;
  B1476:
    D.Words[D.Global(3)] := 1426085290;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1483:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 xor (v1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1497); goto B1497 end else begin D.Step(1490); goto B1490 end;
  B1490:
    D.Words[D.Global(3)] := 1431634090;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1497:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 xor (v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1511); goto B1511 end else begin D.Step(1504); goto B1504 end;
  B1504:
    D.Words[D.Global(3)] := 1437269930;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v1 xor (v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1525); goto B1525 end else begin D.Step(1518); goto B1518 end;
  B1518:
    D.Words[D.Global(3)] := 1442818730;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v1 xor (v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1539); goto B1539 end else begin D.Step(1532); goto B1532 end;
  B1532:
    D.Words[D.Global(3)] := -1442796886;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1539:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 xor (v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1553); goto B1553 end else begin D.Step(1546); goto B1546 end;
  B1546:
    D.Words[D.Global(3)] := -1437204566;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1553:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 xor (v1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1560); goto B1560 end;
  B1560:
    D.Words[D.Global(3)] := -1431699286;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1567:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v1 xor (v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1581); goto B1581 end else begin D.Step(1574); goto B1574 end;
  B1574:
    D.Words[D.Global(3)] := -1426106966;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1581:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v1 xor (v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1595); goto B1595 end else begin D.Step(1588); goto B1588 end;
  B1588:
    D.Words[D.Global(3)] := -16711766;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1595:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 xor (v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1609); goto B1609 end else begin D.Step(1602); goto B1602 end;
  B1602:
    D.Words[D.Global(3)] := -11162966;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1609:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 xor (v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin PC := 1623; Exit end else begin D.Step(1616); goto B1616 end;
  B1616:
    D.Words[D.Global(3)] := -5614166;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  end;
  procedure Routine19_1;
  label B1623, B1630, B1636, B1643, B1647, B1654, B1661, B1668, B1675, B1682, B1689, B1696, B1703, B1710, B1717, B1724, B1731, B1738, B1745, B1752, B1759, B1766, B1773, B1780, B1787, B1794, B1801, B1808, B1815, B1822, B1829, B1836, B1843, B1850, B1856;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1623: goto B1623;
      1630: goto B1630;
      1636: goto B1636;
      1643: goto B1643;
      1647: goto B1647;
      1654: goto B1654;
      1661: goto B1661;
      1668: goto B1668;
      1675: goto B1675;
      1682: goto B1682;
      1689: goto B1689;
      1696: goto B1696;
      1703: goto B1703;
      1710: goto B1710;
      1717: goto B1717;
      1724: goto B1724;
      1731: goto B1731;
      1738: goto B1738;
      1745: goto B1745;
      1752: goto B1752;
      1759: goto B1759;
      1766: goto B1766;
      1773: goto B1773;
      1780: goto B1780;
      1787: goto B1787;
      1794: goto B1794;
      1801: goto B1801;
      1808: goto B1808;
      1815: goto B1815;
      1822: goto B1822;
      1829: goto B1829;
      1836: goto B1836;
      1843: goto B1843;
      1850: goto B1850;
      1856: goto B1856;
    else D.Trap('invalid continuation') end;
  B1623:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 xor (v1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1636); goto B1636 end else begin D.Step(1630); goto B1630 end;
  B1630:
    v1 := LongInt(-(Int64(65366)));
    D.Words[D.Global(3)] := v1;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1636:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (v1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1647); goto B1647 end else begin D.Step(1643); goto B1643 end;
  B1643:
    D.Words[D.Global(3)] := 171;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1647:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 and not (v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1661); goto B1661 end else begin D.Step(1654); goto B1654 end;
  B1654:
    D.Words[D.Global(3)] := 5570731;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and not (v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1675); goto B1675 end else begin D.Step(1668); goto B1668 end;
  B1668:
    D.Words[D.Global(3)] := 11141291;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1675:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v1 and not (v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1689); goto B1689 end else begin D.Step(1682); goto B1682 end;
  B1682:
    D.Words[D.Global(3)] := 16711851;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1689:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v1 and not (v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1703); goto B1703 end else begin D.Step(1696); goto B1696 end;
  B1696:
    D.Words[D.Global(3)] := 1426085291;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1703:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and not (v1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1717); goto B1717 end else begin D.Step(1710); goto B1710 end;
  B1710:
    D.Words[D.Global(3)] := 1431634091;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1717:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and not (v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1731); goto B1731 end else begin D.Step(1724); goto B1724 end;
  B1724:
    D.Words[D.Global(3)] := 1437226411;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1731:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v1 and not (v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1745); goto B1745 end else begin D.Step(1738); goto B1738 end;
  B1738:
    D.Words[D.Global(3)] := 1442775211;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1745:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v1 and not (v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1759); goto B1759 end else begin D.Step(1752); goto B1752 end;
  B1752:
    D.Words[D.Global(3)] := -1442796885;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1759:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 and not (v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1773); goto B1773 end else begin D.Step(1766); goto B1766 end;
  B1766:
    D.Words[D.Global(3)] := -1437226325;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1773:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and not (v1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1787); goto B1787 end else begin D.Step(1780); goto B1780 end;
  B1780:
    D.Words[D.Global(3)] := -1431699285;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1787:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v1 and not (v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1801); goto B1801 end else begin D.Step(1794); goto B1794 end;
  B1794:
    D.Words[D.Global(3)] := -1426128725;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1801:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v1 and not (v2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1815); goto B1815 end else begin D.Step(1808); goto B1808 end;
  B1808:
    D.Words[D.Global(3)] := -16711765;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1815:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 and not (v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1829); goto B1829 end else begin D.Step(1822); goto B1822 end;
  B1822:
    D.Words[D.Global(3)] := -11162965;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1829:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and not (v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1843); goto B1843 end else begin D.Step(1836); goto B1836 end;
  B1836:
    D.Words[D.Global(3)] := -5614165;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1843:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and not (v1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1856); goto B1856 end else begin D.Step(1850); goto B1850 end;
  B1850:
    v1 := LongInt(-(Int64(65365)));
    D.Words[D.Global(3)] := v1;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1856:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1857, B1869, B1876, B1879, B1895, B1913, B1918, B1935, B1939, B1945, B1949, B1955, B1959, B1967, B1972, B1980, B1985, B1991, B1995, B2002, B2006, B2014, B2022;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1857: goto B1857;
      1869: goto B1869;
      1876: goto B1876;
      1879: goto B1879;
      1895: goto B1895;
      1913: goto B1913;
      1918: goto B1918;
      1935: goto B1935;
      1939: goto B1939;
      1945: goto B1945;
      1949: goto B1949;
      1955: goto B1955;
      1959: goto B1959;
      1967: goto B1967;
      1972: goto B1972;
      1980: goto B1980;
      1985: goto B1985;
      1991: goto B1991;
      1995: goto B1995;
      2002: goto B2002;
      2006: goto B2006;
      2014: goto B2014;
      2022: goto B2022;
    else D.Trap('invalid continuation') end;
  B1857:
    D.Reserve(8);
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 259);
    if v3=0 then begin D.Step(1876); goto B1876 end else begin D.Step(1869); goto B1869 end;
  B1869:
    D.Words[D.Global(3)] := 66305;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1876:
    D.Words[D.Check(D.Frame^+4)] := 31;
    begin D.Step(1879); goto B1879 end;
  B1879:
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 1;
    v1 := LongInt(-(Int64(2)));
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 32;
    begin D.Step(1895); goto B1895 end;
  B1895:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(RolDWord(Cardinal(v1),v2 and 31));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(RolDWord(Cardinal(v7),v8 and 31));
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := Ord(v10 > 31);
    if v11=0 then begin D.Step(1918); goto B1918 end else begin D.Step(1913); goto B1913 end;
  B1913:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (32));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1918); goto B1918 end;
  B1918:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(RorDWord(Cardinal(v1),v2 and 31));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(RorDWord(Cardinal(v7),v8 and 31));
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := Ord(v10 < 0);
    if v11=0 then begin D.Step(1939); goto B1939 end else begin D.Step(1935); goto B1935 end;
  B1935:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1)+32);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1939); goto B1939 end;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(1949); goto B1949 end else begin D.Step(1945); goto B1945 end;
  B1945:
    D.Words[D.Global(3)] := 142;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1949:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(1959); goto B1959 end else begin D.Step(1955); goto B1955 end;
  B1955:
    D.Words[D.Global(3)] := 143;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1959:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := v1 xor (v2);
    v4 := LongInt(-(Int64(1)));
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1972); goto B1972 end else begin D.Step(1967); goto B1967 end;
  B1967:
    D.Words[D.Global(3)] := 4494;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1972:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := v1 xor (v2);
    v4 := LongInt(-(Int64(1)));
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1985); goto B1985 end else begin D.Step(1980); goto B1980 end;
  B1980:
    D.Words[D.Global(3)] := 4495;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1985:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1995); goto B1995 end else begin D.Step(1991); goto B1991 end;
  B1991:
    D.Words[D.Global(3)] := 172;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B1995:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if Cardinal(v1)>31 then D.Trap('set element');
    v2 := LongInt(Cardinal(1) shl v1);
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2006); goto B2006 end else begin D.Step(2002); goto B2002 end;
  B2002:
    D.Words[D.Global(3)] := 173;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2006:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1895); if D.Mask^ and 2<>0 then Exit; goto B1895 end else begin D.Step(2014); goto B2014 end;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1879); if D.Mask^ and 2<>0 then Exit; goto B1879 end else begin D.Step(2022); goto B2022 end;
  B2022:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2023, B2040, B2047, B2052, B2056, B2069, B2238, B2244, B2250, B2267, B2278, B2283, B2296, B2301, B2314, B2319, B2332, B2337, B2350, B2355, B2368, B2373, B2386, B2391, B2404, B2409, B2422, B2427, B2440, B2445, B2455, B2459, B2469, B2473, B2483, B2487, B2497, B2501, B2511, B2515, B2525, B2529, B2539, B2543, B2553, B2557, B2567, B2571, B2573, B2581, B2585, B2595, B2599, B2609, B2613, B2623, B2627, B2637, B2641, B2651, B2655, B2665, B2669, B2682, B2687, B2697, B2702, B2712, B2717, B2727, B2732, B2742, B2747, B2757, B2762, B2772, B2777, B2787, B2792, B2802, B2807, B2817, B2822;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75: LongInt;
  begin
    case PC of
      2023: goto B2023;
      2040: goto B2040;
      2047: goto B2047;
      2052: goto B2052;
      2056: goto B2056;
      2069: goto B2069;
      2238: goto B2238;
      2244: goto B2244;
      2250: goto B2250;
      2267: goto B2267;
      2278: goto B2278;
      2283: goto B2283;
      2296: goto B2296;
      2301: goto B2301;
      2314: goto B2314;
      2319: goto B2319;
      2332: goto B2332;
      2337: goto B2337;
      2350: goto B2350;
      2355: goto B2355;
      2368: goto B2368;
      2373: goto B2373;
      2386: goto B2386;
      2391: goto B2391;
      2404: goto B2404;
      2409: goto B2409;
      2422: goto B2422;
      2427: goto B2427;
      2440: goto B2440;
      2445: goto B2445;
      2455: goto B2455;
      2459: goto B2459;
      2469: goto B2469;
      2473: goto B2473;
      2483: goto B2483;
      2487: goto B2487;
      2497: goto B2497;
      2501: goto B2501;
      2511: goto B2511;
      2515: goto B2515;
      2525: goto B2525;
      2529: goto B2529;
      2539: goto B2539;
      2543: goto B2543;
      2553: goto B2553;
      2557: goto B2557;
      2567: goto B2567;
      2571: goto B2571;
      2573: goto B2573;
      2581: goto B2581;
      2585: goto B2585;
      2595: goto B2595;
      2599: goto B2599;
      2609: goto B2609;
      2613: goto B2613;
      2623: goto B2623;
      2627: goto B2627;
      2637: goto B2637;
      2641: goto B2641;
      2651: goto B2651;
      2655: goto B2655;
      2665: goto B2665;
      2669: goto B2669;
      2682: goto B2682;
      2687: goto B2687;
      2697: goto B2697;
      2702: goto B2702;
      2712: goto B2712;
      2717: goto B2717;
      2727: goto B2727;
      2732: goto B2732;
      2742: goto B2742;
      2747: goto B2747;
      2757: goto B2757;
      2762: goto B2762;
      2772: goto B2772;
      2777: goto B2777;
      2787: goto B2787;
      2792: goto B2792;
      2802: goto B2802;
      2807: goto B2807;
      2817: goto B2817;
      2822: goto B2822;
    else D.Trap('invalid continuation') end;
  B2023:
    D.Reserve(5);
    v1 := D.Reserve(256);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Global(0)+2;
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v3 <> 260);
    if v4=0 then begin D.Step(2047); goto B2047 end else begin D.Step(2040); goto B2040 end;
  B2040:
    D.Words[D.Global(3)] := 66561;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2047:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.ResultWord(v1);
    begin D.Step(2052); goto B2052 end;
  B2052:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+0)] := v1;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(1);
    begin D.Step(2056); goto B2056 end;
  B2056:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(RolDWord(Cardinal(v2),v1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(RolDWord(Cardinal(v6),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v10);
    begin D.Step(2069); goto B2069 end;
  B2069:
    v1 := D.Argument();
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(RolDWord(Cardinal(v5),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(RolDWord(Cardinal(v9),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(RolDWord(Cardinal(v13),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v15)+6)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := LongInt(RolDWord(Cardinal(v17),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v19)+7)] := v20;
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := LongInt(RolDWord(Cardinal(v21),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v22;
    v23 := D.Words[D.Check(D.Frame^+8)];
    v24 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v23)+8)] := v24;
    v25 := D.Words[D.Check(D.Frame^+6)];
    v26 := LongInt(RolDWord(Cardinal(v25),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v26;
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v27)+9)] := v28;
    v29 := D.Words[D.Check(D.Frame^+6)];
    v30 := LongInt(RolDWord(Cardinal(v29),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v30;
    v31 := D.Words[D.Check(D.Frame^+8)];
    v32 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v31)+10)] := v32;
    v33 := D.Words[D.Check(D.Frame^+6)];
    v34 := LongInt(RolDWord(Cardinal(v33),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v34;
    v35 := D.Words[D.Check(D.Frame^+8)];
    v36 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v35)+11)] := v36;
    v37 := D.Words[D.Check(D.Frame^+6)];
    v38 := LongInt(RolDWord(Cardinal(v37),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v38;
    v39 := D.Words[D.Check(D.Frame^+8)];
    v40 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v39)+12)] := v40;
    v41 := D.Words[D.Check(D.Frame^+6)];
    v42 := LongInt(RolDWord(Cardinal(v41),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v42;
    v43 := D.Words[D.Check(D.Frame^+8)];
    v44 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v43)+13)] := v44;
    v45 := D.Words[D.Check(D.Frame^+6)];
    v46 := LongInt(RolDWord(Cardinal(v45),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v46;
    v47 := D.Words[D.Check(D.Frame^+8)];
    v48 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v47)+14)] := v48;
    v49 := D.Words[D.Check(D.Frame^+6)];
    v50 := LongInt(RolDWord(Cardinal(v49),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v50;
    v51 := D.Words[D.Check(D.Frame^+8)];
    v52 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v51)+15)] := v52;
    v53 := D.Words[D.Check(D.Frame^+6)];
    v54 := LongInt(RolDWord(Cardinal(v53),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v54;
    v55 := D.Words[D.Check(D.Frame^+8)];
    v56 := LongInt(Int64(v55)+16);
    D.Words[D.Check(Int64(v56)+0)] := 16;
    v57 := D.Words[D.Check(D.Frame^+8)];
    v58 := LongInt(Int64(v57)+16);
    D.Words[D.Check(Int64(v58)+16)] := 32;
    v59 := D.Words[D.Check(D.Frame^+8)];
    v60 := LongInt(Int64(v59)+16);
    D.Words[D.Check(Int64(v60)+48)] := 64;
    v61 := D.Words[D.Check(D.Frame^+8)];
    v62 := LongInt(Int64(v61)+16);
    D.Words[D.Check(Int64(v62)+112)] := 128;
    v63 := D.Words[D.Check(D.Frame^+8)];
    v64 := LongInt(Int64(v63)+16);
    D.Words[D.Check(Int64(v64)+224)] := 240;
    v65 := D.Words[D.Check(D.Frame^+8)];
    v66 := LongInt(Int64(v65)+16);
    D.Words[D.Check(Int64(v66)+225)] := 241;
    v67 := D.Words[D.Check(D.Frame^+8)];
    v68 := LongInt(Int64(v67)+16);
    D.Words[D.Check(Int64(v68)+226)] := 242;
    v69 := D.Words[D.Check(D.Frame^+8)];
    v70 := LongInt(Int64(v69)+16);
    D.Words[D.Check(Int64(v70)+228)] := 244;
    v71 := D.Words[D.Check(D.Frame^+8)];
    v72 := LongInt(Int64(v71)+16);
    D.Words[D.Check(Int64(v72)+232)] := 248;
    v73 := D.Words[D.Check(D.Frame^+8)];
    v74 := LongInt(Int64(v73)+16);
    D.Words[D.Check(Int64(v74)+239)] := 255;
    v75 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v75;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(2238); goto B2238 end;
  B2238:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(2250); goto B2250 end else begin D.Step(2244); goto B2244 end;
  B2244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(112) + (v1));
    D.Words[D.Global(3)] := v2;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2250:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(RolDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 = 16);
    if v6=0 then begin D.Step(2238); if D.Mask^ and 2<>0 then Exit; goto B2238 end else begin D.Step(2267); goto B2267 end;
  B2267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 16);
    if v4=0 then begin D.Step(2283); goto B2283 end else begin D.Step(2278); goto B2278 end;
  B2278:
    D.Words[D.Global(3)] := 4147;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1)+16);
    v3 := LongInt(Int64(v2)+16);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 32);
    if v5=0 then begin D.Step(2301); goto B2301 end else begin D.Step(2296); goto B2296 end;
  B2296:
    D.Words[D.Global(3)] := 8243;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2301:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1)+16);
    v3 := LongInt(Int64(v2)+48);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 64);
    if v5=0 then begin D.Step(2319); goto B2319 end else begin D.Step(2314); goto B2314 end;
  B2314:
    D.Words[D.Global(3)] := 16435;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2319:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1)+16);
    v3 := LongInt(Int64(v2)+112);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 128);
    if v5=0 then begin D.Step(2337); goto B2337 end else begin D.Step(2332); goto B2332 end;
  B2332:
    D.Words[D.Global(3)] := 32819;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1)+16);
    v3 := LongInt(Int64(v2)+224);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 240);
    if v5=0 then begin D.Step(2355); goto B2355 end else begin D.Step(2350); goto B2350 end;
  B2350:
    D.Words[D.Global(3)] := 61491;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1)+16);
    v3 := LongInt(Int64(v2)+225);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 241);
    if v5=0 then begin D.Step(2373); goto B2373 end else begin D.Step(2368); goto B2368 end;
  B2368:
    D.Words[D.Global(3)] := 61747;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1)+16);
    v3 := LongInt(Int64(v2)+226);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 242);
    if v5=0 then begin D.Step(2391); goto B2391 end else begin D.Step(2386); goto B2386 end;
  B2386:
    D.Words[D.Global(3)] := 62003;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2391:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1)+16);
    v3 := LongInt(Int64(v2)+228);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 244);
    if v5=0 then begin D.Step(2409); goto B2409 end else begin D.Step(2404); goto B2404 end;
  B2404:
    D.Words[D.Global(3)] := 62515;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1)+16);
    v3 := LongInt(Int64(v2)+232);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 248);
    if v5=0 then begin D.Step(2427); goto B2427 end else begin D.Step(2422); goto B2422 end;
  B2422:
    D.Words[D.Global(3)] := 63539;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1)+16);
    v3 := LongInt(Int64(v2)+239);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 255);
    if v5=0 then begin D.Step(2445); goto B2445 end else begin D.Step(2440); goto B2440 end;
  B2440:
    D.Words[D.Global(3)] := 65331;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2445:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(2459); goto B2459 end else begin D.Step(2455); goto B2455 end;
  B2455:
    D.Words[D.Global(3)] := 96;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2459:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2473); goto B2473 end else begin D.Step(2469); goto B2469 end;
  B2469:
    D.Words[D.Global(3)] := 97;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2473:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2487); goto B2487 end else begin D.Step(2483); goto B2483 end;
  B2483:
    D.Words[D.Global(3)] := 98;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2487:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2501); goto B2501 end else begin D.Step(2497); goto B2497 end;
  B2497:
    D.Words[D.Global(3)] := 99;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2501:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2515); goto B2515 end else begin D.Step(2511); goto B2511 end;
  B2511:
    D.Words[D.Global(3)] := 100;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2515:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2529); goto B2529 end else begin D.Step(2525); goto B2525 end;
  B2525:
    D.Words[D.Global(3)] := 101;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2529:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2543); goto B2543 end else begin D.Step(2539); goto B2539 end;
  B2539:
    D.Words[D.Global(3)] := 102;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2543:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2557); goto B2557 end else begin D.Step(2553); goto B2553 end;
  B2553:
    D.Words[D.Global(3)] := 103;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2557:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2571); goto B2571 end else begin D.Step(2567); goto B2567 end;
  B2567:
    D.Words[D.Global(3)] := 104;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2571:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    begin D.Step(2573); goto B2573 end;
  B2573:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(RolDWord(Cardinal(v2),v1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(2585); goto B2585 end else begin D.Step(2581); goto B2581 end;
  B2581:
    D.Words[D.Global(3)] := 105;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2585:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2599); goto B2599 end else begin D.Step(2595); goto B2595 end;
  B2595:
    D.Words[D.Global(3)] := 106;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2599:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2613); goto B2613 end else begin D.Step(2609); goto B2609 end;
  B2609:
    D.Words[D.Global(3)] := 107;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2613:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2627); goto B2627 end else begin D.Step(2623); goto B2623 end;
  B2623:
    D.Words[D.Global(3)] := 108;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2627:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2641); goto B2641 end else begin D.Step(2637); goto B2637 end;
  B2637:
    D.Words[D.Global(3)] := 109;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2641:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2655); goto B2655 end else begin D.Step(2651); goto B2651 end;
  B2651:
    D.Words[D.Global(3)] := 110;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2655:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2669); goto B2669 end else begin D.Step(2665); goto B2665 end;
  B2665:
    D.Words[D.Global(3)] := 111;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2669:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3)+16);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 <> 16);
    if v6=0 then begin D.Step(2687); goto B2687 end else begin D.Step(2682); goto B2682 end;
  B2682:
    D.Words[D.Global(3)] := 4131;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2687:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1)+16);
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(2702); goto B2702 end else begin D.Step(2697); goto B2697 end;
  B2697:
    D.Words[D.Global(3)] := 8227;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2702:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1)+16);
    v3 := D.Words[D.Check(Int64(v2)+48)];
    v4 := Ord(v3 <> 64);
    if v4=0 then begin D.Step(2717); goto B2717 end else begin D.Step(2712); goto B2712 end;
  B2712:
    D.Words[D.Global(3)] := 16419;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2717:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1)+16);
    v3 := D.Words[D.Check(Int64(v2)+112)];
    v4 := Ord(v3 <> 128);
    if v4=0 then begin D.Step(2732); goto B2732 end else begin D.Step(2727); goto B2727 end;
  B2727:
    D.Words[D.Global(3)] := 32803;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2732:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1)+16);
    v3 := D.Words[D.Check(Int64(v2)+224)];
    v4 := Ord(v3 <> 240);
    if v4=0 then begin D.Step(2747); goto B2747 end else begin D.Step(2742); goto B2742 end;
  B2742:
    D.Words[D.Global(3)] := 61475;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2747:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1)+16);
    v3 := D.Words[D.Check(Int64(v2)+225)];
    v4 := Ord(v3 <> 241);
    if v4=0 then begin D.Step(2762); goto B2762 end else begin D.Step(2757); goto B2757 end;
  B2757:
    D.Words[D.Global(3)] := 61731;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2762:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1)+16);
    v3 := D.Words[D.Check(Int64(v2)+226)];
    v4 := Ord(v3 <> 242);
    if v4=0 then begin D.Step(2777); goto B2777 end else begin D.Step(2772); goto B2772 end;
  B2772:
    D.Words[D.Global(3)] := 61987;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2777:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1)+16);
    v3 := D.Words[D.Check(Int64(v2)+228)];
    v4 := Ord(v3 <> 244);
    if v4=0 then begin D.Step(2792); goto B2792 end else begin D.Step(2787); goto B2787 end;
  B2787:
    D.Words[D.Global(3)] := 62499;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2792:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1)+16);
    v3 := D.Words[D.Check(Int64(v2)+232)];
    v4 := Ord(v3 <> 248);
    if v4=0 then begin D.Step(2807); goto B2807 end else begin D.Step(2802); goto B2802 end;
  B2802:
    D.Words[D.Global(3)] := 63523;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2807:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1)+16);
    v3 := D.Words[D.Check(Int64(v2)+239)];
    v4 := Ord(v3 <> 255);
    if v4=0 then begin D.Step(2822); goto B2822 end else begin D.Step(2817); goto B2817 end;
  B2817:
    D.Words[D.Global(3)] := 65315;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2822:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2823, B2835, B2842, B2860, B2863, B2865, B2872, B2896, B2903, B2905, B2912, B2936, B2943, B2945, B2952, B2968, B2972, B2974, B2981, B3005, B3012, B3014, B3021, B3045, B3052, B3054, B3061, B3064, B3068, B3082, B3098, B3104, B3106, B3114, B3133, B3136, B3138, B3146, B3163, B3169, B3171, B3179, B3199, B3202, B3204, B3212, B3220;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2823: goto B2823;
      2835: goto B2835;
      2842: goto B2842;
      2860: goto B2860;
      2863: goto B2863;
      2865: goto B2865;
      2872: goto B2872;
      2896: goto B2896;
      2903: goto B2903;
      2905: goto B2905;
      2912: goto B2912;
      2936: goto B2936;
      2943: goto B2943;
      2945: goto B2945;
      2952: goto B2952;
      2968: goto B2968;
      2972: goto B2972;
      2974: goto B2974;
      2981: goto B2981;
      3005: goto B3005;
      3012: goto B3012;
      3014: goto B3014;
      3021: goto B3021;
      3045: goto B3045;
      3052: goto B3052;
      3054: goto B3054;
      3061: goto B3061;
      3064: goto B3064;
      3068: goto B3068;
      3082: goto B3082;
      3098: goto B3098;
      3104: goto B3104;
      3106: goto B3106;
      3114: goto B3114;
      3133: goto B3133;
      3136: goto B3136;
      3138: goto B3138;
      3146: goto B3146;
      3163: goto B3163;
      3169: goto B3169;
      3171: goto B3171;
      3179: goto B3179;
      3199: goto B3199;
      3202: goto B3202;
      3204: goto B3204;
      3212: goto B3212;
      3220: goto B3220;
    else D.Trap('invalid continuation') end;
  B2823:
    D.Reserve(5);
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 261);
    if v3=0 then begin D.Step(2842); goto B2842 end else begin D.Step(2835); goto B2835 end;
  B2835:
    D.Words[D.Global(3)] := 66817;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2842:
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 <> v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2863); goto B2863 end end else begin D.Step(2860); goto B2860 end;
  B2860:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 1);
    D.ResultWord(v2);
    begin D.Step(2863); goto B2863 end;
  B2863:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2872); goto B2872 end else begin D.Step(2865); goto B2865 end;
  B2865:
    D.Words[D.Global(3)] := 286331364;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2872:
    D.Words[D.Check(D.Frame^+4)] := -1431655766;
    D.Words[D.Check(D.Frame^+5)] := -1431655766;
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 <> v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2903); goto B2903 end end else begin D.Step(2896); goto B2896 end;
  B2896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> -1431655765);
    D.ResultWord(v2);
    begin D.Step(2903); goto B2903 end;
  B2903:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2912); goto B2912 end else begin D.Step(2905); goto B2905 end;
  B2905:
    D.Words[D.Global(3)] := -1431655708;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2912:
    D.Words[D.Check(D.Frame^+4)] := 1431655765;
    D.Words[D.Check(D.Frame^+5)] := 1431655765;
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 <> v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2943); goto B2943 end end else begin D.Step(2936); goto B2936 end;
  B2936:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 1431655766);
    D.ResultWord(v2);
    begin D.Step(2943); goto B2943 end;
  B2943:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2952); goto B2952 end else begin D.Step(2945); goto B2945 end;
  B2945:
    D.Words[D.Global(3)] := 1431655908;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2952:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 <> v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2972); goto B2972 end end else begin D.Step(2968); goto B2968 end;
  B2968:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(-(Int64(1)));
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(2972); goto B2972 end;
  B2972:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2981); goto B2981 end else begin D.Step(2974); goto B2974 end;
  B2974:
    D.Words[D.Global(3)] := 286331365;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B2981:
    D.Words[D.Check(D.Frame^+4)] := -1431655766;
    D.Words[D.Check(D.Frame^+5)] := -1431655766;
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 <> v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(3012); goto B3012 end end else begin D.Step(3005); goto B3005 end;
  B3005:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> -1431655767);
    D.ResultWord(v2);
    begin D.Step(3012); goto B3012 end;
  B3012:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3021); goto B3021 end else begin D.Step(3014); goto B3014 end;
  B3014:
    D.Words[D.Global(3)] := -1431655707;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3021:
    D.Words[D.Check(D.Frame^+4)] := 1431655765;
    D.Words[D.Check(D.Frame^+5)] := 1431655765;
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 <> v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(3052); goto B3052 end end else begin D.Step(3045); goto B3045 end;
  B3045:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 1431655764);
    D.ResultWord(v2);
    begin D.Step(3052); goto B3052 end;
  B3052:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3061); goto B3061 end else begin D.Step(3054); goto B3054 end;
  B3054:
    D.Words[D.Global(3)] := 1431655909;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3061:
    D.Words[D.Check(D.Frame^+6)] := 29;
    begin D.Step(3064); goto B3064 end;
  B3064:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3068); goto B3068 end;
  B3068:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    v4 := v1 or (v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(3068); if D.Mask^ and 2<>0 then Exit; goto B3068 end else begin D.Step(3082); goto B3082 end;
  B3082:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 <> v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(3104); goto B3104 end end else begin D.Step(3098); goto B3098 end;
  B3098:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := Ord(v1 <> v4);
    D.ResultWord(v5);
    begin D.Step(3104); goto B3104 end;
  B3104:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3114); goto B3114 end else begin D.Step(3106); goto B3106 end;
  B3106:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    v3 := LongInt(Int64(228) + (v2));
    D.Words[D.Global(3)] := v3;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3114:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 <> v8);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(3136); goto B3136 end end else begin D.Step(3133); goto B3133 end;
  B3133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(3136); goto B3136 end;
  B3136:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3146); goto B3146 end else begin D.Step(3138); goto B3138 end;
  B3138:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    v3 := LongInt(Int64(229) + (v2));
    D.Words[D.Global(3)] := v3;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3146:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Check(D.Frame^+4);
    v3 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 <> v8);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(3169); goto B3169 end end else begin D.Step(3163); goto B3163 end;
  B3163:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := Ord(v1 <> v4);
    D.ResultWord(v5);
    begin D.Step(3169); goto B3169 end;
  B3169:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3179); goto B3179 end else begin D.Step(3171); goto B3171 end;
  B3171:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    v3 := LongInt(Int64(228) + (v2));
    D.Words[D.Global(3)] := v3;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3179:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Check(D.Frame^+4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := Ord(v9 <> v10);
    if v11<>0 then begin D.ResultWord(1); begin D.Step(3202); goto B3202 end end else begin D.Step(3199); goto B3199 end;
  B3199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(3202); goto B3202 end;
  B3202:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3212); goto B3212 end else begin D.Step(3204); goto B3204 end;
  B3204:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    v3 := LongInt(Int64(231) + (v2));
    D.Words[D.Global(3)] := v3;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3212:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3064); if D.Mask^ and 2<>0 then Exit; goto B3064 end else begin D.Step(3220); goto B3220 end;
  B3220:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B3221, B3233, B3240, B3250, B3254, B3263, B3268, B3277, B3282, B3293, B3300, B3311, B3318, B3329, B3336, B3347, B3354;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3221: goto B3221;
      3233: goto B3233;
      3240: goto B3240;
      3250: goto B3250;
      3254: goto B3254;
      3263: goto B3263;
      3268: goto B3268;
      3277: goto B3277;
      3282: goto B3282;
      3293: goto B3293;
      3300: goto B3300;
      3311: goto B3311;
      3318: goto B3318;
      3329: goto B3329;
      3336: goto B3336;
      3347: goto B3347;
      3354: goto B3354;
    else D.Trap('invalid continuation') end;
  B3221:
    D.Reserve(1);
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 262);
    if v3=0 then begin D.Step(3240); goto B3240 end else begin D.Step(3233); goto B3233 end;
  B3233:
    D.Words[D.Global(3)] := 67073;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3240:
    v1 := D.Words[D.Global(1)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3254); goto B3254 end else begin D.Step(3250); goto B3250 end;
  B3250:
    D.Words[D.Global(3)] := 194;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3254:
    v1 := D.Pool()+170;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2)+170);
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(3268); goto B3268 end else begin D.Step(3263); goto B3263 end;
  B3263:
    D.Words[D.Global(3)] := 43714;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3268:
    v1 := D.Pool()+255;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2)+255);
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(3282); goto B3282 end else begin D.Step(3277); goto B3277 end;
  B3277:
    D.Words[D.Global(3)] := 65474;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3282:
    v1 := D.Pool()+21760;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (21760));
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(3300); goto B3300 end else begin D.Step(3293); goto B3293 end;
  B3293:
    D.Words[D.Global(3)] := 5570754;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3300:
    v1 := D.Pool()+65280;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (65280));
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(3318); goto B3318 end else begin D.Step(3311); goto B3311 end;
  B3311:
    D.Words[D.Global(3)] := 16711874;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3318:
    v1 := D.Pool()+43690;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (43690));
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(3336); goto B3336 end else begin D.Step(3329); goto B3329 end;
  B3329:
    D.Words[D.Global(3)] := 11184834;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3336:
    v1 := D.Pool()+65535;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (65535));
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(3354); goto B3354 end else begin D.Step(3347); goto B3347 end;
  B3347:
    D.Words[D.Global(3)] := 16777154;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3354:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B3355, B3388, B3391;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      3355: goto B3355;
      3388: goto B3388;
      3391: goto B3391;
    else D.Trap('invalid continuation') end;
  B3355:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(1015824) + (v3));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(524288) + (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := v7 and (65535);
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := v9 and (3);
    if v10=0 then begin D.Step(3391); goto B3391 end else begin D.Step(3388); goto B3388 end;
  B3388:
    D.Trap('TRAP 72');
    Exit;
  B3391:
    v1 := D.Words[D.Global(172)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Global(170)] := v4;
    D.Words[D.Global(171)] := v4;
    v5 := D.Words[D.Global(170)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v6) + (12));
    D.Words[D.Global(174)] := v7;
    v8 := D.Words[D.Global(170)];
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    D.Words[D.Global(173)] := v9;
    D.Words[D.Global(160)] := 1;
    D.Words[D.Global(161)] := 1;
    D.Words[D.Global(162)] := 1;
    D.Words[D.Global(163)] := 1;
    v10 := D.Words[D.Global(171)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := LongInt(RorDWord(Cardinal(v11),16 and 31));
    v13 := v12 and (65535);
    D.Words[D.Global(164)] := v13;
    v14 := D.Words[D.Global(171)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := LongInt(RorDWord(Cardinal(v15),16 and 31));
    v17 := v16 and (65535);
    D.Words[D.Global(166)] := v17;
    v18 := D.Words[D.Global(171)];
    v19 := D.Words[D.Check(Int64(v18)+5)];
    v20 := v19 and (65535);
    D.Words[D.Global(168)] := v20;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3462, B3471, B3476, B3481, B3487, B3489;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3462: goto B3462;
      3471: goto B3471;
      3476: goto B3476;
      3481: goto B3481;
      3487: goto B3487;
      3489: goto B3489;
    else D.Trap('invalid continuation') end;
  B3462:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Global(166)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3476); goto B3476 end else begin D.Step(3471); goto B3471 end;
  B3471:
    v1 := D.Words[D.Global(168)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3481); goto B3481 end;
  B3476:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(3481); goto B3481 end;
  B3481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(169)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3489); goto B3489 end else begin D.Step(3487); goto B3487 end;
  B3487:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3489:
    v1 := D.Words[D.Global(172)];
    v2 := D.Words[D.Global(164)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(13);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.Words[D.Global(164)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v7)+11)] := 10;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3507, B3516, B3521, B3526, B3532, B3534, B3544, B3552, B3558;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3507: goto B3507;
      3516: goto B3516;
      3521: goto B3521;
      3526: goto B3526;
      3532: goto B3532;
      3534: goto B3534;
      3544: goto B3544;
      3552: goto B3552;
      3558: goto B3558;
    else D.Trap('invalid continuation') end;
  B3507:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Global(166)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3521); goto B3521 end else begin D.Step(3516); goto B3516 end;
  B3516:
    v1 := D.Words[D.Global(168)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3526); goto B3526 end;
  B3521:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(3526); goto B3526 end;
  B3526:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(169)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3534); goto B3534 end else begin D.Step(3532); goto B3532 end;
  B3532:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3534:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 <= 127);
    D.Words[D.Global(163)] := v3;
    if v3=0 then begin D.Step(3552); goto B3552 end else begin D.Step(3544); goto B3544 end;
  B3544:
    v1 := D.Words[D.Global(172)];
    v2 := D.Words[D.Global(164)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(15);
    begin D.Step(3558); goto B3558 end;
  B3552:
    v1 := D.Words[D.Global(172)];
    v2 := D.Words[D.Global(164)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(14);
    begin D.Step(3558); goto B3558 end;
  B3558:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Global(164)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+10)] := v4;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3567, B3578, B3582, B3600, B3601, B3604, B3607, B3611, B3615, B3619, B3626, B3631, B3636, B3643, B3647, B3653, B3655, B3657, B3659, B3663, B3672, B3674, B3677, B3682, B3703, B3711, B3715;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3567: goto B3567;
      3578: goto B3578;
      3582: goto B3582;
      3600: goto B3600;
      3601: goto B3601;
      3604: goto B3604;
      3607: goto B3607;
      3611: goto B3611;
      3615: goto B3615;
      3619: goto B3619;
      3626: goto B3626;
      3631: goto B3631;
      3636: goto B3636;
      3643: goto B3643;
      3647: goto B3647;
      3653: goto B3653;
      3655: goto B3655;
      3657: goto B3657;
      3659: goto B3659;
      3663: goto B3663;
      3672: goto B3672;
      3674: goto B3674;
      3677: goto B3677;
      3682: goto B3682;
      3703: goto B3703;
      3711: goto B3711;
      3715: goto B3715;
    else D.Trap('invalid continuation') end;
  B3567:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Global(174)];
    D.ResultWord(v5);
    begin D.Step(3578); goto B3578 end;
  B3578:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(3578); if D.Mask^ and 2<>0 then Exit; goto B3578 end else begin D.Step(3582); goto B3582 end;
  B3582:
    v1 := D.Argument();
    v2 := D.Words[D.Global(171)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(167)];
    v5 := v3 and (v4);
    D.Words[D.Global(169)] := v5;
    v6 := D.Words[D.Global(170)];
    D.Bytes[D.ByteIndex(v6,12)] := Byte(1);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Words[D.Check(D.Frame^+12)] := v9;
    begin D.Step(3600); goto B3600 end;
  B3600:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    begin D.Step(3601); goto B3601 end;
  B3601:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(3604); goto B3604 end;
  B3604:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3703); goto B3703 end else begin D.Step(3607); goto B3607 end;
  B3607:
    v1 := D.Words[D.Global(161)];
    if v1=0 then begin D.Step(3619); goto B3619 end else begin D.Step(3611); goto B3611 end;
  B3611:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3619); goto B3619 end else begin D.Step(3615); goto B3615 end;
  B3615:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(3703); goto B3703 end;
  B3619:
    v1 := D.Words[D.Global(164)];
    v2 := D.Words[D.Global(166)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3631); goto B3631 end else begin D.Step(3626); goto B3626 end;
  B3626:
    v1 := D.Words[D.Global(168)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(3636); goto B3636 end;
  B3631:
    v1 := D.Words[D.Global(164)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(3636); goto B3636 end;
  B3636:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(169)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3703); goto B3703 end else begin D.Step(3643); goto B3643 end;
  B3643:
    v1 := D.Words[D.Global(160)];
    if v1=0 then begin D.Step(3659); goto B3659 end else begin D.Step(3647); goto B3647 end;
  B3647:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(3659); goto B3659 end else begin D.Step(3653); goto B3653 end;
  B3653:
    PC := 3655;
    D.Enter(26,D.Frame^);
    Exit;
  B3655:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3682); goto B3682 end else begin D.Step(3657); goto B3657 end;
  B3657:
    begin D.Step(3703); goto B3703 end;
  B3659:
    v1 := D.Words[D.Global(162)];
    if v1=0 then begin D.Step(3682); goto B3682 end else begin D.Step(3663); goto B3663 end;
  B3663:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 127);
    v3 := D.Words[D.Global(163)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3677); goto B3677 end else begin D.Step(3672); goto B3672 end;
  B3672:
    PC := 3674;
    D.Enter(27,D.Frame^);
    Exit;
  B3674:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3703); goto B3703 end else begin D.Step(3677); goto B3677 end;
  B3677:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := v1 and (127);
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(3682); goto B3682 end;
  B3682:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Global(172)];
    v7 := D.Words[D.Global(164)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(164)] := v9;
    begin D.Step(3600); if D.Mask^ and 2<>0 then Exit; goto B3600 end;
  B3703:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(174)];
    D.ResultWord(v5);
    begin D.Step(3711); goto B3711 end;
  B3711:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(3711); if D.Mask^ and 2<>0 then Exit; goto B3711 end else begin D.Step(3715); goto B3715 end;
  B3715:
    v1 := D.Argument();
    v2 := D.Words[D.Global(171)];
    v3 := D.Words[D.Global(171)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Global(165)];
    v6 := v4 and not (v5);
    v7 := D.Words[D.Global(164)];
    v8 := LongInt(RolDWord(Cardinal(v7),16 and 31));
    v9 := v6 or (v8);
    v10 := v9 or (1);
    D.Words[D.Check(Int64(v2)+3)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3734, B3750, B3757, B3764, B3766, B3770, B3775, B3793, B3798, B3815, B3820, B3824, B3831, B3838, B3840, B3844, B3849, B3857, B3858, B3865, B3872, B3874, B3878, B3883, B3887, B3891;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3734: goto B3734;
      3750: goto B3750;
      3757: goto B3757;
      3764: goto B3764;
      3766: goto B3766;
      3770: goto B3770;
      3775: goto B3775;
      3793: goto B3793;
      3798: goto B3798;
      3815: goto B3815;
      3820: goto B3820;
      3824: goto B3824;
      3831: goto B3831;
      3838: goto B3838;
      3840: goto B3840;
      3844: goto B3844;
      3849: goto B3849;
      3857: goto B3857;
      3858: goto B3858;
      3865: goto B3865;
      3872: goto B3872;
      3874: goto B3874;
      3878: goto B3878;
      3883: goto B3883;
      3887: goto B3887;
      3891: goto B3891;
    else D.Trap('invalid continuation') end;
  B3734:
    D.Reserve(2);
    D.Words[D.Global(2)] := 37009;
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := 10000;
    begin D.Step(3750); goto B3750 end;
  B3750:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3764); goto B3764 end end else begin D.Step(3757); goto B3757 end;
  B3757:
    v1 := D.Ports[Word(32698)];
    v2 := 128 and (v1);
    D.ResultWord(v2);
    begin D.Step(3764); goto B3764 end;
  B3764:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3750); if D.Mask^ and 2<>0 then Exit; goto B3750 end else begin D.Step(3766); goto B3766 end;
  B3766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3775); goto B3775 end else begin D.Step(3770); goto B3770 end;
  B3770:
    D.Words[D.Global(3)] := 400;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3775:
    D.WritePort(32698,64);
    v1 := D.Ports[Word(32698)];
    v2 := 64 and (v1);
    v3 := Ord(v2 <> 64);
    if v3=0 then begin D.Step(3798); goto B3798 end else begin D.Step(3793); goto B3793 end;
  B3793:
    D.Words[D.Global(3)] := 401;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3798:
    D.WritePort(32698,0);
    v1 := D.Ports[Word(32698)];
    v2 := 64 and (v1);
    v3 := Ord(v2 = 64);
    if v3=0 then begin D.Step(3820); goto B3820 end else begin D.Step(3815); goto B3815 end;
  B3815:
    D.Words[D.Global(3)] := 657;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3820:
    D.Words[D.Check(D.Frame^+4)] := 10000;
    begin D.Step(3824); goto B3824 end;
  B3824:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3838); goto B3838 end end else begin D.Step(3831); goto B3831 end;
  B3831:
    v1 := D.Ports[Word(32698)];
    v2 := 128 and (v1);
    D.ResultWord(v2);
    begin D.Step(3838); goto B3838 end;
  B3838:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3824); if D.Mask^ and 2<>0 then Exit; goto B3824 end else begin D.Step(3840); goto B3840 end;
  B3840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3849); goto B3849 end else begin D.Step(3844); goto B3844 end;
  B3844:
    D.Words[D.Global(3)] := 656;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3849:
    D.WritePort(32699,13);
    D.ResultWord(10000);
    begin D.Step(3857); goto B3857 end;
  B3857:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3858); goto B3858 end;
  B3858:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3872); goto B3872 end end else begin D.Step(3865); goto B3865 end;
  B3865:
    v1 := D.Ports[Word(32698)];
    v2 := 128 and (v1);
    D.ResultWord(v2);
    begin D.Step(3872); goto B3872 end;
  B3872:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3858); if D.Mask^ and 2<>0 then Exit; goto B3858 end else begin D.Step(3874); goto B3874 end;
  B3874:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3883); goto B3883 end else begin D.Step(3878); goto B3878 end;
  B3878:
    D.Words[D.Global(3)] := 913;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3883:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(3891); goto B3891 end else begin D.Step(3887); goto B3887 end;
  B3887:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3891:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B3894, B3901, B3910, B3919, B3922, B3924, B3927, B3935;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3894: goto B3894;
      3901: goto B3901;
      3910: goto B3910;
      3919: goto B3919;
      3922: goto B3922;
      3924: goto B3924;
      3927: goto B3927;
      3935: goto B3935;
    else D.Trap('invalid continuation') end;
  B3894:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 32);
    if v3=0 then begin D.Step(3927); goto B3927 end else begin D.Step(3901); goto B3901 end;
  B3901:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 127);
    v3 := D.Words[D.Global(175)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3927); goto B3927 end else begin D.Step(3910); goto B3910 end;
  B3910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 127);
    D.Words[D.Global(175)] := v2;
    if v2=0 then begin D.Step(3924); goto B3924 end else begin D.Step(3919); goto B3919 end;
  B3919:
    D.ResultWord(15);
    PC := 3922;
    D.Enter(29,D.Frame^);
    Exit;
  B3922:
    begin D.Step(3927); goto B3927 end;
  B3924:
    D.ResultWord(14);
    PC := 3927;
    D.Enter(29,D.Frame^);
    Exit;
  B3927:
    v1 := D.Ports[Word(32698)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    if v2=0 then begin D.Step(3927); if D.Mask^ and 2<>0 then Exit; goto B3927 end else begin D.Step(3935); goto B3935 end;
  B3935:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.WritePort(32699,v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3941, B3951, B3959, B3963;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3941: goto B3941;
      3951: goto B3951;
      3959: goto B3959;
      3963: goto B3963;
    else D.Trap('invalid continuation') end;
  B3941:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(3951); goto B3951 end;
  B3951:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3959;
    D.Enter(25,D.Frame^);
    Exit;
  B3959:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3951); if D.Mask^ and 2<>0 then Exit; goto B3951 end else begin D.Step(3963); goto B3963 end;
  B3963:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3964, B3970, B3984;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3964: goto B3964;
      3970: goto B3970;
      3984: goto B3984;
    else D.Trap('invalid continuation') end;
  B3964:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 15;
    begin D.Step(3970); goto B3970 end;
  B3970:
    v1 := D.Words[D.Global(186)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(3970); if D.Mask^ and 2<>0 then Exit; goto B3970 end else begin D.Step(3984); goto B3984 end;
  B3984:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3985;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3985: goto B3985;
    else D.Trap('invalid continuation') end;
  B3985:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(180)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Global(180)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Bytes[D.ByteIndex(v6,1)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Global(180)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(Int64(v8)+2)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B4016, B4031, B4081;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      4016: goto B4016;
      4031: goto B4031;
      4081: goto B4081;
    else D.Trap('invalid continuation') end;
  B4016:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(180)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(4081); goto B4081 end else begin D.Step(4031); goto B4031 end;
  B4031:
    v1 := D.Words[D.Global(182)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(188)];
    v4 := D.Words[D.Global(178)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Global(181)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v7) * (v9));
    v11 := LongInt(Int64(v2) + (v10));
    v12 := D.Words[D.Global(187)];
    v13 := D.Words[D.Global(179)];
    v14 := D.Words[D.Check(Int64(v12)+(v13))];
    v15 := D.Words[D.Global(180)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := D.Words[D.Global(180)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v18) * (127));
    v20 := LongInt(Cardinal(v19) shl (3 and 31));
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := LongInt(Cardinal(v21) shl (3 and 31));
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Global(180)];
    v25 := D.Words[D.Check(Int64(v24)+0)];
    D.ResultWord(2);
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(v23);
    D.ResultWord(v25);
    D.Graphics(2);
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := LongInt(Int64(v26) + (1));
    D.Words[D.Check(D.Frame^+4)] := v27;
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := Ord(v27 > v28);
    if v29=0 then begin D.Step(4031); if D.Mask^ and 2<>0 then Exit; goto B4031 end else begin D.Step(4081); goto B4081 end;
  B4081:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B4082, B4091, B4095, B4101, B4104, B4109, B4113, B4119, B4122, B4128, B4134, B4135;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4082: goto B4082;
      4091: goto B4091;
      4095: goto B4095;
      4101: goto B4101;
      4104: goto B4104;
      4109: goto B4109;
      4113: goto B4113;
      4119: goto B4119;
      4122: goto B4122;
      4128: goto B4128;
      4134: goto B4134;
      4135: goto B4135;
    else D.Trap('invalid continuation') end;
  B4082:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(4095); goto B4095 end else begin D.Step(4091); goto B4091 end;
  B4091:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(4104); goto B4104 end;
  B4095:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 50);
    if v2=0 then begin D.Step(4104); goto B4104 end else begin D.Step(4101); goto B4101 end;
  B4101:
    D.Words[D.Check(D.Frame^+5)] := 49;
    begin D.Step(4104); goto B4104 end;
  B4104:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4113); goto B4113 end else begin D.Step(4109); goto B4109 end;
  B4109:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(4122); goto B4122 end;
  B4113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 80);
    if v2=0 then begin D.Step(4122); goto B4122 end else begin D.Step(4119); goto B4119 end;
  B4119:
    D.Words[D.Check(D.Frame^+4)] := 79;
    begin D.Step(4122); goto B4122 end;
  B4122:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(178)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4135); goto B4135 end else begin D.Step(4128); goto B4128 end;
  B4128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(179)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4135); goto B4135 end else begin D.Step(4134); goto B4134 end;
  B4134:
    D.ReturnFrame();
    Exit;
  B4135:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(178)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(179)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B4142, B4153, B4157, B4165, B4170;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55: LongInt;
  begin
    case PC of
      4142: goto B4142;
      4153: goto B4153;
      4157: goto B4157;
      4165: goto B4165;
      4170: goto B4170;
    else D.Trap('invalid continuation') end;
  B4142:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(178)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(4157); goto B4157 end else begin D.Step(4153); goto B4153 end;
  B4153:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(4170); goto B4170 end;
  B4157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(50) - (v2));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(4170); goto B4170 end else begin D.Step(4165); goto B4165 end;
  B4165:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(50) - (v1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(4170); goto B4170 end;
  B4170:
    v1 := D.Words[D.Global(188)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(50) - (v4));
    v6 := D.Words[D.Global(180)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v5) * (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Global(181)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Global(181)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := LongInt(Int64(v13) * (v14));
    v16 := LongInt(Int64(v12) + (v15));
    D.Words[D.Check(D.Frame^+11)] := v16;
    v17 := D.Words[D.Global(181)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Global(180)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := LongInt(Int64(v22) * (v23));
    v25 := LongInt(Int64(v20) + (v24));
    v26 := LongInt(Int64(v19) * (v25));
    v27 := LongInt(Int64(v18) + (v26));
    D.Words[D.Check(D.Frame^+12)] := v27;
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := LongInt(Int64(50) - (v28));
    v30 := D.Words[D.Check(D.Frame^+4)];
    v31 := LongInt(Int64(v29) - (v30));
    v32 := D.Words[D.Global(180)];
    v33 := D.Words[D.Check(Int64(v32)+1)];
    v34 := LongInt(Int64(v31) * (v33));
    v35 := D.Words[D.Check(D.Frame^+9)];
    v36 := LongInt(Int64(v34) * (v35));
    D.Words[D.Check(D.Frame^+10)] := v36;
    v37 := D.Words[D.Check(D.Frame^+11)];
    v38 := D.Words[D.Check(D.Frame^+12)];
    v39 := D.Words[D.Check(D.Frame^+10)];
    D.ForwardWords(v37,v38,v39);
    v40 := D.Check(D.Frame^+11);
    v41 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v40)],v41);
    v42 := D.Words[D.Check(D.Frame^+11)];
    v43 := D.Words[D.Global(186)];
    v44 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v42,v43,v44);
    v45 := D.Words[D.Check(D.Frame^+11)];
    v46 := D.Words[D.Check(D.Frame^+9)];
    v47 := LongInt(Int64(v45) + (v46));
    D.Words[D.Check(D.Frame^+12)] := v47;
    v48 := D.Words[D.Check(D.Frame^+11)];
    v49 := D.Words[D.Check(D.Frame^+9)];
    v50 := D.Words[D.Check(D.Frame^+4)];
    v51 := D.Words[D.Global(180)];
    v52 := D.Words[D.Check(Int64(v51)+1)];
    v53 := LongInt(Int64(v50) * (v52));
    v54 := LongInt(Int64(v53) - (1));
    v55 := LongInt(Int64(v49) * (v54));
    D.ForwardWords(v47,v48,v55);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B4253, B4264, B4268, B4276, B4281, B4358, B4362, B4369, B4379, B4396, B4414;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44: LongInt;
  begin
    case PC of
      4253: goto B4253;
      4264: goto B4264;
      4268: goto B4268;
      4276: goto B4276;
      4281: goto B4281;
      4358: goto B4358;
      4362: goto B4362;
      4369: goto B4369;
      4379: goto B4379;
      4396: goto B4396;
      4414: goto B4414;
    else D.Trap('invalid continuation') end;
  B4253:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(178)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(4268); goto B4268 end else begin D.Step(4264); goto B4264 end;
  B4264:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(4281); goto B4281 end;
  B4268:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(50) - (v2));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(4281); goto B4281 end else begin D.Step(4276); goto B4276 end;
  B4276:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(50) - (v1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(4281); goto B4281 end;
  B4281:
    v1 := D.Words[D.Global(181)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Global(188)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(50) - (v6));
    v8 := D.Words[D.Global(180)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) * (v9));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Global(181)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Global(180)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v15) - (1));
    v17 := D.Words[D.Global(188)];
    v18 := D.Words[D.Check(Int64(v17)+49)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := LongInt(Int64(v13) * (v19));
    v21 := LongInt(Int64(v12) + (v20));
    D.Words[D.Check(D.Frame^+11)] := v21;
    v22 := D.Words[D.Global(181)];
    v23 := D.Words[D.Check(Int64(v22)+3)];
    v24 := D.Words[D.Check(D.Frame^+9)];
    v25 := D.Words[D.Global(180)];
    v26 := D.Words[D.Check(Int64(v25)+1)];
    v27 := LongInt(Int64(v26) - (1));
    v28 := D.Words[D.Global(188)];
    v29 := D.Words[D.Check(D.Frame^+4)];
    v30 := LongInt(Int64(49) - (v29));
    v31 := D.Words[D.Check(Int64(v28)+(v30))];
    v32 := LongInt(Int64(v27) + (v31));
    v33 := LongInt(Int64(v24) * (v32));
    v34 := LongInt(Int64(v23) + (v33));
    D.Words[D.Check(D.Frame^+12)] := v34;
    v35 := D.Words[D.Global(180)];
    v36 := D.Words[D.Check(Int64(v35)+1)];
    v37 := D.Words[D.Check(D.Frame^+5)];
    v38 := D.Words[D.Check(D.Frame^+4)];
    v39 := LongInt(Int64(v37) + (v38));
    v40 := LongInt(Int64(50) - (v39));
    v41 := LongInt(Int64(v36) * (v40));
    v42 := LongInt(Int64(v41) - (1));
    D.Words[D.Check(D.Frame^+10)] := v42;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v43 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+13)] := v43;
    v44 := Ord(v43 >= 0);
    if v44=0 then begin D.Step(4379); goto B4379 end else begin D.Step(4358); goto B4358 end;
  B4358:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(4362); goto B4362 end;
  B4362:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+12);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    begin D.Step(4369); goto B4369 end;
  B4369:
    v1 := D.Argument();
    v2 := D.Argument();
    Dec(D.Words[D.Check(v2)],v1);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(4358); if D.Mask^ and 2<>0 then Exit; goto B4358 end else begin D.Step(4379); goto B4379 end;
  B4379:
    v1 := D.Words[D.Global(180)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+10)] := v5;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(4414); goto B4414 end else begin D.Step(4396); goto B4396 end;
  B4396:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(186)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v1,v2,v3);
    v4 := D.Check(D.Frame^+11);
    v5 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(4396); if D.Mask^ and 2<>0 then Exit; goto B4396 end else begin D.Step(4414); goto B4414 end;
  B4414:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B4415, B4428, B4431, B4435;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4415: goto B4415;
      4428: goto B4428;
      4431: goto B4431;
      4435: goto B4435;
    else D.Trap('invalid continuation') end;
  B4415:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(178)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(179)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4428;
    D.Enter(34,D.Frame^);
    Exit;
  B4428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4431;
    D.Enter(36,D.Frame^);
    Exit;
  B4431:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4435;
    D.Enter(34,D.Frame^);
    Exit;
  B4435:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B4436, B4449, B4452, B4456;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4436: goto B4436;
      4449: goto B4449;
      4452: goto B4452;
      4456: goto B4456;
    else D.Trap('invalid continuation') end;
  B4436:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(178)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(179)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4449;
    D.Enter(34,D.Frame^);
    Exit;
  B4449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4452;
    D.Enter(37,D.Frame^);
    Exit;
  B4452:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4456;
    D.Enter(34,D.Frame^);
    Exit;
  B4456:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B4457, B4463, B4474, B4475, B4519, B4541;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      4457: goto B4457;
      4463: goto B4463;
      4474: goto B4474;
      4475: goto B4475;
      4519: goto B4519;
      4541: goto B4541;
    else D.Trap('invalid continuation') end;
  B4457:
    D.Reserve(9);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    PC := 4463;
    D.Enter(35,D.Frame^);
    Exit;
  B4463:
    v1 := D.Words[D.Global(178)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 > 49);
    if v3=0 then begin D.Step(4475); goto B4475 end else begin D.Step(4474); goto B4474 end;
  B4474:
    D.ReturnFrame();
    Exit;
  B4475:
    v1 := D.Words[D.Global(188)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(50) - (v4));
    v6 := D.Words[D.Global(180)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v5) * (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Global(181)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := LongInt(Int64(v10) * (v11));
    v13 := D.Words[D.Global(181)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := LongInt(Int64(v12) + (v14));
    D.Words[D.Check(D.Frame^+10)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := LongInt(Int64(50) - (v16));
    v18 := D.Words[D.Global(180)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := LongInt(Int64(v17) * (v19));
    v21 := LongInt(Int64(v20) - (1));
    D.Words[D.Check(D.Frame^+6)] := v21;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v22 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+12)] := v22;
    v23 := Ord(v22 >= 0);
    if v23=0 then begin D.Step(4541); goto B4541 end else begin D.Step(4519); goto B4519 end;
  B4519:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(186)];
    v3 := D.Words[D.Global(181)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ForwardWords(v1,v2,v4);
    v5 := D.Check(D.Frame^+10);
    v6 := D.Words[D.Global(181)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    Inc(D.Words[D.Check(v5)],v7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(4519); if D.Mask^ and 2<>0 then Exit; goto B4519 end else begin D.Step(4541); goto B4541 end;
  B4541:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B4542, B4590, B4612;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      4542: goto B4542;
      4590: goto B4590;
      4612: goto B4612;
    else D.Trap('invalid continuation') end;
  B4542:
    D.Reserve(6);
    v1 := D.Words[D.Global(187)];
    v2 := D.Words[D.Global(179)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(188)];
    v5 := D.Words[D.Global(178)];
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Global(181)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := D.Words[D.Global(181)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := LongInt(Int64(v10) + (v12));
    D.Words[D.Check(D.Frame^+8)] := v13;
    v14 := D.Words[D.Global(187)];
    v15 := D.Words[D.Check(Int64(v14)+79)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := LongInt(Int64(v15) - (v16));
    v18 := D.Words[D.Global(180)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := LongInt(Int64(v17) + (v19));
    D.Words[D.Check(D.Frame^+7)] := v20;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v21 := D.Words[D.Global(180)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := LongInt(Int64(v22) - (1));
    D.Words[D.Check(D.Frame^+9)] := v23;
    v24 := Ord(v23 >= 0);
    if v24=0 then begin D.Step(4612); goto B4612 end else begin D.Step(4590); goto B4590 end;
  B4590:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(186)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.BitTransfer(False);
    v5 := D.Check(D.Frame^+8);
    v6 := D.Words[D.Global(181)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    Inc(D.Words[D.Check(v5)],v7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(4590); if D.Mask^ and 2<>0 then Exit; goto B4590 end else begin D.Step(4612); goto B4612 end;
  B4612:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4613, B4619, B4626, B4632, B4648, B4651, B4657, B4667, B4671, B4678, B4684, B4700, B4703, B4709, B4719;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4613: goto B4613;
      4619: goto B4619;
      4626: goto B4626;
      4632: goto B4632;
      4648: goto B4648;
      4651: goto B4651;
      4657: goto B4657;
      4667: goto B4667;
      4671: goto B4671;
      4678: goto B4678;
      4684: goto B4684;
      4700: goto B4700;
      4703: goto B4703;
      4709: goto B4709;
      4719: goto B4719;
    else D.Trap('invalid continuation') end;
  B4613:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(4619); goto B4619 end;
  B4619:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(181)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(4648); goto B4648 end else begin D.Step(4626); goto B4626 end;
  B4626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 80);
    if v2=0 then begin D.Step(4648); goto B4648 end else begin D.Step(4632); goto B4632 end;
  B4632:
    v1 := D.Words[D.Global(187)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Check(D.Frame^+5);
    v6 := D.Words[D.Global(180)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    Inc(D.Words[D.Check(v5)],v7);
    begin D.Step(4619); if D.Mask^ and 2<>0 then Exit; goto B4619 end;
  B4648:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(177)] := v1;
    begin D.Step(4651); goto B4651 end;
  B4651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 80);
    if v2=0 then begin D.Step(4667); goto B4667 end else begin D.Step(4657); goto B4657 end;
  B4657:
    v1 := D.Words[D.Global(187)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(4651); if D.Mask^ and 2<>0 then Exit; goto B4651 end;
  B4667:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(4671); goto B4671 end;
  B4671:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(181)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(4700); goto B4700 end else begin D.Step(4678); goto B4678 end;
  B4678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 50);
    if v2=0 then begin D.Step(4700); goto B4700 end else begin D.Step(4684); goto B4684 end;
  B4684:
    v1 := D.Words[D.Global(188)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Check(D.Frame^+6);
    v6 := D.Words[D.Global(180)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    Inc(D.Words[D.Check(v5)],v7);
    begin D.Step(4671); if D.Mask^ and 2<>0 then Exit; goto B4671 end;
  B4700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(176)] := v1;
    begin D.Step(4703); goto B4703 end;
  B4703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 50);
    if v2=0 then begin D.Step(4719); goto B4719 end else begin D.Step(4709); goto B4709 end;
  B4709:
    v1 := D.Words[D.Global(188)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(4703); if D.Mask^ and 2<>0 then Exit; goto B4703 end;
  B4719:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4720, B4730;
  begin
    case PC of
      4720: goto B4720;
      4730: goto B4730;
    else D.Trap('invalid continuation') end;
  B4720:
    D.Reserve(2);
    D.Words[D.Global(178)] := 0;
    D.Words[D.Global(179)] := 0;
    PC := 4730;
    D.Enter(33,D.Frame^);
    Exit;
  B4730:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B4731, B4736, B4744, B4751, B4755, B4794;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      4731: goto B4731;
      4736: goto B4736;
      4744: goto B4744;
      4751: goto B4751;
      4755: goto B4755;
      4794: goto B4794;
    else D.Trap('invalid continuation') end;
  B4731:
    D.Reserve(3);
    v1 := D.Words[D.Global(184)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(4736); goto B4736 end;
  B4736:
    v1 := D.Words[D.Global(185)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4736); if D.Mask^ and 2<>0 then Exit; goto B4736 end else begin D.Step(4744); goto B4744 end;
  B4744:
    v1 := D.Words[D.Global(185)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(4744); if D.Mask^ and 2<>0 then Exit; goto B4744 end else begin D.Step(4751); goto B4751 end;
  B4751:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 3;
    begin D.Step(4755); goto B4755 end;
  B4755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4095;
    v2 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 2031;
    v4 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+0)] := 4095;
    v8 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(4755); if D.Mask^ and 2<>0 then Exit; goto B4755 end else begin D.Step(4794); goto B4794 end;
  B4794:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B4795, B4874;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4795: goto B4795;
      4874: goto B4874;
    else D.Trap('invalid continuation') end;
  B4795:
    D.Reserve(1);
    v1 := D.Words[D.Global(181)];
    D.Words[D.Check(Int64(v1)+0)] := 480;
    v2 := D.Words[D.Global(181)];
    D.Words[D.Check(Int64(v2)+2)] := 16;
    v3 := D.Words[D.Global(181)];
    D.Words[D.Check(Int64(v3)+1)] := 360;
    v4 := D.Words[D.Global(181)];
    D.Words[D.Check(Int64(v4)+3)] := 2064384;
    v5 := D.Words[D.Global(182)];
    D.Words[D.Check(Int64(v5)+0)] := 480;
    v6 := D.Words[D.Global(182)];
    D.Words[D.Check(Int64(v6)+2)] := 16;
    v7 := D.Words[D.Global(182)];
    D.Words[D.Check(Int64(v7)+1)] := 360;
    v8 := D.Words[D.Global(182)];
    D.Words[D.Check(Int64(v8)+3)] := 2072576;
    D.Words[D.Global(183)] := 2031616;
    D.Words[D.Global(184)] := 2031632;
    v9 := D.Words[D.Global(183)];
    D.Words[D.Check(Int64(v9)+0)] := 0;
    D.Words[D.Global(185)] := 2031648;
    PC := 4874;
    D.Enter(43,D.Frame^);
    Exit;
  B4874:
    v1 := D.Words[D.Global(181)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Global(181)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Global(181)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.ForwardWords(v5,v7,32767);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B4892, B4915, B4962;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      4892: goto B4892;
      4915: goto B4915;
      4962: goto B4962;
    else D.Trap('invalid continuation') end;
  B4892:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (127);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v6 := D.Words[D.Global(180)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(4962); goto B4962 end else begin D.Step(4915); goto B4915 end;
  B4915:
    v1 := D.Words[D.Global(181)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(188)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Global(181)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v7) * (v9));
    v11 := LongInt(Int64(v2) + (v10));
    v12 := D.Words[D.Global(187)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v12)+(v13))];
    v15 := D.Words[D.Global(180)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := D.Words[D.Global(180)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := LongInt(Int64(v18) * (v19));
    v21 := LongInt(Cardinal(v20) shl (3 and 31));
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := LongInt(Cardinal(v22) shl (3 and 31));
    v24 := LongInt(Int64(v21) + (v23));
    v25 := D.Words[D.Global(180)];
    v26 := D.Words[D.Check(Int64(v25)+0)];
    D.ResultWord(0);
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(v24);
    D.ResultWord(v26);
    D.Graphics(2);
    v27 := D.Words[D.Check(D.Frame^+7)];
    v28 := LongInt(Int64(v27) + (1));
    D.Words[D.Check(D.Frame^+7)] := v28;
    v29 := D.Words[D.Check(D.Frame^+8)];
    v30 := Ord(v28 > v29);
    if v30=0 then begin D.Step(4915); if D.Mask^ and 2<>0 then Exit; goto B4915 end else begin D.Step(4962); goto B4962 end;
  B4962:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B4963, B4970, B4978, B4979, B4982, B4988;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4963: goto B4963;
      4970: goto B4970;
      4978: goto B4978;
      4979: goto B4979;
      4982: goto B4982;
      4988: goto B4988;
    else D.Trap('invalid continuation') end;
  B4963:
    v1 := D.Words[D.Global(178)];
    v2 := Ord(v1 < 49);
    if v2=0 then begin D.Step(4979); goto B4979 end else begin D.Step(4970); goto B4970 end;
  B4970:
    v1 := D.Words[D.Global(178)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(179)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4978;
    D.Enter(34,D.Frame^);
    Exit;
  B4978:
    D.ReturnFrame();
    Exit;
  B4979:
    D.ResultWord(1);
    PC := 4982;
    D.Enter(38,D.Frame^);
    Exit;
  B4982:
    v1 := D.Words[D.Global(178)];
    v2 := D.Words[D.Global(179)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4988;
    D.Enter(34,D.Frame^);
    Exit;
  B4988:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B4989, B4996, B5003, B5007, B5012, B5017, B5026, B5031, B5033, B5038, B5040, B5042, B5048, B5053, B5055, B5057, B5064, B5076, B5081, B5083, B5089, B5091;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4989: goto B4989;
      4996: goto B4996;
      5003: goto B5003;
      5007: goto B5007;
      5012: goto B5012;
      5017: goto B5017;
      5026: goto B5026;
      5031: goto B5031;
      5033: goto B5033;
      5038: goto B5038;
      5040: goto B5040;
      5042: goto B5042;
      5048: goto B5048;
      5053: goto B5053;
      5055: goto B5055;
      5057: goto B5057;
      5064: goto B5064;
      5076: goto B5076;
      5081: goto B5081;
      5083: goto B5083;
      5089: goto B5089;
      5091: goto B5091;
    else D.Trap('invalid continuation') end;
  B4989:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    PC := 4996;
    D.Enter(33,D.Frame^);
    Exit;
  B4996:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(5007); goto B5007 end else begin D.Step(5003); goto B5003 end;
  B5003:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5007); goto B5007 end;
  B5007:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(5089); goto B5089 end else begin D.Step(5012); goto B5012 end;
  B5012:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(5089); goto B5089 end else begin D.Step(5017); goto B5017 end;
  B5017:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 = 13);
    if v4=0 then begin D.Step(5033); goto B5033 end else begin D.Step(5026); goto B5026 end;
  B5026:
    v1 := D.Words[D.Global(178)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5031;
    D.Enter(34,D.Frame^);
    Exit;
  B5031:
    begin D.Step(5083); goto B5083 end;
  B5033:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 10);
    if v2=0 then begin D.Step(5042); goto B5042 end else begin D.Step(5038); goto B5038 end;
  B5038:
    PC := 5040;
    D.Enter(47,D.Frame^);
    Exit;
  B5040:
    begin D.Step(5083); goto B5083 end;
  B5042:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(5057); goto B5057 end else begin D.Step(5048); goto B5048 end;
  B5048:
    v1 := D.Words[D.Global(178)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5053;
    D.Enter(34,D.Frame^);
    Exit;
  B5053:
    PC := 5055;
    D.Enter(47,D.Frame^);
    Exit;
  B5055:
    begin D.Step(5083); goto B5083 end;
  B5057:
    v1 := D.Words[D.Global(179)];
    v2 := D.Words[D.Global(178)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5064;
    D.Enter(45,D.Frame^);
    Exit;
  B5064:
    v1 := D.Words[D.Global(179)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(179)] := v2;
    v3 := Ord(v2 >= 80);
    if v3=0 then begin D.Step(5083); goto B5083 end else begin D.Step(5076); goto B5076 end;
  B5076:
    v1 := D.Words[D.Global(178)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5081;
    D.Enter(34,D.Frame^);
    Exit;
  B5081:
    PC := 5083;
    D.Enter(47,D.Frame^);
    Exit;
  B5083:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(5007); if D.Mask^ and 2<>0 then Exit; goto B5007 end;
  B5089:
    PC := 5091;
    D.Enter(33,D.Frame^);
    Exit;
  B5091:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B5092, B5096, B5098, B5100, B5102, B5104;
  begin
    case PC of
      5092: goto B5092;
      5096: goto B5096;
      5098: goto B5098;
      5100: goto B5100;
      5102: goto B5102;
      5104: goto B5104;
    else D.Trap('invalid continuation') end;
  B5092:
    D.Reserve(2);
    PC := 5096;
    D.Enter(44,D.Frame^);
    Exit;
  B5096:
    PC := 5098;
    D.Enter(31,D.Frame^);
    Exit;
  B5098:
    PC := 5100;
    D.Enter(32,D.Frame^);
    Exit;
  B5100:
    PC := 5102;
    D.Enter(41,D.Frame^);
    Exit;
  B5102:
    PC := 5104;
    D.Enter(42,D.Frame^);
    Exit;
  B5104:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B5105, B5106, B5113;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5105: goto B5105;
      5106: goto B5106;
      5113: goto B5113;
    else D.Trap('invalid continuation') end;
  B5105:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(5106); goto B5106 end;
  B5106:
    v1 := D.Words[D.Global(189)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(5106); if D.Mask^ and 2<>0 then Exit; goto B5106 end else begin D.Step(5113); goto B5113 end;
  B5113:
    v1 := D.Words[D.Global(190)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B5118, B5124, B5129, B5134, B5143;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5118: goto B5118;
      5124: goto B5124;
      5129: goto B5129;
      5134: goto B5134;
      5143: goto B5143;
    else D.Trap('invalid continuation') end;
  B5118:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(5124); goto B5124 end;
  B5124:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5143); goto B5143 end else begin D.Step(5129); goto B5129 end;
  B5129:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(5143); goto B5143 end else begin D.Step(5134); goto B5134 end;
  B5134:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    D.TestResetByte();
    v4 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(5124); if D.Mask^ and 2<>0 then Exit; goto B5124 end;
  B5143:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B5144, B5162;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5144: goto B5144;
      5162: goto B5162;
    else D.Trap('invalid continuation') end;
  B5144:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,0)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v4,1)] := Byte(0);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 5162;
    D.Enter(50,D.Frame^);
    Exit;
  B5162:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B5163, B5169;
  var v1: LongInt;
  begin
    case PC of
      5163: goto B5163;
      5169: goto B5169;
    else D.Trap('invalid continuation') end;
  B5163:
    v1 := D.Pool()+227;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 5169;
    D.Enter(50,D.Frame^);
    Exit;
  B5169:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B5170, B5178, B5180;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5170: goto B5170;
      5178: goto B5178;
      5180: goto B5180;
    else D.Trap('invalid continuation') end;
  B5170:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5178;
    D.Enter(50,D.Frame^);
    Exit;
  B5178:
    PC := 5180;
    D.Enter(52,D.Frame^);
    Exit;
  B5180:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B5181, B5200, B5205, B5209, B5214, B5218, B5224;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5181: goto B5181;
      5200: goto B5200;
      5205: goto B5205;
      5209: goto B5209;
      5214: goto B5214;
      5218: goto B5218;
      5224: goto B5224;
    else D.Trap('invalid continuation') end;
  B5181:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := KronosDivide(v3,10,kdMod);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := KronosDivide(v5,10,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(5214); goto B5214 end else begin D.Step(5200); goto B5200 end;
  B5200:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5218); goto B5218 end else begin D.Step(5205); goto B5205 end;
  B5205:
    D.ResultWord(32);
    PC := 5209;
    D.Enter(51,D.Frame^);
    Exit;
  B5209:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(5200); if D.Mask^ and 2<>0 then Exit; goto B5200 end;
  B5214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5218;
    D.Enter(54,D.Frame^);
    Exit;
  B5218:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(48) + (v1));
    D.ResultWord(v2);
    PC := 5224;
    D.Enter(51,D.Frame^);
    Exit;
  B5224:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B5225, B5236, B5238, B5245, B5251, B5252, B5257, B5261, B5267, B5271;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5225: goto B5225;
      5236: goto B5236;
      5238: goto B5238;
      5245: goto B5245;
      5251: goto B5251;
      5252: goto B5252;
      5257: goto B5257;
      5261: goto B5261;
      5267: goto B5267;
      5271: goto B5271;
    else D.Trap('invalid continuation') end;
  B5225:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(5238); goto B5238 end else begin D.Step(5236); goto B5236 end;
  B5236:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(5238); goto B5238 end;
  B5238:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5252); goto B5252 end else begin D.Step(5245); goto B5245 end;
  B5245:
    v1 := D.Pool()+228;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 5251;
    D.Enter(50,D.Frame^);
    Exit;
  B5251:
    D.ReturnFrame();
    Exit;
  B5252:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5267); goto B5267 end else begin D.Step(5257); goto B5257 end;
  B5257:
    D.ResultWord(45);
    PC := 5261;
    D.Enter(51,D.Frame^);
    Exit;
  B5261:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Abs(Int64(v2)));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(5267); goto B5267 end;
  B5267:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5271;
    D.Enter(54,D.Frame^);
    Exit;
  B5271:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B5272, B5281, B5283, B5288, B5292, B5298, B5302, B5307, B5317, B5319, B5324, B5337, B5344, B5349, B5352, B5357;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5272: goto B5272;
      5281: goto B5281;
      5283: goto B5283;
      5288: goto B5288;
      5292: goto B5292;
      5298: goto B5298;
      5302: goto B5302;
      5307: goto B5307;
      5317: goto B5317;
      5319: goto B5319;
      5324: goto B5324;
      5337: goto B5337;
      5344: goto B5344;
      5349: goto B5349;
      5352: goto B5352;
      5357: goto B5357;
    else D.Trap('invalid continuation') end;
  B5272:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(5283); goto B5283 end else begin D.Step(5281); goto B5281 end;
  B5281:
    D.Words[D.Check(D.Frame^+4)] := 8;
    begin D.Step(5283); goto B5283 end;
  B5283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(5298); goto B5298 end else begin D.Step(5288); goto B5288 end;
  B5288:
    D.ResultWord(32);
    PC := 5292;
    D.Enter(51,D.Frame^);
    Exit;
  B5292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5283); if D.Mask^ and 2<>0 then Exit; goto B5283 end;
  B5298:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(8) - (v1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5302); goto B5302 end;
  B5302:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5317); goto B5317 end else begin D.Step(5307); goto B5307 end;
  B5307:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(5302); if D.Mask^ and 2<>0 then Exit; goto B5302 end;
  B5317:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(5319); goto B5319 end;
  B5319:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5357); goto B5357 end else begin D.Step(5324); goto B5324 end;
  B5324:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := v2 and (15);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 > 9);
    if v4=0 then begin D.Step(5344); goto B5344 end else begin D.Step(5337); goto B5337 end;
  B5337:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],55);
    begin D.Step(5349); goto B5349 end;
  B5344:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],48);
    begin D.Step(5349); goto B5349 end;
  B5349:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5352;
    D.Enter(51,D.Frame^);
    Exit;
  B5352:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(5319); if D.Mask^ and 2<>0 then Exit; goto B5319 end;
  B5357:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B5358, B5369, B5373, B5379, B5383, B5385;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5358: goto B5358;
      5369: goto B5369;
      5373: goto B5373;
      5379: goto B5379;
      5383: goto B5383;
      5385: goto B5385;
    else D.Trap('invalid continuation') end;
  B5358:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+274;
    D.ResultWord(v4);
    D.ResultWord(5);
    PC := 5369;
    D.Enter(50,D.Frame^);
    Exit;
  B5369:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 5373;
    D.Enter(56,D.Frame^);
    Exit;
  B5373:
    v1 := D.Pool()+276;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5379;
    D.Enter(50,D.Frame^);
    Exit;
  B5379:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5383;
    D.Enter(50,D.Frame^);
    Exit;
  B5383:
    PC := 5385;
    D.Enter(52,D.Frame^);
    Exit;
  B5385:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B5386, B5394;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5386: goto B5386;
      5394: goto B5394;
    else D.Trap('invalid continuation') end;
  B5386:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5394;
    D.Enter(53,D.Frame^);
    Exit;
  B5394:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B5395, B5403, B5411;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5395: goto B5395;
      5403: goto B5403;
      5411: goto B5411;
    else D.Trap('invalid continuation') end;
  B5395:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 524288;
    begin D.Step(5403); goto B5403 end;
  B5403:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5403); if D.Mask^ and 2<>0 then Exit; goto B5403 end else begin D.Step(5411); goto B5411 end;
  B5411:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B5412;
  begin
    case PC of
      5412: goto B5412;
    else D.Trap('invalid continuation') end;
  B5412:
    D.Words[D.Global(2)] := 512;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B5419;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5419: goto B5419;
    else D.Trap('invalid continuation') end;
  B5419:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+3);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := v7 or (1073741824);
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B5443, B5480, B5492, B5499, B5503, B5506, B5515, B5522, B5527, B5538, B5545, B5550;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5443: goto B5443;
      5480: goto B5480;
      5492: goto B5492;
      5499: goto B5499;
      5503: goto B5503;
      5506: goto B5506;
      5515: goto B5515;
      5522: goto B5522;
      5527: goto B5527;
      5538: goto B5538;
      5545: goto B5545;
      5550: goto B5550;
    else D.Trap('invalid continuation') end;
  B5443:
    D.Reserve(5);
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+3);
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 and not (-2147483646);
    v7 := v6 or (1073741828);
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord((Cardinal(30)<32) and Odd(Cardinal(v10) shr (30 and 31)));
    if v11=0 then begin D.Step(5527); goto B5527 end else begin D.Step(5480); goto B5480 end;
  B5480:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(5503); goto B5503 end else begin D.Step(5492); goto B5492 end;
  B5492:
    v1 := D.Pool()+432;
    D.ResultWord(v1);
    D.ResultWord(39);
    PC := 5499;
    D.Enter(58,D.Frame^);
    Exit;
  B5499:
    D.Words[D.Global(3)] := 131;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B5503:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5506;
    D.Enter(61,D.Frame^);
    Exit;
  B5506:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(5527); goto B5527 end else begin D.Step(5515); goto B5515 end;
  B5515:
    v1 := D.Pool()+442;
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 5522;
    D.Enter(58,D.Frame^);
    Exit;
  B5522:
    D.Words[D.Global(3)] := 33738;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B5527:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    v2 := D.Mask^;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(5550); goto B5550 end else begin D.Step(5538); goto B5538 end;
  B5538:
    v1 := D.Pool()+449;
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 5545;
    D.Enter(58,D.Frame^);
    Exit;
  B5545:
    D.Words[D.Global(3)] := 33666;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B5550:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B5551, B5562, B5572, B5579, B5586, B5590, B5592, B5600;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5551: goto B5551;
      5562: goto B5562;
      5572: goto B5572;
      5579: goto B5579;
      5586: goto B5586;
      5590: goto B5590;
      5592: goto B5592;
      5600: goto B5600;
    else D.Trap('invalid continuation') end;
  B5551:
    D.Reserve(1);
    v1 := D.Pool()+455;
    D.ResultWord(513);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 5562;
    D.Enter(57,D.Frame^);
    Exit;
  B5562:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 513);
    if v3=0 then begin D.Step(5586); goto B5586 end else begin D.Step(5572); goto B5572 end;
  B5572:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 5579;
    D.Enter(58,D.Frame^);
    Exit;
  B5579:
    D.Words[D.Global(3)] := 131329;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B5586:
    D.Words[D.Check(D.Frame^+4)] := 4096;
    begin D.Step(5590); goto B5590 end;
  B5590:
    PC := 5592;
    D.Enter(62,D.Frame^);
    Exit;
  B5592:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5590); if D.Mask^ and 2<>0 then Exit; goto B5590 end else begin D.Step(5600); goto B5600 end;
  B5600:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B5601, B5614, B5616, B5620, B5627, B5632, B5634, B5637, B5640;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5601: goto B5601;
      5614: goto B5614;
      5616: goto B5616;
      5620: goto B5620;
      5627: goto B5627;
      5632: goto B5632;
      5634: goto B5634;
      5637: goto B5637;
      5640: goto B5640;
    else D.Trap('invalid continuation') end;
  B5601:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ProcessBase^;
    v5 := LongInt(Int64(v4) + (6));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(5640); goto B5640 end else begin D.Step(5614); goto B5614 end;
  B5614:
    PC := 5616;
    D.Enter(52,D.Frame^);
    Exit;
  B5616:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5620;
    D.Enter(50,D.Frame^);
    Exit;
  B5620:
    v1 := D.Pool()+458;
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 5627;
    D.Enter(50,D.Frame^);
    Exit;
  B5627:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 5632;
    D.Enter(56,D.Frame^);
    Exit;
  B5632:
    PC := 5634;
    D.Enter(52,D.Frame^);
    Exit;
  B5634:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v1;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B5637:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(5640); goto B5640 end;
  B5640:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B5641, B5652, B5662, B5669, B5676, B5689, B5704, B5706, B5711, B5716, B5728, B5738, B5743, B5748, B5764, B5766, B5772, B5776, B5780, B5784, B5788, B5792, B5798, B5803, B5809, B5815, B5821, B5831, B5847, B5850, B5859, B5874, B5877, B5886, B5899;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5641: goto B5641;
      5652: goto B5652;
      5662: goto B5662;
      5669: goto B5669;
      5676: goto B5676;
      5689: goto B5689;
      5704: goto B5704;
      5706: goto B5706;
      5711: goto B5711;
      5716: goto B5716;
      5728: goto B5728;
      5738: goto B5738;
      5743: goto B5743;
      5748: goto B5748;
      5764: goto B5764;
      5766: goto B5766;
      5772: goto B5772;
      5776: goto B5776;
      5780: goto B5780;
      5784: goto B5784;
      5788: goto B5788;
      5792: goto B5792;
      5798: goto B5798;
      5803: goto B5803;
      5809: goto B5809;
      5815: goto B5815;
      5821: goto B5821;
      5831: goto B5831;
      5847: goto B5847;
      5850: goto B5850;
      5859: goto B5859;
      5874: goto B5874;
      5877: goto B5877;
      5886: goto B5886;
      5899: goto B5899;
    else D.Trap('invalid continuation') end;
  B5641:
    D.Reserve(7);
    v1 := D.Pool()+464;
    D.ResultWord(514);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 5652;
    D.Enter(57,D.Frame^);
    Exit;
  B5652:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 514);
    if v3=0 then begin D.Step(5676); goto B5676 end else begin D.Step(5662); goto B5662 end;
  B5662:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 5669;
    D.Enter(58,D.Frame^);
    Exit;
  B5669:
    D.Words[D.Global(3)] := 131585;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B5676:
    v1 := D.ProcessBase^;
    v2 := LongInt(Int64(v1) + (6));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Mask^;
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 256;
    begin D.Step(5689); goto B5689 end;
  B5689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := v1 and not (v2);
    D.Mask^ := v3;
    v4 := D.Pool()+467;
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(47827);
    PC := 5704;
    D.Enter(64,D.Frame^);
    Exit;
  B5704:
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(5706); goto B5706 end;
  B5706:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5821); goto B5821 end else begin D.Step(5711); goto B5711 end;
  B5711:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(5728); goto B5728 end else begin D.Step(5716); goto B5716 end;
  B5716:
    D.Words[D.Check(D.Frame^+6)] := 1073741823;
    v1 := LongInt(Int64(1073741823) - (1));
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(5738); goto B5738 end;
  B5728:
    D.Words[D.Check(D.Frame^+6)] := -1073741824;
    v1 := LongInt(Int64(-1073741824) + (1));
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(5738); goto B5738 end;
  B5738:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5815); goto B5815 end else begin D.Step(5743); goto B5743 end;
  B5743:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5809); goto B5809 end else begin D.Step(5748); goto B5748 end;
  B5748:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(-(Int64(v2)));
    v4 := LongInt(Int64(v3) - (1));
    v5 := LongInt(Int64(v1) - (v4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := Ord(v8 <> v10);
    if v11=0 then begin D.Step(5803); goto B5803 end else begin D.Step(5764); goto B5764 end;
  B5764:
    PC := 5766;
    D.Enter(52,D.Frame^);
    Exit;
  B5766:
    v1 := D.Pool()+468;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 5772;
    D.Enter(50,D.Frame^);
    Exit;
  B5772:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 5776;
    D.Enter(56,D.Frame^);
    Exit;
  B5776:
    D.ResultWord(43);
    PC := 5780;
    D.Enter(51,D.Frame^);
    Exit;
  B5780:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 5784;
    D.Enter(56,D.Frame^);
    Exit;
  B5784:
    D.ResultWord(35);
    PC := 5788;
    D.Enter(51,D.Frame^);
    Exit;
  B5788:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 5792;
    D.Enter(56,D.Frame^);
    Exit;
  B5792:
    v1 := D.Pool()+471;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 5798;
    D.Enter(53,D.Frame^);
    Exit;
  B5798:
    D.Words[D.Global(3)] := 392;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B5803:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5743); if D.Mask^ and 2<>0 then Exit; goto B5743 end;
  B5809:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(5738); if D.Mask^ and 2<>0 then Exit; goto B5738 end;
  B5815:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(5706); if D.Mask^ and 2<>0 then Exit; goto B5706 end;
  B5821:
    v1 := D.Pool()+472;
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(34953);
    PC := 5831;
    D.Enter(64,D.Frame^);
    Exit;
  B5831:
    v1 := LongInt(-(Int64(2)));
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 65);
    if v6=0 then begin D.Step(5850); goto B5850 end else begin D.Step(5847); goto B5847 end;
  B5847:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(5850); goto B5850 end;
  B5850:
    v1 := D.Pool()+491;
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(904);
    PC := 5859;
    D.Enter(64,D.Frame^);
    Exit;
  B5859:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 65);
    if v5=0 then begin D.Step(5877); goto B5877 end else begin D.Step(5874); goto B5874 end;
  B5874:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(5877); goto B5877 end;
  B5877:
    v1 := D.Pool()+509;
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(649);
    PC := 5886;
    D.Enter(64,D.Frame^);
    Exit;
  B5886:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5689); if D.Mask^ and 2<>0 then Exit; goto B5689 end else begin D.Step(5899); goto B5899 end;
  B5899:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B5900, B5903, B5909, B5913, B5917, B5921, B5924, B5930, B5931, B5937;
  var v1, v2: LongInt;
  begin
    case PC of
      5900: goto B5900;
      5903: goto B5903;
      5909: goto B5909;
      5913: goto B5913;
      5917: goto B5917;
      5921: goto B5921;
      5924: goto B5924;
      5930: goto B5930;
      5931: goto B5931;
      5937: goto B5937;
    else D.Trap('invalid continuation') end;
  B5900:
    D.SaveValues();
    PC := 5903;
    D.Enter(52,D.Frame^);
    Exit;
  B5903:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5909;
    D.Enter(50,D.Frame^);
    Exit;
  B5909:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 5913;
    D.Enter(56,D.Frame^);
    Exit;
  B5913:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5917;
    D.Enter(50,D.Frame^);
    Exit;
  B5917:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 5921;
    D.Enter(56,D.Frame^);
    Exit;
  B5921:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5931); goto B5931 end else begin D.Step(5924); goto B5924 end;
  B5924:
    v1 := D.Pool()+513;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 5930;
    D.Enter(53,D.Frame^);
    Exit;
  B5930:
    D.ReturnFrame();
    Exit;
  B5931:
    v1 := D.Pool()+515;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 5937;
    D.Enter(53,D.Frame^);
    Exit;
  B5937:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B5938, B5954, B5972, B5978, B5988, B6006, B6012, B6021, B6039, B6045, B6054, B6072, B6078, B6087, B6105, B6111, B6121, B6139, B6145;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5938: goto B5938;
      5954: goto B5954;
      5972: goto B5972;
      5978: goto B5978;
      5988: goto B5988;
      6006: goto B6006;
      6012: goto B6012;
      6021: goto B6021;
      6039: goto B6039;
      6045: goto B6045;
      6054: goto B6054;
      6072: goto B6072;
      6078: goto B6078;
      6087: goto B6087;
      6105: goto B6105;
      6111: goto B6111;
      6121: goto B6121;
      6139: goto B6139;
      6145: goto B6145;
    else D.Trap('invalid continuation') end;
  B5938:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(5978); goto B5978 end else begin D.Step(5954); goto B5954 end;
  B5954:
    v1 := D.Reserve(2);
    v2 := D.Pool()+517;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Pool()+519;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(v6);
    PC := 5972;
    D.Enter(66,D.Frame^);
    Exit;
  B5972:
    D.Release(2);
    D.Words[D.Global(3)] := 160;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B5978:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(6012); goto B6012 end else begin D.Step(5988); goto B5988 end;
  B5988:
    v1 := D.Reserve(2);
    v2 := D.Pool()+520;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Pool()+522;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(v6);
    PC := 6006;
    D.Enter(66,D.Frame^);
    Exit;
  B6006:
    D.Release(2);
    D.Words[D.Global(3)] := 161;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6012:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=0 then begin D.Step(6045); goto B6045 end else begin D.Step(6021); goto B6021 end;
  B6021:
    v1 := D.Reserve(2);
    v2 := D.Pool()+523;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Pool()+525;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(v6);
    PC := 6039;
    D.Enter(66,D.Frame^);
    Exit;
  B6039:
    D.Release(2);
    D.Words[D.Global(3)] := 162;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6045:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=0 then begin D.Step(6078); goto B6078 end else begin D.Step(6054); goto B6054 end;
  B6054:
    v1 := D.Reserve(2);
    v2 := D.Pool()+526;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Pool()+528;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(v6);
    PC := 6072;
    D.Enter(66,D.Frame^);
    Exit;
  B6072:
    D.Release(2);
    D.Words[D.Global(3)] := 163;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6078:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=0 then begin D.Step(6111); goto B6111 end else begin D.Step(6087); goto B6087 end;
  B6087:
    v1 := D.Reserve(2);
    v2 := D.Pool()+529;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Pool()+531;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(v6);
    PC := 6105;
    D.Enter(66,D.Frame^);
    Exit;
  B6105:
    D.Release(2);
    D.Words[D.Global(3)] := 164;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6111:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(6145); goto B6145 end else begin D.Step(6121); goto B6121 end;
  B6121:
    v1 := D.Reserve(2);
    v2 := D.Pool()+532;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Pool()+534;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(v6);
    PC := 6139;
    D.Enter(66,D.Frame^);
    Exit;
  B6139:
    D.Release(2);
    D.Words[D.Global(3)] := 165;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6145:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B6146, B6158, B6168, B6175, B6182, B6191, B6208, B6212, B6217, B6222, B6231, B6237, B6243, B6250, B6257, B6265, B6272, B6281, B6292, B6297, B6302, B6308, B6313, B6317, B6327, B6345, B6352, B6361, B6379, B6386, B6394, B6400, B6411;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6146: goto B6146;
      6158: goto B6158;
      6168: goto B6168;
      6175: goto B6175;
      6182: goto B6182;
      6191: goto B6191;
      6208: goto B6208;
      6212: goto B6212;
      6217: goto B6217;
      6222: goto B6222;
      6231: goto B6231;
      6237: goto B6237;
      6243: goto B6243;
      6250: goto B6250;
      6257: goto B6257;
      6265: goto B6265;
      6272: goto B6272;
      6281: goto B6281;
      6292: goto B6292;
      6297: goto B6297;
      6302: goto B6302;
      6308: goto B6308;
      6313: goto B6313;
      6317: goto B6317;
      6327: goto B6327;
      6345: goto B6345;
      6352: goto B6352;
      6361: goto B6361;
      6379: goto B6379;
      6386: goto B6386;
      6394: goto B6394;
      6400: goto B6400;
      6411: goto B6411;
    else D.Trap('invalid continuation') end;
  B6146:
    D.Reserve(8);
    v1 := D.Pool()+535;
    D.ResultWord(515);
    D.ResultWord(v1);
    D.ResultWord(28);
    PC := 6158;
    D.Enter(57,D.Frame^);
    Exit;
  B6158:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 515);
    if v3=0 then begin D.Step(6182); goto B6182 end else begin D.Step(6168); goto B6168 end;
  B6168:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 6175;
    D.Enter(58,D.Frame^);
    Exit;
  B6175:
    D.Words[D.Global(3)] := 131841;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6182:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ProcessBase^;
    v3 := LongInt(Int64(v2) + (6));
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 20;
    begin D.Step(6191); goto B6191 end;
  B6191:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := v1 and not (v2);
    D.Mask^ := v3;
    v4 := D.Pool()+543;
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(47827);
    PC := 6208;
    D.Enter(64,D.Frame^);
    Exit;
  B6208:
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6212;
    D.Enter(67,D.Frame^);
    Exit;
  B6212:
    v1 := LongInt(-(Int64(1)));
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 6217;
    D.Enter(67,D.Frame^);
    Exit;
  B6217:
    v1 := LongInt(-(Int64(1)));
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 6222;
    D.Enter(67,D.Frame^);
    Exit;
  B6222:
    v1 := D.Pool()+544;
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(41125);
    PC := 6231;
    D.Enter(64,D.Frame^);
    Exit;
  B6231:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 6237;
    D.Enter(67,D.Frame^);
    Exit;
  B6237:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 6243;
    D.Enter(67,D.Frame^);
    Exit;
  B6243:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v2 := LongInt(-(Int64(1)));
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6250;
    D.Enter(67,D.Frame^);
    Exit;
  B6250:
    v1 := LongInt(-(Int64(2)));
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 6257;
    D.Enter(67,D.Frame^);
    Exit;
  B6257:
    v1 := LongInt(-(Int64(1)));
    v2 := LongInt(-(Int64(2)));
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6265;
    D.Enter(67,D.Frame^);
    Exit;
  B6265:
    v1 := LongInt(-(Int64(2)));
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 6272;
    D.Enter(67,D.Frame^);
    Exit;
  B6272:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v2 := LongInt(-(Int64(2)));
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6281;
    D.Enter(67,D.Frame^);
    Exit;
  B6281:
    v1 := D.Pool()+547;
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(16752805);
    PC := 6292;
    D.Enter(64,D.Frame^);
    Exit;
  B6292:
    v1 := LongInt(-(Int64(2)));
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6297); goto B6297 end;
  B6297:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6400); goto B6400 end else begin D.Step(6302); goto B6302 end;
  B6302:
    D.Words[D.Check(D.Frame^+6)] := -2147483647;
    begin D.Step(6308); goto B6308 end;
  B6308:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(6394); goto B6394 end else begin D.Step(6313); goto B6313 end;
  B6313:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6317;
    D.Enter(67,D.Frame^);
    Exit;
  B6317:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = v1);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(6352); goto B6352 end else begin D.Step(6327); goto B6327 end;
  B6327:
    v1 := D.Reserve(2);
    v2 := D.Pool()+550;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Pool()+552;
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 6345;
    D.Enter(66,D.Frame^);
    Exit;
  B6345:
    D.Release(2);
    D.Words[D.Global(3)] := 420;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6352:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> v1);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    if v4=0 then begin D.Step(6386); goto B6386 end else begin D.Step(6361); goto B6361 end;
  B6361:
    v1 := D.Reserve(2);
    v2 := D.Pool()+553;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+555;
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 6379;
    D.Enter(66,D.Frame^);
    Exit;
  B6379:
    D.Release(2);
    D.Words[D.Global(3)] := 421;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6386:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Abs(Int64(v1)));
    v3 := SarLongInt(v2,1 and 31);
    v4 := LongInt(-(Int64(v3)));
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(6308); if D.Mask^ and 2<>0 then Exit; goto B6308 end;
  B6394:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6297); if D.Mask^ and 2<>0 then Exit; goto B6297 end;
  B6400:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6191); if D.Mask^ and 2<>0 then Exit; goto B6191 end else begin D.Step(6411); goto B6411 end;
  B6411:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B6414, B6425, B6435, B6442, B6449, B6454, B6475, B6483, B6491, B6493, B6499, B6503, B6509, B6513, B6515, B6520, B6527, B6535, B6544, B6549, B6555, B6557, B6563, B6567, B6573, B6577, B6579, B6584, B6589, B6597, B6606, B6620, B6623, B6632, B6639, B6649, B6651, B6657, B6661, B6667, B6671, B6673, B6678, B6686, B6688, B6694, B6698, B6704, B6708, B6710, B6715, B6720, B6726, B6735, B6749, B6752, B6761, B6770;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6414: goto B6414;
      6425: goto B6425;
      6435: goto B6435;
      6442: goto B6442;
      6449: goto B6449;
      6454: goto B6454;
      6475: goto B6475;
      6483: goto B6483;
      6491: goto B6491;
      6493: goto B6493;
      6499: goto B6499;
      6503: goto B6503;
      6509: goto B6509;
      6513: goto B6513;
      6515: goto B6515;
      6520: goto B6520;
      6527: goto B6527;
      6535: goto B6535;
      6544: goto B6544;
      6549: goto B6549;
      6555: goto B6555;
      6557: goto B6557;
      6563: goto B6563;
      6567: goto B6567;
      6573: goto B6573;
      6577: goto B6577;
      6579: goto B6579;
      6584: goto B6584;
      6589: goto B6589;
      6597: goto B6597;
      6606: goto B6606;
      6620: goto B6620;
      6623: goto B6623;
      6632: goto B6632;
      6639: goto B6639;
      6649: goto B6649;
      6651: goto B6651;
      6657: goto B6657;
      6661: goto B6661;
      6667: goto B6667;
      6671: goto B6671;
      6673: goto B6673;
      6678: goto B6678;
      6686: goto B6686;
      6688: goto B6688;
      6694: goto B6694;
      6698: goto B6698;
      6704: goto B6704;
      6708: goto B6708;
      6710: goto B6710;
      6715: goto B6715;
      6720: goto B6720;
      6726: goto B6726;
      6735: goto B6735;
      6749: goto B6749;
      6752: goto B6752;
      6761: goto B6761;
      6770: goto B6770;
    else D.Trap('invalid continuation') end;
  B6414:
    D.Reserve(6);
    v1 := D.Pool()+556;
    D.ResultWord(516);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6425;
    D.Enter(57,D.Frame^);
    Exit;
  B6425:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 516);
    if v3=0 then begin D.Step(6449); goto B6449 end else begin D.Step(6435); goto B6435 end;
  B6435:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 6442;
    D.Enter(58,D.Frame^);
    Exit;
  B6442:
    D.Words[D.Global(3)] := 132097;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6449:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 200;
    begin D.Step(6454); goto B6454 end;
  B6454:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.ProcessBase^;
    v2 := LongInt(Int64(v1) + (6));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v5 := v3 and not (v4);
    D.Mask^ := v5;
    v6 := D.Pool()+559;
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(47827);
    PC := 6475;
    D.Enter(64,D.Frame^);
    Exit;
  B6475:
    D.Words[D.Check(D.Frame^+7)] := -2147483647;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6483); goto B6483 end;
  B6483:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Abs(Int64(v1)));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := Ord(v2 <> v5);
    if v6=0 then begin D.Step(6520); goto B6520 end else begin D.Step(6491); goto B6491 end;
  B6491:
    PC := 6493;
    D.Enter(52,D.Frame^);
    Exit;
  B6493:
    v1 := D.Pool()+560;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 6499;
    D.Enter(50,D.Frame^);
    Exit;
  B6499:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6503;
    D.Enter(56,D.Frame^);
    Exit;
  B6503:
    v1 := D.Pool()+563;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 6509;
    D.Enter(50,D.Frame^);
    Exit;
  B6509:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6513;
    D.Enter(56,D.Frame^);
    Exit;
  B6513:
    PC := 6515;
    D.Enter(52,D.Frame^);
    Exit;
  B6515:
    D.Words[D.Global(3)] := 422;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6520:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(-(Int64(1)));
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6535); goto B6535 end else begin D.Step(6527); goto B6527 end;
  B6527:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 or (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(6483); if D.Mask^ and 2<>0 then Exit; goto B6483 end;
  B6535:
    v1 := D.Pool()+566;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(678);
    PC := 6544;
    D.Enter(64,D.Frame^);
    Exit;
  B6544:
    v1 := LongInt(-(Int64(2)));
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(6549); goto B6549 end;
  B6549:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Abs(Int64(v1)));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6584); goto B6584 end else begin D.Step(6555); goto B6555 end;
  B6555:
    PC := 6557;
    D.Enter(52,D.Frame^);
    Exit;
  B6557:
    v1 := D.Pool()+568;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 6563;
    D.Enter(50,D.Frame^);
    Exit;
  B6563:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6567;
    D.Enter(56,D.Frame^);
    Exit;
  B6567:
    v1 := D.Pool()+571;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 6573;
    D.Enter(50,D.Frame^);
    Exit;
  B6573:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6577;
    D.Enter(56,D.Frame^);
    Exit;
  B6577:
    PC := 6579;
    D.Enter(52,D.Frame^);
    Exit;
  B6579:
    D.Words[D.Global(3)] := 934;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6584:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6597); goto B6597 end else begin D.Step(6589); goto B6589 end;
  B6589:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and not (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(6549); if D.Mask^ and 2<>0 then Exit; goto B6549 end;
  B6597:
    v1 := D.Pool()+572;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(1190);
    PC := 6606;
    D.Enter(64,D.Frame^);
    Exit;
  B6606:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := LongInt(Abs(Int64(v1)));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 65);
    if v5=0 then begin D.Step(6623); goto B6623 end else begin D.Step(6620); goto B6620 end;
  B6620:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(6623); goto B6623 end;
  B6623:
    v1 := D.Pool()+587;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(1702);
    PC := 6632;
    D.Enter(64,D.Frame^);
    Exit;
  B6632:
    v1 := LongInt(-(Int64(2)));
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6639); goto B6639 end;
  B6639:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(-(Int64(v1)));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(6678); goto B6678 end else begin D.Step(6649); goto B6649 end;
  B6649:
    PC := 6651;
    D.Enter(52,D.Frame^);
    Exit;
  B6651:
    v1 := D.Pool()+589;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6657;
    D.Enter(50,D.Frame^);
    Exit;
  B6657:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6661;
    D.Enter(56,D.Frame^);
    Exit;
  B6661:
    v1 := D.Pool()+591;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 6667;
    D.Enter(50,D.Frame^);
    Exit;
  B6667:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6671;
    D.Enter(56,D.Frame^);
    Exit;
  B6671:
    PC := 6673;
    D.Enter(52,D.Frame^);
    Exit;
  B6673:
    D.Words[D.Global(3)] := 423;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6678:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(-(Int64(v1)));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6715); goto B6715 end else begin D.Step(6686); goto B6686 end;
  B6686:
    PC := 6688;
    D.Enter(52,D.Frame^);
    Exit;
  B6688:
    v1 := D.Pool()+594;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6694;
    D.Enter(50,D.Frame^);
    Exit;
  B6694:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6698;
    D.Enter(56,D.Frame^);
    Exit;
  B6698:
    v1 := D.Pool()+596;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 6704;
    D.Enter(50,D.Frame^);
    Exit;
  B6704:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6708;
    D.Enter(56,D.Frame^);
    Exit;
  B6708:
    PC := 6710;
    D.Enter(52,D.Frame^);
    Exit;
  B6710:
    D.Words[D.Global(3)] := 679;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6715:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6726); goto B6726 end else begin D.Step(6720); goto B6720 end;
  B6720:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(6639); if D.Mask^ and 2<>0 then Exit; goto B6639 end;
  B6726:
    v1 := D.Pool()+597;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(935);
    PC := 6735;
    D.Enter(64,D.Frame^);
    Exit;
  B6735:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := LongInt(-(Int64(v1)));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 65);
    if v5=0 then begin D.Step(6752); goto B6752 end else begin D.Step(6749); goto B6749 end;
  B6749:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(6752); goto B6752 end;
  B6752:
    v1 := D.Pool()+611;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(1447);
    PC := 6761;
    D.Enter(64,D.Frame^);
    Exit;
  B6761:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6454); if D.Mask^ and 2<>0 then Exit; goto B6454 end else begin D.Step(6770); goto B6770 end;
  B6770:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B6776, B6787, B6797, B6804, B6811, B6833, B6848, B6855, B6860, B6870, B6877, B6882, B6897, B6904, B6909, B6919, B6926, B6931, B6946, B6953, B6958, B6968, B6975, B6980, B6995, B7002, B7007, B7017, B7024, B7029, B7044, B7051, B7056, B7066, B7073, B7078, B7093, B7100, B7105, B7116, B7123, B7128, B7137;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6776: goto B6776;
      6787: goto B6787;
      6797: goto B6797;
      6804: goto B6804;
      6811: goto B6811;
      6833: goto B6833;
      6848: goto B6848;
      6855: goto B6855;
      6860: goto B6860;
      6870: goto B6870;
      6877: goto B6877;
      6882: goto B6882;
      6897: goto B6897;
      6904: goto B6904;
      6909: goto B6909;
      6919: goto B6919;
      6926: goto B6926;
      6931: goto B6931;
      6946: goto B6946;
      6953: goto B6953;
      6958: goto B6958;
      6968: goto B6968;
      6975: goto B6975;
      6980: goto B6980;
      6995: goto B6995;
      7002: goto B7002;
      7007: goto B7007;
      7017: goto B7017;
      7024: goto B7024;
      7029: goto B7029;
      7044: goto B7044;
      7051: goto B7051;
      7056: goto B7056;
      7066: goto B7066;
      7073: goto B7073;
      7078: goto B7078;
      7093: goto B7093;
      7100: goto B7100;
      7105: goto B7105;
      7116: goto B7116;
      7123: goto B7123;
      7128: goto B7128;
      7137: goto B7137;
    else D.Trap('invalid continuation') end;
  B6776:
    D.Reserve(6);
    v1 := D.Pool()+626;
    D.ResultWord(517);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 6787;
    D.Enter(57,D.Frame^);
    Exit;
  B6787:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 517);
    if v3=0 then begin D.Step(6811); goto B6811 end else begin D.Step(6797); goto B6797 end;
  B6797:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 6804;
    D.Enter(58,D.Frame^);
    Exit;
  B6804:
    D.Words[D.Global(3)] := 132353;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6811:
    v1 := D.Global(0)+0;
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+7);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Global(0)+0;
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Check(D.Frame^+7);
    D.Words[D.Check(D.Frame^+8)] := v7;
    D.Words[D.Check(D.Frame^+5)] := 4096;
    begin D.Step(6833); goto B6833 end;
  B6833:
    v1 := D.Token(0,1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (16777215);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6860); goto B6860 end else begin D.Step(6848); goto B6848 end;
  B6848:
    v1 := D.Pool()+613;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 6855;
    D.Enter(58,D.Frame^);
    Exit;
  B6855:
    D.Words[D.Global(3)] := 491;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6860:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    v3 := v2 and (255);
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(6882); goto B6882 end else begin D.Step(6870); goto B6870 end;
  B6870:
    v1 := D.Pool()+619;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 6877;
    D.Enter(58,D.Frame^);
    Exit;
  B6877:
    D.Words[D.Global(3)] := 61931;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6882:
    v1 := D.Token(0,2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (16777215);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6909); goto B6909 end else begin D.Step(6897); goto B6897 end;
  B6897:
    v1 := D.Pool()+613;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 6904;
    D.Enter(58,D.Frame^);
    Exit;
  B6904:
    D.Words[D.Global(3)] := 747;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6909:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    v3 := v2 and (255);
    v4 := Ord(v3 <> 2);
    if v4=0 then begin D.Step(6931); goto B6931 end else begin D.Step(6919); goto B6919 end;
  B6919:
    v1 := D.Pool()+619;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 6926;
    D.Enter(58,D.Frame^);
    Exit;
  B6926:
    D.Words[D.Global(3)] := 62187;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6931:
    v1 := D.Token(0,4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (16777215);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6958); goto B6958 end else begin D.Step(6946); goto B6946 end;
  B6946:
    v1 := D.Pool()+613;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 6953;
    D.Enter(58,D.Frame^);
    Exit;
  B6953:
    D.Words[D.Global(3)] := 1259;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6958:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    v3 := v2 and (255);
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(6980); goto B6980 end else begin D.Step(6968); goto B6968 end;
  B6968:
    v1 := D.Pool()+619;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 6975;
    D.Enter(58,D.Frame^);
    Exit;
  B6975:
    D.Words[D.Global(3)] := 62699;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6980:
    v1 := D.Token(0,8);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (16777215);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(7007); goto B7007 end else begin D.Step(6995); goto B6995 end;
  B6995:
    v1 := D.Pool()+613;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 7002;
    D.Enter(58,D.Frame^);
    Exit;
  B7002:
    D.Words[D.Global(3)] := 2283;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7007:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    v3 := v2 and (255);
    v4 := Ord(v3 <> 8);
    if v4=0 then begin D.Step(7029); goto B7029 end else begin D.Step(7017); goto B7017 end;
  B7017:
    v1 := D.Pool()+619;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 7024;
    D.Enter(58,D.Frame^);
    Exit;
  B7024:
    D.Words[D.Global(3)] := 63723;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7029:
    v1 := D.Token(0,15);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (16777215);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(7056); goto B7056 end else begin D.Step(7044); goto B7044 end;
  B7044:
    v1 := D.Pool()+613;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 7051;
    D.Enter(58,D.Frame^);
    Exit;
  B7051:
    D.Words[D.Global(3)] := 4075;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7056:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    v3 := v2 and (255);
    v4 := Ord(v3 <> 15);
    if v4=0 then begin D.Step(7078); goto B7078 end else begin D.Step(7066); goto B7066 end;
  B7066:
    v1 := D.Pool()+619;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 7073;
    D.Enter(58,D.Frame^);
    Exit;
  B7073:
    D.Words[D.Global(3)] := 65515;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7078:
    v1 := D.Token(0,16);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (16777215);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(7105); goto B7105 end else begin D.Step(7093); goto B7093 end;
  B7093:
    v1 := D.Pool()+613;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 7100;
    D.Enter(58,D.Frame^);
    Exit;
  B7100:
    D.Words[D.Global(3)] := 4331;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7105:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    v3 := v2 and (255);
    v4 := Ord(v3 <> 16);
    if v4=0 then begin D.Step(7128); goto B7128 end else begin D.Step(7116); goto B7116 end;
  B7116:
    v1 := D.Pool()+619;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 7123;
    D.Enter(58,D.Frame^);
    Exit;
  B7123:
    D.Words[D.Global(3)] := 61675;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6833); if D.Mask^ and 2<>0 then Exit; goto B6833 end else begin D.Step(7137); goto B7137 end;
  B7137:
    v1 := D.Global(0)+0;
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B7146, B7157, B7167, B7174, B7181, B7188, B7204, B7217, B7227, B7233, B7238, B7248, B7250, B7263, B7273, B7279, B7284, B7294, B7302;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7146: goto B7146;
      7157: goto B7157;
      7167: goto B7167;
      7174: goto B7174;
      7181: goto B7181;
      7188: goto B7188;
      7204: goto B7204;
      7217: goto B7217;
      7227: goto B7227;
      7233: goto B7233;
      7238: goto B7238;
      7248: goto B7248;
      7250: goto B7250;
      7263: goto B7263;
      7273: goto B7273;
      7279: goto B7279;
      7284: goto B7284;
      7294: goto B7294;
      7302: goto B7302;
    else D.Trap('invalid continuation') end;
  B7146:
    D.Reserve(6);
    v1 := D.Pool()+627;
    D.ResultWord(518);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 7157;
    D.Enter(57,D.Frame^);
    Exit;
  B7157:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 518);
    if v3=0 then begin D.Step(7181); goto B7181 end else begin D.Step(7167); goto B7167 end;
  B7167:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 7174;
    D.Enter(58,D.Frame^);
    Exit;
  B7174:
    D.Words[D.Global(3)] := 132609;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7181:
    v1 := D.ProcessBase^;
    v2 := LongInt(Int64(v1) + (6));
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 255;
    begin D.Step(7188); goto B7188 end;
  B7188:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (31);
    v3 := LongInt(RolDWord(Cardinal(1),v2 and 31));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := v4 and (31);
    v6 := LongInt(RolDWord(Cardinal(1),v5 and 31));
    D.Words[D.Check(D.Frame^+8)] := v6;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(7204); goto B7204 end;
  B7204:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    v4 := D.Pool()+630;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.ResultWord(480);
    PC := 7217;
    D.Enter(64,D.Frame^);
    Exit;
  B7217:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    v4 := v1 or (v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(7238); goto B7238 end else begin D.Step(7227); goto B7227 end;
  B7227:
    v1 := D.Pool()+632;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 7233;
    D.Enter(58,D.Frame^);
    Exit;
  B7233:
    D.Words[D.Global(3)] := 992;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7238:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(7204); if D.Mask^ and 2<>0 then Exit; goto B7204 end else begin D.Step(7248); goto B7248 end;
  B7248:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(7250); goto B7250 end;
  B7250:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] and not (1 shl v2);
    v4 := D.Pool()+636;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.ResultWord(737);
    PC := 7263;
    D.Enter(64,D.Frame^);
    Exit;
  B7263:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    v4 := v1 and not (v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(7284); goto B7284 end else begin D.Step(7273); goto B7273 end;
  B7273:
    v1 := D.Pool()+638;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 7279;
    D.Enter(58,D.Frame^);
    Exit;
  B7279:
    D.Words[D.Global(3)] := 1249;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7284:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(7250); if D.Mask^ and 2<>0 then Exit; goto B7250 end else begin D.Step(7294); goto B7294 end;
  B7294:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7188); if D.Mask^ and 2<>0 then Exit; goto B7188 end else begin D.Step(7302); goto B7302 end;
  B7302:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B7303, B7350, B7357, B7364, B7371, B7378, B7385, B7392, B7399, B7406, B7413, B7415, B7417, B7419;
  var v1, v2: LongInt;
  begin
    case PC of
      7303: goto B7303;
      7350: goto B7350;
      7357: goto B7357;
      7364: goto B7364;
      7371: goto B7371;
      7378: goto B7378;
      7385: goto B7385;
      7392: goto B7392;
      7399: goto B7399;
      7406: goto B7406;
      7413: goto B7413;
      7415: goto B7415;
      7417: goto B7417;
      7419: goto B7419;
    else D.Trap('invalid continuation') end;
  B7303:
    D.Words[D.Check(D.Frame^-17)] := 16;
    D.Words[D.Check(D.Frame^-33)] := 32;
    D.Words[D.Check(D.Frame^-65)] := 64;
    D.Words[D.Check(D.Frame^-129)] := 128;
    D.Words[D.Check(D.Frame^-241)] := 240;
    D.Words[D.Check(D.Frame^-242)] := 241;
    D.Words[D.Check(D.Frame^-243)] := 242;
    D.Words[D.Check(D.Frame^-245)] := 244;
    D.Words[D.Check(D.Frame^-249)] := 248;
    D.Words[D.Check(D.Frame^-256)] := 255;
    v1 := D.Words[D.Check(D.Frame^-17)];
    v2 := Ord(16 = v1);
    if v2=0 then begin D.Step(7415); goto B7415 end else begin D.Step(7350); goto B7350 end;
  B7350:
    v1 := D.Words[D.Check(D.Frame^-33)];
    v2 := Ord(32 = v1);
    if v2=0 then begin D.Step(7415); goto B7415 end else begin D.Step(7357); goto B7357 end;
  B7357:
    v1 := D.Words[D.Check(D.Frame^-65)];
    v2 := Ord(64 = v1);
    if v2=0 then begin D.Step(7415); goto B7415 end else begin D.Step(7364); goto B7364 end;
  B7364:
    v1 := D.Words[D.Check(D.Frame^-129)];
    v2 := Ord(128 = v1);
    if v2=0 then begin D.Step(7415); goto B7415 end else begin D.Step(7371); goto B7371 end;
  B7371:
    v1 := D.Words[D.Check(D.Frame^-241)];
    v2 := Ord(240 = v1);
    if v2=0 then begin D.Step(7415); goto B7415 end else begin D.Step(7378); goto B7378 end;
  B7378:
    v1 := D.Words[D.Check(D.Frame^-242)];
    v2 := Ord(241 = v1);
    if v2=0 then begin D.Step(7415); goto B7415 end else begin D.Step(7385); goto B7385 end;
  B7385:
    v1 := D.Words[D.Check(D.Frame^-243)];
    v2 := Ord(242 = v1);
    if v2=0 then begin D.Step(7415); goto B7415 end else begin D.Step(7392); goto B7392 end;
  B7392:
    v1 := D.Words[D.Check(D.Frame^-245)];
    v2 := Ord(244 = v1);
    if v2=0 then begin D.Step(7415); goto B7415 end else begin D.Step(7399); goto B7399 end;
  B7399:
    v1 := D.Words[D.Check(D.Frame^-249)];
    v2 := Ord(248 = v1);
    if v2=0 then begin D.Step(7415); goto B7415 end else begin D.Step(7406); goto B7406 end;
  B7406:
    v1 := D.Words[D.Check(D.Frame^-256)];
    v2 := Ord(255 = v1);
    if v2=0 then begin D.Step(7415); goto B7415 end else begin D.Step(7413); goto B7413 end;
  B7413:
    begin D.Step(7417); goto B7417 end;
  B7415:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7417:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7419:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B7420, B7436, B7446, B7453, B7460, B7463, B7465, B7467, B7474, B7478, B7486;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7420: goto B7420;
      7436: goto B7436;
      7446: goto B7446;
      7453: goto B7453;
      7460: goto B7460;
      7463: goto B7463;
      7465: goto B7465;
      7467: goto B7467;
      7474: goto B7474;
      7478: goto B7478;
      7486: goto B7486;
    else D.Trap('invalid continuation') end;
  B7420:
    D.Reserve(2);
    v1 := D.Reserve(256);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+642;
    D.ResultWord(519);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 7436;
    D.Enter(57,D.Frame^);
    Exit;
  B7436:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 519);
    if v3=0 then begin D.Step(7460); goto B7460 end else begin D.Step(7446); goto B7446 end;
  B7446:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 7453;
    D.Enter(58,D.Frame^);
    Exit;
  B7453:
    D.Words[D.Global(3)] := 132865;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7460:
    D.Words[D.Check(D.Frame^+4)] := 255;
    begin D.Step(7463); goto B7463 end;
  B7463:
    PC := 7465;
    D.Enter(72,D.Frame^);
    Exit;
  B7465:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7478); goto B7478 end else begin D.Step(7467); goto B7467 end;
  B7467:
    v1 := D.Pool()+645;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 7474;
    D.Enter(58,D.Frame^);
    Exit;
  B7474:
    D.Words[D.Global(3)] := 242;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7478:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7463); if D.Mask^ and 2<>0 then Exit; goto B7463 end else begin D.Step(7486); goto B7486 end;
  B7486:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B7487, B7496, B7502, B7504, B7507, B7512, B7516, B7530;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7487: goto B7487;
      7496: goto B7496;
      7502: goto B7502;
      7504: goto B7504;
      7507: goto B7507;
      7512: goto B7512;
      7516: goto B7516;
      7530: goto B7530;
    else D.Trap('invalid continuation') end;
  B7487:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(7502); goto B7502 end else begin D.Step(7496); goto B7496 end;
  B7496:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(-(Int64(v1)));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(-(Int64(v3)));
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(7502); goto B7502 end;
  B7502:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(7504); goto B7504 end;
  B7504:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(7530); goto B7530 end else begin D.Step(7507); goto B7507 end;
  B7507:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(7516); goto B7516 end else begin D.Step(7512); goto B7512 end;
  B7512:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(7516); goto B7516 end;
  B7516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(RolDWord(Cardinal(v4),1 and 31));
    v6 := v5 and not (1);
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(7504); if D.Mask^ and 2<>0 then Exit; goto B7504 end;
  B7530:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B7532, B7540, B7547, B7559, B7568, B7573, B7578, B7588, B7593, B7603, B7608, B7613, B7623, B7628, B7636, B7642, B7651, B7659, B7667;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7532: goto B7532;
      7540: goto B7540;
      7547: goto B7547;
      7559: goto B7559;
      7568: goto B7568;
      7573: goto B7573;
      7578: goto B7578;
      7588: goto B7588;
      7593: goto B7593;
      7603: goto B7603;
      7608: goto B7608;
      7613: goto B7613;
      7623: goto B7623;
      7628: goto B7628;
      7636: goto B7636;
      7642: goto B7642;
      7651: goto B7651;
      7659: goto B7659;
      7667: goto B7667;
    else D.Trap('invalid continuation') end;
  B7532:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(7540); goto B7540 end;
  B7540:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Abs(Int64(v1)));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Abs(Int64(v3)));
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(7559); goto B7559 end else begin D.Step(7547); goto B7547 end;
  B7547:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(RolDWord(Cardinal(v3),1 and 31));
    v5 := v4 and not (1);
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(7540); if D.Mask^ and 2<>0 then Exit; goto B7540 end;
  B7559:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 >= 0);
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(7603); goto B7603 end else begin D.Step(7568); goto B7568 end;
  B7568:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7588); goto B7588 end else begin D.Step(7573); goto B7573 end;
  B7573:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(7636); goto B7636 end else begin D.Step(7578); goto B7578 end;
  B7578:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7636); goto B7636 end;
  B7588:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(7636); goto B7636 end else begin D.Step(7593); goto B7593 end;
  B7593:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7636); goto B7636 end;
  B7603:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7623); goto B7623 end else begin D.Step(7608); goto B7608 end;
  B7608:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7636); goto B7636 end else begin D.Step(7613); goto B7613 end;
  B7613:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7636); goto B7636 end;
  B7623:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7636); goto B7636 end else begin D.Step(7628); goto B7628 end;
  B7628:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7636); goto B7636 end;
  B7636:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7667); goto B7667 end else begin D.Step(7642); goto B7642 end;
  B7642:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(7659); goto B7659 end else begin D.Step(7651); goto B7651 end;
  B7651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(7559); if D.Mask^ and 2<>0 then Exit; goto B7559 end;
  B7659:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 or (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(7559); if D.Mask^ and 2<>0 then Exit; goto B7559 end;
  B7667:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(191)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B7672, B7680, B7681, B7687, B7699, B7706, B7711, B7721, B7731, B7737, B7742, B7752, B7760, B7766, B7775, B7783, B7791;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7672: goto B7672;
      7680: goto B7680;
      7681: goto B7681;
      7687: goto B7687;
      7699: goto B7699;
      7706: goto B7706;
      7711: goto B7711;
      7721: goto B7721;
      7731: goto B7731;
      7737: goto B7737;
      7742: goto B7742;
      7752: goto B7752;
      7760: goto B7760;
      7766: goto B7766;
      7775: goto B7775;
      7783: goto B7783;
      7791: goto B7791;
    else D.Trap('invalid continuation') end;
  B7672:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(7680); goto B7680 end;
  B7680:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    begin D.Step(7681); goto B7681 end;
  B7681:
    v1 := D.Argument();
    v2 := LongInt(Abs(Int64(v1)));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Abs(Int64(v3)));
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(7699); goto B7699 end else begin D.Step(7687); goto B7687 end;
  B7687:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(RolDWord(Cardinal(v3),1 and 31));
    v5 := v4 and not (1);
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(7680); if D.Mask^ and 2<>0 then Exit; goto B7680 end;
  B7699:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Abs(Int64(v2)));
    v4 := LongInt(-(Int64(v3)));
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(7731); goto B7731 end else begin D.Step(7706); goto B7706 end;
  B7706:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7721); goto B7721 end else begin D.Step(7711); goto B7711 end;
  B7711:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7760); goto B7760 end;
  B7721:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7760); goto B7760 end;
  B7731:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Abs(Int64(v2)));
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(7760); goto B7760 end else begin D.Step(7737); goto B7737 end;
  B7737:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7752); goto B7752 end else begin D.Step(7742); goto B7742 end;
  B7742:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7760); goto B7760 end;
  B7752:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7760); goto B7760 end;
  B7760:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7791); goto B7791 end else begin D.Step(7766); goto B7766 end;
  B7766:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(7783); goto B7783 end else begin D.Step(7775); goto B7775 end;
  B7775:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(7699); if D.Mask^ and 2<>0 then Exit; goto B7699 end;
  B7783:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 or (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(7699); if D.Mask^ and 2<>0 then Exit; goto B7699 end;
  B7791:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(191)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B7796, B7804;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7796: goto B7796;
      7804: goto B7804;
    else D.Trap('invalid continuation') end;
  B7796:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7804;
    D.Enter(75,D.Frame^);
    Exit;
  B7804:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(191)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B7808, B7816;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7808: goto B7808;
      7816: goto B7816;
    else D.Trap('invalid continuation') end;
  B7808:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7816;
    D.Enter(76,D.Frame^);
    Exit;
  B7816:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(191)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B7820, B7833, B7841, B7845, B7849, B7855, B7859, B7865, B7871, B7877, B7881, B7884, B7886, B7893, B7896, B7904, B7908, B7912, B7918, B7922, B7928, B7934, B7937, B7940, B7944, B7947, B7949, B7956, B7959, B7967, B7971, B7975, B7981, B7985, B7991, B7997, B8003, B8007, B8010, B8012, B8019, B8022, B8031, B8035, B8039, B8045, B8049, B8055, B8062, B8068, B8072, B8075, B8077, B8084, B8087, B8096, B8100, B8104, B8110, B8114, B8120, B8127, B8133, B8137, B8140, B8142, B8149, B8159;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7820: goto B7820;
      7833: goto B7833;
      7841: goto B7841;
      7845: goto B7845;
      7849: goto B7849;
      7855: goto B7855;
      7859: goto B7859;
      7865: goto B7865;
      7871: goto B7871;
      7877: goto B7877;
      7881: goto B7881;
      7884: goto B7884;
      7886: goto B7886;
      7893: goto B7893;
      7896: goto B7896;
      7904: goto B7904;
      7908: goto B7908;
      7912: goto B7912;
      7918: goto B7918;
      7922: goto B7922;
      7928: goto B7928;
      7934: goto B7934;
      7937: goto B7937;
      7940: goto B7940;
      7944: goto B7944;
      7947: goto B7947;
      7949: goto B7949;
      7956: goto B7956;
      7959: goto B7959;
      7967: goto B7967;
      7971: goto B7971;
      7975: goto B7975;
      7981: goto B7981;
      7985: goto B7985;
      7991: goto B7991;
      7997: goto B7997;
      8003: goto B8003;
      8007: goto B8007;
      8010: goto B8010;
      8012: goto B8012;
      8019: goto B8019;
      8022: goto B8022;
      8031: goto B8031;
      8035: goto B8035;
      8039: goto B8039;
      8045: goto B8045;
      8049: goto B8049;
      8055: goto B8055;
      8062: goto B8062;
      8068: goto B8068;
      8072: goto B8072;
      8075: goto B8075;
      8077: goto B8077;
      8084: goto B8084;
      8087: goto B8087;
      8096: goto B8096;
      8100: goto B8100;
      8104: goto B8104;
      8110: goto B8110;
      8114: goto B8114;
      8120: goto B8120;
      8127: goto B8127;
      8133: goto B8133;
      8137: goto B8137;
      8140: goto B8140;
      8142: goto B8142;
      8149: goto B8149;
      8159: goto B8159;
    else D.Trap('invalid continuation') end;
  B7820:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+650;
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(47827);
    PC := 7833;
    D.Enter(64,D.Frame^);
    Exit;
  B7833:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) * (v2));
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7841;
    D.Enter(74,D.Frame^);
    Exit;
  B7841:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(7893); goto B7893 end else begin D.Step(7845); goto B7845 end;
  B7845:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7849;
    D.Enter(55,D.Frame^);
    Exit;
  B7849:
    v1 := D.Pool()+651;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 7855;
    D.Enter(50,D.Frame^);
    Exit;
  B7855:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7859;
    D.Enter(55,D.Frame^);
    Exit;
  B7859:
    v1 := D.Pool()+653;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 7865;
    D.Enter(50,D.Frame^);
    Exit;
  B7865:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) * (v2));
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 7871;
    D.Enter(55,D.Frame^);
    Exit;
  B7871:
    v1 := D.Pool()+654;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 7877;
    D.Enter(50,D.Frame^);
    Exit;
  B7877:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7881;
    D.Enter(74,D.Frame^);
    Exit;
  B7881:
    D.ResultWord(0);
    PC := 7884;
    D.Enter(55,D.Frame^);
    Exit;
  B7884:
    PC := 7886;
    D.Enter(52,D.Frame^);
    Exit;
  B7886:
    D.Words[D.Global(3)] := 133137;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7893:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(7956); goto B7956 end else begin D.Step(7896); goto B7896 end;
  B7896:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7904;
    D.Enter(75,D.Frame^);
    Exit;
  B7904:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(7956); goto B7956 end else begin D.Step(7908); goto B7908 end;
  B7908:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7912;
    D.Enter(55,D.Frame^);
    Exit;
  B7912:
    v1 := D.Pool()+669;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 7918;
    D.Enter(50,D.Frame^);
    Exit;
  B7918:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7922;
    D.Enter(55,D.Frame^);
    Exit;
  B7922:
    v1 := D.Pool()+671;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 7928;
    D.Enter(50,D.Frame^);
    Exit;
  B7928:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 7934;
    D.Enter(55,D.Frame^);
    Exit;
  B7934:
    v1 := D.Pool()+672;
    D.ResultWord(v1);
    begin D.Step(7937); goto B7937 end;
  B7937:
    D.ResultWord(10);
    PC := 7940;
    D.Enter(50,D.Frame^);
    Exit;
  B7940:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7944;
    D.Enter(75,D.Frame^);
    Exit;
  B7944:
    D.ResultWord(0);
    PC := 7947;
    D.Enter(55,D.Frame^);
    Exit;
  B7947:
    PC := 7949;
    D.Enter(52,D.Frame^);
    Exit;
  B7949:
    D.Words[D.Global(3)] := 133140;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7956:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(8019); goto B8019 end else begin D.Step(7959); goto B7959 end;
  B7959:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdMod);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7967;
    D.Enter(77,D.Frame^);
    Exit;
  B7967:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(8019); goto B8019 end else begin D.Step(7971); goto B7971 end;
  B7971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7975;
    D.Enter(55,D.Frame^);
    Exit;
  B7975:
    v1 := D.Pool()+675;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 7981;
    D.Enter(50,D.Frame^);
    Exit;
  B7981:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7985;
    D.Enter(55,D.Frame^);
    Exit;
  B7985:
    v1 := D.Pool()+677;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 7991;
    D.Enter(50,D.Frame^);
    Exit;
  B7991:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdMod);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 7997;
    D.Enter(55,D.Frame^);
    Exit;
  B7997:
    v1 := D.Pool()+678;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 8003;
    D.Enter(50,D.Frame^);
    Exit;
  B8003:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8007;
    D.Enter(77,D.Frame^);
    Exit;
  B8007:
    D.ResultWord(0);
    PC := 8010;
    D.Enter(55,D.Frame^);
    Exit;
  B8010:
    PC := 8012;
    D.Enter(52,D.Frame^);
    Exit;
  B8012:
    D.Words[D.Global(3)] := 133141;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8019:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(8084); goto B8084 end else begin D.Step(8022); goto B8022 end;
  B8022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdQuot);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8031;
    D.Enter(76,D.Frame^);
    Exit;
  B8031:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(8084); goto B8084 end else begin D.Step(8035); goto B8035 end;
  B8035:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8039;
    D.Enter(55,D.Frame^);
    Exit;
  B8039:
    v1 := D.Pool()+681;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 8045;
    D.Enter(50,D.Frame^);
    Exit;
  B8045:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8049;
    D.Enter(55,D.Frame^);
    Exit;
  B8049:
    v1 := D.Pool()+683;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 8055;
    D.Enter(50,D.Frame^);
    Exit;
  B8055:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdQuot);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 8062;
    D.Enter(55,D.Frame^);
    Exit;
  B8062:
    v1 := D.Pool()+684;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 8068;
    D.Enter(50,D.Frame^);
    Exit;
  B8068:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8072;
    D.Enter(76,D.Frame^);
    Exit;
  B8072:
    D.ResultWord(0);
    PC := 8075;
    D.Enter(55,D.Frame^);
    Exit;
  B8075:
    PC := 8077;
    D.Enter(52,D.Frame^);
    Exit;
  B8077:
    D.Words[D.Global(3)] := 133142;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8084:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(8149); goto B8149 end else begin D.Step(8087); goto B8087 end;
  B8087:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdRem);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8096;
    D.Enter(78,D.Frame^);
    Exit;
  B8096:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(8149); goto B8149 end else begin D.Step(8100); goto B8100 end;
  B8100:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8104;
    D.Enter(55,D.Frame^);
    Exit;
  B8104:
    v1 := D.Pool()+687;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 8110;
    D.Enter(50,D.Frame^);
    Exit;
  B8110:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8114;
    D.Enter(55,D.Frame^);
    Exit;
  B8114:
    v1 := D.Pool()+689;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 8120;
    D.Enter(50,D.Frame^);
    Exit;
  B8120:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdRem);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 8127;
    D.Enter(55,D.Frame^);
    Exit;
  B8127:
    v1 := D.Pool()+690;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 8133;
    D.Enter(50,D.Frame^);
    Exit;
  B8133:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8137;
    D.Enter(78,D.Frame^);
    Exit;
  B8137:
    D.ResultWord(0);
    PC := 8140;
    D.Enter(55,D.Frame^);
    Exit;
  B8140:
    PC := 8142;
    D.Enter(52,D.Frame^);
    Exit;
  B8142:
    D.Words[D.Global(3)] := 133143;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8149:
    v1 := D.Pool()+693;
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(34953);
    PC := 8159;
    D.Enter(64,D.Frame^);
    Exit;
  B8159:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B8160, B8171, B8181, B8188, B8195, B8204, B8214, B8218, B8222, B8226, B8231, B8237, B8242, B8247, B8250, B8252, B8258, B8264, B8270, B8277, B8284, B8291, B8299, B8307, B8315, B8322, B8329, B8336, B8346;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8160: goto B8160;
      8171: goto B8171;
      8181: goto B8181;
      8188: goto B8188;
      8195: goto B8195;
      8204: goto B8204;
      8214: goto B8214;
      8218: goto B8218;
      8222: goto B8222;
      8226: goto B8226;
      8231: goto B8231;
      8237: goto B8237;
      8242: goto B8242;
      8247: goto B8247;
      8250: goto B8250;
      8252: goto B8252;
      8258: goto B8258;
      8264: goto B8264;
      8270: goto B8270;
      8277: goto B8277;
      8284: goto B8284;
      8291: goto B8291;
      8299: goto B8299;
      8307: goto B8307;
      8315: goto B8315;
      8322: goto B8322;
      8329: goto B8329;
      8336: goto B8336;
      8346: goto B8346;
    else D.Trap('invalid continuation') end;
  B8160:
    D.Reserve(7);
    v1 := D.Pool()+698;
    D.ResultWord(520);
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 8171;
    D.Enter(57,D.Frame^);
    Exit;
  B8171:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 520);
    if v3=0 then begin D.Step(8195); goto B8195 end else begin D.Step(8181); goto B8181 end;
  B8181:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 8188;
    D.Enter(58,D.Frame^);
    Exit;
  B8188:
    D.Words[D.Global(3)] := 133121;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8195:
    v1 := D.ProcessBase^;
    v2 := LongInt(Int64(v1) + (6));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Mask^;
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+10)] := 80;
    begin D.Step(8204); goto B8204 end;
  B8204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := v1 and not (v2);
    D.Mask^ := v3;
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 8214;
    D.Enter(79,D.Frame^);
    Exit;
  B8214:
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 8218;
    D.Enter(79,D.Frame^);
    Exit;
  B8218:
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 8222;
    D.Enter(79,D.Frame^);
    Exit;
  B8222:
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 8226;
    D.Enter(79,D.Frame^);
    Exit;
  B8226:
    v1 := LongInt(-(Int64(3)));
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 8231;
    D.Enter(79,D.Frame^);
    Exit;
  B8231:
    v1 := LongInt(-(Int64(3)));
    v2 := LongInt(-(Int64(3)));
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8237;
    D.Enter(79,D.Frame^);
    Exit;
  B8237:
    v1 := LongInt(-(Int64(3)));
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8242;
    D.Enter(79,D.Frame^);
    Exit;
  B8242:
    v1 := LongInt(-(Int64(3)));
    D.ResultWord(3);
    D.ResultWord(v1);
    PC := 8247;
    D.Enter(79,D.Frame^);
    Exit;
  B8247:
    v1 := LongInt(-(Int64(3)));
    D.ResultWord(v1);
    D.ResultWord(3);
    begin D.Step(8250); goto B8250 end;
  B8250:
    PC := 8252;
    D.Enter(79,D.Frame^);
    Exit;
  B8252:
    D.ResultWord(334);
    D.ResultWord(13);
    PC := 8258;
    D.Enter(79,D.Frame^);
    Exit;
  B8258:
    D.ResultWord(777);
    D.ResultWord(7);
    PC := 8264;
    D.Enter(79,D.Frame^);
    Exit;
  B8264:
    D.ResultWord(7);
    D.ResultWord(777);
    PC := 8270;
    D.Enter(79,D.Frame^);
    Exit;
  B8270:
    v1 := LongInt(-(Int64(13)));
    D.ResultWord(334);
    D.ResultWord(v1);
    PC := 8277;
    D.Enter(79,D.Frame^);
    Exit;
  B8277:
    v1 := LongInt(-(Int64(7)));
    D.ResultWord(777);
    D.ResultWord(v1);
    PC := 8284;
    D.Enter(79,D.Frame^);
    Exit;
  B8284:
    v1 := LongInt(-(Int64(777)));
    D.ResultWord(7);
    D.ResultWord(v1);
    PC := 8291;
    D.Enter(79,D.Frame^);
    Exit;
  B8291:
    v1 := LongInt(-(Int64(334)));
    v2 := LongInt(-(Int64(13)));
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8299;
    D.Enter(79,D.Frame^);
    Exit;
  B8299:
    v1 := LongInt(-(Int64(777)));
    v2 := LongInt(-(Int64(7)));
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8307;
    D.Enter(79,D.Frame^);
    Exit;
  B8307:
    v1 := LongInt(-(Int64(7)));
    v2 := LongInt(-(Int64(777)));
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8315;
    D.Enter(79,D.Frame^);
    Exit;
  B8315:
    v1 := LongInt(-(Int64(334)));
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 8322;
    D.Enter(79,D.Frame^);
    Exit;
  B8322:
    v1 := LongInt(-(Int64(777)));
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 8329;
    D.Enter(79,D.Frame^);
    Exit;
  B8329:
    v1 := LongInt(-(Int64(7)));
    D.ResultWord(v1);
    D.ResultWord(777);
    PC := 8336;
    D.Enter(79,D.Frame^);
    Exit;
  B8336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8204); if D.Mask^ and 2<>0 then Exit; goto B8204 end else begin D.Step(8346); goto B8346 end;
  B8346:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B8347;
  begin
    case PC of
      8347: goto B8347;
    else D.Trap('invalid continuation') end;
  B8347:
    D.Words[D.Global(2)] := 768;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B8354;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      8354: goto B8354;
    else D.Trap('invalid continuation') end;
  B8354:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := v5 and (16777215);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(D.Frame^+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.Words[D.Check(Int64(v15)+2)] := v17;
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Mask^;
    D.Words[D.Check(Int64(v18)+3)] := v19;
    v20 := D.Words[D.Check(D.Frame^+8)];
    v21 := LongInt(Int64(v20)+16);
    D.Words[D.Check(Int64(v20)+1)] := v21;
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := LongInt(Int64(v22)+21);
    D.Words[D.Check(Int64(v22)+4)] := v23;
    v24 := D.Words[D.Check(D.Frame^+8)];
    v25 := D.Words[D.Check(Int64(v24)+4)];
    v26 := LongInt(Int64(v25) - (1));
    D.Words[D.Check(D.Frame^+6)] := v26;
    D.Words[D.Check(Int64(v26)+0)] := 0;
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := LongInt(Int64(v27) + (v28));
    v30 := LongInt(Int64(v29) - (1));
    D.Words[D.Check(Int64(v27)+5)] := v30;
    v31 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v31)+6)] := 0;
    v32 := D.Words[D.Check(D.Frame^+4)];
    v33 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v32)+0)] := v33;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B8425;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      8425: goto B8425;
    else D.Trap('invalid continuation') end;
  B8425:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Mask^;
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := v4 and not (3);
    D.Mask^ := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(192)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Global(193)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    v13 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Global(194)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v16)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^+8)];
    D.Mask^ := v18;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B8464;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8464: goto B8464;
    else D.Trap('invalid continuation') end;
  B8464:
    D.Reserve(2);
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    v3 := D.Words[D.Global(192)];
    v4 := LongInt(Int64(v3) + (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(193)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Global(194)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B8491, B8501;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8491: goto B8491;
      8501: goto B8501;
    else D.Trap('invalid continuation') end;
  B8491:
    v1 := D.Words[D.Global(195)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Global(197)] := v2;
    v3 := D.Global(0)+196;
    v4 := D.Global(0)+195;
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8501;
    D.TransferProcess();
    Exit;
  B8501:
    begin D.Step(8491); if D.Mask^ and 2<>0 then Exit; goto B8491 end;
  end;
  procedure Routine86;
  label B8503, B8525, B8531, B8534, B8541;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      8503: goto B8503;
      8525: goto B8525;
      8531: goto B8531;
      8534: goto B8534;
      8541: goto B8541;
    else D.Trap('invalid continuation') end;
  B8503:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Mask^;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := v4 and not (3);
    D.Mask^ := v5;
    v6 := D.Token(0,85);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Global(0)+196;
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 8525;
    D.Enter(82,D.Frame^);
    Exit;
  B8525:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 63);
    if v2=0 then begin D.Step(8534); goto B8534 end else begin D.Step(8531); goto B8531 end;
  B8531:
    D.Words[D.Check(D.Frame^+6)] := 63;
    begin D.Step(8534); goto B8534 end;
  B8534:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Global(0)+196;
    v3 := D.Global(0)+195;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8541;
    D.Enter(83,D.Frame^);
    Exit;
  B8541:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B8544, B8548, B8554, B8557;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8544: goto B8544;
      8548: goto B8548;
      8554: goto B8554;
      8557: goto B8557;
    else D.Trap('invalid continuation') end;
  B8544:
    D.Reserve(1);
    PC := 8548;
    D.Enter(84,D.Frame^);
    Exit;
  B8548:
    v1 := D.Words[D.Global(197)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(8557); goto B8557 end else begin D.Step(8554); goto B8554 end;
  B8554:
    v1 := LongInt(-(Int64(1)));
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8557:
    v1 := D.Words[D.Global(197)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(-(Int64(1)));
    D.Words[D.Global(197)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B8566, B8579, B8586, B8591, B8599, B8606, B8611, B8616;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8566: goto B8566;
      8579: goto B8579;
      8586: goto B8586;
      8591: goto B8591;
      8599: goto B8599;
      8606: goto B8606;
      8611: goto B8611;
      8616: goto B8616;
    else D.Trap('invalid continuation') end;
  B8566:
    v1 := D.Words[D.Global(199)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(199)] := v2;
    v3 := D.Words[D.Global(198)];
    v4 := D.Words[D.Global(199)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(8591); goto B8591 end else begin D.Step(8579); goto B8579 end;
  B8579:
    v1 := D.Pool()+702;
    D.ResultWord(v1);
    D.ResultWord(25);
    PC := 8586;
    D.Enter(58,D.Frame^);
    Exit;
  B8586:
    D.Words[D.Global(3)] := 644;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8591:
    v1 := D.Words[D.Global(201)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 255);
    if v3=0 then begin D.Step(8611); goto B8611 end else begin D.Step(8599); goto B8599 end;
  B8599:
    v1 := D.Pool()+709;
    D.ResultWord(v1);
    D.ResultWord(28);
    PC := 8606;
    D.Enter(58,D.Frame^);
    Exit;
  B8606:
    D.Words[D.Global(3)] := 900;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8611:
    v1 := D.Global(0)+200;
    v2 := D.Global(0)+195;
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8616;
    D.TransferProcess();
    Exit;
  B8616:
    begin D.Step(8566); if D.Mask^ and 2<>0 then Exit; goto B8566 end;
  end;
  procedure Routine89;
  label B8618, B8634, B8644, B8651, B8658, B8679, B8687, B8695, B8703, B8712, B8719, B8726, B8731, B8736, B8744, B8748;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      8618: goto B8618;
      8634: goto B8634;
      8644: goto B8644;
      8651: goto B8651;
      8658: goto B8658;
      8679: goto B8679;
      8687: goto B8687;
      8695: goto B8695;
      8703: goto B8703;
      8712: goto B8712;
      8719: goto B8719;
      8726: goto B8726;
      8731: goto B8731;
      8736: goto B8736;
      8744: goto B8744;
      8748: goto B8748;
    else D.Trap('invalid continuation') end;
  B8618:
    D.Reserve(3);
    v1 := D.Reserve(256);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+717;
    D.ResultWord(769);
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 8634;
    D.Enter(57,D.Frame^);
    Exit;
  B8634:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 769);
    if v3=0 then begin D.Step(8658); goto B8658 end else begin D.Step(8644); goto B8644 end;
  B8644:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 8651;
    D.Enter(58,D.Frame^);
    Exit;
  B8651:
    D.Words[D.Global(3)] := 196865;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8658:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := v1 or (v2);
    v4 := v3 and not (3);
    D.Mask^ := v4;
    v5 := D.Token(0,88);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Global(0)+200;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(256);
    D.ResultWord(v7);
    PC := 8679;
    D.Enter(82,D.Frame^);
    Exit;
  B8679:
    v1 := D.Global(0)+200;
    v2 := D.Global(0)+195;
    D.ResultWord(63);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8687;
    D.Enter(83,D.Frame^);
    Exit;
  B8687:
    v1 := D.ProcessBase^;
    v2 := LongInt(Int64(v1) + (6));
    D.Words[D.Global(201)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 16;
    begin D.Step(8695); goto B8695 end;
  B8695:
    D.Words[D.Global(198)] := 255;
    D.Words[D.Global(199)] := 255;
    begin D.Step(8703); goto B8703 end;
  B8703:
    v1 := D.Words[D.Global(198)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(198)] := v2;
    PC := 8712;
    D.Interrupt(255);
    Exit;
  B8712:
    v1 := D.Words[D.Global(198)];
    v2 := D.Words[D.Global(199)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(8731); goto B8731 end else begin D.Step(8719); goto B8719 end;
  B8719:
    v1 := D.Pool()+720;
    D.ResultWord(v1);
    D.ResultWord(34);
    PC := 8726;
    D.Enter(58,D.Frame^);
    Exit;
  B8726:
    D.Words[D.Global(3)] := 388;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8731:
    v1 := D.Words[D.Global(198)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8703); if D.Mask^ and 2<>0 then Exit; goto B8703 end else begin D.Step(8736); goto B8736 end;
  B8736:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8695); if D.Mask^ and 2<>0 then Exit; goto B8695 end else begin D.Step(8744); goto B8744 end;
  B8744:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    PC := 8748;
    D.Enter(84,D.Frame^);
    Exit;
  B8748:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B8749, B8757;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8749: goto B8749;
      8757: goto B8757;
    else D.Trap('invalid continuation') end;
  B8749:
    v1 := D.Global(0)+202;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(0)+200;
    v3 := D.Global(0)+195;
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8757;
    D.TransferProcess();
    Exit;
  B8757:
    begin D.Step(8749); if D.Mask^ and 2<>0 then Exit; goto B8749 end;
  end;
  procedure Routine91;
  label B8759, B8775, B8785, B8792, B8799, B8816, B8823, B8830, B8834, B8841, B8846, B8853, B8858, B8863, B8869, B8874, B8877, B8884, B8890, B8894;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8759: goto B8759;
      8775: goto B8775;
      8785: goto B8785;
      8792: goto B8792;
      8799: goto B8799;
      8816: goto B8816;
      8823: goto B8823;
      8830: goto B8830;
      8834: goto B8834;
      8841: goto B8841;
      8846: goto B8846;
      8853: goto B8853;
      8858: goto B8858;
      8863: goto B8863;
      8869: goto B8869;
      8874: goto B8874;
      8877: goto B8877;
      8884: goto B8884;
      8890: goto B8890;
      8894: goto B8894;
    else D.Trap('invalid continuation') end;
  B8759:
    D.Reserve(3);
    v1 := D.Reserve(256);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+729;
    D.ResultWord(770);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 8775;
    D.Enter(57,D.Frame^);
    Exit;
  B8775:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 770);
    if v3=0 then begin D.Step(8799); goto B8799 end else begin D.Step(8785); goto B8785 end;
  B8785:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 8792;
    D.Enter(58,D.Frame^);
    Exit;
  B8792:
    D.Words[D.Global(3)] := 197121;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8799:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    v3 := D.Token(0,90);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Global(0)+200;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(256);
    D.ResultWord(v5);
    PC := 8816;
    D.Enter(82,D.Frame^);
    Exit;
  B8816:
    v1 := D.Global(0)+200;
    v2 := D.Global(0)+195;
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8823;
    D.Enter(83,D.Frame^);
    Exit;
  B8823:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 or (2);
    D.Mask^ := v2;
    D.Words[D.Global(202)] := 0;
    begin D.Step(8830); goto B8830 end;
  B8830:
    D.Words[D.Check(D.Frame^+5)] := 51200;
    begin D.Step(8834); goto B8834 end;
  B8834:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8834); if D.Mask^ and 2<>0 then Exit; goto B8834 end else begin D.Step(8841); goto B8841 end;
  B8841:
    v1 := D.Words[D.Global(202)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8863); goto B8863 end else begin D.Step(8846); goto B8846 end;
  B8846:
    v1 := D.Pool()+731;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 8853;
    D.Enter(58,D.Frame^);
    Exit;
  B8853:
    D.Words[D.Global(3)] := 644;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8858:
    v1 := D.Global(0)+202;
    Inc(D.Words[D.Check(v1)],100);
    begin D.Step(8863); goto B8863 end;
  B8863:
    v1 := D.Pool()+737;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 8869;
    D.Enter(50,D.Frame^);
    Exit;
  B8869:
    v1 := D.Words[D.Global(202)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8874;
    D.Enter(55,D.Frame^);
    Exit;
  B8874:
    D.ResultWord(13);
    PC := 8877;
    D.Enter(51,D.Frame^);
    Exit;
  B8877:
    v1 := D.Words[D.Global(202)];
    v2 := Ord(v1 > 250);
    if v2=0 then begin D.Step(8830); if D.Mask^ and 2<>0 then Exit; goto B8830 end else begin D.Step(8884); goto B8884 end;
  B8884:
    v1 := D.Pool()+739;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 8890;
    D.Enter(50,D.Frame^);
    Exit;
  B8890:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    PC := 8894;
    D.Enter(84,D.Frame^);
    Exit;
  B8894:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B8895;
  begin
    case PC of
      8895: goto B8895;
    else D.Trap('invalid continuation') end;
  B8895:
    D.Words[D.Global(2)] := 1024;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B8902, B8918, B8928, B8935, B8942;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8902: goto B8902;
      8918: goto B8918;
      8928: goto B8928;
      8935: goto B8935;
      8942: goto B8942;
    else D.Trap('invalid continuation') end;
  B8902:
    D.Reserve(4);
    v1 := D.Reserve(128);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+743;
    D.ResultWord(1025);
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 8918;
    D.Enter(57,D.Frame^);
    Exit;
  B8918:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 1025);
    if v3=0 then begin D.Step(8942); goto B8942 end else begin D.Step(8928); goto B8928 end;
  B8928:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 8935;
    D.Enter(58,D.Frame^);
    Exit;
  B8935:
    D.Words[D.Global(3)] := 262401;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8942:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B8943, B8958, B8968, B8975, B8982, B8995, B9002, B9007, B9009, B9013, B9020, B9025, B9028, B9035, B9041, B9043, B9047, B9054, B9059, B9062, B9069, B9074, B9076, B9081, B9088, B9093, B9103, B9109, B9111, B9116, B9123, B9128, B9139;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8943: goto B8943;
      8958: goto B8958;
      8968: goto B8968;
      8975: goto B8975;
      8982: goto B8982;
      8995: goto B8995;
      9002: goto B9002;
      9007: goto B9007;
      9009: goto B9009;
      9013: goto B9013;
      9020: goto B9020;
      9025: goto B9025;
      9028: goto B9028;
      9035: goto B9035;
      9041: goto B9041;
      9043: goto B9043;
      9047: goto B9047;
      9054: goto B9054;
      9059: goto B9059;
      9062: goto B9062;
      9069: goto B9069;
      9074: goto B9074;
      9076: goto B9076;
      9081: goto B9081;
      9088: goto B9088;
      9093: goto B9093;
      9103: goto B9103;
      9109: goto B9109;
      9111: goto B9111;
      9116: goto B9116;
      9123: goto B9123;
      9128: goto B9128;
      9139: goto B9139;
    else D.Trap('invalid continuation') end;
  B8943:
    D.Reserve(3);
    v1 := D.Reserve(128);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+748;
    D.ResultWord(1026);
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 8958;
    D.Enter(57,D.Frame^);
    Exit;
  B8958:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 1026);
    if v3=0 then begin D.Step(8982); goto B8982 end else begin D.Step(8968); goto B8968 end;
  B8968:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 8975;
    D.Enter(58,D.Frame^);
    Exit;
  B8975:
    D.Words[D.Global(3)] := 262657;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8982:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := v1 or (v2);
    v4 := v3 and not (3);
    D.Mask^ := v4;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(8995); goto B8995 end;
  B8995:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(74);
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 9002;
    D.Enter(86,D.Frame^);
    Exit;
  B9002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9007;
    if (v1<0) or (v1>256) then D.Interrupt($4A);
    Exit;
  B9007:
    PC := 9009;
    D.Enter(87,D.Frame^);
    Exit;
  B9009:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(9028); goto B9028 end else begin D.Step(9013); goto B9013 end;
  B9013:
    v1 := D.Pool()+751;
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 9020;
    D.Enter(58,D.Frame^);
    Exit;
  B9020:
    D.Words[D.Global(3)] := 455;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9025:
    D.SaveValues();
    v1 := D.Take();
    D.Release(v1);
    begin D.Step(9028); goto B9028 end;
  B9028:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(74);
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 9035;
    D.Enter(86,D.Frame^);
    Exit;
  B9035:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9041;
    if (v1<0) or (v1>256) then D.Interrupt($4A);
    Exit;
  B9041:
    PC := 9043;
    D.Enter(87,D.Frame^);
    Exit;
  B9043:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(9062); goto B9062 end else begin D.Step(9047); goto B9047 end;
  B9047:
    v1 := D.Pool()+759;
    D.ResultWord(v1);
    D.ResultWord(30);
    PC := 9054;
    D.Enter(58,D.Frame^);
    Exit;
  B9054:
    D.Words[D.Global(3)] := 710;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9059:
    D.SaveValues();
    v1 := D.Take();
    D.Release(v1);
    begin D.Step(9062); goto B9062 end;
  B9062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(74);
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 9069;
    D.Enter(86,D.Frame^);
    Exit;
  B9069:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(256);
    PC := 9074;
    if (256<0) or (256>v1) then D.Interrupt($4A);
    Exit;
  B9074:
    PC := 9076;
    D.Enter(87,D.Frame^);
    Exit;
  B9076:
    v1 := D.Argument();
    v2 := Ord(v1 <> 74);
    if v2=0 then begin D.Step(9093); goto B9093 end else begin D.Step(9081); goto B9081 end;
  B9081:
    v1 := D.Pool()+767;
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 9088;
    D.Enter(58,D.Frame^);
    Exit;
  B9088:
    D.Words[D.Global(3)] := 967;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9093:
    D.SaveValues();
    v1 := D.Take();
    D.Release(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(74);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 9103;
    D.Enter(86,D.Frame^);
    Exit;
  B9103:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(256);
    PC := 9109;
    if (256<0) or (256>v1) then D.Interrupt($4A);
    Exit;
  B9109:
    PC := 9111;
    D.Enter(87,D.Frame^);
    Exit;
  B9111:
    v1 := D.Argument();
    v2 := Ord(v1 <> 74);
    if v2=0 then begin D.Step(9128); goto B9128 end else begin D.Step(9116); goto B9116 end;
  B9116:
    v1 := D.Pool()+774;
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 9123;
    D.Enter(58,D.Frame^);
    Exit;
  B9123:
    D.Words[D.Global(3)] := 1222;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9128:
    D.SaveValues();
    v1 := D.Take();
    D.Release(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8995); if D.Mask^ and 2<>0 then Exit; goto B8995 end else begin D.Step(9139); goto B9139 end;
  B9139:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B9142, B9153, B9163, B9170, B9177, B9181, B9183, B9185, B9187, B9189, B9194, B9202, B9205, B9213, B9216, B9224, B9227, B9235, B9240, B9249, B9254, B9259, B9263, B9265, B9268, B9274, B9278, B9280, B9283, B9293, B9299, B9303, B9311, B9317, B9321, B9329, B9337, B9345, B9353, B9361;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      9142: goto B9142;
      9153: goto B9153;
      9163: goto B9163;
      9170: goto B9170;
      9177: goto B9177;
      9181: goto B9181;
      9183: goto B9183;
      9185: goto B9185;
      9187: goto B9187;
      9189: goto B9189;
      9194: goto B9194;
      9202: goto B9202;
      9205: goto B9205;
      9213: goto B9213;
      9216: goto B9216;
      9224: goto B9224;
      9227: goto B9227;
      9235: goto B9235;
      9240: goto B9240;
      9249: goto B9249;
      9254: goto B9254;
      9259: goto B9259;
      9263: goto B9263;
      9265: goto B9265;
      9268: goto B9268;
      9274: goto B9274;
      9278: goto B9278;
      9280: goto B9280;
      9283: goto B9283;
      9293: goto B9293;
      9299: goto B9299;
      9303: goto B9303;
      9311: goto B9311;
      9317: goto B9317;
      9321: goto B9321;
      9329: goto B9329;
      9337: goto B9337;
      9345: goto B9345;
      9353: goto B9353;
      9361: goto B9361;
    else D.Trap('invalid continuation') end;
  B9142:
    D.Reserve(9);
    v1 := D.Pool()+781;
    D.ResultWord(1027);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 9153;
    D.Enter(57,D.Frame^);
    Exit;
  B9153:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 1027);
    if v3=0 then begin D.Step(9177); goto B9177 end else begin D.Step(9163); goto B9163 end;
  B9163:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 9170;
    D.Enter(58,D.Frame^);
    Exit;
  B9170:
    D.Words[D.Global(3)] := 262913;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9177:
    D.Words[D.Check(D.Frame^+4)] := 1024;
    begin D.Step(9181); goto B9181 end;
  B9181:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(9183); goto B9183 end;
  B9183:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(9185); goto B9185 end;
  B9185:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(9187); goto B9187 end;
  B9187:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(9189); goto B9189 end;
  B9189:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(9202); goto B9202 end else begin D.Step(9194); goto B9194 end;
  B9194:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 or (-2130640639);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(9202); goto B9202 end;
  B9202:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(9213); goto B9213 end else begin D.Step(9205); goto B9205 end;
  B9205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 or (33686018);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(9213); goto B9213 end;
  B9213:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(9224); goto B9224 end else begin D.Step(9216); goto B9216 end;
  B9216:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 or (134479940);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(9224); goto B9224 end;
  B9224:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(9235); goto B9235 end else begin D.Step(9227); goto B9227 end;
  B9227:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 or (537395240);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(9235); goto B9235 end;
  B9235:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(9249); goto B9249 end else begin D.Step(9240); goto B9240 end;
  B9240:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := LongInt(-(Int64(1)));
    v3 := v1 xor (v2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(9254); goto B9254 end;
  B9249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(-(Int64(1)));
    v3 := v1 xor (v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(9254); goto B9254 end;
  B9254:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and not (v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(9263); goto B9263 end end else begin D.Step(9259); goto B9259 end;
  B9259:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 and not (v2);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(9263); goto B9263 end;
  B9263:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9268); goto B9268 end end else begin D.Step(9265); goto B9265 end;
  B9265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(9268); goto B9268 end;
  B9268:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v2 and not (v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(9278); goto B9278 end end else begin D.Step(9274); goto B9274 end;
  B9274:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and not (v2);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(9278); goto B9278 end;
  B9278:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9283); goto B9283 end end else begin D.Step(9280); goto B9280 end;
  B9280:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(9283); goto B9283 end;
  B9283:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v3 and not (v2);
    v5 := Ord(v4=0);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(9303); goto B9303 end else begin D.Step(9293); goto B9293 end;
  B9293:
    v1 := D.Pool()+784;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 9299;
    D.Enter(58,D.Frame^);
    Exit;
  B9299:
    D.Words[D.Global(3)] := 227;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and not (v2);
    v4 := Ord(v3=0);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(9321); goto B9321 end else begin D.Step(9311); goto B9311 end;
  B9311:
    v1 := D.Pool()+788;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 9317;
    D.Enter(58,D.Frame^);
    Exit;
  B9317:
    D.Words[D.Global(3)] := 226;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9321:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(9189); if D.Mask^ and 2<>0 then Exit; goto B9189 end else begin D.Step(9329); goto B9329 end;
  B9329:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(9187); if D.Mask^ and 2<>0 then Exit; goto B9187 end else begin D.Step(9337); goto B9337 end;
  B9337:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(9185); if D.Mask^ and 2<>0 then Exit; goto B9185 end else begin D.Step(9345); goto B9345 end;
  B9345:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(9183); if D.Mask^ and 2<>0 then Exit; goto B9183 end else begin D.Step(9353); goto B9353 end;
  B9353:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9181); if D.Mask^ and 2<>0 then Exit; goto B9181 end else begin D.Step(9361); goto B9361 end;
  B9361:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B9362, B9379, B9389, B9396, B9403, B9407, B9419, B9421, B9433, B9451, B9456, B9459, B9462, B9475, B9490, B9493, B9495, B9501, B9505, B9507, B9525, B9530, B9537, B9539, B9559, B9564, B9569, B9575, B9581, B9584, B9589, B9593, B9596;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      9362: goto B9362;
      9379: goto B9379;
      9389: goto B9389;
      9396: goto B9396;
      9403: goto B9403;
      9407: goto B9407;
      9419: goto B9419;
      9421: goto B9421;
      9433: goto B9433;
      9451: goto B9451;
      9456: goto B9456;
      9459: goto B9459;
      9462: goto B9462;
      9475: goto B9475;
      9490: goto B9490;
      9493: goto B9493;
      9495: goto B9495;
      9501: goto B9501;
      9505: goto B9505;
      9507: goto B9507;
      9525: goto B9525;
      9530: goto B9530;
      9537: goto B9537;
      9539: goto B9539;
      9559: goto B9559;
      9564: goto B9564;
      9569: goto B9569;
      9575: goto B9575;
      9581: goto B9581;
      9584: goto B9584;
      9589: goto B9589;
      9593: goto B9593;
      9596: goto B9596;
    else D.Trap('invalid continuation') end;
  B9362:
    D.Reserve(11);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Pool()+792;
    D.ResultWord(1028);
    D.ResultWord(v3);
    D.ResultWord(11);
    PC := 9379;
    D.Enter(57,D.Frame^);
    Exit;
  B9379:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 1028);
    if v3=0 then begin D.Step(9403); goto B9403 end else begin D.Step(9389); goto B9389 end;
  B9389:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 9396;
    D.Enter(58,D.Frame^);
    Exit;
  B9396:
    D.Words[D.Global(3)] := 263169;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9403:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(9407); goto B9407 end;
  B9407:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 8);
    if v5=0 then begin D.Step(9407); if D.Mask^ and 2<>0 then Exit; goto B9407 end else begin D.Step(9419); goto B9419 end;
  B9419:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(9421); goto B9421 end;
  B9421:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 8);
    if v5=0 then begin D.Step(9421); if D.Mask^ and 2<>0 then Exit; goto B9421 end else begin D.Step(9433); goto B9433 end;
  B9433:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v4=0);
    v6 := Ord(v3=0);
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Bytes[D.ByteIndex(v7,0)];
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Bytes[D.ByteIndex(v9,0)];
    D.Words[D.Check(D.Frame^+14)] := v10;
    begin D.Step(9451); goto B9451 end;
  B9451:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9475); goto B9475 end else begin D.Step(9456); goto B9456 end;
  B9456:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(9475); goto B9475 end else begin D.Step(9459); goto B9459 end;
  B9459:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(9475); goto B9475 end else begin D.Step(9462); goto B9462 end;
  B9462:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Words[D.Check(D.Frame^+14)] := v7;
    begin D.Step(9451); if D.Mask^ and 2<>0 then Exit; goto B9451 end;
  B9475:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := Ord(v7=0);
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := Ord(v9 <> v10);
    if v11<>0 then begin D.ResultWord(1); begin D.Step(9493); goto B9493 end end else begin D.Step(9490); goto B9490 end;
  B9490:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(9493); goto B9493 end;
  B9493:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9505); goto B9505 end else begin D.Step(9495); goto B9495 end;
  B9495:
    v1 := D.Pool()+795;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 9501;
    D.Enter(58,D.Frame^);
    Exit;
  B9501:
    D.Words[D.Global(3)] := 195;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9505:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(9507); goto B9507 end;
  B9507:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := KronosDivide(v4,3,kdMod);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(v8);
    v9 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+11)];
    if v10=0 then begin D.Step(9507); if D.Mask^ and 2<>0 then Exit; goto B9507 end else begin D.Step(9525); goto B9525 end;
  B9525:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,7)];
    if v2=0 then begin D.Step(9433); if D.Mask^ and 2<>0 then Exit; goto B9433 end else begin D.Step(9530); goto B9530 end;
  B9530:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 3);
    if v2=0 then begin D.Step(9539); goto B9539 end else begin D.Step(9537); goto B9537 end;
  B9537:
    D.Words[D.Check(D.Frame^+4)] := 4;
    begin D.Step(9539); goto B9539 end;
  B9539:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := KronosDivide(v6,3,kdMod);
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Bytes[D.ByteIndex(v9,v11)];
    if v12=0 then begin D.Step(9539); if D.Mask^ and 2<>0 then Exit; goto B9539 end else begin D.Step(9559); goto B9559 end;
  B9559:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(9584); goto B9584 end else begin D.Step(9564); goto B9564 end;
  B9564:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(9575); goto B9575 end else begin D.Step(9569); goto B9569 end;
  B9569:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+799;
    D.ForwardWords(v1,v2,2);
    begin D.Step(9575); goto B9575 end;
  B9575:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9581;
    D.Enter(55,D.Frame^);
    Exit;
  B9581:
    D.ResultWord(13);
    PC := 9584;
    D.Enter(51,D.Frame^);
    Exit;
  B9584:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,7)];
    if v2=0 then begin D.Step(9419); if D.Mask^ and 2<>0 then Exit; goto B9419 end else begin D.Step(9589); goto B9589 end;
  B9589:
    D.ResultWord(32);
    PC := 9593;
    D.Enter(51,D.Frame^);
    Exit;
  B9593:
    D.ResultWord(13);
    PC := 9596;
    D.Enter(51,D.Frame^);
    Exit;
  B9596:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B9597, B9616, B9626, B9633, B9640, B9644, B9646, B9675, B9700, B9709, B9715, B9720, B9730, B9734, B9739, B9745, B9750, B9758, B9762, B9767, B9773, B9778, B9787, B9794;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      9597: goto B9597;
      9616: goto B9616;
      9626: goto B9626;
      9633: goto B9633;
      9640: goto B9640;
      9644: goto B9644;
      9646: goto B9646;
      9675: goto B9675;
      9700: goto B9700;
      9709: goto B9709;
      9715: goto B9715;
      9720: goto B9720;
      9730: goto B9730;
      9734: goto B9734;
      9739: goto B9739;
      9745: goto B9745;
      9750: goto B9750;
      9758: goto B9758;
      9762: goto B9762;
      9767: goto B9767;
      9773: goto B9773;
      9778: goto B9778;
      9787: goto B9787;
      9794: goto B9794;
    else D.Trap('invalid continuation') end;
  B9597:
    D.Reserve(7);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+801;
    D.ResultWord(1029);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 9616;
    D.Enter(57,D.Frame^);
    Exit;
  B9616:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 1029);
    if v3=0 then begin D.Step(9640); goto B9640 end else begin D.Step(9626); goto B9626 end;
  B9626:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 9633;
    D.Enter(58,D.Frame^);
    Exit;
  B9633:
    D.Words[D.Global(3)] := 263425;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9640:
    D.Words[D.Check(D.Frame^+9)] := 256;
    begin D.Step(9644); goto B9644 end;
  B9644:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(9646); goto B9646 end;
  B9646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    v4 := LongInt(RolDWord(Cardinal(v3),8 and 31));
    v5 := LongInt(RolDWord(Cardinal(v4),8 and 31));
    v6 := v4 or (v5);
    v7 := v3 or (v6);
    v8 := v2 or (v7);
    D.Words[D.Check(Int64(v1)+(v2))] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+(v10))] := 0;
    v11 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := Ord(v12 > 63);
    if v13=0 then begin D.Step(9646); if D.Mask^ and 2<>0 then Exit; goto B9646 end else begin D.Step(9675); goto B9675 end;
  B9675:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and (15);
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(64) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v9,v12,v13);
    v14 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v15;
    begin D.Step(9700); goto B9700 end;
  B9700:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v3 <> v6);
    if v7=0 then begin D.Step(9720); goto B9720 end else begin D.Step(9709); goto B9709 end;
  B9709:
    v1 := D.Pool()+803;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 9715;
    D.Enter(58,D.Frame^);
    Exit;
  B9715:
    D.Words[D.Global(3)] := 448;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9720:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9700); if D.Mask^ and 2<>0 then Exit; goto B9700 end else begin D.Step(9730); goto B9730 end;
  B9730:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(9734); goto B9734 end;
  B9734:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    if v3=0 then begin D.Step(9750); goto B9750 end else begin D.Step(9739); goto B9739 end;
  B9739:
    v1 := D.Pool()+807;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 9745;
    D.Enter(58,D.Frame^);
    Exit;
  B9745:
    D.Words[D.Global(3)] := 704;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9750:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(9734); if D.Mask^ and 2<>0 then Exit; goto B9734 end else begin D.Step(9758); goto B9758 end;
  B9758:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(9762); goto B9762 end;
  B9762:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    if v3=0 then begin D.Step(9778); goto B9778 end else begin D.Step(9767); goto B9767 end;
  B9767:
    v1 := D.Pool()+811;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 9773;
    D.Enter(58,D.Frame^);
    Exit;
  B9773:
    D.Words[D.Global(3)] := 960;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9778:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 > 63);
    if v3=0 then begin D.Step(9762); if D.Mask^ and 2<>0 then Exit; goto B9762 end else begin D.Step(9787); goto B9787 end;
  B9787:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9644); if D.Mask^ and 2<>0 then Exit; goto B9644 end else begin D.Step(9794); goto B9794 end;
  B9794:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine98;
  label B9795;
  begin
    case PC of
      9795: goto B9795;
    else D.Trap('invalid continuation') end;
  B9795:
    D.Words[D.Global(2)] := 2304;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine102;
  label B9802, B9812, B9819, B9824, B9833, B9840, B9845, B9851, B9858, B9863;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      9802: goto B9802;
      9812: goto B9812;
      9819: goto B9819;
      9824: goto B9824;
      9833: goto B9833;
      9840: goto B9840;
      9845: goto B9845;
      9851: goto B9851;
      9858: goto B9858;
      9863: goto B9863;
    else D.Trap('invalid continuation') end;
  B9802:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) - (2));
    v8 := Ord(v5 <> v7);
    if v8=0 then begin D.Step(9824); goto B9824 end else begin D.Step(9812); goto B9812 end;
  B9812:
    v1 := D.Pool()+815;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 9819;
    D.Enter(58,D.Frame^);
    Exit;
  B9819:
    D.Words[D.Global(3)] := 12493;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9824:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(9845); goto B9845 end else begin D.Step(9833); goto B9833 end;
  B9833:
    v1 := D.Pool()+815;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 9840;
    D.Enter(58,D.Frame^);
    Exit;
  B9840:
    D.Words[D.Global(3)] := 12749;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9845:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(9863); goto B9863 end else begin D.Step(9851); goto B9851 end;
  B9851:
    v1 := D.Pool()+815;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 9858;
    D.Enter(58,D.Frame^);
    Exit;
  B9858:
    D.Words[D.Global(3)] := 13005;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9863:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine101;
  label B9864, B9876, B9883, B9888, B9894, B9901, B9906, B9915;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      9864: goto B9864;
      9876: goto B9876;
      9883: goto B9883;
      9888: goto B9888;
      9894: goto B9894;
      9901: goto B9901;
      9906: goto B9906;
      9915: goto B9915;
    else D.Trap('invalid continuation') end;
  B9864:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := Ord(v4 <> v6);
    if v7=0 then begin D.Step(9888); goto B9888 end else begin D.Step(9876); goto B9876 end;
  B9876:
    v1 := D.Pool()+815;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 9883;
    D.Enter(58,D.Frame^);
    Exit;
  B9883:
    D.Words[D.Global(3)] := 8397;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9888:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(9906); goto B9906 end else begin D.Step(9894); goto B9894 end;
  B9894:
    v1 := D.Pool()+815;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 9901;
    D.Enter(58,D.Frame^);
    Exit;
  B9901:
    D.Words[D.Global(3)] := 8653;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9906:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 9915;
    D.Enter(102,D.Frame^);
    Exit;
  B9915:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine100;
  label B9916, B9925, B9932, B9937, B9946;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      9916: goto B9916;
      9925: goto B9925;
      9932: goto B9932;
      9937: goto B9937;
      9946: goto B9946;
    else D.Trap('invalid continuation') end;
  B9916:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(9937); goto B9937 end else begin D.Step(9925); goto B9925 end;
  B9925:
    v1 := D.Pool()+815;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 9932;
    D.Enter(58,D.Frame^);
    Exit;
  B9932:
    D.Words[D.Global(3)] := 461;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9937:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 9946;
    D.Enter(101,D.Frame^);
    Exit;
  B9946:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B9947, B9958, B9968, B9975, B9982, B9984, B9987, B9998;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      9947: goto B9947;
      9958: goto B9958;
      9968: goto B9968;
      9975: goto B9975;
      9982: goto B9982;
      9984: goto B9984;
      9987: goto B9987;
      9998: goto B9998;
    else D.Trap('invalid continuation') end;
  B9947:
    D.Reserve(1);
    v1 := D.Pool()+820;
    D.ResultWord(2305);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 9958;
    D.Enter(57,D.Frame^);
    Exit;
  B9958:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 2305);
    if v3=0 then begin D.Step(9982); goto B9982 end else begin D.Step(9968); goto B9968 end;
  B9968:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 9975;
    D.Enter(58,D.Frame^);
    Exit;
  B9975:
    D.Words[D.Global(3)] := 590081;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9982:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(9984); goto B9984 end;
  B9984:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9987;
    D.Enter(100,D.Frame^);
    Exit;
  B9987:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (13));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2 > 65535);
    if v3=0 then begin D.Step(9984); if D.Mask^ and 2<>0 then Exit; goto B9984 end else begin D.Step(9998); goto B9998 end;
  B9998:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine103;
  label B9999, B10010, B10020, B10027, B10034, B10042, B10047, B10054, B10059, B10066, B10072, B10077, B10089, B10099, B10104, B10111, B10116, B10121, B10127, B10132, B10144, B10158, B10163, B10170, B10175, B10182, B10188, B10193, B10205, B10218, B10223, B10230, B10235, B10243, B10249, B10254, B10266, B10280, B10285, B10292, B10297, B10304, B10310, B10315, B10329, B10342, B10347, B10354, B10359, B10367, B10373, B10378, B10393, B10401, B10406, B10413, B10418, B10425, B10431, B10436, B10446, B10451, B10458, B10463, B10469, B10475, B10480, B10492, B10501;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      9999: goto B9999;
      10010: goto B10010;
      10020: goto B10020;
      10027: goto B10027;
      10034: goto B10034;
      10042: goto B10042;
      10047: goto B10047;
      10054: goto B10054;
      10059: goto B10059;
      10066: goto B10066;
      10072: goto B10072;
      10077: goto B10077;
      10089: goto B10089;
      10099: goto B10099;
      10104: goto B10104;
      10111: goto B10111;
      10116: goto B10116;
      10121: goto B10121;
      10127: goto B10127;
      10132: goto B10132;
      10144: goto B10144;
      10158: goto B10158;
      10163: goto B10163;
      10170: goto B10170;
      10175: goto B10175;
      10182: goto B10182;
      10188: goto B10188;
      10193: goto B10193;
      10205: goto B10205;
      10218: goto B10218;
      10223: goto B10223;
      10230: goto B10230;
      10235: goto B10235;
      10243: goto B10243;
      10249: goto B10249;
      10254: goto B10254;
      10266: goto B10266;
      10280: goto B10280;
      10285: goto B10285;
      10292: goto B10292;
      10297: goto B10297;
      10304: goto B10304;
      10310: goto B10310;
      10315: goto B10315;
      10329: goto B10329;
      10342: goto B10342;
      10347: goto B10347;
      10354: goto B10354;
      10359: goto B10359;
      10367: goto B10367;
      10373: goto B10373;
      10378: goto B10378;
      10393: goto B10393;
      10401: goto B10401;
      10406: goto B10406;
      10413: goto B10413;
      10418: goto B10418;
      10425: goto B10425;
      10431: goto B10431;
      10436: goto B10436;
      10446: goto B10446;
      10451: goto B10451;
      10458: goto B10458;
      10463: goto B10463;
      10469: goto B10469;
      10475: goto B10475;
      10480: goto B10480;
      10492: goto B10492;
      10501: goto B10501;
    else D.Trap('invalid continuation') end;
  B9999:
    D.Reserve(6);
    v1 := D.Pool()+833;
    D.ResultWord(2306);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 10010;
    D.Enter(57,D.Frame^);
    Exit;
  B10010:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 2306);
    if v3=0 then begin D.Step(10034); goto B10034 end else begin D.Step(10020); goto B10020 end;
  B10020:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 10027;
    D.Enter(58,D.Frame^);
    Exit;
  B10027:
    D.Words[D.Global(3)] := 590337;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10034:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 1023;
    begin D.Step(10042); goto B10042 end;
  B10042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10059); goto B10059 end else begin D.Step(10047); goto B10047 end;
  B10047:
    v1 := D.Pool()+823;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 10054;
    D.Enter(58,D.Frame^);
    Exit;
  B10054:
    D.Words[D.Global(3)] := 440;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10059:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 1023);
    if v2=0 then begin D.Step(10077); goto B10077 end else begin D.Step(10066); goto B10066 end;
  B10066:
    v1 := D.Pool()+829;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 10072;
    D.Enter(58,D.Frame^);
    Exit;
  B10072:
    D.Words[D.Global(3)] := 697;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10077:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(10042); if D.Mask^ and 2<>0 then Exit; goto B10042 end else begin D.Step(10089); goto B10089 end;
  B10089:
    D.Words[D.Check(D.Frame^+5)] := 1023;
    D.Words[D.Check(D.Frame^+4)] := 1023;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(10099); goto B10099 end;
  B10099:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10116); goto B10116 end else begin D.Step(10104); goto B10104 end;
  B10104:
    v1 := D.Pool()+823;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 10111;
    D.Enter(58,D.Frame^);
    Exit;
  B10111:
    D.Words[D.Global(3)] := 952;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10116:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(10132); goto B10132 end else begin D.Step(10121); goto B10121 end;
  B10121:
    v1 := D.Pool()+829;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 10127;
    D.Enter(58,D.Frame^);
    Exit;
  B10127:
    D.Words[D.Global(3)] := 1209;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10132:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(10099); if D.Mask^ and 2<>0 then Exit; goto B10099 end else begin D.Step(10144); goto B10144 end;
  B10144:
    v1 := LongInt(-(Int64(1024)));
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := LongInt(-(Int64(1024)));
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 1023;
    begin D.Step(10158); goto B10158 end;
  B10158:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10175); goto B10175 end else begin D.Step(10163); goto B10163 end;
  B10163:
    v1 := D.Pool()+823;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 10170;
    D.Enter(58,D.Frame^);
    Exit;
  B10170:
    D.Words[D.Global(3)] := 1464;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10175:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 1023);
    if v2=0 then begin D.Step(10193); goto B10193 end else begin D.Step(10182); goto B10182 end;
  B10182:
    v1 := D.Pool()+829;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 10188;
    D.Enter(58,D.Frame^);
    Exit;
  B10188:
    D.Words[D.Global(3)] := 1721;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10193:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(10158); if D.Mask^ and 2<>0 then Exit; goto B10158 end else begin D.Step(10205); goto B10205 end;
  B10205:
    D.Words[D.Check(D.Frame^+5)] := 1023;
    D.Words[D.Check(D.Frame^+4)] := 1023;
    v1 := LongInt(-(Int64(1024)));
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(10218); goto B10218 end;
  B10218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10235); goto B10235 end else begin D.Step(10223); goto B10223 end;
  B10223:
    v1 := D.Pool()+823;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 10230;
    D.Enter(58,D.Frame^);
    Exit;
  B10230:
    D.Words[D.Global(3)] := 1976;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10235:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(-(Int64(1024)));
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(10254); goto B10254 end else begin D.Step(10243); goto B10243 end;
  B10243:
    v1 := D.Pool()+829;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 10249;
    D.Enter(58,D.Frame^);
    Exit;
  B10249:
    D.Words[D.Global(3)] := 2233;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10254:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(10218); if D.Mask^ and 2<>0 then Exit; goto B10218 end else begin D.Step(10266); goto B10266 end;
  B10266:
    v1 := LongInt(-(Int64(1024)));
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := LongInt(-(Int64(1024)));
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 1023;
    begin D.Step(10280); goto B10280 end;
  B10280:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10297); goto B10297 end else begin D.Step(10285); goto B10285 end;
  B10285:
    v1 := D.Pool()+823;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 10292;
    D.Enter(58,D.Frame^);
    Exit;
  B10292:
    D.Words[D.Global(3)] := 2488;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10297:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 1023);
    if v2=0 then begin D.Step(10315); goto B10315 end else begin D.Step(10304); goto B10304 end;
  B10304:
    v1 := D.Pool()+829;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 10310;
    D.Enter(58,D.Frame^);
    Exit;
  B10310:
    D.Words[D.Global(3)] := 2745;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10315:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],127);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2)+127);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(10280); if D.Mask^ and 2<>0 then Exit; goto B10280 end else begin D.Step(10329); goto B10329 end;
  B10329:
    D.Words[D.Check(D.Frame^+5)] := 1023;
    D.Words[D.Check(D.Frame^+4)] := 1023;
    v1 := LongInt(-(Int64(1024)));
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(10342); goto B10342 end;
  B10342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10359); goto B10359 end else begin D.Step(10347); goto B10347 end;
  B10347:
    v1 := D.Pool()+823;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 10354;
    D.Enter(58,D.Frame^);
    Exit;
  B10354:
    D.Words[D.Global(3)] := 3000;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10359:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(-(Int64(1024)));
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(10378); goto B10378 end else begin D.Step(10367); goto B10367 end;
  B10367:
    v1 := D.Pool()+829;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 10373;
    D.Enter(58,D.Frame^);
    Exit;
  B10373:
    D.Words[D.Global(3)] := 3257;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10378:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],128);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (128));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(10342); if D.Mask^ and 2<>0 then Exit; goto B10342 end else begin D.Step(10393); goto B10393 end;
  B10393:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 1023;
    begin D.Step(10401); goto B10401 end;
  B10401:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10418); goto B10418 end else begin D.Step(10406); goto B10406 end;
  B10406:
    v1 := D.Pool()+823;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 10413;
    D.Enter(58,D.Frame^);
    Exit;
  B10413:
    D.Words[D.Global(3)] := 3512;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10418:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 1023);
    if v2=0 then begin D.Step(10436); goto B10436 end else begin D.Step(10425); goto B10425 end;
  B10425:
    v1 := D.Pool()+829;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 10431;
    D.Enter(58,D.Frame^);
    Exit;
  B10431:
    D.Words[D.Global(3)] := 3769;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10436:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 127;
    begin D.Step(10446); goto B10446 end;
  B10446:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10463); goto B10463 end else begin D.Step(10451); goto B10451 end;
  B10451:
    v1 := D.Pool()+823;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 10458;
    D.Enter(58,D.Frame^);
    Exit;
  B10458:
    D.Words[D.Global(3)] := 4024;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10463:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 127);
    if v2=0 then begin D.Step(10480); goto B10480 end else begin D.Step(10469); goto B10469 end;
  B10469:
    v1 := D.Pool()+829;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 10475;
    D.Enter(58,D.Frame^);
    Exit;
  B10475:
    D.Words[D.Global(3)] := 4281;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10480:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(10446); if D.Mask^ and 2<>0 then Exit; goto B10446 end else begin D.Step(10492); goto B10492 end;
  B10492:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(10401); if D.Mask^ and 2<>0 then Exit; goto B10401 end else begin D.Step(10501); goto B10501 end;
  B10501:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine104;
  label B10502, B10517, B10527, B10534, B10541, B10544, B10546, B10554, B10557, B10561, B10565, B10569, B10573, B10577, B10581, B10585, B10589, B10593, B10597, B10601, B10605, B10609, B10613, B10617, B10621, B10626, B10631, B10636, B10641, B10646, B10651, B10656, B10661, B10666, B10671, B10676, B10681, B10686, B10691, B10696, B10701, B10706, B10711, B10716, B10721, B10726, B10731, B10736, B10741, B10746, B10751, B10756, B10761, B10766, B10771, B10776, B10781, B10786, B10791, B10796, B10801, B10806, B10811, B10816, B10821, B10826, B10831, B10836, B10841, B10846, B10851, B10856, B10861, B10866, B10871, B10876, B10881, B10886, B10891, B10896, B10901, B10906, B10911, B10916, B10921, B10926, B10931, B10936, B10941, B10946, B10951, B10956, B10961, B10966, B10971, B10976;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      10502: goto B10502;
      10517: goto B10517;
      10527: goto B10527;
      10534: goto B10534;
      10541: goto B10541;
      10544: goto B10544;
      10546: goto B10546;
      10554: goto B10554;
      10557: goto B10557;
      10561: goto B10561;
      10565: goto B10565;
      10569: goto B10569;
      10573: goto B10573;
      10577: goto B10577;
      10581: goto B10581;
      10585: goto B10585;
      10589: goto B10589;
      10593: goto B10593;
      10597: goto B10597;
      10601: goto B10601;
      10605: goto B10605;
      10609: goto B10609;
      10613: goto B10613;
      10617: goto B10617;
      10621: goto B10621;
      10626: goto B10626;
      10631: goto B10631;
      10636: goto B10636;
      10641: goto B10641;
      10646: goto B10646;
      10651: goto B10651;
      10656: goto B10656;
      10661: goto B10661;
      10666: goto B10666;
      10671: goto B10671;
      10676: goto B10676;
      10681: goto B10681;
      10686: goto B10686;
      10691: goto B10691;
      10696: goto B10696;
      10701: goto B10701;
      10706: goto B10706;
      10711: goto B10711;
      10716: goto B10716;
      10721: goto B10721;
      10726: goto B10726;
      10731: goto B10731;
      10736: goto B10736;
      10741: goto B10741;
      10746: goto B10746;
      10751: goto B10751;
      10756: goto B10756;
      10761: goto B10761;
      10766: goto B10766;
      10771: goto B10771;
      10776: goto B10776;
      10781: goto B10781;
      10786: goto B10786;
      10791: goto B10791;
      10796: goto B10796;
      10801: goto B10801;
      10806: goto B10806;
      10811: goto B10811;
      10816: goto B10816;
      10821: goto B10821;
      10826: goto B10826;
      10831: goto B10831;
      10836: goto B10836;
      10841: goto B10841;
      10846: goto B10846;
      10851: goto B10851;
      10856: goto B10856;
      10861: goto B10861;
      10866: goto B10866;
      10871: goto B10871;
      10876: goto B10876;
      10881: goto B10881;
      10886: goto B10886;
      10891: goto B10891;
      10896: goto B10896;
      10901: goto B10901;
      10906: goto B10906;
      10911: goto B10911;
      10916: goto B10916;
      10921: goto B10921;
      10926: goto B10926;
      10931: goto B10931;
      10936: goto B10936;
      10941: goto B10941;
      10946: goto B10946;
      10951: goto B10951;
      10956: goto B10956;
      10961: goto B10961;
      10966: goto B10966;
      10971: goto B10971;
      10976: goto B10976;
    else D.Trap('invalid continuation') end;
  B10502:
    D.Reserve(3);
    v1 := D.Pool()+844;
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+836;
    D.ResultWord(2307);
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 10517;
    D.Enter(57,D.Frame^);
    Exit;
  B10517:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 2307);
    if v3=0 then begin D.Step(10541); goto B10541 end else begin D.Step(10527); goto B10527 end;
  B10527:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 10534;
    D.Enter(58,D.Frame^);
    Exit;
  B10534:
    D.Words[D.Global(3)] := 590593;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10541:
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(10544); goto B10544 end;
  B10544:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(10546); goto B10546 end;
  B10546:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=255));
    D.ResultWord(v1);
    if v2=0 then begin PC := 11758; Exit end else begin D.Step(10554); goto B10554 end;
  B10554:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B10557:
    D.ResultWord(0);
    begin PC := 11762; Exit end;
  B10561:
    D.ResultWord(1);
    begin PC := 11762; Exit end;
  B10565:
    D.ResultWord(2);
    begin PC := 11762; Exit end;
  B10569:
    D.ResultWord(3);
    begin PC := 11762; Exit end;
  B10573:
    D.ResultWord(4);
    begin PC := 11762; Exit end;
  B10577:
    D.ResultWord(5);
    begin PC := 11762; Exit end;
  B10581:
    D.ResultWord(6);
    begin PC := 11762; Exit end;
  B10585:
    D.ResultWord(7);
    begin PC := 11762; Exit end;
  B10589:
    D.ResultWord(8);
    begin PC := 11762; Exit end;
  B10593:
    D.ResultWord(9);
    begin PC := 11762; Exit end;
  B10597:
    D.ResultWord(10);
    begin PC := 11762; Exit end;
  B10601:
    D.ResultWord(11);
    begin PC := 11762; Exit end;
  B10605:
    D.ResultWord(12);
    begin PC := 11762; Exit end;
  B10609:
    D.ResultWord(13);
    begin PC := 11762; Exit end;
  B10613:
    D.ResultWord(14);
    begin PC := 11762; Exit end;
  B10617:
    D.ResultWord(15);
    begin PC := 11762; Exit end;
  B10621:
    D.ResultWord(16);
    begin PC := 11762; Exit end;
  B10626:
    D.ResultWord(17);
    begin PC := 11762; Exit end;
  B10631:
    D.ResultWord(18);
    begin PC := 11762; Exit end;
  B10636:
    D.ResultWord(19);
    begin PC := 11762; Exit end;
  B10641:
    D.ResultWord(20);
    begin PC := 11762; Exit end;
  B10646:
    D.ResultWord(21);
    begin PC := 11762; Exit end;
  B10651:
    D.ResultWord(22);
    begin PC := 11762; Exit end;
  B10656:
    D.ResultWord(23);
    begin PC := 11762; Exit end;
  B10661:
    D.ResultWord(24);
    begin PC := 11762; Exit end;
  B10666:
    D.ResultWord(25);
    begin PC := 11762; Exit end;
  B10671:
    D.ResultWord(26);
    begin PC := 11762; Exit end;
  B10676:
    D.ResultWord(27);
    begin PC := 11762; Exit end;
  B10681:
    D.ResultWord(28);
    begin PC := 11762; Exit end;
  B10686:
    D.ResultWord(29);
    begin PC := 11762; Exit end;
  B10691:
    D.ResultWord(30);
    begin PC := 11762; Exit end;
  B10696:
    D.ResultWord(31);
    begin PC := 11762; Exit end;
  B10701:
    D.ResultWord(32);
    begin PC := 11762; Exit end;
  B10706:
    D.ResultWord(33);
    begin PC := 11762; Exit end;
  B10711:
    D.ResultWord(34);
    begin PC := 11762; Exit end;
  B10716:
    D.ResultWord(35);
    begin PC := 11762; Exit end;
  B10721:
    D.ResultWord(36);
    begin PC := 11762; Exit end;
  B10726:
    D.ResultWord(37);
    begin PC := 11762; Exit end;
  B10731:
    D.ResultWord(38);
    begin PC := 11762; Exit end;
  B10736:
    D.ResultWord(39);
    begin PC := 11762; Exit end;
  B10741:
    D.ResultWord(40);
    begin PC := 11762; Exit end;
  B10746:
    D.ResultWord(41);
    begin PC := 11762; Exit end;
  B10751:
    D.ResultWord(42);
    begin PC := 11762; Exit end;
  B10756:
    D.ResultWord(43);
    begin PC := 11762; Exit end;
  B10761:
    D.ResultWord(44);
    begin PC := 11762; Exit end;
  B10766:
    D.ResultWord(45);
    begin PC := 11762; Exit end;
  B10771:
    D.ResultWord(46);
    begin PC := 11762; Exit end;
  B10776:
    D.ResultWord(47);
    begin PC := 11762; Exit end;
  B10781:
    D.ResultWord(48);
    begin PC := 11762; Exit end;
  B10786:
    D.ResultWord(49);
    begin PC := 11762; Exit end;
  B10791:
    D.ResultWord(50);
    begin PC := 11762; Exit end;
  B10796:
    D.ResultWord(51);
    begin PC := 11762; Exit end;
  B10801:
    D.ResultWord(52);
    begin PC := 11762; Exit end;
  B10806:
    D.ResultWord(53);
    begin PC := 11762; Exit end;
  B10811:
    D.ResultWord(54);
    begin PC := 11762; Exit end;
  B10816:
    D.ResultWord(55);
    begin PC := 11762; Exit end;
  B10821:
    D.ResultWord(56);
    begin PC := 11762; Exit end;
  B10826:
    D.ResultWord(57);
    begin PC := 11762; Exit end;
  B10831:
    D.ResultWord(58);
    begin PC := 11762; Exit end;
  B10836:
    D.ResultWord(59);
    begin PC := 11762; Exit end;
  B10841:
    D.ResultWord(60);
    begin PC := 11762; Exit end;
  B10846:
    D.ResultWord(61);
    begin PC := 11762; Exit end;
  B10851:
    D.ResultWord(62);
    begin PC := 11762; Exit end;
  B10856:
    D.ResultWord(63);
    begin PC := 11762; Exit end;
  B10861:
    D.ResultWord(64);
    begin PC := 11762; Exit end;
  B10866:
    D.ResultWord(65);
    begin PC := 11762; Exit end;
  B10871:
    D.ResultWord(66);
    begin PC := 11762; Exit end;
  B10876:
    D.ResultWord(67);
    begin PC := 11762; Exit end;
  B10881:
    D.ResultWord(68);
    begin PC := 11762; Exit end;
  B10886:
    D.ResultWord(69);
    begin PC := 11762; Exit end;
  B10891:
    D.ResultWord(70);
    begin PC := 11762; Exit end;
  B10896:
    D.ResultWord(71);
    begin PC := 11762; Exit end;
  B10901:
    D.ResultWord(72);
    begin PC := 11762; Exit end;
  B10906:
    D.ResultWord(73);
    begin PC := 11762; Exit end;
  B10911:
    D.ResultWord(74);
    begin PC := 11762; Exit end;
  B10916:
    D.ResultWord(75);
    begin PC := 11762; Exit end;
  B10921:
    D.ResultWord(76);
    begin PC := 11762; Exit end;
  B10926:
    D.ResultWord(77);
    begin PC := 11762; Exit end;
  B10931:
    D.ResultWord(78);
    begin PC := 11762; Exit end;
  B10936:
    D.ResultWord(79);
    begin PC := 11762; Exit end;
  B10941:
    D.ResultWord(80);
    begin PC := 11762; Exit end;
  B10946:
    D.ResultWord(81);
    begin PC := 11762; Exit end;
  B10951:
    D.ResultWord(82);
    begin PC := 11762; Exit end;
  B10956:
    D.ResultWord(83);
    begin PC := 11762; Exit end;
  B10961:
    D.ResultWord(84);
    begin PC := 11762; Exit end;
  B10966:
    D.ResultWord(85);
    begin PC := 11762; Exit end;
  B10971:
    D.ResultWord(86);
    begin PC := 11762; Exit end;
  B10976:
    D.ResultWord(87);
    begin PC := 11762; Exit end;
  end;
  procedure Routine104_1;
  label B10981, B10986, B10991, B10996, B11001, B11006, B11011, B11016, B11021, B11026, B11031, B11036, B11041, B11046, B11051, B11056, B11061, B11066, B11071, B11076, B11081, B11086, B11091, B11096, B11101, B11106, B11111, B11116, B11121, B11126, B11131, B11136, B11141, B11146, B11151, B11156, B11161, B11166, B11171, B11176, B11181, B11186, B11191, B11196, B11201, B11206, B11211, B11216, B11221, B11226, B11231, B11236, B11241, B11246, B11251, B11256, B11261, B11266, B11271, B11276, B11281, B11286, B11291, B11296, B11301, B11306, B11311, B11316, B11321, B11326, B11331, B11336, B11341, B11346, B11351, B11356, B11361, B11366, B11371, B11376, B11381, B11386, B11391, B11396, B11401, B11406, B11411, B11416, B11421, B11426, B11431, B11436, B11441, B11446, B11451, B11456;
  begin
    case PC of
      10981: goto B10981;
      10986: goto B10986;
      10991: goto B10991;
      10996: goto B10996;
      11001: goto B11001;
      11006: goto B11006;
      11011: goto B11011;
      11016: goto B11016;
      11021: goto B11021;
      11026: goto B11026;
      11031: goto B11031;
      11036: goto B11036;
      11041: goto B11041;
      11046: goto B11046;
      11051: goto B11051;
      11056: goto B11056;
      11061: goto B11061;
      11066: goto B11066;
      11071: goto B11071;
      11076: goto B11076;
      11081: goto B11081;
      11086: goto B11086;
      11091: goto B11091;
      11096: goto B11096;
      11101: goto B11101;
      11106: goto B11106;
      11111: goto B11111;
      11116: goto B11116;
      11121: goto B11121;
      11126: goto B11126;
      11131: goto B11131;
      11136: goto B11136;
      11141: goto B11141;
      11146: goto B11146;
      11151: goto B11151;
      11156: goto B11156;
      11161: goto B11161;
      11166: goto B11166;
      11171: goto B11171;
      11176: goto B11176;
      11181: goto B11181;
      11186: goto B11186;
      11191: goto B11191;
      11196: goto B11196;
      11201: goto B11201;
      11206: goto B11206;
      11211: goto B11211;
      11216: goto B11216;
      11221: goto B11221;
      11226: goto B11226;
      11231: goto B11231;
      11236: goto B11236;
      11241: goto B11241;
      11246: goto B11246;
      11251: goto B11251;
      11256: goto B11256;
      11261: goto B11261;
      11266: goto B11266;
      11271: goto B11271;
      11276: goto B11276;
      11281: goto B11281;
      11286: goto B11286;
      11291: goto B11291;
      11296: goto B11296;
      11301: goto B11301;
      11306: goto B11306;
      11311: goto B11311;
      11316: goto B11316;
      11321: goto B11321;
      11326: goto B11326;
      11331: goto B11331;
      11336: goto B11336;
      11341: goto B11341;
      11346: goto B11346;
      11351: goto B11351;
      11356: goto B11356;
      11361: goto B11361;
      11366: goto B11366;
      11371: goto B11371;
      11376: goto B11376;
      11381: goto B11381;
      11386: goto B11386;
      11391: goto B11391;
      11396: goto B11396;
      11401: goto B11401;
      11406: goto B11406;
      11411: goto B11411;
      11416: goto B11416;
      11421: goto B11421;
      11426: goto B11426;
      11431: goto B11431;
      11436: goto B11436;
      11441: goto B11441;
      11446: goto B11446;
      11451: goto B11451;
      11456: goto B11456;
    else D.Trap('invalid continuation') end;
  B10981:
    D.ResultWord(88);
    begin PC := 11762; Exit end;
  B10986:
    D.ResultWord(89);
    begin PC := 11762; Exit end;
  B10991:
    D.ResultWord(90);
    begin PC := 11762; Exit end;
  B10996:
    D.ResultWord(91);
    begin PC := 11762; Exit end;
  B11001:
    D.ResultWord(92);
    begin PC := 11762; Exit end;
  B11006:
    D.ResultWord(93);
    begin PC := 11762; Exit end;
  B11011:
    D.ResultWord(94);
    begin PC := 11762; Exit end;
  B11016:
    D.ResultWord(95);
    begin PC := 11762; Exit end;
  B11021:
    D.ResultWord(96);
    begin PC := 11762; Exit end;
  B11026:
    D.ResultWord(97);
    begin PC := 11762; Exit end;
  B11031:
    D.ResultWord(98);
    begin PC := 11762; Exit end;
  B11036:
    D.ResultWord(99);
    begin PC := 11762; Exit end;
  B11041:
    D.ResultWord(100);
    begin PC := 11762; Exit end;
  B11046:
    D.ResultWord(101);
    begin PC := 11762; Exit end;
  B11051:
    D.ResultWord(102);
    begin PC := 11762; Exit end;
  B11056:
    D.ResultWord(103);
    begin PC := 11762; Exit end;
  B11061:
    D.ResultWord(104);
    begin PC := 11762; Exit end;
  B11066:
    D.ResultWord(105);
    begin PC := 11762; Exit end;
  B11071:
    D.ResultWord(106);
    begin PC := 11762; Exit end;
  B11076:
    D.ResultWord(107);
    begin PC := 11762; Exit end;
  B11081:
    D.ResultWord(108);
    begin PC := 11762; Exit end;
  B11086:
    D.ResultWord(109);
    begin PC := 11762; Exit end;
  B11091:
    D.ResultWord(110);
    begin PC := 11762; Exit end;
  B11096:
    D.ResultWord(111);
    begin PC := 11762; Exit end;
  B11101:
    D.ResultWord(112);
    begin PC := 11762; Exit end;
  B11106:
    D.ResultWord(113);
    begin PC := 11762; Exit end;
  B11111:
    D.ResultWord(114);
    begin PC := 11762; Exit end;
  B11116:
    D.ResultWord(115);
    begin PC := 11762; Exit end;
  B11121:
    D.ResultWord(116);
    begin PC := 11762; Exit end;
  B11126:
    D.ResultWord(117);
    begin PC := 11762; Exit end;
  B11131:
    D.ResultWord(118);
    begin PC := 11762; Exit end;
  B11136:
    D.ResultWord(119);
    begin PC := 11762; Exit end;
  B11141:
    D.ResultWord(120);
    begin PC := 11762; Exit end;
  B11146:
    D.ResultWord(121);
    begin PC := 11762; Exit end;
  B11151:
    D.ResultWord(122);
    begin PC := 11762; Exit end;
  B11156:
    D.ResultWord(123);
    begin PC := 11762; Exit end;
  B11161:
    D.ResultWord(124);
    begin PC := 11762; Exit end;
  B11166:
    D.ResultWord(125);
    begin PC := 11762; Exit end;
  B11171:
    D.ResultWord(126);
    begin PC := 11762; Exit end;
  B11176:
    D.ResultWord(127);
    begin PC := 11762; Exit end;
  B11181:
    D.ResultWord(128);
    begin PC := 11762; Exit end;
  B11186:
    D.ResultWord(129);
    begin PC := 11762; Exit end;
  B11191:
    D.ResultWord(130);
    begin PC := 11762; Exit end;
  B11196:
    D.ResultWord(131);
    begin PC := 11762; Exit end;
  B11201:
    D.ResultWord(132);
    begin PC := 11762; Exit end;
  B11206:
    D.ResultWord(133);
    begin PC := 11762; Exit end;
  B11211:
    D.ResultWord(134);
    begin PC := 11762; Exit end;
  B11216:
    D.ResultWord(135);
    begin PC := 11762; Exit end;
  B11221:
    D.ResultWord(136);
    begin PC := 11762; Exit end;
  B11226:
    D.ResultWord(137);
    begin PC := 11762; Exit end;
  B11231:
    D.ResultWord(138);
    begin PC := 11762; Exit end;
  B11236:
    D.ResultWord(139);
    begin PC := 11762; Exit end;
  B11241:
    D.ResultWord(140);
    begin PC := 11762; Exit end;
  B11246:
    D.ResultWord(141);
    begin PC := 11762; Exit end;
  B11251:
    D.ResultWord(142);
    begin PC := 11762; Exit end;
  B11256:
    D.ResultWord(143);
    begin PC := 11762; Exit end;
  B11261:
    D.ResultWord(144);
    begin PC := 11762; Exit end;
  B11266:
    D.ResultWord(145);
    begin PC := 11762; Exit end;
  B11271:
    D.ResultWord(146);
    begin PC := 11762; Exit end;
  B11276:
    D.ResultWord(147);
    begin PC := 11762; Exit end;
  B11281:
    D.ResultWord(148);
    begin PC := 11762; Exit end;
  B11286:
    D.ResultWord(149);
    begin PC := 11762; Exit end;
  B11291:
    D.ResultWord(150);
    begin PC := 11762; Exit end;
  B11296:
    D.ResultWord(151);
    begin PC := 11762; Exit end;
  B11301:
    D.ResultWord(152);
    begin PC := 11762; Exit end;
  B11306:
    D.ResultWord(153);
    begin PC := 11762; Exit end;
  B11311:
    D.ResultWord(154);
    begin PC := 11762; Exit end;
  B11316:
    D.ResultWord(155);
    begin PC := 11762; Exit end;
  B11321:
    D.ResultWord(156);
    begin PC := 11762; Exit end;
  B11326:
    D.ResultWord(157);
    begin PC := 11762; Exit end;
  B11331:
    D.ResultWord(158);
    begin PC := 11762; Exit end;
  B11336:
    D.ResultWord(159);
    begin PC := 11762; Exit end;
  B11341:
    D.ResultWord(160);
    begin PC := 11762; Exit end;
  B11346:
    D.ResultWord(161);
    begin PC := 11762; Exit end;
  B11351:
    D.ResultWord(162);
    begin PC := 11762; Exit end;
  B11356:
    D.ResultWord(163);
    begin PC := 11762; Exit end;
  B11361:
    D.ResultWord(164);
    begin PC := 11762; Exit end;
  B11366:
    D.ResultWord(165);
    begin PC := 11762; Exit end;
  B11371:
    D.ResultWord(166);
    begin PC := 11762; Exit end;
  B11376:
    D.ResultWord(167);
    begin PC := 11762; Exit end;
  B11381:
    D.ResultWord(168);
    begin PC := 11762; Exit end;
  B11386:
    D.ResultWord(169);
    begin PC := 11762; Exit end;
  B11391:
    D.ResultWord(170);
    begin PC := 11762; Exit end;
  B11396:
    D.ResultWord(171);
    begin PC := 11762; Exit end;
  B11401:
    D.ResultWord(172);
    begin PC := 11762; Exit end;
  B11406:
    D.ResultWord(173);
    begin PC := 11762; Exit end;
  B11411:
    D.ResultWord(174);
    begin PC := 11762; Exit end;
  B11416:
    D.ResultWord(175);
    begin PC := 11762; Exit end;
  B11421:
    D.ResultWord(176);
    begin PC := 11762; Exit end;
  B11426:
    D.ResultWord(177);
    begin PC := 11762; Exit end;
  B11431:
    D.ResultWord(178);
    begin PC := 11762; Exit end;
  B11436:
    D.ResultWord(179);
    begin PC := 11762; Exit end;
  B11441:
    D.ResultWord(180);
    begin PC := 11762; Exit end;
  B11446:
    D.ResultWord(181);
    begin PC := 11762; Exit end;
  B11451:
    D.ResultWord(182);
    begin PC := 11762; Exit end;
  B11456:
    D.ResultWord(183);
    begin PC := 11762; Exit end;
  end;
  procedure Routine104_2;
  label B11461, B11466, B11471, B11476, B11481, B11486, B11491, B11496, B11501, B11506, B11510, B11514, B11518, B11522, B11526, B11530, B11534, B11538, B11542, B11546, B11550, B11552, B11554, B11558, B11562, B11566, B11568, B11570, B11574, B11578, B11582, B11586, B11590, B11594, B11598, B11602, B11606, B11610, B11614, B11618, B11622, B11626, B11630, B11634, B11638, B11642, B11646, B11650, B11654, B11658, B11662, B11666, B11670, B11674, B11678, B11682, B11686, B11690, B11694, B11698, B11702, B11706, B11710, B11714, B11718, B11722, B11726, B11730, B11734, B11738, B11742, B11746, B11750, B11754, B11758, B11762, B11766, B11773, B11777, B11789, B11798;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      11461: goto B11461;
      11466: goto B11466;
      11471: goto B11471;
      11476: goto B11476;
      11481: goto B11481;
      11486: goto B11486;
      11491: goto B11491;
      11496: goto B11496;
      11501: goto B11501;
      11506: goto B11506;
      11510: goto B11510;
      11514: goto B11514;
      11518: goto B11518;
      11522: goto B11522;
      11526: goto B11526;
      11530: goto B11530;
      11534: goto B11534;
      11538: goto B11538;
      11542: goto B11542;
      11546: goto B11546;
      11550: goto B11550;
      11552: goto B11552;
      11554: goto B11554;
      11558: goto B11558;
      11562: goto B11562;
      11566: goto B11566;
      11568: goto B11568;
      11570: goto B11570;
      11574: goto B11574;
      11578: goto B11578;
      11582: goto B11582;
      11586: goto B11586;
      11590: goto B11590;
      11594: goto B11594;
      11598: goto B11598;
      11602: goto B11602;
      11606: goto B11606;
      11610: goto B11610;
      11614: goto B11614;
      11618: goto B11618;
      11622: goto B11622;
      11626: goto B11626;
      11630: goto B11630;
      11634: goto B11634;
      11638: goto B11638;
      11642: goto B11642;
      11646: goto B11646;
      11650: goto B11650;
      11654: goto B11654;
      11658: goto B11658;
      11662: goto B11662;
      11666: goto B11666;
      11670: goto B11670;
      11674: goto B11674;
      11678: goto B11678;
      11682: goto B11682;
      11686: goto B11686;
      11690: goto B11690;
      11694: goto B11694;
      11698: goto B11698;
      11702: goto B11702;
      11706: goto B11706;
      11710: goto B11710;
      11714: goto B11714;
      11718: goto B11718;
      11722: goto B11722;
      11726: goto B11726;
      11730: goto B11730;
      11734: goto B11734;
      11738: goto B11738;
      11742: goto B11742;
      11746: goto B11746;
      11750: goto B11750;
      11754: goto B11754;
      11758: goto B11758;
      11762: goto B11762;
      11766: goto B11766;
      11773: goto B11773;
      11777: goto B11777;
      11789: goto B11789;
      11798: goto B11798;
    else D.Trap('invalid continuation') end;
  B11461:
    D.ResultWord(184);
    begin D.Step(11762); goto B11762 end;
  B11466:
    D.ResultWord(185);
    begin D.Step(11762); goto B11762 end;
  B11471:
    D.ResultWord(186);
    begin D.Step(11762); goto B11762 end;
  B11476:
    D.ResultWord(187);
    begin D.Step(11762); goto B11762 end;
  B11481:
    D.ResultWord(188);
    begin D.Step(11762); goto B11762 end;
  B11486:
    D.ResultWord(189);
    begin D.Step(11762); goto B11762 end;
  B11491:
    D.ResultWord(190);
    begin D.Step(11762); goto B11762 end;
  B11496:
    D.ResultWord(191);
    begin D.Step(11762); goto B11762 end;
  B11501:
    D.ResultWord(192);
    begin D.Step(11762); goto B11762 end;
  B11506:
    D.ResultWord(193);
    begin D.Step(11762); goto B11762 end;
  B11510:
    D.ResultWord(194);
    begin D.Step(11762); goto B11762 end;
  B11514:
    D.ResultWord(195);
    begin D.Step(11762); goto B11762 end;
  B11518:
    D.ResultWord(196);
    begin D.Step(11762); goto B11762 end;
  B11522:
    D.ResultWord(197);
    begin D.Step(11762); goto B11762 end;
  B11526:
    D.ResultWord(198);
    begin D.Step(11762); goto B11762 end;
  B11530:
    D.ResultWord(199);
    begin D.Step(11762); goto B11762 end;
  B11534:
    D.ResultWord(200);
    begin D.Step(11762); goto B11762 end;
  B11538:
    D.ResultWord(201);
    begin D.Step(11762); goto B11762 end;
  B11542:
    D.ResultWord(202);
    begin D.Step(11762); goto B11762 end;
  B11546:
    D.ResultWord(203);
    begin D.Step(11762); goto B11762 end;
  B11550:
    D.ResultWord(204);
    begin D.Step(11552); goto B11552 end;
  B11552:
    begin D.Step(11762); goto B11762 end;
  B11554:
    D.ResultWord(205);
    begin D.Step(11762); goto B11762 end;
  B11558:
    D.ResultWord(206);
    begin D.Step(11762); goto B11762 end;
  B11562:
    D.ResultWord(207);
    begin D.Step(11762); goto B11762 end;
  B11566:
    D.ResultWord(208);
    begin D.Step(11568); goto B11568 end;
  B11568:
    begin D.Step(11762); goto B11762 end;
  B11570:
    D.ResultWord(209);
    begin D.Step(11762); goto B11762 end;
  B11574:
    D.ResultWord(210);
    begin D.Step(11762); goto B11762 end;
  B11578:
    D.ResultWord(211);
    begin D.Step(11762); goto B11762 end;
  B11582:
    D.ResultWord(212);
    begin D.Step(11762); goto B11762 end;
  B11586:
    D.ResultWord(213);
    begin D.Step(11762); goto B11762 end;
  B11590:
    D.ResultWord(214);
    begin D.Step(11762); goto B11762 end;
  B11594:
    D.ResultWord(215);
    begin D.Step(11762); goto B11762 end;
  B11598:
    D.ResultWord(216);
    begin D.Step(11762); goto B11762 end;
  B11602:
    D.ResultWord(217);
    begin D.Step(11762); goto B11762 end;
  B11606:
    D.ResultWord(218);
    begin D.Step(11762); goto B11762 end;
  B11610:
    D.ResultWord(219);
    begin D.Step(11762); goto B11762 end;
  B11614:
    D.ResultWord(220);
    begin D.Step(11762); goto B11762 end;
  B11618:
    D.ResultWord(221);
    begin D.Step(11762); goto B11762 end;
  B11622:
    D.ResultWord(222);
    begin D.Step(11762); goto B11762 end;
  B11626:
    D.ResultWord(223);
    begin D.Step(11762); goto B11762 end;
  B11630:
    D.ResultWord(224);
    begin D.Step(11762); goto B11762 end;
  B11634:
    D.ResultWord(225);
    begin D.Step(11762); goto B11762 end;
  B11638:
    D.ResultWord(226);
    begin D.Step(11762); goto B11762 end;
  B11642:
    D.ResultWord(227);
    begin D.Step(11762); goto B11762 end;
  B11646:
    D.ResultWord(228);
    begin D.Step(11762); goto B11762 end;
  B11650:
    D.ResultWord(229);
    begin D.Step(11762); goto B11762 end;
  B11654:
    D.ResultWord(230);
    begin D.Step(11762); goto B11762 end;
  B11658:
    D.ResultWord(231);
    begin D.Step(11762); goto B11762 end;
  B11662:
    D.ResultWord(232);
    begin D.Step(11762); goto B11762 end;
  B11666:
    D.ResultWord(233);
    begin D.Step(11762); goto B11762 end;
  B11670:
    D.ResultWord(234);
    begin D.Step(11762); goto B11762 end;
  B11674:
    D.ResultWord(235);
    begin D.Step(11762); goto B11762 end;
  B11678:
    D.ResultWord(236);
    begin D.Step(11762); goto B11762 end;
  B11682:
    D.ResultWord(237);
    begin D.Step(11762); goto B11762 end;
  B11686:
    D.ResultWord(238);
    begin D.Step(11762); goto B11762 end;
  B11690:
    D.ResultWord(239);
    begin D.Step(11762); goto B11762 end;
  B11694:
    D.ResultWord(240);
    begin D.Step(11762); goto B11762 end;
  B11698:
    D.ResultWord(241);
    begin D.Step(11762); goto B11762 end;
  B11702:
    D.ResultWord(242);
    begin D.Step(11762); goto B11762 end;
  B11706:
    D.ResultWord(243);
    begin D.Step(11762); goto B11762 end;
  B11710:
    D.ResultWord(244);
    begin D.Step(11762); goto B11762 end;
  B11714:
    D.ResultWord(245);
    begin D.Step(11762); goto B11762 end;
  B11718:
    D.ResultWord(246);
    begin D.Step(11762); goto B11762 end;
  B11722:
    D.ResultWord(247);
    begin D.Step(11762); goto B11762 end;
  B11726:
    D.ResultWord(248);
    begin D.Step(11762); goto B11762 end;
  B11730:
    D.ResultWord(249);
    begin D.Step(11762); goto B11762 end;
  B11734:
    D.ResultWord(250);
    begin D.Step(11762); goto B11762 end;
  B11738:
    D.ResultWord(251);
    begin D.Step(11762); goto B11762 end;
  B11742:
    D.ResultWord(252);
    begin D.Step(11762); goto B11762 end;
  B11746:
    D.ResultWord(253);
    begin D.Step(11762); goto B11762 end;
  B11750:
    D.ResultWord(254);
    begin D.Step(11762); goto B11762 end;
  B11754:
    D.ResultWord(255);
    begin D.Step(11762); goto B11762 end;
  B11758:
    v1 := D.Argument();
    D.ResultWord(256);
    begin D.Step(11762); goto B11762 end;
  B11762:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(11777); goto B11777 end else begin D.Step(11766); goto B11766 end;
  B11766:
    v1 := D.Pool()+839;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 11773;
    D.Enter(58,D.Frame^);
    Exit;
  B11773:
    D.Words[D.Global(3)] := 186;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B11777:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2 > 256);
    if v3=0 then begin PC := 10546; Exit end else begin D.Step(11789); goto B11789 end;
  B11789:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin PC := 10544; Exit end else begin D.Step(11798); goto B11798 end;
  B11798:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine105;
  label B11799;
  var v1: LongInt;
  begin
    case PC of
      11799: goto B11799;
    else D.Trap('invalid continuation') end;
  B11799:
    v1 := D.Global(0)+203;
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine106;
  label B11803, B11814, B11824, B11831, B11838, B11860, B11865, B11868, B11877, B11883, B11887, B11893, B11901;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      11803: goto B11803;
      11814: goto B11814;
      11824: goto B11824;
      11831: goto B11831;
      11838: goto B11838;
      11860: goto B11860;
      11865: goto B11865;
      11868: goto B11868;
      11877: goto B11877;
      11883: goto B11883;
      11887: goto B11887;
      11893: goto B11893;
      11901: goto B11901;
    else D.Trap('invalid continuation') end;
  B11803:
    D.Reserve(6);
    v1 := D.Pool()+1100;
    D.ResultWord(2308);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 11814;
    D.Enter(57,D.Frame^);
    Exit;
  B11814:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 2308);
    if v3=0 then begin D.Step(11838); goto B11838 end else begin D.Step(11824); goto B11824 end;
  B11824:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 11831;
    D.Enter(58,D.Frame^);
    Exit;
  B11831:
    D.Words[D.Global(3)] := 590593;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B11838:
    v1 := D.Global(0)+0;
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Global(0)+0;
    D.Words[D.Check(D.Frame^+8)] := v6;
    D.Words[D.Check(D.Frame^+6)] := 255;
    v7 := D.Token(0,105);
    D.Words[D.Check(D.Frame^+4)] := v7;
    begin D.Step(11860); goto B11860 end;
  B11860:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Global(203)] := 0;
    begin D.Step(11865); goto B11865 end;
  B11865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    PC := 11868;
    D.IndirectCall();
    Exit;
  B11868:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(203)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(11887); goto B11887 end else begin D.Step(11877); goto B11877 end;
  B11877:
    v1 := D.Pool()+1101;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 11883;
    D.Enter(58,D.Frame^);
    Exit;
  B11883:
    D.Words[D.Global(3)] := 206;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B11887:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 255);
    if v2=0 then begin D.Step(11865); if D.Mask^ and 2<>0 then Exit; goto B11865 end else begin D.Step(11893); goto B11893 end;
  B11893:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(11860); if D.Mask^ and 2<>0 then Exit; goto B11860 end else begin D.Step(11901); goto B11901 end;
  B11901:
    v1 := D.Global(0)+0;
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B11910, B11921, B11926, B11928, B11937, B11953, B11958, B11969, B11974, B11980, B11988, B11992, B12000, B12005, B12007, B12011, B12014, B12018, B12021, B12026, B12029, B12031, B12036, B12040, B12045, B12049, B12051, B12056, B12058, B12060, B12062, B12066, B12068, B12070, B12073, B12077, B12079, B12081, B12084, B12089, B12091, B12093, B12097, B12102, B12104, B12109, B12112, B12114, B12119, B12123, B12126, B12128, B12133, B12139, B12144, B12147, B12152, B12154, B12158, B12163, B12166, B12168, B12173, B12179, B12184, B12187, B12192, B12194, B12198, B12203, B12209, B12214, B12220, B12225, B12232, B12237, B12241, B12245, B12253, B12258, B12264, B12269, B12275, B12280, B12316, B12321, B12327, B12332, B12338, B12342, B12352, B12357, B12364, B12368, B12381, B12386;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      11910: goto B11910;
      11921: goto B11921;
      11926: goto B11926;
      11928: goto B11928;
      11937: goto B11937;
      11953: goto B11953;
      11958: goto B11958;
      11969: goto B11969;
      11974: goto B11974;
      11980: goto B11980;
      11988: goto B11988;
      11992: goto B11992;
      12000: goto B12000;
      12005: goto B12005;
      12007: goto B12007;
      12011: goto B12011;
      12014: goto B12014;
      12018: goto B12018;
      12021: goto B12021;
      12026: goto B12026;
      12029: goto B12029;
      12031: goto B12031;
      12036: goto B12036;
      12040: goto B12040;
      12045: goto B12045;
      12049: goto B12049;
      12051: goto B12051;
      12056: goto B12056;
      12058: goto B12058;
      12060: goto B12060;
      12062: goto B12062;
      12066: goto B12066;
      12068: goto B12068;
      12070: goto B12070;
      12073: goto B12073;
      12077: goto B12077;
      12079: goto B12079;
      12081: goto B12081;
      12084: goto B12084;
      12089: goto B12089;
      12091: goto B12091;
      12093: goto B12093;
      12097: goto B12097;
      12102: goto B12102;
      12104: goto B12104;
      12109: goto B12109;
      12112: goto B12112;
      12114: goto B12114;
      12119: goto B12119;
      12123: goto B12123;
      12126: goto B12126;
      12128: goto B12128;
      12133: goto B12133;
      12139: goto B12139;
      12144: goto B12144;
      12147: goto B12147;
      12152: goto B12152;
      12154: goto B12154;
      12158: goto B12158;
      12163: goto B12163;
      12166: goto B12166;
      12168: goto B12168;
      12173: goto B12173;
      12179: goto B12179;
      12184: goto B12184;
      12187: goto B12187;
      12192: goto B12192;
      12194: goto B12194;
      12198: goto B12198;
      12203: goto B12203;
      12209: goto B12209;
      12214: goto B12214;
      12220: goto B12220;
      12225: goto B12225;
      12232: goto B12232;
      12237: goto B12237;
      12241: goto B12241;
      12245: goto B12245;
      12253: goto B12253;
      12258: goto B12258;
      12264: goto B12264;
      12269: goto B12269;
      12275: goto B12275;
      12280: goto B12280;
      12316: goto B12316;
      12321: goto B12321;
      12327: goto B12327;
      12332: goto B12332;
      12338: goto B12338;
      12342: goto B12342;
      12352: goto B12352;
      12357: goto B12357;
      12364: goto B12364;
      12368: goto B12368;
      12381: goto B12381;
      12386: goto B12386;
    else D.Trap('invalid continuation') end;
  B11910:
    v1 := D.Mask^;
    v2 := v1 or (4);
    D.Mask^ := v2;
    v3 := Ord(7 <> 7);
    if v3=0 then begin D.Step(11928); goto B11928 end else begin D.Step(11921); goto B11921 end;
  B11921:
    D.Words[D.Global(3)] := 47824;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B11926:
    begin D.Step(11921); if D.Mask^ and 2<>0 then Exit; goto B11921 end;
  B11928:
    v1 := D.Mask^;
    D.Words[D.Global(7)] := v1;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 11937;
    D.TransferProcess();
    Exit;
  B11937:
    v1 := D.Words[D.Check(Int64(0)+0)];
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Check(Int64(0)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Global(9)] := v4;
    v5 := D.Words[D.Global(7)];
    D.Mask^ := v5;
    v6 := D.ProcessBase^;
    v7 := D.Words[D.Global(8)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(11958); goto B11958 end else begin D.Step(11953); goto B11953 end;
  B11953:
    D.Words[D.Global(3)] := 47825;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B11958:
    D.Reserve(252);
    v1 := D.Reserve(0);
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2) + (252));
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(11974); goto B11974 end else begin D.Step(11969); goto B11969 end;
  B11969:
    D.Words[D.Global(3)] := 47826;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B11974:
    D.Words[D.Global(4)] := 1;
    v1 := LongInt(RolDWord(Cardinal(1),4 and 31));
    D.Words[D.Global(4)] := v1;
    begin D.Step(11980); goto B11980 end;
  B11980:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 0;
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(11992); goto B11992 end else begin D.Step(11988); goto B11988 end;
  B11988:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B11992:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(12005); goto B12005 end else begin D.Step(12000); goto B12000 end;
  B12000:
    D.Words[D.Global(3)] := 257;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12005:
    begin D.Step(12011); goto B12011 end;
  B12007:
    D.Words[D.Global(3)] := 27;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12011:
    begin D.Step(12018); goto B12018 end;
  B12014:
    D.Words[D.Global(3)] := 25;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12018:
    begin D.Step(12026); goto B12026 end;
  B12021:
    D.Words[D.Global(3)] := 282;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12026:
    begin D.Step(12029); goto B12029 end;
  B12029:
    begin D.Step(12036); goto B12036 end;
  B12031:
    D.Words[D.Global(3)] := 538;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12036:
    begin D.Step(12045); goto B12045 end;
  B12040:
    D.Words[D.Global(3)] := 280;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12045:
    begin D.Step(12049); goto B12049 end;
  B12049:
    begin D.Step(12056); goto B12056 end;
  B12051:
    D.Words[D.Global(3)] := 536;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12056:
    begin D.Step(12060); goto B12060 end;
  B12058:
    begin D.Step(12066); goto B12066 end;
  B12060:
    begin D.Step(12058); if D.Mask^ and 2<>0 then Exit; goto B12058 end;
  B12062:
    D.Words[D.Global(3)] := 31;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12066:
    begin D.Step(12070); goto B12070 end;
  B12068:
    begin D.Step(12077); goto B12077 end;
  B12070:
    begin D.Step(12068); if D.Mask^ and 2<>0 then Exit; goto B12068 end;
  B12073:
    D.Words[D.Global(3)] := 29;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12077:
    begin D.Step(12081); goto B12081 end;
  B12079:
    begin D.Step(12089); goto B12089 end;
  B12081:
    begin D.Step(12079); if D.Mask^ and 2<>0 then Exit; goto B12079 end;
  B12084:
    D.Words[D.Global(3)] := 286;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12089:
    begin D.Step(12093); goto B12093 end;
  B12091:
    begin D.Step(12102); goto B12102 end;
  B12093:
    begin D.Step(12091); if D.Mask^ and 2<>0 then Exit; goto B12091 end;
  B12097:
    D.Words[D.Global(3)] := 284;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12102:
    begin D.Step(12109); goto B12109 end;
  B12104:
    D.Words[D.Global(3)] := 2;
    D.ResultWord(30);
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12109:
    begin D.Step(12112); goto B12112 end;
  B12112:
    begin D.Step(12119); goto B12119 end;
  B12114:
    D.Words[D.Global(3)] := 540;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12119:
    begin D.Step(12123); goto B12123 end;
  B12123:
    begin D.Step(12126); goto B12126 end;
  B12126:
    begin D.Step(12133); goto B12133 end;
  B12128:
    D.Words[D.Global(3)] := 446;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12133:
    D.SaveValues();
    v1 := D.Take();
    v2 := Ord(v1 <> 0);
    if v2=0 then begin D.Step(12144); goto B12144 end else begin D.Step(12139); goto B12139 end;
  B12139:
    D.Words[D.Global(3)] := 447;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12144:
    D.ResultWord(1);
    begin D.Step(12154); goto B12154 end;
  B12147:
    D.Words[D.Global(3)] := 702;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12152:
    begin D.Step(12163); goto B12163 end;
  B12154:
    v1 := D.Argument();
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(12163); goto B12163 end else begin D.Step(12158); goto B12158 end;
  B12158:
    D.Words[D.Global(3)] := 958;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12163:
    begin D.Step(12166); goto B12166 end;
  B12166:
    begin D.Step(12173); goto B12173 end;
  B12168:
    D.Words[D.Global(3)] := 447;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12173:
    D.SaveValues();
    v1 := D.Take();
    v2 := Ord(v1 <> 0);
    if v2=0 then begin D.Step(12184); goto B12184 end else begin D.Step(12179); goto B12179 end;
  B12179:
    D.Words[D.Global(3)] := 447;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12184:
    D.ResultWord(0);
    begin D.Step(12194); goto B12194 end;
  B12187:
    D.Words[D.Global(3)] := 703;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12192:
    begin D.Step(12203); goto B12203 end;
  B12194:
    v1 := D.Argument();
    v2 := Ord(v1 <> 0);
    if v2=0 then begin D.Step(12203); goto B12203 end else begin D.Step(12198); goto B12198 end;
  B12198:
    D.Words[D.Global(3)] := 959;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12203:
    v1 := Ord(0=0);
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(12214); goto B12214 end else begin D.Step(12209); goto B12209 end;
  B12209:
    D.Words[D.Global(3)] := 430;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12214:
    v1 := Ord(1=0);
    v2 := Ord(v1 <> 0);
    if v2=0 then begin D.Step(12225); goto B12225 end else begin D.Step(12220); goto B12220 end;
  B12220:
    D.Words[D.Global(3)] := 686;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12225:
    v1 := LongInt(-(Int64(1)));
    v2 := Ord(v1=0);
    v3 := Ord(v2 <> 0);
    if v3=0 then begin D.Step(12237); goto B12237 end else begin D.Step(12232); goto B12232 end;
  B12232:
    D.Words[D.Global(3)] := 942;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12237:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(12245); goto B12245 end else begin D.Step(12241); goto B12241 end;
  B12241:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12245:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(12258); goto B12258 end else begin D.Step(12253); goto B12253 end;
  B12253:
    D.Words[D.Global(3)] := 513;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12258:
    v1 := Ord(12 <> 12);
    D.ResultWord(12);
    if v1=0 then begin D.Step(12269); goto B12269 end else begin D.Step(12264); goto B12264 end;
  B12264:
    D.Words[D.Global(3)] := 437;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12269:
    v1 := D.Argument();
    v2 := Ord(v1 <> 12);
    if v2=0 then begin D.Step(12280); goto B12280 end else begin D.Step(12275); goto B12275 end;
  B12275:
    D.Words[D.Global(3)] := 433;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12280:
    v1 := LongInt(Int64(0) + (1));
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) + (3));
    v4 := LongInt(Int64(v3) + (4));
    v5 := LongInt(Int64(v4) + (5));
    v6 := LongInt(Int64(v5) + (6));
    v7 := LongInt(Int64(v6) + (7));
    v8 := LongInt(Int64(v7) + (8));
    v9 := LongInt(Int64(v8) + (9));
    v10 := LongInt(Int64(v9) + (10));
    v11 := LongInt(Int64(v10) + (11));
    v12 := LongInt(Int64(v11) + (12));
    v13 := LongInt(Int64(v12) + (13));
    v14 := LongInt(Int64(v13) + (14));
    v15 := LongInt(Int64(v14) + (15));
    v16 := Ord(v15 <> 120);
    if v16=0 then begin D.Step(12321); goto B12321 end else begin D.Step(12316); goto B12316 end;
  B12316:
    D.Words[D.Global(3)] := 271;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12321:
    v1 := LongInt(-(Int64(0)));
    v2 := Ord(v1 <> 0);
    if v2=0 then begin D.Step(12332); goto B12332 end else begin D.Step(12327); goto B12327 end;
  B12327:
    D.Words[D.Global(3)] := 527;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12332:
    v1 := Ord(0 <> 0);
    if v1=0 then begin D.Step(12342); goto B12342 end else begin D.Step(12338); goto B12338 end;
  B12338:
    D.Words[D.Global(3)] := 16;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12342:
    v1 := LongInt(RolDWord(Cardinal(15),4 and 31));
    v2 := v1 or (15);
    v3 := Ord(v2 <> 255);
    if v3=0 then begin D.Step(12357); goto B12357 end else begin D.Step(12352); goto B12352 end;
  B12352:
    D.Words[D.Global(3)] := 65296;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12357:
    v1 := Ord(0 <> 0);
    if v1=0 then begin D.Step(12368); goto B12368 end else begin D.Step(12364); goto B12364 end;
  B12364:
    D.Words[D.Global(3)] := 17;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12368:
    v1 := LongInt(RolDWord(Cardinal(255),8 and 31));
    v2 := v1 or (255);
    v3 := Ord(v2 <> 65535);
    if v3=0 then begin D.Step(12386); goto B12386 end else begin D.Step(12381); goto B12381 end;
  B12381:
    D.Words[D.Global(3)] := 65297;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12386:
    v1 := Ord(0 <> 0);
    if v1=0 then begin PC := 12399; Exit end else begin PC := 12395; Exit end;
  end;
  procedure Routine0_1;
  label B12395, B12399, B12409, B12414, B12418, B12422, B12430, B12435, B12439, B12451, B12461, B12466, B12477, B12494, B12499, B12516, B12520, B12533, B12537, B12541, B12549, B12554, B12558, B12607, B12616, B12625, B12634, B12643, B12652, B12661, B12663, B12667, B12675, B12679, B12683, B12691, B12696, B12699, B12708, B12713, B12725, B12729, B12737, B12741, B12745, B12753, B12758, B12770, B12784, B12792, B12800, B12808, B12810, B12814, B12820, B12828, B12836, B12844, B12846, B12850, B12858, B12867, B12876, B12882, B12885, B12887, B12891, B12903, B12912, B12921, B12930, B12932, B12936, B12945, B12954, B12963, B12972, B12974, B12978, B12982, B12986, B12994, B12999, B13054, B13061, B13068, B13075, B13082, B13089, B13096, B13103, B13110, B13117, B13124, B13131, B13133;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      12395: goto B12395;
      12399: goto B12399;
      12409: goto B12409;
      12414: goto B12414;
      12418: goto B12418;
      12422: goto B12422;
      12430: goto B12430;
      12435: goto B12435;
      12439: goto B12439;
      12451: goto B12451;
      12461: goto B12461;
      12466: goto B12466;
      12477: goto B12477;
      12494: goto B12494;
      12499: goto B12499;
      12516: goto B12516;
      12520: goto B12520;
      12533: goto B12533;
      12537: goto B12537;
      12541: goto B12541;
      12549: goto B12549;
      12554: goto B12554;
      12558: goto B12558;
      12607: goto B12607;
      12616: goto B12616;
      12625: goto B12625;
      12634: goto B12634;
      12643: goto B12643;
      12652: goto B12652;
      12661: goto B12661;
      12663: goto B12663;
      12667: goto B12667;
      12675: goto B12675;
      12679: goto B12679;
      12683: goto B12683;
      12691: goto B12691;
      12696: goto B12696;
      12699: goto B12699;
      12708: goto B12708;
      12713: goto B12713;
      12725: goto B12725;
      12729: goto B12729;
      12737: goto B12737;
      12741: goto B12741;
      12745: goto B12745;
      12753: goto B12753;
      12758: goto B12758;
      12770: goto B12770;
      12784: goto B12784;
      12792: goto B12792;
      12800: goto B12800;
      12808: goto B12808;
      12810: goto B12810;
      12814: goto B12814;
      12820: goto B12820;
      12828: goto B12828;
      12836: goto B12836;
      12844: goto B12844;
      12846: goto B12846;
      12850: goto B12850;
      12858: goto B12858;
      12867: goto B12867;
      12876: goto B12876;
      12882: goto B12882;
      12885: goto B12885;
      12887: goto B12887;
      12891: goto B12891;
      12903: goto B12903;
      12912: goto B12912;
      12921: goto B12921;
      12930: goto B12930;
      12932: goto B12932;
      12936: goto B12936;
      12945: goto B12945;
      12954: goto B12954;
      12963: goto B12963;
      12972: goto B12972;
      12974: goto B12974;
      12978: goto B12978;
      12982: goto B12982;
      12986: goto B12986;
      12994: goto B12994;
      12999: goto B12999;
      13054: goto B13054;
      13061: goto B13061;
      13068: goto B13068;
      13075: goto B13075;
      13082: goto B13082;
      13089: goto B13089;
      13096: goto B13096;
      13103: goto B13103;
      13110: goto B13110;
      13117: goto B13117;
      13124: goto B13124;
      13131: goto B13131;
      13133: goto B13133;
    else D.Trap('invalid continuation') end;
  B12395:
    D.Words[D.Global(3)] := 18;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12399:
    v1 := LongInt(-(Int64(1)));
    v2 := Ord(v1 <> -1);
    if v2=0 then begin D.Step(12414); goto B12414 end else begin D.Step(12409); goto B12409 end;
  B12409:
    D.Words[D.Global(3)] := 65298;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12414:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(12422); goto B12422 end else begin D.Step(12418); goto B12418 end;
  B12418:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12422:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(12435); goto B12435 end else begin D.Step(12430); goto B12430 end;
  B12430:
    D.Words[D.Global(3)] := 769;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12435:
    D.Words[D.Global(8)] := 16;
    D.ResultWord(1);
    begin D.Step(12439); goto B12439 end;
  B12439:
    v1 := D.Argument();
    v2 := LongInt(RolDWord(Cardinal(v1),2 and 31));
    v3 := v2 or (1);
    v4 := D.Words[D.Global(8)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Global(8)] := v5;
    v6 := Ord(v5=0);
    D.ResultWord(v3);
    if v6=0 then begin D.Step(12439); if D.Mask^ and 2<>0 then Exit; goto B12439 end else begin D.Step(12451); goto B12451 end;
  B12451:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v2 <> 1431655765);
    if v3=0 then begin D.Step(12466); goto B12466 end else begin D.Step(12461); goto B12461 end;
  B12461:
    D.Words[D.Global(3)] := 21762;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12466:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(15)] := v1;
    v2 := LongInt(-(Int64(1)));
    v3 := v1 xor (v2);
    D.Words[D.Global(14)] := v3;
    v4 := LongInt(RolDWord(Cardinal(8),8 and 31));
    D.Words[D.Global(7)] := v4;
    begin D.Step(12477); goto B12477 end;
  B12477:
    v1 := D.Words[D.Global(8)];
    v2 := v1 or (v1);
    v3 := v1 or (v2);
    v4 := v1 or (v3);
    v5 := v1 or (v4);
    v6 := v1 or (v5);
    v7 := v1 or (v6);
    v8 := D.Words[D.Global(8)];
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(12499); goto B12499 end else begin D.Step(12494); goto B12494 end;
  B12494:
    D.Words[D.Global(3)] := 4354;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12499:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (v1);
    v3 := v1 and (v2);
    v4 := v1 and (v3);
    v5 := v1 and (v4);
    v6 := v1 and (v5);
    v7 := v1 and (v6);
    v8 := D.Words[D.Global(8)];
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(12520); goto B12520 end else begin D.Step(12516); goto B12516 end;
  B12516:
    D.Words[D.Global(3)] := 2;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12520:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(-(Int64(1)));
    v3 := v1 xor (v2);
    D.Words[D.Global(8)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Global(7)] := v5;
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(12477); if D.Mask^ and 2<>0 then Exit; goto B12477 end else begin D.Step(12533); goto B12533 end;
  B12533:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(12541); goto B12541 end else begin D.Step(12537); goto B12537 end;
  B12537:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12541:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(12554); goto B12554 end else begin D.Step(12549); goto B12549 end;
  B12549:
    D.Words[D.Global(3)] := 1025;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12554:
    v1 := LongInt(RolDWord(Cardinal(2),8 and 31));
    D.Words[D.Global(7)] := v1;
    begin D.Step(12558); goto B12558 end;
  B12558:
    D.Words[D.Global(8)] := 536875008;
    D.Words[D.Global(9)] := 134218752;
    D.Words[D.Global(10)] := 33554688;
    D.Words[D.Global(11)] := 8388672;
    D.Words[D.Global(12)] := 2097168;
    D.Words[D.Global(13)] := 524292;
    v1 := Ord(131073 = 131073);
    if v1=0 then begin D.Step(12663); goto B12663 end else begin D.Step(12607); goto B12607 end;
  B12607:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(536875008 = v1);
    if v2=0 then begin D.Step(12663); goto B12663 end else begin D.Step(12616); goto B12616 end;
  B12616:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(134218752 = v1);
    if v2=0 then begin D.Step(12663); goto B12663 end else begin D.Step(12625); goto B12625 end;
  B12625:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(33554688 = v1);
    if v2=0 then begin D.Step(12663); goto B12663 end else begin D.Step(12634); goto B12634 end;
  B12634:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(8388672 = v1);
    if v2=0 then begin D.Step(12663); goto B12663 end else begin D.Step(12643); goto B12643 end;
  B12643:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(2097168 = v1);
    if v2=0 then begin D.Step(12663); goto B12663 end else begin D.Step(12652); goto B12652 end;
  B12652:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(524292 = v1);
    if v2=0 then begin D.Step(12663); goto B12663 end else begin D.Step(12661); goto B12661 end;
  B12661:
    begin D.Step(12667); goto B12667 end;
  B12663:
    D.Words[D.Global(3)] := 3;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12667:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(7)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(12558); if D.Mask^ and 2<>0 then Exit; goto B12558 end else begin D.Step(12675); goto B12675 end;
  B12675:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(12683); goto B12683 end else begin D.Step(12679); goto B12679 end;
  B12679:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12683:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(12696); goto B12696 end else begin D.Step(12691); goto B12691 end;
  B12691:
    D.Words[D.Global(3)] := 1281;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12696:
    D.Words[D.Global(7)] := 32;
    begin D.Step(12699); goto B12699 end;
  B12699:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(RolDWord(Cardinal(1),v1 and 31));
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(RorDWord(Cardinal(v2),v3 and 31));
    v5 := Ord(v4 <> 1);
    if v5=0 then begin D.Step(12713); goto B12713 end else begin D.Step(12708); goto B12708 end;
  B12708:
    D.Words[D.Global(3)] := 4356;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12713:
    v1 := LongInt(-(Int64(1)));
    v2 := 1 xor (v1);
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(RolDWord(Cardinal(v2),v3 and 31));
    v5 := D.Words[D.Global(7)];
    v6 := LongInt(RorDWord(Cardinal(v4),v5 and 31));
    v7 := Ord(v2 <> v6);
    if v7=0 then begin D.Step(12729); goto B12729 end else begin D.Step(12725); goto B12725 end;
  B12725:
    D.Words[D.Global(3)] := 4;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12729:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(7)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(12699); if D.Mask^ and 2<>0 then Exit; goto B12699 end else begin D.Step(12737); goto B12737 end;
  B12737:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(12745); goto B12745 end else begin D.Step(12741); goto B12741 end;
  B12741:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12745:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 6);
    if v3=0 then begin D.Step(12758); goto B12758 end else begin D.Step(12753); goto B12753 end;
  B12753:
    D.Words[D.Global(3)] := 1537;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12758:
    v1 := D.Mask^;
    D.Words[D.Global(7)] := v1;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    v3 := D.ProcessBase^;
    D.Words[D.Global(10)] := v3;
    v4 := D.Global(0)+10;
    D.ResultWord(v4);
    D.ResultWord(v4);
    PC := 12770;
    D.TransferProcess();
    Exit;
  B12770:
    v1 := D.ProcessBase^;
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(8)] := v2;
    v3 := D.ProcessBase^;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Global(9)] := v4;
    v5 := D.Words[D.Global(7)];
    D.Mask^ := v5;
    v6 := D.Check(D.Frame^+0);
    v7 := D.Words[D.Global(8)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(12810); goto B12810 end else begin D.Step(12784); goto B12784 end;
  B12784:
    v1 := D.Check(D.Frame^+255);
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2)+255);
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12810); goto B12810 end else begin D.Step(12792); goto B12792 end;
  B12792:
    v1 := D.Check(D.Frame^+85);
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2)+85);
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12810); goto B12810 end else begin D.Step(12800); goto B12800 end;
  B12800:
    v1 := D.Check(D.Frame^+170);
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2)+170);
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12810); goto B12810 end else begin D.Step(12808); goto B12808 end;
  B12808:
    begin D.Step(12814); goto B12814 end;
  B12810:
    D.Words[D.Global(3)] := 20;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12814:
    v1 := D.Global(0)+0;
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(12846); goto B12846 end else begin D.Step(12820); goto B12820 end;
  B12820:
    v1 := D.Global(0)+255;
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2)+255);
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12846); goto B12846 end else begin D.Step(12828); goto B12828 end;
  B12828:
    v1 := D.Global(0)+85;
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2)+85);
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12846); goto B12846 end else begin D.Step(12836); goto B12836 end;
  B12836:
    v1 := D.Global(0)+170;
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2)+170);
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12846); goto B12846 end else begin D.Step(12844); goto B12844 end;
  B12844:
    begin D.Step(12850); goto B12850 end;
  B12846:
    D.Words[D.Global(3)] := 21;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12850:
    v1 := D.Frame^-1;
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12887); goto B12887 end else begin D.Step(12858); goto B12858 end;
  B12858:
    v1 := D.Frame^-255;
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) - (255));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12887); goto B12887 end else begin D.Step(12867); goto B12867 end;
  B12867:
    v1 := D.Frame^-85;
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) - (85));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12887); goto B12887 end else begin D.Step(12876); goto B12876 end;
  B12876:
    v1 := D.Frame^-170;
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) - (170));
    D.ResultWord(v1);
    D.ResultWord(v3);
    begin D.Step(12882); goto B12882 end;
  B12882:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.Step(12887); goto B12887 end else begin D.Step(12885); goto B12885 end;
  B12885:
    begin D.Step(12891); goto B12891 end;
  B12887:
    D.Words[D.Global(3)] := 241;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12891:
    v1 := LongInt(-(Int64(1)));
    D.Words[D.Global(13)] := v1;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Check(D.Frame^+4);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(15)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(12932); goto B12932 end else begin D.Step(12903); goto B12903 end;
  B12903:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+4);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(14)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(12932); goto B12932 end else begin D.Step(12912); goto B12912 end;
  B12912:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+4);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(13)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(12932); goto B12932 end else begin D.Step(12921); goto B12921 end;
  B12921:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 0);
    if v3=0 then begin D.Step(12932); goto B12932 end else begin D.Step(12930); goto B12930 end;
  B12930:
    begin D.Step(12936); goto B12936 end;
  B12932:
    D.Words[D.Global(3)] := 52;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12936:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(15)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(12974); goto B12974 end else begin D.Step(12945); goto B12945 end;
  B12945:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(14)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(12974); goto B12974 end else begin D.Step(12954); goto B12954 end;
  B12954:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(13)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(12974); goto B12974 end else begin D.Step(12963); goto B12963 end;
  B12963:
    v1 := D.Check(D.Frame^+4);
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 0);
    if v3=0 then begin D.Step(12974); goto B12974 end else begin D.Step(12972); goto B12972 end;
  B12972:
    begin D.Step(12978); goto B12978 end;
  B12974:
    D.Words[D.Global(3)] := 36;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12978:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(12986); goto B12986 end else begin D.Step(12982); goto B12982 end;
  B12982:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12986:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 7);
    if v3=0 then begin D.Step(12999); goto B12999 end else begin D.Step(12994); goto B12994 end;
  B12994:
    D.Words[D.Global(3)] := 1793;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12999:
    D.Words[D.Check(D.Frame^+4)] := 16;
    D.Words[D.Check(D.Frame^+5)] := 32;
    D.Words[D.Check(D.Frame^+6)] := 48;
    D.Words[D.Check(D.Frame^+7)] := 64;
    D.Words[D.Check(D.Frame^+8)] := 128;
    D.Words[D.Check(D.Frame^+9)] := 256;
    D.Words[D.Check(D.Frame^+10)] := 512;
    D.Words[D.Check(D.Frame^+11)] := 1024;
    D.Words[D.Check(D.Frame^+12)] := 2048;
    D.Words[D.Check(D.Frame^+13)] := 4096;
    D.Words[D.Check(D.Frame^+14)] := 8192;
    D.Words[D.Check(D.Frame^+15)] := 16384;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(16 = v1);
    if v2=0 then begin D.Step(13133); goto B13133 end else begin D.Step(13054); goto B13054 end;
  B13054:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(32 = v1);
    if v2=0 then begin D.Step(13133); goto B13133 end else begin D.Step(13061); goto B13061 end;
  B13061:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(48 = v1);
    if v2=0 then begin D.Step(13133); goto B13133 end else begin D.Step(13068); goto B13068 end;
  B13068:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(64 = v1);
    if v2=0 then begin D.Step(13133); goto B13133 end else begin D.Step(13075); goto B13075 end;
  B13075:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(128 = v1);
    if v2=0 then begin D.Step(13133); goto B13133 end else begin D.Step(13082); goto B13082 end;
  B13082:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(256 = v1);
    if v2=0 then begin D.Step(13133); goto B13133 end else begin D.Step(13089); goto B13089 end;
  B13089:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(512 = v1);
    if v2=0 then begin D.Step(13133); goto B13133 end else begin D.Step(13096); goto B13096 end;
  B13096:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(1024 = v1);
    if v2=0 then begin D.Step(13133); goto B13133 end else begin D.Step(13103); goto B13103 end;
  B13103:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(2048 = v1);
    if v2=0 then begin D.Step(13133); goto B13133 end else begin D.Step(13110); goto B13110 end;
  B13110:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(4096 = v1);
    if v2=0 then begin D.Step(13133); goto B13133 end else begin D.Step(13117); goto B13117 end;
  B13117:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(8192 = v1);
    if v2=0 then begin D.Step(13133); goto B13133 end else begin D.Step(13124); goto B13124 end;
  B13124:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(16384 = v1);
    if v2=0 then begin D.Step(13133); goto B13133 end else begin D.Step(13131); goto B13131 end;
  B13131:
    begin PC := 13137; Exit end;
  B13133:
    D.Words[D.Global(3)] := 63;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  end;
  procedure Routine0_2;
  label B13137, B13141, B13145, B13153, B13158, B13205, B13212, B13219, B13226, B13233, B13240, B13247, B13254, B13261, B13268, B13270, B13274, B13278, B13282, B13290, B13295, B13307, B13316, B13325, B13334, B13336, B13340, B13349, B13358, B13367, B13376, B13378, B13382, B13389, B13393, B13397, B13401, B13409, B13414, B13485, B13492, B13499, B13506, B13513, B13520, B13527, B13534, B13541, B13548, B13555, B13562, B13569, B13576, B13578, B13582, B13594, B13598, B13606, B13611, B13654, B13661, B13668, B13675, B13682, B13689, B13696, B13703, B13710, B13712, B13716, B13719, B13720, B13724, B13732, B13737, B13749, B13762, B13766, B13772, B13776, B13784, B13788, B13796, B13800, B13807, B13811, B13815, B13821, B13826, B13827, B13831, B13835, B13836, B13840, B13844, B13845;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      13137: goto B13137;
      13141: goto B13141;
      13145: goto B13145;
      13153: goto B13153;
      13158: goto B13158;
      13205: goto B13205;
      13212: goto B13212;
      13219: goto B13219;
      13226: goto B13226;
      13233: goto B13233;
      13240: goto B13240;
      13247: goto B13247;
      13254: goto B13254;
      13261: goto B13261;
      13268: goto B13268;
      13270: goto B13270;
      13274: goto B13274;
      13278: goto B13278;
      13282: goto B13282;
      13290: goto B13290;
      13295: goto B13295;
      13307: goto B13307;
      13316: goto B13316;
      13325: goto B13325;
      13334: goto B13334;
      13336: goto B13336;
      13340: goto B13340;
      13349: goto B13349;
      13358: goto B13358;
      13367: goto B13367;
      13376: goto B13376;
      13378: goto B13378;
      13382: goto B13382;
      13389: goto B13389;
      13393: goto B13393;
      13397: goto B13397;
      13401: goto B13401;
      13409: goto B13409;
      13414: goto B13414;
      13485: goto B13485;
      13492: goto B13492;
      13499: goto B13499;
      13506: goto B13506;
      13513: goto B13513;
      13520: goto B13520;
      13527: goto B13527;
      13534: goto B13534;
      13541: goto B13541;
      13548: goto B13548;
      13555: goto B13555;
      13562: goto B13562;
      13569: goto B13569;
      13576: goto B13576;
      13578: goto B13578;
      13582: goto B13582;
      13594: goto B13594;
      13598: goto B13598;
      13606: goto B13606;
      13611: goto B13611;
      13654: goto B13654;
      13661: goto B13661;
      13668: goto B13668;
      13675: goto B13675;
      13682: goto B13682;
      13689: goto B13689;
      13696: goto B13696;
      13703: goto B13703;
      13710: goto B13710;
      13712: goto B13712;
      13716: goto B13716;
      13719: goto B13719;
      13720: goto B13720;
      13724: goto B13724;
      13732: goto B13732;
      13737: goto B13737;
      13749: goto B13749;
      13762: goto B13762;
      13766: goto B13766;
      13772: goto B13772;
      13776: goto B13776;
      13784: goto B13784;
      13788: goto B13788;
      13796: goto B13796;
      13800: goto B13800;
      13807: goto B13807;
      13811: goto B13811;
      13815: goto B13815;
      13821: goto B13821;
      13826: goto B13826;
      13827: goto B13827;
      13831: goto B13831;
      13835: goto B13835;
      13836: goto B13836;
      13840: goto B13840;
      13844: goto B13844;
      13845: goto B13845;
    else D.Trap('invalid continuation') end;
  B13137:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(13145); goto B13145 end else begin D.Step(13141); goto B13141 end;
  B13141:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13145:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(13158); goto B13158 end else begin D.Step(13153); goto B13153 end;
  B13153:
    D.Words[D.Global(3)] := 2049;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13158:
    D.Words[D.Check(D.Frame^+16)] := 16;
    D.Words[D.Check(D.Frame^+32)] := 32;
    D.Words[D.Check(D.Frame^+64)] := 64;
    D.Words[D.Check(D.Frame^+128)] := 128;
    D.Words[D.Check(D.Frame^+240)] := 240;
    D.Words[D.Check(D.Frame^+241)] := 241;
    D.Words[D.Check(D.Frame^+242)] := 242;
    D.Words[D.Check(D.Frame^+244)] := 244;
    D.Words[D.Check(D.Frame^+248)] := 248;
    D.Words[D.Check(D.Frame^+255)] := 255;
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(16 = v1);
    if v2=0 then begin D.Step(13270); goto B13270 end else begin D.Step(13205); goto B13205 end;
  B13205:
    v1 := D.Words[D.Check(D.Frame^+32)];
    v2 := Ord(32 = v1);
    if v2=0 then begin D.Step(13270); goto B13270 end else begin D.Step(13212); goto B13212 end;
  B13212:
    v1 := D.Words[D.Check(D.Frame^+64)];
    v2 := Ord(64 = v1);
    if v2=0 then begin D.Step(13270); goto B13270 end else begin D.Step(13219); goto B13219 end;
  B13219:
    v1 := D.Words[D.Check(D.Frame^+128)];
    v2 := Ord(128 = v1);
    if v2=0 then begin D.Step(13270); goto B13270 end else begin D.Step(13226); goto B13226 end;
  B13226:
    v1 := D.Words[D.Check(D.Frame^+240)];
    v2 := Ord(240 = v1);
    if v2=0 then begin D.Step(13270); goto B13270 end else begin D.Step(13233); goto B13233 end;
  B13233:
    v1 := D.Words[D.Check(D.Frame^+241)];
    v2 := Ord(241 = v1);
    if v2=0 then begin D.Step(13270); goto B13270 end else begin D.Step(13240); goto B13240 end;
  B13240:
    v1 := D.Words[D.Check(D.Frame^+242)];
    v2 := Ord(242 = v1);
    if v2=0 then begin D.Step(13270); goto B13270 end else begin D.Step(13247); goto B13247 end;
  B13247:
    v1 := D.Words[D.Check(D.Frame^+244)];
    v2 := Ord(244 = v1);
    if v2=0 then begin D.Step(13270); goto B13270 end else begin D.Step(13254); goto B13254 end;
  B13254:
    v1 := D.Words[D.Check(D.Frame^+248)];
    v2 := Ord(248 = v1);
    if v2=0 then begin D.Step(13270); goto B13270 end else begin D.Step(13261); goto B13261 end;
  B13261:
    v1 := D.Words[D.Check(D.Frame^+255)];
    v2 := Ord(255 = v1);
    if v2=0 then begin D.Step(13270); goto B13270 end else begin D.Step(13268); goto B13268 end;
  B13268:
    begin D.Step(13274); goto B13274 end;
  B13270:
    D.Words[D.Global(3)] := 48;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13274:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(13282); goto B13282 end else begin D.Step(13278); goto B13278 end;
  B13278:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13282:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 9);
    if v3=0 then begin D.Step(13295); goto B13295 end else begin D.Step(13290); goto B13290 end;
  B13290:
    D.Words[D.Global(3)] := 2305;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13295:
    v1 := LongInt(-(Int64(1)));
    D.Words[D.Global(13)] := v1;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Global(8)] := v2;
    v3 := D.Global(0)+8;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(15)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(13336); goto B13336 end else begin D.Step(13307); goto B13307 end;
  B13307:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Global(8)] := v1;
    v2 := D.Global(0)+8;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(14)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13336); goto B13336 end else begin D.Step(13316); goto B13316 end;
  B13316:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Global(8)] := v1;
    v2 := D.Global(0)+8;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(13)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13336); goto B13336 end else begin D.Step(13325); goto B13325 end;
  B13325:
    D.Words[D.Global(8)] := 0;
    v1 := D.Global(0)+8;
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 0);
    if v3=0 then begin D.Step(13336); goto B13336 end else begin D.Step(13334); goto B13334 end;
  B13334:
    begin D.Step(13340); goto B13340 end;
  B13336:
    D.Words[D.Global(3)] := 82;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13340:
    v1 := D.Global(0)+8;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(15)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13378); goto B13378 end else begin D.Step(13349); goto B13349 end;
  B13349:
    v1 := D.Global(0)+8;
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(14)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13378); goto B13378 end else begin D.Step(13358); goto B13358 end;
  B13358:
    v1 := D.Global(0)+8;
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(13)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13378); goto B13378 end else begin D.Step(13367); goto B13367 end;
  B13367:
    v1 := D.Global(0)+8;
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v2 = 0);
    if v3=0 then begin D.Step(13378); goto B13378 end else begin D.Step(13376); goto B13376 end;
  B13376:
    begin D.Step(13382); goto B13382 end;
  B13378:
    D.Words[D.Global(3)] := 66;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13382:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(14)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Global(13)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(13393); goto B13393 end else begin D.Step(13389); goto B13389 end;
  B13389:
    D.Words[D.Global(3)] := 66;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13393:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(13401); goto B13401 end else begin D.Step(13397); goto B13397 end;
  B13397:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13401:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 10);
    if v3=0 then begin D.Step(13414); goto B13414 end else begin D.Step(13409); goto B13409 end;
  B13409:
    D.Words[D.Global(3)] := 2561;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13414:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.Words[D.Global(2)] := 4;
    D.Words[D.Global(3)] := 8;
    D.Words[D.Global(4)] := 16;
    D.Words[D.Global(5)] := 32;
    D.Words[D.Global(6)] := 48;
    D.Words[D.Global(7)] := 64;
    D.Words[D.Global(8)] := 128;
    D.Words[D.Global(9)] := 256;
    D.Words[D.Global(10)] := 512;
    D.Words[D.Global(11)] := 1024;
    D.Words[D.Global(12)] := 2048;
    D.Words[D.Global(13)] := 4096;
    D.Words[D.Global(14)] := 8192;
    D.Words[D.Global(15)] := 16384;
    v5 := D.Words[D.Global(2)];
    v6 := Ord(4 = v5);
    if v6=0 then begin D.Step(13578); goto B13578 end else begin D.Step(13485); goto B13485 end;
  B13485:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(8 = v1);
    if v2=0 then begin D.Step(13578); goto B13578 end else begin D.Step(13492); goto B13492 end;
  B13492:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(16 = v1);
    if v2=0 then begin D.Step(13578); goto B13578 end else begin D.Step(13499); goto B13499 end;
  B13499:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(32 = v1);
    if v2=0 then begin D.Step(13578); goto B13578 end else begin D.Step(13506); goto B13506 end;
  B13506:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(48 = v1);
    if v2=0 then begin D.Step(13578); goto B13578 end else begin D.Step(13513); goto B13513 end;
  B13513:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(64 = v1);
    if v2=0 then begin D.Step(13578); goto B13578 end else begin D.Step(13520); goto B13520 end;
  B13520:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(128 = v1);
    if v2=0 then begin D.Step(13578); goto B13578 end else begin D.Step(13527); goto B13527 end;
  B13527:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(256 = v1);
    if v2=0 then begin D.Step(13578); goto B13578 end else begin D.Step(13534); goto B13534 end;
  B13534:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(512 = v1);
    if v2=0 then begin D.Step(13578); goto B13578 end else begin D.Step(13541); goto B13541 end;
  B13541:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(1024 = v1);
    if v2=0 then begin D.Step(13578); goto B13578 end else begin D.Step(13548); goto B13548 end;
  B13548:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(2048 = v1);
    if v2=0 then begin D.Step(13578); goto B13578 end else begin D.Step(13555); goto B13555 end;
  B13555:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(4096 = v1);
    if v2=0 then begin D.Step(13578); goto B13578 end else begin D.Step(13562); goto B13562 end;
  B13562:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(8192 = v1);
    if v2=0 then begin D.Step(13578); goto B13578 end else begin D.Step(13569); goto B13569 end;
  B13569:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(16384 = v1);
    if v2=0 then begin D.Step(13578); goto B13578 end else begin D.Step(13576); goto B13576 end;
  B13576:
    begin D.Step(13582); goto B13582 end;
  B13578:
    D.Words[D.Global(3)] := 63;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13582:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Global(15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Global(14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(4)] := v4;
    D.SaveValues();
    v5 := D.Take();
    if v5=0 then begin D.Step(13598); goto B13598 end else begin D.Step(13594); goto B13594 end;
  B13594:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13598:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 11);
    if v3=0 then begin D.Step(13611); goto B13611 end else begin D.Step(13606); goto B13606 end;
  B13606:
    D.Words[D.Global(3)] := 2817;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13611:
    D.Words[D.Global(16)] := 16;
    D.Words[D.Global(32)] := 32;
    D.Words[D.Global(64)] := 64;
    D.Words[D.Global(128)] := 128;
    D.Words[D.Global(129)] := 129;
    D.Words[D.Global(130)] := 130;
    D.Words[D.Global(132)] := 132;
    D.Words[D.Global(136)] := 136;
    D.Words[D.Global(143)] := 143;
    v1 := D.Words[D.Global(16)];
    v2 := Ord(16 = v1);
    if v2=0 then begin D.Step(13719); goto B13719 end else begin D.Step(13654); goto B13654 end;
  B13654:
    v1 := D.Words[D.Global(32)];
    v2 := Ord(32 = v1);
    if v2=0 then begin D.Step(13719); goto B13719 end else begin D.Step(13661); goto B13661 end;
  B13661:
    v1 := D.Words[D.Global(64)];
    v2 := Ord(64 = v1);
    if v2=0 then begin D.Step(13719); goto B13719 end else begin D.Step(13668); goto B13668 end;
  B13668:
    v1 := D.Words[D.Global(128)];
    v2 := Ord(128 = v1);
    if v2=0 then begin D.Step(13719); goto B13719 end else begin D.Step(13675); goto B13675 end;
  B13675:
    v1 := D.Words[D.Global(129)];
    v2 := Ord(129 = v1);
    if v2=0 then begin D.Step(13712); goto B13712 end else begin D.Step(13682); goto B13682 end;
  B13682:
    v1 := D.Words[D.Global(130)];
    v2 := Ord(130 = v1);
    if v2=0 then begin D.Step(13712); goto B13712 end else begin D.Step(13689); goto B13689 end;
  B13689:
    v1 := D.Words[D.Global(132)];
    v2 := Ord(132 = v1);
    if v2=0 then begin D.Step(13712); goto B13712 end else begin D.Step(13696); goto B13696 end;
  B13696:
    v1 := D.Words[D.Global(136)];
    v2 := Ord(136 = v1);
    if v2=0 then begin D.Step(13712); goto B13712 end else begin D.Step(13703); goto B13703 end;
  B13703:
    v1 := D.Words[D.Global(143)];
    v2 := Ord(143 = v1);
    if v2=0 then begin D.Step(13712); goto B13712 end else begin D.Step(13710); goto B13710 end;
  B13710:
    begin D.Step(13716); goto B13716 end;
  B13712:
    D.Words[D.Global(3)] := 48;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13716:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(13724); goto B13724 end else begin D.Step(13720); goto B13720 end;
  B13719:
    D.ResultWord(4);
    begin D.Step(13720); goto B13720 end;
  B13720:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13724:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 12);
    if v3=0 then begin D.Step(13737); goto B13737 end else begin D.Step(13732); goto B13732 end;
  B13732:
    D.Words[D.Global(3)] := 3073;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13737:
    v1 := D.Mask^;
    D.Words[D.Global(7)] := v1;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    v3 := D.ProcessBase^;
    D.Words[D.Global(10)] := v3;
    v4 := D.Global(0)+10;
    D.ResultWord(v4);
    D.ResultWord(v4);
    PC := 13749;
    D.TransferProcess();
    Exit;
  B13749:
    v1 := D.ProcessBase^;
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Global(9)] := v3;
    v4 := D.Words[D.Global(7)];
    D.Mask^ := v4;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Global(9)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(13766); goto B13766 end else begin D.Step(13762); goto B13762 end;
  B13762:
    D.Words[D.Global(3)] := 200;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13766:
    v1 := D.Reserve(15);
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(13776); goto B13776 end else begin D.Step(13772); goto B13772 end;
  B13772:
    D.Words[D.Global(3)] := 200;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13776:
    v1 := D.Reserve(0);
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2) + (15));
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(13788); goto B13788 end else begin D.Step(13784); goto B13784 end;
  B13784:
    D.Words[D.Global(3)] := 200;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13788:
    D.Release(15);
    v1 := D.Reserve(0);
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(13800); goto B13800 end else begin D.Step(13796); goto B13796 end;
  B13796:
    D.Words[D.Global(3)] := 176;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13800:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2) + (4));
    D.Words[D.Global(9)] := v3;
    PC := 13807;
    D.Enter(1,D.Frame^);
    Exit;
  B13807:
    v1 := D.Argument();
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(13815); goto B13815 end else begin D.Step(13811); goto B13811 end;
  B13811:
    D.Words[D.Global(3)] := 209;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13815:
    v1 := D.Reserve(0);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(13826); goto B13826 end else begin D.Step(13821); goto B13821 end;
  B13821:
    D.Words[D.Global(3)] := 458;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13826:
    PC := 13827;
    D.Enter(2,D.Frame^);
    Exit;
  B13827:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(13835); goto B13835 end else begin D.Step(13831); goto B13831 end;
  B13831:
    D.Words[D.Global(3)] := 210;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13835:
    PC := 13836;
    D.Enter(3,D.Frame^);
    Exit;
  B13836:
    v1 := D.Argument();
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(13844); goto B13844 end else begin D.Step(13840); goto B13840 end;
  B13840:
    D.Words[D.Global(3)] := 211;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13844:
    PC := 13845;
    D.Enter(4,D.Frame^);
    Exit;
  B13845:
    v1 := D.Argument();
    v2 := Ord(v1 <> 4);
    if v2=0 then begin PC := 13853; Exit end else begin PC := 13849; Exit end;
  end;
  procedure Routine0_3;
  label B13849, B13853, B13854, B13858, B13862, B13863, B13867, B13871, B13872, B13876, B13880, B13881, B13885, B13889, B13890, B13894, B13898, B13899, B13903, B13907, B13908, B13912, B13916, B13917, B13921, B13925, B13926, B13930, B13934, B13935, B13939, B13943, B13944, B13948, B13952, B13956, B13960, B13968, B13973, B13982, B13986, B13991, B13993, B13997, B14002, B14004, B14008, B14013, B14015, B14019, B14024, B14026, B14030, B14035, B14037, B14041, B14046, B14048, B14052, B14057, B14059, B14063, B14068, B14070, B14074, B14079, B14081, B14085, B14090, B14092, B14096, B14101, B14103, B14107, B14112, B14114, B14118, B14123, B14125, B14129, B14134, B14136, B14140, B14145, B14147, B14152, B14157, B14163, B14168, B14172, B14176, B14184, B14189, B14196, B14201, B14208;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      13849: goto B13849;
      13853: goto B13853;
      13854: goto B13854;
      13858: goto B13858;
      13862: goto B13862;
      13863: goto B13863;
      13867: goto B13867;
      13871: goto B13871;
      13872: goto B13872;
      13876: goto B13876;
      13880: goto B13880;
      13881: goto B13881;
      13885: goto B13885;
      13889: goto B13889;
      13890: goto B13890;
      13894: goto B13894;
      13898: goto B13898;
      13899: goto B13899;
      13903: goto B13903;
      13907: goto B13907;
      13908: goto B13908;
      13912: goto B13912;
      13916: goto B13916;
      13917: goto B13917;
      13921: goto B13921;
      13925: goto B13925;
      13926: goto B13926;
      13930: goto B13930;
      13934: goto B13934;
      13935: goto B13935;
      13939: goto B13939;
      13943: goto B13943;
      13944: goto B13944;
      13948: goto B13948;
      13952: goto B13952;
      13956: goto B13956;
      13960: goto B13960;
      13968: goto B13968;
      13973: goto B13973;
      13982: goto B13982;
      13986: goto B13986;
      13991: goto B13991;
      13993: goto B13993;
      13997: goto B13997;
      14002: goto B14002;
      14004: goto B14004;
      14008: goto B14008;
      14013: goto B14013;
      14015: goto B14015;
      14019: goto B14019;
      14024: goto B14024;
      14026: goto B14026;
      14030: goto B14030;
      14035: goto B14035;
      14037: goto B14037;
      14041: goto B14041;
      14046: goto B14046;
      14048: goto B14048;
      14052: goto B14052;
      14057: goto B14057;
      14059: goto B14059;
      14063: goto B14063;
      14068: goto B14068;
      14070: goto B14070;
      14074: goto B14074;
      14079: goto B14079;
      14081: goto B14081;
      14085: goto B14085;
      14090: goto B14090;
      14092: goto B14092;
      14096: goto B14096;
      14101: goto B14101;
      14103: goto B14103;
      14107: goto B14107;
      14112: goto B14112;
      14114: goto B14114;
      14118: goto B14118;
      14123: goto B14123;
      14125: goto B14125;
      14129: goto B14129;
      14134: goto B14134;
      14136: goto B14136;
      14140: goto B14140;
      14145: goto B14145;
      14147: goto B14147;
      14152: goto B14152;
      14157: goto B14157;
      14163: goto B14163;
      14168: goto B14168;
      14172: goto B14172;
      14176: goto B14176;
      14184: goto B14184;
      14189: goto B14189;
      14196: goto B14196;
      14201: goto B14201;
      14208: goto B14208;
    else D.Trap('invalid continuation') end;
  B13849:
    D.Words[D.Global(3)] := 212;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13853:
    PC := 13854;
    D.Enter(5,D.Frame^);
    Exit;
  B13854:
    v1 := D.Argument();
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(13862); goto B13862 end else begin D.Step(13858); goto B13858 end;
  B13858:
    D.Words[D.Global(3)] := 213;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13862:
    PC := 13863;
    D.Enter(6,D.Frame^);
    Exit;
  B13863:
    v1 := D.Argument();
    v2 := Ord(v1 <> 6);
    if v2=0 then begin D.Step(13871); goto B13871 end else begin D.Step(13867); goto B13867 end;
  B13867:
    D.Words[D.Global(3)] := 214;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13871:
    PC := 13872;
    D.Enter(7,D.Frame^);
    Exit;
  B13872:
    v1 := D.Argument();
    v2 := Ord(v1 <> 7);
    if v2=0 then begin D.Step(13880); goto B13880 end else begin D.Step(13876); goto B13876 end;
  B13876:
    D.Words[D.Global(3)] := 215;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13880:
    PC := 13881;
    D.Enter(8,D.Frame^);
    Exit;
  B13881:
    v1 := D.Argument();
    v2 := Ord(v1 <> 8);
    if v2=0 then begin D.Step(13889); goto B13889 end else begin D.Step(13885); goto B13885 end;
  B13885:
    D.Words[D.Global(3)] := 216;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13889:
    PC := 13890;
    D.Enter(9,D.Frame^);
    Exit;
  B13890:
    v1 := D.Argument();
    v2 := Ord(v1 <> 9);
    if v2=0 then begin D.Step(13898); goto B13898 end else begin D.Step(13894); goto B13894 end;
  B13894:
    D.Words[D.Global(3)] := 217;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13898:
    PC := 13899;
    D.Enter(10,D.Frame^);
    Exit;
  B13899:
    v1 := D.Argument();
    v2 := Ord(v1 <> 10);
    if v2=0 then begin D.Step(13907); goto B13907 end else begin D.Step(13903); goto B13903 end;
  B13903:
    D.Words[D.Global(3)] := 218;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13907:
    PC := 13908;
    D.Enter(11,D.Frame^);
    Exit;
  B13908:
    v1 := D.Argument();
    v2 := Ord(v1 <> 11);
    if v2=0 then begin D.Step(13916); goto B13916 end else begin D.Step(13912); goto B13912 end;
  B13912:
    D.Words[D.Global(3)] := 219;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13916:
    PC := 13917;
    D.Enter(12,D.Frame^);
    Exit;
  B13917:
    v1 := D.Argument();
    v2 := Ord(v1 <> 12);
    if v2=0 then begin D.Step(13925); goto B13925 end else begin D.Step(13921); goto B13921 end;
  B13921:
    D.Words[D.Global(3)] := 220;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13925:
    PC := 13926;
    D.Enter(13,D.Frame^);
    Exit;
  B13926:
    v1 := D.Argument();
    v2 := Ord(v1 <> 13);
    if v2=0 then begin D.Step(13934); goto B13934 end else begin D.Step(13930); goto B13930 end;
  B13930:
    D.Words[D.Global(3)] := 221;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13934:
    PC := 13935;
    D.Enter(14,D.Frame^);
    Exit;
  B13935:
    v1 := D.Argument();
    v2 := Ord(v1 <> 14);
    if v2=0 then begin D.Step(13943); goto B13943 end else begin D.Step(13939); goto B13939 end;
  B13939:
    D.Words[D.Global(3)] := 222;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13943:
    PC := 13944;
    D.Enter(15,D.Frame^);
    Exit;
  B13944:
    v1 := D.Argument();
    v2 := Ord(v1 <> 15);
    if v2=0 then begin D.Step(13952); goto B13952 end else begin D.Step(13948); goto B13948 end;
  B13948:
    D.Words[D.Global(3)] := 223;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13952:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(13960); goto B13960 end else begin D.Step(13956); goto B13956 end;
  B13956:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13960:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 13);
    if v3=0 then begin D.Step(13973); goto B13973 end else begin D.Step(13968); goto B13968 end;
  B13968:
    D.Words[D.Global(3)] := 3329;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13973:
    v1 := D.Reserve(0);
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) + (4));
    D.Words[D.Global(9)] := v3;
    PC := 13982;
    D.Enter(1,D.Frame^);
    Exit;
  B13982:
    v1 := D.Argument();
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(13991); goto B13991 end else begin D.Step(13986); goto B13986 end;
  B13986:
    D.Words[D.Global(3)] := 463;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13991:
    PC := 13993;
    D.Enter(2,D.Frame^);
    Exit;
  B13993:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(14002); goto B14002 end else begin D.Step(13997); goto B13997 end;
  B13997:
    D.Words[D.Global(3)] := 719;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14002:
    PC := 14004;
    D.Enter(3,D.Frame^);
    Exit;
  B14004:
    v1 := D.Argument();
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(14013); goto B14013 end else begin D.Step(14008); goto B14008 end;
  B14008:
    D.Words[D.Global(3)] := 975;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14013:
    PC := 14015;
    D.Enter(4,D.Frame^);
    Exit;
  B14015:
    v1 := D.Argument();
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(14024); goto B14024 end else begin D.Step(14019); goto B14019 end;
  B14019:
    D.Words[D.Global(3)] := 1231;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14024:
    PC := 14026;
    D.Enter(5,D.Frame^);
    Exit;
  B14026:
    v1 := D.Argument();
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(14035); goto B14035 end else begin D.Step(14030); goto B14030 end;
  B14030:
    D.Words[D.Global(3)] := 1487;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14035:
    PC := 14037;
    D.Enter(6,D.Frame^);
    Exit;
  B14037:
    v1 := D.Argument();
    v2 := Ord(v1 <> 6);
    if v2=0 then begin D.Step(14046); goto B14046 end else begin D.Step(14041); goto B14041 end;
  B14041:
    D.Words[D.Global(3)] := 1743;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14046:
    PC := 14048;
    D.Enter(7,D.Frame^);
    Exit;
  B14048:
    v1 := D.Argument();
    v2 := Ord(v1 <> 7);
    if v2=0 then begin D.Step(14057); goto B14057 end else begin D.Step(14052); goto B14052 end;
  B14052:
    D.Words[D.Global(3)] := 1999;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14057:
    PC := 14059;
    D.Enter(8,D.Frame^);
    Exit;
  B14059:
    v1 := D.Argument();
    v2 := Ord(v1 <> 8);
    if v2=0 then begin D.Step(14068); goto B14068 end else begin D.Step(14063); goto B14063 end;
  B14063:
    D.Words[D.Global(3)] := 2255;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14068:
    PC := 14070;
    D.Enter(9,D.Frame^);
    Exit;
  B14070:
    v1 := D.Argument();
    v2 := Ord(v1 <> 9);
    if v2=0 then begin D.Step(14079); goto B14079 end else begin D.Step(14074); goto B14074 end;
  B14074:
    D.Words[D.Global(3)] := 2511;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14079:
    PC := 14081;
    D.Enter(10,D.Frame^);
    Exit;
  B14081:
    v1 := D.Argument();
    v2 := Ord(v1 <> 10);
    if v2=0 then begin D.Step(14090); goto B14090 end else begin D.Step(14085); goto B14085 end;
  B14085:
    D.Words[D.Global(3)] := 2767;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14090:
    PC := 14092;
    D.Enter(11,D.Frame^);
    Exit;
  B14092:
    v1 := D.Argument();
    v2 := Ord(v1 <> 11);
    if v2=0 then begin D.Step(14101); goto B14101 end else begin D.Step(14096); goto B14096 end;
  B14096:
    D.Words[D.Global(3)] := 3023;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14101:
    PC := 14103;
    D.Enter(12,D.Frame^);
    Exit;
  B14103:
    v1 := D.Argument();
    v2 := Ord(v1 <> 12);
    if v2=0 then begin D.Step(14112); goto B14112 end else begin D.Step(14107); goto B14107 end;
  B14107:
    D.Words[D.Global(3)] := 3279;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14112:
    PC := 14114;
    D.Enter(13,D.Frame^);
    Exit;
  B14114:
    v1 := D.Argument();
    v2 := Ord(v1 <> 13);
    if v2=0 then begin D.Step(14123); goto B14123 end else begin D.Step(14118); goto B14118 end;
  B14118:
    D.Words[D.Global(3)] := 3535;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14123:
    PC := 14125;
    D.Enter(14,D.Frame^);
    Exit;
  B14125:
    v1 := D.Argument();
    v2 := Ord(v1 <> 14);
    if v2=0 then begin D.Step(14134); goto B14134 end else begin D.Step(14129); goto B14129 end;
  B14129:
    D.Words[D.Global(3)] := 3791;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14134:
    PC := 14136;
    D.Enter(15,D.Frame^);
    Exit;
  B14136:
    v1 := D.Argument();
    v2 := Ord(v1 <> 15);
    if v2=0 then begin D.Step(14145); goto B14145 end else begin D.Step(14140); goto B14140 end;
  B14140:
    D.Words[D.Global(3)] := 4047;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14145:
    PC := 14147;
    D.Enter(16,D.Frame^);
    Exit;
  B14147:
    v1 := D.Argument();
    v2 := Ord(v1 <> 16);
    if v2=0 then begin D.Step(14157); goto B14157 end else begin D.Step(14152); goto B14152 end;
  B14152:
    D.ResultWord(207);
    D.ResultWord(83);
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14157:
    v1 := D.Reserve(0);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(14168); goto B14168 end else begin D.Step(14163); goto B14163 end;
  B14163:
    D.Words[D.Global(3)] := 714;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14168:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14176); goto B14176 end else begin D.Step(14172); goto B14172 end;
  B14172:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14176:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 14);
    if v3=0 then begin D.Step(14189); goto B14189 end else begin D.Step(14184); goto B14184 end;
  B14184:
    D.Words[D.Global(3)] := 3585;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14189:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Take();
    v3 := D.Words[D.Global(15)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(14201); goto B14201 end else begin D.Step(14196); goto B14196 end;
  B14196:
    D.Words[D.Global(3)] := 59880;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14201:
    v1 := D.Words[D.Global(14)];
    D.Store(v1);
    v2 := D.Take();
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin PC := 14213; Exit end else begin D.Step(14208); goto B14208 end;
  B14208:
    D.Words[D.Global(3)] := 59880;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  end;
  procedure Routine0_4;
  label B14213, B14220, B14225, B14229, B14234, B14240, B14259, B14264, B14283, B14287, B14300, B14304, B14308, B14316, B14321, B14325, B14386, B14395, B14404, B14413, B14422, B14431, B14440, B14442, B14447, B14455, B14459, B14463, B14472, B14477, B14529, B14538, B14547, B14556, B14565, B14574, B14583, B14585, B14590, B14594, B14598, B14607, B14613, B14615, B14619, B14623, B14625, B14629, B14633, B14635, B14639, B14643, B14645, B14649, B14653, B14655, B14659, B14663, B14665, B14669, B14673, B14675, B14679, B14683, B14691, B14708, B14714, B14716, B14723, B14725, B14732, B14734, B14741, B14743, B14751, B14759, B14766, B14773, B14780, B14788, B14796, B14804, B14812, B14820, B14828, B14836, B14843, B14851, B14859, B14868, B14870, B14872, B14882, B14892, B14902, B14912;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      14213: goto B14213;
      14220: goto B14220;
      14225: goto B14225;
      14229: goto B14229;
      14234: goto B14234;
      14240: goto B14240;
      14259: goto B14259;
      14264: goto B14264;
      14283: goto B14283;
      14287: goto B14287;
      14300: goto B14300;
      14304: goto B14304;
      14308: goto B14308;
      14316: goto B14316;
      14321: goto B14321;
      14325: goto B14325;
      14386: goto B14386;
      14395: goto B14395;
      14404: goto B14404;
      14413: goto B14413;
      14422: goto B14422;
      14431: goto B14431;
      14440: goto B14440;
      14442: goto B14442;
      14447: goto B14447;
      14455: goto B14455;
      14459: goto B14459;
      14463: goto B14463;
      14472: goto B14472;
      14477: goto B14477;
      14529: goto B14529;
      14538: goto B14538;
      14547: goto B14547;
      14556: goto B14556;
      14565: goto B14565;
      14574: goto B14574;
      14583: goto B14583;
      14585: goto B14585;
      14590: goto B14590;
      14594: goto B14594;
      14598: goto B14598;
      14607: goto B14607;
      14613: goto B14613;
      14615: goto B14615;
      14619: goto B14619;
      14623: goto B14623;
      14625: goto B14625;
      14629: goto B14629;
      14633: goto B14633;
      14635: goto B14635;
      14639: goto B14639;
      14643: goto B14643;
      14645: goto B14645;
      14649: goto B14649;
      14653: goto B14653;
      14655: goto B14655;
      14659: goto B14659;
      14663: goto B14663;
      14665: goto B14665;
      14669: goto B14669;
      14673: goto B14673;
      14675: goto B14675;
      14679: goto B14679;
      14683: goto B14683;
      14691: goto B14691;
      14708: goto B14708;
      14714: goto B14714;
      14716: goto B14716;
      14723: goto B14723;
      14725: goto B14725;
      14732: goto B14732;
      14734: goto B14734;
      14741: goto B14741;
      14743: goto B14743;
      14751: goto B14751;
      14759: goto B14759;
      14766: goto B14766;
      14773: goto B14773;
      14780: goto B14780;
      14788: goto B14788;
      14796: goto B14796;
      14804: goto B14804;
      14812: goto B14812;
      14820: goto B14820;
      14828: goto B14828;
      14836: goto B14836;
      14843: goto B14843;
      14851: goto B14851;
      14859: goto B14859;
      14868: goto B14868;
      14870: goto B14870;
      14872: goto B14872;
      14882: goto B14882;
      14892: goto B14892;
      14902: goto B14902;
      14912: goto B14912;
    else D.Trap('invalid continuation') end;
  B14213:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v1 <> v3);
    D.ResultWord(v2);
    if v4=0 then begin D.Step(14225); goto B14225 end else begin D.Step(14220); goto B14220 end;
  B14220:
    D.Words[D.Global(3)] := 61441;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14225:
    v1 := D.Words[D.Global(15)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(14234); goto B14234 end else begin D.Step(14229); goto B14229 end;
  B14229:
    D.Words[D.Global(3)] := 61442;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14234:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Global(8)] := v1;
    v2 := LongInt(RolDWord(Cardinal(8),2 and 31));
    D.Words[D.Global(7)] := v2;
    begin D.Step(14240); goto B14240 end;
  B14240:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(8)];
    D.RestoreValues(v2);
    v3 := D.Argument();
    v4 := D.Argument();
    v5 := v4 or (v3);
    v6 := D.Argument();
    v7 := v6 or (v5);
    v8 := D.Argument();
    v9 := v8 or (v7);
    v10 := D.Argument();
    v11 := v10 or (v9);
    v12 := D.Argument();
    v13 := v12 or (v11);
    v14 := D.Argument();
    v15 := v14 or (v13);
    v16 := D.Words[D.Global(8)];
    v17 := Ord(v15 <> v16);
    if v17=0 then begin D.Step(14264); goto B14264 end else begin D.Step(14259); goto B14259 end;
  B14259:
    D.Words[D.Global(3)] := 434;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14264:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(8)];
    D.RestoreValues(v2);
    v3 := D.Argument();
    v4 := D.Argument();
    v5 := v4 and (v3);
    v6 := D.Argument();
    v7 := v6 and (v5);
    v8 := D.Argument();
    v9 := v8 and (v7);
    v10 := D.Argument();
    v11 := v10 and (v9);
    v12 := D.Argument();
    v13 := v12 and (v11);
    v14 := D.Argument();
    v15 := v14 and (v13);
    v16 := D.Words[D.Global(8)];
    v17 := Ord(v15 <> v16);
    if v17=0 then begin D.Step(14287); goto B14287 end else begin D.Step(14283); goto B14283 end;
  B14283:
    D.Words[D.Global(3)] := 178;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14287:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(-(Int64(1)));
    v3 := v1 xor (v2);
    D.Words[D.Global(8)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Global(7)] := v5;
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(14240); if D.Mask^ and 2<>0 then Exit; goto B14240 end else begin D.Step(14300); goto B14300 end;
  B14300:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14308); goto B14308 end else begin D.Step(14304); goto B14304 end;
  B14304:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14308:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 15);
    if v3=0 then begin D.Step(14321); goto B14321 end else begin D.Step(14316); goto B14316 end;
  B14316:
    D.Words[D.Global(3)] := 3841;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14321:
    v1 := LongInt(RolDWord(Cardinal(8),2 and 31));
    D.Words[D.Global(7)] := v1;
    begin D.Step(14325); goto B14325 end;
  B14325:
    D.ResultWord(131073);
    D.SaveValues();
    D.RestoreValues(524292);
    D.SaveValues();
    D.RestoreValues(2097168);
    D.SaveValues();
    D.RestoreValues(8388672);
    D.SaveValues();
    D.RestoreValues(33554688);
    D.SaveValues();
    D.RestoreValues(134218752);
    D.SaveValues();
    D.RestoreValues(536875008);
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    v2 := D.Argument();
    D.Words[D.Global(9)] := v2;
    v3 := D.Argument();
    D.Words[D.Global(10)] := v3;
    v4 := D.Argument();
    D.Words[D.Global(11)] := v4;
    v5 := D.Argument();
    D.Words[D.Global(12)] := v5;
    v6 := D.Argument();
    D.Words[D.Global(13)] := v6;
    v7 := D.Argument();
    v8 := Ord(v7 = 131073);
    if v8=0 then begin D.Step(14442); goto B14442 end else begin D.Step(14386); goto B14386 end;
  B14386:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(536875008 = v1);
    if v2=0 then begin D.Step(14442); goto B14442 end else begin D.Step(14395); goto B14395 end;
  B14395:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(134218752 = v1);
    if v2=0 then begin D.Step(14442); goto B14442 end else begin D.Step(14404); goto B14404 end;
  B14404:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(33554688 = v1);
    if v2=0 then begin D.Step(14442); goto B14442 end else begin D.Step(14413); goto B14413 end;
  B14413:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(8388672 = v1);
    if v2=0 then begin D.Step(14442); goto B14442 end else begin D.Step(14422); goto B14422 end;
  B14422:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(2097168 = v1);
    if v2=0 then begin D.Step(14442); goto B14442 end else begin D.Step(14431); goto B14431 end;
  B14431:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(524292 = v1);
    if v2=0 then begin D.Step(14442); goto B14442 end else begin D.Step(14440); goto B14440 end;
  B14440:
    begin D.Step(14447); goto B14447 end;
  B14442:
    D.Words[D.Global(3)] := 690;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14447:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(7)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(14325); if D.Mask^ and 2<>0 then Exit; goto B14325 end else begin D.Step(14455); goto B14455 end;
  B14455:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14463); goto B14463 end else begin D.Step(14459); goto B14459 end;
  B14459:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14463:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 16);
    if v3=0 then begin D.Step(14477); goto B14477 end else begin D.Step(14472); goto B14472 end;
  B14472:
    D.Words[D.Global(3)] := 4097;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14477:
    D.ResultWord(131073);
    D.ResultWord(524292);
    D.ResultWord(2097168);
    D.ResultWord(8388672);
    D.ResultWord(33554688);
    D.ResultWord(134218752);
    D.SaveValues();
    D.Store(536875008);
    v1 := D.Take();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Words[D.Global(8)] := v2;
    v3 := D.Argument();
    D.Words[D.Global(9)] := v3;
    v4 := D.Argument();
    D.Words[D.Global(10)] := v4;
    v5 := D.Argument();
    D.Words[D.Global(11)] := v5;
    v6 := D.Argument();
    D.Words[D.Global(12)] := v6;
    v7 := D.Argument();
    D.Words[D.Global(13)] := v7;
    v8 := D.Argument();
    v9 := Ord(v8 = 131073);
    if v9=0 then begin D.Step(14585); goto B14585 end else begin D.Step(14529); goto B14529 end;
  B14529:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(524292 = v1);
    if v2=0 then begin D.Step(14585); goto B14585 end else begin D.Step(14538); goto B14538 end;
  B14538:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(2097168 = v1);
    if v2=0 then begin D.Step(14585); goto B14585 end else begin D.Step(14547); goto B14547 end;
  B14547:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(8388672 = v1);
    if v2=0 then begin D.Step(14585); goto B14585 end else begin D.Step(14556); goto B14556 end;
  B14556:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(33554688 = v1);
    if v2=0 then begin D.Step(14585); goto B14585 end else begin D.Step(14565); goto B14565 end;
  B14565:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(134218752 = v1);
    if v2=0 then begin D.Step(14585); goto B14585 end else begin D.Step(14574); goto B14574 end;
  B14574:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(536875008 = v1);
    if v2=0 then begin D.Step(14585); goto B14585 end else begin D.Step(14583); goto B14583 end;
  B14583:
    begin D.Step(14590); goto B14590 end;
  B14585:
    D.Words[D.Global(3)] := 180;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14590:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14598); goto B14598 end else begin D.Step(14594); goto B14594 end;
  B14594:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14598:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(4)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin PC := 11980; Exit end else begin D.Step(14607); goto B14607 end;
  B14607:
    D.Words[D.Global(4)] := 1;
    v1 := LongInt(RolDWord(Cardinal(1),4 and 31));
    D.Words[D.Global(4)] := v1;
    begin D.Step(14613); goto B14613 end;
  B14613:
    PC := 14615;
    D.Enter(17,D.Frame^);
    Exit;
  B14615:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14623); goto B14623 end else begin D.Step(14619); goto B14619 end;
  B14619:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14623:
    PC := 14625;
    D.Enter(18,D.Frame^);
    Exit;
  B14625:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14633); goto B14633 end else begin D.Step(14629); goto B14629 end;
  B14629:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14633:
    PC := 14635;
    D.Enter(19,D.Frame^);
    Exit;
  B14635:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14643); goto B14643 end else begin D.Step(14639); goto B14639 end;
  B14639:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14643:
    PC := 14645;
    D.Enter(20,D.Frame^);
    Exit;
  B14645:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14653); goto B14653 end else begin D.Step(14649); goto B14649 end;
  B14649:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14653:
    PC := 14655;
    D.Enter(21,D.Frame^);
    Exit;
  B14655:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14663); goto B14663 end else begin D.Step(14659); goto B14659 end;
  B14659:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14663:
    PC := 14665;
    D.Enter(22,D.Frame^);
    Exit;
  B14665:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14673); goto B14673 end else begin D.Step(14669); goto B14669 end;
  B14669:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14673:
    PC := 14675;
    D.Enter(23,D.Frame^);
    Exit;
  B14675:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14683); goto B14683 end else begin D.Step(14679); goto B14679 end;
  B14679:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14683:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(4)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(14613); if D.Mask^ and 2<>0 then Exit; goto B14613 end else begin D.Step(14691); goto B14691 end;
  B14691:
    D.Words[D.Global(170)] := 2147483520;
    D.Words[D.Global(171)] := 2147483520;
    D.Words[D.Global(172)] := 2147483520;
    D.Words[D.Global(189)] := 2147483520;
    D.Words[D.Global(190)] := 2147483520;
    PC := 14708;
    D.Enter(28,D.Frame^);
    Exit;
  B14708:
    D.Words[D.Global(175)] := 1;
    D.ResultWord(15);
    PC := 14714;
    D.Enter(51,D.Frame^);
    Exit;
  B14714:
    PC := 14716;
    D.Enter(52,D.Frame^);
    Exit;
  B14716:
    v1 := D.Pool()+231;
    D.ResultWord(v1);
    D.ResultWord(62);
    PC := 14723;
    D.Enter(53,D.Frame^);
    Exit;
  B14723:
    PC := 14725;
    D.Enter(52,D.Frame^);
    Exit;
  B14725:
    v1 := D.Pool()+247;
    D.ResultWord(v1);
    D.ResultWord(44);
    PC := 14732;
    D.Enter(53,D.Frame^);
    Exit;
  B14732:
    PC := 14734;
    D.Enter(52,D.Frame^);
    Exit;
  B14734:
    v1 := D.Pool()+259;
    D.ResultWord(v1);
    D.ResultWord(56);
    PC := 14741;
    D.Enter(53,D.Frame^);
    Exit;
  B14741:
    PC := 14743;
    D.Enter(52,D.Frame^);
    Exit;
  B14743:
    v1 := D.Pool()+284;
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(60);
    PC := 14751;
    D.Enter(57,D.Frame^);
    Exit;
  B14751:
    v1 := D.Pool()+300;
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(36);
    PC := 14759;
    D.Enter(57,D.Frame^);
    Exit;
  B14759:
    v1 := D.Pool()+310;
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 14766;
    D.Enter(57,D.Frame^);
    Exit;
  B14766:
    v1 := D.Pool()+313;
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 14773;
    D.Enter(57,D.Frame^);
    Exit;
  B14773:
    v1 := D.Pool()+317;
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 14780;
    D.Enter(57,D.Frame^);
    Exit;
  B14780:
    v1 := D.Pool()+320;
    D.ResultWord(6);
    D.ResultWord(v1);
    D.ResultWord(33);
    PC := 14788;
    D.Enter(57,D.Frame^);
    Exit;
  B14788:
    v1 := D.Pool()+329;
    D.ResultWord(7);
    D.ResultWord(v1);
    D.ResultWord(28);
    PC := 14796;
    D.Enter(57,D.Frame^);
    Exit;
  B14796:
    v1 := D.Pool()+337;
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 14804;
    D.Enter(57,D.Frame^);
    Exit;
  B14804:
    v1 := D.Pool()+346;
    D.ResultWord(9);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 14812;
    D.Enter(57,D.Frame^);
    Exit;
  B14812:
    v1 := D.Pool()+351;
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 14820;
    D.Enter(57,D.Frame^);
    Exit;
  B14820:
    v1 := D.Pool()+358;
    D.ResultWord(11);
    D.ResultWord(v1);
    D.ResultWord(33);
    PC := 14828;
    D.Enter(57,D.Frame^);
    Exit;
  B14828:
    v1 := D.Pool()+367;
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(28);
    PC := 14836;
    D.Enter(57,D.Frame^);
    Exit;
  B14836:
    v1 := D.Pool()+375;
    D.ResultWord(13);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 14843;
    D.Enter(57,D.Frame^);
    Exit;
  B14843:
    v1 := D.Pool()+376;
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(30);
    PC := 14851;
    D.Enter(57,D.Frame^);
    Exit;
  B14851:
    v1 := D.Pool()+384;
    D.ResultWord(15);
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 14859;
    D.Enter(57,D.Frame^);
    Exit;
  B14859:
    v1 := D.Pool()+391;
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 14868;
    D.Enter(57,D.Frame^);
    Exit;
  B14868:
    PC := 14870;
    D.Enter(52,D.Frame^);
    Exit;
  B14870:
    PC := 14872;
    D.Enter(59,D.Frame^);
    Exit;
  B14872:
    v1 := D.Pool()+398;
    D.ResultWord(257);
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 14882;
    D.Enter(57,D.Frame^);
    Exit;
  B14882:
    v1 := D.Pool()+403;
    D.ResultWord(258);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 14892;
    D.Enter(57,D.Frame^);
    Exit;
  B14892:
    v1 := D.Pool()+408;
    D.ResultWord(259);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 14902;
    D.Enter(57,D.Frame^);
    Exit;
  B14902:
    v1 := D.Pool()+413;
    D.ResultWord(260);
    D.ResultWord(v1);
    D.ResultWord(28);
    PC := 14912;
    D.Enter(57,D.Frame^);
    Exit;
  B14912:
    v1 := D.Pool()+421;
    D.ResultWord(261);
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 14922;
    D.Enter(57,D.Frame^);
    Exit;
  end;
  procedure Routine0_5;
  label B14922, B14931, B14933, B14942, B14944, B14946, B14950, B14954, B14956, B14960, B14964, B14966, B14970, B14974, B14976, B14980, B14984, B14986, B14990, B14994, B14996, B15000, B15004, B15006, B15010, B15014, B15016, B15020, B15024, B15026, B15030, B15034, B15036, B15051, B15055, B15059, B15061, B15065, B15069, B15071, B15075, B15079, B15081, B15083, B15087, B15091, B15096, B15100, B15104, B15109, B15113, B15117, B15119, B15123, B15127, B15129, B15131, B15135, B15139, B15141, B15145, B15149, B15151, B15155, B15159, B15161, B15165, B15169, B15171, B15175, B15179, B15181, B15187, B15190, B15194;
  var v1, v2: LongInt;
  begin
    case PC of
      14922: goto B14922;
      14931: goto B14931;
      14933: goto B14933;
      14942: goto B14942;
      14944: goto B14944;
      14946: goto B14946;
      14950: goto B14950;
      14954: goto B14954;
      14956: goto B14956;
      14960: goto B14960;
      14964: goto B14964;
      14966: goto B14966;
      14970: goto B14970;
      14974: goto B14974;
      14976: goto B14976;
      14980: goto B14980;
      14984: goto B14984;
      14986: goto B14986;
      14990: goto B14990;
      14994: goto B14994;
      14996: goto B14996;
      15000: goto B15000;
      15004: goto B15004;
      15006: goto B15006;
      15010: goto B15010;
      15014: goto B15014;
      15016: goto B15016;
      15020: goto B15020;
      15024: goto B15024;
      15026: goto B15026;
      15030: goto B15030;
      15034: goto B15034;
      15036: goto B15036;
      15051: goto B15051;
      15055: goto B15055;
      15059: goto B15059;
      15061: goto B15061;
      15065: goto B15065;
      15069: goto B15069;
      15071: goto B15071;
      15075: goto B15075;
      15079: goto B15079;
      15081: goto B15081;
      15083: goto B15083;
      15087: goto B15087;
      15091: goto B15091;
      15096: goto B15096;
      15100: goto B15100;
      15104: goto B15104;
      15109: goto B15109;
      15113: goto B15113;
      15117: goto B15117;
      15119: goto B15119;
      15123: goto B15123;
      15127: goto B15127;
      15129: goto B15129;
      15131: goto B15131;
      15135: goto B15135;
      15139: goto B15139;
      15141: goto B15141;
      15145: goto B15145;
      15149: goto B15149;
      15151: goto B15151;
      15155: goto B15155;
      15159: goto B15159;
      15161: goto B15161;
      15165: goto B15165;
      15169: goto B15169;
      15171: goto B15171;
      15175: goto B15175;
      15179: goto B15179;
      15181: goto B15181;
      15187: goto B15187;
      15190: goto B15190;
      15194: goto B15194;
    else D.Trap('invalid continuation') end;
  B14922:
    v1 := D.Pool()+427;
    D.ResultWord(262);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 14931;
    D.Enter(57,D.Frame^);
    Exit;
  B14931:
    PC := 14933;
    D.Enter(52,D.Frame^);
    Exit;
  B14933:
    v1 := D.Pool()+429;
    D.ResultWord(4095);
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 14942;
    D.Enter(57,D.Frame^);
    Exit;
  B14942:
    PC := 14944;
    D.Enter(52,D.Frame^);
    Exit;
  B14944:
    PC := 14946;
    D.Enter(60,D.Frame^);
    Exit;
  B14946:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14954); goto B14954 end else begin D.Step(14950); goto B14950 end;
  B14950:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14954:
    PC := 14956;
    D.Enter(63,D.Frame^);
    Exit;
  B14956:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14964); goto B14964 end else begin D.Step(14960); goto B14960 end;
  B14960:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14964:
    PC := 14966;
    D.Enter(65,D.Frame^);
    Exit;
  B14966:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14974); goto B14974 end else begin D.Step(14970); goto B14970 end;
  B14970:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14974:
    PC := 14976;
    D.Enter(68,D.Frame^);
    Exit;
  B14976:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14984); goto B14984 end else begin D.Step(14980); goto B14980 end;
  B14980:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14984:
    PC := 14986;
    D.Enter(69,D.Frame^);
    Exit;
  B14986:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14994); goto B14994 end else begin D.Step(14990); goto B14990 end;
  B14990:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14994:
    PC := 14996;
    D.Enter(70,D.Frame^);
    Exit;
  B14996:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15004); goto B15004 end else begin D.Step(15000); goto B15000 end;
  B15000:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15004:
    PC := 15006;
    D.Enter(71,D.Frame^);
    Exit;
  B15006:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15014); goto B15014 end else begin D.Step(15010); goto B15010 end;
  B15010:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15014:
    PC := 15016;
    D.Enter(73,D.Frame^);
    Exit;
  B15016:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15024); goto B15024 end else begin D.Step(15020); goto B15020 end;
  B15020:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15024:
    PC := 15026;
    D.Enter(80,D.Frame^);
    Exit;
  B15026:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15034); goto B15034 end else begin D.Step(15030); goto B15030 end;
  B15030:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15034:
    PC := 15036;
    D.Enter(52,D.Frame^);
    Exit;
  B15036:
    D.Words[D.Global(195)] := 2147483520;
    D.Words[D.Global(196)] := 2147483520;
    D.Words[D.Global(200)] := 2147483520;
    v1 := LongInt(-(Int64(1)));
    D.Words[D.Global(197)] := v1;
    PC := 15051;
    D.Enter(81,D.Frame^);
    Exit;
  B15051:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15059); goto B15059 end else begin D.Step(15055); goto B15055 end;
  B15055:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15059:
    PC := 15061;
    D.Enter(89,D.Frame^);
    Exit;
  B15061:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15069); goto B15069 end else begin D.Step(15065); goto B15065 end;
  B15065:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15069:
    PC := 15071;
    D.Enter(91,D.Frame^);
    Exit;
  B15071:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15079); goto B15079 end else begin D.Step(15075); goto B15075 end;
  B15075:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15079:
    PC := 15081;
    D.Enter(52,D.Frame^);
    Exit;
  B15081:
    PC := 15083;
    D.Enter(92,D.Frame^);
    Exit;
  B15083:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15091); goto B15091 end else begin D.Step(15087); goto B15087 end;
  B15087:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15091:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    PC := 15096;
    D.Enter(94,D.Frame^);
    Exit;
  B15096:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15104); goto B15104 end else begin D.Step(15100); goto B15100 end;
  B15100:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15104:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    PC := 15109;
    D.Enter(96,D.Frame^);
    Exit;
  B15109:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15117); goto B15117 end else begin D.Step(15113); goto B15113 end;
  B15113:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15117:
    PC := 15119;
    D.Enter(97,D.Frame^);
    Exit;
  B15119:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15127); goto B15127 end else begin D.Step(15123); goto B15123 end;
  B15123:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15127:
    PC := 15129;
    D.Enter(52,D.Frame^);
    Exit;
  B15129:
    PC := 15131;
    D.Enter(98,D.Frame^);
    Exit;
  B15131:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15139); goto B15139 end else begin D.Step(15135); goto B15135 end;
  B15135:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15139:
    PC := 15141;
    D.Enter(99,D.Frame^);
    Exit;
  B15141:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15149); goto B15149 end else begin D.Step(15145); goto B15145 end;
  B15145:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15149:
    PC := 15151;
    D.Enter(103,D.Frame^);
    Exit;
  B15151:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15159); goto B15159 end else begin D.Step(15155); goto B15155 end;
  B15155:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15159:
    PC := 15161;
    D.Enter(104,D.Frame^);
    Exit;
  B15161:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15169); goto B15169 end else begin D.Step(15165); goto B15165 end;
  B15165:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15169:
    PC := 15171;
    D.Enter(106,D.Frame^);
    Exit;
  B15171:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15179); goto B15179 end else begin D.Step(15175); goto B15175 end;
  B15175:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15179:
    PC := 15181;
    D.Enter(52,D.Frame^);
    Exit;
  B15181:
    v1 := D.Pool()+1104;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 15187;
    D.Enter(53,D.Frame^);
    Exit;
  B15187:
    D.Finished^ := True;
    Exit;
  B15190:
    v1 := D.Words[D.Global(0)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    PC := v2;
    Exit;
  B15194:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    428..451: Routine1;
    452..475: Routine2;
    476..499: Routine3;
    500..523: Routine4;
    524..547: Routine5;
    548..571: Routine6;
    572..595: Routine7;
    596..619: Routine8;
    620..643: Routine9;
    644..667: Routine10;
    668..691: Routine11;
    692..715: Routine12;
    716..739: Routine13;
    740..763: Routine14;
    764..787: Routine15;
    788..813: Routine16;
    814..814: Routine17;
    821..941: Routine18;
    942..1616: Routine19;
    1623..1856: Routine19_1;
    1857..2022: Routine20;
    2023..2822: Routine21;
    2823..3220: Routine22;
    3221..3354: Routine23;
    3355..3391: Routine24;
    3462..3489: Routine26;
    3507..3558: Routine27;
    3567..3715: Routine25;
    3734..3891: Routine28;
    3894..3935: Routine29;
    3941..3963: Routine30;
    3964..3984: Routine31;
    3985..3985: Routine32;
    4016..4081: Routine33;
    4082..4135: Routine34;
    4142..4170: Routine36;
    4253..4414: Routine37;
    4415..4435: Routine38;
    4436..4456: Routine39;
    4457..4541: Routine40;
    4542..4612: Routine35;
    4613..4719: Routine41;
    4720..4730: Routine42;
    4731..4794: Routine43;
    4795..4874: Routine44;
    4892..4962: Routine45;
    4963..4988: Routine47;
    4989..5091: Routine46;
    5092..5104: Routine48;
    5105..5113: Routine49;
    5118..5143: Routine50;
    5144..5162: Routine51;
    5163..5169: Routine52;
    5170..5180: Routine53;
    5181..5224: Routine54;
    5225..5271: Routine55;
    5272..5357: Routine56;
    5358..5385: Routine57;
    5386..5394: Routine58;
    5395..5411: Routine59;
    5412..5412: Routine60;
    5419..5419: Routine61;
    5443..5550: Routine62;
    5551..5600: Routine63;
    5601..5640: Routine64;
    5641..5899: Routine65;
    5900..5937: Routine66;
    5938..6145: Routine67;
    6146..6411: Routine68;
    6414..6770: Routine69;
    6776..7137: Routine70;
    7146..7302: Routine71;
    7303..7419: Routine72;
    7420..7486: Routine73;
    7487..7530: Routine74;
    7532..7667: Routine75;
    7672..7791: Routine76;
    7796..7804: Routine77;
    7808..7816: Routine78;
    7820..8159: Routine79;
    8160..8346: Routine80;
    8347..8347: Routine81;
    8354..8354: Routine82;
    8425..8425: Routine83;
    8464..8464: Routine84;
    8491..8501: Routine85;
    8503..8541: Routine86;
    8544..8557: Routine87;
    8566..8616: Routine88;
    8618..8748: Routine89;
    8749..8757: Routine90;
    8759..8894: Routine91;
    8895..8895: Routine92;
    8902..8942: Routine93;
    8943..9139: Routine94;
    9142..9361: Routine95;
    9362..9596: Routine96;
    9597..9794: Routine97;
    9795..9795: Routine98;
    9802..9863: Routine102;
    9864..9915: Routine101;
    9916..9946: Routine100;
    9947..9998: Routine99;
    9999..10501: Routine103;
    10502..10976: Routine104;
    10981..11456: Routine104_1;
    11461..11798: Routine104_2;
    11799..11799: Routine105;
    11803..11901: Routine106;
    11910..12386: Routine0;
    12395..13133: Routine0_1;
    13137..13845: Routine0_2;
    13849..14208: Routine0_3;
    14213..14912: Routine0_4;
    14922..15194: Routine0_5;
  else D.Trap('invalid procedure') end;
end;
end.

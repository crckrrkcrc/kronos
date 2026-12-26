unit ExAot154_krest;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from test/krest.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init154(var Image: TCodeModule);
procedure Run154(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init154(var Image: TCodeModule);
  const DataBytes: array[0..4907] of Byte = (
    107,114,101,115,116,0,0,0,6,7,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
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
    103,97,108,32,69,78,84,67,32,111,114,32,88,73,84,0,155,41,0,0,159,41,0,0,163,41,0,0,167,41,0,0,
    171,41,0,0,175,41,0,0,179,41,0,0,183,41,0,0,187,41,0,0,191,41,0,0,195,41,0,0,199,41,0,0,
    203,41,0,0,207,41,0,0,211,41,0,0,215,41,0,0,219,41,0,0,224,41,0,0,229,41,0,0,234,41,0,0,
    239,41,0,0,244,41,0,0,249,41,0,0,254,41,0,0,3,42,0,0,8,42,0,0,13,42,0,0,18,42,0,0,
    23,42,0,0,28,42,0,0,33,42,0,0,38,42,0,0,43,42,0,0,48,42,0,0,53,42,0,0,58,42,0,0,
    63,42,0,0,68,42,0,0,73,42,0,0,78,42,0,0,83,42,0,0,88,42,0,0,93,42,0,0,98,42,0,0,
    103,42,0,0,108,42,0,0,113,42,0,0,118,42,0,0,123,42,0,0,128,42,0,0,133,42,0,0,138,42,0,0,
    143,42,0,0,148,42,0,0,153,42,0,0,158,42,0,0,163,42,0,0,168,42,0,0,173,42,0,0,178,42,0,0,
    183,42,0,0,188,42,0,0,193,42,0,0,198,42,0,0,203,42,0,0,208,42,0,0,213,42,0,0,218,42,0,0,
    223,42,0,0,228,42,0,0,233,42,0,0,238,42,0,0,243,42,0,0,248,42,0,0,253,42,0,0,2,43,0,0,
    7,43,0,0,12,43,0,0,17,43,0,0,22,43,0,0,27,43,0,0,32,43,0,0,37,43,0,0,42,43,0,0,
    47,43,0,0,52,43,0,0,57,43,0,0,62,43,0,0,67,43,0,0,72,43,0,0,77,43,0,0,82,43,0,0,
    87,43,0,0,92,43,0,0,97,43,0,0,102,43,0,0,107,43,0,0,112,43,0,0,117,43,0,0,122,43,0,0,
    127,43,0,0,132,43,0,0,137,43,0,0,142,43,0,0,147,43,0,0,152,43,0,0,157,43,0,0,162,43,0,0,
    167,43,0,0,172,43,0,0,177,43,0,0,182,43,0,0,187,43,0,0,192,43,0,0,197,43,0,0,202,43,0,0,
    207,43,0,0,212,43,0,0,217,43,0,0,222,43,0,0,227,43,0,0,232,43,0,0,237,43,0,0,242,43,0,0,
    247,43,0,0,252,43,0,0,1,44,0,0,6,44,0,0,11,44,0,0,16,44,0,0,21,44,0,0,26,44,0,0,
    31,44,0,0,36,44,0,0,41,44,0,0,46,44,0,0,51,44,0,0,56,44,0,0,61,44,0,0,66,44,0,0,
    71,44,0,0,76,44,0,0,81,44,0,0,86,44,0,0,91,44,0,0,96,44,0,0,101,44,0,0,106,44,0,0,
    111,44,0,0,116,44,0,0,121,44,0,0,126,44,0,0,131,44,0,0,136,44,0,0,141,44,0,0,146,44,0,0,
    151,44,0,0,156,44,0,0,161,44,0,0,166,44,0,0,171,44,0,0,176,44,0,0,181,44,0,0,186,44,0,0,
    191,44,0,0,196,44,0,0,201,44,0,0,206,44,0,0,211,44,0,0,216,44,0,0,221,44,0,0,226,44,0,0,
    231,44,0,0,236,44,0,0,241,44,0,0,246,44,0,0,251,44,0,0,0,45,0,0,5,45,0,0,10,45,0,0,
    15,45,0,0,20,45,0,0,25,45,0,0,30,45,0,0,35,45,0,0,40,45,0,0,45,45,0,0,50,45,0,0,
    55,45,0,0,60,45,0,0,65,45,0,0,70,45,0,0,75,45,0,0,80,45,0,0,84,45,0,0,88,45,0,0,
    92,45,0,0,96,45,0,0,100,45,0,0,104,45,0,0,108,45,0,0,112,45,0,0,116,45,0,0,120,45,0,0,
    124,45,0,0,128,45,0,0,132,45,0,0,136,45,0,0,140,45,0,0,144,45,0,0,148,45,0,0,152,45,0,0,
    156,45,0,0,160,45,0,0,164,45,0,0,168,45,0,0,172,45,0,0,176,45,0,0,180,45,0,0,184,45,0,0,
    188,45,0,0,192,45,0,0,196,45,0,0,200,45,0,0,204,45,0,0,208,45,0,0,212,45,0,0,216,45,0,0,
    220,45,0,0,224,45,0,0,228,45,0,0,232,45,0,0,236,45,0,0,240,45,0,0,244,45,0,0,248,45,0,0,
    252,45,0,0,0,46,0,0,4,46,0,0,8,46,0,0,12,46,0,0,16,46,0,0,20,46,0,0,24,46,0,0,
    28,46,0,0,32,46,0,0,36,46,0,0,40,46,0,0,44,46,0,0,48,46,0,0,52,46,0,0,56,46,0,0,
    60,46,0,0,64,46,0,0,68,46,0,0,72,46,0,0,67,70,0,0,73,108,108,101,103,97,108,32,67,70,0,0,
    75,82,69,83,84,32,70,73,78,73,83,72,69,68,0,0,228,46,0,0,172,1,0,0,196,1,0,0,220,1,0,0,
    244,1,0,0,12,2,0,0,36,2,0,0,60,2,0,0,84,2,0,0,108,2,0,0,132,2,0,0,156,2,0,0,
    180,2,0,0,204,2,0,0,228,2,0,0,252,2,0,0,20,3,0,0,46,3,0,0,53,3,0,0,174,3,0,0,
    65,7,0,0,231,7,0,0,7,11,0,0,149,12,0,0,27,13,0,0,239,13,0,0,134,13,0,0,179,13,0,0,
    150,14,0,0,54,15,0,0,101,15,0,0,124,15,0,0,145,15,0,0,176,15,0,0,242,15,0,0,190,17,0,0,
    46,16,0,0,157,16,0,0,63,17,0,0,84,17,0,0,105,17,0,0,5,18,0,0,112,18,0,0,123,18,0,0,
    187,18,0,0,28,19,0,0,125,19,0,0,99,19,0,0,228,19,0,0,241,19,0,0,254,19,0,0,8,20,0,0,
    27,20,0,0,34,20,0,0,45,20,0,0,89,20,0,0,136,20,0,0,222,20,0,0,250,20,0,0,3,21,0,0,
    20,21,0,0,27,21,0,0,51,21,0,0,159,21,0,0,209,21,0,0,249,21,0,0,54,23,0,0,92,23,0,0,
    44,24,0,0,56,25,0,0,214,26,0,0,72,28,0,0,229,28,0,0,90,29,0,0,157,29,0,0,202,29,0,0,
    86,30,0,0,210,30,0,0,222,30,0,0,234,30,0,0,62,32,0,0,249,32,0,0,0,33,0,0,71,33,0,0,
    110,33,0,0,137,33,0,0,149,33,0,0,190,33,0,0,212,33,0,0,8,34,0,0,139,34,0,0,149,34,0,0,
    29,35,0,0,36,35,0,0,77,35,0,0,20,36,0,0,240,36,0,0,219,37,0,0,161,38,0,0,57,39,0,0,
    26,39,0,0,230,38,0,0,168,38,0,0,109,39,0,0,100,41,0,0,117,46,0,0,121,46,0,0,188,0,0,0,
    50,0,0,0,187,0,0,0,80,0,0,0,186,0,0,0,16,0,0,0,182,0,0,0,5,0,0,0,181,0,0,0,
    5,0,0,0,180,0,0,0,3,0,0,0);

  begin with Image do begin
    Name := 'krest'; Path := Name+'.pas';
    Pool := 1108; Procs := 107; Code := Procs;
    Multi := 6; Extra := 159;
    Globals := 206; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run154(var PC: Integer; const D: TDirectContext);
  function CPUWord(V: Int64): LongInt;
  begin
    if (V<Low(LongInt)) or (V>High(LongInt)) then
      D.Words[D.Check(D.ProcessBase^+6)]:=$41;
    Result:=LongInt(V)
  end;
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
    v1 := CPUWord(-(Int64(1)));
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
    v1 := CPUWord(-(Int64(88)));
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
    v1 := CPUWord(-(Int64(87)));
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
    v1 := CPUWord(-(Int64(65366)));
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
    v1 := CPUWord(-(Int64(65365)));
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
    v1 := CPUWord(-(Int64(2)));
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
    v6 := CPUWord(Int64(v4) + (v5));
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
    v2 := CPUWord(Int64(v1) - (32));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1918); goto B1918 end;
  B1918:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(RorDWord(Cardinal(v1),v2 and 31));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := CPUWord(Int64(v4) - (v5));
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
    v4 := CPUWord(-(Int64(1)));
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
    v4 := CPUWord(-(Int64(1)));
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
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1895); if D.Mask^ and 2<>0 then Exit; goto B1895 end else begin D.Step(2014); goto B2014 end;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := CPUWord(Int64(v1) - (1));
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
    v2 := CPUWord(Int64(112) + (v1));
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
    v5 := CPUWord(Int64(v4) + (1));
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
    v3 := CPUWord(Int64(v2) + (1));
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
    v3 := CPUWord(Int64(v2) + (1));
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
    v3 := CPUWord(Int64(v2) + (1));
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
    v3 := CPUWord(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 <> v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2972); goto B2972 end end else begin D.Step(2968); goto B2968 end;
  B2968:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := CPUWord(-(Int64(1)));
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
    v3 := CPUWord(Int64(v2) - (1));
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
    v3 := CPUWord(Int64(v2) - (1));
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
    v6 := CPUWord(Int64(v5) - (1));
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
    v4 := CPUWord(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 <> v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(3104); goto B3104 end end else begin D.Step(3098); goto B3098 end;
  B3098:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := CPUWord(Int64(v2) + (1));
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
    v3 := CPUWord(Int64(228) + (v2));
    D.Words[D.Global(3)] := v3;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3114:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := CPUWord(Int64(v1) + (1));
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := CPUWord(Int64(v5) - (1));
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
    v3 := CPUWord(Int64(229) + (v2));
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
    v6 := CPUWord(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 <> v8);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(3169); goto B3169 end end else begin D.Step(3163); goto B3163 end;
  B3163:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := CPUWord(Int64(v2) + (1));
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
    v3 := CPUWord(Int64(228) + (v2));
    D.Words[D.Global(3)] := v3;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3179:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := CPUWord(Int64(v1) + (1));
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Check(D.Frame^+4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := CPUWord(Int64(v6) - (v7));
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
    v3 := CPUWord(Int64(231) + (v2));
    D.Words[D.Global(3)] := v3;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3212:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := CPUWord(Int64(v1) - (1));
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
    v3 := CPUWord(Int64(v2) + (21760));
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(3300); goto B3300 end else begin D.Step(3293); goto B3293 end;
  B3293:
    D.Words[D.Global(3)] := 5570754;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3300:
    v1 := D.Pool()+65280;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v2) + (65280));
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(3318); goto B3318 end else begin D.Step(3311); goto B3311 end;
  B3311:
    D.Words[D.Global(3)] := 16711874;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3318:
    v1 := D.Pool()+43690;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v2) + (43690));
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(3336); goto B3336 end else begin D.Step(3329); goto B3329 end;
  B3329:
    D.Words[D.Global(3)] := 11184834;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B3336:
    v1 := D.Pool()+65535;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v2) + (65535));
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
    v4 := CPUWord(Int64(1015824) + (v3));
    v5 := SarLongInt(v4,2 and 31);
    v6 := CPUWord(Int64(524288) + (v5));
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
    v4 := CPUWord(Int64(v1) + (v3));
    D.Words[D.Global(170)] := v4;
    D.Words[D.Global(171)] := v4;
    v5 := D.Words[D.Global(170)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := CPUWord(Int64(v6) + (12));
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
    v3 := CPUWord(Int64(v2) + (1));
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
    v3 := CPUWord(Int64(v2) + (1));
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
    v2 := CPUWord(Int64(v1) + (1));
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
    v4 := CPUWord(Int64(v3) + (1));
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
    v4 := CPUWord(Int64(v3) + (1));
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
    v10 := CPUWord(Int64(v9) + (1));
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
    v3 := CPUWord(Int64(v2) - (1));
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
    v7 := CPUWord(Int64(v5) + (v6));
    v8 := D.Words[D.Global(181)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := CPUWord(Int64(v7) * (v9));
    v11 := CPUWord(Int64(v2) + (v10));
    v12 := D.Words[D.Global(187)];
    v13 := D.Words[D.Global(179)];
    v14 := D.Words[D.Check(Int64(v12)+(v13))];
    v15 := D.Words[D.Global(180)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := D.Words[D.Global(180)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := CPUWord(Int64(v18) * (127));
    v20 := LongInt(Cardinal(v19) shl (3 and 31));
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := LongInt(Cardinal(v21) shl (3 and 31));
    v23 := CPUWord(Int64(v20) + (v22));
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
    v27 := CPUWord(Int64(v26) + (1));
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
    v3 := CPUWord(Int64(50) - (v2));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(4170); goto B4170 end else begin D.Step(4165); goto B4165 end;
  B4165:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := CPUWord(Int64(50) - (v1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(4170); goto B4170 end;
  B4170:
    v1 := D.Words[D.Global(188)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := CPUWord(Int64(50) - (v4));
    v6 := D.Words[D.Global(180)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := CPUWord(Int64(v5) * (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Global(181)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Global(181)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := CPUWord(Int64(v13) * (v14));
    v16 := CPUWord(Int64(v12) + (v15));
    D.Words[D.Check(D.Frame^+11)] := v16;
    v17 := D.Words[D.Global(181)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Global(180)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := CPUWord(Int64(v22) * (v23));
    v25 := CPUWord(Int64(v20) + (v24));
    v26 := CPUWord(Int64(v19) * (v25));
    v27 := CPUWord(Int64(v18) + (v26));
    D.Words[D.Check(D.Frame^+12)] := v27;
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := CPUWord(Int64(50) - (v28));
    v30 := D.Words[D.Check(D.Frame^+4)];
    v31 := CPUWord(Int64(v29) - (v30));
    v32 := D.Words[D.Global(180)];
    v33 := D.Words[D.Check(Int64(v32)+1)];
    v34 := CPUWord(Int64(v31) * (v33));
    v35 := D.Words[D.Check(D.Frame^+9)];
    v36 := CPUWord(Int64(v34) * (v35));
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
    v47 := CPUWord(Int64(v45) + (v46));
    D.Words[D.Check(D.Frame^+12)] := v47;
    v48 := D.Words[D.Check(D.Frame^+11)];
    v49 := D.Words[D.Check(D.Frame^+9)];
    v50 := D.Words[D.Check(D.Frame^+4)];
    v51 := D.Words[D.Global(180)];
    v52 := D.Words[D.Check(Int64(v51)+1)];
    v53 := CPUWord(Int64(v50) * (v52));
    v54 := CPUWord(Int64(v53) - (1));
    v55 := CPUWord(Int64(v49) * (v54));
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
    v3 := CPUWord(Int64(50) - (v2));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(4281); goto B4281 end else begin D.Step(4276); goto B4276 end;
  B4276:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := CPUWord(Int64(50) - (v1));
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
    v7 := CPUWord(Int64(50) - (v6));
    v8 := D.Words[D.Global(180)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := CPUWord(Int64(v7) * (v9));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Global(181)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Global(180)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := CPUWord(Int64(v15) - (1));
    v17 := D.Words[D.Global(188)];
    v18 := D.Words[D.Check(Int64(v17)+49)];
    v19 := CPUWord(Int64(v16) + (v18));
    v20 := CPUWord(Int64(v13) * (v19));
    v21 := CPUWord(Int64(v12) + (v20));
    D.Words[D.Check(D.Frame^+11)] := v21;
    v22 := D.Words[D.Global(181)];
    v23 := D.Words[D.Check(Int64(v22)+3)];
    v24 := D.Words[D.Check(D.Frame^+9)];
    v25 := D.Words[D.Global(180)];
    v26 := D.Words[D.Check(Int64(v25)+1)];
    v27 := CPUWord(Int64(v26) - (1));
    v28 := D.Words[D.Global(188)];
    v29 := D.Words[D.Check(D.Frame^+4)];
    v30 := CPUWord(Int64(49) - (v29));
    v31 := D.Words[D.Check(Int64(v28)+(v30))];
    v32 := CPUWord(Int64(v27) + (v31));
    v33 := CPUWord(Int64(v24) * (v32));
    v34 := CPUWord(Int64(v23) + (v33));
    D.Words[D.Check(D.Frame^+12)] := v34;
    v35 := D.Words[D.Global(180)];
    v36 := D.Words[D.Check(Int64(v35)+1)];
    v37 := D.Words[D.Check(D.Frame^+5)];
    v38 := D.Words[D.Check(D.Frame^+4)];
    v39 := CPUWord(Int64(v37) + (v38));
    v40 := CPUWord(Int64(50) - (v39));
    v41 := CPUWord(Int64(v36) * (v40));
    v42 := CPUWord(Int64(v41) - (1));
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
    v4 := CPUWord(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(4358); if D.Mask^ and 2<>0 then Exit; goto B4358 end else begin D.Step(4379); goto B4379 end;
  B4379:
    v1 := D.Words[D.Global(180)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := CPUWord(Int64(v2) * (v3));
    v5 := CPUWord(Int64(v4) - (1));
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
    v7 := CPUWord(Int64(v6) + (1));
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
    v2 := CPUWord(Int64(v1) + (1));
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
    v5 := CPUWord(Int64(50) - (v4));
    v6 := D.Words[D.Global(180)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := CPUWord(Int64(v5) * (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Global(181)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := CPUWord(Int64(v10) * (v11));
    v13 := D.Words[D.Global(181)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := CPUWord(Int64(v12) + (v14));
    D.Words[D.Check(D.Frame^+10)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := CPUWord(Int64(50) - (v16));
    v18 := D.Words[D.Global(180)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := CPUWord(Int64(v17) * (v19));
    v21 := CPUWord(Int64(v20) - (1));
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
    v9 := CPUWord(Int64(v8) + (1));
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
    v10 := CPUWord(Int64(v8) * (v9));
    v11 := D.Words[D.Global(181)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := CPUWord(Int64(v10) + (v12));
    D.Words[D.Check(D.Frame^+8)] := v13;
    v14 := D.Words[D.Global(187)];
    v15 := D.Words[D.Check(Int64(v14)+79)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := CPUWord(Int64(v15) - (v16));
    v18 := D.Words[D.Global(180)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := CPUWord(Int64(v17) + (v19));
    D.Words[D.Check(D.Frame^+7)] := v20;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v21 := D.Words[D.Global(180)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := CPUWord(Int64(v22) - (1));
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
    v9 := CPUWord(Int64(v8) + (1));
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
    v10 := CPUWord(Int64(v9) + (1));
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
    v5 := CPUWord(Int64(v4) + (1));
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
    v8 := CPUWord(Int64(v7) - (1));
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
    v7 := CPUWord(Int64(v5) + (v6));
    v8 := D.Words[D.Global(181)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := CPUWord(Int64(v7) * (v9));
    v11 := CPUWord(Int64(v2) + (v10));
    v12 := D.Words[D.Global(187)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v12)+(v13))];
    v15 := D.Words[D.Global(180)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := D.Words[D.Global(180)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := CPUWord(Int64(v18) * (v19));
    v21 := LongInt(Cardinal(v20) shl (3 and 31));
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := LongInt(Cardinal(v22) shl (3 and 31));
    v24 := CPUWord(Int64(v21) + (v23));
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
    v28 := CPUWord(Int64(v27) + (1));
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
    v2 := CPUWord(Int64(v1) + (1));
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
    v2 := CPUWord(Int64(v1) + (1));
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
    v2 := CPUWord(Int64(v1) + (1));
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
    v2 := CPUWord(Int64(v1) + (1));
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
  label B5118, B5127;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5118: goto B5118;
      5127: goto B5127;
    else D.Trap('invalid continuation') end;
  B5118:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5127;
    D.Enter(46,D.Frame^);
    Exit;
  B5127:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B5128, B5146;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5128: goto B5128;
      5146: goto B5146;
    else D.Trap('invalid continuation') end;
  B5128:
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
    PC := 5146;
    D.Enter(50,D.Frame^);
    Exit;
  B5146:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B5147, B5153;
  var v1: LongInt;
  begin
    case PC of
      5147: goto B5147;
      5153: goto B5153;
    else D.Trap('invalid continuation') end;
  B5147:
    v1 := D.Pool()+227;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 5153;
    D.Enter(50,D.Frame^);
    Exit;
  B5153:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B5154, B5162, B5164;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5154: goto B5154;
      5162: goto B5162;
      5164: goto B5164;
    else D.Trap('invalid continuation') end;
  B5154:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5162;
    D.Enter(50,D.Frame^);
    Exit;
  B5162:
    PC := 5164;
    D.Enter(52,D.Frame^);
    Exit;
  B5164:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B5165, B5184, B5189, B5193, B5198, B5202, B5208;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5165: goto B5165;
      5184: goto B5184;
      5189: goto B5189;
      5193: goto B5193;
      5198: goto B5198;
      5202: goto B5202;
      5208: goto B5208;
    else D.Trap('invalid continuation') end;
  B5165:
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
    if v9=0 then begin D.Step(5198); goto B5198 end else begin D.Step(5184); goto B5184 end;
  B5184:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5202); goto B5202 end else begin D.Step(5189); goto B5189 end;
  B5189:
    D.ResultWord(32);
    PC := 5193;
    D.Enter(51,D.Frame^);
    Exit;
  B5193:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(5184); if D.Mask^ and 2<>0 then Exit; goto B5184 end;
  B5198:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5202;
    D.Enter(54,D.Frame^);
    Exit;
  B5202:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := CPUWord(Int64(48) + (v1));
    D.ResultWord(v2);
    PC := 5208;
    D.Enter(51,D.Frame^);
    Exit;
  B5208:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B5209, B5220, B5222, B5229, B5235, B5236, B5241, B5245, B5251, B5255;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5209: goto B5209;
      5220: goto B5220;
      5222: goto B5222;
      5229: goto B5229;
      5235: goto B5235;
      5236: goto B5236;
      5241: goto B5241;
      5245: goto B5245;
      5251: goto B5251;
      5255: goto B5255;
    else D.Trap('invalid continuation') end;
  B5209:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(5222); goto B5222 end else begin D.Step(5220); goto B5220 end;
  B5220:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(5222); goto B5222 end;
  B5222:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5236); goto B5236 end else begin D.Step(5229); goto B5229 end;
  B5229:
    v1 := D.Pool()+228;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 5235;
    D.Enter(50,D.Frame^);
    Exit;
  B5235:
    D.ReturnFrame();
    Exit;
  B5236:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5251); goto B5251 end else begin D.Step(5241); goto B5241 end;
  B5241:
    D.ResultWord(45);
    PC := 5245;
    D.Enter(51,D.Frame^);
    Exit;
  B5245:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := CPUWord(Abs(Int64(v2)));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(5251); goto B5251 end;
  B5251:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5255;
    D.Enter(54,D.Frame^);
    Exit;
  B5255:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B5256, B5265, B5267, B5272, B5276, B5282, B5286, B5291, B5301, B5303, B5308, B5321, B5328, B5333, B5336, B5341;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5256: goto B5256;
      5265: goto B5265;
      5267: goto B5267;
      5272: goto B5272;
      5276: goto B5276;
      5282: goto B5282;
      5286: goto B5286;
      5291: goto B5291;
      5301: goto B5301;
      5303: goto B5303;
      5308: goto B5308;
      5321: goto B5321;
      5328: goto B5328;
      5333: goto B5333;
      5336: goto B5336;
      5341: goto B5341;
    else D.Trap('invalid continuation') end;
  B5256:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(5267); goto B5267 end else begin D.Step(5265); goto B5265 end;
  B5265:
    D.Words[D.Check(D.Frame^+4)] := 8;
    begin D.Step(5267); goto B5267 end;
  B5267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(5282); goto B5282 end else begin D.Step(5272); goto B5272 end;
  B5272:
    D.ResultWord(32);
    PC := 5276;
    D.Enter(51,D.Frame^);
    Exit;
  B5276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5267); if D.Mask^ and 2<>0 then Exit; goto B5267 end;
  B5282:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := CPUWord(Int64(8) - (v1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5286); goto B5286 end;
  B5286:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5301); goto B5301 end else begin D.Step(5291); goto B5291 end;
  B5291:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := CPUWord(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(5286); if D.Mask^ and 2<>0 then Exit; goto B5286 end;
  B5301:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(5303); goto B5303 end;
  B5303:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5341); goto B5341 end else begin D.Step(5308); goto B5308 end;
  B5308:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := v2 and (15);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 > 9);
    if v4=0 then begin D.Step(5328); goto B5328 end else begin D.Step(5321); goto B5321 end;
  B5321:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],55);
    begin D.Step(5333); goto B5333 end;
  B5328:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],48);
    begin D.Step(5333); goto B5333 end;
  B5333:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5336;
    D.Enter(51,D.Frame^);
    Exit;
  B5336:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(5303); if D.Mask^ and 2<>0 then Exit; goto B5303 end;
  B5341:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B5342, B5353, B5357, B5363, B5367, B5369;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5342: goto B5342;
      5353: goto B5353;
      5357: goto B5357;
      5363: goto B5363;
      5367: goto B5367;
      5369: goto B5369;
    else D.Trap('invalid continuation') end;
  B5342:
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
    PC := 5353;
    D.Enter(50,D.Frame^);
    Exit;
  B5353:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 5357;
    D.Enter(56,D.Frame^);
    Exit;
  B5357:
    v1 := D.Pool()+276;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5363;
    D.Enter(50,D.Frame^);
    Exit;
  B5363:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5367;
    D.Enter(50,D.Frame^);
    Exit;
  B5367:
    PC := 5369;
    D.Enter(52,D.Frame^);
    Exit;
  B5369:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B5370, B5378;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5370: goto B5370;
      5378: goto B5378;
    else D.Trap('invalid continuation') end;
  B5370:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5378;
    D.Enter(53,D.Frame^);
    Exit;
  B5378:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B5379, B5387, B5395;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5379: goto B5379;
      5387: goto B5387;
      5395: goto B5395;
    else D.Trap('invalid continuation') end;
  B5379:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 524288;
    begin D.Step(5387); goto B5387 end;
  B5387:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5387); if D.Mask^ and 2<>0 then Exit; goto B5387 end else begin D.Step(5395); goto B5395 end;
  B5395:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B5396;
  begin
    case PC of
      5396: goto B5396;
    else D.Trap('invalid continuation') end;
  B5396:
    D.Words[D.Global(2)] := 512;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B5403;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5403: goto B5403;
    else D.Trap('invalid continuation') end;
  B5403:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+3);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := CPUWord(Int64(v2) - (1));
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
  label B5427, B5464, B5476, B5483, B5487, B5490, B5499, B5506, B5511, B5522, B5529, B5534;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5427: goto B5427;
      5464: goto B5464;
      5476: goto B5476;
      5483: goto B5483;
      5487: goto B5487;
      5490: goto B5490;
      5499: goto B5499;
      5506: goto B5506;
      5511: goto B5511;
      5522: goto B5522;
      5529: goto B5529;
      5534: goto B5534;
    else D.Trap('invalid continuation') end;
  B5427:
    D.Reserve(5);
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+3);
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := CPUWord(Int64(v3) - (1));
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
    if v11=0 then begin D.Step(5511); goto B5511 end else begin D.Step(5464); goto B5464 end;
  B5464:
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
    if v7=0 then begin D.Step(5487); goto B5487 end else begin D.Step(5476); goto B5476 end;
  B5476:
    v1 := D.Pool()+432;
    D.ResultWord(v1);
    D.ResultWord(39);
    PC := 5483;
    D.Enter(58,D.Frame^);
    Exit;
  B5483:
    D.Words[D.Global(3)] := 131;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B5487:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5490;
    D.Enter(61,D.Frame^);
    Exit;
  B5490:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(5511); goto B5511 end else begin D.Step(5499); goto B5499 end;
  B5499:
    v1 := D.Pool()+442;
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 5506;
    D.Enter(58,D.Frame^);
    Exit;
  B5506:
    D.Words[D.Global(3)] := 33738;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B5511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    v2 := D.Mask^;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(5534); goto B5534 end else begin D.Step(5522); goto B5522 end;
  B5522:
    v1 := D.Pool()+449;
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 5529;
    D.Enter(58,D.Frame^);
    Exit;
  B5529:
    D.Words[D.Global(3)] := 33666;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B5534:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B5535, B5546, B5556, B5563, B5570, B5574, B5576, B5584;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5535: goto B5535;
      5546: goto B5546;
      5556: goto B5556;
      5563: goto B5563;
      5570: goto B5570;
      5574: goto B5574;
      5576: goto B5576;
      5584: goto B5584;
    else D.Trap('invalid continuation') end;
  B5535:
    D.Reserve(1);
    v1 := D.Pool()+455;
    D.ResultWord(513);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 5546;
    D.Enter(57,D.Frame^);
    Exit;
  B5546:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 513);
    if v3=0 then begin D.Step(5570); goto B5570 end else begin D.Step(5556); goto B5556 end;
  B5556:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 5563;
    D.Enter(58,D.Frame^);
    Exit;
  B5563:
    D.Words[D.Global(3)] := 131329;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B5570:
    D.Words[D.Check(D.Frame^+4)] := 4096;
    begin D.Step(5574); goto B5574 end;
  B5574:
    PC := 5576;
    D.Enter(62,D.Frame^);
    Exit;
  B5576:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5574); if D.Mask^ and 2<>0 then Exit; goto B5574 end else begin D.Step(5584); goto B5584 end;
  B5584:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B5585, B5598, B5600, B5604, B5611, B5616, B5618, B5621, B5624;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5585: goto B5585;
      5598: goto B5598;
      5600: goto B5600;
      5604: goto B5604;
      5611: goto B5611;
      5616: goto B5616;
      5618: goto B5618;
      5621: goto B5621;
      5624: goto B5624;
    else D.Trap('invalid continuation') end;
  B5585:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ProcessBase^;
    v5 := CPUWord(Int64(v4) + (6));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=0 then begin D.Step(5624); goto B5624 end else begin D.Step(5598); goto B5598 end;
  B5598:
    PC := 5600;
    D.Enter(52,D.Frame^);
    Exit;
  B5600:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5604;
    D.Enter(50,D.Frame^);
    Exit;
  B5604:
    v1 := D.Pool()+458;
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 5611;
    D.Enter(50,D.Frame^);
    Exit;
  B5611:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 5616;
    D.Enter(56,D.Frame^);
    Exit;
  B5616:
    PC := 5618;
    D.Enter(52,D.Frame^);
    Exit;
  B5618:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v1;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B5621:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(5624); goto B5624 end;
  B5624:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B5625, B5636, B5646, B5653, B5660, B5673, B5688, B5690, B5695, B5700, B5712, B5722, B5727, B5732, B5748, B5750, B5756, B5760, B5764, B5768, B5772, B5776, B5782, B5787, B5793, B5799, B5805, B5815, B5831, B5836, B5838, B5845, B5852, B5858, B5863, B5872, B5887, B5892, B5894, B5901, B5907, B5913, B5918, B5927, B5941;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5625: goto B5625;
      5636: goto B5636;
      5646: goto B5646;
      5653: goto B5653;
      5660: goto B5660;
      5673: goto B5673;
      5688: goto B5688;
      5690: goto B5690;
      5695: goto B5695;
      5700: goto B5700;
      5712: goto B5712;
      5722: goto B5722;
      5727: goto B5727;
      5732: goto B5732;
      5748: goto B5748;
      5750: goto B5750;
      5756: goto B5756;
      5760: goto B5760;
      5764: goto B5764;
      5768: goto B5768;
      5772: goto B5772;
      5776: goto B5776;
      5782: goto B5782;
      5787: goto B5787;
      5793: goto B5793;
      5799: goto B5799;
      5805: goto B5805;
      5815: goto B5815;
      5831: goto B5831;
      5836: goto B5836;
      5838: goto B5838;
      5845: goto B5845;
      5852: goto B5852;
      5858: goto B5858;
      5863: goto B5863;
      5872: goto B5872;
      5887: goto B5887;
      5892: goto B5892;
      5894: goto B5894;
      5901: goto B5901;
      5907: goto B5907;
      5913: goto B5913;
      5918: goto B5918;
      5927: goto B5927;
      5941: goto B5941;
    else D.Trap('invalid continuation') end;
  B5625:
    D.Reserve(7);
    v1 := D.Pool()+464;
    D.ResultWord(514);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 5636;
    D.Enter(57,D.Frame^);
    Exit;
  B5636:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 514);
    if v3=0 then begin D.Step(5660); goto B5660 end else begin D.Step(5646); goto B5646 end;
  B5646:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 5653;
    D.Enter(58,D.Frame^);
    Exit;
  B5653:
    D.Words[D.Global(3)] := 131585;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B5660:
    v1 := D.ProcessBase^;
    v2 := CPUWord(Int64(v1) + (6));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Mask^;
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 256;
    begin D.Step(5673); goto B5673 end;
  B5673:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := v1 and not (v2);
    D.Mask^ := v3;
    v4 := D.Pool()+467;
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(47827);
    PC := 5688;
    D.Enter(64,D.Frame^);
    Exit;
  B5688:
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(5690); goto B5690 end;
  B5690:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5805); goto B5805 end else begin D.Step(5695); goto B5695 end;
  B5695:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(5712); goto B5712 end else begin D.Step(5700); goto B5700 end;
  B5700:
    D.Words[D.Check(D.Frame^+6)] := 1073741823;
    v1 := CPUWord(Int64(1073741823) - (1));
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(5722); goto B5722 end;
  B5712:
    D.Words[D.Check(D.Frame^+6)] := -1073741824;
    v1 := CPUWord(Int64(-1073741824) + (1));
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(5722); goto B5722 end;
  B5722:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5799); goto B5799 end else begin D.Step(5727); goto B5727 end;
  B5727:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5793); goto B5793 end else begin D.Step(5732); goto B5732 end;
  B5732:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := CPUWord(-(Int64(v2)));
    v4 := CPUWord(Int64(v3) - (1));
    v5 := CPUWord(Int64(v1) - (v4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := CPUWord(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := CPUWord(Int64(v9) - (1));
    v11 := Ord(v8 <> v10);
    if v11=0 then begin D.Step(5787); goto B5787 end else begin D.Step(5748); goto B5748 end;
  B5748:
    PC := 5750;
    D.Enter(52,D.Frame^);
    Exit;
  B5750:
    v1 := D.Pool()+468;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 5756;
    D.Enter(50,D.Frame^);
    Exit;
  B5756:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 5760;
    D.Enter(56,D.Frame^);
    Exit;
  B5760:
    D.ResultWord(43);
    PC := 5764;
    D.Enter(51,D.Frame^);
    Exit;
  B5764:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 5768;
    D.Enter(56,D.Frame^);
    Exit;
  B5768:
    D.ResultWord(35);
    PC := 5772;
    D.Enter(51,D.Frame^);
    Exit;
  B5772:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 5776;
    D.Enter(56,D.Frame^);
    Exit;
  B5776:
    v1 := D.Pool()+471;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 5782;
    D.Enter(53,D.Frame^);
    Exit;
  B5782:
    D.Words[D.Global(3)] := 392;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B5787:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5727); if D.Mask^ and 2<>0 then Exit; goto B5727 end;
  B5793:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(5722); if D.Mask^ and 2<>0 then Exit; goto B5722 end;
  B5799:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(5690); if D.Mask^ and 2<>0 then Exit; goto B5690 end;
  B5805:
    v1 := D.Pool()+472;
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(34953);
    PC := 5815;
    D.Enter(64,D.Frame^);
    Exit;
  B5815:
    v1 := CPUWord(-(Int64(2)));
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := CPUWord(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 65);
    if v6=0 then begin D.Step(5836); goto B5836 end else begin D.Step(5831); goto B5831 end;
  B5831:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(5863); goto B5863 end;
  B5836:
    PC := 5838;
    D.Enter(52,D.Frame^);
    Exit;
  B5838:
    v1 := D.Pool()+477;
    D.ResultWord(v1);
    D.ResultWord(43);
    PC := 5845;
    D.Enter(50,D.Frame^);
    Exit;
  B5845:
    v1 := CPUWord(-(Int64(2)));
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 5852;
    D.Enter(56,D.Frame^);
    Exit;
  B5852:
    v1 := D.Pool()+488;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 5858;
    D.Enter(53,D.Frame^);
    Exit;
  B5858:
    D.Words[D.Global(3)] := 648;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B5863:
    v1 := D.Pool()+491;
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(904);
    PC := 5872;
    D.Enter(64,D.Frame^);
    Exit;
  B5872:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 65);
    if v5=0 then begin D.Step(5892); goto B5892 end else begin D.Step(5887); goto B5887 end;
  B5887:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(5918); goto B5918 end;
  B5892:
    PC := 5894;
    D.Enter(52,D.Frame^);
    Exit;
  B5894:
    v1 := D.Pool()+495;
    D.ResultWord(v1);
    D.ResultWord(43);
    PC := 5901;
    D.Enter(50,D.Frame^);
    Exit;
  B5901:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 5907;
    D.Enter(56,D.Frame^);
    Exit;
  B5907:
    v1 := D.Pool()+506;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 5913;
    D.Enter(53,D.Frame^);
    Exit;
  B5913:
    D.Words[D.Global(3)] := 393;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B5918:
    v1 := D.Pool()+509;
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(649);
    PC := 5927;
    D.Enter(64,D.Frame^);
    Exit;
  B5927:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := CPUWord(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5673); if D.Mask^ and 2<>0 then Exit; goto B5673 end else begin D.Step(5941); goto B5941 end;
  B5941:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B5942, B5945, B5951, B5955, B5959, B5963, B5966, B5972, B5973, B5979;
  var v1, v2: LongInt;
  begin
    case PC of
      5942: goto B5942;
      5945: goto B5945;
      5951: goto B5951;
      5955: goto B5955;
      5959: goto B5959;
      5963: goto B5963;
      5966: goto B5966;
      5972: goto B5972;
      5973: goto B5973;
      5979: goto B5979;
    else D.Trap('invalid continuation') end;
  B5942:
    D.SaveValues();
    PC := 5945;
    D.Enter(52,D.Frame^);
    Exit;
  B5945:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5951;
    D.Enter(50,D.Frame^);
    Exit;
  B5951:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 5955;
    D.Enter(56,D.Frame^);
    Exit;
  B5955:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5959;
    D.Enter(50,D.Frame^);
    Exit;
  B5959:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 5963;
    D.Enter(56,D.Frame^);
    Exit;
  B5963:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5973); goto B5973 end else begin D.Step(5966); goto B5966 end;
  B5966:
    v1 := D.Pool()+513;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 5972;
    D.Enter(53,D.Frame^);
    Exit;
  B5972:
    D.ReturnFrame();
    Exit;
  B5973:
    v1 := D.Pool()+515;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 5979;
    D.Enter(53,D.Frame^);
    Exit;
  B5979:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B5980, B5996, B6014, B6020, B6030, B6048, B6054, B6063, B6081, B6087, B6096, B6114, B6120, B6129, B6147, B6153, B6163, B6181, B6187;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5980: goto B5980;
      5996: goto B5996;
      6014: goto B6014;
      6020: goto B6020;
      6030: goto B6030;
      6048: goto B6048;
      6054: goto B6054;
      6063: goto B6063;
      6081: goto B6081;
      6087: goto B6087;
      6096: goto B6096;
      6114: goto B6114;
      6120: goto B6120;
      6129: goto B6129;
      6147: goto B6147;
      6153: goto B6153;
      6163: goto B6163;
      6181: goto B6181;
      6187: goto B6187;
    else D.Trap('invalid continuation') end;
  B5980:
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
    if v8=0 then begin D.Step(6020); goto B6020 end else begin D.Step(5996); goto B5996 end;
  B5996:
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
    PC := 6014;
    D.Enter(66,D.Frame^);
    Exit;
  B6014:
    D.Release(2);
    D.Words[D.Global(3)] := 160;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(6054); goto B6054 end else begin D.Step(6030); goto B6030 end;
  B6030:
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
    PC := 6048;
    D.Enter(66,D.Frame^);
    Exit;
  B6048:
    D.Release(2);
    D.Words[D.Global(3)] := 161;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6054:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=0 then begin D.Step(6087); goto B6087 end else begin D.Step(6063); goto B6063 end;
  B6063:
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
    PC := 6081;
    D.Enter(66,D.Frame^);
    Exit;
  B6081:
    D.Release(2);
    D.Words[D.Global(3)] := 162;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6087:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=0 then begin D.Step(6120); goto B6120 end else begin D.Step(6096); goto B6096 end;
  B6096:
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
    PC := 6114;
    D.Enter(66,D.Frame^);
    Exit;
  B6114:
    D.Release(2);
    D.Words[D.Global(3)] := 163;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6120:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=0 then begin D.Step(6153); goto B6153 end else begin D.Step(6129); goto B6129 end;
  B6129:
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
    PC := 6147;
    D.Enter(66,D.Frame^);
    Exit;
  B6147:
    D.Release(2);
    D.Words[D.Global(3)] := 164;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(6187); goto B6187 end else begin D.Step(6163); goto B6163 end;
  B6163:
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
    PC := 6181;
    D.Enter(66,D.Frame^);
    Exit;
  B6181:
    D.Release(2);
    D.Words[D.Global(3)] := 165;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6187:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B6188, B6200, B6210, B6217, B6224, B6233, B6250, B6254, B6259, B6264, B6273, B6279, B6285, B6292, B6299, B6307, B6314, B6323, B6334, B6339, B6344, B6350, B6355, B6359, B6369, B6387, B6394, B6403, B6421, B6428, B6436, B6442, B6453;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6188: goto B6188;
      6200: goto B6200;
      6210: goto B6210;
      6217: goto B6217;
      6224: goto B6224;
      6233: goto B6233;
      6250: goto B6250;
      6254: goto B6254;
      6259: goto B6259;
      6264: goto B6264;
      6273: goto B6273;
      6279: goto B6279;
      6285: goto B6285;
      6292: goto B6292;
      6299: goto B6299;
      6307: goto B6307;
      6314: goto B6314;
      6323: goto B6323;
      6334: goto B6334;
      6339: goto B6339;
      6344: goto B6344;
      6350: goto B6350;
      6355: goto B6355;
      6359: goto B6359;
      6369: goto B6369;
      6387: goto B6387;
      6394: goto B6394;
      6403: goto B6403;
      6421: goto B6421;
      6428: goto B6428;
      6436: goto B6436;
      6442: goto B6442;
      6453: goto B6453;
    else D.Trap('invalid continuation') end;
  B6188:
    D.Reserve(8);
    v1 := D.Pool()+535;
    D.ResultWord(515);
    D.ResultWord(v1);
    D.ResultWord(28);
    PC := 6200;
    D.Enter(57,D.Frame^);
    Exit;
  B6200:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 515);
    if v3=0 then begin D.Step(6224); goto B6224 end else begin D.Step(6210); goto B6210 end;
  B6210:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 6217;
    D.Enter(58,D.Frame^);
    Exit;
  B6217:
    D.Words[D.Global(3)] := 131841;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6224:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ProcessBase^;
    v3 := CPUWord(Int64(v2) + (6));
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 20;
    begin D.Step(6233); goto B6233 end;
  B6233:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := v1 and not (v2);
    D.Mask^ := v3;
    v4 := D.Pool()+543;
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(47827);
    PC := 6250;
    D.Enter(64,D.Frame^);
    Exit;
  B6250:
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6254;
    D.Enter(67,D.Frame^);
    Exit;
  B6254:
    v1 := CPUWord(-(Int64(1)));
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 6259;
    D.Enter(67,D.Frame^);
    Exit;
  B6259:
    v1 := CPUWord(-(Int64(1)));
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 6264;
    D.Enter(67,D.Frame^);
    Exit;
  B6264:
    v1 := D.Pool()+544;
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(41125);
    PC := 6273;
    D.Enter(64,D.Frame^);
    Exit;
  B6273:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 6279;
    D.Enter(67,D.Frame^);
    Exit;
  B6279:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 6285;
    D.Enter(67,D.Frame^);
    Exit;
  B6285:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v2 := CPUWord(-(Int64(1)));
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6292;
    D.Enter(67,D.Frame^);
    Exit;
  B6292:
    v1 := CPUWord(-(Int64(2)));
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 6299;
    D.Enter(67,D.Frame^);
    Exit;
  B6299:
    v1 := CPUWord(-(Int64(1)));
    v2 := CPUWord(-(Int64(2)));
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6307;
    D.Enter(67,D.Frame^);
    Exit;
  B6307:
    v1 := CPUWord(-(Int64(2)));
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 6314;
    D.Enter(67,D.Frame^);
    Exit;
  B6314:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v2 := CPUWord(-(Int64(2)));
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6323;
    D.Enter(67,D.Frame^);
    Exit;
  B6323:
    v1 := D.Pool()+547;
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(16752805);
    PC := 6334;
    D.Enter(64,D.Frame^);
    Exit;
  B6334:
    v1 := CPUWord(-(Int64(2)));
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6339); goto B6339 end;
  B6339:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6442); goto B6442 end else begin D.Step(6344); goto B6344 end;
  B6344:
    D.Words[D.Check(D.Frame^+6)] := -2147483647;
    begin D.Step(6350); goto B6350 end;
  B6350:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(6436); goto B6436 end else begin D.Step(6355); goto B6355 end;
  B6355:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6359;
    D.Enter(67,D.Frame^);
    Exit;
  B6359:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = v1);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(6394); goto B6394 end else begin D.Step(6369); goto B6369 end;
  B6369:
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
    PC := 6387;
    D.Enter(66,D.Frame^);
    Exit;
  B6387:
    D.Release(2);
    D.Words[D.Global(3)] := 420;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6394:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> v1);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    if v4=0 then begin D.Step(6428); goto B6428 end else begin D.Step(6403); goto B6403 end;
  B6403:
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
    PC := 6421;
    D.Enter(66,D.Frame^);
    Exit;
  B6421:
    D.Release(2);
    D.Words[D.Global(3)] := 421;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6428:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := CPUWord(Abs(Int64(v1)));
    v3 := SarLongInt(v2,1 and 31);
    v4 := CPUWord(-(Int64(v3)));
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(6350); if D.Mask^ and 2<>0 then Exit; goto B6350 end;
  B6436:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6339); if D.Mask^ and 2<>0 then Exit; goto B6339 end;
  B6442:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := CPUWord(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6233); if D.Mask^ and 2<>0 then Exit; goto B6233 end else begin D.Step(6453); goto B6453 end;
  B6453:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B6456, B6467, B6477, B6484, B6491, B6496, B6517, B6525, B6533, B6535, B6541, B6545, B6551, B6555, B6557, B6562, B6569, B6577, B6586, B6591, B6597, B6599, B6605, B6609, B6615, B6619, B6621, B6626, B6631, B6639, B6648, B6662, B6667, B6669, B6676, B6682, B6688, B6693, B6702, B6709, B6719, B6721, B6727, B6731, B6737, B6741, B6743, B6748, B6756, B6758, B6764, B6768, B6774, B6778, B6780, B6785, B6790, B6796, B6805, B6819, B6824, B6826, B6833, B6839, B6841, B6846, B6855, B6864;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6456: goto B6456;
      6467: goto B6467;
      6477: goto B6477;
      6484: goto B6484;
      6491: goto B6491;
      6496: goto B6496;
      6517: goto B6517;
      6525: goto B6525;
      6533: goto B6533;
      6535: goto B6535;
      6541: goto B6541;
      6545: goto B6545;
      6551: goto B6551;
      6555: goto B6555;
      6557: goto B6557;
      6562: goto B6562;
      6569: goto B6569;
      6577: goto B6577;
      6586: goto B6586;
      6591: goto B6591;
      6597: goto B6597;
      6599: goto B6599;
      6605: goto B6605;
      6609: goto B6609;
      6615: goto B6615;
      6619: goto B6619;
      6621: goto B6621;
      6626: goto B6626;
      6631: goto B6631;
      6639: goto B6639;
      6648: goto B6648;
      6662: goto B6662;
      6667: goto B6667;
      6669: goto B6669;
      6676: goto B6676;
      6682: goto B6682;
      6688: goto B6688;
      6693: goto B6693;
      6702: goto B6702;
      6709: goto B6709;
      6719: goto B6719;
      6721: goto B6721;
      6727: goto B6727;
      6731: goto B6731;
      6737: goto B6737;
      6741: goto B6741;
      6743: goto B6743;
      6748: goto B6748;
      6756: goto B6756;
      6758: goto B6758;
      6764: goto B6764;
      6768: goto B6768;
      6774: goto B6774;
      6778: goto B6778;
      6780: goto B6780;
      6785: goto B6785;
      6790: goto B6790;
      6796: goto B6796;
      6805: goto B6805;
      6819: goto B6819;
      6824: goto B6824;
      6826: goto B6826;
      6833: goto B6833;
      6839: goto B6839;
      6841: goto B6841;
      6846: goto B6846;
      6855: goto B6855;
      6864: goto B6864;
    else D.Trap('invalid continuation') end;
  B6456:
    D.Reserve(6);
    v1 := D.Pool()+556;
    D.ResultWord(516);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6467;
    D.Enter(57,D.Frame^);
    Exit;
  B6467:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 516);
    if v3=0 then begin D.Step(6491); goto B6491 end else begin D.Step(6477); goto B6477 end;
  B6477:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 6484;
    D.Enter(58,D.Frame^);
    Exit;
  B6484:
    D.Words[D.Global(3)] := 132097;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6491:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 200;
    begin D.Step(6496); goto B6496 end;
  B6496:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.ProcessBase^;
    v2 := CPUWord(Int64(v1) + (6));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v5 := v3 and not (v4);
    D.Mask^ := v5;
    v6 := D.Pool()+559;
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(47827);
    PC := 6517;
    D.Enter(64,D.Frame^);
    Exit;
  B6517:
    D.Words[D.Check(D.Frame^+7)] := -2147483647;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6525); goto B6525 end;
  B6525:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := CPUWord(Abs(Int64(v1)));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := CPUWord(Int64(v3) - (v4));
    v6 := Ord(v2 <> v5);
    if v6=0 then begin D.Step(6562); goto B6562 end else begin D.Step(6533); goto B6533 end;
  B6533:
    PC := 6535;
    D.Enter(52,D.Frame^);
    Exit;
  B6535:
    v1 := D.Pool()+560;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 6541;
    D.Enter(50,D.Frame^);
    Exit;
  B6541:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6545;
    D.Enter(56,D.Frame^);
    Exit;
  B6545:
    v1 := D.Pool()+563;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 6551;
    D.Enter(50,D.Frame^);
    Exit;
  B6551:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6555;
    D.Enter(56,D.Frame^);
    Exit;
  B6555:
    PC := 6557;
    D.Enter(52,D.Frame^);
    Exit;
  B6557:
    D.Words[D.Global(3)] := 422;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6562:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := CPUWord(-(Int64(1)));
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6577); goto B6577 end else begin D.Step(6569); goto B6569 end;
  B6569:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 or (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(6525); if D.Mask^ and 2<>0 then Exit; goto B6525 end;
  B6577:
    v1 := D.Pool()+566;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(678);
    PC := 6586;
    D.Enter(64,D.Frame^);
    Exit;
  B6586:
    v1 := CPUWord(-(Int64(2)));
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(6591); goto B6591 end;
  B6591:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := CPUWord(Abs(Int64(v1)));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6626); goto B6626 end else begin D.Step(6597); goto B6597 end;
  B6597:
    PC := 6599;
    D.Enter(52,D.Frame^);
    Exit;
  B6599:
    v1 := D.Pool()+568;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 6605;
    D.Enter(50,D.Frame^);
    Exit;
  B6605:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6609;
    D.Enter(56,D.Frame^);
    Exit;
  B6609:
    v1 := D.Pool()+571;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 6615;
    D.Enter(50,D.Frame^);
    Exit;
  B6615:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6619;
    D.Enter(56,D.Frame^);
    Exit;
  B6619:
    PC := 6621;
    D.Enter(52,D.Frame^);
    Exit;
  B6621:
    D.Words[D.Global(3)] := 934;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6626:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6639); goto B6639 end else begin D.Step(6631); goto B6631 end;
  B6631:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and not (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(6591); if D.Mask^ and 2<>0 then Exit; goto B6591 end;
  B6639:
    v1 := D.Pool()+572;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(1190);
    PC := 6648;
    D.Enter(64,D.Frame^);
    Exit;
  B6648:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := CPUWord(Abs(Int64(v1)));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 65);
    if v5=0 then begin D.Step(6667); goto B6667 end else begin D.Step(6662); goto B6662 end;
  B6662:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(6693); goto B6693 end;
  B6667:
    PC := 6669;
    D.Enter(52,D.Frame^);
    Exit;
  B6669:
    v1 := D.Pool()+574;
    D.ResultWord(v1);
    D.ResultWord(47);
    PC := 6676;
    D.Enter(50,D.Frame^);
    Exit;
  B6676:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6682;
    D.Enter(56,D.Frame^);
    Exit;
  B6682:
    v1 := D.Pool()+586;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 6688;
    D.Enter(53,D.Frame^);
    Exit;
  B6688:
    D.Words[D.Global(3)] := 1446;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6693:
    v1 := D.Pool()+587;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(1702);
    PC := 6702;
    D.Enter(64,D.Frame^);
    Exit;
  B6702:
    v1 := CPUWord(-(Int64(2)));
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6709); goto B6709 end;
  B6709:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := CPUWord(-(Int64(v1)));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := CPUWord(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(6748); goto B6748 end else begin D.Step(6719); goto B6719 end;
  B6719:
    PC := 6721;
    D.Enter(52,D.Frame^);
    Exit;
  B6721:
    v1 := D.Pool()+589;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6727;
    D.Enter(50,D.Frame^);
    Exit;
  B6727:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6731;
    D.Enter(56,D.Frame^);
    Exit;
  B6731:
    v1 := D.Pool()+591;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 6737;
    D.Enter(50,D.Frame^);
    Exit;
  B6737:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6741;
    D.Enter(56,D.Frame^);
    Exit;
  B6741:
    PC := 6743;
    D.Enter(52,D.Frame^);
    Exit;
  B6743:
    D.Words[D.Global(3)] := 423;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6748:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := CPUWord(-(Int64(v1)));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6785); goto B6785 end else begin D.Step(6756); goto B6756 end;
  B6756:
    PC := 6758;
    D.Enter(52,D.Frame^);
    Exit;
  B6758:
    v1 := D.Pool()+594;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 6764;
    D.Enter(50,D.Frame^);
    Exit;
  B6764:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6768;
    D.Enter(56,D.Frame^);
    Exit;
  B6768:
    v1 := D.Pool()+596;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 6774;
    D.Enter(50,D.Frame^);
    Exit;
  B6774:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6778;
    D.Enter(56,D.Frame^);
    Exit;
  B6778:
    PC := 6780;
    D.Enter(52,D.Frame^);
    Exit;
  B6780:
    D.Words[D.Global(3)] := 679;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6785:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6796); goto B6796 end else begin D.Step(6790); goto B6790 end;
  B6790:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(6709); if D.Mask^ and 2<>0 then Exit; goto B6709 end;
  B6796:
    v1 := D.Pool()+597;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(935);
    PC := 6805;
    D.Enter(64,D.Frame^);
    Exit;
  B6805:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := CPUWord(-(Int64(v1)));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 65);
    if v5=0 then begin D.Step(6824); goto B6824 end else begin D.Step(6819); goto B6819 end;
  B6819:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(6846); goto B6846 end;
  B6824:
    PC := 6826;
    D.Enter(52,D.Frame^);
    Exit;
  B6826:
    v1 := D.Pool()+599;
    D.ResultWord(v1);
    D.ResultWord(44);
    PC := 6833;
    D.Enter(50,D.Frame^);
    Exit;
  B6833:
    v1 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 6839;
    D.Enter(56,D.Frame^);
    Exit;
  B6839:
    PC := 6841;
    D.Enter(52,D.Frame^);
    Exit;
  B6841:
    D.Words[D.Global(3)] := 1191;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6846:
    v1 := D.Pool()+611;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(1447);
    PC := 6855;
    D.Enter(64,D.Frame^);
    Exit;
  B6855:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6496); if D.Mask^ and 2<>0 then Exit; goto B6496 end else begin D.Step(6864); goto B6864 end;
  B6864:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B6870, B6881, B6891, B6898, B6905, B6927, B6942, B6949, B6954, B6964, B6971, B6976, B6991, B6998, B7003, B7013, B7020, B7025, B7040, B7047, B7052, B7062, B7069, B7074, B7089, B7096, B7101, B7111, B7118, B7123, B7138, B7145, B7150, B7160, B7167, B7172, B7176, B7187, B7194, B7199, B7210, B7217, B7222, B7231;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6870: goto B6870;
      6881: goto B6881;
      6891: goto B6891;
      6898: goto B6898;
      6905: goto B6905;
      6927: goto B6927;
      6942: goto B6942;
      6949: goto B6949;
      6954: goto B6954;
      6964: goto B6964;
      6971: goto B6971;
      6976: goto B6976;
      6991: goto B6991;
      6998: goto B6998;
      7003: goto B7003;
      7013: goto B7013;
      7020: goto B7020;
      7025: goto B7025;
      7040: goto B7040;
      7047: goto B7047;
      7052: goto B7052;
      7062: goto B7062;
      7069: goto B7069;
      7074: goto B7074;
      7089: goto B7089;
      7096: goto B7096;
      7101: goto B7101;
      7111: goto B7111;
      7118: goto B7118;
      7123: goto B7123;
      7138: goto B7138;
      7145: goto B7145;
      7150: goto B7150;
      7160: goto B7160;
      7167: goto B7167;
      7172: goto B7172;
      7176: goto B7176;
      7187: goto B7187;
      7194: goto B7194;
      7199: goto B7199;
      7210: goto B7210;
      7217: goto B7217;
      7222: goto B7222;
      7231: goto B7231;
    else D.Trap('invalid continuation') end;
  B6870:
    D.Reserve(6);
    v1 := D.Pool()+626;
    D.ResultWord(517);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 6881;
    D.Enter(57,D.Frame^);
    Exit;
  B6881:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 517);
    if v3=0 then begin D.Step(6905); goto B6905 end else begin D.Step(6891); goto B6891 end;
  B6891:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 6898;
    D.Enter(58,D.Frame^);
    Exit;
  B6898:
    D.Words[D.Global(3)] := 132353;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6905:
    v1 := D.Global(0)+0;
    v2 := CPUWord(Int64(v1) - (1));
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
    begin D.Step(6927); goto B6927 end;
  B6927:
    v1 := D.Token(0,1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (16777215);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6954); goto B6954 end else begin D.Step(6942); goto B6942 end;
  B6942:
    v1 := D.Pool()+613;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 6949;
    D.Enter(58,D.Frame^);
    Exit;
  B6949:
    D.Words[D.Global(3)] := 491;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6954:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    v3 := v2 and (255);
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(6976); goto B6976 end else begin D.Step(6964); goto B6964 end;
  B6964:
    v1 := D.Pool()+619;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 6971;
    D.Enter(58,D.Frame^);
    Exit;
  B6971:
    D.Words[D.Global(3)] := 61931;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B6976:
    v1 := D.Token(0,2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (16777215);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(7003); goto B7003 end else begin D.Step(6991); goto B6991 end;
  B6991:
    v1 := D.Pool()+613;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 6998;
    D.Enter(58,D.Frame^);
    Exit;
  B6998:
    D.Words[D.Global(3)] := 747;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7003:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    v3 := v2 and (255);
    v4 := Ord(v3 <> 2);
    if v4=0 then begin D.Step(7025); goto B7025 end else begin D.Step(7013); goto B7013 end;
  B7013:
    v1 := D.Pool()+619;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 7020;
    D.Enter(58,D.Frame^);
    Exit;
  B7020:
    D.Words[D.Global(3)] := 62187;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7025:
    v1 := D.Token(0,4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (16777215);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(7052); goto B7052 end else begin D.Step(7040); goto B7040 end;
  B7040:
    v1 := D.Pool()+613;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 7047;
    D.Enter(58,D.Frame^);
    Exit;
  B7047:
    D.Words[D.Global(3)] := 1259;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7052:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    v3 := v2 and (255);
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(7074); goto B7074 end else begin D.Step(7062); goto B7062 end;
  B7062:
    v1 := D.Pool()+619;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 7069;
    D.Enter(58,D.Frame^);
    Exit;
  B7069:
    D.Words[D.Global(3)] := 62699;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7074:
    v1 := D.Token(0,8);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (16777215);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(7101); goto B7101 end else begin D.Step(7089); goto B7089 end;
  B7089:
    v1 := D.Pool()+613;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 7096;
    D.Enter(58,D.Frame^);
    Exit;
  B7096:
    D.Words[D.Global(3)] := 2283;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    v3 := v2 and (255);
    v4 := Ord(v3 <> 8);
    if v4=0 then begin D.Step(7123); goto B7123 end else begin D.Step(7111); goto B7111 end;
  B7111:
    v1 := D.Pool()+619;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 7118;
    D.Enter(58,D.Frame^);
    Exit;
  B7118:
    D.Words[D.Global(3)] := 63723;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7123:
    v1 := D.Token(0,15);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (16777215);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(7150); goto B7150 end else begin D.Step(7138); goto B7138 end;
  B7138:
    v1 := D.Pool()+613;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 7145;
    D.Enter(58,D.Frame^);
    Exit;
  B7145:
    D.Words[D.Global(3)] := 4075;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    v3 := v2 and (255);
    v4 := Ord(v3 <> 15);
    if v4=0 then begin D.Step(7172); goto B7172 end else begin D.Step(7160); goto B7160 end;
  B7160:
    v1 := D.Pool()+619;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 7167;
    D.Enter(58,D.Frame^);
    Exit;
  B7167:
    D.Words[D.Global(3)] := 65515;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7172:
    v1 := D.Token(0,16);
    D.ResultWord(v1);
    D.ResultWord(v1);
    begin D.Step(7176); goto B7176 end;
  B7176:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    v3 := v2 and (16777215);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(7199); goto B7199 end else begin D.Step(7187); goto B7187 end;
  B7187:
    v1 := D.Pool()+613;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 7194;
    D.Enter(58,D.Frame^);
    Exit;
  B7194:
    D.Words[D.Global(3)] := 4331;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    v3 := v2 and (255);
    v4 := Ord(v3 <> 16);
    if v4=0 then begin D.Step(7222); goto B7222 end else begin D.Step(7210); goto B7210 end;
  B7210:
    v1 := D.Pool()+619;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 7217;
    D.Enter(58,D.Frame^);
    Exit;
  B7217:
    D.Words[D.Global(3)] := 61675;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7222:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6927); if D.Mask^ and 2<>0 then Exit; goto B6927 end else begin D.Step(7231); goto B7231 end;
  B7231:
    v1 := D.Global(0)+0;
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B7240, B7251, B7261, B7268, B7275, B7282, B7298, B7311, B7321, B7327, B7332, B7342, B7344, B7357, B7367, B7373, B7378, B7388, B7396;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7240: goto B7240;
      7251: goto B7251;
      7261: goto B7261;
      7268: goto B7268;
      7275: goto B7275;
      7282: goto B7282;
      7298: goto B7298;
      7311: goto B7311;
      7321: goto B7321;
      7327: goto B7327;
      7332: goto B7332;
      7342: goto B7342;
      7344: goto B7344;
      7357: goto B7357;
      7367: goto B7367;
      7373: goto B7373;
      7378: goto B7378;
      7388: goto B7388;
      7396: goto B7396;
    else D.Trap('invalid continuation') end;
  B7240:
    D.Reserve(6);
    v1 := D.Pool()+627;
    D.ResultWord(518);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 7251;
    D.Enter(57,D.Frame^);
    Exit;
  B7251:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 518);
    if v3=0 then begin D.Step(7275); goto B7275 end else begin D.Step(7261); goto B7261 end;
  B7261:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 7268;
    D.Enter(58,D.Frame^);
    Exit;
  B7268:
    D.Words[D.Global(3)] := 132609;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7275:
    v1 := D.ProcessBase^;
    v2 := CPUWord(Int64(v1) + (6));
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 255;
    begin D.Step(7282); goto B7282 end;
  B7282:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (31);
    v3 := LongInt(RolDWord(Cardinal(1),v2 and 31));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := v4 and (31);
    v6 := LongInt(RolDWord(Cardinal(1),v5 and 31));
    D.Words[D.Check(D.Frame^+8)] := v6;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(7298); goto B7298 end;
  B7298:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    v4 := D.Pool()+630;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.ResultWord(480);
    PC := 7311;
    D.Enter(64,D.Frame^);
    Exit;
  B7311:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    v4 := v1 or (v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(7332); goto B7332 end else begin D.Step(7321); goto B7321 end;
  B7321:
    v1 := D.Pool()+632;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 7327;
    D.Enter(58,D.Frame^);
    Exit;
  B7327:
    D.Words[D.Global(3)] := 992;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7332:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := CPUWord(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(7298); if D.Mask^ and 2<>0 then Exit; goto B7298 end else begin D.Step(7342); goto B7342 end;
  B7342:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(7344); goto B7344 end;
  B7344:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] and not (1 shl v2);
    v4 := D.Pool()+636;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.ResultWord(737);
    PC := 7357;
    D.Enter(64,D.Frame^);
    Exit;
  B7357:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    v4 := v1 and not (v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(7378); goto B7378 end else begin D.Step(7367); goto B7367 end;
  B7367:
    v1 := D.Pool()+638;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 7373;
    D.Enter(58,D.Frame^);
    Exit;
  B7373:
    D.Words[D.Global(3)] := 1249;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7378:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := CPUWord(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(7344); if D.Mask^ and 2<>0 then Exit; goto B7344 end else begin D.Step(7388); goto B7388 end;
  B7388:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7282); if D.Mask^ and 2<>0 then Exit; goto B7282 end else begin D.Step(7396); goto B7396 end;
  B7396:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B7397, B7444, B7451, B7458, B7465, B7472, B7479, B7486, B7493, B7500, B7507, B7509, B7511, B7513;
  var v1, v2: LongInt;
  begin
    case PC of
      7397: goto B7397;
      7444: goto B7444;
      7451: goto B7451;
      7458: goto B7458;
      7465: goto B7465;
      7472: goto B7472;
      7479: goto B7479;
      7486: goto B7486;
      7493: goto B7493;
      7500: goto B7500;
      7507: goto B7507;
      7509: goto B7509;
      7511: goto B7511;
      7513: goto B7513;
    else D.Trap('invalid continuation') end;
  B7397:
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
    if v2=0 then begin D.Step(7509); goto B7509 end else begin D.Step(7444); goto B7444 end;
  B7444:
    v1 := D.Words[D.Check(D.Frame^-33)];
    v2 := Ord(32 = v1);
    if v2=0 then begin D.Step(7509); goto B7509 end else begin D.Step(7451); goto B7451 end;
  B7451:
    v1 := D.Words[D.Check(D.Frame^-65)];
    v2 := Ord(64 = v1);
    if v2=0 then begin D.Step(7509); goto B7509 end else begin D.Step(7458); goto B7458 end;
  B7458:
    v1 := D.Words[D.Check(D.Frame^-129)];
    v2 := Ord(128 = v1);
    if v2=0 then begin D.Step(7509); goto B7509 end else begin D.Step(7465); goto B7465 end;
  B7465:
    v1 := D.Words[D.Check(D.Frame^-241)];
    v2 := Ord(240 = v1);
    if v2=0 then begin D.Step(7509); goto B7509 end else begin D.Step(7472); goto B7472 end;
  B7472:
    v1 := D.Words[D.Check(D.Frame^-242)];
    v2 := Ord(241 = v1);
    if v2=0 then begin D.Step(7509); goto B7509 end else begin D.Step(7479); goto B7479 end;
  B7479:
    v1 := D.Words[D.Check(D.Frame^-243)];
    v2 := Ord(242 = v1);
    if v2=0 then begin D.Step(7509); goto B7509 end else begin D.Step(7486); goto B7486 end;
  B7486:
    v1 := D.Words[D.Check(D.Frame^-245)];
    v2 := Ord(244 = v1);
    if v2=0 then begin D.Step(7509); goto B7509 end else begin D.Step(7493); goto B7493 end;
  B7493:
    v1 := D.Words[D.Check(D.Frame^-249)];
    v2 := Ord(248 = v1);
    if v2=0 then begin D.Step(7509); goto B7509 end else begin D.Step(7500); goto B7500 end;
  B7500:
    v1 := D.Words[D.Check(D.Frame^-256)];
    v2 := Ord(255 = v1);
    if v2=0 then begin D.Step(7509); goto B7509 end else begin D.Step(7507); goto B7507 end;
  B7507:
    begin D.Step(7511); goto B7511 end;
  B7509:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7511:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7513:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B7514, B7530, B7540, B7547, B7554, B7557, B7559, B7561, B7568, B7572, B7580;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7514: goto B7514;
      7530: goto B7530;
      7540: goto B7540;
      7547: goto B7547;
      7554: goto B7554;
      7557: goto B7557;
      7559: goto B7559;
      7561: goto B7561;
      7568: goto B7568;
      7572: goto B7572;
      7580: goto B7580;
    else D.Trap('invalid continuation') end;
  B7514:
    D.Reserve(2);
    v1 := D.Reserve(256);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+642;
    D.ResultWord(519);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 7530;
    D.Enter(57,D.Frame^);
    Exit;
  B7530:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 519);
    if v3=0 then begin D.Step(7554); goto B7554 end else begin D.Step(7540); goto B7540 end;
  B7540:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 7547;
    D.Enter(58,D.Frame^);
    Exit;
  B7547:
    D.Words[D.Global(3)] := 132865;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7554:
    D.Words[D.Check(D.Frame^+4)] := 255;
    begin D.Step(7557); goto B7557 end;
  B7557:
    PC := 7559;
    D.Enter(72,D.Frame^);
    Exit;
  B7559:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7572); goto B7572 end else begin D.Step(7561); goto B7561 end;
  B7561:
    v1 := D.Pool()+645;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 7568;
    D.Enter(58,D.Frame^);
    Exit;
  B7568:
    D.Words[D.Global(3)] := 242;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7557); if D.Mask^ and 2<>0 then Exit; goto B7557 end else begin D.Step(7580); goto B7580 end;
  B7580:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B7581, B7590, B7596, B7598, B7601, B7606, B7610, B7624;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7581: goto B7581;
      7590: goto B7590;
      7596: goto B7596;
      7598: goto B7598;
      7601: goto B7601;
      7606: goto B7606;
      7610: goto B7610;
      7624: goto B7624;
    else D.Trap('invalid continuation') end;
  B7581:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(7596); goto B7596 end else begin D.Step(7590); goto B7590 end;
  B7590:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := CPUWord(-(Int64(v1)));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := CPUWord(-(Int64(v3)));
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(7596); goto B7596 end;
  B7596:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(7598); goto B7598 end;
  B7598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(7624); goto B7624 end else begin D.Step(7601); goto B7601 end;
  B7601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    if v2=0 then begin D.Step(7610); goto B7610 end else begin D.Step(7606); goto B7606 end;
  B7606:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := CPUWord(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(7610); goto B7610 end;
  B7610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(RolDWord(Cardinal(v4),1 and 31));
    v6 := v5 and not (1);
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(7598); if D.Mask^ and 2<>0 then Exit; goto B7598 end;
  B7624:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B7626, B7634, B7641, B7653, B7662, B7667, B7672, B7682, B7687, B7697, B7702, B7707, B7717, B7722, B7730, B7736, B7745, B7753, B7761;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7626: goto B7626;
      7634: goto B7634;
      7641: goto B7641;
      7653: goto B7653;
      7662: goto B7662;
      7667: goto B7667;
      7672: goto B7672;
      7682: goto B7682;
      7687: goto B7687;
      7697: goto B7697;
      7702: goto B7702;
      7707: goto B7707;
      7717: goto B7717;
      7722: goto B7722;
      7730: goto B7730;
      7736: goto B7736;
      7745: goto B7745;
      7753: goto B7753;
      7761: goto B7761;
    else D.Trap('invalid continuation') end;
  B7626:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(7634); goto B7634 end;
  B7634:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := CPUWord(Abs(Int64(v1)));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := CPUWord(Abs(Int64(v3)));
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(7653); goto B7653 end else begin D.Step(7641); goto B7641 end;
  B7641:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(RolDWord(Cardinal(v3),1 and 31));
    v5 := v4 and not (1);
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(7634); if D.Mask^ and 2<>0 then Exit; goto B7634 end;
  B7653:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 >= 0);
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(7697); goto B7697 end else begin D.Step(7662); goto B7662 end;
  B7662:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7682); goto B7682 end else begin D.Step(7667); goto B7667 end;
  B7667:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(7730); goto B7730 end else begin D.Step(7672); goto B7672 end;
  B7672:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := CPUWord(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7730); goto B7730 end;
  B7682:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(7730); goto B7730 end else begin D.Step(7687); goto B7687 end;
  B7687:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := CPUWord(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7730); goto B7730 end;
  B7697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7717); goto B7717 end else begin D.Step(7702); goto B7702 end;
  B7702:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7730); goto B7730 end else begin D.Step(7707); goto B7707 end;
  B7707:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := CPUWord(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7730); goto B7730 end;
  B7717:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7730); goto B7730 end else begin D.Step(7722); goto B7722 end;
  B7722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := CPUWord(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7730); goto B7730 end;
  B7730:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7761); goto B7761 end else begin D.Step(7736); goto B7736 end;
  B7736:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(7753); goto B7753 end else begin D.Step(7745); goto B7745 end;
  B7745:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(7653); if D.Mask^ and 2<>0 then Exit; goto B7653 end;
  B7753:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 or (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(7653); if D.Mask^ and 2<>0 then Exit; goto B7653 end;
  B7761:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(191)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B7766, B7774, B7781, B7793, B7800, B7805, B7815, B7825, B7831, B7836, B7846, B7854, B7860, B7869, B7877, B7885;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7766: goto B7766;
      7774: goto B7774;
      7781: goto B7781;
      7793: goto B7793;
      7800: goto B7800;
      7805: goto B7805;
      7815: goto B7815;
      7825: goto B7825;
      7831: goto B7831;
      7836: goto B7836;
      7846: goto B7846;
      7854: goto B7854;
      7860: goto B7860;
      7869: goto B7869;
      7877: goto B7877;
      7885: goto B7885;
    else D.Trap('invalid continuation') end;
  B7766:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(7774); goto B7774 end;
  B7774:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := CPUWord(Abs(Int64(v1)));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := CPUWord(Abs(Int64(v3)));
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(7793); goto B7793 end else begin D.Step(7781); goto B7781 end;
  B7781:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(RolDWord(Cardinal(v3),1 and 31));
    v5 := v4 and not (1);
    D.Words[D.Check(D.Frame^+4)] := v5;
    begin D.Step(7774); if D.Mask^ and 2<>0 then Exit; goto B7774 end;
  B7793:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Abs(Int64(v2)));
    v4 := CPUWord(-(Int64(v3)));
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(7825); goto B7825 end else begin D.Step(7800); goto B7800 end;
  B7800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(7815); goto B7815 end else begin D.Step(7805); goto B7805 end;
  B7805:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := CPUWord(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7854); goto B7854 end;
  B7815:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := CPUWord(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7854); goto B7854 end;
  B7825:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Abs(Int64(v2)));
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(7854); goto B7854 end else begin D.Step(7831); goto B7831 end;
  B7831:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7846); goto B7846 end else begin D.Step(7836); goto B7836 end;
  B7836:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := CPUWord(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7854); goto B7854 end;
  B7846:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := CPUWord(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(7854); goto B7854 end;
  B7854:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7885); goto B7885 end else begin D.Step(7860); goto B7860 end;
  B7860:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(7877); goto B7877 end else begin D.Step(7869); goto B7869 end;
  B7869:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(7793); if D.Mask^ and 2<>0 then Exit; goto B7793 end;
  B7877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 or (1);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(7793); if D.Mask^ and 2<>0 then Exit; goto B7793 end;
  B7885:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(191)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B7890, B7898;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7890: goto B7890;
      7898: goto B7898;
    else D.Trap('invalid continuation') end;
  B7890:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7898;
    D.Enter(75,D.Frame^);
    Exit;
  B7898:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(191)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B7902, B7910;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7902: goto B7902;
      7910: goto B7910;
    else D.Trap('invalid continuation') end;
  B7902:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7910;
    D.Enter(76,D.Frame^);
    Exit;
  B7910:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(191)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B7914, B7927, B7935, B7937, B7939, B7943, B7949, B7953, B7959, B7965, B7971, B7975, B7978, B7980, B7987, B7990, B7998, B8002, B8006, B8012, B8016, B8022, B8028, B8034, B8038, B8041, B8043, B8050, B8053, B8061, B8065, B8069, B8075, B8079, B8085, B8091, B8097, B8101, B8104, B8106, B8113, B8116, B8125, B8129, B8133, B8139, B8143, B8149, B8156, B8162, B8166, B8169, B8171, B8178, B8181, B8190, B8194, B8198, B8204, B8208, B8214, B8221, B8227, B8231, B8234, B8236, B8243, B8253;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7914: goto B7914;
      7927: goto B7927;
      7935: goto B7935;
      7937: goto B7937;
      7939: goto B7939;
      7943: goto B7943;
      7949: goto B7949;
      7953: goto B7953;
      7959: goto B7959;
      7965: goto B7965;
      7971: goto B7971;
      7975: goto B7975;
      7978: goto B7978;
      7980: goto B7980;
      7987: goto B7987;
      7990: goto B7990;
      7998: goto B7998;
      8002: goto B8002;
      8006: goto B8006;
      8012: goto B8012;
      8016: goto B8016;
      8022: goto B8022;
      8028: goto B8028;
      8034: goto B8034;
      8038: goto B8038;
      8041: goto B8041;
      8043: goto B8043;
      8050: goto B8050;
      8053: goto B8053;
      8061: goto B8061;
      8065: goto B8065;
      8069: goto B8069;
      8075: goto B8075;
      8079: goto B8079;
      8085: goto B8085;
      8091: goto B8091;
      8097: goto B8097;
      8101: goto B8101;
      8104: goto B8104;
      8106: goto B8106;
      8113: goto B8113;
      8116: goto B8116;
      8125: goto B8125;
      8129: goto B8129;
      8133: goto B8133;
      8139: goto B8139;
      8143: goto B8143;
      8149: goto B8149;
      8156: goto B8156;
      8162: goto B8162;
      8166: goto B8166;
      8169: goto B8169;
      8171: goto B8171;
      8178: goto B8178;
      8181: goto B8181;
      8190: goto B8190;
      8194: goto B8194;
      8198: goto B8198;
      8204: goto B8204;
      8208: goto B8208;
      8214: goto B8214;
      8221: goto B8221;
      8227: goto B8227;
      8231: goto B8231;
      8234: goto B8234;
      8236: goto B8236;
      8243: goto B8243;
      8253: goto B8253;
    else D.Trap('invalid continuation') end;
  B7914:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+650;
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(47827);
    PC := 7927;
    D.Enter(64,D.Frame^);
    Exit;
  B7927:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v1) * (v2));
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 7935;
    D.Enter(74,D.Frame^);
    Exit;
  B7935:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    D.ResultWord(v4);
    begin D.Step(7937); goto B7937 end;
  B7937:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7987); goto B7987 end else begin D.Step(7939); goto B7939 end;
  B7939:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7943;
    D.Enter(55,D.Frame^);
    Exit;
  B7943:
    v1 := D.Pool()+651;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 7949;
    D.Enter(50,D.Frame^);
    Exit;
  B7949:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7953;
    D.Enter(55,D.Frame^);
    Exit;
  B7953:
    v1 := D.Pool()+653;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 7959;
    D.Enter(50,D.Frame^);
    Exit;
  B7959:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v1) * (v2));
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 7965;
    D.Enter(55,D.Frame^);
    Exit;
  B7965:
    v1 := D.Pool()+654;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 7971;
    D.Enter(50,D.Frame^);
    Exit;
  B7971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7975;
    D.Enter(74,D.Frame^);
    Exit;
  B7975:
    D.ResultWord(0);
    PC := 7978;
    D.Enter(55,D.Frame^);
    Exit;
  B7978:
    PC := 7980;
    D.Enter(52,D.Frame^);
    Exit;
  B7980:
    D.Words[D.Global(3)] := 133137;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B7987:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(8050); goto B8050 end else begin D.Step(7990); goto B7990 end;
  B7990:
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
    PC := 7998;
    D.Enter(75,D.Frame^);
    Exit;
  B7998:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(8050); goto B8050 end else begin D.Step(8002); goto B8002 end;
  B8002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8006;
    D.Enter(55,D.Frame^);
    Exit;
  B8006:
    v1 := D.Pool()+669;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 8012;
    D.Enter(50,D.Frame^);
    Exit;
  B8012:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8016;
    D.Enter(55,D.Frame^);
    Exit;
  B8016:
    v1 := D.Pool()+671;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 8022;
    D.Enter(50,D.Frame^);
    Exit;
  B8022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 8028;
    D.Enter(55,D.Frame^);
    Exit;
  B8028:
    v1 := D.Pool()+672;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 8034;
    D.Enter(50,D.Frame^);
    Exit;
  B8034:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8038;
    D.Enter(75,D.Frame^);
    Exit;
  B8038:
    D.ResultWord(0);
    PC := 8041;
    D.Enter(55,D.Frame^);
    Exit;
  B8041:
    PC := 8043;
    D.Enter(52,D.Frame^);
    Exit;
  B8043:
    D.Words[D.Global(3)] := 133140;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8050:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(8113); goto B8113 end else begin D.Step(8053); goto B8053 end;
  B8053:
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
    PC := 8061;
    D.Enter(77,D.Frame^);
    Exit;
  B8061:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(8113); goto B8113 end else begin D.Step(8065); goto B8065 end;
  B8065:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8069;
    D.Enter(55,D.Frame^);
    Exit;
  B8069:
    v1 := D.Pool()+675;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 8075;
    D.Enter(50,D.Frame^);
    Exit;
  B8075:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8079;
    D.Enter(55,D.Frame^);
    Exit;
  B8079:
    v1 := D.Pool()+677;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 8085;
    D.Enter(50,D.Frame^);
    Exit;
  B8085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdMod);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 8091;
    D.Enter(55,D.Frame^);
    Exit;
  B8091:
    v1 := D.Pool()+678;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 8097;
    D.Enter(50,D.Frame^);
    Exit;
  B8097:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8101;
    D.Enter(77,D.Frame^);
    Exit;
  B8101:
    D.ResultWord(0);
    PC := 8104;
    D.Enter(55,D.Frame^);
    Exit;
  B8104:
    PC := 8106;
    D.Enter(52,D.Frame^);
    Exit;
  B8106:
    D.Words[D.Global(3)] := 133141;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(8178); goto B8178 end else begin D.Step(8116); goto B8116 end;
  B8116:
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
    PC := 8125;
    D.Enter(76,D.Frame^);
    Exit;
  B8125:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(8178); goto B8178 end else begin D.Step(8129); goto B8129 end;
  B8129:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8133;
    D.Enter(55,D.Frame^);
    Exit;
  B8133:
    v1 := D.Pool()+681;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 8139;
    D.Enter(50,D.Frame^);
    Exit;
  B8139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8143;
    D.Enter(55,D.Frame^);
    Exit;
  B8143:
    v1 := D.Pool()+683;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 8149;
    D.Enter(50,D.Frame^);
    Exit;
  B8149:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdQuot);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 8156;
    D.Enter(55,D.Frame^);
    Exit;
  B8156:
    v1 := D.Pool()+684;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 8162;
    D.Enter(50,D.Frame^);
    Exit;
  B8162:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8166;
    D.Enter(76,D.Frame^);
    Exit;
  B8166:
    D.ResultWord(0);
    PC := 8169;
    D.Enter(55,D.Frame^);
    Exit;
  B8169:
    PC := 8171;
    D.Enter(52,D.Frame^);
    Exit;
  B8171:
    D.Words[D.Global(3)] := 133142;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8178:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(8243); goto B8243 end else begin D.Step(8181); goto B8181 end;
  B8181:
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
    PC := 8190;
    D.Enter(78,D.Frame^);
    Exit;
  B8190:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(8243); goto B8243 end else begin D.Step(8194); goto B8194 end;
  B8194:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8198;
    D.Enter(55,D.Frame^);
    Exit;
  B8198:
    v1 := D.Pool()+687;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 8204;
    D.Enter(50,D.Frame^);
    Exit;
  B8204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8208;
    D.Enter(55,D.Frame^);
    Exit;
  B8208:
    v1 := D.Pool()+689;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 8214;
    D.Enter(50,D.Frame^);
    Exit;
  B8214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdRem);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 8221;
    D.Enter(55,D.Frame^);
    Exit;
  B8221:
    v1 := D.Pool()+690;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 8227;
    D.Enter(50,D.Frame^);
    Exit;
  B8227:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8231;
    D.Enter(78,D.Frame^);
    Exit;
  B8231:
    D.ResultWord(0);
    PC := 8234;
    D.Enter(55,D.Frame^);
    Exit;
  B8234:
    PC := 8236;
    D.Enter(52,D.Frame^);
    Exit;
  B8236:
    D.Words[D.Global(3)] := 133143;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8243:
    v1 := D.Pool()+693;
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(34953);
    PC := 8253;
    D.Enter(64,D.Frame^);
    Exit;
  B8253:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B8254, B8265, B8275, B8282, B8289, B8293, B8298, B8308, B8312, B8316, B8320, B8325, B8331, B8336, B8341, B8346, B8352, B8358, B8364, B8371, B8378, B8385, B8393, B8401, B8409, B8416, B8423, B8430, B8440;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8254: goto B8254;
      8265: goto B8265;
      8275: goto B8275;
      8282: goto B8282;
      8289: goto B8289;
      8293: goto B8293;
      8298: goto B8298;
      8308: goto B8308;
      8312: goto B8312;
      8316: goto B8316;
      8320: goto B8320;
      8325: goto B8325;
      8331: goto B8331;
      8336: goto B8336;
      8341: goto B8341;
      8346: goto B8346;
      8352: goto B8352;
      8358: goto B8358;
      8364: goto B8364;
      8371: goto B8371;
      8378: goto B8378;
      8385: goto B8385;
      8393: goto B8393;
      8401: goto B8401;
      8409: goto B8409;
      8416: goto B8416;
      8423: goto B8423;
      8430: goto B8430;
      8440: goto B8440;
    else D.Trap('invalid continuation') end;
  B8254:
    D.Reserve(7);
    v1 := D.Pool()+698;
    D.ResultWord(520);
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 8265;
    D.Enter(57,D.Frame^);
    Exit;
  B8265:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 520);
    if v3=0 then begin D.Step(8289); goto B8289 end else begin D.Step(8275); goto B8275 end;
  B8275:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 8282;
    D.Enter(58,D.Frame^);
    Exit;
  B8282:
    D.Words[D.Global(3)] := 133121;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8289:
    v1 := D.ProcessBase^;
    v2 := CPUWord(Int64(v1) + (6));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(8293); goto B8293 end;
  B8293:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 80;
    begin D.Step(8298); goto B8298 end;
  B8298:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := v1 and not (v2);
    D.Mask^ := v3;
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 8308;
    D.Enter(79,D.Frame^);
    Exit;
  B8308:
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 8312;
    D.Enter(79,D.Frame^);
    Exit;
  B8312:
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 8316;
    D.Enter(79,D.Frame^);
    Exit;
  B8316:
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 8320;
    D.Enter(79,D.Frame^);
    Exit;
  B8320:
    v1 := CPUWord(-(Int64(3)));
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 8325;
    D.Enter(79,D.Frame^);
    Exit;
  B8325:
    v1 := CPUWord(-(Int64(3)));
    v2 := CPUWord(-(Int64(3)));
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8331;
    D.Enter(79,D.Frame^);
    Exit;
  B8331:
    v1 := CPUWord(-(Int64(3)));
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8336;
    D.Enter(79,D.Frame^);
    Exit;
  B8336:
    v1 := CPUWord(-(Int64(3)));
    D.ResultWord(3);
    D.ResultWord(v1);
    PC := 8341;
    D.Enter(79,D.Frame^);
    Exit;
  B8341:
    v1 := CPUWord(-(Int64(3)));
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 8346;
    D.Enter(79,D.Frame^);
    Exit;
  B8346:
    D.ResultWord(334);
    D.ResultWord(13);
    PC := 8352;
    D.Enter(79,D.Frame^);
    Exit;
  B8352:
    D.ResultWord(777);
    D.ResultWord(7);
    PC := 8358;
    D.Enter(79,D.Frame^);
    Exit;
  B8358:
    D.ResultWord(7);
    D.ResultWord(777);
    PC := 8364;
    D.Enter(79,D.Frame^);
    Exit;
  B8364:
    v1 := CPUWord(-(Int64(13)));
    D.ResultWord(334);
    D.ResultWord(v1);
    PC := 8371;
    D.Enter(79,D.Frame^);
    Exit;
  B8371:
    v1 := CPUWord(-(Int64(7)));
    D.ResultWord(777);
    D.ResultWord(v1);
    PC := 8378;
    D.Enter(79,D.Frame^);
    Exit;
  B8378:
    v1 := CPUWord(-(Int64(777)));
    D.ResultWord(7);
    D.ResultWord(v1);
    PC := 8385;
    D.Enter(79,D.Frame^);
    Exit;
  B8385:
    v1 := CPUWord(-(Int64(334)));
    v2 := CPUWord(-(Int64(13)));
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8393;
    D.Enter(79,D.Frame^);
    Exit;
  B8393:
    v1 := CPUWord(-(Int64(777)));
    v2 := CPUWord(-(Int64(7)));
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8401;
    D.Enter(79,D.Frame^);
    Exit;
  B8401:
    v1 := CPUWord(-(Int64(7)));
    v2 := CPUWord(-(Int64(777)));
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8409;
    D.Enter(79,D.Frame^);
    Exit;
  B8409:
    v1 := CPUWord(-(Int64(334)));
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 8416;
    D.Enter(79,D.Frame^);
    Exit;
  B8416:
    v1 := CPUWord(-(Int64(777)));
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 8423;
    D.Enter(79,D.Frame^);
    Exit;
  B8423:
    v1 := CPUWord(-(Int64(7)));
    D.ResultWord(v1);
    D.ResultWord(777);
    PC := 8430;
    D.Enter(79,D.Frame^);
    Exit;
  B8430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := CPUWord(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(8298); if D.Mask^ and 2<>0 then Exit; goto B8298 end else begin D.Step(8440); goto B8440 end;
  B8440:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B8441;
  begin
    case PC of
      8441: goto B8441;
    else D.Trap('invalid continuation') end;
  B8441:
    D.Words[D.Global(2)] := 768;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B8448;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      8448: goto B8448;
    else D.Trap('invalid continuation') end;
  B8448:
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
    v14 := CPUWord(Int64(v12) + (v13));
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
    v26 := CPUWord(Int64(v25) - (1));
    D.Words[D.Check(D.Frame^+6)] := v26;
    D.Words[D.Check(Int64(v26)+0)] := 0;
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := CPUWord(Int64(v27) + (v28));
    v30 := CPUWord(Int64(v29) - (1));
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
  label B8519;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      8519: goto B8519;
    else D.Trap('invalid continuation') end;
  B8519:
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
    v8 := CPUWord(Int64(v7) + (v7));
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
  label B8558;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8558: goto B8558;
    else D.Trap('invalid continuation') end;
  B8558:
    D.Reserve(2);
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    v3 := D.Words[D.Global(192)];
    v4 := CPUWord(Int64(v3) + (v3));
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
  label B8585, B8595;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8585: goto B8585;
      8595: goto B8595;
    else D.Trap('invalid continuation') end;
  B8585:
    v1 := D.Words[D.Global(195)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Global(197)] := v2;
    v3 := D.Global(0)+196;
    v4 := D.Global(0)+195;
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8595;
    D.TransferProcess();
    Exit;
  B8595:
    begin D.Step(8585); if D.Mask^ and 2<>0 then Exit; goto B8585 end;
  end;
  procedure Routine86;
  label B8597, B8619, B8625, B8628, B8635;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      8597: goto B8597;
      8619: goto B8619;
      8625: goto B8625;
      8628: goto B8628;
      8635: goto B8635;
    else D.Trap('invalid continuation') end;
  B8597:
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
    v9 := CPUWord(Int64(v8) + (1));
    v10 := D.Global(0)+196;
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 8619;
    D.Enter(82,D.Frame^);
    Exit;
  B8619:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 63);
    if v2=0 then begin D.Step(8628); goto B8628 end else begin D.Step(8625); goto B8625 end;
  B8625:
    D.Words[D.Check(D.Frame^+6)] := 63;
    begin D.Step(8628); goto B8628 end;
  B8628:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Global(0)+196;
    v3 := D.Global(0)+195;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8635;
    D.Enter(83,D.Frame^);
    Exit;
  B8635:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B8638, B8642, B8648, B8651;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8638: goto B8638;
      8642: goto B8642;
      8648: goto B8648;
      8651: goto B8651;
    else D.Trap('invalid continuation') end;
  B8638:
    D.Reserve(1);
    PC := 8642;
    D.Enter(84,D.Frame^);
    Exit;
  B8642:
    v1 := D.Words[D.Global(197)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(8651); goto B8651 end else begin D.Step(8648); goto B8648 end;
  B8648:
    v1 := CPUWord(-(Int64(1)));
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B8651:
    v1 := D.Words[D.Global(197)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := CPUWord(-(Int64(1)));
    D.Words[D.Global(197)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B8660, B8673, B8680, B8685, B8693, B8700, B8705, B8710;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8660: goto B8660;
      8673: goto B8673;
      8680: goto B8680;
      8685: goto B8685;
      8693: goto B8693;
      8700: goto B8700;
      8705: goto B8705;
      8710: goto B8710;
    else D.Trap('invalid continuation') end;
  B8660:
    v1 := D.Words[D.Global(199)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Global(199)] := v2;
    v3 := D.Words[D.Global(198)];
    v4 := D.Words[D.Global(199)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(8685); goto B8685 end else begin D.Step(8673); goto B8673 end;
  B8673:
    v1 := D.Pool()+702;
    D.ResultWord(v1);
    D.ResultWord(25);
    PC := 8680;
    D.Enter(58,D.Frame^);
    Exit;
  B8680:
    D.Words[D.Global(3)] := 644;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8685:
    v1 := D.Words[D.Global(201)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 255);
    if v3=0 then begin D.Step(8705); goto B8705 end else begin D.Step(8693); goto B8693 end;
  B8693:
    v1 := D.Pool()+709;
    D.ResultWord(v1);
    D.ResultWord(28);
    PC := 8700;
    D.Enter(58,D.Frame^);
    Exit;
  B8700:
    D.Words[D.Global(3)] := 900;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8705:
    v1 := D.Global(0)+200;
    v2 := D.Global(0)+195;
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8710;
    D.TransferProcess();
    Exit;
  B8710:
    begin D.Step(8660); if D.Mask^ and 2<>0 then Exit; goto B8660 end;
  end;
  procedure Routine89;
  label B8712, B8728, B8738, B8745, B8752, B8773, B8781, B8789, B8797, B8806, B8813, B8820, B8825, B8830, B8838, B8842;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      8712: goto B8712;
      8728: goto B8728;
      8738: goto B8738;
      8745: goto B8745;
      8752: goto B8752;
      8773: goto B8773;
      8781: goto B8781;
      8789: goto B8789;
      8797: goto B8797;
      8806: goto B8806;
      8813: goto B8813;
      8820: goto B8820;
      8825: goto B8825;
      8830: goto B8830;
      8838: goto B8838;
      8842: goto B8842;
    else D.Trap('invalid continuation') end;
  B8712:
    D.Reserve(3);
    v1 := D.Reserve(256);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+717;
    D.ResultWord(769);
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 8728;
    D.Enter(57,D.Frame^);
    Exit;
  B8728:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 769);
    if v3=0 then begin D.Step(8752); goto B8752 end else begin D.Step(8738); goto B8738 end;
  B8738:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 8745;
    D.Enter(58,D.Frame^);
    Exit;
  B8745:
    D.Words[D.Global(3)] := 196865;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8752:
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
    PC := 8773;
    D.Enter(82,D.Frame^);
    Exit;
  B8773:
    v1 := D.Global(0)+200;
    v2 := D.Global(0)+195;
    D.ResultWord(63);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8781;
    D.Enter(83,D.Frame^);
    Exit;
  B8781:
    v1 := D.ProcessBase^;
    v2 := CPUWord(Int64(v1) + (6));
    D.Words[D.Global(201)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 16;
    begin D.Step(8789); goto B8789 end;
  B8789:
    D.Words[D.Global(198)] := 255;
    D.Words[D.Global(199)] := 255;
    begin D.Step(8797); goto B8797 end;
  B8797:
    v1 := D.Words[D.Global(198)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Global(198)] := v2;
    PC := 8806;
    D.Interrupt(255);
    Exit;
  B8806:
    v1 := D.Words[D.Global(198)];
    v2 := D.Words[D.Global(199)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(8825); goto B8825 end else begin D.Step(8813); goto B8813 end;
  B8813:
    v1 := D.Pool()+720;
    D.ResultWord(v1);
    D.ResultWord(34);
    PC := 8820;
    D.Enter(58,D.Frame^);
    Exit;
  B8820:
    D.Words[D.Global(3)] := 388;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8825:
    v1 := D.Words[D.Global(198)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8797); if D.Mask^ and 2<>0 then Exit; goto B8797 end else begin D.Step(8830); goto B8830 end;
  B8830:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8789); if D.Mask^ and 2<>0 then Exit; goto B8789 end else begin D.Step(8838); goto B8838 end;
  B8838:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    PC := 8842;
    D.Enter(84,D.Frame^);
    Exit;
  B8842:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B8843, B8851;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8843: goto B8843;
      8851: goto B8851;
    else D.Trap('invalid continuation') end;
  B8843:
    v1 := D.Global(0)+202;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(0)+200;
    v3 := D.Global(0)+195;
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8851;
    D.TransferProcess();
    Exit;
  B8851:
    begin D.Step(8843); if D.Mask^ and 2<>0 then Exit; goto B8843 end;
  end;
  procedure Routine91;
  label B8853, B8869, B8879, B8886, B8893, B8910, B8917, B8924, B8928, B8935, B8940, B8947, B8952, B8957, B8963, B8968, B8971, B8978, B8984, B8988;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8853: goto B8853;
      8869: goto B8869;
      8879: goto B8879;
      8886: goto B8886;
      8893: goto B8893;
      8910: goto B8910;
      8917: goto B8917;
      8924: goto B8924;
      8928: goto B8928;
      8935: goto B8935;
      8940: goto B8940;
      8947: goto B8947;
      8952: goto B8952;
      8957: goto B8957;
      8963: goto B8963;
      8968: goto B8968;
      8971: goto B8971;
      8978: goto B8978;
      8984: goto B8984;
      8988: goto B8988;
    else D.Trap('invalid continuation') end;
  B8853:
    D.Reserve(3);
    v1 := D.Reserve(256);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+729;
    D.ResultWord(770);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 8869;
    D.Enter(57,D.Frame^);
    Exit;
  B8869:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 770);
    if v3=0 then begin D.Step(8893); goto B8893 end else begin D.Step(8879); goto B8879 end;
  B8879:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 8886;
    D.Enter(58,D.Frame^);
    Exit;
  B8886:
    D.Words[D.Global(3)] := 197121;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8893:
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
    PC := 8910;
    D.Enter(82,D.Frame^);
    Exit;
  B8910:
    v1 := D.Global(0)+200;
    v2 := D.Global(0)+195;
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8917;
    D.Enter(83,D.Frame^);
    Exit;
  B8917:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 or (2);
    D.Mask^ := v2;
    D.Words[D.Global(202)] := 0;
    begin D.Step(8924); goto B8924 end;
  B8924:
    D.Words[D.Check(D.Frame^+5)] := 51200;
    begin D.Step(8928); goto B8928 end;
  B8928:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8928); if D.Mask^ and 2<>0 then Exit; goto B8928 end else begin D.Step(8935); goto B8935 end;
  B8935:
    v1 := D.Words[D.Global(202)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8957); goto B8957 end else begin D.Step(8940); goto B8940 end;
  B8940:
    v1 := D.Pool()+731;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 8947;
    D.Enter(58,D.Frame^);
    Exit;
  B8947:
    D.Words[D.Global(3)] := 644;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B8952:
    v1 := D.Global(0)+202;
    Inc(D.Words[D.Check(v1)],100);
    begin D.Step(8957); goto B8957 end;
  B8957:
    v1 := D.Pool()+737;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 8963;
    D.Enter(50,D.Frame^);
    Exit;
  B8963:
    v1 := D.Words[D.Global(202)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8968;
    D.Enter(55,D.Frame^);
    Exit;
  B8968:
    D.ResultWord(13);
    PC := 8971;
    D.Enter(51,D.Frame^);
    Exit;
  B8971:
    v1 := D.Words[D.Global(202)];
    v2 := Ord(v1 > 250);
    if v2=0 then begin D.Step(8924); if D.Mask^ and 2<>0 then Exit; goto B8924 end else begin D.Step(8978); goto B8978 end;
  B8978:
    v1 := D.Pool()+739;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 8984;
    D.Enter(50,D.Frame^);
    Exit;
  B8984:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    PC := 8988;
    D.Enter(84,D.Frame^);
    Exit;
  B8988:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B8989;
  begin
    case PC of
      8989: goto B8989;
    else D.Trap('invalid continuation') end;
  B8989:
    D.Words[D.Global(2)] := 1024;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B8996, B9001, B9012, B9022, B9029, B9036;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8996: goto B8996;
      9001: goto B9001;
      9012: goto B9012;
      9022: goto B9022;
      9029: goto B9029;
      9036: goto B9036;
    else D.Trap('invalid continuation') end;
  B8996:
    D.Reserve(4);
    v1 := D.Reserve(128);
    D.ResultWord(v1);
    begin D.Step(9001); goto B9001 end;
  B9001:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+743;
    D.ResultWord(1025);
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 9012;
    D.Enter(57,D.Frame^);
    Exit;
  B9012:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 1025);
    if v3=0 then begin D.Step(9036); goto B9036 end else begin D.Step(9022); goto B9022 end;
  B9022:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 9029;
    D.Enter(58,D.Frame^);
    Exit;
  B9029:
    D.Words[D.Global(3)] := 262401;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9036:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B9037, B9052, B9062, B9069, B9076, B9089, B9096, B9101, B9103, B9107, B9114, B9119, B9122, B9129, B9135, B9137, B9141, B9148, B9153, B9156, B9163, B9168, B9170, B9175, B9182, B9187, B9197, B9203, B9205, B9210, B9217, B9222, B9233;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9037: goto B9037;
      9052: goto B9052;
      9062: goto B9062;
      9069: goto B9069;
      9076: goto B9076;
      9089: goto B9089;
      9096: goto B9096;
      9101: goto B9101;
      9103: goto B9103;
      9107: goto B9107;
      9114: goto B9114;
      9119: goto B9119;
      9122: goto B9122;
      9129: goto B9129;
      9135: goto B9135;
      9137: goto B9137;
      9141: goto B9141;
      9148: goto B9148;
      9153: goto B9153;
      9156: goto B9156;
      9163: goto B9163;
      9168: goto B9168;
      9170: goto B9170;
      9175: goto B9175;
      9182: goto B9182;
      9187: goto B9187;
      9197: goto B9197;
      9203: goto B9203;
      9205: goto B9205;
      9210: goto B9210;
      9217: goto B9217;
      9222: goto B9222;
      9233: goto B9233;
    else D.Trap('invalid continuation') end;
  B9037:
    D.Reserve(3);
    v1 := D.Reserve(128);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+748;
    D.ResultWord(1026);
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 9052;
    D.Enter(57,D.Frame^);
    Exit;
  B9052:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 1026);
    if v3=0 then begin D.Step(9076); goto B9076 end else begin D.Step(9062); goto B9062 end;
  B9062:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 9069;
    D.Enter(58,D.Frame^);
    Exit;
  B9069:
    D.Words[D.Global(3)] := 262657;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9076:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := v1 or (v2);
    v4 := v3 and not (3);
    D.Mask^ := v4;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(9089); goto B9089 end;
  B9089:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(74);
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 9096;
    D.Enter(86,D.Frame^);
    Exit;
  B9096:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9101;
    if (v1<0) or (v1>256) then D.Interrupt($4A);
    Exit;
  B9101:
    PC := 9103;
    D.Enter(87,D.Frame^);
    Exit;
  B9103:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(9122); goto B9122 end else begin D.Step(9107); goto B9107 end;
  B9107:
    v1 := D.Pool()+751;
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 9114;
    D.Enter(58,D.Frame^);
    Exit;
  B9114:
    D.Words[D.Global(3)] := 455;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9119:
    D.SaveValues();
    v1 := D.Take();
    D.Release(v1);
    begin D.Step(9122); goto B9122 end;
  B9122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(74);
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 9129;
    D.Enter(86,D.Frame^);
    Exit;
  B9129:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9135;
    if (v1<0) or (v1>256) then D.Interrupt($4A);
    Exit;
  B9135:
    PC := 9137;
    D.Enter(87,D.Frame^);
    Exit;
  B9137:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(9156); goto B9156 end else begin D.Step(9141); goto B9141 end;
  B9141:
    v1 := D.Pool()+759;
    D.ResultWord(v1);
    D.ResultWord(30);
    PC := 9148;
    D.Enter(58,D.Frame^);
    Exit;
  B9148:
    D.Words[D.Global(3)] := 710;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9153:
    D.SaveValues();
    v1 := D.Take();
    D.Release(v1);
    begin D.Step(9156); goto B9156 end;
  B9156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(74);
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 9163;
    D.Enter(86,D.Frame^);
    Exit;
  B9163:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(256);
    PC := 9168;
    if (256<0) or (256>v1) then D.Interrupt($4A);
    Exit;
  B9168:
    PC := 9170;
    D.Enter(87,D.Frame^);
    Exit;
  B9170:
    v1 := D.Argument();
    v2 := Ord(v1 <> 74);
    if v2=0 then begin D.Step(9187); goto B9187 end else begin D.Step(9175); goto B9175 end;
  B9175:
    v1 := D.Pool()+767;
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 9182;
    D.Enter(58,D.Frame^);
    Exit;
  B9182:
    D.Words[D.Global(3)] := 967;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9187:
    D.SaveValues();
    v1 := D.Take();
    D.Release(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(74);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 9197;
    D.Enter(86,D.Frame^);
    Exit;
  B9197:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(256);
    PC := 9203;
    if (256<0) or (256>v1) then D.Interrupt($4A);
    Exit;
  B9203:
    PC := 9205;
    D.Enter(87,D.Frame^);
    Exit;
  B9205:
    v1 := D.Argument();
    v2 := Ord(v1 <> 74);
    if v2=0 then begin D.Step(9222); goto B9222 end else begin D.Step(9210); goto B9210 end;
  B9210:
    v1 := D.Pool()+774;
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 9217;
    D.Enter(58,D.Frame^);
    Exit;
  B9217:
    D.Words[D.Global(3)] := 1222;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9222:
    D.SaveValues();
    v1 := D.Take();
    D.Release(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := CPUWord(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9089); if D.Mask^ and 2<>0 then Exit; goto B9089 end else begin D.Step(9233); goto B9233 end;
  B9233:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B9236, B9247, B9257, B9264, B9271, B9275, B9277, B9279, B9281, B9283, B9288, B9296, B9299, B9307, B9310, B9318, B9321, B9329, B9334, B9343, B9348, B9353, B9357, B9359, B9362, B9368, B9372, B9374, B9377, B9387, B9393, B9397, B9405, B9411, B9415, B9423, B9431, B9439, B9447, B9455;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      9236: goto B9236;
      9247: goto B9247;
      9257: goto B9257;
      9264: goto B9264;
      9271: goto B9271;
      9275: goto B9275;
      9277: goto B9277;
      9279: goto B9279;
      9281: goto B9281;
      9283: goto B9283;
      9288: goto B9288;
      9296: goto B9296;
      9299: goto B9299;
      9307: goto B9307;
      9310: goto B9310;
      9318: goto B9318;
      9321: goto B9321;
      9329: goto B9329;
      9334: goto B9334;
      9343: goto B9343;
      9348: goto B9348;
      9353: goto B9353;
      9357: goto B9357;
      9359: goto B9359;
      9362: goto B9362;
      9368: goto B9368;
      9372: goto B9372;
      9374: goto B9374;
      9377: goto B9377;
      9387: goto B9387;
      9393: goto B9393;
      9397: goto B9397;
      9405: goto B9405;
      9411: goto B9411;
      9415: goto B9415;
      9423: goto B9423;
      9431: goto B9431;
      9439: goto B9439;
      9447: goto B9447;
      9455: goto B9455;
    else D.Trap('invalid continuation') end;
  B9236:
    D.Reserve(9);
    v1 := D.Pool()+781;
    D.ResultWord(1027);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 9247;
    D.Enter(57,D.Frame^);
    Exit;
  B9247:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 1027);
    if v3=0 then begin D.Step(9271); goto B9271 end else begin D.Step(9257); goto B9257 end;
  B9257:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 9264;
    D.Enter(58,D.Frame^);
    Exit;
  B9264:
    D.Words[D.Global(3)] := 262913;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9271:
    D.Words[D.Check(D.Frame^+4)] := 1024;
    begin D.Step(9275); goto B9275 end;
  B9275:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(9277); goto B9277 end;
  B9277:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(9279); goto B9279 end;
  B9279:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(9281); goto B9281 end;
  B9281:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(9283); goto B9283 end;
  B9283:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(9296); goto B9296 end else begin D.Step(9288); goto B9288 end;
  B9288:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 or (-2130640639);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(9296); goto B9296 end;
  B9296:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(9307); goto B9307 end else begin D.Step(9299); goto B9299 end;
  B9299:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 or (33686018);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(9307); goto B9307 end;
  B9307:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(9318); goto B9318 end else begin D.Step(9310); goto B9310 end;
  B9310:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 or (134479940);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(9318); goto B9318 end;
  B9318:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(9329); goto B9329 end else begin D.Step(9321); goto B9321 end;
  B9321:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 or (537395240);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(9329); goto B9329 end;
  B9329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(9343); goto B9343 end else begin D.Step(9334); goto B9334 end;
  B9334:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := CPUWord(-(Int64(1)));
    v3 := v1 xor (v2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(9348); goto B9348 end;
  B9343:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := CPUWord(-(Int64(1)));
    v3 := v1 xor (v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(9348); goto B9348 end;
  B9348:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and not (v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(9357); goto B9357 end end else begin D.Step(9353); goto B9353 end;
  B9353:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v1 and not (v2);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(9357); goto B9357 end;
  B9357:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9362); goto B9362 end end else begin D.Step(9359); goto B9359 end;
  B9359:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(9362); goto B9362 end;
  B9362:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v2 and not (v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(9372); goto B9372 end end else begin D.Step(9368); goto B9368 end;
  B9368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and not (v2);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(9372); goto B9372 end;
  B9372:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9377); goto B9377 end end else begin D.Step(9374); goto B9374 end;
  B9374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(9377); goto B9377 end;
  B9377:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v3 and not (v2);
    v5 := Ord(v4=0);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(9397); goto B9397 end else begin D.Step(9387); goto B9387 end;
  B9387:
    v1 := D.Pool()+784;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 9393;
    D.Enter(58,D.Frame^);
    Exit;
  B9393:
    D.Words[D.Global(3)] := 227;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 and not (v2);
    v4 := Ord(v3=0);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(9415); goto B9415 end else begin D.Step(9405); goto B9405 end;
  B9405:
    v1 := D.Pool()+788;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 9411;
    D.Enter(58,D.Frame^);
    Exit;
  B9411:
    D.Words[D.Global(3)] := 226;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9415:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(9283); if D.Mask^ and 2<>0 then Exit; goto B9283 end else begin D.Step(9423); goto B9423 end;
  B9423:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(9281); if D.Mask^ and 2<>0 then Exit; goto B9281 end else begin D.Step(9431); goto B9431 end;
  B9431:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(9279); if D.Mask^ and 2<>0 then Exit; goto B9279 end else begin D.Step(9439); goto B9439 end;
  B9439:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(9277); if D.Mask^ and 2<>0 then Exit; goto B9277 end else begin D.Step(9447); goto B9447 end;
  B9447:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9275); if D.Mask^ and 2<>0 then Exit; goto B9275 end else begin D.Step(9455); goto B9455 end;
  B9455:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B9456, B9473, B9483, B9490, B9497, B9501, B9513, B9515, B9527, B9545, B9550, B9553, B9556, B9569, B9584, B9587, B9589, B9595, B9599, B9601, B9619, B9624, B9631, B9633, B9653, B9658, B9663, B9669, B9675, B9678, B9683, B9687, B9690;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      9456: goto B9456;
      9473: goto B9473;
      9483: goto B9483;
      9490: goto B9490;
      9497: goto B9497;
      9501: goto B9501;
      9513: goto B9513;
      9515: goto B9515;
      9527: goto B9527;
      9545: goto B9545;
      9550: goto B9550;
      9553: goto B9553;
      9556: goto B9556;
      9569: goto B9569;
      9584: goto B9584;
      9587: goto B9587;
      9589: goto B9589;
      9595: goto B9595;
      9599: goto B9599;
      9601: goto B9601;
      9619: goto B9619;
      9624: goto B9624;
      9631: goto B9631;
      9633: goto B9633;
      9653: goto B9653;
      9658: goto B9658;
      9663: goto B9663;
      9669: goto B9669;
      9675: goto B9675;
      9678: goto B9678;
      9683: goto B9683;
      9687: goto B9687;
      9690: goto B9690;
    else D.Trap('invalid continuation') end;
  B9456:
    D.Reserve(11);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Pool()+792;
    D.ResultWord(1028);
    D.ResultWord(v3);
    D.ResultWord(11);
    PC := 9473;
    D.Enter(57,D.Frame^);
    Exit;
  B9473:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 1028);
    if v3=0 then begin D.Step(9497); goto B9497 end else begin D.Step(9483); goto B9483 end;
  B9483:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 9490;
    D.Enter(58,D.Frame^);
    Exit;
  B9490:
    D.Words[D.Global(3)] := 263169;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9497:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(9501); goto B9501 end;
  B9501:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 8);
    if v5=0 then begin D.Step(9501); if D.Mask^ and 2<>0 then Exit; goto B9501 end else begin D.Step(9513); goto B9513 end;
  B9513:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(9515); goto B9515 end;
  B9515:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 8);
    if v5=0 then begin D.Step(9515); if D.Mask^ and 2<>0 then Exit; goto B9515 end else begin D.Step(9527); goto B9527 end;
  B9527:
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
    begin D.Step(9545); goto B9545 end;
  B9545:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9569); goto B9569 end else begin D.Step(9550); goto B9550 end;
  B9550:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(9569); goto B9569 end else begin D.Step(9553); goto B9553 end;
  B9553:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(9569); goto B9569 end else begin D.Step(9556); goto B9556 end;
  B9556:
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
    begin D.Step(9545); if D.Mask^ and 2<>0 then Exit; goto B9545 end;
  B9569:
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
    if v11<>0 then begin D.ResultWord(1); begin D.Step(9587); goto B9587 end end else begin D.Step(9584); goto B9584 end;
  B9584:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(9587); goto B9587 end;
  B9587:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9599); goto B9599 end else begin D.Step(9589); goto B9589 end;
  B9589:
    v1 := D.Pool()+795;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 9595;
    D.Enter(58,D.Frame^);
    Exit;
  B9595:
    D.Words[D.Global(3)] := 195;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9599:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(9601); goto B9601 end;
  B9601:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := CPUWord(Int64(v3) + (1));
    v5 := KronosDivide(v4,3,kdMod);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(v8);
    v9 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+11)];
    if v10=0 then begin D.Step(9601); if D.Mask^ and 2<>0 then Exit; goto B9601 end else begin D.Step(9619); goto B9619 end;
  B9619:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,7)];
    if v2=0 then begin D.Step(9527); if D.Mask^ and 2<>0 then Exit; goto B9527 end else begin D.Step(9624); goto B9624 end;
  B9624:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 3);
    if v2=0 then begin D.Step(9633); goto B9633 end else begin D.Step(9631); goto B9631 end;
  B9631:
    D.Words[D.Check(D.Frame^+4)] := 4;
    begin D.Step(9633); goto B9633 end;
  B9633:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := CPUWord(Int64(v5) + (1));
    v7 := KronosDivide(v6,3,kdMod);
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := CPUWord(Int64(v10) - (1));
    v12 := D.Bytes[D.ByteIndex(v9,v11)];
    if v12=0 then begin D.Step(9633); if D.Mask^ and 2<>0 then Exit; goto B9633 end else begin D.Step(9653); goto B9653 end;
  B9653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(9678); goto B9678 end else begin D.Step(9658); goto B9658 end;
  B9658:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(9669); goto B9669 end else begin D.Step(9663); goto B9663 end;
  B9663:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+799;
    D.ForwardWords(v1,v2,2);
    begin D.Step(9669); goto B9669 end;
  B9669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9675;
    D.Enter(55,D.Frame^);
    Exit;
  B9675:
    D.ResultWord(13);
    PC := 9678;
    D.Enter(51,D.Frame^);
    Exit;
  B9678:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,7)];
    if v2=0 then begin D.Step(9513); if D.Mask^ and 2<>0 then Exit; goto B9513 end else begin D.Step(9683); goto B9683 end;
  B9683:
    D.ResultWord(32);
    PC := 9687;
    D.Enter(51,D.Frame^);
    Exit;
  B9687:
    D.ResultWord(13);
    PC := 9690;
    D.Enter(51,D.Frame^);
    Exit;
  B9690:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B9691, B9710, B9720, B9727, B9734, B9738, B9740, B9769, B9794, B9803, B9809, B9814, B9824, B9828, B9833, B9839, B9844, B9852, B9856, B9861, B9867, B9872, B9881, B9888;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      9691: goto B9691;
      9710: goto B9710;
      9720: goto B9720;
      9727: goto B9727;
      9734: goto B9734;
      9738: goto B9738;
      9740: goto B9740;
      9769: goto B9769;
      9794: goto B9794;
      9803: goto B9803;
      9809: goto B9809;
      9814: goto B9814;
      9824: goto B9824;
      9828: goto B9828;
      9833: goto B9833;
      9839: goto B9839;
      9844: goto B9844;
      9852: goto B9852;
      9856: goto B9856;
      9861: goto B9861;
      9867: goto B9867;
      9872: goto B9872;
      9881: goto B9881;
      9888: goto B9888;
    else D.Trap('invalid continuation') end;
  B9691:
    D.Reserve(7);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+801;
    D.ResultWord(1029);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 9710;
    D.Enter(57,D.Frame^);
    Exit;
  B9710:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 1029);
    if v3=0 then begin D.Step(9734); goto B9734 end else begin D.Step(9720); goto B9720 end;
  B9720:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 9727;
    D.Enter(58,D.Frame^);
    Exit;
  B9727:
    D.Words[D.Global(3)] := 263425;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9734:
    D.Words[D.Check(D.Frame^+9)] := 256;
    begin D.Step(9738); goto B9738 end;
  B9738:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(9740); goto B9740 end;
  B9740:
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
    if v13=0 then begin D.Step(9740); if D.Mask^ and 2<>0 then Exit; goto B9740 end else begin D.Step(9769); goto B9769 end;
  B9769:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and (15);
    v3 := CPUWord(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := CPUWord(Int64(v4) + (v4));
    v6 := CPUWord(Int64(64) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := CPUWord(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := CPUWord(Int64(v10) + (v11));
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v9,v12,v13);
    v14 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v15;
    begin D.Step(9794); goto B9794 end;
  B9794:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v3 <> v6);
    if v7=0 then begin D.Step(9814); goto B9814 end else begin D.Step(9803); goto B9803 end;
  B9803:
    v1 := D.Pool()+803;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 9809;
    D.Enter(58,D.Frame^);
    Exit;
  B9809:
    D.Words[D.Global(3)] := 448;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9814:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(9794); if D.Mask^ and 2<>0 then Exit; goto B9794 end else begin D.Step(9824); goto B9824 end;
  B9824:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(9828); goto B9828 end;
  B9828:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    if v3=0 then begin D.Step(9844); goto B9844 end else begin D.Step(9833); goto B9833 end;
  B9833:
    v1 := D.Pool()+807;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 9839;
    D.Enter(58,D.Frame^);
    Exit;
  B9839:
    D.Words[D.Global(3)] := 704;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9844:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(9828); if D.Mask^ and 2<>0 then Exit; goto B9828 end else begin D.Step(9852); goto B9852 end;
  B9852:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := CPUWord(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(9856); goto B9856 end;
  B9856:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    if v3=0 then begin D.Step(9872); goto B9872 end else begin D.Step(9861); goto B9861 end;
  B9861:
    v1 := D.Pool()+811;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 9867;
    D.Enter(58,D.Frame^);
    Exit;
  B9867:
    D.Words[D.Global(3)] := 960;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9872:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 > 63);
    if v3=0 then begin D.Step(9856); if D.Mask^ and 2<>0 then Exit; goto B9856 end else begin D.Step(9881); goto B9881 end;
  B9881:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9738); if D.Mask^ and 2<>0 then Exit; goto B9738 end else begin D.Step(9888); goto B9888 end;
  B9888:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine98;
  label B9889;
  begin
    case PC of
      9889: goto B9889;
    else D.Trap('invalid continuation') end;
  B9889:
    D.Words[D.Global(2)] := 2304;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine102;
  label B9896, B9906, B9913, B9918, B9927, B9934, B9939, B9945, B9952, B9957;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      9896: goto B9896;
      9906: goto B9906;
      9913: goto B9913;
      9918: goto B9918;
      9927: goto B9927;
      9934: goto B9934;
      9939: goto B9939;
      9945: goto B9945;
      9952: goto B9952;
      9957: goto B9957;
    else D.Trap('invalid continuation') end;
  B9896:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := CPUWord(Int64(v6) - (2));
    v8 := Ord(v5 <> v7);
    if v8=0 then begin D.Step(9918); goto B9918 end else begin D.Step(9906); goto B9906 end;
  B9906:
    v1 := D.Pool()+815;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 9913;
    D.Enter(58,D.Frame^);
    Exit;
  B9913:
    D.Words[D.Global(3)] := 12493;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9918:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := CPUWord(Int64(v4) - (1));
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(9939); goto B9939 end else begin D.Step(9927); goto B9927 end;
  B9927:
    v1 := D.Pool()+815;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 9934;
    D.Enter(58,D.Frame^);
    Exit;
  B9934:
    D.Words[D.Global(3)] := 12749;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9939:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(9957); goto B9957 end else begin D.Step(9945); goto B9945 end;
  B9945:
    v1 := D.Pool()+815;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 9952;
    D.Enter(58,D.Frame^);
    Exit;
  B9952:
    D.Words[D.Global(3)] := 13005;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9957:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine101;
  label B9958, B9970, B9977, B9982, B9988, B9995, B10000, B10009;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      9958: goto B9958;
      9970: goto B9970;
      9977: goto B9977;
      9982: goto B9982;
      9988: goto B9988;
      9995: goto B9995;
      10000: goto B10000;
      10009: goto B10009;
    else D.Trap('invalid continuation') end;
  B9958:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := CPUWord(Int64(v5) - (1));
    v7 := Ord(v4 <> v6);
    if v7=0 then begin D.Step(9982); goto B9982 end else begin D.Step(9970); goto B9970 end;
  B9970:
    v1 := D.Pool()+815;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 9977;
    D.Enter(58,D.Frame^);
    Exit;
  B9977:
    D.Words[D.Global(3)] := 8397;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B9982:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(10000); goto B10000 end else begin D.Step(9988); goto B9988 end;
  B9988:
    v1 := D.Pool()+815;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 9995;
    D.Enter(58,D.Frame^);
    Exit;
  B9995:
    D.Words[D.Global(3)] := 8653;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10000:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := CPUWord(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := CPUWord(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 10009;
    D.Enter(102,D.Frame^);
    Exit;
  B10009:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine100;
  label B10010, B10019, B10026, B10031, B10040;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10010: goto B10010;
      10019: goto B10019;
      10026: goto B10026;
      10031: goto B10031;
      10040: goto B10040;
    else D.Trap('invalid continuation') end;
  B10010:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(10031); goto B10031 end else begin D.Step(10019); goto B10019 end;
  B10019:
    v1 := D.Pool()+815;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 10026;
    D.Enter(58,D.Frame^);
    Exit;
  B10026:
    D.Words[D.Global(3)] := 461;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10031:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := CPUWord(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := CPUWord(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 10040;
    D.Enter(101,D.Frame^);
    Exit;
  B10040:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B10041, B10052, B10062, B10069, B10076, B10078, B10081, B10092;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      10041: goto B10041;
      10052: goto B10052;
      10062: goto B10062;
      10069: goto B10069;
      10076: goto B10076;
      10078: goto B10078;
      10081: goto B10081;
      10092: goto B10092;
    else D.Trap('invalid continuation') end;
  B10041:
    D.Reserve(1);
    v1 := D.Pool()+820;
    D.ResultWord(2305);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 10052;
    D.Enter(57,D.Frame^);
    Exit;
  B10052:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 2305);
    if v3=0 then begin D.Step(10076); goto B10076 end else begin D.Step(10062); goto B10062 end;
  B10062:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 10069;
    D.Enter(58,D.Frame^);
    Exit;
  B10069:
    D.Words[D.Global(3)] := 590081;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10076:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(10078); goto B10078 end;
  B10078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 10081;
    D.Enter(100,D.Frame^);
    Exit;
  B10081:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := CPUWord(Int64(v1) + (13));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2 > 65535);
    if v3=0 then begin D.Step(10078); if D.Mask^ and 2<>0 then Exit; goto B10078 end else begin D.Step(10092); goto B10092 end;
  B10092:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine103;
  label B10093, B10104, B10114, B10121, B10128, B10136, B10141, B10148, B10153, B10160, B10166, B10171, B10183, B10193, B10198, B10205, B10210, B10215, B10221, B10226, B10238, B10252, B10257, B10264, B10269, B10276, B10282, B10287, B10299, B10312, B10317, B10324, B10329, B10337, B10343, B10348, B10360, B10374, B10379, B10386, B10391, B10398, B10404, B10409, B10423, B10436, B10441, B10448, B10453, B10461, B10467, B10472, B10487, B10495, B10500, B10507, B10512, B10519, B10525, B10530, B10540, B10545, B10552, B10557, B10563, B10569, B10574, B10586, B10595;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10093: goto B10093;
      10104: goto B10104;
      10114: goto B10114;
      10121: goto B10121;
      10128: goto B10128;
      10136: goto B10136;
      10141: goto B10141;
      10148: goto B10148;
      10153: goto B10153;
      10160: goto B10160;
      10166: goto B10166;
      10171: goto B10171;
      10183: goto B10183;
      10193: goto B10193;
      10198: goto B10198;
      10205: goto B10205;
      10210: goto B10210;
      10215: goto B10215;
      10221: goto B10221;
      10226: goto B10226;
      10238: goto B10238;
      10252: goto B10252;
      10257: goto B10257;
      10264: goto B10264;
      10269: goto B10269;
      10276: goto B10276;
      10282: goto B10282;
      10287: goto B10287;
      10299: goto B10299;
      10312: goto B10312;
      10317: goto B10317;
      10324: goto B10324;
      10329: goto B10329;
      10337: goto B10337;
      10343: goto B10343;
      10348: goto B10348;
      10360: goto B10360;
      10374: goto B10374;
      10379: goto B10379;
      10386: goto B10386;
      10391: goto B10391;
      10398: goto B10398;
      10404: goto B10404;
      10409: goto B10409;
      10423: goto B10423;
      10436: goto B10436;
      10441: goto B10441;
      10448: goto B10448;
      10453: goto B10453;
      10461: goto B10461;
      10467: goto B10467;
      10472: goto B10472;
      10487: goto B10487;
      10495: goto B10495;
      10500: goto B10500;
      10507: goto B10507;
      10512: goto B10512;
      10519: goto B10519;
      10525: goto B10525;
      10530: goto B10530;
      10540: goto B10540;
      10545: goto B10545;
      10552: goto B10552;
      10557: goto B10557;
      10563: goto B10563;
      10569: goto B10569;
      10574: goto B10574;
      10586: goto B10586;
      10595: goto B10595;
    else D.Trap('invalid continuation') end;
  B10093:
    D.Reserve(6);
    v1 := D.Pool()+833;
    D.ResultWord(2306);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 10104;
    D.Enter(57,D.Frame^);
    Exit;
  B10104:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 2306);
    if v3=0 then begin D.Step(10128); goto B10128 end else begin D.Step(10114); goto B10114 end;
  B10114:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 10121;
    D.Enter(58,D.Frame^);
    Exit;
  B10121:
    D.Words[D.Global(3)] := 590337;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10128:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 1023;
    begin D.Step(10136); goto B10136 end;
  B10136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10153); goto B10153 end else begin D.Step(10141); goto B10141 end;
  B10141:
    v1 := D.Pool()+823;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 10148;
    D.Enter(58,D.Frame^);
    Exit;
  B10148:
    D.Words[D.Global(3)] := 440;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 1023);
    if v2=0 then begin D.Step(10171); goto B10171 end else begin D.Step(10160); goto B10160 end;
  B10160:
    v1 := D.Pool()+829;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 10166;
    D.Enter(58,D.Frame^);
    Exit;
  B10166:
    D.Words[D.Global(3)] := 697;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10171:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(10136); if D.Mask^ and 2<>0 then Exit; goto B10136 end else begin D.Step(10183); goto B10183 end;
  B10183:
    D.Words[D.Check(D.Frame^+5)] := 1023;
    D.Words[D.Check(D.Frame^+4)] := 1023;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(10193); goto B10193 end;
  B10193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10210); goto B10210 end else begin D.Step(10198); goto B10198 end;
  B10198:
    v1 := D.Pool()+823;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 10205;
    D.Enter(58,D.Frame^);
    Exit;
  B10205:
    D.Words[D.Global(3)] := 952;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10210:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(10226); goto B10226 end else begin D.Step(10215); goto B10215 end;
  B10215:
    v1 := D.Pool()+829;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 10221;
    D.Enter(58,D.Frame^);
    Exit;
  B10221:
    D.Words[D.Global(3)] := 1209;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10226:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(10193); if D.Mask^ and 2<>0 then Exit; goto B10193 end else begin D.Step(10238); goto B10238 end;
  B10238:
    v1 := CPUWord(-(Int64(1024)));
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := CPUWord(-(Int64(1024)));
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 1023;
    begin D.Step(10252); goto B10252 end;
  B10252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10269); goto B10269 end else begin D.Step(10257); goto B10257 end;
  B10257:
    v1 := D.Pool()+823;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 10264;
    D.Enter(58,D.Frame^);
    Exit;
  B10264:
    D.Words[D.Global(3)] := 1464;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10269:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 1023);
    if v2=0 then begin D.Step(10287); goto B10287 end else begin D.Step(10276); goto B10276 end;
  B10276:
    v1 := D.Pool()+829;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 10282;
    D.Enter(58,D.Frame^);
    Exit;
  B10282:
    D.Words[D.Global(3)] := 1721;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10287:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(10252); if D.Mask^ and 2<>0 then Exit; goto B10252 end else begin D.Step(10299); goto B10299 end;
  B10299:
    D.Words[D.Check(D.Frame^+5)] := 1023;
    D.Words[D.Check(D.Frame^+4)] := 1023;
    v1 := CPUWord(-(Int64(1024)));
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(10312); goto B10312 end;
  B10312:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10329); goto B10329 end else begin D.Step(10317); goto B10317 end;
  B10317:
    v1 := D.Pool()+823;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 10324;
    D.Enter(58,D.Frame^);
    Exit;
  B10324:
    D.Words[D.Global(3)] := 1976;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10329:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := CPUWord(-(Int64(1024)));
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(10348); goto B10348 end else begin D.Step(10337); goto B10337 end;
  B10337:
    v1 := D.Pool()+829;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 10343;
    D.Enter(58,D.Frame^);
    Exit;
  B10343:
    D.Words[D.Global(3)] := 2233;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10348:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(10312); if D.Mask^ and 2<>0 then Exit; goto B10312 end else begin D.Step(10360); goto B10360 end;
  B10360:
    v1 := CPUWord(-(Int64(1024)));
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := CPUWord(-(Int64(1024)));
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 1023;
    begin D.Step(10374); goto B10374 end;
  B10374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10391); goto B10391 end else begin D.Step(10379); goto B10379 end;
  B10379:
    v1 := D.Pool()+823;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 10386;
    D.Enter(58,D.Frame^);
    Exit;
  B10386:
    D.Words[D.Global(3)] := 2488;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10391:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 1023);
    if v2=0 then begin D.Step(10409); goto B10409 end else begin D.Step(10398); goto B10398 end;
  B10398:
    v1 := D.Pool()+829;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 10404;
    D.Enter(58,D.Frame^);
    Exit;
  B10404:
    D.Words[D.Global(3)] := 2745;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10409:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],127);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2)+127);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(10374); if D.Mask^ and 2<>0 then Exit; goto B10374 end else begin D.Step(10423); goto B10423 end;
  B10423:
    D.Words[D.Check(D.Frame^+5)] := 1023;
    D.Words[D.Check(D.Frame^+4)] := 1023;
    v1 := CPUWord(-(Int64(1024)));
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(10436); goto B10436 end;
  B10436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10453); goto B10453 end else begin D.Step(10441); goto B10441 end;
  B10441:
    v1 := D.Pool()+823;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 10448;
    D.Enter(58,D.Frame^);
    Exit;
  B10448:
    D.Words[D.Global(3)] := 3000;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10453:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := CPUWord(-(Int64(1024)));
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(10472); goto B10472 end else begin D.Step(10461); goto B10461 end;
  B10461:
    v1 := D.Pool()+829;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 10467;
    D.Enter(58,D.Frame^);
    Exit;
  B10467:
    D.Words[D.Global(3)] := 3257;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10472:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],128);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := CPUWord(Int64(v2) - (128));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(10436); if D.Mask^ and 2<>0 then Exit; goto B10436 end else begin D.Step(10487); goto B10487 end;
  B10487:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 1023;
    begin D.Step(10495); goto B10495 end;
  B10495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10512); goto B10512 end else begin D.Step(10500); goto B10500 end;
  B10500:
    v1 := D.Pool()+823;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 10507;
    D.Enter(58,D.Frame^);
    Exit;
  B10507:
    D.Words[D.Global(3)] := 3512;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10512:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 1023);
    if v2=0 then begin D.Step(10530); goto B10530 end else begin D.Step(10519); goto B10519 end;
  B10519:
    v1 := D.Pool()+829;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 10525;
    D.Enter(58,D.Frame^);
    Exit;
  B10525:
    D.Words[D.Global(3)] := 3769;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10530:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 127;
    begin D.Step(10540); goto B10540 end;
  B10540:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(10557); goto B10557 end else begin D.Step(10545); goto B10545 end;
  B10545:
    v1 := D.Pool()+823;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 10552;
    D.Enter(58,D.Frame^);
    Exit;
  B10552:
    D.Words[D.Global(3)] := 4024;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10557:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 127);
    if v2=0 then begin D.Step(10574); goto B10574 end else begin D.Step(10563); goto B10563 end;
  B10563:
    v1 := D.Pool()+829;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 10569;
    D.Enter(58,D.Frame^);
    Exit;
  B10569:
    D.Words[D.Global(3)] := 4281;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10574:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := CPUWord(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(10540); if D.Mask^ and 2<>0 then Exit; goto B10540 end else begin D.Step(10586); goto B10586 end;
  B10586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := CPUWord(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(10495); if D.Mask^ and 2<>0 then Exit; goto B10495 end else begin D.Step(10595); goto B10595 end;
  B10595:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine104;
  label B10596, B10611, B10621, B10628, B10635, B10638, B10640, B10648, B10651, B10655, B10659, B10663, B10667, B10671, B10675, B10679, B10683, B10687, B10691, B10695, B10699, B10703, B10707, B10711, B10715, B10720, B10725, B10730, B10735, B10740, B10745, B10750, B10755, B10760, B10765, B10770, B10775, B10780, B10785, B10790, B10795, B10800, B10805, B10810, B10815, B10820, B10825, B10830, B10835, B10840, B10845, B10850, B10855, B10860, B10865, B10870, B10875, B10880, B10885, B10890, B10895, B10900, B10905, B10910, B10915, B10920, B10925, B10930, B10935, B10940, B10945, B10950, B10955, B10960, B10965, B10970, B10975, B10980, B10985, B10990, B10995, B11000, B11005, B11010, B11015, B11020, B11025, B11030, B11035, B11040, B11045, B11050, B11055, B11060, B11065, B11070;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      10596: goto B10596;
      10611: goto B10611;
      10621: goto B10621;
      10628: goto B10628;
      10635: goto B10635;
      10638: goto B10638;
      10640: goto B10640;
      10648: goto B10648;
      10651: goto B10651;
      10655: goto B10655;
      10659: goto B10659;
      10663: goto B10663;
      10667: goto B10667;
      10671: goto B10671;
      10675: goto B10675;
      10679: goto B10679;
      10683: goto B10683;
      10687: goto B10687;
      10691: goto B10691;
      10695: goto B10695;
      10699: goto B10699;
      10703: goto B10703;
      10707: goto B10707;
      10711: goto B10711;
      10715: goto B10715;
      10720: goto B10720;
      10725: goto B10725;
      10730: goto B10730;
      10735: goto B10735;
      10740: goto B10740;
      10745: goto B10745;
      10750: goto B10750;
      10755: goto B10755;
      10760: goto B10760;
      10765: goto B10765;
      10770: goto B10770;
      10775: goto B10775;
      10780: goto B10780;
      10785: goto B10785;
      10790: goto B10790;
      10795: goto B10795;
      10800: goto B10800;
      10805: goto B10805;
      10810: goto B10810;
      10815: goto B10815;
      10820: goto B10820;
      10825: goto B10825;
      10830: goto B10830;
      10835: goto B10835;
      10840: goto B10840;
      10845: goto B10845;
      10850: goto B10850;
      10855: goto B10855;
      10860: goto B10860;
      10865: goto B10865;
      10870: goto B10870;
      10875: goto B10875;
      10880: goto B10880;
      10885: goto B10885;
      10890: goto B10890;
      10895: goto B10895;
      10900: goto B10900;
      10905: goto B10905;
      10910: goto B10910;
      10915: goto B10915;
      10920: goto B10920;
      10925: goto B10925;
      10930: goto B10930;
      10935: goto B10935;
      10940: goto B10940;
      10945: goto B10945;
      10950: goto B10950;
      10955: goto B10955;
      10960: goto B10960;
      10965: goto B10965;
      10970: goto B10970;
      10975: goto B10975;
      10980: goto B10980;
      10985: goto B10985;
      10990: goto B10990;
      10995: goto B10995;
      11000: goto B11000;
      11005: goto B11005;
      11010: goto B11010;
      11015: goto B11015;
      11020: goto B11020;
      11025: goto B11025;
      11030: goto B11030;
      11035: goto B11035;
      11040: goto B11040;
      11045: goto B11045;
      11050: goto B11050;
      11055: goto B11055;
      11060: goto B11060;
      11065: goto B11065;
      11070: goto B11070;
    else D.Trap('invalid continuation') end;
  B10596:
    D.Reserve(3);
    v1 := D.Pool()+844;
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+836;
    D.ResultWord(2307);
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 10611;
    D.Enter(57,D.Frame^);
    Exit;
  B10611:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 2307);
    if v3=0 then begin D.Step(10635); goto B10635 end else begin D.Step(10621); goto B10621 end;
  B10621:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 10628;
    D.Enter(58,D.Frame^);
    Exit;
  B10628:
    D.Words[D.Global(3)] := 590593;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B10635:
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(10638); goto B10638 end;
  B10638:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(10640); goto B10640 end;
  B10640:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=255));
    D.ResultWord(v1);
    if v2=0 then begin PC := 11852; Exit end else begin D.Step(10648); goto B10648 end;
  B10648:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B10651:
    D.ResultWord(0);
    begin PC := 11856; Exit end;
  B10655:
    D.ResultWord(1);
    begin PC := 11856; Exit end;
  B10659:
    D.ResultWord(2);
    begin PC := 11856; Exit end;
  B10663:
    D.ResultWord(3);
    begin PC := 11856; Exit end;
  B10667:
    D.ResultWord(4);
    begin PC := 11856; Exit end;
  B10671:
    D.ResultWord(5);
    begin PC := 11856; Exit end;
  B10675:
    D.ResultWord(6);
    begin PC := 11856; Exit end;
  B10679:
    D.ResultWord(7);
    begin PC := 11856; Exit end;
  B10683:
    D.ResultWord(8);
    begin PC := 11856; Exit end;
  B10687:
    D.ResultWord(9);
    begin PC := 11856; Exit end;
  B10691:
    D.ResultWord(10);
    begin PC := 11856; Exit end;
  B10695:
    D.ResultWord(11);
    begin PC := 11856; Exit end;
  B10699:
    D.ResultWord(12);
    begin PC := 11856; Exit end;
  B10703:
    D.ResultWord(13);
    begin PC := 11856; Exit end;
  B10707:
    D.ResultWord(14);
    begin PC := 11856; Exit end;
  B10711:
    D.ResultWord(15);
    begin PC := 11856; Exit end;
  B10715:
    D.ResultWord(16);
    begin PC := 11856; Exit end;
  B10720:
    D.ResultWord(17);
    begin PC := 11856; Exit end;
  B10725:
    D.ResultWord(18);
    begin PC := 11856; Exit end;
  B10730:
    D.ResultWord(19);
    begin PC := 11856; Exit end;
  B10735:
    D.ResultWord(20);
    begin PC := 11856; Exit end;
  B10740:
    D.ResultWord(21);
    begin PC := 11856; Exit end;
  B10745:
    D.ResultWord(22);
    begin PC := 11856; Exit end;
  B10750:
    D.ResultWord(23);
    begin PC := 11856; Exit end;
  B10755:
    D.ResultWord(24);
    begin PC := 11856; Exit end;
  B10760:
    D.ResultWord(25);
    begin PC := 11856; Exit end;
  B10765:
    D.ResultWord(26);
    begin PC := 11856; Exit end;
  B10770:
    D.ResultWord(27);
    begin PC := 11856; Exit end;
  B10775:
    D.ResultWord(28);
    begin PC := 11856; Exit end;
  B10780:
    D.ResultWord(29);
    begin PC := 11856; Exit end;
  B10785:
    D.ResultWord(30);
    begin PC := 11856; Exit end;
  B10790:
    D.ResultWord(31);
    begin PC := 11856; Exit end;
  B10795:
    D.ResultWord(32);
    begin PC := 11856; Exit end;
  B10800:
    D.ResultWord(33);
    begin PC := 11856; Exit end;
  B10805:
    D.ResultWord(34);
    begin PC := 11856; Exit end;
  B10810:
    D.ResultWord(35);
    begin PC := 11856; Exit end;
  B10815:
    D.ResultWord(36);
    begin PC := 11856; Exit end;
  B10820:
    D.ResultWord(37);
    begin PC := 11856; Exit end;
  B10825:
    D.ResultWord(38);
    begin PC := 11856; Exit end;
  B10830:
    D.ResultWord(39);
    begin PC := 11856; Exit end;
  B10835:
    D.ResultWord(40);
    begin PC := 11856; Exit end;
  B10840:
    D.ResultWord(41);
    begin PC := 11856; Exit end;
  B10845:
    D.ResultWord(42);
    begin PC := 11856; Exit end;
  B10850:
    D.ResultWord(43);
    begin PC := 11856; Exit end;
  B10855:
    D.ResultWord(44);
    begin PC := 11856; Exit end;
  B10860:
    D.ResultWord(45);
    begin PC := 11856; Exit end;
  B10865:
    D.ResultWord(46);
    begin PC := 11856; Exit end;
  B10870:
    D.ResultWord(47);
    begin PC := 11856; Exit end;
  B10875:
    D.ResultWord(48);
    begin PC := 11856; Exit end;
  B10880:
    D.ResultWord(49);
    begin PC := 11856; Exit end;
  B10885:
    D.ResultWord(50);
    begin PC := 11856; Exit end;
  B10890:
    D.ResultWord(51);
    begin PC := 11856; Exit end;
  B10895:
    D.ResultWord(52);
    begin PC := 11856; Exit end;
  B10900:
    D.ResultWord(53);
    begin PC := 11856; Exit end;
  B10905:
    D.ResultWord(54);
    begin PC := 11856; Exit end;
  B10910:
    D.ResultWord(55);
    begin PC := 11856; Exit end;
  B10915:
    D.ResultWord(56);
    begin PC := 11856; Exit end;
  B10920:
    D.ResultWord(57);
    begin PC := 11856; Exit end;
  B10925:
    D.ResultWord(58);
    begin PC := 11856; Exit end;
  B10930:
    D.ResultWord(59);
    begin PC := 11856; Exit end;
  B10935:
    D.ResultWord(60);
    begin PC := 11856; Exit end;
  B10940:
    D.ResultWord(61);
    begin PC := 11856; Exit end;
  B10945:
    D.ResultWord(62);
    begin PC := 11856; Exit end;
  B10950:
    D.ResultWord(63);
    begin PC := 11856; Exit end;
  B10955:
    D.ResultWord(64);
    begin PC := 11856; Exit end;
  B10960:
    D.ResultWord(65);
    begin PC := 11856; Exit end;
  B10965:
    D.ResultWord(66);
    begin PC := 11856; Exit end;
  B10970:
    D.ResultWord(67);
    begin PC := 11856; Exit end;
  B10975:
    D.ResultWord(68);
    begin PC := 11856; Exit end;
  B10980:
    D.ResultWord(69);
    begin PC := 11856; Exit end;
  B10985:
    D.ResultWord(70);
    begin PC := 11856; Exit end;
  B10990:
    D.ResultWord(71);
    begin PC := 11856; Exit end;
  B10995:
    D.ResultWord(72);
    begin PC := 11856; Exit end;
  B11000:
    D.ResultWord(73);
    begin PC := 11856; Exit end;
  B11005:
    D.ResultWord(74);
    begin PC := 11856; Exit end;
  B11010:
    D.ResultWord(75);
    begin PC := 11856; Exit end;
  B11015:
    D.ResultWord(76);
    begin PC := 11856; Exit end;
  B11020:
    D.ResultWord(77);
    begin PC := 11856; Exit end;
  B11025:
    D.ResultWord(78);
    begin PC := 11856; Exit end;
  B11030:
    D.ResultWord(79);
    begin PC := 11856; Exit end;
  B11035:
    D.ResultWord(80);
    begin PC := 11856; Exit end;
  B11040:
    D.ResultWord(81);
    begin PC := 11856; Exit end;
  B11045:
    D.ResultWord(82);
    begin PC := 11856; Exit end;
  B11050:
    D.ResultWord(83);
    begin PC := 11856; Exit end;
  B11055:
    D.ResultWord(84);
    begin PC := 11856; Exit end;
  B11060:
    D.ResultWord(85);
    begin PC := 11856; Exit end;
  B11065:
    D.ResultWord(86);
    begin PC := 11856; Exit end;
  B11070:
    D.ResultWord(87);
    begin PC := 11856; Exit end;
  end;
  procedure Routine104_1;
  label B11075, B11080, B11085, B11090, B11095, B11100, B11105, B11110, B11115, B11120, B11125, B11130, B11135, B11140, B11145, B11150, B11155, B11160, B11165, B11170, B11175, B11180, B11185, B11190, B11195, B11200, B11205, B11210, B11215, B11220, B11225, B11230, B11235, B11240, B11245, B11250, B11255, B11260, B11265, B11270, B11275, B11280, B11285, B11290, B11295, B11300, B11305, B11310, B11315, B11320, B11325, B11330, B11335, B11340, B11345, B11350, B11355, B11360, B11365, B11370, B11375, B11380, B11385, B11390, B11395, B11400, B11405, B11410, B11415, B11420, B11425, B11430, B11435, B11440, B11445, B11450, B11455, B11460, B11465, B11470, B11475, B11480, B11485, B11490, B11495, B11500, B11505, B11510, B11515, B11520, B11525, B11530, B11535, B11540, B11545, B11550;
  begin
    case PC of
      11075: goto B11075;
      11080: goto B11080;
      11085: goto B11085;
      11090: goto B11090;
      11095: goto B11095;
      11100: goto B11100;
      11105: goto B11105;
      11110: goto B11110;
      11115: goto B11115;
      11120: goto B11120;
      11125: goto B11125;
      11130: goto B11130;
      11135: goto B11135;
      11140: goto B11140;
      11145: goto B11145;
      11150: goto B11150;
      11155: goto B11155;
      11160: goto B11160;
      11165: goto B11165;
      11170: goto B11170;
      11175: goto B11175;
      11180: goto B11180;
      11185: goto B11185;
      11190: goto B11190;
      11195: goto B11195;
      11200: goto B11200;
      11205: goto B11205;
      11210: goto B11210;
      11215: goto B11215;
      11220: goto B11220;
      11225: goto B11225;
      11230: goto B11230;
      11235: goto B11235;
      11240: goto B11240;
      11245: goto B11245;
      11250: goto B11250;
      11255: goto B11255;
      11260: goto B11260;
      11265: goto B11265;
      11270: goto B11270;
      11275: goto B11275;
      11280: goto B11280;
      11285: goto B11285;
      11290: goto B11290;
      11295: goto B11295;
      11300: goto B11300;
      11305: goto B11305;
      11310: goto B11310;
      11315: goto B11315;
      11320: goto B11320;
      11325: goto B11325;
      11330: goto B11330;
      11335: goto B11335;
      11340: goto B11340;
      11345: goto B11345;
      11350: goto B11350;
      11355: goto B11355;
      11360: goto B11360;
      11365: goto B11365;
      11370: goto B11370;
      11375: goto B11375;
      11380: goto B11380;
      11385: goto B11385;
      11390: goto B11390;
      11395: goto B11395;
      11400: goto B11400;
      11405: goto B11405;
      11410: goto B11410;
      11415: goto B11415;
      11420: goto B11420;
      11425: goto B11425;
      11430: goto B11430;
      11435: goto B11435;
      11440: goto B11440;
      11445: goto B11445;
      11450: goto B11450;
      11455: goto B11455;
      11460: goto B11460;
      11465: goto B11465;
      11470: goto B11470;
      11475: goto B11475;
      11480: goto B11480;
      11485: goto B11485;
      11490: goto B11490;
      11495: goto B11495;
      11500: goto B11500;
      11505: goto B11505;
      11510: goto B11510;
      11515: goto B11515;
      11520: goto B11520;
      11525: goto B11525;
      11530: goto B11530;
      11535: goto B11535;
      11540: goto B11540;
      11545: goto B11545;
      11550: goto B11550;
    else D.Trap('invalid continuation') end;
  B11075:
    D.ResultWord(88);
    begin PC := 11856; Exit end;
  B11080:
    D.ResultWord(89);
    begin PC := 11856; Exit end;
  B11085:
    D.ResultWord(90);
    begin PC := 11856; Exit end;
  B11090:
    D.ResultWord(91);
    begin PC := 11856; Exit end;
  B11095:
    D.ResultWord(92);
    begin PC := 11856; Exit end;
  B11100:
    D.ResultWord(93);
    begin PC := 11856; Exit end;
  B11105:
    D.ResultWord(94);
    begin PC := 11856; Exit end;
  B11110:
    D.ResultWord(95);
    begin PC := 11856; Exit end;
  B11115:
    D.ResultWord(96);
    begin PC := 11856; Exit end;
  B11120:
    D.ResultWord(97);
    begin PC := 11856; Exit end;
  B11125:
    D.ResultWord(98);
    begin PC := 11856; Exit end;
  B11130:
    D.ResultWord(99);
    begin PC := 11856; Exit end;
  B11135:
    D.ResultWord(100);
    begin PC := 11856; Exit end;
  B11140:
    D.ResultWord(101);
    begin PC := 11856; Exit end;
  B11145:
    D.ResultWord(102);
    begin PC := 11856; Exit end;
  B11150:
    D.ResultWord(103);
    begin PC := 11856; Exit end;
  B11155:
    D.ResultWord(104);
    begin PC := 11856; Exit end;
  B11160:
    D.ResultWord(105);
    begin PC := 11856; Exit end;
  B11165:
    D.ResultWord(106);
    begin PC := 11856; Exit end;
  B11170:
    D.ResultWord(107);
    begin PC := 11856; Exit end;
  B11175:
    D.ResultWord(108);
    begin PC := 11856; Exit end;
  B11180:
    D.ResultWord(109);
    begin PC := 11856; Exit end;
  B11185:
    D.ResultWord(110);
    begin PC := 11856; Exit end;
  B11190:
    D.ResultWord(111);
    begin PC := 11856; Exit end;
  B11195:
    D.ResultWord(112);
    begin PC := 11856; Exit end;
  B11200:
    D.ResultWord(113);
    begin PC := 11856; Exit end;
  B11205:
    D.ResultWord(114);
    begin PC := 11856; Exit end;
  B11210:
    D.ResultWord(115);
    begin PC := 11856; Exit end;
  B11215:
    D.ResultWord(116);
    begin PC := 11856; Exit end;
  B11220:
    D.ResultWord(117);
    begin PC := 11856; Exit end;
  B11225:
    D.ResultWord(118);
    begin PC := 11856; Exit end;
  B11230:
    D.ResultWord(119);
    begin PC := 11856; Exit end;
  B11235:
    D.ResultWord(120);
    begin PC := 11856; Exit end;
  B11240:
    D.ResultWord(121);
    begin PC := 11856; Exit end;
  B11245:
    D.ResultWord(122);
    begin PC := 11856; Exit end;
  B11250:
    D.ResultWord(123);
    begin PC := 11856; Exit end;
  B11255:
    D.ResultWord(124);
    begin PC := 11856; Exit end;
  B11260:
    D.ResultWord(125);
    begin PC := 11856; Exit end;
  B11265:
    D.ResultWord(126);
    begin PC := 11856; Exit end;
  B11270:
    D.ResultWord(127);
    begin PC := 11856; Exit end;
  B11275:
    D.ResultWord(128);
    begin PC := 11856; Exit end;
  B11280:
    D.ResultWord(129);
    begin PC := 11856; Exit end;
  B11285:
    D.ResultWord(130);
    begin PC := 11856; Exit end;
  B11290:
    D.ResultWord(131);
    begin PC := 11856; Exit end;
  B11295:
    D.ResultWord(132);
    begin PC := 11856; Exit end;
  B11300:
    D.ResultWord(133);
    begin PC := 11856; Exit end;
  B11305:
    D.ResultWord(134);
    begin PC := 11856; Exit end;
  B11310:
    D.ResultWord(135);
    begin PC := 11856; Exit end;
  B11315:
    D.ResultWord(136);
    begin PC := 11856; Exit end;
  B11320:
    D.ResultWord(137);
    begin PC := 11856; Exit end;
  B11325:
    D.ResultWord(138);
    begin PC := 11856; Exit end;
  B11330:
    D.ResultWord(139);
    begin PC := 11856; Exit end;
  B11335:
    D.ResultWord(140);
    begin PC := 11856; Exit end;
  B11340:
    D.ResultWord(141);
    begin PC := 11856; Exit end;
  B11345:
    D.ResultWord(142);
    begin PC := 11856; Exit end;
  B11350:
    D.ResultWord(143);
    begin PC := 11856; Exit end;
  B11355:
    D.ResultWord(144);
    begin PC := 11856; Exit end;
  B11360:
    D.ResultWord(145);
    begin PC := 11856; Exit end;
  B11365:
    D.ResultWord(146);
    begin PC := 11856; Exit end;
  B11370:
    D.ResultWord(147);
    begin PC := 11856; Exit end;
  B11375:
    D.ResultWord(148);
    begin PC := 11856; Exit end;
  B11380:
    D.ResultWord(149);
    begin PC := 11856; Exit end;
  B11385:
    D.ResultWord(150);
    begin PC := 11856; Exit end;
  B11390:
    D.ResultWord(151);
    begin PC := 11856; Exit end;
  B11395:
    D.ResultWord(152);
    begin PC := 11856; Exit end;
  B11400:
    D.ResultWord(153);
    begin PC := 11856; Exit end;
  B11405:
    D.ResultWord(154);
    begin PC := 11856; Exit end;
  B11410:
    D.ResultWord(155);
    begin PC := 11856; Exit end;
  B11415:
    D.ResultWord(156);
    begin PC := 11856; Exit end;
  B11420:
    D.ResultWord(157);
    begin PC := 11856; Exit end;
  B11425:
    D.ResultWord(158);
    begin PC := 11856; Exit end;
  B11430:
    D.ResultWord(159);
    begin PC := 11856; Exit end;
  B11435:
    D.ResultWord(160);
    begin PC := 11856; Exit end;
  B11440:
    D.ResultWord(161);
    begin PC := 11856; Exit end;
  B11445:
    D.ResultWord(162);
    begin PC := 11856; Exit end;
  B11450:
    D.ResultWord(163);
    begin PC := 11856; Exit end;
  B11455:
    D.ResultWord(164);
    begin PC := 11856; Exit end;
  B11460:
    D.ResultWord(165);
    begin PC := 11856; Exit end;
  B11465:
    D.ResultWord(166);
    begin PC := 11856; Exit end;
  B11470:
    D.ResultWord(167);
    begin PC := 11856; Exit end;
  B11475:
    D.ResultWord(168);
    begin PC := 11856; Exit end;
  B11480:
    D.ResultWord(169);
    begin PC := 11856; Exit end;
  B11485:
    D.ResultWord(170);
    begin PC := 11856; Exit end;
  B11490:
    D.ResultWord(171);
    begin PC := 11856; Exit end;
  B11495:
    D.ResultWord(172);
    begin PC := 11856; Exit end;
  B11500:
    D.ResultWord(173);
    begin PC := 11856; Exit end;
  B11505:
    D.ResultWord(174);
    begin PC := 11856; Exit end;
  B11510:
    D.ResultWord(175);
    begin PC := 11856; Exit end;
  B11515:
    D.ResultWord(176);
    begin PC := 11856; Exit end;
  B11520:
    D.ResultWord(177);
    begin PC := 11856; Exit end;
  B11525:
    D.ResultWord(178);
    begin PC := 11856; Exit end;
  B11530:
    D.ResultWord(179);
    begin PC := 11856; Exit end;
  B11535:
    D.ResultWord(180);
    begin PC := 11856; Exit end;
  B11540:
    D.ResultWord(181);
    begin PC := 11856; Exit end;
  B11545:
    D.ResultWord(182);
    begin PC := 11856; Exit end;
  B11550:
    D.ResultWord(183);
    begin PC := 11552; Exit end;
  end;
  procedure Routine104_2;
  label B11552, B11555, B11560, B11565, B11570, B11575, B11580, B11585, B11590, B11595, B11600, B11604, B11608, B11612, B11616, B11620, B11624, B11628, B11632, B11636, B11640, B11644, B11648, B11652, B11656, B11660, B11664, B11668, B11672, B11676, B11680, B11684, B11688, B11692, B11696, B11700, B11704, B11708, B11712, B11716, B11720, B11724, B11728, B11732, B11736, B11740, B11744, B11748, B11752, B11756, B11760, B11764, B11768, B11772, B11776, B11780, B11784, B11788, B11792, B11796, B11800, B11804, B11808, B11812, B11816, B11820, B11824, B11828, B11832, B11836, B11840, B11844, B11848, B11852, B11856, B11860, B11867, B11871, B11883, B11892;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      11552: goto B11552;
      11555: goto B11555;
      11560: goto B11560;
      11565: goto B11565;
      11570: goto B11570;
      11575: goto B11575;
      11580: goto B11580;
      11585: goto B11585;
      11590: goto B11590;
      11595: goto B11595;
      11600: goto B11600;
      11604: goto B11604;
      11608: goto B11608;
      11612: goto B11612;
      11616: goto B11616;
      11620: goto B11620;
      11624: goto B11624;
      11628: goto B11628;
      11632: goto B11632;
      11636: goto B11636;
      11640: goto B11640;
      11644: goto B11644;
      11648: goto B11648;
      11652: goto B11652;
      11656: goto B11656;
      11660: goto B11660;
      11664: goto B11664;
      11668: goto B11668;
      11672: goto B11672;
      11676: goto B11676;
      11680: goto B11680;
      11684: goto B11684;
      11688: goto B11688;
      11692: goto B11692;
      11696: goto B11696;
      11700: goto B11700;
      11704: goto B11704;
      11708: goto B11708;
      11712: goto B11712;
      11716: goto B11716;
      11720: goto B11720;
      11724: goto B11724;
      11728: goto B11728;
      11732: goto B11732;
      11736: goto B11736;
      11740: goto B11740;
      11744: goto B11744;
      11748: goto B11748;
      11752: goto B11752;
      11756: goto B11756;
      11760: goto B11760;
      11764: goto B11764;
      11768: goto B11768;
      11772: goto B11772;
      11776: goto B11776;
      11780: goto B11780;
      11784: goto B11784;
      11788: goto B11788;
      11792: goto B11792;
      11796: goto B11796;
      11800: goto B11800;
      11804: goto B11804;
      11808: goto B11808;
      11812: goto B11812;
      11816: goto B11816;
      11820: goto B11820;
      11824: goto B11824;
      11828: goto B11828;
      11832: goto B11832;
      11836: goto B11836;
      11840: goto B11840;
      11844: goto B11844;
      11848: goto B11848;
      11852: goto B11852;
      11856: goto B11856;
      11860: goto B11860;
      11867: goto B11867;
      11871: goto B11871;
      11883: goto B11883;
      11892: goto B11892;
    else D.Trap('invalid continuation') end;
  B11552:
    begin D.Step(11856); goto B11856 end;
  B11555:
    D.ResultWord(184);
    begin D.Step(11856); goto B11856 end;
  B11560:
    D.ResultWord(185);
    begin D.Step(11856); goto B11856 end;
  B11565:
    D.ResultWord(186);
    begin D.Step(11856); goto B11856 end;
  B11570:
    D.ResultWord(187);
    begin D.Step(11856); goto B11856 end;
  B11575:
    D.ResultWord(188);
    begin D.Step(11856); goto B11856 end;
  B11580:
    D.ResultWord(189);
    begin D.Step(11856); goto B11856 end;
  B11585:
    D.ResultWord(190);
    begin D.Step(11856); goto B11856 end;
  B11590:
    D.ResultWord(191);
    begin D.Step(11856); goto B11856 end;
  B11595:
    D.ResultWord(192);
    begin D.Step(11856); goto B11856 end;
  B11600:
    D.ResultWord(193);
    begin D.Step(11856); goto B11856 end;
  B11604:
    D.ResultWord(194);
    begin D.Step(11856); goto B11856 end;
  B11608:
    D.ResultWord(195);
    begin D.Step(11856); goto B11856 end;
  B11612:
    D.ResultWord(196);
    begin D.Step(11856); goto B11856 end;
  B11616:
    D.ResultWord(197);
    begin D.Step(11856); goto B11856 end;
  B11620:
    D.ResultWord(198);
    begin D.Step(11856); goto B11856 end;
  B11624:
    D.ResultWord(199);
    begin D.Step(11856); goto B11856 end;
  B11628:
    D.ResultWord(200);
    begin D.Step(11856); goto B11856 end;
  B11632:
    D.ResultWord(201);
    begin D.Step(11856); goto B11856 end;
  B11636:
    D.ResultWord(202);
    begin D.Step(11856); goto B11856 end;
  B11640:
    D.ResultWord(203);
    begin D.Step(11856); goto B11856 end;
  B11644:
    D.ResultWord(204);
    begin D.Step(11856); goto B11856 end;
  B11648:
    D.ResultWord(205);
    begin D.Step(11856); goto B11856 end;
  B11652:
    D.ResultWord(206);
    begin D.Step(11856); goto B11856 end;
  B11656:
    D.ResultWord(207);
    begin D.Step(11856); goto B11856 end;
  B11660:
    D.ResultWord(208);
    begin D.Step(11856); goto B11856 end;
  B11664:
    D.ResultWord(209);
    begin D.Step(11856); goto B11856 end;
  B11668:
    D.ResultWord(210);
    begin D.Step(11856); goto B11856 end;
  B11672:
    D.ResultWord(211);
    begin D.Step(11856); goto B11856 end;
  B11676:
    D.ResultWord(212);
    begin D.Step(11856); goto B11856 end;
  B11680:
    D.ResultWord(213);
    begin D.Step(11856); goto B11856 end;
  B11684:
    D.ResultWord(214);
    begin D.Step(11856); goto B11856 end;
  B11688:
    D.ResultWord(215);
    begin D.Step(11856); goto B11856 end;
  B11692:
    D.ResultWord(216);
    begin D.Step(11856); goto B11856 end;
  B11696:
    D.ResultWord(217);
    begin D.Step(11856); goto B11856 end;
  B11700:
    D.ResultWord(218);
    begin D.Step(11856); goto B11856 end;
  B11704:
    D.ResultWord(219);
    begin D.Step(11856); goto B11856 end;
  B11708:
    D.ResultWord(220);
    begin D.Step(11856); goto B11856 end;
  B11712:
    D.ResultWord(221);
    begin D.Step(11856); goto B11856 end;
  B11716:
    D.ResultWord(222);
    begin D.Step(11856); goto B11856 end;
  B11720:
    D.ResultWord(223);
    begin D.Step(11856); goto B11856 end;
  B11724:
    D.ResultWord(224);
    begin D.Step(11856); goto B11856 end;
  B11728:
    D.ResultWord(225);
    begin D.Step(11856); goto B11856 end;
  B11732:
    D.ResultWord(226);
    begin D.Step(11856); goto B11856 end;
  B11736:
    D.ResultWord(227);
    begin D.Step(11856); goto B11856 end;
  B11740:
    D.ResultWord(228);
    begin D.Step(11856); goto B11856 end;
  B11744:
    D.ResultWord(229);
    begin D.Step(11856); goto B11856 end;
  B11748:
    D.ResultWord(230);
    begin D.Step(11856); goto B11856 end;
  B11752:
    D.ResultWord(231);
    begin D.Step(11856); goto B11856 end;
  B11756:
    D.ResultWord(232);
    begin D.Step(11856); goto B11856 end;
  B11760:
    D.ResultWord(233);
    begin D.Step(11856); goto B11856 end;
  B11764:
    D.ResultWord(234);
    begin D.Step(11856); goto B11856 end;
  B11768:
    D.ResultWord(235);
    begin D.Step(11856); goto B11856 end;
  B11772:
    D.ResultWord(236);
    begin D.Step(11856); goto B11856 end;
  B11776:
    D.ResultWord(237);
    begin D.Step(11856); goto B11856 end;
  B11780:
    D.ResultWord(238);
    begin D.Step(11856); goto B11856 end;
  B11784:
    D.ResultWord(239);
    begin D.Step(11856); goto B11856 end;
  B11788:
    D.ResultWord(240);
    begin D.Step(11856); goto B11856 end;
  B11792:
    D.ResultWord(241);
    begin D.Step(11856); goto B11856 end;
  B11796:
    D.ResultWord(242);
    begin D.Step(11856); goto B11856 end;
  B11800:
    D.ResultWord(243);
    begin D.Step(11856); goto B11856 end;
  B11804:
    D.ResultWord(244);
    begin D.Step(11856); goto B11856 end;
  B11808:
    D.ResultWord(245);
    begin D.Step(11856); goto B11856 end;
  B11812:
    D.ResultWord(246);
    begin D.Step(11856); goto B11856 end;
  B11816:
    D.ResultWord(247);
    begin D.Step(11856); goto B11856 end;
  B11820:
    D.ResultWord(248);
    begin D.Step(11856); goto B11856 end;
  B11824:
    D.ResultWord(249);
    begin D.Step(11856); goto B11856 end;
  B11828:
    D.ResultWord(250);
    begin D.Step(11856); goto B11856 end;
  B11832:
    D.ResultWord(251);
    begin D.Step(11856); goto B11856 end;
  B11836:
    D.ResultWord(252);
    begin D.Step(11856); goto B11856 end;
  B11840:
    D.ResultWord(253);
    begin D.Step(11856); goto B11856 end;
  B11844:
    D.ResultWord(254);
    begin D.Step(11856); goto B11856 end;
  B11848:
    D.ResultWord(255);
    begin D.Step(11856); goto B11856 end;
  B11852:
    v1 := D.Argument();
    D.ResultWord(256);
    begin D.Step(11856); goto B11856 end;
  B11856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(11871); goto B11871 end else begin D.Step(11860); goto B11860 end;
  B11860:
    v1 := D.Pool()+839;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 11867;
    D.Enter(58,D.Frame^);
    Exit;
  B11867:
    D.Words[D.Global(3)] := 186;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B11871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := CPUWord(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2 > 256);
    if v3=0 then begin PC := 10640; Exit end else begin D.Step(11883); goto B11883 end;
  B11883:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin PC := 10638; Exit end else begin D.Step(11892); goto B11892 end;
  B11892:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine105;
  label B11893;
  var v1: LongInt;
  begin
    case PC of
      11893: goto B11893;
    else D.Trap('invalid continuation') end;
  B11893:
    v1 := D.Global(0)+203;
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine106;
  label B11897, B11908, B11918, B11925, B11932, B11954, B11959, B11962, B11971, B11977, B11981, B11987, B11995;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      11897: goto B11897;
      11908: goto B11908;
      11918: goto B11918;
      11925: goto B11925;
      11932: goto B11932;
      11954: goto B11954;
      11959: goto B11959;
      11962: goto B11962;
      11971: goto B11971;
      11977: goto B11977;
      11981: goto B11981;
      11987: goto B11987;
      11995: goto B11995;
    else D.Trap('invalid continuation') end;
  B11897:
    D.Reserve(6);
    v1 := D.Pool()+1100;
    D.ResultWord(2308);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 11908;
    D.Enter(57,D.Frame^);
    Exit;
  B11908:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 2308);
    if v3=0 then begin D.Step(11932); goto B11932 end else begin D.Step(11918); goto B11918 end;
  B11918:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 11925;
    D.Enter(58,D.Frame^);
    Exit;
  B11925:
    D.Words[D.Global(3)] := 590593;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B11932:
    v1 := D.Global(0)+0;
    v2 := CPUWord(Int64(v1) - (1));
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
    begin D.Step(11954); goto B11954 end;
  B11954:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Global(203)] := 0;
    begin D.Step(11959); goto B11959 end;
  B11959:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    PC := 11962;
    D.IndirectCall();
    Exit;
  B11962:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(203)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(11981); goto B11981 end else begin D.Step(11971); goto B11971 end;
  B11971:
    v1 := D.Pool()+1101;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 11977;
    D.Enter(58,D.Frame^);
    Exit;
  B11977:
    D.Words[D.Global(3)] := 206;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B11981:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 255);
    if v2=0 then begin D.Step(11959); if D.Mask^ and 2<>0 then Exit; goto B11959 end else begin D.Step(11987); goto B11987 end;
  B11987:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(11954); if D.Mask^ and 2<>0 then Exit; goto B11954 end else begin D.Step(11995); goto B11995 end;
  B11995:
    v1 := D.Global(0)+0;
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B12004, B12011, B12016, B12018, B12027, B12043, B12048, B12059, B12064, B12070, B12078, B12082, B12084, B12090, B12095, B12097, B12101, B12104, B12108, B12111, B12116, B12119, B12121, B12126, B12130, B12135, B12139, B12141, B12146, B12148, B12150, B12152, B12156, B12158, B12160, B12163, B12167, B12169, B12171, B12174, B12179, B12181, B12183, B12187, B12192, B12194, B12199, B12202, B12204, B12209, B12213, B12216, B12218, B12223, B12229, B12234, B12237, B12242, B12244, B12248, B12253, B12256, B12258, B12263, B12269, B12274, B12277, B12282, B12284, B12288, B12293, B12299, B12304, B12310, B12315, B12322, B12327, B12331, B12335, B12343, B12348, B12354, B12359, B12365, B12370, B12406, B12411, B12417, B12422, B12428, B12432, B12442, B12447, B12454, B12458, B12471;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      12004: goto B12004;
      12011: goto B12011;
      12016: goto B12016;
      12018: goto B12018;
      12027: goto B12027;
      12043: goto B12043;
      12048: goto B12048;
      12059: goto B12059;
      12064: goto B12064;
      12070: goto B12070;
      12078: goto B12078;
      12082: goto B12082;
      12084: goto B12084;
      12090: goto B12090;
      12095: goto B12095;
      12097: goto B12097;
      12101: goto B12101;
      12104: goto B12104;
      12108: goto B12108;
      12111: goto B12111;
      12116: goto B12116;
      12119: goto B12119;
      12121: goto B12121;
      12126: goto B12126;
      12130: goto B12130;
      12135: goto B12135;
      12139: goto B12139;
      12141: goto B12141;
      12146: goto B12146;
      12148: goto B12148;
      12150: goto B12150;
      12152: goto B12152;
      12156: goto B12156;
      12158: goto B12158;
      12160: goto B12160;
      12163: goto B12163;
      12167: goto B12167;
      12169: goto B12169;
      12171: goto B12171;
      12174: goto B12174;
      12179: goto B12179;
      12181: goto B12181;
      12183: goto B12183;
      12187: goto B12187;
      12192: goto B12192;
      12194: goto B12194;
      12199: goto B12199;
      12202: goto B12202;
      12204: goto B12204;
      12209: goto B12209;
      12213: goto B12213;
      12216: goto B12216;
      12218: goto B12218;
      12223: goto B12223;
      12229: goto B12229;
      12234: goto B12234;
      12237: goto B12237;
      12242: goto B12242;
      12244: goto B12244;
      12248: goto B12248;
      12253: goto B12253;
      12256: goto B12256;
      12258: goto B12258;
      12263: goto B12263;
      12269: goto B12269;
      12274: goto B12274;
      12277: goto B12277;
      12282: goto B12282;
      12284: goto B12284;
      12288: goto B12288;
      12293: goto B12293;
      12299: goto B12299;
      12304: goto B12304;
      12310: goto B12310;
      12315: goto B12315;
      12322: goto B12322;
      12327: goto B12327;
      12331: goto B12331;
      12335: goto B12335;
      12343: goto B12343;
      12348: goto B12348;
      12354: goto B12354;
      12359: goto B12359;
      12365: goto B12365;
      12370: goto B12370;
      12406: goto B12406;
      12411: goto B12411;
      12417: goto B12417;
      12422: goto B12422;
      12428: goto B12428;
      12432: goto B12432;
      12442: goto B12442;
      12447: goto B12447;
      12454: goto B12454;
      12458: goto B12458;
      12471: goto B12471;
    else D.Trap('invalid continuation') end;
  B12004:
    v1 := Ord(6 <> 6);
    if v1=0 then begin D.Step(12018); goto B12018 end else begin D.Step(12011); goto B12011 end;
  B12011:
    D.Words[D.Global(3)] := 47824;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12016:
    begin D.Step(12011); if D.Mask^ and 2<>0 then Exit; goto B12011 end;
  B12018:
    v1 := D.Mask^;
    D.Words[D.Global(7)] := v1;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 12027;
    D.TransferProcess();
    Exit;
  B12027:
    v1 := D.Words[D.Check(Int64(0)+0)];
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Check(Int64(0)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := CPUWord(Int64(v3) - (1));
    D.Words[D.Global(9)] := v4;
    v5 := D.Words[D.Global(7)];
    D.Mask^ := v5;
    v6 := D.ProcessBase^;
    v7 := D.Words[D.Global(8)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(12048); goto B12048 end else begin D.Step(12043); goto B12043 end;
  B12043:
    D.Words[D.Global(3)] := 47825;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12048:
    D.Reserve(252);
    v1 := D.Reserve(0);
    v2 := D.Words[D.Global(9)];
    v3 := CPUWord(Int64(v2) + (252));
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(12064); goto B12064 end else begin D.Step(12059); goto B12059 end;
  B12059:
    D.Words[D.Global(3)] := 47826;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12064:
    D.Words[D.Global(4)] := 1;
    v1 := LongInt(RolDWord(Cardinal(1),4 and 31));
    D.Words[D.Global(4)] := v1;
    begin D.Step(12070); goto B12070 end;
  B12070:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 0;
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(12082); goto B12082 end else begin D.Step(12078); goto B12078 end;
  B12078:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12082:
    v1 := D.Global(0)+2;
    D.ResultWord(v1);
    begin D.Step(12084); goto B12084 end;
  B12084:
    v1 := D.Argument();
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(12095); goto B12095 end else begin D.Step(12090); goto B12090 end;
  B12090:
    D.Words[D.Global(3)] := 257;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12095:
    begin D.Step(12101); goto B12101 end;
  B12097:
    D.Words[D.Global(3)] := 27;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12101:
    begin D.Step(12108); goto B12108 end;
  B12104:
    D.Words[D.Global(3)] := 25;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12108:
    begin D.Step(12116); goto B12116 end;
  B12111:
    D.Words[D.Global(3)] := 282;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12116:
    begin D.Step(12119); goto B12119 end;
  B12119:
    begin D.Step(12126); goto B12126 end;
  B12121:
    D.Words[D.Global(3)] := 538;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12126:
    begin D.Step(12135); goto B12135 end;
  B12130:
    D.Words[D.Global(3)] := 280;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12135:
    begin D.Step(12139); goto B12139 end;
  B12139:
    begin D.Step(12146); goto B12146 end;
  B12141:
    D.Words[D.Global(3)] := 536;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12146:
    begin D.Step(12150); goto B12150 end;
  B12148:
    begin D.Step(12156); goto B12156 end;
  B12150:
    begin D.Step(12148); if D.Mask^ and 2<>0 then Exit; goto B12148 end;
  B12152:
    D.Words[D.Global(3)] := 31;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12156:
    begin D.Step(12160); goto B12160 end;
  B12158:
    begin D.Step(12167); goto B12167 end;
  B12160:
    begin D.Step(12158); if D.Mask^ and 2<>0 then Exit; goto B12158 end;
  B12163:
    D.Words[D.Global(3)] := 29;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12167:
    begin D.Step(12171); goto B12171 end;
  B12169:
    begin D.Step(12179); goto B12179 end;
  B12171:
    begin D.Step(12169); if D.Mask^ and 2<>0 then Exit; goto B12169 end;
  B12174:
    D.Words[D.Global(3)] := 286;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12179:
    begin D.Step(12183); goto B12183 end;
  B12181:
    begin D.Step(12192); goto B12192 end;
  B12183:
    begin D.Step(12181); if D.Mask^ and 2<>0 then Exit; goto B12181 end;
  B12187:
    D.Words[D.Global(3)] := 284;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12192:
    begin D.Step(12199); goto B12199 end;
  B12194:
    D.Words[D.Global(3)] := 2;
    D.ResultWord(30);
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12199:
    begin D.Step(12202); goto B12202 end;
  B12202:
    begin D.Step(12209); goto B12209 end;
  B12204:
    D.Words[D.Global(3)] := 540;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12209:
    begin D.Step(12213); goto B12213 end;
  B12213:
    begin D.Step(12216); goto B12216 end;
  B12216:
    begin D.Step(12223); goto B12223 end;
  B12218:
    D.Words[D.Global(3)] := 446;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12223:
    D.SaveValues();
    v1 := D.Take();
    v2 := Ord(v1 <> 0);
    if v2=0 then begin D.Step(12234); goto B12234 end else begin D.Step(12229); goto B12229 end;
  B12229:
    D.Words[D.Global(3)] := 447;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12234:
    D.ResultWord(1);
    begin D.Step(12244); goto B12244 end;
  B12237:
    D.Words[D.Global(3)] := 702;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12242:
    begin D.Step(12253); goto B12253 end;
  B12244:
    v1 := D.Argument();
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(12253); goto B12253 end else begin D.Step(12248); goto B12248 end;
  B12248:
    D.Words[D.Global(3)] := 958;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12253:
    begin D.Step(12256); goto B12256 end;
  B12256:
    begin D.Step(12263); goto B12263 end;
  B12258:
    D.Words[D.Global(3)] := 447;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12263:
    D.SaveValues();
    v1 := D.Take();
    v2 := Ord(v1 <> 0);
    if v2=0 then begin D.Step(12274); goto B12274 end else begin D.Step(12269); goto B12269 end;
  B12269:
    D.Words[D.Global(3)] := 447;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12274:
    D.ResultWord(0);
    begin D.Step(12284); goto B12284 end;
  B12277:
    D.Words[D.Global(3)] := 703;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12282:
    begin D.Step(12293); goto B12293 end;
  B12284:
    v1 := D.Argument();
    v2 := Ord(v1 <> 0);
    if v2=0 then begin D.Step(12293); goto B12293 end else begin D.Step(12288); goto B12288 end;
  B12288:
    D.Words[D.Global(3)] := 959;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12293:
    v1 := Ord(0=0);
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(12304); goto B12304 end else begin D.Step(12299); goto B12299 end;
  B12299:
    D.Words[D.Global(3)] := 430;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12304:
    v1 := Ord(1=0);
    v2 := Ord(v1 <> 0);
    if v2=0 then begin D.Step(12315); goto B12315 end else begin D.Step(12310); goto B12310 end;
  B12310:
    D.Words[D.Global(3)] := 686;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12315:
    v1 := CPUWord(-(Int64(1)));
    v2 := Ord(v1=0);
    v3 := Ord(v2 <> 0);
    if v3=0 then begin D.Step(12327); goto B12327 end else begin D.Step(12322); goto B12322 end;
  B12322:
    D.Words[D.Global(3)] := 942;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12327:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(12335); goto B12335 end else begin D.Step(12331); goto B12331 end;
  B12331:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12335:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(12348); goto B12348 end else begin D.Step(12343); goto B12343 end;
  B12343:
    D.Words[D.Global(3)] := 513;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12348:
    v1 := Ord(12 <> 12);
    D.ResultWord(12);
    if v1=0 then begin D.Step(12359); goto B12359 end else begin D.Step(12354); goto B12354 end;
  B12354:
    D.Words[D.Global(3)] := 437;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12359:
    v1 := D.Argument();
    v2 := Ord(v1 <> 12);
    if v2=0 then begin D.Step(12370); goto B12370 end else begin D.Step(12365); goto B12365 end;
  B12365:
    D.Words[D.Global(3)] := 433;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12370:
    v1 := CPUWord(Int64(0) + (1));
    v2 := CPUWord(Int64(v1) + (2));
    v3 := CPUWord(Int64(v2) + (3));
    v4 := CPUWord(Int64(v3) + (4));
    v5 := CPUWord(Int64(v4) + (5));
    v6 := CPUWord(Int64(v5) + (6));
    v7 := CPUWord(Int64(v6) + (7));
    v8 := CPUWord(Int64(v7) + (8));
    v9 := CPUWord(Int64(v8) + (9));
    v10 := CPUWord(Int64(v9) + (10));
    v11 := CPUWord(Int64(v10) + (11));
    v12 := CPUWord(Int64(v11) + (12));
    v13 := CPUWord(Int64(v12) + (13));
    v14 := CPUWord(Int64(v13) + (14));
    v15 := CPUWord(Int64(v14) + (15));
    v16 := Ord(v15 <> 120);
    if v16=0 then begin D.Step(12411); goto B12411 end else begin D.Step(12406); goto B12406 end;
  B12406:
    D.Words[D.Global(3)] := 271;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12411:
    v1 := CPUWord(-(Int64(0)));
    v2 := Ord(v1 <> 0);
    if v2=0 then begin D.Step(12422); goto B12422 end else begin D.Step(12417); goto B12417 end;
  B12417:
    D.Words[D.Global(3)] := 527;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12422:
    v1 := Ord(0 <> 0);
    if v1=0 then begin D.Step(12432); goto B12432 end else begin D.Step(12428); goto B12428 end;
  B12428:
    D.Words[D.Global(3)] := 16;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12432:
    v1 := LongInt(RolDWord(Cardinal(15),4 and 31));
    v2 := v1 or (15);
    v3 := Ord(v2 <> 255);
    if v3=0 then begin D.Step(12447); goto B12447 end else begin D.Step(12442); goto B12442 end;
  B12442:
    D.Words[D.Global(3)] := 65296;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12447:
    v1 := Ord(0 <> 0);
    if v1=0 then begin D.Step(12458); goto B12458 end else begin D.Step(12454); goto B12454 end;
  B12454:
    D.Words[D.Global(3)] := 17;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12458:
    v1 := LongInt(RolDWord(Cardinal(255),8 and 31));
    v2 := v1 or (255);
    v3 := Ord(v2 <> 65535);
    if v3=0 then begin PC := 12476; Exit end else begin D.Step(12471); goto B12471 end;
  B12471:
    D.Words[D.Global(3)] := 65297;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  end;
  procedure Routine0_1;
  label B12476, B12485, B12489, B12499, B12504, B12508, B12512, B12520, B12525, B12529, B12541, B12551, B12556, B12567, B12584, B12589, B12606, B12610, B12623, B12627, B12631, B12639, B12644, B12648, B12697, B12706, B12715, B12724, B12733, B12742, B12751, B12753, B12757, B12765, B12769, B12773, B12781, B12786, B12789, B12798, B12803, B12815, B12819, B12827, B12831, B12835, B12843, B12848, B12860, B12874, B12882, B12890, B12898, B12900, B12904, B12910, B12918, B12926, B12934, B12936, B12940, B12948, B12957, B12966, B12975, B12977, B12981, B12993, B13002, B13011, B13020, B13022, B13026, B13035, B13044, B13053, B13062, B13064, B13068, B13072, B13076, B13084, B13089, B13144, B13151, B13158, B13165, B13172, B13179, B13186, B13193, B13200, B13207, B13214, B13221, B13223;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      12476: goto B12476;
      12485: goto B12485;
      12489: goto B12489;
      12499: goto B12499;
      12504: goto B12504;
      12508: goto B12508;
      12512: goto B12512;
      12520: goto B12520;
      12525: goto B12525;
      12529: goto B12529;
      12541: goto B12541;
      12551: goto B12551;
      12556: goto B12556;
      12567: goto B12567;
      12584: goto B12584;
      12589: goto B12589;
      12606: goto B12606;
      12610: goto B12610;
      12623: goto B12623;
      12627: goto B12627;
      12631: goto B12631;
      12639: goto B12639;
      12644: goto B12644;
      12648: goto B12648;
      12697: goto B12697;
      12706: goto B12706;
      12715: goto B12715;
      12724: goto B12724;
      12733: goto B12733;
      12742: goto B12742;
      12751: goto B12751;
      12753: goto B12753;
      12757: goto B12757;
      12765: goto B12765;
      12769: goto B12769;
      12773: goto B12773;
      12781: goto B12781;
      12786: goto B12786;
      12789: goto B12789;
      12798: goto B12798;
      12803: goto B12803;
      12815: goto B12815;
      12819: goto B12819;
      12827: goto B12827;
      12831: goto B12831;
      12835: goto B12835;
      12843: goto B12843;
      12848: goto B12848;
      12860: goto B12860;
      12874: goto B12874;
      12882: goto B12882;
      12890: goto B12890;
      12898: goto B12898;
      12900: goto B12900;
      12904: goto B12904;
      12910: goto B12910;
      12918: goto B12918;
      12926: goto B12926;
      12934: goto B12934;
      12936: goto B12936;
      12940: goto B12940;
      12948: goto B12948;
      12957: goto B12957;
      12966: goto B12966;
      12975: goto B12975;
      12977: goto B12977;
      12981: goto B12981;
      12993: goto B12993;
      13002: goto B13002;
      13011: goto B13011;
      13020: goto B13020;
      13022: goto B13022;
      13026: goto B13026;
      13035: goto B13035;
      13044: goto B13044;
      13053: goto B13053;
      13062: goto B13062;
      13064: goto B13064;
      13068: goto B13068;
      13072: goto B13072;
      13076: goto B13076;
      13084: goto B13084;
      13089: goto B13089;
      13144: goto B13144;
      13151: goto B13151;
      13158: goto B13158;
      13165: goto B13165;
      13172: goto B13172;
      13179: goto B13179;
      13186: goto B13186;
      13193: goto B13193;
      13200: goto B13200;
      13207: goto B13207;
      13214: goto B13214;
      13221: goto B13221;
      13223: goto B13223;
    else D.Trap('invalid continuation') end;
  B12476:
    v1 := Ord(0 <> 0);
    if v1=0 then begin D.Step(12489); goto B12489 end else begin D.Step(12485); goto B12485 end;
  B12485:
    D.Words[D.Global(3)] := 18;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12489:
    v1 := CPUWord(-(Int64(1)));
    v2 := Ord(v1 <> -1);
    if v2=0 then begin D.Step(12504); goto B12504 end else begin D.Step(12499); goto B12499 end;
  B12499:
    D.Words[D.Global(3)] := 65298;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12504:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(12512); goto B12512 end else begin D.Step(12508); goto B12508 end;
  B12508:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12512:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(12525); goto B12525 end else begin D.Step(12520); goto B12520 end;
  B12520:
    D.Words[D.Global(3)] := 769;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12525:
    D.Words[D.Global(8)] := 16;
    D.ResultWord(1);
    begin D.Step(12529); goto B12529 end;
  B12529:
    v1 := D.Argument();
    v2 := LongInt(RolDWord(Cardinal(v1),2 and 31));
    v3 := v2 or (1);
    v4 := D.Words[D.Global(8)];
    v5 := CPUWord(Int64(v4) - (1));
    D.Words[D.Global(8)] := v5;
    v6 := Ord(v5=0);
    D.ResultWord(v3);
    if v6=0 then begin D.Step(12529); if D.Mask^ and 2<>0 then Exit; goto B12529 end else begin D.Step(12541); goto B12541 end;
  B12541:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v2 <> 1431655765);
    if v3=0 then begin D.Step(12556); goto B12556 end else begin D.Step(12551); goto B12551 end;
  B12551:
    D.Words[D.Global(3)] := 21762;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12556:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(15)] := v1;
    v2 := CPUWord(-(Int64(1)));
    v3 := v1 xor (v2);
    D.Words[D.Global(14)] := v3;
    v4 := LongInt(RolDWord(Cardinal(8),8 and 31));
    D.Words[D.Global(7)] := v4;
    begin D.Step(12567); goto B12567 end;
  B12567:
    v1 := D.Words[D.Global(8)];
    v2 := v1 or (v1);
    v3 := v1 or (v2);
    v4 := v1 or (v3);
    v5 := v1 or (v4);
    v6 := v1 or (v5);
    v7 := v1 or (v6);
    v8 := D.Words[D.Global(8)];
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(12589); goto B12589 end else begin D.Step(12584); goto B12584 end;
  B12584:
    D.Words[D.Global(3)] := 4354;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12589:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (v1);
    v3 := v1 and (v2);
    v4 := v1 and (v3);
    v5 := v1 and (v4);
    v6 := v1 and (v5);
    v7 := v1 and (v6);
    v8 := D.Words[D.Global(8)];
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(12610); goto B12610 end else begin D.Step(12606); goto B12606 end;
  B12606:
    D.Words[D.Global(3)] := 2;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12610:
    v1 := D.Words[D.Global(8)];
    v2 := CPUWord(-(Int64(1)));
    v3 := v1 xor (v2);
    D.Words[D.Global(8)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := CPUWord(Int64(v4) - (1));
    D.Words[D.Global(7)] := v5;
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(12567); if D.Mask^ and 2<>0 then Exit; goto B12567 end else begin D.Step(12623); goto B12623 end;
  B12623:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(12631); goto B12631 end else begin D.Step(12627); goto B12627 end;
  B12627:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12631:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(12644); goto B12644 end else begin D.Step(12639); goto B12639 end;
  B12639:
    D.Words[D.Global(3)] := 1025;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12644:
    v1 := LongInt(RolDWord(Cardinal(2),8 and 31));
    D.Words[D.Global(7)] := v1;
    begin D.Step(12648); goto B12648 end;
  B12648:
    D.Words[D.Global(8)] := 536875008;
    D.Words[D.Global(9)] := 134218752;
    D.Words[D.Global(10)] := 33554688;
    D.Words[D.Global(11)] := 8388672;
    D.Words[D.Global(12)] := 2097168;
    D.Words[D.Global(13)] := 524292;
    v1 := Ord(131073 = 131073);
    if v1=0 then begin D.Step(12753); goto B12753 end else begin D.Step(12697); goto B12697 end;
  B12697:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(536875008 = v1);
    if v2=0 then begin D.Step(12753); goto B12753 end else begin D.Step(12706); goto B12706 end;
  B12706:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(134218752 = v1);
    if v2=0 then begin D.Step(12753); goto B12753 end else begin D.Step(12715); goto B12715 end;
  B12715:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(33554688 = v1);
    if v2=0 then begin D.Step(12753); goto B12753 end else begin D.Step(12724); goto B12724 end;
  B12724:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(8388672 = v1);
    if v2=0 then begin D.Step(12753); goto B12753 end else begin D.Step(12733); goto B12733 end;
  B12733:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(2097168 = v1);
    if v2=0 then begin D.Step(12753); goto B12753 end else begin D.Step(12742); goto B12742 end;
  B12742:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(524292 = v1);
    if v2=0 then begin D.Step(12753); goto B12753 end else begin D.Step(12751); goto B12751 end;
  B12751:
    begin D.Step(12757); goto B12757 end;
  B12753:
    D.Words[D.Global(3)] := 3;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12757:
    v1 := D.Words[D.Global(7)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Global(7)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(12648); if D.Mask^ and 2<>0 then Exit; goto B12648 end else begin D.Step(12765); goto B12765 end;
  B12765:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(12773); goto B12773 end else begin D.Step(12769); goto B12769 end;
  B12769:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12773:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(12786); goto B12786 end else begin D.Step(12781); goto B12781 end;
  B12781:
    D.Words[D.Global(3)] := 1281;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12786:
    D.Words[D.Global(7)] := 32;
    begin D.Step(12789); goto B12789 end;
  B12789:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(RolDWord(Cardinal(1),v1 and 31));
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(RorDWord(Cardinal(v2),v3 and 31));
    v5 := Ord(v4 <> 1);
    if v5=0 then begin D.Step(12803); goto B12803 end else begin D.Step(12798); goto B12798 end;
  B12798:
    D.Words[D.Global(3)] := 4356;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12803:
    v1 := CPUWord(-(Int64(1)));
    v2 := 1 xor (v1);
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(RolDWord(Cardinal(v2),v3 and 31));
    v5 := D.Words[D.Global(7)];
    v6 := LongInt(RorDWord(Cardinal(v4),v5 and 31));
    v7 := Ord(v2 <> v6);
    if v7=0 then begin D.Step(12819); goto B12819 end else begin D.Step(12815); goto B12815 end;
  B12815:
    D.Words[D.Global(3)] := 4;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12819:
    v1 := D.Words[D.Global(7)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Global(7)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(12789); if D.Mask^ and 2<>0 then Exit; goto B12789 end else begin D.Step(12827); goto B12827 end;
  B12827:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(12835); goto B12835 end else begin D.Step(12831); goto B12831 end;
  B12831:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12835:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 6);
    if v3=0 then begin D.Step(12848); goto B12848 end else begin D.Step(12843); goto B12843 end;
  B12843:
    D.Words[D.Global(3)] := 1537;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12848:
    v1 := D.Mask^;
    D.Words[D.Global(7)] := v1;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    v3 := D.ProcessBase^;
    D.Words[D.Global(10)] := v3;
    v4 := D.Global(0)+10;
    D.ResultWord(v4);
    D.ResultWord(v4);
    PC := 12860;
    D.TransferProcess();
    Exit;
  B12860:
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
    if v8=0 then begin D.Step(12900); goto B12900 end else begin D.Step(12874); goto B12874 end;
  B12874:
    v1 := D.Check(D.Frame^+255);
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2)+255);
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12900); goto B12900 end else begin D.Step(12882); goto B12882 end;
  B12882:
    v1 := D.Check(D.Frame^+85);
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2)+85);
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12900); goto B12900 end else begin D.Step(12890); goto B12890 end;
  B12890:
    v1 := D.Check(D.Frame^+170);
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2)+170);
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12900); goto B12900 end else begin D.Step(12898); goto B12898 end;
  B12898:
    begin D.Step(12904); goto B12904 end;
  B12900:
    D.Words[D.Global(3)] := 20;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12904:
    v1 := D.Global(0)+0;
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(12936); goto B12936 end else begin D.Step(12910); goto B12910 end;
  B12910:
    v1 := D.Global(0)+255;
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2)+255);
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12936); goto B12936 end else begin D.Step(12918); goto B12918 end;
  B12918:
    v1 := D.Global(0)+85;
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2)+85);
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12936); goto B12936 end else begin D.Step(12926); goto B12926 end;
  B12926:
    v1 := D.Global(0)+170;
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2)+170);
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12936); goto B12936 end else begin D.Step(12934); goto B12934 end;
  B12934:
    begin D.Step(12940); goto B12940 end;
  B12936:
    D.Words[D.Global(3)] := 21;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12940:
    v1 := D.Frame^-1;
    v2 := D.Words[D.Global(8)];
    v3 := CPUWord(Int64(v2) - (1));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12977); goto B12977 end else begin D.Step(12948); goto B12948 end;
  B12948:
    v1 := D.Frame^-255;
    v2 := D.Words[D.Global(8)];
    v3 := CPUWord(Int64(v2) - (255));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12977); goto B12977 end else begin D.Step(12957); goto B12957 end;
  B12957:
    v1 := D.Frame^-85;
    v2 := D.Words[D.Global(8)];
    v3 := CPUWord(Int64(v2) - (85));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12977); goto B12977 end else begin D.Step(12966); goto B12966 end;
  B12966:
    v1 := D.Frame^-170;
    v2 := D.Words[D.Global(8)];
    v3 := CPUWord(Int64(v2) - (170));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(12977); goto B12977 end else begin D.Step(12975); goto B12975 end;
  B12975:
    begin D.Step(12981); goto B12981 end;
  B12977:
    D.Words[D.Global(3)] := 241;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B12981:
    v1 := CPUWord(-(Int64(1)));
    D.Words[D.Global(13)] := v1;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Check(D.Frame^+4);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(15)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(13022); goto B13022 end else begin D.Step(12993); goto B12993 end;
  B12993:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+4);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(14)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13022); goto B13022 end else begin D.Step(13002); goto B13002 end;
  B13002:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+4);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(13)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13022); goto B13022 end else begin D.Step(13011); goto B13011 end;
  B13011:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 0);
    if v3=0 then begin D.Step(13022); goto B13022 end else begin D.Step(13020); goto B13020 end;
  B13020:
    begin D.Step(13026); goto B13026 end;
  B13022:
    D.Words[D.Global(3)] := 52;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13026:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(15)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13064); goto B13064 end else begin D.Step(13035); goto B13035 end;
  B13035:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(14)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13064); goto B13064 end else begin D.Step(13044); goto B13044 end;
  B13044:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(13)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13064); goto B13064 end else begin D.Step(13053); goto B13053 end;
  B13053:
    v1 := D.Check(D.Frame^+4);
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 0);
    if v3=0 then begin D.Step(13064); goto B13064 end else begin D.Step(13062); goto B13062 end;
  B13062:
    begin D.Step(13068); goto B13068 end;
  B13064:
    D.Words[D.Global(3)] := 36;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13068:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(13076); goto B13076 end else begin D.Step(13072); goto B13072 end;
  B13072:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13076:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 7);
    if v3=0 then begin D.Step(13089); goto B13089 end else begin D.Step(13084); goto B13084 end;
  B13084:
    D.Words[D.Global(3)] := 1793;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13089:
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
    if v2=0 then begin D.Step(13223); goto B13223 end else begin D.Step(13144); goto B13144 end;
  B13144:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(32 = v1);
    if v2=0 then begin D.Step(13223); goto B13223 end else begin D.Step(13151); goto B13151 end;
  B13151:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(48 = v1);
    if v2=0 then begin D.Step(13223); goto B13223 end else begin D.Step(13158); goto B13158 end;
  B13158:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(64 = v1);
    if v2=0 then begin D.Step(13223); goto B13223 end else begin D.Step(13165); goto B13165 end;
  B13165:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(128 = v1);
    if v2=0 then begin D.Step(13223); goto B13223 end else begin D.Step(13172); goto B13172 end;
  B13172:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(256 = v1);
    if v2=0 then begin D.Step(13223); goto B13223 end else begin D.Step(13179); goto B13179 end;
  B13179:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(512 = v1);
    if v2=0 then begin D.Step(13223); goto B13223 end else begin D.Step(13186); goto B13186 end;
  B13186:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(1024 = v1);
    if v2=0 then begin D.Step(13223); goto B13223 end else begin D.Step(13193); goto B13193 end;
  B13193:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(2048 = v1);
    if v2=0 then begin D.Step(13223); goto B13223 end else begin D.Step(13200); goto B13200 end;
  B13200:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(4096 = v1);
    if v2=0 then begin D.Step(13223); goto B13223 end else begin D.Step(13207); goto B13207 end;
  B13207:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(8192 = v1);
    if v2=0 then begin D.Step(13223); goto B13223 end else begin D.Step(13214); goto B13214 end;
  B13214:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(16384 = v1);
    if v2=0 then begin D.Step(13223); goto B13223 end else begin D.Step(13221); goto B13221 end;
  B13221:
    begin PC := 13227; Exit end;
  B13223:
    D.Words[D.Global(3)] := 63;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  end;
  procedure Routine0_2;
  label B13227, B13231, B13235, B13243, B13248, B13295, B13302, B13309, B13316, B13323, B13330, B13337, B13344, B13351, B13358, B13360, B13364, B13368, B13372, B13380, B13385, B13397, B13406, B13415, B13424, B13426, B13430, B13439, B13448, B13457, B13466, B13468, B13472, B13479, B13483, B13487, B13491, B13499, B13504, B13575, B13582, B13589, B13596, B13603, B13610, B13617, B13624, B13631, B13638, B13645, B13652, B13659, B13666, B13668, B13672, B13684, B13688, B13696, B13701, B13744, B13751, B13758, B13765, B13772, B13779, B13786, B13793, B13800, B13802, B13806, B13809, B13810, B13814, B13822, B13827, B13839, B13852, B13856, B13862, B13866, B13874, B13878, B13886, B13890, B13897, B13901, B13905, B13911, B13916, B13917, B13921, B13925, B13926, B13930, B13934, B13935;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      13227: goto B13227;
      13231: goto B13231;
      13235: goto B13235;
      13243: goto B13243;
      13248: goto B13248;
      13295: goto B13295;
      13302: goto B13302;
      13309: goto B13309;
      13316: goto B13316;
      13323: goto B13323;
      13330: goto B13330;
      13337: goto B13337;
      13344: goto B13344;
      13351: goto B13351;
      13358: goto B13358;
      13360: goto B13360;
      13364: goto B13364;
      13368: goto B13368;
      13372: goto B13372;
      13380: goto B13380;
      13385: goto B13385;
      13397: goto B13397;
      13406: goto B13406;
      13415: goto B13415;
      13424: goto B13424;
      13426: goto B13426;
      13430: goto B13430;
      13439: goto B13439;
      13448: goto B13448;
      13457: goto B13457;
      13466: goto B13466;
      13468: goto B13468;
      13472: goto B13472;
      13479: goto B13479;
      13483: goto B13483;
      13487: goto B13487;
      13491: goto B13491;
      13499: goto B13499;
      13504: goto B13504;
      13575: goto B13575;
      13582: goto B13582;
      13589: goto B13589;
      13596: goto B13596;
      13603: goto B13603;
      13610: goto B13610;
      13617: goto B13617;
      13624: goto B13624;
      13631: goto B13631;
      13638: goto B13638;
      13645: goto B13645;
      13652: goto B13652;
      13659: goto B13659;
      13666: goto B13666;
      13668: goto B13668;
      13672: goto B13672;
      13684: goto B13684;
      13688: goto B13688;
      13696: goto B13696;
      13701: goto B13701;
      13744: goto B13744;
      13751: goto B13751;
      13758: goto B13758;
      13765: goto B13765;
      13772: goto B13772;
      13779: goto B13779;
      13786: goto B13786;
      13793: goto B13793;
      13800: goto B13800;
      13802: goto B13802;
      13806: goto B13806;
      13809: goto B13809;
      13810: goto B13810;
      13814: goto B13814;
      13822: goto B13822;
      13827: goto B13827;
      13839: goto B13839;
      13852: goto B13852;
      13856: goto B13856;
      13862: goto B13862;
      13866: goto B13866;
      13874: goto B13874;
      13878: goto B13878;
      13886: goto B13886;
      13890: goto B13890;
      13897: goto B13897;
      13901: goto B13901;
      13905: goto B13905;
      13911: goto B13911;
      13916: goto B13916;
      13917: goto B13917;
      13921: goto B13921;
      13925: goto B13925;
      13926: goto B13926;
      13930: goto B13930;
      13934: goto B13934;
      13935: goto B13935;
    else D.Trap('invalid continuation') end;
  B13227:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(13235); goto B13235 end else begin D.Step(13231); goto B13231 end;
  B13231:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13235:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(13248); goto B13248 end else begin D.Step(13243); goto B13243 end;
  B13243:
    D.Words[D.Global(3)] := 2049;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13248:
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
    if v2=0 then begin D.Step(13360); goto B13360 end else begin D.Step(13295); goto B13295 end;
  B13295:
    v1 := D.Words[D.Check(D.Frame^+32)];
    v2 := Ord(32 = v1);
    if v2=0 then begin D.Step(13360); goto B13360 end else begin D.Step(13302); goto B13302 end;
  B13302:
    v1 := D.Words[D.Check(D.Frame^+64)];
    v2 := Ord(64 = v1);
    if v2=0 then begin D.Step(13360); goto B13360 end else begin D.Step(13309); goto B13309 end;
  B13309:
    v1 := D.Words[D.Check(D.Frame^+128)];
    v2 := Ord(128 = v1);
    if v2=0 then begin D.Step(13360); goto B13360 end else begin D.Step(13316); goto B13316 end;
  B13316:
    v1 := D.Words[D.Check(D.Frame^+240)];
    v2 := Ord(240 = v1);
    if v2=0 then begin D.Step(13360); goto B13360 end else begin D.Step(13323); goto B13323 end;
  B13323:
    v1 := D.Words[D.Check(D.Frame^+241)];
    v2 := Ord(241 = v1);
    if v2=0 then begin D.Step(13360); goto B13360 end else begin D.Step(13330); goto B13330 end;
  B13330:
    v1 := D.Words[D.Check(D.Frame^+242)];
    v2 := Ord(242 = v1);
    if v2=0 then begin D.Step(13360); goto B13360 end else begin D.Step(13337); goto B13337 end;
  B13337:
    v1 := D.Words[D.Check(D.Frame^+244)];
    v2 := Ord(244 = v1);
    if v2=0 then begin D.Step(13360); goto B13360 end else begin D.Step(13344); goto B13344 end;
  B13344:
    v1 := D.Words[D.Check(D.Frame^+248)];
    v2 := Ord(248 = v1);
    if v2=0 then begin D.Step(13360); goto B13360 end else begin D.Step(13351); goto B13351 end;
  B13351:
    v1 := D.Words[D.Check(D.Frame^+255)];
    v2 := Ord(255 = v1);
    if v2=0 then begin D.Step(13360); goto B13360 end else begin D.Step(13358); goto B13358 end;
  B13358:
    begin D.Step(13364); goto B13364 end;
  B13360:
    D.Words[D.Global(3)] := 48;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13364:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(13372); goto B13372 end else begin D.Step(13368); goto B13368 end;
  B13368:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13372:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 9);
    if v3=0 then begin D.Step(13385); goto B13385 end else begin D.Step(13380); goto B13380 end;
  B13380:
    D.Words[D.Global(3)] := 2305;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13385:
    v1 := CPUWord(-(Int64(1)));
    D.Words[D.Global(13)] := v1;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Global(8)] := v2;
    v3 := D.Global(0)+8;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(15)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(13426); goto B13426 end else begin D.Step(13397); goto B13397 end;
  B13397:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Global(8)] := v1;
    v2 := D.Global(0)+8;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(14)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13426); goto B13426 end else begin D.Step(13406); goto B13406 end;
  B13406:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Global(8)] := v1;
    v2 := D.Global(0)+8;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(13)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13426); goto B13426 end else begin D.Step(13415); goto B13415 end;
  B13415:
    D.Words[D.Global(8)] := 0;
    v1 := D.Global(0)+8;
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 0);
    if v3=0 then begin D.Step(13426); goto B13426 end else begin D.Step(13424); goto B13424 end;
  B13424:
    begin D.Step(13430); goto B13430 end;
  B13426:
    D.Words[D.Global(3)] := 82;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13430:
    v1 := D.Global(0)+8;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(15)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13468); goto B13468 end else begin D.Step(13439); goto B13439 end;
  B13439:
    v1 := D.Global(0)+8;
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(14)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13468); goto B13468 end else begin D.Step(13448); goto B13448 end;
  B13448:
    v1 := D.Global(0)+8;
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(13)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(13468); goto B13468 end else begin D.Step(13457); goto B13457 end;
  B13457:
    v1 := D.Global(0)+8;
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v2 = 0);
    if v3=0 then begin D.Step(13468); goto B13468 end else begin D.Step(13466); goto B13466 end;
  B13466:
    begin D.Step(13472); goto B13472 end;
  B13468:
    D.Words[D.Global(3)] := 66;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13472:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(14)];
    v3 := v1 or (v2);
    v4 := D.Words[D.Global(13)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(13483); goto B13483 end else begin D.Step(13479); goto B13479 end;
  B13479:
    D.Words[D.Global(3)] := 66;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13483:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(13491); goto B13491 end else begin D.Step(13487); goto B13487 end;
  B13487:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13491:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 10);
    if v3=0 then begin D.Step(13504); goto B13504 end else begin D.Step(13499); goto B13499 end;
  B13499:
    D.Words[D.Global(3)] := 2561;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13504:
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
    if v6=0 then begin D.Step(13668); goto B13668 end else begin D.Step(13575); goto B13575 end;
  B13575:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(8 = v1);
    if v2=0 then begin D.Step(13668); goto B13668 end else begin D.Step(13582); goto B13582 end;
  B13582:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(16 = v1);
    if v2=0 then begin D.Step(13668); goto B13668 end else begin D.Step(13589); goto B13589 end;
  B13589:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(32 = v1);
    if v2=0 then begin D.Step(13668); goto B13668 end else begin D.Step(13596); goto B13596 end;
  B13596:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(48 = v1);
    if v2=0 then begin D.Step(13668); goto B13668 end else begin D.Step(13603); goto B13603 end;
  B13603:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(64 = v1);
    if v2=0 then begin D.Step(13668); goto B13668 end else begin D.Step(13610); goto B13610 end;
  B13610:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(128 = v1);
    if v2=0 then begin D.Step(13668); goto B13668 end else begin D.Step(13617); goto B13617 end;
  B13617:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(256 = v1);
    if v2=0 then begin D.Step(13668); goto B13668 end else begin D.Step(13624); goto B13624 end;
  B13624:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(512 = v1);
    if v2=0 then begin D.Step(13668); goto B13668 end else begin D.Step(13631); goto B13631 end;
  B13631:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(1024 = v1);
    if v2=0 then begin D.Step(13668); goto B13668 end else begin D.Step(13638); goto B13638 end;
  B13638:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(2048 = v1);
    if v2=0 then begin D.Step(13668); goto B13668 end else begin D.Step(13645); goto B13645 end;
  B13645:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(4096 = v1);
    if v2=0 then begin D.Step(13668); goto B13668 end else begin D.Step(13652); goto B13652 end;
  B13652:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(8192 = v1);
    if v2=0 then begin D.Step(13668); goto B13668 end else begin D.Step(13659); goto B13659 end;
  B13659:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(16384 = v1);
    if v2=0 then begin D.Step(13668); goto B13668 end else begin D.Step(13666); goto B13666 end;
  B13666:
    begin D.Step(13672); goto B13672 end;
  B13668:
    D.Words[D.Global(3)] := 63;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13672:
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
    if v5=0 then begin D.Step(13688); goto B13688 end else begin D.Step(13684); goto B13684 end;
  B13684:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13688:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 11);
    if v3=0 then begin D.Step(13701); goto B13701 end else begin D.Step(13696); goto B13696 end;
  B13696:
    D.Words[D.Global(3)] := 2817;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13701:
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
    if v2=0 then begin D.Step(13809); goto B13809 end else begin D.Step(13744); goto B13744 end;
  B13744:
    v1 := D.Words[D.Global(32)];
    v2 := Ord(32 = v1);
    if v2=0 then begin D.Step(13809); goto B13809 end else begin D.Step(13751); goto B13751 end;
  B13751:
    v1 := D.Words[D.Global(64)];
    v2 := Ord(64 = v1);
    if v2=0 then begin D.Step(13809); goto B13809 end else begin D.Step(13758); goto B13758 end;
  B13758:
    v1 := D.Words[D.Global(128)];
    v2 := Ord(128 = v1);
    if v2=0 then begin D.Step(13809); goto B13809 end else begin D.Step(13765); goto B13765 end;
  B13765:
    v1 := D.Words[D.Global(129)];
    v2 := Ord(129 = v1);
    if v2=0 then begin D.Step(13802); goto B13802 end else begin D.Step(13772); goto B13772 end;
  B13772:
    v1 := D.Words[D.Global(130)];
    v2 := Ord(130 = v1);
    if v2=0 then begin D.Step(13802); goto B13802 end else begin D.Step(13779); goto B13779 end;
  B13779:
    v1 := D.Words[D.Global(132)];
    v2 := Ord(132 = v1);
    if v2=0 then begin D.Step(13802); goto B13802 end else begin D.Step(13786); goto B13786 end;
  B13786:
    v1 := D.Words[D.Global(136)];
    v2 := Ord(136 = v1);
    if v2=0 then begin D.Step(13802); goto B13802 end else begin D.Step(13793); goto B13793 end;
  B13793:
    v1 := D.Words[D.Global(143)];
    v2 := Ord(143 = v1);
    if v2=0 then begin D.Step(13802); goto B13802 end else begin D.Step(13800); goto B13800 end;
  B13800:
    begin D.Step(13806); goto B13806 end;
  B13802:
    D.Words[D.Global(3)] := 48;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13806:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(13814); goto B13814 end else begin D.Step(13810); goto B13810 end;
  B13809:
    D.ResultWord(4);
    begin D.Step(13810); goto B13810 end;
  B13810:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13814:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 12);
    if v3=0 then begin D.Step(13827); goto B13827 end else begin D.Step(13822); goto B13822 end;
  B13822:
    D.Words[D.Global(3)] := 3073;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13827:
    v1 := D.Mask^;
    D.Words[D.Global(7)] := v1;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    v3 := D.ProcessBase^;
    D.Words[D.Global(10)] := v3;
    v4 := D.Global(0)+10;
    D.ResultWord(v4);
    D.ResultWord(v4);
    PC := 13839;
    D.TransferProcess();
    Exit;
  B13839:
    v1 := D.ProcessBase^;
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := CPUWord(Int64(v2) - (1));
    D.Words[D.Global(9)] := v3;
    v4 := D.Words[D.Global(7)];
    D.Mask^ := v4;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Global(9)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(13856); goto B13856 end else begin D.Step(13852); goto B13852 end;
  B13852:
    D.Words[D.Global(3)] := 200;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13856:
    v1 := D.Reserve(15);
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(13866); goto B13866 end else begin D.Step(13862); goto B13862 end;
  B13862:
    D.Words[D.Global(3)] := 200;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13866:
    v1 := D.Reserve(0);
    v2 := D.Words[D.Global(9)];
    v3 := CPUWord(Int64(v2) + (15));
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(13878); goto B13878 end else begin D.Step(13874); goto B13874 end;
  B13874:
    D.Words[D.Global(3)] := 200;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13878:
    D.Release(15);
    v1 := D.Reserve(0);
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(13890); goto B13890 end else begin D.Step(13886); goto B13886 end;
  B13886:
    D.Words[D.Global(3)] := 176;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13890:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := CPUWord(Int64(v2) + (4));
    D.Words[D.Global(9)] := v3;
    PC := 13897;
    D.Enter(1,D.Frame^);
    Exit;
  B13897:
    v1 := D.Argument();
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(13905); goto B13905 end else begin D.Step(13901); goto B13901 end;
  B13901:
    D.Words[D.Global(3)] := 209;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13905:
    v1 := D.Reserve(0);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(13916); goto B13916 end else begin D.Step(13911); goto B13911 end;
  B13911:
    D.Words[D.Global(3)] := 458;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13916:
    PC := 13917;
    D.Enter(2,D.Frame^);
    Exit;
  B13917:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(13925); goto B13925 end else begin D.Step(13921); goto B13921 end;
  B13921:
    D.Words[D.Global(3)] := 210;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13925:
    PC := 13926;
    D.Enter(3,D.Frame^);
    Exit;
  B13926:
    v1 := D.Argument();
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(13934); goto B13934 end else begin D.Step(13930); goto B13930 end;
  B13930:
    D.Words[D.Global(3)] := 211;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13934:
    PC := 13935;
    D.Enter(4,D.Frame^);
    Exit;
  B13935:
    v1 := D.Argument();
    v2 := Ord(v1 <> 4);
    if v2=0 then begin PC := 13943; Exit end else begin PC := 13939; Exit end;
  end;
  procedure Routine0_3;
  label B13939, B13943, B13944, B13948, B13952, B13953, B13957, B13961, B13962, B13966, B13970, B13971, B13975, B13979, B13980, B13984, B13988, B13989, B13993, B13997, B13998, B14002, B14006, B14007, B14011, B14015, B14016, B14020, B14024, B14025, B14029, B14033, B14034, B14038, B14042, B14046, B14050, B14058, B14063, B14072, B14076, B14081, B14083, B14087, B14092, B14094, B14098, B14103, B14105, B14109, B14114, B14116, B14120, B14125, B14127, B14131, B14136, B14138, B14142, B14147, B14149, B14153, B14158, B14160, B14164, B14169, B14171, B14175, B14180, B14182, B14186, B14191, B14193, B14197, B14202, B14204, B14208, B14213, B14215, B14219, B14224, B14226, B14230, B14235, B14237, B14242, B14247, B14253, B14258, B14262, B14266, B14274, B14279, B14286, B14291, B14298;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      13939: goto B13939;
      13943: goto B13943;
      13944: goto B13944;
      13948: goto B13948;
      13952: goto B13952;
      13953: goto B13953;
      13957: goto B13957;
      13961: goto B13961;
      13962: goto B13962;
      13966: goto B13966;
      13970: goto B13970;
      13971: goto B13971;
      13975: goto B13975;
      13979: goto B13979;
      13980: goto B13980;
      13984: goto B13984;
      13988: goto B13988;
      13989: goto B13989;
      13993: goto B13993;
      13997: goto B13997;
      13998: goto B13998;
      14002: goto B14002;
      14006: goto B14006;
      14007: goto B14007;
      14011: goto B14011;
      14015: goto B14015;
      14016: goto B14016;
      14020: goto B14020;
      14024: goto B14024;
      14025: goto B14025;
      14029: goto B14029;
      14033: goto B14033;
      14034: goto B14034;
      14038: goto B14038;
      14042: goto B14042;
      14046: goto B14046;
      14050: goto B14050;
      14058: goto B14058;
      14063: goto B14063;
      14072: goto B14072;
      14076: goto B14076;
      14081: goto B14081;
      14083: goto B14083;
      14087: goto B14087;
      14092: goto B14092;
      14094: goto B14094;
      14098: goto B14098;
      14103: goto B14103;
      14105: goto B14105;
      14109: goto B14109;
      14114: goto B14114;
      14116: goto B14116;
      14120: goto B14120;
      14125: goto B14125;
      14127: goto B14127;
      14131: goto B14131;
      14136: goto B14136;
      14138: goto B14138;
      14142: goto B14142;
      14147: goto B14147;
      14149: goto B14149;
      14153: goto B14153;
      14158: goto B14158;
      14160: goto B14160;
      14164: goto B14164;
      14169: goto B14169;
      14171: goto B14171;
      14175: goto B14175;
      14180: goto B14180;
      14182: goto B14182;
      14186: goto B14186;
      14191: goto B14191;
      14193: goto B14193;
      14197: goto B14197;
      14202: goto B14202;
      14204: goto B14204;
      14208: goto B14208;
      14213: goto B14213;
      14215: goto B14215;
      14219: goto B14219;
      14224: goto B14224;
      14226: goto B14226;
      14230: goto B14230;
      14235: goto B14235;
      14237: goto B14237;
      14242: goto B14242;
      14247: goto B14247;
      14253: goto B14253;
      14258: goto B14258;
      14262: goto B14262;
      14266: goto B14266;
      14274: goto B14274;
      14279: goto B14279;
      14286: goto B14286;
      14291: goto B14291;
      14298: goto B14298;
    else D.Trap('invalid continuation') end;
  B13939:
    D.Words[D.Global(3)] := 212;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13943:
    PC := 13944;
    D.Enter(5,D.Frame^);
    Exit;
  B13944:
    v1 := D.Argument();
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(13952); goto B13952 end else begin D.Step(13948); goto B13948 end;
  B13948:
    D.Words[D.Global(3)] := 213;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13952:
    PC := 13953;
    D.Enter(6,D.Frame^);
    Exit;
  B13953:
    v1 := D.Argument();
    v2 := Ord(v1 <> 6);
    if v2=0 then begin D.Step(13961); goto B13961 end else begin D.Step(13957); goto B13957 end;
  B13957:
    D.Words[D.Global(3)] := 214;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13961:
    PC := 13962;
    D.Enter(7,D.Frame^);
    Exit;
  B13962:
    v1 := D.Argument();
    v2 := Ord(v1 <> 7);
    if v2=0 then begin D.Step(13970); goto B13970 end else begin D.Step(13966); goto B13966 end;
  B13966:
    D.Words[D.Global(3)] := 215;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13970:
    PC := 13971;
    D.Enter(8,D.Frame^);
    Exit;
  B13971:
    v1 := D.Argument();
    v2 := Ord(v1 <> 8);
    if v2=0 then begin D.Step(13979); goto B13979 end else begin D.Step(13975); goto B13975 end;
  B13975:
    D.Words[D.Global(3)] := 216;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13979:
    PC := 13980;
    D.Enter(9,D.Frame^);
    Exit;
  B13980:
    v1 := D.Argument();
    v2 := Ord(v1 <> 9);
    if v2=0 then begin D.Step(13988); goto B13988 end else begin D.Step(13984); goto B13984 end;
  B13984:
    D.Words[D.Global(3)] := 217;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13988:
    PC := 13989;
    D.Enter(10,D.Frame^);
    Exit;
  B13989:
    v1 := D.Argument();
    v2 := Ord(v1 <> 10);
    if v2=0 then begin D.Step(13997); goto B13997 end else begin D.Step(13993); goto B13993 end;
  B13993:
    D.Words[D.Global(3)] := 218;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B13997:
    PC := 13998;
    D.Enter(11,D.Frame^);
    Exit;
  B13998:
    v1 := D.Argument();
    v2 := Ord(v1 <> 11);
    if v2=0 then begin D.Step(14006); goto B14006 end else begin D.Step(14002); goto B14002 end;
  B14002:
    D.Words[D.Global(3)] := 219;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14006:
    PC := 14007;
    D.Enter(12,D.Frame^);
    Exit;
  B14007:
    v1 := D.Argument();
    v2 := Ord(v1 <> 12);
    if v2=0 then begin D.Step(14015); goto B14015 end else begin D.Step(14011); goto B14011 end;
  B14011:
    D.Words[D.Global(3)] := 220;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14015:
    PC := 14016;
    D.Enter(13,D.Frame^);
    Exit;
  B14016:
    v1 := D.Argument();
    v2 := Ord(v1 <> 13);
    if v2=0 then begin D.Step(14024); goto B14024 end else begin D.Step(14020); goto B14020 end;
  B14020:
    D.Words[D.Global(3)] := 221;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14024:
    PC := 14025;
    D.Enter(14,D.Frame^);
    Exit;
  B14025:
    v1 := D.Argument();
    v2 := Ord(v1 <> 14);
    if v2=0 then begin D.Step(14033); goto B14033 end else begin D.Step(14029); goto B14029 end;
  B14029:
    D.Words[D.Global(3)] := 222;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14033:
    PC := 14034;
    D.Enter(15,D.Frame^);
    Exit;
  B14034:
    v1 := D.Argument();
    v2 := Ord(v1 <> 15);
    if v2=0 then begin D.Step(14042); goto B14042 end else begin D.Step(14038); goto B14038 end;
  B14038:
    D.Words[D.Global(3)] := 223;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14042:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14050); goto B14050 end else begin D.Step(14046); goto B14046 end;
  B14046:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14050:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 13);
    if v3=0 then begin D.Step(14063); goto B14063 end else begin D.Step(14058); goto B14058 end;
  B14058:
    D.Words[D.Global(3)] := 3329;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14063:
    v1 := D.Reserve(0);
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := CPUWord(Int64(v2) + (4));
    D.Words[D.Global(9)] := v3;
    PC := 14072;
    D.Enter(1,D.Frame^);
    Exit;
  B14072:
    v1 := D.Argument();
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(14081); goto B14081 end else begin D.Step(14076); goto B14076 end;
  B14076:
    D.Words[D.Global(3)] := 463;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14081:
    PC := 14083;
    D.Enter(2,D.Frame^);
    Exit;
  B14083:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(14092); goto B14092 end else begin D.Step(14087); goto B14087 end;
  B14087:
    D.Words[D.Global(3)] := 719;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14092:
    PC := 14094;
    D.Enter(3,D.Frame^);
    Exit;
  B14094:
    v1 := D.Argument();
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(14103); goto B14103 end else begin D.Step(14098); goto B14098 end;
  B14098:
    D.Words[D.Global(3)] := 975;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14103:
    PC := 14105;
    D.Enter(4,D.Frame^);
    Exit;
  B14105:
    v1 := D.Argument();
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(14114); goto B14114 end else begin D.Step(14109); goto B14109 end;
  B14109:
    D.Words[D.Global(3)] := 1231;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14114:
    PC := 14116;
    D.Enter(5,D.Frame^);
    Exit;
  B14116:
    v1 := D.Argument();
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(14125); goto B14125 end else begin D.Step(14120); goto B14120 end;
  B14120:
    D.Words[D.Global(3)] := 1487;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14125:
    PC := 14127;
    D.Enter(6,D.Frame^);
    Exit;
  B14127:
    v1 := D.Argument();
    v2 := Ord(v1 <> 6);
    if v2=0 then begin D.Step(14136); goto B14136 end else begin D.Step(14131); goto B14131 end;
  B14131:
    D.Words[D.Global(3)] := 1743;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14136:
    PC := 14138;
    D.Enter(7,D.Frame^);
    Exit;
  B14138:
    v1 := D.Argument();
    v2 := Ord(v1 <> 7);
    if v2=0 then begin D.Step(14147); goto B14147 end else begin D.Step(14142); goto B14142 end;
  B14142:
    D.Words[D.Global(3)] := 1999;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14147:
    PC := 14149;
    D.Enter(8,D.Frame^);
    Exit;
  B14149:
    v1 := D.Argument();
    v2 := Ord(v1 <> 8);
    if v2=0 then begin D.Step(14158); goto B14158 end else begin D.Step(14153); goto B14153 end;
  B14153:
    D.Words[D.Global(3)] := 2255;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14158:
    PC := 14160;
    D.Enter(9,D.Frame^);
    Exit;
  B14160:
    v1 := D.Argument();
    v2 := Ord(v1 <> 9);
    if v2=0 then begin D.Step(14169); goto B14169 end else begin D.Step(14164); goto B14164 end;
  B14164:
    D.Words[D.Global(3)] := 2511;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14169:
    PC := 14171;
    D.Enter(10,D.Frame^);
    Exit;
  B14171:
    v1 := D.Argument();
    v2 := Ord(v1 <> 10);
    if v2=0 then begin D.Step(14180); goto B14180 end else begin D.Step(14175); goto B14175 end;
  B14175:
    D.Words[D.Global(3)] := 2767;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14180:
    PC := 14182;
    D.Enter(11,D.Frame^);
    Exit;
  B14182:
    v1 := D.Argument();
    v2 := Ord(v1 <> 11);
    if v2=0 then begin D.Step(14191); goto B14191 end else begin D.Step(14186); goto B14186 end;
  B14186:
    D.Words[D.Global(3)] := 3023;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14191:
    PC := 14193;
    D.Enter(12,D.Frame^);
    Exit;
  B14193:
    v1 := D.Argument();
    v2 := Ord(v1 <> 12);
    if v2=0 then begin D.Step(14202); goto B14202 end else begin D.Step(14197); goto B14197 end;
  B14197:
    D.Words[D.Global(3)] := 3279;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14202:
    PC := 14204;
    D.Enter(13,D.Frame^);
    Exit;
  B14204:
    v1 := D.Argument();
    v2 := Ord(v1 <> 13);
    if v2=0 then begin D.Step(14213); goto B14213 end else begin D.Step(14208); goto B14208 end;
  B14208:
    D.Words[D.Global(3)] := 3535;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14213:
    PC := 14215;
    D.Enter(14,D.Frame^);
    Exit;
  B14215:
    v1 := D.Argument();
    v2 := Ord(v1 <> 14);
    if v2=0 then begin D.Step(14224); goto B14224 end else begin D.Step(14219); goto B14219 end;
  B14219:
    D.Words[D.Global(3)] := 3791;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14224:
    PC := 14226;
    D.Enter(15,D.Frame^);
    Exit;
  B14226:
    v1 := D.Argument();
    v2 := Ord(v1 <> 15);
    if v2=0 then begin D.Step(14235); goto B14235 end else begin D.Step(14230); goto B14230 end;
  B14230:
    D.Words[D.Global(3)] := 4047;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14235:
    PC := 14237;
    D.Enter(16,D.Frame^);
    Exit;
  B14237:
    v1 := D.Argument();
    v2 := Ord(v1 <> 16);
    if v2=0 then begin D.Step(14247); goto B14247 end else begin D.Step(14242); goto B14242 end;
  B14242:
    D.ResultWord(207);
    D.ResultWord(83);
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14247:
    v1 := D.Reserve(0);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(14258); goto B14258 end else begin D.Step(14253); goto B14253 end;
  B14253:
    D.Words[D.Global(3)] := 714;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14258:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14266); goto B14266 end else begin D.Step(14262); goto B14262 end;
  B14262:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14266:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 14);
    if v3=0 then begin D.Step(14279); goto B14279 end else begin D.Step(14274); goto B14274 end;
  B14274:
    D.Words[D.Global(3)] := 3585;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14279:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Take();
    v3 := D.Words[D.Global(15)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(14291); goto B14291 end else begin D.Step(14286); goto B14286 end;
  B14286:
    D.Words[D.Global(3)] := 59880;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14291:
    v1 := D.Words[D.Global(14)];
    D.Store(v1);
    v2 := D.Take();
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin PC := 14303; Exit end else begin D.Step(14298); goto B14298 end;
  B14298:
    D.Words[D.Global(3)] := 59880;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  end;
  procedure Routine0_4;
  label B14303, B14310, B14315, B14319, B14324, B14330, B14349, B14354, B14373, B14377, B14390, B14394, B14398, B14406, B14411, B14415, B14476, B14485, B14494, B14503, B14512, B14521, B14530, B14532, B14537, B14545, B14549, B14553, B14562, B14567, B14619, B14628, B14637, B14646, B14655, B14664, B14673, B14675, B14680, B14684, B14688, B14697, B14703, B14705, B14709, B14713, B14715, B14719, B14723, B14725, B14729, B14733, B14735, B14739, B14743, B14745, B14749, B14753, B14755, B14759, B14763, B14765, B14769, B14773, B14781, B14798, B14804, B14806, B14813, B14815, B14822, B14824, B14831, B14833, B14841, B14849, B14856, B14863, B14870, B14878, B14886, B14894, B14902, B14910, B14918, B14926, B14933, B14941, B14949, B14958, B14960, B14962, B14972, B14982, B14992, B15002;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      14303: goto B14303;
      14310: goto B14310;
      14315: goto B14315;
      14319: goto B14319;
      14324: goto B14324;
      14330: goto B14330;
      14349: goto B14349;
      14354: goto B14354;
      14373: goto B14373;
      14377: goto B14377;
      14390: goto B14390;
      14394: goto B14394;
      14398: goto B14398;
      14406: goto B14406;
      14411: goto B14411;
      14415: goto B14415;
      14476: goto B14476;
      14485: goto B14485;
      14494: goto B14494;
      14503: goto B14503;
      14512: goto B14512;
      14521: goto B14521;
      14530: goto B14530;
      14532: goto B14532;
      14537: goto B14537;
      14545: goto B14545;
      14549: goto B14549;
      14553: goto B14553;
      14562: goto B14562;
      14567: goto B14567;
      14619: goto B14619;
      14628: goto B14628;
      14637: goto B14637;
      14646: goto B14646;
      14655: goto B14655;
      14664: goto B14664;
      14673: goto B14673;
      14675: goto B14675;
      14680: goto B14680;
      14684: goto B14684;
      14688: goto B14688;
      14697: goto B14697;
      14703: goto B14703;
      14705: goto B14705;
      14709: goto B14709;
      14713: goto B14713;
      14715: goto B14715;
      14719: goto B14719;
      14723: goto B14723;
      14725: goto B14725;
      14729: goto B14729;
      14733: goto B14733;
      14735: goto B14735;
      14739: goto B14739;
      14743: goto B14743;
      14745: goto B14745;
      14749: goto B14749;
      14753: goto B14753;
      14755: goto B14755;
      14759: goto B14759;
      14763: goto B14763;
      14765: goto B14765;
      14769: goto B14769;
      14773: goto B14773;
      14781: goto B14781;
      14798: goto B14798;
      14804: goto B14804;
      14806: goto B14806;
      14813: goto B14813;
      14815: goto B14815;
      14822: goto B14822;
      14824: goto B14824;
      14831: goto B14831;
      14833: goto B14833;
      14841: goto B14841;
      14849: goto B14849;
      14856: goto B14856;
      14863: goto B14863;
      14870: goto B14870;
      14878: goto B14878;
      14886: goto B14886;
      14894: goto B14894;
      14902: goto B14902;
      14910: goto B14910;
      14918: goto B14918;
      14926: goto B14926;
      14933: goto B14933;
      14941: goto B14941;
      14949: goto B14949;
      14958: goto B14958;
      14960: goto B14960;
      14962: goto B14962;
      14972: goto B14972;
      14982: goto B14982;
      14992: goto B14992;
      15002: goto B15002;
    else D.Trap('invalid continuation') end;
  B14303:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v1 <> v3);
    D.ResultWord(v2);
    if v4=0 then begin D.Step(14315); goto B14315 end else begin D.Step(14310); goto B14310 end;
  B14310:
    D.Words[D.Global(3)] := 61441;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14315:
    v1 := D.Words[D.Global(15)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(14324); goto B14324 end else begin D.Step(14319); goto B14319 end;
  B14319:
    D.Words[D.Global(3)] := 61442;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14324:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Global(8)] := v1;
    v2 := LongInt(RolDWord(Cardinal(8),2 and 31));
    D.Words[D.Global(7)] := v2;
    begin D.Step(14330); goto B14330 end;
  B14330:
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
    if v17=0 then begin D.Step(14354); goto B14354 end else begin D.Step(14349); goto B14349 end;
  B14349:
    D.Words[D.Global(3)] := 434;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14354:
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
    if v17=0 then begin D.Step(14377); goto B14377 end else begin D.Step(14373); goto B14373 end;
  B14373:
    D.Words[D.Global(3)] := 178;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14377:
    v1 := D.Words[D.Global(8)];
    v2 := CPUWord(-(Int64(1)));
    v3 := v1 xor (v2);
    D.Words[D.Global(8)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := CPUWord(Int64(v4) - (1));
    D.Words[D.Global(7)] := v5;
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(14330); if D.Mask^ and 2<>0 then Exit; goto B14330 end else begin D.Step(14390); goto B14390 end;
  B14390:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14398); goto B14398 end else begin D.Step(14394); goto B14394 end;
  B14394:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14398:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 15);
    if v3=0 then begin D.Step(14411); goto B14411 end else begin D.Step(14406); goto B14406 end;
  B14406:
    D.Words[D.Global(3)] := 3841;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14411:
    v1 := LongInt(RolDWord(Cardinal(8),2 and 31));
    D.Words[D.Global(7)] := v1;
    begin D.Step(14415); goto B14415 end;
  B14415:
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
    if v8=0 then begin D.Step(14532); goto B14532 end else begin D.Step(14476); goto B14476 end;
  B14476:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(536875008 = v1);
    if v2=0 then begin D.Step(14532); goto B14532 end else begin D.Step(14485); goto B14485 end;
  B14485:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(134218752 = v1);
    if v2=0 then begin D.Step(14532); goto B14532 end else begin D.Step(14494); goto B14494 end;
  B14494:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(33554688 = v1);
    if v2=0 then begin D.Step(14532); goto B14532 end else begin D.Step(14503); goto B14503 end;
  B14503:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(8388672 = v1);
    if v2=0 then begin D.Step(14532); goto B14532 end else begin D.Step(14512); goto B14512 end;
  B14512:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(2097168 = v1);
    if v2=0 then begin D.Step(14532); goto B14532 end else begin D.Step(14521); goto B14521 end;
  B14521:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(524292 = v1);
    if v2=0 then begin D.Step(14532); goto B14532 end else begin D.Step(14530); goto B14530 end;
  B14530:
    begin D.Step(14537); goto B14537 end;
  B14532:
    D.Words[D.Global(3)] := 690;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14537:
    v1 := D.Words[D.Global(7)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Global(7)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(14415); if D.Mask^ and 2<>0 then Exit; goto B14415 end else begin D.Step(14545); goto B14545 end;
  B14545:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14553); goto B14553 end else begin D.Step(14549); goto B14549 end;
  B14549:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14553:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2 <> 16);
    if v3=0 then begin D.Step(14567); goto B14567 end else begin D.Step(14562); goto B14562 end;
  B14562:
    D.Words[D.Global(3)] := 4097;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14567:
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
    if v9=0 then begin D.Step(14675); goto B14675 end else begin D.Step(14619); goto B14619 end;
  B14619:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(524292 = v1);
    if v2=0 then begin D.Step(14675); goto B14675 end else begin D.Step(14628); goto B14628 end;
  B14628:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(2097168 = v1);
    if v2=0 then begin D.Step(14675); goto B14675 end else begin D.Step(14637); goto B14637 end;
  B14637:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(8388672 = v1);
    if v2=0 then begin D.Step(14675); goto B14675 end else begin D.Step(14646); goto B14646 end;
  B14646:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(33554688 = v1);
    if v2=0 then begin D.Step(14675); goto B14675 end else begin D.Step(14655); goto B14655 end;
  B14655:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(134218752 = v1);
    if v2=0 then begin D.Step(14675); goto B14675 end else begin D.Step(14664); goto B14664 end;
  B14664:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(536875008 = v1);
    if v2=0 then begin D.Step(14675); goto B14675 end else begin D.Step(14673); goto B14673 end;
  B14673:
    begin D.Step(14680); goto B14680 end;
  B14675:
    D.Words[D.Global(3)] := 180;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14680:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14688); goto B14688 end else begin D.Step(14684); goto B14684 end;
  B14684:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14688:
    v1 := D.Words[D.Global(4)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Global(4)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin PC := 12070; Exit end else begin D.Step(14697); goto B14697 end;
  B14697:
    D.Words[D.Global(4)] := 1;
    v1 := LongInt(RolDWord(Cardinal(1),4 and 31));
    D.Words[D.Global(4)] := v1;
    begin D.Step(14703); goto B14703 end;
  B14703:
    PC := 14705;
    D.Enter(17,D.Frame^);
    Exit;
  B14705:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14713); goto B14713 end else begin D.Step(14709); goto B14709 end;
  B14709:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14713:
    PC := 14715;
    D.Enter(18,D.Frame^);
    Exit;
  B14715:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14723); goto B14723 end else begin D.Step(14719); goto B14719 end;
  B14719:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14723:
    PC := 14725;
    D.Enter(19,D.Frame^);
    Exit;
  B14725:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14733); goto B14733 end else begin D.Step(14729); goto B14729 end;
  B14729:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14733:
    PC := 14735;
    D.Enter(20,D.Frame^);
    Exit;
  B14735:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14743); goto B14743 end else begin D.Step(14739); goto B14739 end;
  B14739:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14743:
    PC := 14745;
    D.Enter(21,D.Frame^);
    Exit;
  B14745:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14753); goto B14753 end else begin D.Step(14749); goto B14749 end;
  B14749:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14753:
    PC := 14755;
    D.Enter(22,D.Frame^);
    Exit;
  B14755:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14763); goto B14763 end else begin D.Step(14759); goto B14759 end;
  B14759:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14763:
    PC := 14765;
    D.Enter(23,D.Frame^);
    Exit;
  B14765:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(14773); goto B14773 end else begin D.Step(14769); goto B14769 end;
  B14769:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B14773:
    v1 := D.Words[D.Global(4)];
    v2 := CPUWord(Int64(v1) - (1));
    D.Words[D.Global(4)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(14703); if D.Mask^ and 2<>0 then Exit; goto B14703 end else begin D.Step(14781); goto B14781 end;
  B14781:
    D.Words[D.Global(170)] := 2147483520;
    D.Words[D.Global(171)] := 2147483520;
    D.Words[D.Global(172)] := 2147483520;
    D.Words[D.Global(189)] := 2147483520;
    D.Words[D.Global(190)] := 2147483520;
    PC := 14798;
    D.Enter(48,D.Frame^);
    Exit;
  B14798:
    D.Words[D.Global(175)] := 1;
    D.ResultWord(15);
    PC := 14804;
    D.Enter(51,D.Frame^);
    Exit;
  B14804:
    PC := 14806;
    D.Enter(52,D.Frame^);
    Exit;
  B14806:
    v1 := D.Pool()+231;
    D.ResultWord(v1);
    D.ResultWord(62);
    PC := 14813;
    D.Enter(53,D.Frame^);
    Exit;
  B14813:
    PC := 14815;
    D.Enter(52,D.Frame^);
    Exit;
  B14815:
    v1 := D.Pool()+247;
    D.ResultWord(v1);
    D.ResultWord(44);
    PC := 14822;
    D.Enter(53,D.Frame^);
    Exit;
  B14822:
    PC := 14824;
    D.Enter(52,D.Frame^);
    Exit;
  B14824:
    v1 := D.Pool()+259;
    D.ResultWord(v1);
    D.ResultWord(56);
    PC := 14831;
    D.Enter(53,D.Frame^);
    Exit;
  B14831:
    PC := 14833;
    D.Enter(52,D.Frame^);
    Exit;
  B14833:
    v1 := D.Pool()+284;
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(60);
    PC := 14841;
    D.Enter(57,D.Frame^);
    Exit;
  B14841:
    v1 := D.Pool()+300;
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(36);
    PC := 14849;
    D.Enter(57,D.Frame^);
    Exit;
  B14849:
    v1 := D.Pool()+310;
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 14856;
    D.Enter(57,D.Frame^);
    Exit;
  B14856:
    v1 := D.Pool()+313;
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 14863;
    D.Enter(57,D.Frame^);
    Exit;
  B14863:
    v1 := D.Pool()+317;
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 14870;
    D.Enter(57,D.Frame^);
    Exit;
  B14870:
    v1 := D.Pool()+320;
    D.ResultWord(6);
    D.ResultWord(v1);
    D.ResultWord(33);
    PC := 14878;
    D.Enter(57,D.Frame^);
    Exit;
  B14878:
    v1 := D.Pool()+329;
    D.ResultWord(7);
    D.ResultWord(v1);
    D.ResultWord(28);
    PC := 14886;
    D.Enter(57,D.Frame^);
    Exit;
  B14886:
    v1 := D.Pool()+337;
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 14894;
    D.Enter(57,D.Frame^);
    Exit;
  B14894:
    v1 := D.Pool()+346;
    D.ResultWord(9);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 14902;
    D.Enter(57,D.Frame^);
    Exit;
  B14902:
    v1 := D.Pool()+351;
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 14910;
    D.Enter(57,D.Frame^);
    Exit;
  B14910:
    v1 := D.Pool()+358;
    D.ResultWord(11);
    D.ResultWord(v1);
    D.ResultWord(33);
    PC := 14918;
    D.Enter(57,D.Frame^);
    Exit;
  B14918:
    v1 := D.Pool()+367;
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(28);
    PC := 14926;
    D.Enter(57,D.Frame^);
    Exit;
  B14926:
    v1 := D.Pool()+375;
    D.ResultWord(13);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 14933;
    D.Enter(57,D.Frame^);
    Exit;
  B14933:
    v1 := D.Pool()+376;
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(30);
    PC := 14941;
    D.Enter(57,D.Frame^);
    Exit;
  B14941:
    v1 := D.Pool()+384;
    D.ResultWord(15);
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 14949;
    D.Enter(57,D.Frame^);
    Exit;
  B14949:
    v1 := D.Pool()+391;
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 14958;
    D.Enter(57,D.Frame^);
    Exit;
  B14958:
    PC := 14960;
    D.Enter(52,D.Frame^);
    Exit;
  B14960:
    PC := 14962;
    D.Enter(59,D.Frame^);
    Exit;
  B14962:
    v1 := D.Pool()+398;
    D.ResultWord(257);
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 14972;
    D.Enter(57,D.Frame^);
    Exit;
  B14972:
    v1 := D.Pool()+403;
    D.ResultWord(258);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 14982;
    D.Enter(57,D.Frame^);
    Exit;
  B14982:
    v1 := D.Pool()+408;
    D.ResultWord(259);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 14992;
    D.Enter(57,D.Frame^);
    Exit;
  B14992:
    v1 := D.Pool()+413;
    D.ResultWord(260);
    D.ResultWord(v1);
    D.ResultWord(28);
    PC := 15002;
    D.Enter(57,D.Frame^);
    Exit;
  B15002:
    v1 := D.Pool()+421;
    D.ResultWord(261);
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 15012;
    D.Enter(57,D.Frame^);
    Exit;
  end;
  procedure Routine0_5;
  label B15012, B15021, B15023, B15032, B15034, B15036, B15040, B15044, B15046, B15050, B15054, B15056, B15060, B15064, B15066, B15070, B15074, B15076, B15080, B15084, B15086, B15090, B15094, B15096, B15100, B15104, B15106, B15110, B15114, B15116, B15120, B15124, B15126, B15141, B15145, B15149, B15151, B15155, B15159, B15161, B15165, B15169, B15171, B15173, B15177, B15181, B15186, B15190, B15194, B15199, B15203, B15207, B15209, B15213, B15217, B15219, B15221, B15225, B15229, B15231, B15235, B15239, B15241, B15245, B15249, B15251, B15255, B15259, B15261, B15265, B15269, B15271, B15277, B15281;
  var v1, v2: LongInt;
  begin
    case PC of
      15012: goto B15012;
      15021: goto B15021;
      15023: goto B15023;
      15032: goto B15032;
      15034: goto B15034;
      15036: goto B15036;
      15040: goto B15040;
      15044: goto B15044;
      15046: goto B15046;
      15050: goto B15050;
      15054: goto B15054;
      15056: goto B15056;
      15060: goto B15060;
      15064: goto B15064;
      15066: goto B15066;
      15070: goto B15070;
      15074: goto B15074;
      15076: goto B15076;
      15080: goto B15080;
      15084: goto B15084;
      15086: goto B15086;
      15090: goto B15090;
      15094: goto B15094;
      15096: goto B15096;
      15100: goto B15100;
      15104: goto B15104;
      15106: goto B15106;
      15110: goto B15110;
      15114: goto B15114;
      15116: goto B15116;
      15120: goto B15120;
      15124: goto B15124;
      15126: goto B15126;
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
      15173: goto B15173;
      15177: goto B15177;
      15181: goto B15181;
      15186: goto B15186;
      15190: goto B15190;
      15194: goto B15194;
      15199: goto B15199;
      15203: goto B15203;
      15207: goto B15207;
      15209: goto B15209;
      15213: goto B15213;
      15217: goto B15217;
      15219: goto B15219;
      15221: goto B15221;
      15225: goto B15225;
      15229: goto B15229;
      15231: goto B15231;
      15235: goto B15235;
      15239: goto B15239;
      15241: goto B15241;
      15245: goto B15245;
      15249: goto B15249;
      15251: goto B15251;
      15255: goto B15255;
      15259: goto B15259;
      15261: goto B15261;
      15265: goto B15265;
      15269: goto B15269;
      15271: goto B15271;
      15277: goto B15277;
      15281: goto B15281;
    else D.Trap('invalid continuation') end;
  B15012:
    v1 := D.Pool()+427;
    D.ResultWord(262);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 15021;
    D.Enter(57,D.Frame^);
    Exit;
  B15021:
    PC := 15023;
    D.Enter(52,D.Frame^);
    Exit;
  B15023:
    v1 := D.Pool()+429;
    D.ResultWord(4095);
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 15032;
    D.Enter(57,D.Frame^);
    Exit;
  B15032:
    PC := 15034;
    D.Enter(52,D.Frame^);
    Exit;
  B15034:
    PC := 15036;
    D.Enter(60,D.Frame^);
    Exit;
  B15036:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15044); goto B15044 end else begin D.Step(15040); goto B15040 end;
  B15040:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15044:
    PC := 15046;
    D.Enter(63,D.Frame^);
    Exit;
  B15046:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15054); goto B15054 end else begin D.Step(15050); goto B15050 end;
  B15050:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15054:
    PC := 15056;
    D.Enter(65,D.Frame^);
    Exit;
  B15056:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15064); goto B15064 end else begin D.Step(15060); goto B15060 end;
  B15060:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15064:
    PC := 15066;
    D.Enter(68,D.Frame^);
    Exit;
  B15066:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15074); goto B15074 end else begin D.Step(15070); goto B15070 end;
  B15070:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15074:
    PC := 15076;
    D.Enter(69,D.Frame^);
    Exit;
  B15076:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15084); goto B15084 end else begin D.Step(15080); goto B15080 end;
  B15080:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15084:
    PC := 15086;
    D.Enter(70,D.Frame^);
    Exit;
  B15086:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15094); goto B15094 end else begin D.Step(15090); goto B15090 end;
  B15090:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15094:
    PC := 15096;
    D.Enter(71,D.Frame^);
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
    PC := 15106;
    D.Enter(73,D.Frame^);
    Exit;
  B15106:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15114); goto B15114 end else begin D.Step(15110); goto B15110 end;
  B15110:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15114:
    PC := 15116;
    D.Enter(80,D.Frame^);
    Exit;
  B15116:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15124); goto B15124 end else begin D.Step(15120); goto B15120 end;
  B15120:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15124:
    PC := 15126;
    D.Enter(52,D.Frame^);
    Exit;
  B15126:
    D.Words[D.Global(195)] := 2147483520;
    D.Words[D.Global(196)] := 2147483520;
    D.Words[D.Global(200)] := 2147483520;
    v1 := CPUWord(-(Int64(1)));
    D.Words[D.Global(197)] := v1;
    PC := 15141;
    D.Enter(81,D.Frame^);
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
    D.Enter(89,D.Frame^);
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
    D.Enter(91,D.Frame^);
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
    D.Enter(52,D.Frame^);
    Exit;
  B15171:
    PC := 15173;
    D.Enter(92,D.Frame^);
    Exit;
  B15173:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15181); goto B15181 end else begin D.Step(15177); goto B15177 end;
  B15177:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15181:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    PC := 15186;
    D.Enter(94,D.Frame^);
    Exit;
  B15186:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15194); goto B15194 end else begin D.Step(15190); goto B15190 end;
  B15190:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15194:
    v1 := D.Global(0)+2;
    Inc(D.Words[D.Check(v1)],1);
    PC := 15199;
    D.Enter(96,D.Frame^);
    Exit;
  B15199:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15207); goto B15207 end else begin D.Step(15203); goto B15203 end;
  B15203:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15207:
    PC := 15209;
    D.Enter(97,D.Frame^);
    Exit;
  B15209:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15217); goto B15217 end else begin D.Step(15213); goto B15213 end;
  B15213:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15217:
    PC := 15219;
    D.Enter(52,D.Frame^);
    Exit;
  B15219:
    PC := 15221;
    D.Enter(98,D.Frame^);
    Exit;
  B15221:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15229); goto B15229 end else begin D.Step(15225); goto B15225 end;
  B15225:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15229:
    PC := 15231;
    D.Enter(99,D.Frame^);
    Exit;
  B15231:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15239); goto B15239 end else begin D.Step(15235); goto B15235 end;
  B15235:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15239:
    PC := 15241;
    D.Enter(103,D.Frame^);
    Exit;
  B15241:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15249); goto B15249 end else begin D.Step(15245); goto B15245 end;
  B15245:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15249:
    PC := 15251;
    D.Enter(104,D.Frame^);
    Exit;
  B15251:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15259); goto B15259 end else begin D.Step(15255); goto B15255 end;
  B15255:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15259:
    PC := 15261;
    D.Enter(106,D.Frame^);
    Exit;
  B15261:
    D.SaveValues();
    v1 := D.Take();
    if v1=0 then begin D.Step(15269); goto B15269 end else begin D.Step(15265); goto B15265 end;
  B15265:
    D.Words[D.Global(3)] := 76;
    D.Trap('CPU diagnostic stop $'+IntToHex(D.Words[D.Global(3)],4));
    Exit;
  B15269:
    PC := 15271;
    D.Enter(52,D.Frame^);
    Exit;
  B15271:
    v1 := D.Pool()+1104;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 15277;
    D.Enter(53,D.Frame^);
    Exit;
  B15277:
    v1 := D.Words[D.Global(0)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    PC := v2;
    Exit;
  B15281:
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
    5118..5127: Routine50;
    5128..5146: Routine51;
    5147..5153: Routine52;
    5154..5164: Routine53;
    5165..5208: Routine54;
    5209..5255: Routine55;
    5256..5341: Routine56;
    5342..5369: Routine57;
    5370..5378: Routine58;
    5379..5395: Routine59;
    5396..5396: Routine60;
    5403..5403: Routine61;
    5427..5534: Routine62;
    5535..5584: Routine63;
    5585..5624: Routine64;
    5625..5941: Routine65;
    5942..5979: Routine66;
    5980..6187: Routine67;
    6188..6453: Routine68;
    6456..6864: Routine69;
    6870..7231: Routine70;
    7240..7396: Routine71;
    7397..7513: Routine72;
    7514..7580: Routine73;
    7581..7624: Routine74;
    7626..7761: Routine75;
    7766..7885: Routine76;
    7890..7898: Routine77;
    7902..7910: Routine78;
    7914..8253: Routine79;
    8254..8440: Routine80;
    8441..8441: Routine81;
    8448..8448: Routine82;
    8519..8519: Routine83;
    8558..8558: Routine84;
    8585..8595: Routine85;
    8597..8635: Routine86;
    8638..8651: Routine87;
    8660..8710: Routine88;
    8712..8842: Routine89;
    8843..8851: Routine90;
    8853..8988: Routine91;
    8989..8989: Routine92;
    8996..9036: Routine93;
    9037..9233: Routine94;
    9236..9455: Routine95;
    9456..9690: Routine96;
    9691..9888: Routine97;
    9889..9889: Routine98;
    9896..9957: Routine102;
    9958..10009: Routine101;
    10010..10040: Routine100;
    10041..10092: Routine99;
    10093..10595: Routine103;
    10596..11070: Routine104;
    11075..11550: Routine104_1;
    11552..11892: Routine104_2;
    11893..11893: Routine105;
    11897..11995: Routine106;
    12004..12471: Routine0;
    12476..13223: Routine0_1;
    13227..13935: Routine0_2;
    13939..14298: Routine0_3;
    14303..15002: Routine0_4;
    15012..15281: Routine0_5;
  else D.Trap('invalid procedure') end;
end;
end.

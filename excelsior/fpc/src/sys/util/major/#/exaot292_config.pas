unit ExAot292_config;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from #/config.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init292(var Image: TCodeModule);
procedure Run292(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init292(var Image: TCodeModule);
  const DataBytes: array[0..4283] of Byte = (
    99,111,110,102,105,103,0,0,98,111,111,116,0,0,0,0,92,114,37,115,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,92,114,0,0,92,114,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,92,114,0,0,
    111,112,101,110,0,0,0,0,99,114,101,97,116,101,0,0,66,85,70,70,69,82,83,0,119,114,105,116,101,0,0,0,
    99,108,111,115,101,0,0,0,114,101,97,100,0,0,0,0,115,101,101,107,0,0,0,0,0,0,0,0,37,115,40,34,
    37,115,34,41,58,32,37,37,115,92,110,0,34,37,115,34,58,32,37,37,115,92,110,0,37,115,46,99,111,100,0,0,
    114,0,0,0,115,101,97,114,99,104,0,0,103,101,116,95,112,114,111,0,116,105,109,101,99,104,101,99,107,0,0,0,
    99,112,117,95,99,104,101,99,107,0,0,0,99,108,111,115,101,0,0,0,116,105,109,101,99,104,101,99,107,40,34,37,
    115,46,37,115,34,41,58,32,37,37,115,0,37,115,46,37,115,0,0,0,104,109,0,0,82,69,83,0,98,97,100,32,
    82,69,83,32,112,97,114,97,109,101,116,101,114,32,40,108,101,115,115,32,116,104,101,110,32,48,41,92,110,0,0,0,
    99,117,116,40,34,37,115,34,44,37,100,41,58,32,37,37,115,92,110,0,34,37,115,34,32,37,100,75,43,37,48,52,
    100,92,110,0,105,108,108,101,103,97,108,32,91,115,116,97,99,107,93,32,115,112,101,99,105,102,105,99,97,116,105,111,
    110,58,92,110,37,115,92,110,37,42,99,42,92,110,0,0,115,116,97,99,107,32,111,117,116,32,111,102,32,114,97,110,
    103,101,58,32,37,100,75,66,32,91,49,46,46,54,52,93,92,110,0,0,116,111,111,32,108,111,110,103,32,111,114,32,
    101,109,112,116,121,32,110,97,109,101,58,32,34,37,115,34,92,110,0,0,101,120,116,101,110,100,0,0,34,37,115,34,
    32,37,100,75,43,37,48,52,100,92,110,0,114,0,0,0,104,109,0,0,37,115,46,99,110,102,0,0,114,0,0,0,
    0,0,0,0,37,115,62,32,37,115,92,110,0,0,0,0,37,115,46,37,115,0,0,0,46,32,46,32,46,32,46,99,
    110,102,62,32,37,115,92,110,0,0,0,0,99,117,116,0,100,37,48,50,100,37,48,50,100,37,48,50,100,32,37,50,
    100,58,37,48,50,100,46,37,48,50,100,32,32,0,0,0,105,37,48,50,100,37,48,50,100,37,48,50,100,32,37,50,
    100,58,37,48,50,100,46,37,48,50,100,32,32,0,0,0,37,48,51,100,32,34,37,115,34,92,110,0,42,42,42,32,
    75,69,82,78,69,76,32,37,48,50,100,47,37,48,50,100,47,37,48,50,100,32,37,50,100,58,37,48,50,100,46,37,
    48,50,100,32,42,42,42,0,37,124,52,56,115,92,110,0,38,32,0,0,37,115,46,37,115,0,0,0,114,0,0,0,
    37,124,52,56,115,92,110,0,92,110,0,0,37,124,52,56,115,92,110,0,42,42,42,32,73,80,82,115,32,42,42,42,
    0,0,0,0,37,115,32,45,125,32,34,91,37,50,100,75,43,37,48,52,100,93,37,115,32,37,115,37,99,34,92,110,
    0,0,0,0,37,124,52,56,115,92,110,0,42,42,42,32,67,79,68,69,115,32,42,42,42,0,0,0,92,110,0,0,
    0,0,0,0,72,73,84,32,75,69,89,32,0,0,0,0,34,37,115,34,32,37,100,47,37,48,50,100,47,37,48,50,
    100,32,37,100,58,37,48,50,100,46,37,48,50,100,0,0,37,124,42,115,0,0,0,0,37,99,37,46,42,99,0,0,
    37,99,37,46,42,99,0,0,37,99,0,0,37,99,0,0,37,99,0,0,37,99,37,46,42,99,0,0,37,99,37,46,
    42,99,0,0,37,99,0,0,37,99,37,46,42,99,37,99,37,46,42,99,37,99,37,99,37,99,0,0,37,99,0,0,
    37,99,0,0,37,99,32,37,99,0,0,0,37,99,37,46,42,99,37,99,37,46,42,99,37,99,37,99,37,99,0,0,
    37,42,115,0,0,0,0,0,37,53,115,0,0,0,0,0,32,0,0,0,37,53,100,0,37,115,32,37,115,0,0,0,
    37,45,42,46,42,115,0,0,32,0,0,0,38,0,0,0,231,25,0,0,254,25,0,0,58,26,0,0,37,45,42,46,
    42,115,0,0,37,45,42,46,42,115,0,0,0,0,0,0,84,65,66,45,85,116,105,108,32,65,82,82,79,87,83,45,
    77,111,118,101,32,70,52,45,68,101,108,76,110,32,70,53,45,83,119,97,112,85,112,32,70,54,45,83,119,97,112,68,
    119,32,67,82,45,69,100,105,116,32,69,83,67,45,81,117,105,116,32,67,84,82,76,95,69,45,69,120,105,116,0,0,
    84,65,66,45,67,111,110,102,105,103,32,65,82,82,79,87,83,45,77,111,118,101,32,67,82,45,68,101,108,47,65,112,
    112,77,111,100,117,108,101,32,70,52,45,68,101,108,85,116,105,108,32,69,83,67,45,81,117,105,116,32,67,84,82,76,
    95,69,45,69,120,105,116,0,37,124,42,46,42,115,0,0,72,73,84,32,75,69,89,32,0,0,0,0,37,115,0,0,
    0,0,0,0,0,0,0,0,101,110,116,101,114,32,109,111,100,117,108,101,32,110,97,109,101,32,116,111,32,97,112,112,
    101,110,100,0,37,115,46,99,111,100,0,0,0,0,0,0,34,37,115,34,58,32,37,37,115,0,0,0,37,115,0,0,
    34,37,115,34,58,32,98,117,115,121,44,32,99,97,110,32,110,111,116,32,98,101,32,101,120,99,108,117,100,101,100,0,
    0,0,0,0,37,100,0,0,101,110,116,101,114,32,115,116,97,99,107,32,119,111,114,100,32,115,105,122,101,0,0,0,
    0,0,0,0,37,115,32,37,115,0,0,0,101,110,116,101,114,32,117,116,105,108,32,110,97,109,101,32,38,32,97,114,
    103,117,109,101,110,116,115,0,39,35,0,0,111,35,0,0,218,35,0,0,212,38,0,0,196,38,0,0,196,38,0,0,
    196,38,0,0,160,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,174,38,0,0,196,38,0,0,196,38,0,0,
    196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,
    196,38,0,0,196,38,0,0,196,38,0,0,79,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,
    174,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,
    196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,
    196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,
    196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,
    196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,
    196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,
    196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,
    196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,
    196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,
    196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,
    196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,
    196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,
    84,38,0,0,107,38,0,0,151,38,0,0,142,38,0,0,94,38,0,0,118,38,0,0,133,38,0,0,137,38,0,0,
    196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,196,38,0,0,
    196,38,0,0,196,38,0,0,196,38,0,0,180,38,0,0,185,38,0,0,190,38,0,0,212,38,0,0,10,38,0,0,
    10,38,0,0,10,38,0,0,240,37,0,0,10,38,0,0,10,38,0,0,10,38,0,0,253,37,0,0,10,38,0,0,
    10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,
    10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,190,37,0,0,10,38,0,0,10,38,0,0,10,38,0,0,
    10,38,0,0,253,37,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,
    10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,
    10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,
    10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,
    10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,
    10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,
    10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,
    10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,
    10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,
    10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,
    10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,
    10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,
    10,38,0,0,195,37,0,0,203,37,0,0,231,37,0,0,219,37,0,0,199,37,0,0,215,37,0,0,207,37,0,0,
    211,37,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,
    10,38,0,0,10,38,0,0,10,38,0,0,10,38,0,0,3,38,0,0,37,115,46,37,115,0,0,0,99,117,116,0,
    37,99,92,110,0,0,0,0,37,115,46,37,115,0,0,0,114,0,0,0,37,115,83,89,83,84,69,77,46,66,79,79,
    84,0,0,0,37,115,47,83,89,83,84,69,77,46,66,79,79,84,0,0,119,0,0,0,103,101,116,95,97,116,116,114,
    115,0,0,0,110,111,110,101,32,98,111,111,116,32,102,105,108,101,32,34,37,115,34,32,105,110,111,100,101,35,49,92,
    110,0,0,0,99,111,112,121,32,98,111,111,116,97,98,108,101,32,115,121,115,116,101,109,32,116,111,32,34,37,115,34,
    63,32,0,0,99,117,116,0,37,115,46,37,115,0,0,0,114,0,0,0,114,119,0,0,102,105,108,101,32,34,37,115,
    34,32,105,115,32,110,111,116,32,108,101,103,97,108,32,100,101,118,105,99,101,92,110,0,102,105,108,101,32,34,37,115,
    34,32,108,111,110,103,101,114,32,116,104,101,110,32,52,75,66,92,110,0,99,111,112,121,32,99,111,108,100,32,98,111,
    111,116,101,114,32,34,37,115,34,32,116,111,32,100,101,118,105,99,101,32,34,37,115,34,63,32,0,0,105,99,101,32,
    98,111,111,116,101,114,32,34,37,115,34,32,108,111,110,103,101,114,32,116,104,101,110,32,52,75,66,92,110,0,0,0,
    87,65,82,78,73,78,71,33,32,78,111,32,103,108,111,98,97,108,32,100,97,116,97,32,111,114,32,105,109,112,111,114,
    116,32,105,110,32,73,67,69,32,98,111,111,116,101,114,33,92,110,92,110,0,0,0,0,105,99,101,32,98,111,111,116,
    101,114,32,34,37,115,46,98,111,111,116,34,32,37,100,44,37,48,51,100,32,98,121,116,101,115,92,110,0,0,0,0,
    37,115,46,37,115,0,0,0,99,111,100,0,114,0,0,0,0,0,0,0,114,119,0,0,102,105,108,101,32,34,37,115,
    34,32,105,115,32,110,111,116,32,108,101,103,97,108,32,100,101,118,105,99,101,92,110,0,37,115,0,0,37,115,46,37,
    115,0,0,0,119,0,0,0,102,105,108,101,32,34,37,115,34,32,108,111,110,103,101,114,32,116,104,101,110,32,52,75,
    66,92,110,0,0,0,0,0,99,111,112,121,32,105,99,101,32,98,111,111,116,101,114,32,34,37,115,46,98,111,111,116,
    34,32,116,111,32,100,101,118,105,99,101,32,34,37,115,34,63,32,0,0,32,32,34,99,111,110,102,105,103,34,32,32,
    115,121,115,116,101,109,32,99,111,110,102,105,103,117,114,97,116,105,111,110,32,117,116,105,108,105,116,121,32,112,114,111,
    103,114,97,109,32,32,32,40,99,41,32,75,82,79,78,79,83,92,110,0,117,115,97,103,101,58,92,110,0,0,0,0,
    32,32,32,99,111,110,102,105,103,32,45,109,32,91,45,99,118,93,32,115,121,115,116,101,109,95,110,97,109,101,32,123,
    99,111,100,101,115,125,32,91,99,112,117,61,78,93,32,91,115,116,97,99,107,61,78,93,32,91,82,69,83,61,78,93,
    92,110,0,0,32,32,32,99,111,110,102,105,103,32,45,99,32,91,45,118,93,32,32,115,121,115,116,101,109,95,110,97,
    109,101,32,123,99,111,100,101,115,125,32,91,99,112,117,61,78,93,92,110,0,0,0,0,32,32,32,99,111,110,102,105,
    103,32,45,114,32,91,45,118,93,32,32,115,121,115,116,101,109,95,110,97,109,101,92,110,0,0,0,0,32,32,32,99,
    111,110,102,105,103,32,45,108,32,32,32,32,32,32,32,115,121,115,116,101,109,95,110,97,109,101,92,110,0,0,0,0,
    32,32,32,99,111,110,102,105,103,32,45,82,32,32,32,32,32,32,32,115,121,115,116,101,109,95,110,97,109,101,92,110,
    0,0,0,0,92,110,0,0,32,32,32,99,111,110,102,105,103,32,45,98,32,32,98,111,111,116,95,100,101,118,105,99,
    101,95,114,111,111,116,95,100,105,114,101,99,116,111,114,121,32,115,121,115,116,101,109,95,110,97,109,101,92,110,0,0,
    32,32,32,99,111,110,102,105,103,32,45,66,32,32,98,111,111,116,95,100,101,118,105,99,101,32,32,99,111,108,100,95,
    98,111,111,116,101,114,95,110,97,109,101,92,110,0,0,0,32,32,32,99,111,110,102,105,103,32,45,73,32,91,98,111,
    111,116,95,100,101,118,105,99,101,93,32,105,99,101,95,98,111,111,116,101,114,95,110,97,109,101,92,110,0,0,0,0,
    92,110,0,0,32,32,32,45,99,32,99,111,110,102,105,103,117,114,97,116,101,32,115,121,115,116,101,109,46,99,110,102,
    32,102,105,108,101,32,119,105,116,104,32,102,111,108,108,111,119,105,110,103,32,115,121,110,116,97,120,58,92,110,0,0,
    32,32,32,32,32,123,32,91,32,34,91,34,115,116,107,34,93,34,32,93,32,117,116,105,108,32,91,32,97,114,103,115,
    32,93,32,91,32,34,38,34,32,93,32,125,92,110,92,110,0,0,0,0,32,32,32,99,112,117,32,45,32,118,101,114,
    115,105,111,110,32,111,102,32,105,110,115,116,114,117,99,116,105,111,110,32,115,101,116,32,40,48,44,49,44,50,41,92,
    110,92,110,0,32,32,32,82,69,83,32,45,32,114,101,115,101,114,118,101,115,32,78,32,119,111,114,100,115,32,102,114,
    111,109,32,97,100,100,114,101,115,115,32,48,65,48,104,92,110,0,0,0,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,76,
    101,111,112,111,108,100,44,32,77,97,114,32,48,54,32,57,49,92,110,0,115,116,97,99,107,0,0,0,99,112,117,0,
    103,101,116,95,112,97,116,104,115,40,34,37,115,34,41,58,32,37,37,115,59,32,34,46,34,32,119,105,108,108,32,98,
    101,32,117,115,101,100,32,105,110,115,116,101,97,100,32,105,116,92,110,0,0,0,0,0,99,110,102,0,0,0,0,0,
    87,46,0,0,158,45,0,0,100,1,0,0,109,1,0,0,166,1,0,0,186,1,0,0,241,1,0,0,39,2,0,0,
    60,4,0,0,64,2,0,0,81,4,0,0,216,4,0,0,42,5,0,0,11,5,0,0,49,6,0,0,221,5,0,0,
    40,7,0,0,49,8,0,0,64,8,0,0,83,8,0,0,103,8,0,0,185,8,0,0,235,8,0,0,84,9,0,0,
    108,9,0,0,135,9,0,0,15,10,0,0,129,10,0,0,189,10,0,0,190,11,0,0,41,13,0,0,125,15,0,0,
    234,15,0,0,6,17,0,0,196,18,0,0,231,17,0,0,104,18,0,0,194,20,0,0,229,20,0,0,101,21,0,0,
    1,21,0,0,25,21,0,0,65,21,0,0,157,21,0,0,64,22,0,0,212,21,0,0,228,24,0,0,67,25,0,0,
    120,25,0,0,104,26,0,0,191,26,0,0,41,27,0,0,75,37,0,0,116,27,0,0,149,27,0,0,215,27,0,0,
    254,27,0,0,34,28,0,0,102,28,0,0,189,28,0,0,224,28,0,0,16,29,0,0,112,29,0,0,157,29,0,0,
    216,29,0,0,97,30,0,0,131,30,0,0,181,30,0,0,121,31,0,0,8,31,0,0,182,31,0,0,250,31,0,0,
    40,32,0,0,33,36,0,0,81,32,0,0,128,32,0,0,11,33,0,0,223,34,0,0,10,35,0,0,65,36,0,0,
    163,36,0,0,7,37,0,0,234,38,0,0,118,39,0,0,170,39,0,0,54,41,0,0,186,43,0,0,135,42,0,0,
    180,42,0,0,16,0,0,0,12,0,0,0,15,0,0,0,160,0,0,0,11,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'config'; Path := Name+'.pas';
    Pool := 976; Procs := 89; Code := Procs;
    Multi := 3; Extra := 180;
    Globals := 52; SetLength(Imports,16);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 38;
    Imports[1].Target := 8;
    Imports[2].Target := 46;
    Imports[3].Target := 43;
    Imports[4].Target := 6;
    Imports[5].Target := 54;
    Imports[6].Target := 7;
    Imports[7].Target := 35;
    Imports[8].Target := 55;
    Imports[9].Target := 45;
    Imports[10].Target := 32;
    Imports[11].Target := 56;
    Imports[12].Target := 41;
    Imports[13].Target := 34;
    Imports[14].Target := 37;
    Imports[15].Target := 36;
  end end;

procedure Run292(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B356, B359, B361, B363;
  var v1: LongInt;
  begin
    case PC of
      356: goto B356;
      359: goto B359;
      361: goto B361;
      363: goto B363;
    else D.Trap('invalid continuation') end;
  B356:
    PC := 359;
    D.Invoke(D.Target(14),7);
    Exit;
  B359:
    v1 := D.Argument();
    if v1=0 then begin D.Step(363); goto B363 end else begin D.Step(361); goto B361 end;
  B361:
    D.Words[D.Global(7)] := 0;
    begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B365, B374, B394, B398, B415, B417, B421;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      365: goto B365;
      374: goto B374;
      394: goto B394;
      398: goto B398;
      415: goto B415;
      417: goto B417;
      421: goto B421;
    else D.Trap('invalid continuation') end;
  B365:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+38;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(398); goto B398 end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+39;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 394;
    D.Invoke(D.Target(4),13);
    Exit;
  B394:
    D.Release(2);
    begin D.Step(417); goto B417 end;
  B398:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+43;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 415;
    D.Invoke(D.Target(4),13);
    Exit;
  B415:
    D.Release(1);
    begin D.Step(417); goto B417 end;
  B417:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B421:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B422, B432, B441;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      422: goto B422;
      432: goto B432;
      441: goto B441;
    else D.Trap('invalid continuation') end;
  B422:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(1),8);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(441); goto B441 end else begin D.Step(432); goto B432 end;
  B432:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(31);
    PC := 441;
    D.Enter(3,D.Frame^);
    Exit;
  B441:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B442, B456, B481;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      442: goto B442;
      456: goto B456;
      481: goto B481;
    else D.Trap('invalid continuation') end;
  B442:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := v5 and (255);
    v7 := Ord(v6 = 2);
    if v7=0 then begin D.Step(481); goto B481 end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v8) + (v11));
    D.Words[D.Check(D.Frame^+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v13)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(Int64(v16)+0)] := v18;
    D.ReturnFrame();
    Exit;
  B481:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v6) + (v8));
    D.Words[D.Check(Int64(v1)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := -(1);
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B497, B505, B514, B520, B533, B543;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      497: goto B497;
      505: goto B505;
      514: goto B514;
      520: goto B520;
      533: goto B533;
      543: goto B543;
    else D.Trap('invalid continuation') end;
  B497:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(505); goto B505 end;
  B505:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    v4 := v3 and (255);
    if v4=0 then begin D.Step(520); goto B520 end else begin D.Step(514); goto B514 end;
  B514:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(505); goto B505 end;
  B520:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v4 and (255);
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(543); goto B543 end else begin D.Step(533); goto B533 end;
  B533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B543:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B551, B556, B561, B569, B574;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      551: goto B551;
      556: goto B556;
      561: goto B561;
      569: goto B569;
      574: goto B574;
    else D.Trap('invalid continuation') end;
  B551:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(556); goto B556 end;
  B556:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(574); goto B574 end else begin D.Step(561); goto B561 end;
  B561:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(574); goto B574 end else begin D.Step(569); goto B569 end;
  B569:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(556); goto B556 end;
  B574:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B576, B603, B609, B614, B644, B647, B649, B663, B665, B680, B688, B700, B704, B720, B727, B734, B740, B752, B761, B767, B779, B785, B793, B805, B807, B822, B834, B837, B856, B864, B889, B896, B901, B907, B919, B932, B944, B949, B955, B963, B964, B969, B976, B992, B1005, B1011, B1018, B1044, B1050, B1054, B1061, B1071, B1083;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      576: goto B576;
      603: goto B603;
      609: goto B609;
      614: goto B614;
      644: goto B644;
      647: goto B647;
      649: goto B649;
      663: goto B663;
      665: goto B665;
      680: goto B680;
      688: goto B688;
      700: goto B700;
      704: goto B704;
      720: goto B720;
      727: goto B727;
      734: goto B734;
      740: goto B740;
      752: goto B752;
      761: goto B761;
      767: goto B767;
      779: goto B779;
      785: goto B785;
      793: goto B793;
      805: goto B805;
      807: goto B807;
      822: goto B822;
      834: goto B834;
      837: goto B837;
      856: goto B856;
      864: goto B864;
      889: goto B889;
      896: goto B896;
      901: goto B901;
      907: goto B907;
      919: goto B919;
      932: goto B932;
      944: goto B944;
      949: goto B949;
      955: goto B955;
      963: goto B963;
      964: goto B964;
      969: goto B969;
      976: goto B976;
      992: goto B992;
      1005: goto B1005;
      1011: goto B1011;
      1018: goto B1018;
      1044: goto B1044;
      1050: goto B1050;
      1054: goto B1054;
      1061: goto B1061;
      1071: goto B1071;
      1083: goto B1083;
    else D.Trap('invalid continuation') end;
  B576:
    D.SaveValues();
    D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(31);
    PC := 603;
    D.IndirectCall();
    Exit;
  B603:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(614); goto B614 end else begin D.Step(609); goto B609 end;
  B609:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+16);
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  B614:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+46;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 644;
    D.Invoke(D.Target(3),4);
    Exit;
  B644:
    D.Release(3);
    PC := 647;
    D.Enter(2,D.Frame^);
    Exit;
  B647:
    v1 := D.Argument();
    if v1=0 then begin D.Step(665); goto B665 end else begin D.Step(649); goto B649 end;
  B649:
    v1 := D.Pool()+4;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 663;
    D.Invoke(D.Target(4),12);
    Exit;
  B663:
    D.Release(1);
    begin D.Step(665); goto B665 end;
  B665:
    v1 := D.Words[D.Global(14)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Pool()+48;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 680;
    D.Invoke(D.Target(1),63);
    Exit;
  B680:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(700); goto B700 end else begin D.Step(688); goto B688 end;
  B688:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+49;
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 700;
    D.Enter(3,D.Frame^);
    Exit;
  B700:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 704;
    D.Invoke(D.Target(1),18);
    Exit;
  B704:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := SarLongInt(v4,2 and 31);
    D.Words[D.Check(Int64(v2)+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (13));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+14)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 720;
    D.Invoke(D.Target(2),1);
    Exit;
  B720:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 727;
    D.Invoke(D.Target(9),3);
    Exit;
  B727:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 734;
    D.Invoke(D.Target(1),30);
    Exit;
  B734:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(752); goto B752 end else begin D.Step(740); goto B740 end;
  B740:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+34;
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 752;
    D.Enter(3,D.Frame^);
    Exit;
  B752:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := LongInt(Int64(v3) + (14));
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v4);
    PC := 761;
    D.Invoke(D.Target(1),24);
    Exit;
  B761:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(779); goto B779 end else begin D.Step(767); goto B767 end;
  B767:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+51;
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 779;
    D.Enter(3,D.Frame^);
    Exit;
  B779:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(807); goto B807 end else begin D.Step(785); goto B785 end;
  B785:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v2 <> v5);
    if v6=0 then begin D.Step(807); goto B807 end else begin D.Step(793); goto B793 end;
  B793:
    v1 := D.Pool()+53;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(139);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 805;
    D.Enter(3,D.Frame^);
    Exit;
  B805:
    begin D.Step(834); goto B834 end;
  B807:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (-16777216);
    v5 := LongInt(RolDWord(Cardinal(v4),8 and 31));
    v6 := D.Words[D.Global(13)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(834); goto B834 end else begin D.Step(822); goto B822 end;
  B822:
    v1 := D.Pool()+56;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(139);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 834;
    D.Enter(3,D.Frame^);
    Exit;
  B834:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(889); goto B889 end else begin D.Step(837); goto B837 end;
  B837:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := LongInt(Int64(v7) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 856;
    D.Invoke(D.Target(2),3);
    Exit;
  B856:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(Int64(v1)+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 864;
    D.Invoke(D.Target(9),5);
    Exit;
  B864:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Global(10)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+13)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := LongInt(Int64(v6) + (v9));
    D.Words[D.Check(Int64(v4)+(0))] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v11)+10)] := v12;
    v13 := D.Global(10);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+12)];
    v16 := LongInt(Int64(v15) + (1));
    Inc(D.Words[D.Check(v13)],v16);
    begin D.Step(896); goto B896 end;
  B889:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+11)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+12)] := v3;
    begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 901;
    D.Invoke(D.Target(1),3);
    Exit;
  B901:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(919); goto B919 end else begin D.Step(907); goto B907 end;
  B907:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+59;
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 919;
    D.Enter(3,D.Frame^);
    Exit;
  B919:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(D.Frame^+14)] := v3;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := D.Check(D.Frame^+15);
    v7 := D.Check(D.Frame^+17);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 932;
    D.Enter(5,D.Frame^);
    Exit;
  B932:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1071); goto B1071 end else begin D.Step(944); goto B944 end;
  B944:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 949;
    D.Enter(7,D.Frame^);
    Exit;
  B949:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(964); goto B964 end else begin D.Step(955); goto B955 end;
  B955:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(31);
    PC := 963;
    D.IndirectCall();
    Exit;
  B963:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(964); goto B964 end;
  B964:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1005); goto B1005 end else begin D.Step(969); goto B969 end;
  B969:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 976;
    D.Invoke(D.Target(2),1);
    Exit;
  B976:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v5);
    D.ResultWord(31);
    D.ResultWord(v6);
    D.ResultWord(31);
    PC := 992;
    D.Invoke(D.Target(3),3);
    Exit;
  B992:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v2)+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+16)] := 1;
    begin D.Step(1054); goto B1054 end;
  B1005:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1050); goto B1050 end else begin D.Step(1011); goto B1011 end;
  B1011:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1050); goto B1050 end else begin D.Step(1018); goto B1018 end;
  B1018:
    v1 := D.Pool()+61;
    v2 := D.Reserve(2);
    D.ResultWord(139);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v3)+1)] := v7;
    D.RestoreValues(v3);
    D.ResultWord(1);
    PC := 1044;
    D.Invoke(D.Target(4),13);
    Exit;
  B1044:
    D.Release(2);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1050:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+16);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1054); goto B1054 end;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Check(D.Frame^+15);
    v4 := D.Check(D.Frame^+17);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1061;
    D.Enter(6,D.Frame^);
    Exit;
  B1061:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(944); goto B944 end else begin D.Step(1071); goto B1071 end;
  B1071:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1083;
    D.Enter(8,D.Frame^);
    Exit;
  B1083:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1084, B1087, B1092, B1100, B1104;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1084: goto B1084;
      1087: goto B1087;
      1092: goto B1092;
      1100: goto B1100;
      1104: goto B1104;
    else D.Trap('invalid continuation') end;
  B1084:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    begin D.Step(1087); goto B1087 end;
  B1087:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1104); goto B1104 end else begin D.Step(1092); goto B1092 end;
  B1092:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1100;
    D.Enter(9,D.Frame^);
    Exit;
  B1100:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1087); goto B1087 end;
  B1104:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1105, B1116, B1117, B1127, B1156, B1161, B1167, B1170, B1186, B1188, B1195, B1204, B1217, B1222, B1230;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1105: goto B1105;
      1116: goto B1116;
      1117: goto B1117;
      1127: goto B1127;
      1156: goto B1156;
      1161: goto B1161;
      1167: goto B1167;
      1170: goto B1170;
      1186: goto B1186;
      1188: goto B1188;
      1195: goto B1195;
      1204: goto B1204;
      1217: goto B1217;
      1222: goto B1222;
      1230: goto B1230;
    else D.Trap('invalid continuation') end;
  B1105:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    if v3=0 then begin D.Step(1117); goto B1117 end else begin D.Step(1116); goto B1116 end;
  B1116:
    D.ReturnFrame();
    Exit;
  B1117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+9)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1127;
    D.Enter(5,D.Frame^);
    Exit;
  B1127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(2) + (v3));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (11));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+10)];
    D.Words[D.Check(Int64(v9)+(v7))] := v11;
    D.Words[D.Check(D.Frame^+8)] := 2;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+13)];
    v14 := D.Words[D.Check(Int64(v13)+8)];
    v15 := LongInt(Int64(v14) - (1));
    D.Words[D.Check(D.Frame^+11)] := v15;
    v16 := Ord(v15 >= 1);
    if v16=0 then begin D.Step(1204); goto B1204 end else begin D.Step(1156); goto B1156 end;
  B1156:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 1161;
    D.Enter(7,D.Frame^);
    Exit;
  B1161:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1170); goto B1170 end else begin D.Step(1167); goto B1167 end;
  B1167:
    D.Trap('TRAP 72');
    Exit;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    D.Words[D.Check(Int64(v5)+(v3))] := v7;
    v8 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(1188); goto B1188 end else begin D.Step(1186); goto B1186 end;
  B1186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1188;
    D.Enter(10,D.Frame^);
    Exit;
  B1188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Check(D.Frame^+10);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1195;
    D.Enter(6,D.Frame^);
    Exit;
  B1195:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1156); goto B1156 end else begin D.Step(1204); goto B1204 end;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    D.Words[D.Check(Int64(v5)+(v3))] := v7;
    v8 := D.Words[D.Global(6)];
    v9 := Ord(v8 = 2147483520);
    if v9=0 then begin D.Step(1222); goto B1222 end else begin D.Step(1217); goto B1217 end;
  B1217:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Global(5)] := v2;
    begin D.Step(1230); goto B1230 end;
  B1222:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Check(v2);
    if (1<0) or (1>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.Words[D.Check(Int64(v4)+(1))] := v6;
    begin D.Step(1230); goto B1230 end;
  B1230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Check(v2);
    if (1<0) or (1>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    D.Words[D.Check(Int64(v4)+(1))] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(6)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1240, B1259, B1264, B1286;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1240: goto B1240;
      1259: goto B1259;
      1264: goto B1264;
      1286: goto B1286;
    else D.Trap('invalid continuation') end;
  B1240:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Global(12)];
    v3 := LongInt(Int64(160) + (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    begin D.Step(1259); goto B1259 end;
  B1259:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1286); goto B1286 end else begin D.Step(1264); goto B1264 end;
  B1264:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v14;
    begin D.Step(1259); goto B1259 end;
  B1286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1291, B1301, B1320;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1291: goto B1291;
      1301: goto B1301;
      1320: goto B1320;
    else D.Trap('invalid continuation') end;
  B1291:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 3;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1301); goto B1301 end;
  B1301:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RolDWord(Cardinal(v1),8 and 31));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v4))];
    v7 := v2 or (v6);
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := Ord(v9 < v10);
    if v11=0 then begin D.Step(1301); goto B1301 end else begin D.Step(1320); goto B1320 end;
  B1320:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1322, B1329, B1391, B1416, B1443, B1469, B1496;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1322: goto B1322;
      1329: goto B1329;
      1391: goto B1391;
      1416: goto B1416;
      1443: goto B1443;
      1469: goto B1469;
      1496: goto B1496;
    else D.Trap('invalid continuation') end;
  B1322:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 1329;
    D.Invoke(D.Target(9),5);
    Exit;
  B1329:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+144)] := v2;
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (6));
    D.Words[D.Check(Int64(v3)+145)] := v5;
    v6 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v6)+146)] := 0;
    v7 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v7)+147)] := 0;
    v8 := D.Words[D.Global(15)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (11));
    D.Words[D.Check(Int64(v8)+148)] := v10;
    v11 := D.Words[D.Global(15)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Global(17)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := LongInt(Int64(v14) - (12));
    D.Words[D.Check(Int64(v11)+149)] := v15;
    v16 := D.Words[D.Global(16)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(Int64(v16)+0)] := v18;
    v19 := D.Words[D.Global(16)];
    D.ResultWord(v19);
    D.SaveValues();
    v20 := D.Reserve(4);
    D.Words[D.Check(Int64(v20)+0)] := 16;
    D.Words[D.Check(Int64(v20)+1)] := 132;
    D.Words[D.Check(Int64(v20)+2)] := 96;
    D.Words[D.Check(Int64(v20)+3)] := 181;
    D.ResultWord(v20);
    D.ResultWord(3);
    PC := 1391;
    D.Enter(13,D.Frame^);
    Exit;
  B1391:
    D.Release(4);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Global(16)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Reserve(4);
    D.Words[D.Check(Int64(v5)+0)] := 0;
    D.Words[D.Check(Int64(v5)+1)] := 164;
    D.Words[D.Check(Int64(v5)+2)] := 26;
    D.Words[D.Check(Int64(v5)+3)] := 1;
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 1416;
    D.Enter(13,D.Frame^);
    Exit;
  B1416:
    D.Release(4);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Global(16)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Reserve(4);
    D.Words[D.Check(Int64(v5)+0)] := 129;
    D.Words[D.Check(Int64(v5)+1)] := 181;
    D.Words[D.Check(Int64(v5)+2)] := 232;
    D.Words[D.Check(Int64(v5)+3)] := 232;
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 1443;
    D.Enter(13,D.Frame^);
    Exit;
  B1443:
    D.Release(4);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    v4 := D.Words[D.Global(16)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Reserve(4);
    D.Words[D.Check(Int64(v5)+0)] := 206;
    D.Words[D.Check(Int64(v5)+1)] := 177;
    D.Words[D.Check(Int64(v5)+2)] := 233;
    D.Words[D.Check(Int64(v5)+3)] := 1;
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 1469;
    D.Enter(13,D.Frame^);
    Exit;
  B1469:
    D.Release(4);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    v4 := D.Words[D.Global(16)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Reserve(4);
    D.Words[D.Check(Int64(v5)+0)] := 136;
    D.Words[D.Check(Int64(v5)+1)] := 31;
    D.Words[D.Check(Int64(v5)+2)] := 17;
    D.Words[D.Check(Int64(v5)+3)] := 255;
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 1496;
    D.Enter(13,D.Frame^);
    Exit;
  B1496:
    D.Release(4);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1501, B1548, B1584;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      1501: goto B1501;
      1548: goto B1548;
      1584: goto B1584;
    else D.Trap('invalid continuation') end;
  B1501:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    v10 := D.Check(Int64(v9)+16);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+13)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := LongInt(Int64(v10) + (v13));
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+13)];
    v17 := D.Words[D.Check(Int64(v16)+4)];
    v18 := LongInt(Int64(v14) + (v17));
    D.Words[D.Check(D.Frame^+6)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(Int64(v19)+13)];
    v21 := D.Words[D.Check(Int64(v20)+8)];
    v22 := LongInt(Int64(2) + (v21));
    D.Words[D.Check(D.Frame^+9)] := v22;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(Int64(v23)+13)];
    v25 := D.Words[D.Check(Int64(v24)+10)];
    v26 := LongInt(Int64(v25) - (1));
    D.Words[D.Check(D.Frame^+10)] := v26;
    v27 := Ord(v26 >= 0);
    if v27=0 then begin D.Step(1584); goto B1584 end else begin D.Step(1548); goto B1548 end;
  B1548:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (v5));
    v8 := LongInt(Int64(v4) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v3) + (v9));
    v11 := D.Check(v2);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v12)+(v10))] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    if (v17<0) or (v17>v18) then D.Trap('range');
    v19 := LongInt(Int64(v17) + (v17));
    v20 := LongInt(Int64(v16) + (v19));
    v21 := D.Words[D.Check(Int64(v20)+1)];
    Inc(D.Words[D.Check(v15)],v21);
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := LongInt(Int64(v22) + (1));
    D.Words[D.Check(D.Frame^+8)] := v23;
    v24 := D.Words[D.Check(D.Frame^+10)];
    v25 := Ord(v23 > v24);
    if v25=0 then begin D.Step(1548); goto B1548 end else begin D.Step(1584); goto B1584 end;
  B1584:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1585, B1592, B1595, B1602, B1619, B1624, B1631, B1636, B1640, B1645, B1657, B1662, B1664, B1669, B1705, B1712, B1715, B1735, B1740, B1751, B1756, B1758, B1763, B1767, B1774, B1777, B1787, B1792, B1800, B1805, B1809, B1815, B1818, B1826, B1831;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      1585: goto B1585;
      1592: goto B1592;
      1595: goto B1595;
      1602: goto B1602;
      1619: goto B1619;
      1624: goto B1624;
      1631: goto B1631;
      1636: goto B1636;
      1640: goto B1640;
      1645: goto B1645;
      1657: goto B1657;
      1662: goto B1662;
      1664: goto B1664;
      1669: goto B1669;
      1705: goto B1705;
      1712: goto B1712;
      1715: goto B1715;
      1735: goto B1735;
      1740: goto B1740;
      1751: goto B1751;
      1756: goto B1756;
      1758: goto B1758;
      1763: goto B1763;
      1767: goto B1767;
      1774: goto B1774;
      1777: goto B1777;
      1787: goto B1787;
      1792: goto B1792;
      1800: goto B1800;
      1805: goto B1805;
      1809: goto B1809;
      1815: goto B1815;
      1818: goto B1818;
      1826: goto B1826;
      1831: goto B1831;
    else D.Trap('invalid continuation') end;
  B1585:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1592;
    D.Enter(10,D.Frame^);
    Exit;
  B1592:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1595;
    D.Enter(11,D.Frame^);
    Exit;
  B1595:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v2);
    D.ResultWord(159);
    PC := 1602;
    D.Invoke(D.Target(9),5);
    Exit;
  B1602:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := 144;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v2)+1)] := 144;
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+132)] := v4;
    v5 := D.Words[D.Global(15)];
    D.ResultWord(v5);
    D.SaveValues();
    PC := 1619;
    D.Invoke(D.Target(13),1);
    Exit;
  B1619:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+140)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    PC := 1624;
    D.Enter(12,D.Frame^);
    Exit;
  B1624:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(17)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(1631); goto B1631 end;
  B1631:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1645); goto B1645 end else begin D.Step(1636); goto B1636 end;
  B1636:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1640;
    D.Enter(15,D.Frame^);
    Exit;
  B1640:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1631); goto B1631 end;
  B1645:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+133)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Global(15)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(640);
    PC := 1657;
    D.Invoke(D.Target(1),31);
    Exit;
  B1657:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1662;
    D.Enter(4,D.Frame^);
    Exit;
  B1662:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1664); goto B1664 end;
  B1664:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1756); goto B1756 end else begin D.Step(1669); goto B1669 end;
  B1669:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Int64(2) + (v5));
    v7 := D.Check(v2);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Global(10)];
    v10 := D.Check(Int64(v9)+16);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+13)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := LongInt(Int64(v10) + (v13));
    D.Words[D.Check(Int64(v8)+(v6))] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := LongInt(Int64(v15) + (11));
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(Int64(v17)+13)];
    v19 := D.Words[D.Check(Int64(v18)+8)];
    v20 := LongInt(Int64(2) + (v19));
    v21 := LongInt(Int64(v20) + (1));
    v22 := D.Check(v16);
    if (v21<0) or (v21>D.Words[D.Check(v22+1)]) then D.Trap('dynamic array range');
    v23 := D.Words[v22];
    v24 := D.Words[D.Global(10)];
    v25 := D.Check(Int64(v24)+16);
    D.Words[D.Check(Int64(v23)+(v21))] := v25;
    v26 := D.Words[D.Global(9)];
    D.ResultWord(v26);
    PC := 1705;
    D.Invoke(D.Target(1),17);
    Exit;
  B1705:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Argument();
    v5 := Ord(v4 <> v3);
    if v5=0 then begin D.Step(1715); goto B1715 end else begin D.Step(1712); goto B1712 end;
  B1712:
    D.Trap('TRAP 72');
    Exit;
  B1715:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    v3 := D.Global(10);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    Inc(D.Words[D.Check(v3)],v5);
    v6 := D.Words[D.Global(9)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+12)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := LongInt(Cardinal(v11) shl (2 and 31));
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 1735;
    D.Invoke(D.Target(1),31);
    Exit;
  B1735:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1740;
    D.Enter(4,D.Frame^);
    Exit;
  B1740:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1751;
    D.Invoke(D.Target(2),3);
    Exit;
  B1751:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1664); goto B1664 end;
  B1756:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1758); goto B1758 end;
  B1758:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1805); goto B1805 end else begin D.Step(1763); goto B1763 end;
  B1763:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 1767;
    D.Invoke(D.Target(1),17);
    Exit;
  B1767:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Argument();
    v5 := Ord(v4 <> v3);
    if v5=0 then begin D.Step(1777); goto B1777 end else begin D.Step(1774); goto B1774 end;
  B1774:
    D.Trap('TRAP 72');
    Exit;
  B1777:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1787;
    D.Invoke(D.Target(1),31);
    Exit;
  B1787:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1792;
    D.Enter(4,D.Frame^);
    Exit;
  B1792:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1800;
    D.Invoke(D.Target(2),2);
    Exit;
  B1800:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1758); goto B1758 end;
  B1805:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 1809;
    D.Invoke(D.Target(1),17);
    Exit;
  B1809:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(1818); goto B1818 end else begin D.Step(1815); goto B1815 end;
  B1815:
    D.Trap('TRAP 72');
    Exit;
  B1818:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(48);
    PC := 1826;
    D.Invoke(D.Target(1),31);
    Exit;
  B1826:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1831;
    D.Enter(4,D.Frame^);
    Exit;
  B1831:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1832, B1868, B1886, B1893, B1901, B1906, B1918, B1920, B1926, B1928, B1933, B1944, B1949, B1956, B1969, B1988, B1989, B1991, B2002, B2004, B2008, B2014, B2020, B2043, B2049, B2050, B2052, B2074, B2076, B2083, B2086, B2091, B2096;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1832: goto B1832;
      1868: goto B1868;
      1886: goto B1886;
      1893: goto B1893;
      1901: goto B1901;
      1906: goto B1906;
      1918: goto B1918;
      1920: goto B1920;
      1926: goto B1926;
      1928: goto B1928;
      1933: goto B1933;
      1944: goto B1944;
      1949: goto B1949;
      1956: goto B1956;
      1969: goto B1969;
      1988: goto B1988;
      1989: goto B1989;
      1991: goto B1991;
      2002: goto B2002;
      2004: goto B2004;
      2008: goto B2008;
      2014: goto B2014;
      2020: goto B2020;
      2043: goto B2043;
      2049: goto B2049;
      2050: goto B2050;
      2052: goto B2052;
      2074: goto B2074;
      2076: goto B2076;
      2083: goto B2083;
      2086: goto B2086;
      2091: goto B2091;
      2096: goto B2096;
    else D.Trap('invalid continuation') end;
  B1832:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 31;
    v6 := D.Pool()+67;
    D.ResultWord(v6);
    D.ResultWord(5);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Pool()+2;
    D.Words[D.Check(Int64(v7)+1)] := v9;
    D.RestoreValues(v7);
    D.ResultWord(1);
    PC := 1868;
    D.Invoke(D.Target(3),4);
    Exit;
  B1868:
    D.Release(4);
    v1 := D.Global(9);
    D.Store(v1);
    v2 := D.Words[D.Global(11)];
    v3 := D.Pool()+69;
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(32767);
    PC := 1886;
    D.Invoke(D.Target(1),2);
    Exit;
  B1886:
    D.Release(1);
    v1 := D.Pool()+26;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1893;
    D.Enter(4,D.Frame^);
    Exit;
  B1893:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 1901;
    D.Invoke(D.Target(1),28);
    Exit;
  B1901:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1906;
    D.Enter(4,D.Frame^);
    Exit;
  B1906:
    D.Words[D.Global(10)] := 160;
    v1 := D.Pool()+70;
    v2 := D.Global(12);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 1918;
    D.Invoke(D.Target(7),5);
    Exit;
  B1918:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1926); goto B1926 end else begin D.Step(1920); goto B1920 end;
  B1920:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(12)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Global(10)] := v3;
    begin D.Step(1928); goto B1928 end;
  B1926:
    D.Words[D.Global(12)] := 0;
    begin D.Step(1928); goto B1928 end;
  B1928:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1949); goto B1949 end else begin D.Step(1933); goto B1933 end;
  B1933:
    v1 := D.Pool()+71;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1944;
    D.Invoke(D.Target(4),12);
    Exit;
  B1944:
    D.ResultWord(132);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1949:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 1956;
    D.Invoke(D.Target(2),1);
    Exit;
  B1956:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1969;
    D.Invoke(D.Target(3),3);
    Exit;
  B1969:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+16)] := 0;
    v5 := D.Global(2);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Token(0,7);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    D.ResultWord(v7);
    PC := 1988;
    D.Enter(8,D.Frame^);
    Exit;
  B1988:
    PC := 1989;
    D.Enter(2,D.Frame^);
    Exit;
  B1989:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2002); goto B2002 end else begin D.Step(1991); goto B1991 end;
  B1991:
    v1 := D.Pool()+14;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2002;
    D.Invoke(D.Target(4),12);
    Exit;
  B2002:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2004;
    D.Enter(14,D.Frame^);
    Exit;
  B2004:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 2008;
    D.Invoke(D.Target(1),17);
    Exit;
  B2008:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2014;
    D.Invoke(D.Target(1),19);
    Exit;
  B2014:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2049); goto B2049 end else begin D.Step(2020); goto B2020 end;
  B2020:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+80;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 2043;
    D.Invoke(D.Target(4),13);
    Exit;
  B2043:
    D.Release(2);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2049:
    PC := 2050;
    D.Enter(2,D.Frame^);
    Exit;
  B2050:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2076); goto B2076 end else begin D.Step(2052); goto B2052 end;
  B2052:
    v1 := D.Pool()+85;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(11)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := SarLongInt(v4,10 and 31);
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := v6 and (1023);
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2074;
    D.Invoke(D.Target(4),12);
    Exit;
  B2074:
    D.Release(3);
    begin D.Step(2076); goto B2076 end;
  B2076:
    D.ResultWord(45);
    D.ResultWord(99);
    PC := 2083;
    D.Invoke(D.Target(7),3);
    Exit;
  B2083:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2096); goto B2096 end else begin D.Step(2086); goto B2086 end;
  B2086:
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 2091;
    D.Invoke(D.Target(1),3);
    Exit;
  B2091:
    v1 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2096;
    D.Enter(4,D.Frame^);
    Exit;
  B2096:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2097, B2106, B2111;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2097: goto B2097;
      2106: goto B2106;
      2111: goto B2111;
    else D.Trap('invalid continuation') end;
  B2097:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 2106;
    D.Invoke(D.Target(1),16);
    Exit;
  B2106:
    v1 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2111;
    D.Enter(4,D.Frame^);
    Exit;
  B2111:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2112, B2119, B2125, B2130;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2112: goto B2112;
      2119: goto B2119;
      2125: goto B2125;
      2130: goto B2130;
    else D.Trap('invalid continuation') end;
  B2112:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 2119;
    D.Enter(17,D.Frame^);
    Exit;
  B2119:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2125;
    D.Invoke(D.Target(1),30);
    Exit;
  B2125:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2130;
    D.Enter(4,D.Frame^);
    Exit;
  B2130:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2131, B2138, B2145, B2150;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2131: goto B2131;
      2138: goto B2138;
      2145: goto B2145;
      2150: goto B2150;
    else D.Trap('invalid continuation') end;
  B2131:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 2138;
    D.Enter(17,D.Frame^);
    Exit;
  B2138:
    v1 := D.Words[D.Global(9)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2145;
    D.Invoke(D.Target(1),31);
    Exit;
  B2145:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2150;
    D.Enter(4,D.Frame^);
    Exit;
  B2150:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2151, B2163, B2170, B2175, B2197, B2206, B2213, B2223, B2232;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2151: goto B2151;
      2163: goto B2163;
      2170: goto B2170;
      2175: goto B2175;
      2197: goto B2197;
      2206: goto B2206;
      2213: goto B2213;
      2223: goto B2223;
      2232: goto B2232;
    else D.Trap('invalid continuation') end;
  B2151:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    PC := 2163;
    D.Enter(17,D.Frame^);
    Exit;
  B2163:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 2170;
    D.Invoke(D.Target(1),30);
    Exit;
  B2170:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2175;
    D.Enter(4,D.Frame^);
    Exit;
  B2175:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+11)] := v8;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := LongInt(Int64(v10) - (1));
    D.Words[D.Check(D.Frame^+12)] := v11;
    v12 := Ord(v11 >= 0);
    if v12=0 then begin D.Step(2232); goto B2232 end else begin D.Step(2197); goto B2197 end;
  B2197:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2206;
    D.Enter(18,D.Frame^);
    Exit;
  B2206:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2213;
    D.Enter(18,D.Frame^);
    Exit;
  B2213:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2223;
    D.Enter(19,D.Frame^);
    Exit;
  B2223:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2197); goto B2197 end else begin D.Step(2232); goto B2232 end;
  B2232:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2233;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      2233: goto B2233;
    else D.Trap('invalid continuation') end;
  B2233:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(Int64(v3)+133)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v2)+133)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Global(15)];
    v9 := D.Words[D.Check(Int64(v8)+144)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v9) + (v10));
    D.Words[D.Check(Int64(v7)+144)] := v11;
    v12 := D.Words[D.Global(15)];
    v13 := D.Words[D.Global(15)];
    v14 := D.Words[D.Check(Int64(v13)+145)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := LongInt(Int64(v14) + (v15));
    D.Words[D.Check(Int64(v12)+145)] := v16;
    v17 := D.Words[D.Global(15)];
    v18 := D.Words[D.Global(15)];
    v19 := D.Words[D.Check(Int64(v18)+148)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := LongInt(Int64(v19) + (v20));
    D.Words[D.Check(Int64(v17)+148)] := v21;
    v22 := D.Words[D.Global(15)];
    v23 := D.Words[D.Global(15)];
    v24 := D.Words[D.Check(Int64(v23)+149)];
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := LongInt(Int64(v24) + (v25));
    D.Words[D.Check(Int64(v22)+149)] := v26;
    v27 := D.Words[D.Global(16)];
    v28 := D.Words[D.Global(16)];
    v29 := D.Words[D.Check(Int64(v28)+0)];
    v30 := D.Words[D.Check(D.Frame^+4)];
    v31 := LongInt(Int64(v29) + (v30));
    D.Words[D.Check(Int64(v27)+0)] := v31;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2283, B2294, B2297, B2304, B2327, B2334, B2341, B2349, B2352, B2361, B2366, B2369, B2377, B2381, B2384, B2387;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2283: goto B2283;
      2294: goto B2294;
      2297: goto B2297;
      2304: goto B2304;
      2327: goto B2327;
      2334: goto B2334;
      2341: goto B2341;
      2349: goto B2349;
      2352: goto B2352;
      2361: goto B2361;
      2366: goto B2366;
      2369: goto B2369;
      2377: goto B2377;
      2381: goto B2381;
      2384: goto B2384;
      2387: goto B2387;
    else D.Trap('invalid continuation') end;
  B2283:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Global(2)] := 2147483520;
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(Int64(v2)+132)];
    D.Words[D.Global(10)] := v3;
    begin D.Step(2294); goto B2294 end;
  B2294:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(2381); goto B2381 end else begin D.Step(2297); goto B2297 end;
  B2297:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 2304;
    D.Invoke(D.Target(2),1);
    Exit;
  B2304:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+13)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+11)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(2)] := v9;
    v10 := D.Words[D.Global(10)];
    v11 := D.Check(D.Frame^+6);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 2327;
    D.Enter(18,D.Frame^);
    Exit;
  B2327:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2334;
    D.Enter(18,D.Frame^);
    Exit;
  B2334:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2341;
    D.Enter(18,D.Frame^);
    Exit;
  B2341:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (15));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (15));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2349;
    D.Enter(18,D.Frame^);
    Exit;
  B2349:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2352;
    D.Enter(17,D.Frame^);
    Exit;
  B2352:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 2361;
    D.Invoke(D.Target(1),30);
    Exit;
  B2361:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2366;
    D.Enter(4,D.Frame^);
    Exit;
  B2366:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2377); goto B2377 end else begin D.Step(2369); goto B2369 end;
  B2369:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2377;
    D.Enter(20,D.Frame^);
    Exit;
  B2377:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(10)] := v1;
    begin D.Step(2294); goto B2294 end;
  B2381:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2387); goto B2387 end else begin D.Step(2384); goto B2384 end;
  B2384:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2387;
    D.Enter(21,D.Frame^);
    Exit;
  B2387:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2388, B2399, B2405, B2407, B2411;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2388: goto B2388;
      2399: goto B2399;
      2405: goto B2405;
      2407: goto B2407;
      2411: goto B2411;
    else D.Trap('invalid continuation') end;
  B2388:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2399;
    D.Enter(7,D.Frame^);
    Exit;
  B2399:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2407); goto B2407 end else begin D.Step(2405); goto B2405 end;
  B2405:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2407:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2411;
    D.Enter(7,D.Frame^);
    Exit;
  B2411:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2412, B2417, B2423, B2434, B2438;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2412: goto B2412;
      2417: goto B2417;
      2423: goto B2423;
      2434: goto B2434;
      2438: goto B2438;
    else D.Trap('invalid continuation') end;
  B2412:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(2417); goto B2417 end;
  B2417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(2438); goto B2438 end else begin D.Step(2423); goto B2423 end;
  B2423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 32);
    if v6=0 then begin D.Step(2438); goto B2438 end else begin D.Step(2434); goto B2434 end;
  B2434:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2417); goto B2417 end;
  B2438:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2439, B2448, B2457, B2459, B2463, B2478, B2482, B2487, B2495, B2497, B2501, B2504, B2523, B2529, B2531, B2537, B2542, B2544, B2558, B2564, B2574;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2439: goto B2439;
      2448: goto B2448;
      2457: goto B2457;
      2459: goto B2459;
      2463: goto B2463;
      2478: goto B2478;
      2482: goto B2482;
      2487: goto B2487;
      2495: goto B2495;
      2497: goto B2497;
      2501: goto B2501;
      2504: goto B2504;
      2523: goto B2523;
      2529: goto B2529;
      2531: goto B2531;
      2537: goto B2537;
      2542: goto B2542;
      2544: goto B2544;
      2558: goto B2558;
      2564: goto B2564;
      2574: goto B2574;
    else D.Trap('invalid continuation') end;
  B2439:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2457); goto B2457 end end else begin D.Step(2448); goto B2448 end;
  B2448:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 91);
    D.ResultWord(v6);
    begin D.Step(2457); goto B2457 end;
  B2457:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2463); goto B2463 end else begin D.Step(2459); goto B2459 end;
  B2459:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B2463:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Check(D.Frame^+8);
    v8 := D.Check(D.Frame^+9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2478;
    D.Invoke(D.Target(3),15);
    Exit;
  B2478:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2495); goto B2495 end end else begin D.Step(2482); goto B2482 end;
  B2482:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2495); goto B2495 end end else begin D.Step(2487); goto B2487 end;
  B2487:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 93);
    D.ResultWord(v5);
    begin D.Step(2495); goto B2495 end;
  B2495:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2531); goto B2531 end else begin D.Step(2497); goto B2497 end;
  B2497:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2504); goto B2504 end else begin D.Step(2501); goto B2501 end;
  B2501:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(2504); goto B2504 end;
  B2504:
    v1 := D.Pool()+89;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Store(v5);
    D.Store(32);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2523;
    D.Invoke(D.Target(4),12);
    Exit;
  B2523:
    D.Release(3);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2529:
    begin D.Step(2564); goto B2564 end;
  B2531:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2542); goto B2542 end end else begin D.Step(2537); goto B2537 end;
  B2537:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 64);
    D.ResultWord(v3);
    begin D.Step(2542); goto B2542 end;
  B2542:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2564); goto B2564 end else begin D.Step(2544); goto B2544 end;
  B2544:
    v1 := D.Pool()+100;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2558;
    D.Invoke(D.Target(4),12);
    Exit;
  B2558:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2564:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2574;
    D.Enter(24,D.Frame^);
    Exit;
  B2574:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2575, B2579, B2586, B2592, B2602, B2615, B2628, B2648, B2654, B2660, B2668, B2682, B2688;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2575: goto B2575;
      2579: goto B2579;
      2586: goto B2586;
      2592: goto B2592;
      2602: goto B2602;
      2615: goto B2615;
      2628: goto B2628;
      2648: goto B2648;
      2654: goto B2654;
      2660: goto B2660;
      2668: goto B2668;
      2682: goto B2682;
      2688: goto B2688;
    else D.Trap('invalid continuation') end;
  B2575:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(2579); goto B2579 end;
  B2579:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(2648); goto B2648 end else begin D.Step(2586); goto B2586 end;
  B2586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(2648); goto B2648 end else begin D.Step(2592); goto B2592 end;
  B2592:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    if v5=0 then begin D.Step(2648); goto B2648 end else begin D.Step(2602); goto B2602 end;
  B2602:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 32);
    if v6=0 then begin D.Step(2648); goto B2648 end else begin D.Step(2615); goto B2615 end;
  B2615:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 38);
    if v6=0 then begin D.Step(2648); goto B2648 end else begin D.Step(2628); goto B2628 end;
  B2628:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^-2)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v5,v7)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v9);
    v10 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v11)],1);
    begin D.Step(2579); goto B2579 end;
  B2648:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2668); goto B2668 end else begin D.Step(2654); goto B2654 end;
  B2654:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(2668); goto B2668 end else begin D.Step(2660); goto B2660 end;
  B2660:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B2668:
    v1 := D.Pool()+109;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2682;
    D.Invoke(D.Target(4),12);
    Exit;
  B2682:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2688:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2689, B2704, B2708, B2709, B2716, B2736, B2748;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2689: goto B2689;
      2704: goto B2704;
      2708: goto B2708;
      2709: goto B2709;
      2716: goto B2716;
      2736: goto B2736;
      2748: goto B2748;
    else D.Trap('invalid continuation') end;
  B2689:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v3,v5);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2704;
    D.Enter(23,D.Frame^);
    Exit;
  B2704:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2709); goto B2709 end else begin D.Step(2708); goto B2708 end;
  B2708:
    D.ReturnFrame();
    Exit;
  B2709:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 2716;
    D.Invoke(D.Target(2),1);
    Exit;
  B2716:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+9)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+15)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(31);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2736;
    D.Invoke(D.Target(3),3);
    Exit;
  B2736:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+16)] := 0;
    v2 := D.Global(3);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Token(0,23);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 2748;
    D.Enter(8,D.Frame^);
    Exit;
  B2748:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2749, B2772, B2780, B2796, B2804, B2811, B2816, B2822, B2832, B2836, B2839, B2844, B2854, B2865, B2871, B2893, B2907, B2918, B2935, B2949, B2959, B2973, B2978, B2984, B2987, B2992, B2994, B3005;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2749: goto B2749;
      2772: goto B2772;
      2780: goto B2780;
      2796: goto B2796;
      2804: goto B2804;
      2811: goto B2811;
      2816: goto B2816;
      2822: goto B2822;
      2832: goto B2832;
      2836: goto B2836;
      2839: goto B2839;
      2844: goto B2844;
      2854: goto B2854;
      2865: goto B2865;
      2871: goto B2871;
      2893: goto B2893;
      2907: goto B2907;
      2918: goto B2918;
      2935: goto B2935;
      2949: goto B2949;
      2959: goto B2959;
      2973: goto B2973;
      2978: goto B2978;
      2984: goto B2984;
      2987: goto B2987;
      2992: goto B2992;
      2994: goto B2994;
      3005: goto B3005;
    else D.Trap('invalid continuation') end;
  B2749:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v3,v5);
    v7 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Check(D.Frame^+11);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2772;
    D.Enter(24,D.Frame^);
    Exit;
  B2772:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2780;
    D.Enter(25,D.Frame^);
    Exit;
  B2780:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+11);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(D.Frame^+12);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(31);
    D.ResultWord(v6);
    PC := 2796;
    D.Enter(26,D.Frame^);
    Exit;
  B2796:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2804;
    D.Enter(24,D.Frame^);
    Exit;
  B2804:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 2811;
    D.Invoke(D.Target(3),7);
    Exit;
  B2811:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2816;
    D.Invoke(D.Target(3),1);
    Exit;
  B2816:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2832); goto B2832 end end else begin D.Step(2822); goto B2822 end;
  B2822:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 38);
    D.ResultWord(v6);
    begin D.Step(2832); goto B2832 end;
  B2832:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(2839); goto B2839 end else begin D.Step(2836); goto B2836 end;
  B2836:
    v1 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2839); goto B2839 end;
  B2839:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2865); goto B2865 end else begin D.Step(2844); goto B2844 end;
  B2844:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(2865); goto B2865 end else begin D.Step(2854); goto B2854 end;
  B2854:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v4 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v4)],1);
    begin D.Step(2839); goto B2839 end;
  B2865:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2871;
    D.Invoke(D.Target(2),1);
    Exit;
  B2871:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 2893;
    D.Invoke(D.Target(2),3);
    Exit;
  B2893:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v1)+3)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 2907;
    D.Invoke(D.Target(9),5);
    Exit;
  B2907:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v1)+3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(31);
    PC := 2918;
    D.Invoke(D.Target(3),3);
    Exit;
  B2918:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 2935;
    D.Invoke(D.Target(2),3);
    Exit;
  B2935:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v1)+5)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 2949;
    D.Invoke(D.Target(9),5);
    Exit;
  B2949:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v1)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2959;
    D.Invoke(D.Target(3),3);
    Exit;
  B2959:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2=0);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(31);
    PC := 2973;
    D.Enter(27,D.Frame^);
    Exit;
  B2973:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 2978;
    D.Enter(7,D.Frame^);
    Exit;
  B2978:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2987); goto B2987 end else begin D.Step(2984); goto B2984 end;
  B2984:
    D.Trap('TRAP 72');
    Exit;
  B2987:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(Int64(v1)+16);
    Inc(D.Words[D.Check(v2)],1);
    PC := 2992;
    D.Enter(2,D.Frame^);
    Exit;
  B2992:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3005); goto B3005 end else begin D.Step(2994); goto B2994 end;
  B2994:
    v1 := D.Pool()+14;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3005;
    D.Invoke(D.Target(4),12);
    Exit;
  B3005:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B3006, B3017, B3018, B3022, B3027, B3041, B3043, B3048, B3079, B3094, B3099, B3104, B3116, B3118, B3121, B3131, B3136, B3140, B3150, B3158, B3175, B3189, B3194, B3211, B3225, B3230, B3238, B3243, B3245, B3275, B3277, B3281, B3286, B3290, B3302, B3307, B3320, B3331, B3336, B3337, B3339, B3350, B3365, B3368;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      3006: goto B3006;
      3017: goto B3017;
      3018: goto B3018;
      3022: goto B3022;
      3027: goto B3027;
      3041: goto B3041;
      3043: goto B3043;
      3048: goto B3048;
      3079: goto B3079;
      3094: goto B3094;
      3099: goto B3099;
      3104: goto B3104;
      3116: goto B3116;
      3118: goto B3118;
      3121: goto B3121;
      3131: goto B3131;
      3136: goto B3136;
      3140: goto B3140;
      3150: goto B3150;
      3158: goto B3158;
      3175: goto B3175;
      3189: goto B3189;
      3194: goto B3194;
      3211: goto B3211;
      3225: goto B3225;
      3230: goto B3230;
      3238: goto B3238;
      3243: goto B3243;
      3245: goto B3245;
      3275: goto B3275;
      3277: goto B3277;
      3281: goto B3281;
      3286: goto B3286;
      3290: goto B3290;
      3302: goto B3302;
      3307: goto B3307;
      3320: goto B3320;
      3331: goto B3331;
      3336: goto B3336;
      3337: goto B3337;
      3339: goto B3339;
      3350: goto B3350;
      3365: goto B3365;
      3368: goto B3368;
    else D.Trap('invalid continuation') end;
  B3006:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3018); goto B3018 end else begin D.Step(3017); goto B3017 end;
  B3017:
    D.ReturnFrame();
    Exit;
  B3018:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3022); goto B3022 end;
  B3022:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3041); goto B3041 end else begin D.Step(3027); goto B3027 end;
  B3027:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(D.Frame^+6)] := v8;
    begin D.Step(3022); goto B3022 end;
  B3041:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3043); goto B3043 end;
  B3043:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3079); goto B3079 end else begin D.Step(3048); goto B3048 end;
  B3048:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v3) + (v7));
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := LongInt(Int64(v11) + (4));
    v13 := SarLongInt(v12,2 and 31);
    v14 := LongInt(Int64(v9) + (v13));
    v15 := LongInt(Int64(v14) + (1));
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+8)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    D.Words[D.Check(D.Frame^+7)] := v18;
    begin D.Step(3043); goto B3043 end;
  B3079:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+144)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    v8 := D.Check(Int64(v7)+48);
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 3094;
    D.Invoke(D.Target(1),21);
    Exit;
  B3094:
    v1 := D.Pool()+117;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 3099;
    D.Enter(4,D.Frame^);
    Exit;
  B3099:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3118); goto B3118 end else begin D.Step(3104); goto B3104 end;
  B3104:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Global(2)] := v3;
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    D.ResultWord(17);
    PC := 3116;
    D.Invoke(D.Target(2),2);
    Exit;
  B3116:
    begin D.Step(3099); goto B3099 end;
  B3118:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3121;
    D.Enter(22,D.Frame^);
    Exit;
  B3121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(10)] := v1;
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v2)+134)] := v3;
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3131); goto B3131 end;
  B3131:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3238); goto B3238 end else begin D.Step(3136); goto B3136 end;
  B3136:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3140;
    D.Enter(19,D.Frame^);
    Exit;
  B3140:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Global(10);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3150;
    D.Enter(19,D.Frame^);
    Exit;
  B3150:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3158;
    D.Enter(19,D.Frame^);
    Exit;
  B3158:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := SarLongInt(v7,2 and 31);
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 3175;
    D.Invoke(D.Target(1),31);
    Exit;
  B3175:
    v1 := D.Global(10);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    Inc(D.Words[D.Check(v1)],v5);
    v6 := D.Pool()+30;
    D.ResultWord(v6);
    D.ResultWord(5);
    PC := 3189;
    D.Enter(4,D.Frame^);
    Exit;
  B3189:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3194;
    D.Enter(19,D.Frame^);
    Exit;
  B3194:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := SarLongInt(v7,2 and 31);
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v9);
    PC := 3211;
    D.Invoke(D.Target(1),31);
    Exit;
  B3211:
    v1 := D.Global(10);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    Inc(D.Words[D.Check(v1)],v5);
    v6 := D.Pool()+30;
    D.ResultWord(v6);
    D.ResultWord(5);
    PC := 3225;
    D.Enter(4,D.Frame^);
    Exit;
  B3225:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3230;
    D.Enter(19,D.Frame^);
    Exit;
  B3230:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3131); goto B3131 end;
  B3238:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+131)] := v2;
    PC := 3243;
    D.Enter(2,D.Frame^);
    Exit;
  B3243:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3277); goto B3277 end else begin D.Step(3245); goto B3245 end;
  B3245:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+144)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Check(Int64(v3)+48);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Pool()+119;
    v6 := D.Reserve(0);
    v7 := D.Words[D.Global(11)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := SarLongInt(v8,10 and 31);
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := v10 and (1023);
    D.Store(v11);
    D.ResultWord(v5);
    D.ResultWord(15);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 3275;
    D.Invoke(D.Target(4),12);
    Exit;
  B3275:
    D.Release(3);
    begin D.Step(3277); goto B3277 end;
  B3277:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3281); goto B3281 end;
  B3281:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3336); goto B3336 end else begin D.Step(3286); goto B3286 end;
  B3286:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3290;
    D.Enter(19,D.Frame^);
    Exit;
  B3290:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 3302;
    D.Invoke(D.Target(1),31);
    Exit;
  B3302:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3307;
    D.Enter(4,D.Frame^);
    Exit;
  B3307:
    v1 := D.Global(10);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := LongInt(Int64(v3) + (1));
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+16)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 3320;
    D.Enter(19,D.Frame^);
    Exit;
  B3320:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3331;
    D.Invoke(D.Target(2),2);
    Exit;
  B3331:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3281); goto B3281 end;
  B3336:
    PC := 3337;
    D.Enter(2,D.Frame^);
    Exit;
  B3337:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3350); goto B3350 end else begin D.Step(3339); goto B3339 end;
  B3339:
    v1 := D.Pool()+14;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3350;
    D.Invoke(D.Target(4),12);
    Exit;
  B3350:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+135)] := v2;
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v3)+139)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(15)];
    v7 := D.Words[D.Check(Int64(v6)+144)];
    v8 := Ord(v5 <> v7);
    if v8=0 then begin D.Step(3368); goto B3368 end else begin D.Step(3365); goto B3365 end;
  B3365:
    D.Trap('TRAP 72');
    Exit;
  B3368:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3369, B3400, B3405, B3413, B3418, B3426, B3431, B3441, B3446, B3454, B3459, B3465, B3473, B3479, B3486, B3492, B3494, B3500, B3505, B3518, B3532, B3539, B3547, B3552, B3557, B3564, B3570, B3572, B3578, B3583, B3589, B3594, B3600, B3609, B3613, B3618, B3623, B3628, B3629, B3634, B3644, B3646, B3656, B3659, B3665, B3670, B3679, B3687, B3707, B3721, B3726, B3740, B3760, B3774, B3779, B3794, B3806, B3816, B3824, B3827, B3832, B3840, B3845, B3852, B3861, B3866, B3878, B3886, B3896, B3901, B3909, B3914, B3949, B3954, B3959, B3964;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3369: goto B3369;
      3400: goto B3400;
      3405: goto B3405;
      3413: goto B3413;
      3418: goto B3418;
      3426: goto B3426;
      3431: goto B3431;
      3441: goto B3441;
      3446: goto B3446;
      3454: goto B3454;
      3459: goto B3459;
      3465: goto B3465;
      3473: goto B3473;
      3479: goto B3479;
      3486: goto B3486;
      3492: goto B3492;
      3494: goto B3494;
      3500: goto B3500;
      3505: goto B3505;
      3518: goto B3518;
      3532: goto B3532;
      3539: goto B3539;
      3547: goto B3547;
      3552: goto B3552;
      3557: goto B3557;
      3564: goto B3564;
      3570: goto B3570;
      3572: goto B3572;
      3578: goto B3578;
      3583: goto B3583;
      3589: goto B3589;
      3594: goto B3594;
      3600: goto B3600;
      3609: goto B3609;
      3613: goto B3613;
      3618: goto B3618;
      3623: goto B3623;
      3628: goto B3628;
      3629: goto B3629;
      3634: goto B3634;
      3644: goto B3644;
      3646: goto B3646;
      3656: goto B3656;
      3659: goto B3659;
      3665: goto B3665;
      3670: goto B3670;
      3679: goto B3679;
      3687: goto B3687;
      3707: goto B3707;
      3721: goto B3721;
      3726: goto B3726;
      3740: goto B3740;
      3760: goto B3760;
      3774: goto B3774;
      3779: goto B3779;
      3794: goto B3794;
      3806: goto B3806;
      3816: goto B3816;
      3824: goto B3824;
      3827: goto B3827;
      3832: goto B3832;
      3840: goto B3840;
      3845: goto B3845;
      3852: goto B3852;
      3861: goto B3861;
      3866: goto B3866;
      3878: goto B3878;
      3886: goto B3886;
      3896: goto B3896;
      3901: goto B3901;
      3909: goto B3909;
      3914: goto B3914;
      3949: goto B3949;
      3954: goto B3954;
      3959: goto B3959;
      3964: goto B3964;
    else D.Trap('invalid continuation') end;
  B3369:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v3 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := D.Global(9);
    v5 := D.Words[D.Global(11)];
    v6 := D.Pool()+123;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(31);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 3400;
    D.Invoke(D.Target(1),1);
    Exit;
  B3400:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3405;
    D.Enter(4,D.Frame^);
    Exit;
  B3405:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 3413;
    D.Invoke(D.Target(1),28);
    Exit;
  B3413:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 3418;
    D.Enter(4,D.Frame^);
    Exit;
  B3418:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(640);
    PC := 3426;
    D.Invoke(D.Target(1),30);
    Exit;
  B3426:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3431;
    D.Enter(4,D.Frame^);
    Exit;
  B3431:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(Int64(v2)+144)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 3441;
    D.Invoke(D.Target(1),16);
    Exit;
  B3441:
    v1 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3446;
    D.Enter(4,D.Frame^);
    Exit;
  B3446:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(48);
    PC := 3454;
    D.Invoke(D.Target(1),30);
    Exit;
  B3454:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3459;
    D.Enter(4,D.Frame^);
    Exit;
  B3459:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+134)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3473); goto B3473 end else begin D.Step(3465); goto B3465 end;
  B3465:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+144)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(3479); goto B3479 end;
  B3473:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+134)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(3479); goto B3479 end;
  B3479:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 32768);
    if v2=0 then begin D.Step(3492); goto B3492 end else begin D.Step(3486); goto B3486 end;
  B3486:
    D.Words[D.Check(D.Frame^+7)] := 32768;
    begin D.Step(3494); goto B3494 end;
  B3492:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3494); goto B3494 end;
  B3494:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3500;
    D.Invoke(D.Target(1),16);
    Exit;
  B3500:
    v1 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3505;
    D.Enter(4,D.Frame^);
    Exit;
  B3505:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 3518;
    D.Invoke(D.Target(2),3);
    Exit;
  B3518:
    v1 := D.Check(D.Frame^+5);
    D.Store(v1);
    v2 := D.Words[D.Global(11)];
    v3 := D.Pool()+124;
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v4);
    PC := 3532;
    D.Invoke(D.Target(1),2);
    Exit;
  B3532:
    D.Release(1);
    v1 := D.Pool()+26;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 3539;
    D.Enter(4,D.Frame^);
    Exit;
  B3539:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 3547;
    D.Invoke(D.Target(1),28);
    Exit;
  B3547:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 3552;
    D.Enter(4,D.Frame^);
    Exit;
  B3552:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3600); goto B3600 end else begin D.Step(3557); goto B3557 end;
  B3557:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(3570); goto B3570 end else begin D.Step(3564); goto B3564 end;
  B3564:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3572); goto B3572 end;
  B3570:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3572); goto B3572 end;
  B3572:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3578;
    D.Invoke(D.Target(1),30);
    Exit;
  B3578:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3583;
    D.Enter(4,D.Frame^);
    Exit;
  B3583:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3589;
    D.Invoke(D.Target(1),31);
    Exit;
  B3589:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3594;
    D.Enter(4,D.Frame^);
    Exit;
  B3594:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(3552); goto B3552 end;
  B3600:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3609;
    D.Invoke(D.Target(2),3);
    Exit;
  B3609:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3629); goto B3629 end else begin D.Step(3613); goto B3613 end;
  B3613:
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 3618;
    D.Invoke(D.Target(1),3);
    Exit;
  B3618:
    v1 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3623;
    D.Enter(4,D.Frame^);
    Exit;
  B3623:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(9)] := v1;
    D.ResultWord(0);
    PC := 3628;
    D.Enter(17,D.Frame^);
    Exit;
  B3628:
    D.ReturnFrame();
    Exit;
  B3629:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+134)];
    if v2=0 then begin D.Step(3644); goto B3644 end else begin D.Step(3634); goto B3634 end;
  B3634:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+134)];
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(Int64(v3)+144)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+13)] := v5;
    begin D.Step(3646); goto B3646 end;
  B3644:
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(3646); goto B3646 end;
  B3646:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 131;
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(131);
    D.ResultWord(v1);
    PC := 3656;
    D.Enter(18,D.Frame^);
    Exit;
  B3656:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3806); goto B3806 end else begin D.Step(3659); goto B3659 end;
  B3659:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 3665;
    D.Invoke(D.Target(2),1);
    Exit;
  B3665:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3670;
    D.Enter(18,D.Frame^);
    Exit;
  B3670:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3679;
    D.Enter(18,D.Frame^);
    Exit;
  B3679:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3687;
    D.Enter(18,D.Frame^);
    Exit;
  B3687:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 3707;
    D.Invoke(D.Target(2),3);
    Exit;
  B3707:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Cardinal(v7) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 3721;
    D.Invoke(D.Target(1),30);
    Exit;
  B3721:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3726;
    D.Enter(4,D.Frame^);
    Exit;
  B3726:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Check(D.Frame^+9);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3740;
    D.Enter(18,D.Frame^);
    Exit;
  B3740:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 3760;
    D.Invoke(D.Target(2),3);
    Exit;
  B3760:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Cardinal(v7) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 3774;
    D.Invoke(D.Target(1),30);
    Exit;
  B3774:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3779;
    D.Enter(4,D.Frame^);
    Exit;
  B3779:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := LongInt(Int64(v7) + (6));
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3794;
    D.Enter(18,D.Frame^);
    Exit;
  B3794:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Global(4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(3656); goto B3656 end;
  B3806:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 135;
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(135);
    D.ResultWord(v1);
    PC := 3816;
    D.Enter(18,D.Frame^);
    Exit;
  B3816:
    D.Words[D.Check(D.Frame^+7)] := 139;
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(139);
    D.ResultWord(v1);
    PC := 3824;
    D.Enter(18,D.Frame^);
    Exit;
  B3824:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3949); goto B3949 end else begin D.Step(3827); goto B3827 end;
  B3827:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3832;
    D.Enter(18,D.Frame^);
    Exit;
  B3832:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 3840;
    D.Invoke(D.Target(1),30);
    Exit;
  B3840:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3845;
    D.Enter(4,D.Frame^);
    Exit;
  B3845:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 3852;
    D.Invoke(D.Target(2),1);
    Exit;
  B3852:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 3861;
    D.Invoke(D.Target(1),30);
    Exit;
  B3861:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3866;
    D.Enter(4,D.Frame^);
    Exit;
  B3866:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (2));
    D.Words[D.Check(Int64(v1)+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v7);
    PC := 3878;
    D.Enter(17,D.Frame^);
    Exit;
  B3878:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3886;
    D.Invoke(D.Target(2),1);
    Exit;
  B3886:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 3896;
    D.Invoke(D.Target(1),30);
    Exit;
  B3896:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3901;
    D.Enter(4,D.Frame^);
    Exit;
  B3901:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 3909;
    D.Invoke(D.Target(1),30);
    Exit;
  B3909:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3914;
    D.Enter(4,D.Frame^);
    Exit;
  B3914:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v5)+9)] := 0;
    v6 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v6)+10)] := 0;
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v7)+15)] := v9;
    v10 := D.Words[D.Check(D.Frame^+15)];
    v11 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Global(3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v14;
    begin D.Step(3824); goto B3824 end;
  B3949:
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 3954;
    D.Invoke(D.Target(1),3);
    Exit;
  B3954:
    v1 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3959;
    D.Enter(4,D.Frame^);
    Exit;
  B3959:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    PC := 3964;
    D.Enter(22,D.Frame^);
    Exit;
  B3964:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3965, B3985, B3992, B4015, B4029, B4039, B4054, B4068;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3965: goto B3965;
      3985: goto B3985;
      3992: goto B3992;
      4015: goto B4015;
      4029: goto B4029;
      4039: goto B4039;
      4054: goto B4054;
      4068: goto B4068;
    else D.Trap('invalid continuation') end;
  B3965:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v3,v5);
    v7 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3985;
    D.Invoke(D.Target(3),1);
    Exit;
  B3985:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 3992;
    D.Invoke(D.Target(2),1);
    Exit;
  B3992:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+6)] := 1;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := LongInt(Int64(v4) + (1));
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 4015;
    D.Invoke(D.Target(2),3);
    Exit;
  B4015:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v1)+3)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 4029;
    D.Invoke(D.Target(9),5);
    Exit;
  B4029:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v1)+3)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4039;
    D.Invoke(D.Target(3),3);
    Exit;
  B4039:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 4054;
    D.Invoke(D.Target(2),3);
    Exit;
  B4054:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v1)+5)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 4068;
    D.Invoke(D.Target(9),5);
    Exit;
  B4068:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(4)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B4074, B4118, B4132, B4138, B4149, B4162, B4167, B4174, B4178, B4184, B4195, B4200, B4206, B4217, B4230, B4232, B4237, B4247, B4252, B4267, B4275, B4291, B4292, B4294, B4308, B4310, B4320, B4324, B4326, B4330, B4339, B4348, B4357;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4074: goto B4074;
      4118: goto B4118;
      4132: goto B4132;
      4138: goto B4138;
      4149: goto B4149;
      4162: goto B4162;
      4167: goto B4167;
      4174: goto B4174;
      4178: goto B4178;
      4184: goto B4184;
      4195: goto B4195;
      4200: goto B4200;
      4206: goto B4206;
      4217: goto B4217;
      4230: goto B4230;
      4232: goto B4232;
      4237: goto B4237;
      4247: goto B4247;
      4252: goto B4252;
      4267: goto B4267;
      4275: goto B4275;
      4291: goto B4291;
      4292: goto B4292;
      4294: goto B4294;
      4308: goto B4308;
      4310: goto B4310;
      4320: goto B4320;
      4324: goto B4324;
      4326: goto B4326;
      4330: goto B4330;
      4339: goto B4339;
      4348: goto B4348;
      4357: goto B4357;
    else D.Trap('invalid continuation') end;
  B4074:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+15)] := v6;
    v7 := D.Reserve(2);
    v8 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    D.Words[D.Check(Int64(v7)+0)] := 31;
    v9 := D.Pool()+125;
    D.ResultWord(v9);
    D.ResultWord(6);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+15)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 4118;
    D.Invoke(D.Target(3),4);
    Exit;
  B4118:
    D.Release(3);
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Pool()+127;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 4132;
    D.Invoke(D.Target(1),1);
    Exit;
  B4132:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4149); goto B4149 end else begin D.Step(4138); goto B4138 end;
  B4138:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+24;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 4149;
    D.Enter(3,D.Frame^);
    Exit;
  B4149:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 4162;
    D.Invoke(D.Target(1),18);
    Exit;
  B4162:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(1);
    PC := 4167;
    D.Invoke(D.Target(2),3);
    Exit;
  B4167:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 4174;
    D.Invoke(D.Target(1),18);
    Exit;
  B4174:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4178;
    D.Invoke(D.Target(1),30);
    Exit;
  B4178:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4195); goto B4195 end else begin D.Step(4184); goto B4184 end;
  B4184:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+34;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 4195;
    D.Enter(3,D.Frame^);
    Exit;
  B4195:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4200;
    D.Invoke(D.Target(1),3);
    Exit;
  B4200:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4217); goto B4217 end else begin D.Step(4206); goto B4206 end;
  B4206:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+32;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 4217;
    D.Enter(3,D.Frame^);
    Exit;
  B4217:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(4230); goto B4230 end;
  B4230:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(4232); goto B4232 end;
  B4232:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4252); goto B4252 end else begin D.Step(4237); goto B4237 end;
  B4237:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 30);
    if v5=0 then begin D.Step(4252); goto B4252 end else begin D.Step(4247); goto B4247 end;
  B4247:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4232); goto B4232 end;
  B4252:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Check(D.Frame^+9);
    v6 := D.Check(D.Frame^+10);
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 4267;
    D.Invoke(D.Target(2),3);
    Exit;
  B4267:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4275;
    D.Invoke(D.Target(9),2);
    Exit;
  B4275:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    v5 := D.Pool()+128;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(4330); goto B4330 end else begin D.Step(4291); goto B4291 end;
  B4291:
    PC := 4292;
    D.Enter(2,D.Frame^);
    Exit;
  B4292:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4310); goto B4310 end else begin D.Step(4294); goto B4294 end;
  B4294:
    v1 := D.Pool()+129;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4308;
    D.Invoke(D.Target(4),12);
    Exit;
  B4308:
    D.Release(2);
    begin D.Step(4310); goto B4310 end;
  B4310:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3 <> 36);
    if v4=0 then begin D.Step(4326); goto B4326 end else begin D.Step(4320); goto B4320 end;
  B4320:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4324;
    D.Enter(28,D.Frame^);
    Exit;
  B4324:
    begin D.Step(4330); goto B4330 end;
  B4326:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4330;
    D.Enter(31,D.Frame^);
    Exit;
  B4330:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4230); goto B4230 end else begin D.Step(4339); goto B4339 end;
  B4339:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 4348;
    D.Invoke(D.Target(2),3);
    Exit;
  B4348:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 4357;
    D.Invoke(D.Target(2),3);
    Exit;
  B4357:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B4358, B4396, B4405, B4408, B4411, B4416, B4426, B4428, B4431, B4450, B4454, B4465, B4466, B4468, B4492, B4494, B4511, B4520, B4522, B4525, B4533, B4538, B4543, B4551, B4556, B4567, B4572, B4577, B4582;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4358: goto B4358;
      4396: goto B4396;
      4405: goto B4405;
      4408: goto B4408;
      4411: goto B4411;
      4416: goto B4416;
      4426: goto B4426;
      4428: goto B4428;
      4431: goto B4431;
      4450: goto B4450;
      4454: goto B4454;
      4465: goto B4465;
      4466: goto B4466;
      4468: goto B4468;
      4492: goto B4492;
      4494: goto B4494;
      4511: goto B4511;
      4520: goto B4520;
      4522: goto B4522;
      4525: goto B4525;
      4533: goto B4533;
      4538: goto B4538;
      4543: goto B4543;
      4551: goto B4551;
      4556: goto B4556;
      4567: goto B4567;
      4572: goto B4572;
      4577: goto B4577;
      4582: goto B4582;
    else D.Trap('invalid continuation') end;
  B4358:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 31;
    v5 := D.Pool()+132;
    D.ResultWord(v5);
    D.ResultWord(5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Pool()+2;
    D.Words[D.Check(Int64(v6)+1)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(1);
    PC := 4396;
    D.Invoke(D.Target(3),4);
    Exit;
  B4396:
    D.Release(4);
    D.ResultWord(45);
    D.ResultWord(109);
    PC := 4405;
    D.Invoke(D.Target(7),3);
    Exit;
  B4405:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4411); goto B4411 end else begin D.Step(4408); goto B4408 end;
  B4408:
    D.ResultWord(0);
    PC := 4411;
    D.Enter(30,D.Frame^);
    Exit;
  B4411:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+134)];
    if v2=0 then begin D.Step(4426); goto B4426 end else begin D.Step(4416); goto B4416 end;
  B4416:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+134)];
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(Int64(v3)+144)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(4428); goto B4428 end;
  B4426:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(4428); goto B4428 end;
  B4428:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4431;
    D.Enter(22,D.Frame^);
    Exit;
  B4431:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+134)] := 0;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v2)+131)] := 0;
    v3 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v3)+135)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=0 then begin D.Step(4520); goto B4520 end else begin D.Step(4450); goto B4450 end;
  B4450:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4454;
    D.Enter(32,D.Frame^);
    Exit;
  B4454:
    D.Words[D.Check(D.Frame^+9)] := 1;
    v1 := D.ExternalWord(D.Target(7),3);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(4520); goto B4520 end else begin D.Step(4465); goto B4465 end;
  B4465:
    PC := 4466;
    D.Enter(2,D.Frame^);
    Exit;
  B4466:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4494); goto B4494 end else begin D.Step(4468); goto B4468 end;
  B4468:
    v1 := D.Pool()+134;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(7),2);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.ExternalWord(D.Target(7),3);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v4));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4492;
    D.Invoke(D.Target(4),12);
    Exit;
  B4492:
    D.Release(1);
    begin D.Step(4494); goto B4494 end;
  B4494:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.ExternalWord(D.Target(7),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4511;
    D.Enter(27,D.Frame^);
    Exit;
  B4511:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4465); goto B4465 end else begin D.Step(4520); goto B4520 end;
  B4520:
    PC := 4522;
    D.Enter(29,D.Frame^);
    Exit;
  B4522:
    D.ResultWord(0);
    PC := 4525;
    D.Enter(17,D.Frame^);
    Exit;
  B4525:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(640);
    PC := 4533;
    D.Invoke(D.Target(1),31);
    Exit;
  B4533:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 4538;
    D.Enter(4,D.Frame^);
    Exit;
  B4538:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+144)];
    D.ResultWord(v2);
    PC := 4543;
    D.Enter(17,D.Frame^);
    Exit;
  B4543:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(48);
    PC := 4551;
    D.Invoke(D.Target(1),31);
    Exit;
  B4551:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 4556;
    D.Enter(4,D.Frame^);
    Exit;
  B4556:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(Int64(v2)+144)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := D.Check(Int64(v4)+48);
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4567;
    D.Invoke(D.Target(1),19);
    Exit;
  B4567:
    v1 := D.Pool()+139;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 4572;
    D.Enter(4,D.Frame^);
    Exit;
  B4572:
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 4577;
    D.Invoke(D.Target(1),3);
    Exit;
  B4577:
    v1 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 4582;
    D.Enter(4,D.Frame^);
    Exit;
  B4582:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B4583, B4608, B4637, B4662, B4691, B4709;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4583: goto B4583;
      4608: goto B4608;
      4637: goto B4637;
      4662: goto B4662;
      4691: goto B4691;
      4709: goto B4709;
    else D.Trap('invalid continuation') end;
  B4583:
    D.Reserve(6);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Check(D.Frame^+6);
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Check(D.Frame^+5);
    v7 := D.Check(D.Frame^+4);
    v8 := D.Check(D.Frame^+7);
    v9 := D.Check(D.Frame^+8);
    v10 := D.Check(D.Frame^+9);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4608;
    D.Invoke(D.Target(13),9);
    Exit;
  B4608:
    D.Release(2);
    v1 := D.Pool()+140;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) - (1900));
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v9);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 4637;
    D.Invoke(D.Target(4),12);
    Exit;
  B4637:
    D.Release(6);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Check(D.Frame^+6);
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Check(D.Frame^+5);
    v7 := D.Check(D.Frame^+4);
    v8 := D.Check(D.Frame^+7);
    v9 := D.Check(D.Frame^+8);
    v10 := D.Check(D.Frame^+9);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4662;
    D.Invoke(D.Target(13),9);
    Exit;
  B4662:
    D.Release(2);
    v1 := D.Pool()+148;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) - (1900));
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v9);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 4691;
    D.Invoke(D.Target(4),12);
    Exit;
  B4691:
    D.Release(6);
    v1 := D.Pool()+156;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4709;
    D.Invoke(D.Target(4),12);
    Exit;
  B4709:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B4712, B4739, B4787, B4801;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4712: goto B4712;
      4739: goto B4739;
      4787: goto B4787;
      4801: goto B4801;
    else D.Trap('invalid continuation') end;
  B4712:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Check(D.Frame^+5);
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Check(D.Frame^+6);
    v7 := D.Check(D.Frame^+7);
    v8 := D.Check(D.Frame^+8);
    v9 := D.Check(D.Frame^+9);
    v10 := D.Check(D.Frame^+10);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4739;
    D.Invoke(D.Target(13),9);
    Exit;
  B4739:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := KronosDivide(v1,100,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 47;
    v6 := D.Pool()+159;
    D.ResultWord(v6);
    D.ResultWord(43);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v7)+5)] := v13;
    D.RestoreValues(v7);
    D.ResultWord(5);
    PC := 4787;
    D.Invoke(D.Target(3),4);
    Exit;
  B4787:
    D.Release(8);
    v1 := D.Pool()+170;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4801;
    D.Invoke(D.Target(4),12);
    Exit;
  B4801:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B4804, B4859, B4873, B4878, B4886, B4891, B4903, B4913, B4916, B4924, B4927, B4932, B4939, B4946, B4952, B4959, B4964, B4967, B4974, B4979, B4981, B4983, B4993, B5007, B5039, B5042, B5047, B5055, B5063, B5077, B5089, B5094, B5107, B5121, B5135, B5140, B5154, B5197, B5203, B5212, B5221, B5235, B5245, B5253, B5256, B5261, B5268, B5273, B5280, B5285, B5292, B5294, B5301, B5303, B5313;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4804: goto B4804;
      4859: goto B4859;
      4873: goto B4873;
      4878: goto B4878;
      4886: goto B4886;
      4891: goto B4891;
      4903: goto B4903;
      4913: goto B4913;
      4916: goto B4916;
      4924: goto B4924;
      4927: goto B4927;
      4932: goto B4932;
      4939: goto B4939;
      4946: goto B4946;
      4952: goto B4952;
      4959: goto B4959;
      4964: goto B4964;
      4967: goto B4967;
      4974: goto B4974;
      4979: goto B4979;
      4981: goto B4981;
      4983: goto B4983;
      4993: goto B4993;
      5007: goto B5007;
      5039: goto B5039;
      5042: goto B5042;
      5047: goto B5047;
      5055: goto B5055;
      5063: goto B5063;
      5077: goto B5077;
      5089: goto B5089;
      5094: goto B5094;
      5107: goto B5107;
      5121: goto B5121;
      5135: goto B5135;
      5140: goto B5140;
      5154: goto B5154;
      5197: goto B5197;
      5203: goto B5203;
      5212: goto B5212;
      5221: goto B5221;
      5235: goto B5235;
      5245: goto B5245;
      5253: goto B5253;
      5256: goto B5256;
      5261: goto B5261;
      5268: goto B5268;
      5273: goto B5273;
      5280: goto B5280;
      5285: goto B5285;
      5292: goto B5292;
      5294: goto B5294;
      5301: goto B5301;
      5303: goto B5303;
      5313: goto B5313;
    else D.Trap('invalid continuation') end;
  B4804:
    D.Reserve(15);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+15)] := v5;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+17)] := v6;
    v7 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+18)] := v7;
    v8 := D.Reserve(2);
    v9 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    D.Words[D.Check(Int64(v8)+0)] := 31;
    v10 := D.Pool()+173;
    D.ResultWord(v10);
    D.ResultWord(5);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+18)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    v13 := D.Pool()+2;
    D.Words[D.Check(Int64(v11)+1)] := v13;
    D.RestoreValues(v11);
    D.ResultWord(1);
    PC := 4859;
    D.Invoke(D.Target(3),4);
    Exit;
  B4859:
    D.Release(4);
    v1 := D.Global(9);
    v2 := D.Words[D.Global(11)];
    v3 := D.Pool()+175;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 4873;
    D.Invoke(D.Target(1),1);
    Exit;
  B4873:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4878;
    D.Enter(4,D.Frame^);
    Exit;
  B4878:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 4886;
    D.Invoke(D.Target(1),28);
    Exit;
  B4886:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 4891;
    D.Enter(4,D.Frame^);
    Exit;
  B4891:
    v1 := D.Pool()+176;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(11)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4903;
    D.Invoke(D.Target(4),12);
    Exit;
  B4903:
    D.Release(1);
    D.Words[D.Check(D.Frame^+9)] := 140;
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(140);
    D.ResultWord(v1);
    PC := 4913;
    D.Enter(18,D.Frame^);
    Exit;
  B4913:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4916;
    D.Enter(36,D.Frame^);
    Exit;
  B4916:
    D.Words[D.Check(D.Frame^+9)] := 132;
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(132);
    D.ResultWord(v1);
    PC := 4924;
    D.Enter(18,D.Frame^);
    Exit;
  B4924:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(4983); goto B4983 end else begin D.Step(4927); goto B4927 end;
  B4927:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4932;
    D.Enter(18,D.Frame^);
    Exit;
  B4932:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4939;
    D.Enter(18,D.Frame^);
    Exit;
  B4939:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4946;
    D.Enter(18,D.Frame^);
    Exit;
  B4946:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) - (16));
    D.ResultWord(v2);
    PC := 4952;
    D.Enter(17,D.Frame^);
    Exit;
  B4952:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 4959;
    D.Invoke(D.Target(1),30);
    Exit;
  B4959:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4964;
    D.Enter(4,D.Frame^);
    Exit;
  B4964:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 4967;
    D.Enter(17,D.Frame^);
    Exit;
  B4967:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(32);
    PC := 4974;
    D.Invoke(D.Target(1),30);
    Exit;
  B4974:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4979;
    D.Enter(4,D.Frame^);
    Exit;
  B4979:
    PC := 4981;
    D.Enter(35,D.Frame^);
    Exit;
  B4981:
    begin D.Step(4924); goto B4924 end;
  B4983:
    v1 := D.Pool()+178;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4993;
    D.Invoke(D.Target(4),12);
    Exit;
  B4993:
    v1 := D.Pool()+179;
    v2 := D.Reserve(0);
    v3 := D.Pool()+181;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5007;
    D.Invoke(D.Target(4),12);
    Exit;
  B5007:
    D.Release(1);
    v1 := D.Check(D.Frame^+14);
    v2 := D.Check(D.Frame^+15);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Check(D.Frame^+16);
    v5 := D.Check(D.Frame^+17);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 131;
    v7 := D.Check(D.Frame^+9);
    D.ResultWord(131);
    D.ResultWord(v7);
    PC := 5039;
    D.Enter(18,D.Frame^);
    Exit;
  B5039:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5203); goto B5203 end else begin D.Step(5042); goto B5042 end;
  B5042:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5047;
    D.Enter(18,D.Frame^);
    Exit;
  B5047:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+12);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5055;
    D.Enter(18,D.Frame^);
    Exit;
  B5055:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5063;
    D.Enter(18,D.Frame^);
    Exit;
  B5063:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+14);
    v3 := D.Check(D.Frame^+15);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 5077;
    D.Invoke(D.Target(2),3);
    Exit;
  B5077:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 5089;
    D.Invoke(D.Target(1),30);
    Exit;
  B5089:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5094;
    D.Enter(4,D.Frame^);
    Exit;
  B5094:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := SarLongInt(v3,2 and 31);
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Check(D.Frame^+10);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5107;
    D.Enter(18,D.Frame^);
    Exit;
  B5107:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+16);
    v3 := D.Check(D.Frame^+17);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 5121;
    D.Invoke(D.Target(2),3);
    Exit;
  B5121:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 5135;
    D.Invoke(D.Target(1),30);
    Exit;
  B5135:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5140;
    D.Enter(4,D.Frame^);
    Exit;
  B5140:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := SarLongInt(v3,2 and 31);
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Check(D.Frame^+10);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5154;
    D.Enter(18,D.Frame^);
    Exit;
  B5154:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Pool()+185;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Global(11)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := SarLongInt(v7,10 and 31);
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := v9 and (1023);
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+14)];
    D.Store(v11);
    v12 := D.Words[D.Check(D.Frame^+16)];
    D.Store(v12);
    v13 := D.Pool()+172;
    v14 := D.Words[D.Check(D.Frame^+10)];
    if (v14<0) or (v14>1) then D.Trap('range');
    v15 := D.Bytes[D.ByteIndex(v13,v14)];
    D.Store(v15);
    D.ResultWord(v4);
    D.ResultWord(28);
    D.ResultWord(v5);
    D.ResultWord(5);
    PC := 5197;
    D.Invoke(D.Target(4),12);
    Exit;
  B5197:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(5039); goto B5039 end;
  B5203:
    v1 := D.Check(D.Frame^+16);
    v2 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 5212;
    D.Invoke(D.Target(2),3);
    Exit;
  B5212:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 5221;
    D.Invoke(D.Target(2),3);
    Exit;
  B5221:
    v1 := D.Pool()+193;
    v2 := D.Reserve(0);
    v3 := D.Pool()+195;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5235;
    D.Invoke(D.Target(4),12);
    Exit;
  B5235:
    D.Release(1);
    D.Words[D.Check(D.Frame^+9)] := 135;
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(135);
    D.ResultWord(v1);
    PC := 5245;
    D.Enter(18,D.Frame^);
    Exit;
  B5245:
    D.Words[D.Check(D.Frame^+11)] := 139;
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(139);
    D.ResultWord(v1);
    PC := 5253;
    D.Enter(18,D.Frame^);
    Exit;
  B5253:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5303); goto B5303 end else begin D.Step(5256); goto B5256 end;
  B5256:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 5261;
    D.Enter(17,D.Frame^);
    Exit;
  B5261:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 5268;
    D.Invoke(D.Target(1),30);
    Exit;
  B5268:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5273;
    D.Enter(4,D.Frame^);
    Exit;
  B5273:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(32);
    PC := 5280;
    D.Invoke(D.Target(1),30);
    Exit;
  B5280:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5285;
    D.Enter(4,D.Frame^);
    Exit;
  B5285:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5292;
    D.Enter(18,D.Frame^);
    Exit;
  B5292:
    PC := 5294;
    D.Enter(35,D.Frame^);
    Exit;
  B5294:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5301;
    D.Enter(18,D.Frame^);
    Exit;
  B5301:
    begin D.Step(5253); goto B5253 end;
  B5303:
    v1 := D.Pool()+199;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5313;
    D.Invoke(D.Target(4),12);
    Exit;
  B5313:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B5314, B5323;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5314: goto B5314;
      5323: goto B5323;
    else D.Trap('invalid continuation') end;
  B5314:
    D.Reserve(1);
    v1 := D.Global(18);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 5323;
    D.Invoke(D.Target(2),1);
    Exit;
  B5323:
    v1 := D.Words[D.Global(18)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Pool()+200;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+13)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+15)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+16)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B5349, B5354, B5360, B5374, B5376;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5349: goto B5349;
      5354: goto B5354;
      5360: goto B5360;
      5374: goto B5374;
      5376: goto B5376;
    else D.Trap('invalid continuation') end;
  B5349:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(5354); goto B5354 end;
  B5354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(5376); goto B5376 end else begin D.Step(5360); goto B5360 end;
  B5360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v6);
    D.ResultWord(5);
    PC := 5374;
    D.Invoke(D.Target(2),2);
    Exit;
  B5374:
    begin D.Step(5354); goto B5354 end;
  B5376:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B5377, B5383, B5400;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5377: goto B5377;
      5383: goto B5383;
      5400: goto B5400;
    else D.Trap('invalid continuation') end;
  B5377:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 5383;
    D.Invoke(D.Target(2),1);
    Exit;
  B5383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+1)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (2));
    D.ResultWord(v7);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    PC := 5400;
    D.Invoke(D.Target(9),6);
    Exit;
  B5400:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B5401, B5409, B5420;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      5401: goto B5401;
      5409: goto B5409;
      5420: goto B5420;
    else D.Trap('invalid continuation') end;
  B5401:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(5420); goto B5420 end else begin D.Step(5409); goto B5409 end;
  B5409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ReturnFrame();
    Exit;
  B5420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v9)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v15)+1)] := v16;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B5441, B5448, B5454, B5459, B5462;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5441: goto B5441;
      5448: goto B5448;
      5454: goto B5454;
      5459: goto B5459;
      5462: goto B5462;
    else D.Trap('invalid continuation') end;
  B5441:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 >= 3);
    if v4=0 then begin D.Step(5462); goto B5462 end else begin D.Step(5448); goto B5448 end;
  B5448:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 5454;
    D.Enter(40,v3);
    Exit;
  B5454:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 5459;
    D.Enter(41,v3);
    Exit;
  B5459:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    begin D.Step(5462); goto B5462 end;
  B5462:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    if (v5<0) or (v5>2) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+(v5))] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (8));
    Inc(D.Words[D.Check(v8)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B5477, B5489, B5495, B5500, B5503, B5508, B5512, B5517, B5521, B5523;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5477: goto B5477;
      5489: goto B5489;
      5495: goto B5495;
      5500: goto B5500;
      5503: goto B5503;
      5508: goto B5508;
      5512: goto B5512;
      5517: goto B5517;
      5521: goto B5521;
      5523: goto B5523;
    else D.Trap('invalid continuation') end;
  B5477:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 5489;
    D.Enter(38,D.Frame^);
    Exit;
  B5489:
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(5495); goto B5495 end;
  B5495:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5508); goto B5508 end else begin D.Step(5500); goto B5500 end;
  B5500:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5503;
    D.Enter(42,D.Frame^);
    Exit;
  B5503:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5495); goto B5495 end;
  B5508:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 5512;
    D.Enter(42,D.Frame^);
    Exit;
  B5512:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 3);
    if v2=0 then begin D.Step(5523); goto B5523 end else begin D.Step(5517); goto B5517 end;
  B5517:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 5521;
    D.Enter(42,D.Frame^);
    Exit;
  B5521:
    begin D.Step(5512); goto B5512 end;
  B5523:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v5)+1)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B5533, B5540, B5544, B5551, B5562, B5572, B5577, B5583, B5587;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5533: goto B5533;
      5540: goto B5540;
      5544: goto B5544;
      5551: goto B5551;
      5562: goto B5562;
      5572: goto B5572;
      5577: goto B5577;
      5583: goto B5583;
      5587: goto B5587;
    else D.Trap('invalid continuation') end;
  B5533:
    D.SaveValues();
    v1 := D.Words[D.Global(30)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5540;
    D.Invoke(D.Target(10),8);
    Exit;
  B5540:
    D.ResultWord(0);
    PC := 5544;
    D.Invoke(D.Target(10),13);
    Exit;
  B5544:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5551;
    D.Invoke(D.Target(10),5);
    Exit;
  B5551:
    v1 := D.Words[D.Global(30)];
    v2 := D.ExternalWord(D.Target(10),5);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) - (10));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 5562;
    D.Invoke(D.Target(10),8);
    Exit;
  B5562:
    v1 := D.Pool()+201;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5572;
    D.Invoke(D.Target(10),5);
    Exit;
  B5572:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 5577;
    D.Invoke(D.Target(12),1);
    Exit;
  B5577:
    v1 := D.Words[D.Global(30)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5583;
    D.Invoke(D.Target(10),8);
    Exit;
  B5583:
    D.ResultWord(0);
    PC := 5587;
    D.Invoke(D.Target(10),13);
    Exit;
  B5587:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B5588, B5617, B5668, B5674, B5689, B5695;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      5588: goto B5588;
      5617: goto B5617;
      5668: goto B5668;
      5674: goto B5674;
      5689: goto B5689;
      5695: goto B5695;
    else D.Trap('invalid continuation') end;
  B5588:
    D.Reserve(8);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(Int64(v3)+140)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Check(D.Frame^+5);
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Check(D.Frame^+6);
    v7 := D.Check(D.Frame^+7);
    v8 := D.Check(D.Frame^+8);
    v9 := D.Check(D.Frame^+9);
    v10 := D.Check(D.Frame^+10);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 5617;
    D.Invoke(D.Target(13),9);
    Exit;
  B5617:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := KronosDivide(v1,100,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 79;
    v6 := D.Pool()+204;
    D.ResultWord(v6);
    D.ResultWord(30);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v7)+6)] := v14;
    D.RestoreValues(v7);
    D.ResultWord(6);
    PC := 5668;
    D.Invoke(D.Target(3),4);
    Exit;
  B5668:
    D.Release(9);
    D.ResultWord(1);
    PC := 5674;
    D.Invoke(D.Target(10),28);
    Exit;
  B5674:
    v1 := D.Pool()+212;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 5689;
    D.Invoke(D.Target(10),5);
    Exit;
  B5689:
    D.Release(2);
    D.ResultWord(0);
    PC := 5695;
    D.Invoke(D.Target(10),28);
    Exit;
  B5695:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B5696, B5702, B5705, B5709, B5718, B5755, B5758, B5813, B5839, B5853, B5879, B5890, B5908, B5912, B5918, B5927, B5942, B5954, B5970, B5985, B5996, B6001, B6013, B6041, B6053, B6081, B6092, B6112, B6121, B6184, B6188, B6194, B6203, B6218, B6231, B6246, B6259, B6279, B6286, B6298, B6369;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      5696: goto B5696;
      5702: goto B5702;
      5705: goto B5705;
      5709: goto B5709;
      5718: goto B5718;
      5755: goto B5755;
      5758: goto B5758;
      5813: goto B5813;
      5839: goto B5839;
      5853: goto B5853;
      5879: goto B5879;
      5890: goto B5890;
      5908: goto B5908;
      5912: goto B5912;
      5918: goto B5918;
      5927: goto B5927;
      5942: goto B5942;
      5954: goto B5954;
      5970: goto B5970;
      5985: goto B5985;
      5996: goto B5996;
      6001: goto B6001;
      6013: goto B6013;
      6041: goto B6041;
      6053: goto B6053;
      6081: goto B6081;
      6092: goto B6092;
      6112: goto B6112;
      6121: goto B6121;
      6184: goto B6184;
      6188: goto B6188;
      6194: goto B6194;
      6203: goto B6203;
      6218: goto B6218;
      6231: goto B6231;
      6246: goto B6246;
      6259: goto B6259;
      6279: goto B6279;
      6286: goto B6286;
      6298: goto B6298;
      6369: goto B6369;
    else D.Trap('invalid continuation') end;
  B5696:
    D.Reserve(4);
    D.ResultWord(0);
    PC := 5702;
    D.Invoke(D.Target(10),27);
    Exit;
  B5702:
    PC := 5705;
    D.Invoke(D.Target(10),9);
    Exit;
  B5705:
    D.ResultWord(0);
    PC := 5709;
    D.Invoke(D.Target(10),12);
    Exit;
  B5709:
    v1 := D.ExternalWord(D.Target(10),5);
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    PC := 5718;
    D.Enter(45,D.Frame^);
    Exit;
  B5718:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,1 and 31);
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Global(19)] := v3;
    D.Words[D.Global(20)] := 2;
    v4 := D.ExternalWord(D.Target(10),5);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Global(30)] := v6;
    v7 := D.ExternalWord(D.Target(10),5);
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Global(20)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) - (2));
    v12 := LongInt(Int64(v11) - (2));
    D.Words[D.Global(29)] := v12;
    v13 := D.Words[D.Global(29)];
    v14 := Ord(v13 <= 0);
    if v14=0 then begin D.Step(5758); goto B5758 end else begin D.Step(5755); goto B5755 end;
  B5755:
    D.Trap('TRAP 72');
    Exit;
  B5758:
    D.Words[D.Global(21)] := 3;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,1 and 31);
    v3 := D.Words[D.Global(21)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := LongInt(Int64(v5) - (2));
    v7 := D.Words[D.Global(21)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    D.Words[D.Global(22)] := v8;
    D.Words[D.Global(23)] := 0;
    v9 := D.Words[D.Global(20)];
    D.Words[D.Global(24)] := v9;
    D.Words[D.Global(25)] := 1;
    v10 := LongInt(Int64(1) + (6));
    D.Words[D.Global(26)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := SarLongInt(v11,1 and 31);
    v13 := LongInt(Int64(v12) - (2));
    D.Words[D.Global(27)] := v13;
    v14 := LongInt(Int64(v13) - (1));
    v15 := D.Words[D.Global(26)];
    v16 := LongInt(Int64(v14) - (v15));
    D.Words[D.Global(28)] := v16;
    v17 := D.Words[D.Global(20)];
    v18 := D.Words[D.Global(19)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 5813;
    D.Invoke(D.Target(10),8);
    Exit;
  B5813:
    v1 := D.Pool()+214;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    D.Store(v5);
    v6 := D.Words[D.Global(22)];
    D.Store(v6);
    v7 := D.ExternalWord(D.Target(10),5);
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 5839;
    D.Invoke(D.Target(10),5);
    Exit;
  B5839:
    D.Release(3);
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(5890); goto B5890 end else begin D.Step(5853); goto B5853 end;
  B5853:
    v1 := D.Pool()+216;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Bytes[D.ByteIndex(v4,1)];
    D.Store(v5);
    v6 := D.Words[D.Global(22)];
    D.Store(v6);
    v7 := D.ExternalWord(D.Target(10),5);
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 5879;
    D.Invoke(D.Target(10),5);
    Exit;
  B5879:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5853); goto B5853 end else begin D.Step(5890); goto B5890 end;
  B5890:
    v1 := D.Pool()+218;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Bytes[D.ByteIndex(v4,2)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5908;
    D.Invoke(D.Target(10),5);
    Exit;
  B5908:
    D.Release(1);
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(5912); goto B5912 end;
  B5912:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(29)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(6001); goto B6001 end else begin D.Step(5918); goto B5918 end;
  B5918:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(19)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5927;
    D.Invoke(D.Target(10),8);
    Exit;
  B5927:
    v1 := D.Pool()+219;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5942;
    D.Invoke(D.Target(10),5);
    Exit;
  B5942:
    D.Release(1);
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(5996); goto B5996 end else begin D.Step(5954); goto B5954 end;
  B5954:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(22)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Int64(v4) * (v6));
    v8 := D.Words[D.Global(19)];
    v9 := LongInt(Int64(v7) + (v8));
    D.ResultWord(v3);
    D.ResultWord(v9);
    PC := 5970;
    D.Invoke(D.Target(10),8);
    Exit;
  B5970:
    v1 := D.Pool()+220;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5985;
    D.Invoke(D.Target(10),5);
    Exit;
  B5985:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5954); goto B5954 end else begin D.Step(5996); goto B5996 end;
  B5996:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(5912); goto B5912 end;
  B6001:
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(29)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(19)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6013;
    D.Invoke(D.Target(10),8);
    Exit;
  B6013:
    v1 := D.Pool()+221;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := LongInt(Int64(v3) + (5));
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    D.Store(v6);
    v7 := D.Words[D.Global(22)];
    D.Store(v7);
    v8 := D.ExternalWord(D.Target(10),5);
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Store(v9);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 6041;
    D.Invoke(D.Target(10),5);
    Exit;
  B6041:
    D.Release(3);
    D.Words[D.Check(D.Frame^+5)] := 2;
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(6092); goto B6092 end else begin D.Step(6053); goto B6053 end;
  B6053:
    v1 := D.Pool()+223;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := LongInt(Int64(v3) + (5));
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Bytes[D.ByteIndex(v5,1)];
    D.Store(v6);
    v7 := D.Words[D.Global(22)];
    D.Store(v7);
    v8 := D.ExternalWord(D.Target(10),5);
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Store(v9);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 6081;
    D.Invoke(D.Target(10),5);
    Exit;
  B6081:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6053); goto B6053 end else begin D.Step(6092); goto B6092 end;
  B6092:
    v1 := D.Pool()+225;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := LongInt(Int64(v3) + (5));
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Bytes[D.ByteIndex(v5,2)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6112;
    D.Invoke(D.Target(10),5);
    Exit;
  B6112:
    D.Release(1);
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6121;
    D.Invoke(D.Target(10),8);
    Exit;
  B6121:
    v1 := D.Pool()+226;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    D.Store(v5);
    D.Store(5);
    v6 := D.ExternalWord(D.Target(10),5);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Store(v7);
    v8 := D.ExternalWord(D.Target(10),5);
    v9 := LongInt(Int64(v8) + (5));
    v10 := D.Bytes[D.ByteIndex(v9,1)];
    D.Store(v10);
    v11 := D.Words[D.Global(28)];
    D.Store(v11);
    v12 := D.ExternalWord(D.Target(10),5);
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.Store(v13);
    v14 := D.ExternalWord(D.Target(10),5);
    v15 := LongInt(Int64(v14) + (5));
    v16 := D.Bytes[D.ByteIndex(v15,1)];
    D.Store(v16);
    v17 := D.ExternalWord(D.Target(10),5);
    v18 := D.Words[D.Check(Int64(v17)+1)];
    D.Store(v18);
    v19 := D.ExternalWord(D.Target(10),5);
    v20 := LongInt(Int64(v19) + (5));
    v21 := D.Bytes[D.ByteIndex(v20,2)];
    D.Store(v21);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 6184;
    D.Invoke(D.Target(10),5);
    Exit;
  B6184:
    D.Release(9);
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(6188); goto B6188 end;
  B6188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(29)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(6286); goto B6286 end else begin D.Step(6194); goto B6194 end;
  B6194:
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(23)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6203;
    D.Invoke(D.Target(10),8);
    Exit;
  B6203:
    v1 := D.Pool()+231;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6218;
    D.Invoke(D.Target(10),5);
    Exit;
  B6218:
    D.Release(1);
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(26)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6231;
    D.Invoke(D.Target(10),8);
    Exit;
  B6231:
    v1 := D.Pool()+232;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6246;
    D.Invoke(D.Target(10),5);
    Exit;
  B6246:
    D.Release(1);
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(27)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6259;
    D.Invoke(D.Target(10),8);
    Exit;
  B6259:
    v1 := D.Pool()+233;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Store(v4);
    v5 := D.ExternalWord(D.Target(10),5);
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 6279;
    D.Invoke(D.Target(10),5);
    Exit;
  B6279:
    D.Release(2);
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6188); goto B6188 end;
  B6286:
    v1 := D.Words[D.Global(24)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(29)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(23)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6298;
    D.Invoke(D.Target(10),8);
    Exit;
  B6298:
    v1 := D.Pool()+235;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := LongInt(Int64(v3) + (5));
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    D.Store(v6);
    D.Store(5);
    v7 := D.ExternalWord(D.Target(10),5);
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Store(v8);
    v9 := D.ExternalWord(D.Target(10),5);
    v10 := LongInt(Int64(v9) + (5));
    v11 := LongInt(Int64(v10) + (2));
    v12 := D.Bytes[D.ByteIndex(v11,1)];
    D.Store(v12);
    v13 := D.Words[D.Global(28)];
    D.Store(v13);
    v14 := D.ExternalWord(D.Target(10),5);
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.Store(v15);
    v16 := D.ExternalWord(D.Target(10),5);
    v17 := LongInt(Int64(v16) + (5));
    v18 := LongInt(Int64(v17) + (2));
    v19 := D.Bytes[D.ByteIndex(v18,1)];
    D.Store(v19);
    v20 := D.ExternalWord(D.Target(10),5);
    v21 := D.Words[D.Check(Int64(v20)+1)];
    D.Store(v21);
    v22 := D.ExternalWord(D.Target(10),5);
    v23 := LongInt(Int64(v22) + (5));
    v24 := LongInt(Int64(v23) + (2));
    v25 := D.Bytes[D.ByteIndex(v24,2)];
    D.Store(v25);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 6369;
    D.Invoke(D.Target(10),5);
    Exit;
  B6369:
    D.Release(9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B6372, B6392, B6402, B6419, B6423, B6428, B6440, B6444, B6449, B6466;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      6372: goto B6372;
      6392: goto B6392;
      6402: goto B6402;
      6419: goto B6419;
      6423: goto B6423;
      6428: goto B6428;
      6440: goto B6440;
      6444: goto B6444;
      6449: goto B6449;
      6466: goto B6466;
    else D.Trap('invalid continuation') end;
  B6372:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Global(31);
    v2 := D.Global(32);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(29)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 6392;
    D.Invoke(D.Target(2),3);
    Exit;
  B6392:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(32)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6419); goto B6419 end else begin D.Step(6402); goto B6402 end;
  B6402:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(32)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(6402); goto B6402 end else begin D.Step(6419); goto B6419 end;
  B6419:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Global(4)] := 2147483520;
    begin D.Step(6423); goto B6423 end;
  B6423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6440); goto B6440 end else begin D.Step(6428); goto B6428 end;
  B6428:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(4)] := v6;
    begin D.Step(6423); goto B6423 end;
  B6440:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(6444); goto B6444 end;
  B6444:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6466); goto B6466 end else begin D.Step(6449); goto B6449 end;
  B6449:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(32)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+4)] := v8;
    begin D.Step(6444); goto B6444 end;
  B6466:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B6467, B6483, B6496, B6501, B6510, B6519;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6467: goto B6467;
      6483: goto B6483;
      6496: goto B6496;
      6501: goto B6501;
      6510: goto B6510;
      6519: goto B6519;
    else D.Trap('invalid continuation') end;
  B6467:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(32)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6510); goto B6510 end else begin D.Step(6483); goto B6483 end;
  B6483:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(32)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(6501); goto B6501 end else begin D.Step(6496); goto B6496 end;
  B6496:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(4)] := v3;
    begin D.Step(6501); goto B6501 end;
  B6501:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6483); goto B6483 end else begin D.Step(6510); goto B6510 end;
  B6510:
    v1 := D.Global(31);
    v2 := D.Global(32);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 6519;
    D.Invoke(D.Target(2),3);
    Exit;
  B6519:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B6520, B6534, B6538, B6550, B6556, B6573, B6578, B6582, B6583, B6589, B6603, B6611, B6621, B6622, B6628, B6631, B6637, B6650, B6654, B6684, B6692, B6710, B6714, B6720, B6724, B6734, B6736, B6746, B6748, B6752, B6755, B6759;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      6520: goto B6520;
      6534: goto B6534;
      6538: goto B6538;
      6550: goto B6550;
      6556: goto B6556;
      6573: goto B6573;
      6578: goto B6578;
      6582: goto B6582;
      6583: goto B6583;
      6589: goto B6589;
      6603: goto B6603;
      6611: goto B6611;
      6621: goto B6621;
      6622: goto B6622;
      6628: goto B6628;
      6631: goto B6631;
      6637: goto B6637;
      6650: goto B6650;
      6654: goto B6654;
      6684: goto B6684;
      6692: goto B6692;
      6710: goto B6710;
      6714: goto B6714;
      6720: goto B6720;
      6724: goto B6724;
      6734: goto B6734;
      6736: goto B6736;
      6746: goto B6746;
      6748: goto B6748;
      6752: goto B6752;
      6755: goto B6755;
      6759: goto B6759;
    else D.Trap('invalid continuation') end;
  B6520:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Pool()+252;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then begin D.Step(6538); goto B6538 end else begin D.Step(6534); goto B6534 end;
  B6534:
    D.ResultWord(1);
    PC := 6538;
    D.Invoke(D.Target(10),28);
    Exit;
  B6538:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(24)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(6622); goto B6622 end else begin D.Step(6550); goto B6550 end;
  B6550:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6556;
    D.Invoke(D.Target(10),8);
    Exit;
  B6556:
    v1 := D.Pool()+240;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(28)];
    D.Store(v3);
    v4 := D.Pool()+241;
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 6573;
    D.Invoke(D.Target(10),5);
    Exit;
  B6573:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(6583); goto B6583 end else begin D.Step(6578); goto B6578 end;
  B6578:
    D.ResultWord(0);
    PC := 6582;
    D.Invoke(D.Target(10),28);
    Exit;
  B6582:
    D.ReturnFrame();
    Exit;
  B6583:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6589;
    D.Invoke(D.Target(10),8);
    Exit;
  B6589:
    v1 := D.Pool()+242;
    v2 := D.Reserve(0);
    v3 := D.Pool()+243;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6603;
    D.Invoke(D.Target(10),5);
    Exit;
  B6603:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6611;
    D.Invoke(D.Target(10),8);
    Exit;
  B6611:
    v1 := D.Pool()+244;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6621;
    D.Invoke(D.Target(10),5);
    Exit;
  B6621:
    D.ReturnFrame();
    Exit;
  B6622:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(6748); goto B6748 end else begin D.Step(6628); goto B6628 end;
  B6628:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6631:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6637;
    D.Invoke(D.Target(10),8);
    Exit;
  B6637:
    v1 := D.Pool()+245;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6650;
    D.Invoke(D.Target(10),5);
    Exit;
  B6650:
    D.Release(1);
    begin D.Step(6752); goto B6752 end;
  B6654:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 78;
    v4 := D.Pool()+246;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.Words[D.Check(Int64(v5)+1)] := v9;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 6684;
    D.Invoke(D.Target(3),4);
    Exit;
  B6684:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6692;
    D.Invoke(D.Target(10),8);
    Exit;
  B6692:
    v1 := D.Pool()+248;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(28)];
    D.Store(v3);
    v4 := D.Words[D.Global(28)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 6710;
    D.Invoke(D.Target(10),5);
    Exit;
  B6710:
    D.Release(3);
    begin D.Step(6752); goto B6752 end;
  B6714:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6720;
    D.Invoke(D.Target(10),8);
    Exit;
  B6720:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(6736); goto B6736 end else begin D.Step(6724); goto B6724 end;
  B6724:
    v1 := D.Pool()+250;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6734;
    D.Invoke(D.Target(10),5);
    Exit;
  B6734:
    begin D.Step(6752); goto B6752 end;
  B6736:
    v1 := D.Pool()+251;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6746;
    D.Invoke(D.Target(10),5);
    Exit;
  B6746:
    begin D.Step(6752); goto B6752 end;
  B6748:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B6752:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(6759); goto B6759 end else begin D.Step(6755); goto B6755 end;
  B6755:
    D.ResultWord(0);
    PC := 6759;
    D.Invoke(D.Target(10),28);
    Exit;
  B6759:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B6760, B6774, B6787, B6799, B6801, B6813, B6825, B6837, B6846;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6760: goto B6760;
      6774: goto B6774;
      6787: goto B6787;
      6799: goto B6799;
      6801: goto B6801;
      6813: goto B6813;
      6825: goto B6825;
      6837: goto B6837;
      6846: goto B6846;
    else D.Trap('invalid continuation') end;
  B6760:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(32)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6846); goto B6846 end else begin D.Step(6774); goto B6774 end;
  B6774:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(32)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(6801); goto B6801 end else begin D.Step(6787); goto B6787 end;
  B6787:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(32)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 6799;
    D.Enter(48,D.Frame^);
    Exit;
  B6799:
    begin D.Step(6837); goto B6837 end;
  B6801:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(32)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 6813;
    D.Enter(48,D.Frame^);
    Exit;
  B6813:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(32)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 6825;
    D.Enter(48,D.Frame^);
    Exit;
  B6825:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(32)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 6837;
    D.Enter(48,D.Frame^);
    Exit;
  B6837:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6774); goto B6774 end else begin D.Step(6846); goto B6846 end;
  B6846:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B6847, B6868, B6873, B6879, B6883, B6886, B6890, B6910, B6915, B6919, B6925, B6929, B6930, B6950, B6952;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      6847: goto B6847;
      6868: goto B6868;
      6873: goto B6873;
      6879: goto B6879;
      6883: goto B6883;
      6886: goto B6886;
      6890: goto B6890;
      6910: goto B6910;
      6915: goto B6915;
      6919: goto B6919;
      6925: goto B6925;
      6929: goto B6929;
      6930: goto B6930;
      6950: goto B6950;
      6952: goto B6952;
    else D.Trap('invalid continuation') end;
  B6847:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(20)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(22)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := LongInt(Int64(v5) * (v7));
    v9 := D.Words[D.Global(19)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v4);
    D.ResultWord(v11);
    PC := 6868;
    D.Invoke(D.Target(10),8);
    Exit;
  B6868:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6930); goto B6930 end else begin D.Step(6873); goto B6873 end;
  B6873:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6883); goto B6883 end else begin D.Step(6879); goto B6879 end;
  B6879:
    D.ResultWord(1);
    PC := 6883;
    D.Invoke(D.Target(10),29);
    Exit;
  B6883:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(6890); goto B6890 end else begin D.Step(6886); goto B6886 end;
  B6886:
    D.ResultWord(1);
    PC := 6890;
    D.Invoke(D.Target(10),28);
    Exit;
  B6890:
    v1 := D.Pool()+255;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(22)];
    D.Store(v3);
    v4 := D.Words[D.Global(22)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 6910;
    D.Invoke(D.Target(10),5);
    Exit;
  B6910:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(6919); goto B6919 end else begin D.Step(6915); goto B6915 end;
  B6915:
    D.ResultWord(0);
    PC := 6919;
    D.Invoke(D.Target(10),28);
    Exit;
  B6919:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6952); goto B6952 end else begin D.Step(6925); goto B6925 end;
  B6925:
    D.ResultWord(0);
    PC := 6929;
    D.Invoke(D.Target(10),29);
    Exit;
  B6929:
    D.ReturnFrame();
    Exit;
  B6930:
    v1 := D.Pool()+257;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(22)];
    D.Store(v3);
    v4 := D.Words[D.Global(22)];
    D.Store(v4);
    v5 := D.Pool()+259;
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 6950;
    D.Invoke(D.Target(10),5);
    Exit;
  B6950:
    D.Release(3);
    begin D.Step(6952); goto B6952 end;
  B6952:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B6953, B6962, B6968, B6973, B6977, B6989, B6998, B7003, B7007, B7013, B7022, B7027;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6953: goto B6953;
      6962: goto B6962;
      6968: goto B6968;
      6973: goto B6973;
      6977: goto B6977;
      6989: goto B6989;
      6998: goto B6998;
      7003: goto B7003;
      7007: goto B7007;
      7013: goto B7013;
      7022: goto B7022;
      7027: goto B7027;
    else D.Trap('invalid continuation') end;
  B6953:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6962); goto B6962 end;
  B6962:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(29)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(7027); goto B7027 end else begin D.Step(6968); goto B6968 end;
  B6968:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7003); goto B7003 end else begin D.Step(6973); goto B6973 end;
  B6973:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(6977); goto B6977 end;
  B6977:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>2) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v6);
    PC := 6989;
    D.Enter(50,D.Frame^);
    Exit;
  B6989:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6977); goto B6977 end else begin D.Step(6998); goto B6998 end;
  B6998:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(7022); goto B7022 end;
  B7003:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(7007); goto B7007 end;
  B7007:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    PC := 7013;
    D.Enter(50,D.Frame^);
    Exit;
  B7013:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7007); goto B7007 end else begin D.Step(7022); goto B7022 end;
  B7022:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6962); goto B6962 end;
  B7027:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B7028, B7035, B7046, B7051, B7060;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7028: goto B7028;
      7035: goto B7035;
      7046: goto B7046;
      7051: goto B7051;
      7060: goto B7060;
    else D.Trap('invalid continuation') end;
  B7028:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(7060); goto B7060 end else begin D.Step(7035); goto B7035 end;
  B7035:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v1)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(7051); goto B7051 end else begin D.Step(7046); goto B7046 end;
  B7046:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    Dec(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  B7051:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v1)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.ResultWord(v6);
    PC := 7060;
    D.Enter(51,D.Frame^);
    Exit;
  B7060:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B7061, B7065, B7070, B7077, B7091, B7097, B7098, B7112, B7119, B7122, B7126;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7061: goto B7061;
      7065: goto B7065;
      7070: goto B7070;
      7077: goto B7077;
      7091: goto B7091;
      7097: goto B7097;
      7098: goto B7098;
      7112: goto B7112;
      7119: goto B7119;
      7122: goto B7122;
      7126: goto B7126;
    else D.Trap('invalid continuation') end;
  B7061:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 8;
    begin D.Step(7065); goto B7065 end;
  B7065:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7091); goto B7091 end else begin D.Step(7070); goto B7070 end;
  B7070:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(7091); goto B7091 end else begin D.Step(7077); goto B7077 end;
  B7077:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v1)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (6));
    Dec(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v7)],1);
    begin D.Step(7065); goto B7065 end;
  B7091:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7098); goto B7098 end else begin D.Step(7097); goto B7097 end;
  B7097:
    D.ReturnFrame();
    Exit;
  B7098:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v1)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (6));
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(7098); goto B7098 end else begin D.Step(7112); goto B7112 end;
  B7112:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(7122); goto B7122 end else begin D.Step(7119); goto B7119 end;
  B7119:
    D.Trap('TRAP 72');
    Exit;
  B7122:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 7126;
    D.Enter(51,D.Frame^);
    Exit;
  B7126:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B7127, B7134, B7142, B7154, B7165;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      7127: goto B7127;
      7134: goto B7134;
      7142: goto B7142;
      7154: goto B7154;
      7165: goto B7165;
    else D.Trap('invalid continuation') end;
  B7127:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(7142); goto B7142 end else begin D.Step(7134); goto B7134 end;
  B7134:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+6)] := 0;
    D.ReturnFrame();
    Exit;
  B7142:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v1)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(7142); goto B7142 end else begin D.Step(7154); goto B7154 end;
  B7154:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+6)] := 0;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.ResultWord(v6);
    PC := 7165;
    D.Enter(51,D.Frame^);
    Exit;
  B7165:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B7166, B7173, B7187, B7192, B7201;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7166: goto B7166;
      7173: goto B7173;
      7187: goto B7187;
      7192: goto B7192;
      7201: goto B7201;
    else D.Trap('invalid continuation') end;
  B7166:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(7201); goto B7201 end else begin D.Step(7173); goto B7173 end;
  B7173:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Global(29)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := Ord(v6 < v8);
    if v9=0 then begin D.Step(7192); goto B7192 end else begin D.Step(7187); goto B7187 end;
  B7187:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  B7192:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.ResultWord(v6);
    PC := 7201;
    D.Enter(51,D.Frame^);
    Exit;
  B7201:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B7202, B7206, B7213, B7218, B7232, B7239, B7240, B7255, B7258, B7265, B7269;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7202: goto B7202;
      7206: goto B7206;
      7213: goto B7213;
      7218: goto B7218;
      7232: goto B7232;
      7239: goto B7239;
      7240: goto B7240;
      7255: goto B7255;
      7258: goto B7258;
      7265: goto B7265;
      7269: goto B7269;
    else D.Trap('invalid continuation') end;
  B7202:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 8;
    begin D.Step(7206); goto B7206 end;
  B7206:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(7232); goto B7232 end else begin D.Step(7213); goto B7213 end;
  B7213:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7232); goto B7232 end else begin D.Step(7218); goto B7218 end;
  B7218:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (6));
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v7)],1);
    begin D.Step(7206); goto B7206 end;
  B7232:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(7240); goto B7240 end else begin D.Step(7239); goto B7239 end;
  B7239:
    D.ReturnFrame();
    Exit;
  B7240:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (6));
    Dec(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := Ord(v8 = 2147483520);
    if v9=0 then begin D.Step(7258); goto B7258 end else begin D.Step(7255); goto B7255 end;
  B7255:
    D.Trap('TRAP 72');
    Exit;
  B7258:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(7240); goto B7240 end else begin D.Step(7265); goto B7265 end;
  B7265:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 7269;
    D.Enter(51,D.Frame^);
    Exit;
  B7269:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B7270, B7277, B7278, B7294, B7308, B7319, B7326, B7327, B7333, B7336, B7352, B7356;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7270: goto B7270;
      7277: goto B7277;
      7278: goto B7278;
      7294: goto B7294;
      7308: goto B7308;
      7319: goto B7319;
      7326: goto B7326;
      7327: goto B7327;
      7333: goto B7333;
      7336: goto B7336;
      7352: goto B7352;
      7356: goto B7356;
    else D.Trap('invalid continuation') end;
  B7270:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(7278); goto B7278 end else begin D.Step(7277); goto B7277 end;
  B7277:
    D.ReturnFrame();
    Exit;
  B7278:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (6));
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v9 = 2147483520);
    if v10=0 then begin D.Step(7278); goto B7278 end else begin D.Step(7294); goto B7294 end;
  B7294:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if (v5<0) or (v5>2) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := D.Words[D.Global(18)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(7319); goto B7319 end else begin D.Step(7308); goto B7308 end;
  B7308:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(21)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(1,v4,kdMod);
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(Int64(v1)+7)] := v6;
    begin D.Step(7294); goto B7294 end;
  B7319:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(7327); goto B7327 end else begin D.Step(7326); goto B7326 end;
  B7326:
    D.ReturnFrame();
    Exit;
  B7327:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7336); goto B7336 end else begin D.Step(7333); goto B7333 end;
  B7333:
    D.Trap('TRAP 72');
    Exit;
  B7336:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (6));
    Dec(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Global(29)];
    v10 := Ord(v8 < v9);
    if v10=0 then begin D.Step(7327); goto B7327 end else begin D.Step(7352); goto B7352 end;
  B7352:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 7356;
    D.Enter(51,D.Frame^);
    Exit;
  B7356:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B7357, B7372, B7389;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7357: goto B7357;
      7372: goto B7372;
      7389: goto B7389;
    else D.Trap('invalid continuation') end;
  B7357:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(10),5);
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(30)];
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 7372;
    D.Invoke(D.Target(10),8);
    Exit;
  B7372:
    v1 := D.Pool()+298;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 7389;
    D.Invoke(D.Target(10),5);
    Exit;
  B7389:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B7392, B7399, B7403, B7410, B7421, B7431, B7436, B7439;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7392: goto B7392;
      7399: goto B7399;
      7403: goto B7403;
      7410: goto B7410;
      7421: goto B7421;
      7431: goto B7431;
      7436: goto B7436;
      7439: goto B7439;
    else D.Trap('invalid continuation') end;
  B7392:
    D.SaveValues();
    v1 := D.Words[D.Global(30)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7399;
    D.Invoke(D.Target(10),8);
    Exit;
  B7399:
    D.ResultWord(0);
    PC := 7403;
    D.Invoke(D.Target(10),13);
    Exit;
  B7403:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7410;
    D.Invoke(D.Target(10),5);
    Exit;
  B7410:
    v1 := D.Words[D.Global(30)];
    v2 := D.ExternalWord(D.Target(10),5);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) - (10));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 7421;
    D.Invoke(D.Target(10),8);
    Exit;
  B7421:
    v1 := D.Pool()+300;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7431;
    D.Invoke(D.Target(10),5);
    Exit;
  B7431:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 7436;
    D.Invoke(D.Target(12),1);
    Exit;
  B7436:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7439;
    D.Enter(59,v1);
    Exit;
  B7439:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B7440, B7451, B7455, B7468, B7474, B7512, B7518, B7521, B7529, B7535;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      7440: goto B7440;
      7451: goto B7451;
      7455: goto B7455;
      7468: goto B7468;
      7474: goto B7474;
      7512: goto B7512;
      7518: goto B7518;
      7521: goto B7521;
      7529: goto B7529;
      7535: goto B7535;
    else D.Trap('invalid continuation') end;
  B7440:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(Int64(v2)+5)] := 4;
    v3 := D.Words[D.Global(30)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 7451;
    D.Invoke(D.Target(10),8);
    Exit;
  B7451:
    D.ResultWord(0);
    PC := 7455;
    D.Invoke(D.Target(10),13);
    Exit;
  B7455:
    v1 := D.Pool()+303;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7468;
    D.Invoke(D.Target(10),5);
    Exit;
  B7468:
    D.Release(1);
    D.ResultWord(1);
    PC := 7474;
    D.Invoke(D.Target(10),27);
    Exit;
  B7474:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(5);
    v3 := D.Pool()+304;
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v11,0)] := Byte(27);
    D.RestoreValues(v11);
    D.ResultWord(0);
    PC := 7512;
    D.Invoke(D.Target(15),2);
    Exit;
  B7512:
    D.Release(6);
    D.ResultWord(0);
    PC := 7518;
    D.Invoke(D.Target(10),27);
    Exit;
  B7518:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7521;
    D.Enter(59,v1);
    Exit;
  B7521:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 27);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7535); goto B7535 end end else begin D.Step(7529); goto B7529 end;
  B7529:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+305;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(7535); goto B7535 end;
  B7535:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B7536, B7551, B7578;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      7536: goto B7536;
      7551: goto B7551;
      7578: goto B7578;
    else D.Trap('invalid continuation') end;
  B7536:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 7551;
    D.Invoke(D.Target(9),6);
    Exit;
  B7551:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v3);
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(D.Frame^-2)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 7578;
    D.Enter(61,v12);
    Exit;
  B7578:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B7581, B7637;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      7581: goto B7581;
      7637: goto B7637;
    else D.Trap('invalid continuation') end;
  B7581:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Global(20)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Global(22)];
    v12 := LongInt(Int64(v11) + (1));
    v13 := LongInt(Int64(v10) * (v12));
    v14 := D.Words[D.Global(19)];
    v15 := LongInt(Int64(v13) + (v14));
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+8)] := v16;
    v17 := D.Words[D.Global(22)];
    v18 := LongInt(Int64(v16) + (v17));
    v19 := LongInt(Int64(v18) - (1));
    D.Words[D.Check(D.Frame^+9)] := v19;
    v20 := D.Reserve(4);
    v21 := D.Pool()+306;
    D.Words[D.Check(Int64(v20)+1)] := v21;
    D.Words[D.Check(Int64(v20)+0)] := 27;
    v22 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v20)+3)] := v22;
    v23 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v20)+2)] := v23;
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := D.Words[D.Check(D.Frame^+9)];
    v28 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v24);
    D.ResultWord(v25);
    D.ResultWord(v26);
    D.ResultWord(v27);
    PC := 7637;
    D.Enter(62,v28);
    Exit;
  B7637:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B7640, B7655, B7661, B7665, B7666, B7671, B7673, B7698, B7714, B7722, B7752, B7766, B7770, B7775;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7640: goto B7640;
      7655: goto B7655;
      7661: goto B7661;
      7665: goto B7665;
      7666: goto B7666;
      7671: goto B7671;
      7673: goto B7673;
      7698: goto B7698;
      7714: goto B7714;
      7722: goto B7722;
      7752: goto B7752;
      7766: goto B7766;
      7770: goto B7770;
      7775: goto B7775;
    else D.Trap('invalid continuation') end;
  B7640:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 7655;
    D.Enter(7,D.Frame^);
    Exit;
  B7655:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7666); goto B7666 end else begin D.Step(7661); goto B7661 end;
  B7661:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7665;
    D.Enter(7,D.Frame^);
    Exit;
  B7665:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(7666); goto B7666 end;
  B7666:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7673); goto B7673 end else begin D.Step(7671); goto B7671 end;
  B7671:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7673:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+313;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 7698;
    D.Invoke(D.Target(3),4);
    Exit;
  B7698:
    D.Release(3);
    v1 := D.Words[D.Global(14)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Pool()+315;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 7714;
    D.Invoke(D.Target(1),63);
    Exit;
  B7714:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7770); goto B7770 end else begin D.Step(7722); goto B7722 end;
  B7722:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.ExternalWord(D.Target(1),9);
    v5 := D.Pool()+316;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(9);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.ExternalWord(D.Target(1),10);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 7752;
    D.Invoke(D.Target(16),6);
    Exit;
  B7752:
    D.Release(3);
    v1 := D.Pool()+319;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7766;
    D.Enter(60,v4);
    Exit;
  B7766:
    D.Release(1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7770:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 7775;
    D.Invoke(D.Target(1),3);
    Exit;
  B7775:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B7777, B7790, B7792, B7794, B7800, B7802, B7807, B7809;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7777: goto B7777;
      7790: goto B7790;
      7792: goto B7792;
      7794: goto B7794;
      7800: goto B7800;
      7802: goto B7802;
      7807: goto B7807;
      7809: goto B7809;
    else D.Trap('invalid continuation') end;
  B7777:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 7790;
    D.Enter(63,v4);
    Exit;
  B7790:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7794); goto B7794 end else begin D.Step(7792); goto B7792 end;
  B7792:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7794:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 7800;
    D.Enter(64,v2);
    Exit;
  B7800:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7809); goto B7809 end else begin D.Step(7802); goto B7802 end;
  B7802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 7807;
    D.Enter(27,D.Frame^);
    Exit;
  B7807:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7809:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B7811, B7822, B7827, B7832, B7839, B7844, B7847, B7852, B7856;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7811: goto B7811;
      7822: goto B7822;
      7827: goto B7827;
      7832: goto B7832;
      7839: goto B7839;
      7844: goto B7844;
      7847: goto B7847;
      7852: goto B7852;
      7856: goto B7856;
    else D.Trap('invalid continuation') end;
  B7811:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(7822); goto B7822 end;
  B7822:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7839); goto B7839 end else begin D.Step(7827); goto B7827 end;
  B7827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(7839); goto B7839 end else begin D.Step(7832); goto B7832 end;
  B7832:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(7822); goto B7822 end;
  B7839:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7847); goto B7847 end else begin D.Step(7844); goto B7844 end;
  B7844:
    D.Trap('TRAP 72');
    Exit;
  B7847:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7856); goto B7856 end else begin D.Step(7852); goto B7852 end;
  B7852:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  B7856:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B7861, B7875, B7876, B7883, B7896, B7901, B7905, B7910, B7916, B7923, B7927, B7934, B7943;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7861: goto B7861;
      7875: goto B7875;
      7876: goto B7876;
      7883: goto B7883;
      7896: goto B7896;
      7901: goto B7901;
      7905: goto B7905;
      7910: goto B7910;
      7916: goto B7916;
      7923: goto B7923;
      7927: goto B7927;
      7934: goto B7934;
      7943: goto B7943;
    else D.Trap('invalid continuation') end;
  B7861:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(7876); goto B7876 end else begin D.Step(7875); goto B7875 end;
  B7875:
    D.ReturnFrame();
    Exit;
  B7876:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7883;
    D.Enter(5,D.Frame^);
    Exit;
  B7883:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := Ord(v4 >= 1);
    if v5=0 then begin D.Step(7943); goto B7943 end else begin D.Step(7896); goto B7896 end;
  B7896:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 7901;
    D.Enter(7,D.Frame^);
    Exit;
  B7901:
    v1 := D.Argument();
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7927); goto B7927 end else begin D.Step(7905); goto B7905 end;
  B7905:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 7910;
    D.Enter(7,D.Frame^);
    Exit;
  B7910:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7927); goto B7927 end else begin D.Step(7916); goto B7916 end;
  B7916:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(7927); goto B7927 end else begin D.Step(7923); goto B7923 end;
  B7923:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+16);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(7927); goto B7927 end;
  B7927:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7934;
    D.Enter(6,D.Frame^);
    Exit;
  B7934:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7896); goto B7896 end else begin D.Step(7943); goto B7943 end;
  B7943:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B7944, B7958, B7959, B7966, B7979, B7984, B7988, B7993, B7999, B8006, B8016, B8021, B8025, B8033, B8040, B8047, B8056;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7944: goto B7944;
      7958: goto B7958;
      7959: goto B7959;
      7966: goto B7966;
      7979: goto B7979;
      7984: goto B7984;
      7988: goto B7988;
      7993: goto B7993;
      7999: goto B7999;
      8006: goto B8006;
      8016: goto B8016;
      8021: goto B8021;
      8025: goto B8025;
      8033: goto B8033;
      8040: goto B8040;
      8047: goto B8047;
      8056: goto B8056;
    else D.Trap('invalid continuation') end;
  B7944:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(7959); goto B7959 end else begin D.Step(7958); goto B7958 end;
  B7958:
    D.ReturnFrame();
    Exit;
  B7959:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7966;
    D.Enter(5,D.Frame^);
    Exit;
  B7966:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := Ord(v4 >= 1);
    if v5=0 then begin D.Step(8056); goto B8056 end else begin D.Step(7979); goto B7979 end;
  B7979:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 7984;
    D.Enter(7,D.Frame^);
    Exit;
  B7984:
    v1 := D.Argument();
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(8040); goto B8040 end else begin D.Step(7988); goto B7988 end;
  B7988:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 7993;
    D.Enter(7,D.Frame^);
    Exit;
  B7993:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8040); goto B8040 end else begin D.Step(7999); goto B7999 end;
  B7999:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(8040); goto B8040 end else begin D.Step(8006); goto B8006 end;
  B8006:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+16);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(8040); goto B8040 end else begin D.Step(8016); goto B8016 end;
  B8016:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    PC := 8021;
    D.Enter(66,v3);
    Exit;
  B8021:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8025;
    D.Enter(69,v2);
    Exit;
  B8025:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 8033;
    D.Invoke(D.Target(2),2);
    Exit;
  B8033:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 8040;
    D.Invoke(D.Target(2),2);
    Exit;
  B8040:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8047;
    D.Enter(6,D.Frame^);
    Exit;
  B8047:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7979); goto B7979 end else begin D.Step(8056); goto B8056 end;
  B8056:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B8057, B8066, B8081, B8085, B8089, B8092, B8095, B8097, B8101, B8109, B8116;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8057: goto B8057;
      8066: goto B8066;
      8081: goto B8081;
      8085: goto B8085;
      8089: goto B8089;
      8092: goto B8092;
      8095: goto B8095;
      8097: goto B8097;
      8101: goto B8101;
      8109: goto B8109;
      8116: goto B8116;
    else D.Trap('invalid continuation') end;
  B8057:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    if v4=0 then begin D.Step(8085); goto B8085 end else begin D.Step(8066); goto B8066 end;
  B8066:
    v1 := D.Pool()+320;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 8081;
    D.Enter(60,v5);
    Exit;
  B8081:
    D.Release(1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8089;
    D.Enter(66,v2);
    Exit;
  B8089:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(8097); goto B8097 end else begin D.Step(8092); goto B8092 end;
  B8092:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8095;
    D.Enter(69,D.Frame^);
    Exit;
  B8095:
    begin D.Step(8101); goto B8101 end;
  B8097:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8101;
    D.Enter(67,v2);
    Exit;
  B8101:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 8109;
    D.Invoke(D.Target(2),2);
    Exit;
  B8109:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 8116;
    D.Invoke(D.Target(2),2);
    Exit;
  B8116:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B8118, B8140, B8144, B8146, B8152, B8157, B8159, B8164, B8168, B8171, B8185;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      8118: goto B8118;
      8140: goto B8140;
      8144: goto B8144;
      8146: goto B8146;
      8152: goto B8152;
      8157: goto B8157;
      8159: goto B8159;
      8164: goto B8164;
      8168: goto B8168;
      8171: goto B8171;
      8185: goto B8185;
    else D.Trap('invalid continuation') end;
  B8118:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    if (v7<0) or (v7>2) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Global(18)];
    v10 := Ord(v8 = v9);
    if v10=0 then begin D.ResultWord(0); begin D.Step(8144); goto B8144 end end else begin D.Step(8140); goto B8140 end;
  B8140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8144;
    D.Enter(65,v2);
    Exit;
  B8144:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(8157); goto B8157 end end else begin D.Step(8146); goto B8146 end;
  B8146:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(18)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(8185); goto B8185 end else begin D.Step(8152); goto B8152 end;
  B8152:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8157;
    D.Enter(68,v3);
    Exit;
  B8157:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8185); goto B8185 end else begin D.Step(8159); goto B8159 end;
  B8159:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 8164;
    D.Enter(39,D.Frame^);
    Exit;
  B8164:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 8168;
    D.Enter(51,D.Frame^);
    Exit;
  B8168:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 8171;
    D.Enter(59,v1);
    Exit;
  B8171:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v7)+6)] := 0;
    v8 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v8)+7)] := 0;
    begin D.Step(8185); goto B8185 end;
  B8185:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B8186, B8202, B8203, B8210, B8216, B8227, B8231;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      8186: goto B8186;
      8202: goto B8202;
      8203: goto B8203;
      8210: goto B8210;
      8216: goto B8216;
      8227: goto B8227;
      8231: goto B8231;
    else D.Trap('invalid continuation') end;
  B8186:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Check(v3);
    if (0<0) or (0>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    v7 := Ord(v6 = 36);
    if v7=0 then begin D.Step(8203); goto B8203 end else begin D.Step(8202); goto B8202 end;
  B8202:
    D.ReturnFrame();
    Exit;
  B8203:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8210;
    D.Enter(7,D.Frame^);
    Exit;
  B8210:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8231); goto B8231 end else begin D.Step(8216); goto B8216 end;
  B8216:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+16);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(8231); goto B8231 end else begin D.Step(8227); goto B8227 end;
  B8227:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 8231;
    D.Enter(51,D.Frame^);
    Exit;
  B8231:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B8232, B8239, B8240, B8252, B8255, B8264, B8269;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8232: goto B8232;
      8239: goto B8239;
      8240: goto B8240;
      8252: goto B8252;
      8255: goto B8255;
      8264: goto B8264;
      8269: goto B8269;
    else D.Trap('invalid continuation') end;
  B8232:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(8240); goto B8240 end else begin D.Step(8239); goto B8239 end;
  B8239:
    D.ReturnFrame();
    Exit;
  B8240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8252;
    D.Invoke(D.Target(2),3);
    Exit;
  B8252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(4);
    begin D.Step(8255); goto B8255 end;
  B8255:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8264;
    D.Invoke(D.Target(2),3);
    Exit;
  B8264:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 8269;
    D.Invoke(D.Target(2),2);
    Exit;
  B8269:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B8273, B8279;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      8273: goto B8273;
      8279: goto B8279;
    else D.Trap('invalid continuation') end;
  B8273:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 8279;
    D.Invoke(D.Target(2),1);
    Exit;
  B8279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v7)+6)] := 1;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v9) + (4));
    v11 := LongInt(Int64(v10) + (1));
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.Words[D.Check(Int64(v10)+0)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v14)+1)] := 0;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.Words[D.Check(Int64(v16)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B8320, B8333, B8345, B8371, B8373, B8411, B8415, B8417, B8430, B8433, B8439, B8442, B8450, B8457;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      8320: goto B8320;
      8333: goto B8333;
      8345: goto B8345;
      8371: goto B8371;
      8373: goto B8373;
      8411: goto B8411;
      8415: goto B8415;
      8417: goto B8417;
      8430: goto B8430;
      8433: goto B8433;
      8439: goto B8439;
      8442: goto B8442;
      8450: goto B8450;
      8457: goto B8457;
    else D.Trap('invalid continuation') end;
  B8320:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 8333;
    D.Invoke(D.Target(9),6);
    Exit;
  B8333:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Pool()+328;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(8373); goto B8373 end else begin D.Step(8345); goto B8345 end;
  B8345:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+329;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 8371;
    D.Invoke(D.Target(3),4);
    Exit;
  B8371:
    D.Release(3);
    begin D.Step(8373); goto B8373 end;
  B8373:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Global(24)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Global(23)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := LongInt(Int64(v8) + (4));
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Reserve(2);
    v11 := D.Pool()+330;
    D.Words[D.Check(Int64(v10)+1)] := v11;
    D.Words[D.Check(Int64(v10)+0)] := 21;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(v16)];
    D.ResultWord(v12);
    D.ResultWord(31);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 8411;
    D.Enter(61,v17);
    Exit;
  B8411:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(8417); goto B8417 end else begin D.Step(8415); goto B8415 end;
  B8415:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8417:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8430;
    D.Invoke(D.Target(3),15);
    Exit;
  B8430:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(8457); goto B8457 end else begin D.Step(8433); goto B8433 end;
  B8433:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(8442); goto B8442 end else begin D.Step(8439); goto B8439 end;
  B8439:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(8442); goto B8442 end;
  B8442:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 9999);
    if v3=0 then begin D.Step(8457); goto B8457 end else begin D.Step(8450); goto B8450 end;
  B8450:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 99999;
    begin D.Step(8457); goto B8457 end;
  B8457:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B8459, B8476, B8488, B8494, B8526, B8528, B8570, B8574, B8576, B8580, B8582, B8588, B8599, B8604, B8610, B8615, B8617, B8628, B8634, B8655, B8678, B8682, B8684, B8690, B8701, B8709, B8714, B8734, B8757, B8769, B8770, B8778, B8787, B8789, B8797, B8817, B8840, B8842, B8852, B8854, B8862, B8870, B8876, B8879, B8895, B8918, B8920, B8925;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      8459: goto B8459;
      8476: goto B8476;
      8488: goto B8488;
      8494: goto B8494;
      8526: goto B8526;
      8528: goto B8528;
      8570: goto B8570;
      8574: goto B8574;
      8576: goto B8576;
      8580: goto B8580;
      8582: goto B8582;
      8588: goto B8588;
      8599: goto B8599;
      8604: goto B8604;
      8610: goto B8610;
      8615: goto B8615;
      8617: goto B8617;
      8628: goto B8628;
      8634: goto B8634;
      8655: goto B8655;
      8678: goto B8678;
      8682: goto B8682;
      8684: goto B8684;
      8690: goto B8690;
      8701: goto B8701;
      8709: goto B8709;
      8714: goto B8714;
      8734: goto B8734;
      8757: goto B8757;
      8769: goto B8769;
      8770: goto B8770;
      8778: goto B8778;
      8787: goto B8787;
      8789: goto B8789;
      8797: goto B8797;
      8817: goto B8817;
      8840: goto B8840;
      8842: goto B8842;
      8852: goto B8852;
      8854: goto B8854;
      8862: goto B8862;
      8870: goto B8870;
      8876: goto B8876;
      8879: goto B8879;
      8895: goto B8895;
      8918: goto B8918;
      8920: goto B8920;
      8925: goto B8925;
    else D.Trap('invalid continuation') end;
  B8459:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(19);
    D.ResultWord(0);
    PC := 8476;
    D.Invoke(D.Target(9),6);
    Exit;
  B8476:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Pool()+336;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(8528); goto B8528 end else begin D.Step(8488); goto B8488 end;
  B8488:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(8528); goto B8528 end else begin D.Step(8494); goto B8494 end;
  B8494:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+337;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Check(Int64(v5)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.Words[D.Check(Int64(v5)+1)] := v11;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 8526;
    D.Invoke(D.Target(3),4);
    Exit;
  B8526:
    D.Release(4);
    begin D.Step(8528); goto B8528 end;
  B8528:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Global(24)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Global(23)];
    v8 := D.Words[D.Global(26)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Words[D.Global(28)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := LongInt(Int64(v11) - (1));
    D.Words[D.Check(D.Frame^+12)] := v12;
    v13 := D.Reserve(2);
    v14 := D.Pool()+339;
    D.Words[D.Check(Int64(v13)+1)] := v14;
    D.Words[D.Check(Int64(v13)+0)] := 27;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Words[D.Check(D.Frame^+12)];
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(v19)];
    D.ResultWord(v15);
    D.ResultWord(79);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 8570;
    D.Enter(61,v20);
    Exit;
  B8570:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(8576); goto B8576 end else begin D.Step(8574); goto B8574 end;
  B8574:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8576:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8580;
    D.Enter(74,v2);
    Exit;
  B8580:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(8582); goto B8582 end;
  B8582:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 79);
    if v2=0 then begin D.Step(8604); goto B8604 end else begin D.Step(8588); goto B8588 end;
  B8588:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(8604); goto B8604 end else begin D.Step(8599); goto B8599 end;
  B8599:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(8582); goto B8582 end;
  B8604:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 79);
    if v2=0 then begin D.Step(8617); goto B8617 end else begin D.Step(8610); goto B8610 end;
  B8610:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    PC := 8615;
    D.Enter(72,v3);
    Exit;
  B8615:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8617:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 36);
    if v4=0 then begin D.Step(8682); goto B8682 end else begin D.Step(8628); goto B8628 end;
  B8628:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 8634;
    D.Invoke(D.Target(3),1);
    Exit;
  B8634:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := LongInt(Int64(v4) + (1));
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 8655;
    D.Invoke(D.Target(2),3);
    Exit;
  B8655:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(Int64(v3)+3)];
    D.Store(v5);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v6 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v9) - (v10));
    D.ResultWord(v7);
    D.ResultWord(79);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 8678;
    D.Invoke(D.Target(3),10);
    Exit;
  B8678:
    D.Release(2);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8682:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(8684); goto B8684 end;
  B8684:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 79);
    if v2=0 then begin D.Step(8714); goto B8714 end else begin D.Step(8690); goto B8690 end;
  B8690:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(8714); goto B8714 end else begin D.Step(8701); goto B8701 end;
  B8701:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(8714); goto B8714 end else begin D.Step(8709); goto B8709 end;
  B8709:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(8684); goto B8684 end;
  B8714:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 8734;
    D.Invoke(D.Target(2),3);
    Exit;
  B8734:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(Int64(v3)+3)];
    D.Store(v5);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v6 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v9) - (v10));
    D.ResultWord(v7);
    D.ResultWord(79);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 8757;
    D.Invoke(D.Target(3),10);
    Exit;
  B8757:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(79);
    PC := 8769;
    D.Invoke(D.Target(3),1);
    Exit;
  B8769:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(8770); goto B8770 end;
  B8770:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <= v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(8787); goto B8787 end end else begin D.Step(8778); goto B8778 end;
  B8778:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    D.ResultWord(v4);
    begin D.Step(8787); goto B8787 end;
  B8787:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8770); goto B8770 end else begin D.Step(8789); goto B8789 end;
  B8789:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(8842); goto B8842 end else begin D.Step(8797); goto B8797 end;
  B8797:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 8817;
    D.Invoke(D.Target(2),3);
    Exit;
  B8817:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v5);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v6 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v9) - (v10));
    D.ResultWord(v7);
    D.ResultWord(79);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 8840;
    D.Invoke(D.Target(3),10);
    Exit;
  B8840:
    D.Release(2);
    begin D.Step(8842); goto B8842 end;
  B8842:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v2)+3)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8852;
    D.Enter(64,v6);
    Exit;
  B8852:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8920); goto B8920 end else begin D.Step(8854); goto B8854 end;
  B8854:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8862;
    D.Enter(27,D.Frame^);
    Exit;
  B8862:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8870;
    D.Enter(7,D.Frame^);
    Exit;
  B8870:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(8879); goto B8879 end else begin D.Step(8876); goto B8876 end;
  B8876:
    D.Trap('TRAP 72');
    Exit;
  B8879:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(Int64(v1)+16);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+1)] := 256;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    v7 := LongInt(Int64(v6) + (4));
    D.ResultWord(v7);
    PC := 8895;
    D.Enter(39,D.Frame^);
    Exit;
  B8895:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    D.Words[D.Check(Int64(v2)+7)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(Int64(v4)+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(v8)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    D.Words[D.Check(Int64(v9)+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(v13)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    D.ResultWord(v15);
    PC := 8918;
    D.Enter(51,D.Frame^);
    Exit;
  B8918:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8920:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    PC := 8925;
    D.Enter(72,v3);
    Exit;
  B8925:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B8927, B8940, B8944, B8947, B8954, B8956, B8969;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      8927: goto B8927;
      8940: goto B8940;
      8944: goto B8944;
      8947: goto B8947;
      8954: goto B8954;
      8956: goto B8956;
      8969: goto B8969;
    else D.Trap('invalid continuation') end;
  B8927:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.ResultWord(0);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 8940;
    D.Invoke(D.Target(6),1);
    Exit;
  B8940:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(8947); goto B8947 end else begin D.Step(8944); goto B8944 end;
  B8944:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(8947); goto B8947 end;
  B8947:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 8954;
    D.Enter(76,v4);
    Exit;
  B8954:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8969); goto B8969 end else begin D.Step(8956); goto B8956 end;
  B8956:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v4))] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v7)+5)] := 1;
    begin D.Step(8969); goto B8969 end;
  B8969:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B8970, B8996, B8999, B9004, B9008, B9015, B9017, B9029, B9034, B9038, B9040, B9057, B9059, B9071, B9076, B9081, B9088, B9090, B9103, B9116, B9130, B9136, B9138, B9151, B9164, B9178, B9184, B9206, B9213, B9225, B9232, B9244, B9248;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      8970: goto B8970;
      8996: goto B8996;
      8999: goto B8999;
      9004: goto B9004;
      9008: goto B9008;
      9015: goto B9015;
      9017: goto B9017;
      9029: goto B9029;
      9034: goto B9034;
      9038: goto B9038;
      9040: goto B9040;
      9057: goto B9057;
      9059: goto B9059;
      9071: goto B9071;
      9076: goto B9076;
      9081: goto B9081;
      9088: goto B9088;
      9090: goto B9090;
      9103: goto B9103;
      9116: goto B9116;
      9130: goto B9130;
      9136: goto B9136;
      9138: goto B9138;
      9151: goto B9151;
      9164: goto B9164;
      9178: goto B9178;
      9184: goto B9184;
      9206: goto B9206;
      9213: goto B9213;
      9225: goto B9225;
      9232: goto B9232;
      9244: goto B9244;
      9248: goto B9248;
    else D.Trap('invalid continuation') end;
  B8970:
    D.Reserve(3);
    v1 := D.Pool()+346;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := D.Words[D.Global(32)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v2)+(v5))];
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(v8)];
    v10 := D.Words[D.Check(Int64(v9)+14)];
    v11 := Ord((v10>=0) and (v10<=2));
    D.ResultWord(v10);
    if v11=0 then begin D.Step(9244); goto B9244 end else begin D.Step(8996); goto B8996 end;
  B8996:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8999:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 9004;
    D.Invoke(D.Target(6),1);
    Exit;
  B9004:
    v1 := D.Argument();
    v2 := v1 and (4);
    if v2=0 then begin D.Step(9029); goto B9029 end else begin D.Step(9008); goto B9008 end;
  B9008:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 9015;
    D.Enter(75,v4);
    Exit;
  B9015:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9248); goto B9248 end else begin D.Step(9017); goto B9017 end;
  B9017:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v4))];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.ReturnFrame();
    Exit;
  B9029:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9038); goto B9038 end end else begin D.Step(9034); goto B9034 end;
  B9034:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 13);
    D.ResultWord(v3);
    begin D.Step(9038); goto B9038 end;
  B9038:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9248); goto B9248 end else begin D.Step(9040); goto B9040 end;
  B9040:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v4))];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Check(D.Frame^+5);
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 9057;
    D.Enter(75,v9);
    Exit;
  B9057:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9248); goto B9248 end else begin D.Step(9059); goto B9059 end;
  B9059:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v4))];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.ReturnFrame();
    Exit;
  B9071:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 9076;
    D.Invoke(D.Target(6),1);
    Exit;
  B9076:
    v1 := D.Argument();
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9130); goto B9130 end else begin D.Step(9081); goto B9081 end;
  B9081:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 9088;
    D.Enter(76,v4);
    Exit;
  B9088:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9248); goto B9248 end else begin D.Step(9090); goto B9090 end;
  B9090:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v4))];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    D.ResultWord(v6);
    PC := 9103;
    D.Enter(71,v8);
    Exit;
  B9103:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v1) + (v4));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    D.ResultWord(v6);
    PC := 9116;
    D.Enter(72,v8);
    Exit;
  B9116:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v4))] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v7)+5)] := 1;
    D.ReturnFrame();
    Exit;
  B9130:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9136;
    D.Enter(76,v2);
    Exit;
  B9136:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9248); goto B9248 end else begin D.Step(9138); goto B9138 end;
  B9138:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v4))];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    D.ResultWord(v6);
    PC := 9151;
    D.Enter(71,v8);
    Exit;
  B9151:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v1) + (v4));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    D.ResultWord(v6);
    PC := 9164;
    D.Enter(72,v8);
    Exit;
  B9164:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v4))] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v7)+5)] := 1;
    D.ReturnFrame();
    Exit;
  B9178:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(9206); goto B9206 end else begin D.Step(9184); goto B9184 end;
  B9184:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v4))];
    v7 := D.Words[D.Global(31)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(v8)];
    v10 := D.Words[D.Check(Int64(v9)+13)];
    v11 := D.Words[D.Global(32)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v7)+(v10))];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := Ord(v13=0);
    D.Words[D.Check(Int64(v6)+6)] := v14;
    D.ReturnFrame();
    Exit;
  B9206:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(9225); goto B9225 end else begin D.Step(9213); goto B9213 end;
  B9213:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v4))];
    D.Words[D.Check(Int64(v6)+6)] := 1;
    D.ReturnFrame();
    Exit;
  B9225:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 38);
    if v3=0 then begin D.Step(9248); goto B9248 end else begin D.Step(9232); goto B9232 end;
  B9232:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v4))];
    D.Words[D.Check(Int64(v6)+6)] := 0;
    D.ReturnFrame();
    Exit;
  B9244:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B9248:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B9249, B9266, B9268, B9270, B9272, B9275, B9277, B9280;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      9249: goto B9249;
      9266: goto B9266;
      9268: goto B9268;
      9270: goto B9270;
      9272: goto B9272;
      9275: goto B9275;
      9277: goto B9277;
      9280: goto B9280;
    else D.Trap('invalid continuation') end;
  B9249:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v4))];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(9270); goto B9270 end else begin D.Step(9266); goto B9266 end;
  B9266:
    PC := 9268;
    D.Enter(77,D.Frame^);
    Exit;
  B9268:
    begin D.Step(9272); goto B9272 end;
  B9270:
    PC := 9272;
    D.Enter(78,D.Frame^);
    Exit;
  B9272:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(9280); goto B9280 end else begin D.Step(9275); goto B9275 end;
  B9275:
    PC := 9277;
    D.Enter(49,D.Frame^);
    Exit;
  B9277:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 9280;
    D.Enter(59,v1);
    Exit;
  B9280:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B9281, B9290, B9291, B9333, B9351, B9365, B9374;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      9281: goto B9281;
      9290: goto B9290;
      9291: goto B9291;
      9333: goto B9333;
      9351: goto B9351;
      9365: goto B9365;
      9374: goto B9374;
    else D.Trap('invalid continuation') end;
  B9281:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9291); goto B9291 end else begin D.Step(9290); goto B9290 end;
  B9290:
    D.ReturnFrame();
    Exit;
  B9291:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v4))];
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Global(31)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Global(32)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Words[D.Global(31)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+13)];
    v15 := D.Words[D.Global(32)];
    if (v14<0) or (v14>v15) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v12)+(v14))];
    D.Words[D.Check(Int64(v7)+(v10))] := v16;
    v17 := D.Words[D.Global(31)];
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(Int64(v18)+13)];
    v20 := D.Words[D.Global(32)];
    if (v19<0) or (v19>v20) then D.Trap('range');
    v21 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v17)+(v19))] := v21;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(9333); goto B9333 end;
  B9333:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(31)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+13)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Global(32)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v5)+(v8))];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v10);
    PC := 9351;
    D.Enter(48,D.Frame^);
    Exit;
  B9351:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(31)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Global(32)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v4)+(v6))];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v8);
    PC := 9365;
    D.Enter(48,D.Frame^);
    Exit;
  B9365:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(9333); goto B9333 end else begin D.Step(9374); goto B9374 end;
  B9374:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (13));
    Dec(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B9379, B9390, B9391, B9433, B9451, B9465, B9474;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      9379: goto B9379;
      9390: goto B9390;
      9391: goto B9391;
      9433: goto B9433;
      9451: goto B9451;
      9465: goto B9465;
      9474: goto B9474;
    else D.Trap('invalid continuation') end;
  B9379:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Global(32)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(9391); goto B9391 end else begin D.Step(9390); goto B9390 end;
  B9390:
    D.ReturnFrame();
    Exit;
  B9391:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v4))];
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Global(31)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Global(32)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Words[D.Global(31)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+13)];
    v15 := D.Words[D.Global(32)];
    if (v14<0) or (v14>v15) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v12)+(v14))];
    D.Words[D.Check(Int64(v7)+(v10))] := v16;
    v17 := D.Words[D.Global(31)];
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(Int64(v18)+13)];
    v20 := D.Words[D.Global(32)];
    if (v19<0) or (v19>v20) then D.Trap('range');
    v21 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v17)+(v19))] := v21;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(9433); goto B9433 end;
  B9433:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(31)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+13)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Global(32)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v5)+(v8))];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v10);
    PC := 9451;
    D.Enter(48,D.Frame^);
    Exit;
  B9451:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(31)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Global(32)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v4)+(v6))];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v8);
    PC := 9465;
    D.Enter(48,D.Frame^);
    Exit;
  B9465:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(9433); goto B9433 end else begin D.Step(9474); goto B9474 end;
  B9474:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (13));
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B9479, B9497, B9501, B9506, B9509, B9515, B9536, B9546;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9479: goto B9479;
      9497: goto B9497;
      9501: goto B9501;
      9506: goto B9506;
      9509: goto B9509;
      9515: goto B9515;
      9536: goto B9536;
      9546: goto B9546;
    else D.Trap('invalid continuation') end;
  B9479:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Global(32)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(9506); goto B9506 end else begin D.Step(9497); goto B9497 end;
  B9497:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9501;
    D.Enter(71,v2);
    Exit;
  B9501:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9506;
    D.Enter(72,v2);
    Exit;
  B9506:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(9509); goto B9509 end;
  B9509:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(32)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(9536); goto B9536 end else begin D.Step(9515); goto B9515 end;
  B9515:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(32)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(31)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Global(32)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v4)+(v6))];
    D.Words[D.Check(Int64(v1)+(v2))] := v8;
    v9 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(9509); goto B9509 end;
  B9536:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(32)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    PC := 9546;
    D.Enter(49,D.Frame^);
    Exit;
  B9546:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B9547, B9573, B9579, B9585, B9587, B9590, B9592, B9594, B9605, B9617, B9620, B9632, B9637, B9649, B9658, B9662, B9665, B9667, B9669, B9671, B9673, B9675, B9677, B9679, B9681, B9683, B9685, B9687, B9689, B9691, B9703, B9712, B9723, B9725, B9729, B9731, B9735, B9737, B9738, B9742, B9747, B9759, B9763, B9765, B9777, B9782, B9794, B9803, B9807, B9810, B9812, B9817, B9822, B9831, B9835, B9841, B9846, B9856, B9861, B9865, B9870, B9879, B9888, B9899, B9902, B9905, B9908, B9910, B9913, B9915, B9918, B9920, B9923, B9924, B9928, B9934, B9937, B9940, B9945, B9947, B9951, B9957, B9961;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      9547: goto B9547;
      9573: goto B9573;
      9579: goto B9579;
      9585: goto B9585;
      9587: goto B9587;
      9590: goto B9590;
      9592: goto B9592;
      9594: goto B9594;
      9605: goto B9605;
      9617: goto B9617;
      9620: goto B9620;
      9632: goto B9632;
      9637: goto B9637;
      9649: goto B9649;
      9658: goto B9658;
      9662: goto B9662;
      9665: goto B9665;
      9667: goto B9667;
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
      9703: goto B9703;
      9712: goto B9712;
      9723: goto B9723;
      9725: goto B9725;
      9729: goto B9729;
      9731: goto B9731;
      9735: goto B9735;
      9737: goto B9737;
      9738: goto B9738;
      9742: goto B9742;
      9747: goto B9747;
      9759: goto B9759;
      9763: goto B9763;
      9765: goto B9765;
      9777: goto B9777;
      9782: goto B9782;
      9794: goto B9794;
      9803: goto B9803;
      9807: goto B9807;
      9810: goto B9810;
      9812: goto B9812;
      9817: goto B9817;
      9822: goto B9822;
      9831: goto B9831;
      9835: goto B9835;
      9841: goto B9841;
      9846: goto B9846;
      9856: goto B9856;
      9861: goto B9861;
      9865: goto B9865;
      9870: goto B9870;
      9879: goto B9879;
      9888: goto B9888;
      9899: goto B9899;
      9902: goto B9902;
      9905: goto B9905;
      9908: goto B9908;
      9910: goto B9910;
      9913: goto B9913;
      9915: goto B9915;
      9918: goto B9918;
      9920: goto B9920;
      9923: goto B9923;
      9924: goto B9924;
      9928: goto B9928;
      9934: goto B9934;
      9937: goto B9937;
      9940: goto B9940;
      9945: goto B9945;
      9947: goto B9947;
      9951: goto B9951;
      9957: goto B9957;
      9961: goto B9961;
    else D.Trap('invalid continuation') end;
  B9547:
    D.Reserve(14);
    v1 := D.Pool()+349;
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Pool()+494;
    D.Words[D.Check(D.Frame^+16)] := v2;
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+11)] := v3;
    PC := 9573;
    D.Enter(37,D.Frame^);
    Exit;
  B9573:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 9579;
    D.Invoke(D.Target(15),3);
    Exit;
  B9579:
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 9585;
    D.Enter(39,D.Frame^);
    Exit;
  B9585:
    PC := 9587;
    D.Enter(44,D.Frame^);
    Exit;
  B9587:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9590;
    D.Enter(51,D.Frame^);
    Exit;
  B9590:
    PC := 9592;
    D.Enter(46,D.Frame^);
    Exit;
  B9592:
    PC := 9594;
    D.Enter(49,D.Frame^);
    Exit;
  B9594:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+260;
    D.ForwardWords(v1,v2,20);
    PC := 9605;
    D.Enter(59,D.Frame^);
    Exit;
  B9605:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(9617); goto B9617 end;
  B9617:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(9765); goto B9765 end else begin D.Step(9620); goto B9620 end;
  B9620:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>2) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v6);
    PC := 9632;
    D.Enter(50,D.Frame^);
    Exit;
  B9632:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 9637;
    D.Invoke(D.Target(12),1);
    Exit;
  B9637:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>2) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v6);
    PC := 9649;
    D.Enter(50,D.Frame^);
    Exit;
  B9649:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (5));
    v3 := Ord((v2>=0) and (v2<=142));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(9737); goto B9737 end else begin D.Step(9658); goto B9658 end;
  B9658:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9662:
    D.Finished^ := True;
    Exit;
  B9665:
    begin D.Step(9617); goto B9617 end;
  B9667:
    PC := 9669;
    D.Enter(53,D.Frame^);
    Exit;
  B9669:
    begin D.Step(9617); goto B9617 end;
  B9671:
    PC := 9673;
    D.Enter(54,D.Frame^);
    Exit;
  B9673:
    begin D.Step(9617); goto B9617 end;
  B9675:
    PC := 9677;
    D.Enter(56,D.Frame^);
    Exit;
  B9677:
    begin D.Step(9617); goto B9617 end;
  B9679:
    PC := 9681;
    D.Enter(55,D.Frame^);
    Exit;
  B9681:
    begin D.Step(9617); goto B9617 end;
  B9683:
    PC := 9685;
    D.Enter(58,D.Frame^);
    Exit;
  B9685:
    begin D.Step(9617); goto B9617 end;
  B9687:
    PC := 9689;
    D.Enter(57,D.Frame^);
    Exit;
  B9689:
    begin D.Step(9617); goto B9617 end;
  B9691:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(21)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Global(21)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(9617); goto B9617 end;
  B9703:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(21)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(9617); goto B9617 end;
  B9712:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+260;
    D.ForwardWords(v1,v2,20);
    PC := 9723;
    D.Enter(59,D.Frame^);
    Exit;
  B9723:
    begin D.Step(9617); goto B9617 end;
  B9725:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 9729;
    D.Enter(70,D.Frame^);
    Exit;
  B9729:
    begin D.Step(9617); goto B9617 end;
  B9731:
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 9735;
    D.Enter(70,D.Frame^);
    Exit;
  B9735:
    begin D.Step(9617); goto B9617 end;
  B9737:
    v1 := D.Argument();
    begin D.Step(9738); goto B9738 end;
  B9738:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9742;
    D.Invoke(D.Target(6),1);
    Exit;
  B9742:
    v1 := D.Argument();
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9617); goto B9617 end else begin D.Step(9747); goto B9747 end;
  B9747:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Global(18)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(9617); goto B9617 end else begin D.Step(9759); goto B9759 end;
  B9759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 9763;
    D.Enter(70,D.Frame^);
    Exit;
  B9763:
    begin D.Step(9617); goto B9617 end;
  B9765:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Global(31)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v6);
    PC := 9777;
    D.Enter(48,D.Frame^);
    Exit;
  B9777:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 9782;
    D.Invoke(D.Target(12),1);
    Exit;
  B9782:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Global(31)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Global(32)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v6);
    PC := 9794;
    D.Enter(48,D.Frame^);
    Exit;
  B9794:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (5));
    v3 := Ord((v2>=0) and (v2<=144));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(9923); goto B9923 end else begin D.Step(9803); goto B9803 end;
  B9803:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9807:
    D.Finished^ := True;
    Exit;
  B9810:
    begin D.Step(9617); goto B9617 end;
  B9812:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(9617); goto B9617 end else begin D.Step(9817); goto B9817 end;
  B9817:
    v1 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(9617); goto B9617 end;
  B9822:
    v1 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v1)],8);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(9617); goto B9617 end else begin D.Step(9831); goto B9831 end;
  B9831:
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(9617); goto B9617 end;
  B9835:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Global(32)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(9617); goto B9617 end else begin D.Step(9841); goto B9841 end;
  B9841:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(9617); goto B9617 end;
  B9846:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],8);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Global(32)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(9617); goto B9617 end else begin D.Step(9856); goto B9856 end;
  B9856:
    v1 := D.Words[D.Global(32)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(9617); goto B9617 end;
  B9861:
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(9617); goto B9617 end;
  B9865:
    v1 := D.Words[D.Global(32)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(9617); goto B9617 end;
  B9870:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := KronosDivide(v2,3,kdMod);
    D.Words[D.Check(D.Frame^+14)] := v3;
    begin D.Step(9617); goto B9617 end;
  B9879:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := KronosDivide(v2,3,kdMod);
    D.Words[D.Check(D.Frame^+14)] := v3;
    begin D.Step(9617); goto B9617 end;
  B9888:
    D.Words[D.Check(D.Frame^+12)] := 1;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+280;
    D.ForwardWords(v1,v2,18);
    PC := 9899;
    D.Enter(59,D.Frame^);
    Exit;
  B9899:
    begin D.Step(9617); goto B9617 end;
  B9902:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9905;
    D.Enter(73,D.Frame^);
    Exit;
  B9905:
    begin D.Step(9617); goto B9617 end;
  B9908:
    PC := 9910;
    D.Enter(81,D.Frame^);
    Exit;
  B9910:
    begin D.Step(9617); goto B9617 end;
  B9913:
    PC := 9915;
    D.Enter(79,D.Frame^);
    Exit;
  B9915:
    begin D.Step(9617); goto B9617 end;
  B9918:
    PC := 9920;
    D.Enter(80,D.Frame^);
    Exit;
  B9920:
    begin D.Step(9617); goto B9617 end;
  B9923:
    v1 := D.Argument();
    begin D.Step(9924); goto B9924 end;
  B9924:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9928;
    D.Invoke(D.Target(6),1);
    Exit;
  B9928:
    v1 := D.Argument();
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9617); goto B9617 end else begin D.Step(9934); goto B9934 end;
  B9934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9937;
    D.Enter(73,D.Frame^);
    Exit;
  B9937:
    begin D.Step(9617); goto B9617 end;
  B9940:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 9945;
    D.Invoke(D.Target(15),4);
    Exit;
  B9945:
    PC := 9947;
    D.Enter(47,D.Frame^);
    Exit;
  B9947:
    D.ResultWord(1);
    PC := 9951;
    D.Invoke(D.Target(10),27);
    Exit;
  B9951:
    v1 := D.Words[D.Global(30)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9957;
    D.Invoke(D.Target(10),8);
    Exit;
  B9957:
    D.ResultWord(0);
    PC := 9961;
    D.Invoke(D.Target(10),13);
    Exit;
  B9961:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B9962, B9996, B10001, B10005, B10016, B10020, B10023, B10025, B10039, B10041, B10044, B10052, B10057, B10062, B10070, B10075, B10086, B10091, B10096, B10101;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9962: goto B9962;
      9996: goto B9996;
      10001: goto B10001;
      10005: goto B10005;
      10016: goto B10016;
      10020: goto B10020;
      10023: goto B10023;
      10025: goto B10025;
      10039: goto B10039;
      10041: goto B10041;
      10044: goto B10044;
      10052: goto B10052;
      10057: goto B10057;
      10062: goto B10062;
      10070: goto B10070;
      10075: goto B10075;
      10086: goto B10086;
      10091: goto B10091;
      10096: goto B10096;
      10101: goto B10101;
    else D.Trap('invalid continuation') end;
  B9962:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 31;
    v6 := D.Pool()+637;
    D.ResultWord(v6);
    D.ResultWord(5);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Pool()+2;
    D.Words[D.Check(Int64(v7)+1)] := v9;
    D.RestoreValues(v7);
    D.ResultWord(1);
    PC := 9996;
    D.Invoke(D.Target(3),4);
    Exit;
  B9996:
    D.Release(4);
    D.ResultWord(1);
    PC := 10001;
    D.Enter(30,D.Frame^);
    Exit;
  B10001:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 10005;
    D.Invoke(D.Target(1),18);
    Exit;
  B10005:
    v1 := D.Argument();
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Global(9)];
    D.ResultWord(v5);
    PC := 10016;
    D.Invoke(D.Target(1),18);
    Exit;
  B10016:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(10023); goto B10023 end else begin D.Step(10020); goto B10020 end;
  B10020:
    D.Trap('TRAP 72');
    Exit;
  B10023:
    PC := 10025;
    D.Enter(52,D.Frame^);
    Exit;
  B10025:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+134)] := 0;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v2)+131)] := 0;
    v3 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v3)+135)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 10039;
    D.Enter(12,D.Frame^);
    Exit;
  B10039:
    PC := 10041;
    D.Enter(29,D.Frame^);
    Exit;
  B10041:
    D.ResultWord(0);
    PC := 10044;
    D.Enter(17,D.Frame^);
    Exit;
  B10044:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(640);
    PC := 10052;
    D.Invoke(D.Target(1),31);
    Exit;
  B10052:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 10057;
    D.Enter(4,D.Frame^);
    Exit;
  B10057:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+144)];
    D.ResultWord(v2);
    PC := 10062;
    D.Enter(17,D.Frame^);
    Exit;
  B10062:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(48);
    PC := 10070;
    D.Invoke(D.Target(1),31);
    Exit;
  B10070:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 10075;
    D.Enter(4,D.Frame^);
    Exit;
  B10075:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(Int64(v2)+144)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := D.Check(Int64(v4)+48);
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 10086;
    D.Invoke(D.Target(1),19);
    Exit;
  B10086:
    v1 := D.Pool()+639;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 10091;
    D.Enter(4,D.Frame^);
    Exit;
  B10091:
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 10096;
    D.Invoke(D.Target(1),3);
    Exit;
  B10096:
    v1 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 10101;
    D.Enter(4,D.Frame^);
    Exit;
  B10101:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B10102, B10104, B10109, B10118, B10125, B10127, B10139, B10150, B10153;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      10102: goto B10102;
      10104: goto B10104;
      10109: goto B10109;
      10118: goto B10118;
      10125: goto B10125;
      10127: goto B10127;
      10139: goto B10139;
      10150: goto B10150;
      10153: goto B10153;
    else D.Trap('invalid continuation') end;
  B10102:
    D.Reserve(1);
    begin D.Step(10104); goto B10104 end;
  B10104:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 10109;
    D.Invoke(D.Target(12),1);
    Exit;
  B10109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 89);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10125); goto B10125 end end else begin D.Step(10118); goto B10118 end;
  B10118:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 78);
    D.ResultWord(v3);
    begin D.Step(10125); goto B10125 end;
  B10125:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10104); goto B10104 end else begin D.Step(10127); goto B10127 end;
  B10127:
    v1 := D.Pool()+640;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 10139;
    D.Invoke(D.Target(10),5);
    Exit;
  B10139:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    v3 := Ord(v2 <> 89);
    if v3=0 then begin D.Step(10153); goto B10153 end else begin D.Step(10150); goto B10150 end;
  B10150:
    D.Finished^ := True;
    Exit;
  B10153:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B10154, B10198, B10212, B10217, B10222, B10230, B10231, B10234, B10244, B10269, B10273, B10298, B10300, B10312, B10318, B10329, B10336, B10342, B10353, B10358, B10371, B10377, B10381, B10391, B10399, B10401, B10414, B10418, B10431, B10436, B10443, B10449, B10451, B10457, B10462, B10468, B10474, B10485, B10491, B10500, B10506, B10510, B10516, B10527, B10532, B10538, B10549;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      10154: goto B10154;
      10198: goto B10198;
      10212: goto B10212;
      10217: goto B10217;
      10222: goto B10222;
      10230: goto B10230;
      10231: goto B10231;
      10234: goto B10234;
      10244: goto B10244;
      10269: goto B10269;
      10273: goto B10273;
      10298: goto B10298;
      10300: goto B10300;
      10312: goto B10312;
      10318: goto B10318;
      10329: goto B10329;
      10336: goto B10336;
      10342: goto B10342;
      10353: goto B10353;
      10358: goto B10358;
      10371: goto B10371;
      10377: goto B10377;
      10381: goto B10381;
      10391: goto B10391;
      10399: goto B10399;
      10401: goto B10401;
      10414: goto B10414;
      10418: goto B10418;
      10431: goto B10431;
      10436: goto B10436;
      10443: goto B10443;
      10449: goto B10449;
      10451: goto B10451;
      10457: goto B10457;
      10462: goto B10462;
      10468: goto B10468;
      10474: goto B10474;
      10485: goto B10485;
      10491: goto B10491;
      10500: goto B10500;
      10506: goto B10506;
      10510: goto B10510;
      10516: goto B10516;
      10527: goto B10527;
      10532: goto B10532;
      10538: goto B10538;
      10549: goto B10549;
    else D.Trap('invalid continuation') end;
  B10154:
    D.SaveValues();
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 31;
    v6 := D.Pool()+642;
    D.ResultWord(v6);
    D.ResultWord(5);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Pool()+2;
    D.Words[D.Check(Int64(v7)+1)] := v9;
    D.RestoreValues(v7);
    D.ResultWord(1);
    PC := 10198;
    D.Invoke(D.Target(3),4);
    Exit;
  B10198:
    D.Release(4);
    v1 := D.Global(9);
    v2 := D.Words[D.Global(11)];
    v3 := D.Pool()+644;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 10212;
    D.Invoke(D.Target(1),1);
    Exit;
  B10212:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 10217;
    D.Enter(4,D.Frame^);
    Exit;
  B10217:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10222;
    D.Invoke(D.Target(3),1);
    Exit;
  B10222:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(10234); goto B10234 end else begin D.Step(10230); goto B10230 end;
  B10230:
    PC := 10231;
    D.Enter(1,D.Frame^);
    Exit;
  B10231:
    D.Finished^ := True;
    Exit;
  B10234:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 47);
    if v5=0 then begin D.Step(10273); goto B10273 end else begin D.Step(10244); goto B10244 end;
  B10244:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+645;
    D.ResultWord(v4);
    D.ResultWord(13);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 10269;
    D.Invoke(D.Target(3),4);
    Exit;
  B10269:
    D.Release(3);
    begin D.Step(10300); goto B10300 end;
  B10273:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+649;
    D.ResultWord(v4);
    D.ResultWord(14);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 10298;
    D.Invoke(D.Target(3),4);
    Exit;
  B10298:
    D.Release(3);
    begin D.Step(10300); goto B10300 end;
  B10300:
    v1 := D.Check(D.Frame^+13);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Pool()+653;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 10312;
    D.Invoke(D.Target(1),1);
    Exit;
  B10312:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10329); goto B10329 end else begin D.Step(10318); goto B10318 end;
  B10318:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+24;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 10329;
    D.Enter(3,D.Frame^);
    Exit;
  B10329:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 10336;
    D.Invoke(D.Target(1),24);
    Exit;
  B10336:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10353); goto B10353 end else begin D.Step(10342); goto B10342 end;
  B10342:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+654;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 10353;
    D.Enter(3,D.Frame^);
    Exit;
  B10353:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(10377); goto B10377 end else begin D.Step(10358); goto B10358 end;
  B10358:
    v1 := D.Pool()+657;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 10371;
    D.Invoke(D.Target(4),12);
    Exit;
  B10371:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B10377:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 10381;
    D.Invoke(D.Target(1),18);
    Exit;
  B10381:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1 > 65536);
    if v2=0 then begin D.Step(10399); goto B10399 end else begin D.Step(10391); goto B10391 end;
  B10391:
    D.Words[D.Check(D.Frame^+9)] := 65536;
    begin D.Step(10401); goto B10401 end;
  B10399:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(10401); goto B10401 end;
  B10401:
    v1 := D.Pool()+665;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 10414;
    D.Invoke(D.Target(10),5);
    Exit;
  B10414:
    D.Release(1);
    PC := 10418;
    D.Enter(83,D.Frame^);
    Exit;
  B10418:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 10431;
    D.Invoke(D.Target(2),3);
    Exit;
  B10431:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(10491); goto B10491 end else begin D.Step(10436); goto B10436 end;
  B10436:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(10449); goto B10449 end else begin D.Step(10443); goto B10443 end;
  B10443:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(10451); goto B10451 end;
  B10449:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(10451); goto B10451 end;
  B10451:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10457;
    D.Invoke(D.Target(1),30);
    Exit;
  B10457:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 10462;
    D.Enter(4,D.Frame^);
    Exit;
  B10462:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10468;
    D.Invoke(D.Target(1),31);
    Exit;
  B10468:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10485); goto B10485 end else begin D.Step(10474); goto B10474 end;
  B10474:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+30;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 10485;
    D.Enter(3,D.Frame^);
    Exit;
  B10485:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(10431); goto B10431 end;
  B10491:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 10500;
    D.Invoke(D.Target(2),3);
    Exit;
  B10500:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    PC := 10506;
    D.Invoke(D.Target(1),17);
    Exit;
  B10506:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 10510;
    D.Invoke(D.Target(1),19);
    Exit;
  B10510:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10527); goto B10527 end else begin D.Step(10516); goto B10516 end;
  B10516:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+673;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 10527;
    D.Enter(3,D.Frame^);
    Exit;
  B10527:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 10532;
    D.Invoke(D.Target(1),3);
    Exit;
  B10532:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10549); goto B10549 end else begin D.Step(10538); goto B10538 end;
  B10538:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+32;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 10549;
    D.Enter(3,D.Frame^);
    Exit;
  B10549:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B10550, B10593, B10607, B10612, B10623, B10629, B10639, B10645, B10650, B10663, B10669, B10673, B10681, B10694, B10700, B10715, B10730, B10734, B10745, B10751, B10756, B10762, B10768, B10778, B10786, B10792, B10802, B10808, B10814, B10824, B10832, B10840, B10846, B10856, B10865, B10870, B10876, B10886;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      10550: goto B10550;
      10593: goto B10593;
      10607: goto B10607;
      10612: goto B10612;
      10623: goto B10623;
      10629: goto B10629;
      10639: goto B10639;
      10645: goto B10645;
      10650: goto B10650;
      10663: goto B10663;
      10669: goto B10669;
      10673: goto B10673;
      10681: goto B10681;
      10694: goto B10694;
      10700: goto B10700;
      10715: goto B10715;
      10730: goto B10730;
      10734: goto B10734;
      10745: goto B10745;
      10751: goto B10751;
      10756: goto B10756;
      10762: goto B10762;
      10768: goto B10768;
      10778: goto B10778;
      10786: goto B10786;
      10792: goto B10792;
      10802: goto B10802;
      10808: goto B10808;
      10814: goto B10814;
      10824: goto B10824;
      10832: goto B10832;
      10840: goto B10840;
      10846: goto B10846;
      10856: goto B10856;
      10865: goto B10865;
      10870: goto B10870;
      10876: goto B10876;
      10886: goto B10886;
    else D.Trap('invalid continuation') end;
  B10550:
    D.SaveValues();
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v2;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v3 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 31;
    v6 := D.Pool()+674;
    D.ResultWord(v6);
    D.ResultWord(5);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Pool()+2;
    D.Words[D.Check(Int64(v7)+1)] := v9;
    D.RestoreValues(v7);
    D.ResultWord(1);
    PC := 10593;
    D.Invoke(D.Target(3),4);
    Exit;
  B10593:
    D.Release(4);
    v1 := D.Global(9);
    v2 := D.Words[D.Global(11)];
    v3 := D.Pool()+676;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 10607;
    D.Invoke(D.Target(1),1);
    Exit;
  B10607:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 10612;
    D.Enter(4,D.Frame^);
    Exit;
  B10612:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Pool()+677;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 10623;
    D.Invoke(D.Target(1),1);
    Exit;
  B10623:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10639); goto B10639 end else begin D.Step(10629); goto B10629 end;
  B10629:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+24;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10639;
    D.Enter(3,D.Frame^);
    Exit;
  B10639:
    D.ResultWord(4);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 10645;
    D.Invoke(D.Target(1),22);
    Exit;
  B10645:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(10669); goto B10669 end else begin D.Step(10650); goto B10650 end;
  B10650:
    v1 := D.Pool()+678;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 10663;
    D.Invoke(D.Target(4),12);
    Exit;
  B10663:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B10669:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 10673;
    D.Invoke(D.Target(1),18);
    Exit;
  B10673:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := Ord(v1 > 4096);
    if v2=0 then begin D.Step(10700); goto B10700 end else begin D.Step(10681); goto B10681 end;
  B10681:
    v1 := D.Pool()+686;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(11)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 10694;
    D.Invoke(D.Target(4),12);
    Exit;
  B10694:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B10700:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    D.ResultWord(1);
    PC := 10715;
    D.Invoke(D.Target(2),3);
    Exit;
  B10715:
    v1 := D.Pool()+693;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(11)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 10730;
    D.Invoke(D.Target(10),5);
    Exit;
  B10730:
    D.Release(2);
    PC := 10734;
    D.Enter(83,D.Frame^);
    Exit;
  B10734:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 10745;
    D.Invoke(D.Target(9),5);
    Exit;
  B10745:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10751;
    D.Invoke(D.Target(1),30);
    Exit;
  B10751:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 10756;
    D.Enter(4,D.Frame^);
    Exit;
  B10756:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    PC := 10762;
    D.Invoke(D.Target(1),16);
    Exit;
  B10762:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10778); goto B10778 end else begin D.Step(10768); goto B10768 end;
  B10768:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+36;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10778;
    D.Enter(3,D.Frame^);
    Exit;
  B10778:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 10786;
    D.Invoke(D.Target(1),34);
    Exit;
  B10786:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10802); goto B10802 end else begin D.Step(10792); goto B10792 end;
  B10792:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+34;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10802;
    D.Enter(3,D.Frame^);
    Exit;
  B10802:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 10808;
    D.Invoke(D.Target(1),16);
    Exit;
  B10808:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10824); goto B10824 end else begin D.Step(10814); goto B10814 end;
  B10814:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+36;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10824;
    D.Enter(3,D.Frame^);
    Exit;
  B10824:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 10832;
    D.Invoke(D.Target(9),1);
    Exit;
  B10832:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 10840;
    D.Invoke(D.Target(1),31);
    Exit;
  B10840:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10856); goto B10856 end else begin D.Step(10846); goto B10846 end;
  B10846:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+30;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10856;
    D.Enter(3,D.Frame^);
    Exit;
  B10856:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 10865;
    D.Invoke(D.Target(2),3);
    Exit;
  B10865:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 10870;
    D.Invoke(D.Target(1),3);
    Exit;
  B10870:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10886); goto B10886 end else begin D.Step(10876); goto B10876 end;
  B10876:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+32;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10886;
    D.Enter(3,D.Frame^);
    Exit;
  B10886:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B10887, B10895, B10909, B10916;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      10887: goto B10887;
      10895: goto B10895;
      10909: goto B10909;
      10916: goto B10916;
    else D.Trap('invalid continuation') end;
  B10887:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(10916); goto B10916 end else begin D.Step(10895); goto B10895 end;
  B10895:
    v1 := D.Pool()+703;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 10909;
    D.Invoke(D.Target(4),12);
    Exit;
  B10909:
    D.Release(1);
    D.ResultWord(165);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B10916:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+17)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+(v4))] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (15));
    Inc(D.Words[D.Check(v9)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B10932, B10977, B10981, B10985, B10989, B10993, B10997, B11001, B11005, B11010, B11014, B11020, B11026, B11030, B11034, B11039, B11044, B11052, B11056, B11062, B11069, B11073, B11088, B11092, B11101, B11107, B11111, B11113, B11124, B11128, B11132, B11141, B11153, B11191;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      10932: goto B10932;
      10977: goto B10977;
      10981: goto B10981;
      10985: goto B10985;
      10989: goto B10989;
      10993: goto B10993;
      10997: goto B10997;
      11001: goto B11001;
      11005: goto B11005;
      11010: goto B11010;
      11014: goto B11014;
      11020: goto B11020;
      11026: goto B11026;
      11030: goto B11030;
      11034: goto B11034;
      11039: goto B11039;
      11044: goto B11044;
      11052: goto B11052;
      11056: goto B11056;
      11062: goto B11062;
      11069: goto B11069;
      11073: goto B11073;
      11088: goto B11088;
      11092: goto B11092;
      11101: goto B11101;
      11107: goto B11107;
      11111: goto B11111;
      11113: goto B11113;
      11124: goto B11124;
      11128: goto B11128;
      11132: goto B11132;
      11141: goto B11141;
      11153: goto B11153;
      11191: goto B11191;
    else D.Trap('invalid continuation') end;
  B10932:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v3)+15)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := LongInt(Int64(v8) + (9));
    v10 := LongInt(Int64(v9) + (2));
    v11 := LongInt(Int64(v10) + (4));
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    v17 := LongInt(Int64(v14) - (v16));
    D.Words[D.Check(D.Frame^+9)] := v17;
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Check(Int64(v18)+16);
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+3)];
    v22 := LongInt(Int64(v19) + (v21));
    D.Words[D.Check(D.Frame^+7)] := v22;
    v23 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(6);
    PC := 10977;
    D.Enter(87,v23);
    Exit;
  B10977:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(6);
    PC := 10981;
    D.Enter(87,v1);
    Exit;
  B10981:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 10985;
    D.Enter(87,v1);
    Exit;
  B10985:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 10989;
    D.Enter(87,v1);
    Exit;
  B10989:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 10993;
    D.Enter(87,v1);
    Exit;
  B10993:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 10997;
    D.Enter(87,v1);
    Exit;
  B10997:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 11001;
    D.Enter(87,v2);
    Exit;
  B11001:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 11005;
    D.Enter(87,v2);
    Exit;
  B11005:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 11010;
    D.Enter(87,v3);
    Exit;
  B11010:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 11014;
    D.Enter(87,v1);
    Exit;
  B11014:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 11020;
    D.Enter(87,v3);
    Exit;
  B11020:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(65535);
    PC := 11026;
    D.Enter(87,v1);
    Exit;
  B11026:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 11030;
    D.Enter(87,v1);
    Exit;
  B11030:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(11034); goto B11034 end;
  B11034:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(11052); goto B11052 end else begin D.Step(11039); goto B11039 end;
  B11039:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 11044;
    D.Enter(87,v3);
    Exit;
  B11044:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(11034); goto B11034 end;
  B11052:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 11056;
    D.Enter(87,v2);
    Exit;
  B11056:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 11062;
    D.Enter(87,v3);
    Exit;
  B11062:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(13) + (v2));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 11069;
    D.Enter(87,v4);
    Exit;
  B11069:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(13);
    PC := 11073;
    D.Enter(87,v1);
    Exit;
  B11073:
    D.Words[D.Check(D.Frame^+4)] := 2;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := Ord(v6 >= 2);
    if v7=0 then begin D.Step(11101); goto B11101 end else begin D.Step(11088); goto B11088 end;
  B11088:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 11092;
    D.Enter(87,v1);
    Exit;
  B11092:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(11088); goto B11088 end else begin D.Step(11101); goto B11101 end;
  B11101:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 > 2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(11111); goto B11111 end end else begin D.Step(11107); goto B11107 end;
  B11107:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 0);
    D.ResultWord(v3);
    begin D.Step(11111); goto B11111 end;
  B11111:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11124); goto B11124 end else begin D.Step(11113); goto B11113 end;
  B11113:
    v1 := D.Pool()+712;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(52);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11124;
    D.Invoke(D.Target(10),5);
    Exit;
  B11124:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 4;
    begin D.Step(11128); goto B11128 end;
  B11128:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 11132;
    D.Enter(87,v1);
    Exit;
  B11132:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(11128); goto B11128 end else begin D.Step(11141); goto B11141 end;
  B11141:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Check(Int64(v3)+17);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 11153;
    D.Invoke(D.Target(2),3);
    Exit;
  B11153:
    v1 := D.Pool()+726;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+17)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := LongInt(Cardinal(v7) shl (2 and 31));
    v9 := KronosDivide(v8,1000,kdDiv);
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+17)];
    v12 := LongInt(Int64(v11) + (1));
    v13 := LongInt(Cardinal(v12) shl (2 and 31));
    v14 := KronosDivide(v13,1000,kdMod);
    D.Store(v14);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 11191;
    D.Invoke(D.Target(4),12);
    Exit;
  B11191:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B11194, B11251, B11265, B11270, B11278, B11289, B11295, B11305, B11311, B11316, B11329, B11335, B11363, B11367, B11400, B11417, B11424, B11428, B11436, B11447, B11452, B11465, B11478, B11483, B11498, B11500, B11508, B11523, B11527, B11533, B11539, B11549, B11557, B11563, B11573, B11579, B11585, B11595, B11604, B11618, B11624, B11636, B11645, B11654, B11659, B11665, B11677;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      11194: goto B11194;
      11251: goto B11251;
      11265: goto B11265;
      11270: goto B11270;
      11278: goto B11278;
      11289: goto B11289;
      11295: goto B11295;
      11305: goto B11305;
      11311: goto B11311;
      11316: goto B11316;
      11329: goto B11329;
      11335: goto B11335;
      11363: goto B11363;
      11367: goto B11367;
      11400: goto B11400;
      11417: goto B11417;
      11424: goto B11424;
      11428: goto B11428;
      11436: goto B11436;
      11447: goto B11447;
      11452: goto B11452;
      11465: goto B11465;
      11478: goto B11478;
      11483: goto B11483;
      11498: goto B11498;
      11500: goto B11500;
      11508: goto B11508;
      11523: goto B11523;
      11527: goto B11527;
      11533: goto B11533;
      11539: goto B11539;
      11549: goto B11549;
      11557: goto B11557;
      11563: goto B11563;
      11573: goto B11573;
      11579: goto B11579;
      11585: goto B11585;
      11595: goto B11595;
      11604: goto B11604;
      11618: goto B11618;
      11624: goto B11624;
      11636: goto B11636;
      11645: goto B11645;
      11654: goto B11654;
      11659: goto B11659;
      11665: goto B11665;
      11677: goto B11677;
    else D.Trap('invalid continuation') end;
  B11194:
    D.SaveValues();
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v2;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+18)] := v4;
    v5 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+19)] := v5;
    v6 := D.Reserve(2);
    v7 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 31;
    v8 := D.Pool()+736;
    D.ResultWord(v8);
    D.ResultWord(5);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Pool()+738;
    D.Words[D.Check(Int64(v9)+1)] := v11;
    D.RestoreValues(v9);
    D.ResultWord(1);
    PC := 11251;
    D.Invoke(D.Target(3),4);
    Exit;
  B11251:
    D.Release(4);
    v1 := D.Global(9);
    v2 := D.Words[D.Global(11)];
    v3 := D.Pool()+739;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 11265;
    D.Invoke(D.Target(1),1);
    Exit;
  B11265:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 11270;
    D.Enter(4,D.Frame^);
    Exit;
  B11270:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+740;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(11367); goto B11367 end else begin D.Step(11278); goto B11278 end;
  B11278:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Pool()+741;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 11289;
    D.Invoke(D.Target(1),1);
    Exit;
  B11289:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11305); goto B11305 end else begin D.Step(11295); goto B11295 end;
  B11295:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+24;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11305;
    D.Enter(3,D.Frame^);
    Exit;
  B11305:
    D.ResultWord(4);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 11311;
    D.Invoke(D.Target(1),22);
    Exit;
  B11311:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(11335); goto B11335 end else begin D.Step(11316); goto B11316 end;
  B11316:
    v1 := D.Pool()+742;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 11329;
    D.Invoke(D.Target(4),12);
    Exit;
  B11329:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B11335:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+750;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 11363;
    D.Invoke(D.Target(3),4);
    Exit;
  B11363:
    D.Release(3);
    begin D.Step(11424); goto B11424 end;
  B11367:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+751;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Pool()+2;
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 11400;
    D.Invoke(D.Target(3),4);
    Exit;
  B11400:
    D.Release(4);
    v1 := D.Check(D.Frame^+14);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Pool()+753;
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 11417;
    D.Invoke(D.Target(1),2);
    Exit;
  B11417:
    D.Release(1);
    v1 := D.Pool()+26;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 11424;
    D.Enter(4,D.Frame^);
    Exit;
  B11424:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 11428;
    D.Invoke(D.Target(1),18);
    Exit;
  B11428:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := Ord(v1 > 4096);
    if v2=0 then begin D.Step(11452); goto B11452 end else begin D.Step(11436); goto B11436 end;
  B11436:
    v1 := D.Pool()+754;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11447;
    D.Invoke(D.Target(4),12);
    Exit;
  B11447:
    D.ResultWord(165);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B11452:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 11465;
    D.Invoke(D.Target(2),3);
    Exit;
  B11465:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 11478;
    D.Invoke(D.Target(1),34);
    Exit;
  B11478:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 11483;
    D.Enter(4,D.Frame^);
    Exit;
  B11483:
    v1 := D.Check(D.Frame^+16);
    v2 := D.Check(D.Frame^+17);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    D.ResultWord(4);
    PC := 11498;
    D.Invoke(D.Target(2),3);
    Exit;
  B11498:
    PC := 11500;
    D.Enter(88,D.Frame^);
    Exit;
  B11500:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+761;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(11604); goto B11604 end else begin D.Step(11508); goto B11508 end;
  B11508:
    v1 := D.Pool()+762;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 11523;
    D.Invoke(D.Target(10),5);
    Exit;
  B11523:
    D.Release(2);
    PC := 11527;
    D.Enter(83,D.Frame^);
    Exit;
  B11527:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    PC := 11533;
    D.Invoke(D.Target(1),16);
    Exit;
  B11533:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11549); goto B11549 end else begin D.Step(11539); goto B11539 end;
  B11539:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+36;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11549;
    D.Enter(3,D.Frame^);
    Exit;
  B11549:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 11557;
    D.Invoke(D.Target(1),34);
    Exit;
  B11557:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11573); goto B11573 end else begin D.Step(11563); goto B11563 end;
  B11563:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+34;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11573;
    D.Enter(3,D.Frame^);
    Exit;
  B11573:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 11579;
    D.Invoke(D.Target(1),16);
    Exit;
  B11579:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11595); goto B11595 end else begin D.Step(11585); goto B11585 end;
  B11585:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+36;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11595;
    D.Enter(3,D.Frame^);
    Exit;
  B11595:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 11604;
    D.Invoke(D.Target(9),1);
    Exit;
  B11604:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 11618;
    D.Invoke(D.Target(1),35);
    Exit;
  B11618:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11636); goto B11636 end else begin D.Step(11624); goto B11624 end;
  B11624:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+30;
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(127);
    PC := 11636;
    D.Enter(3,D.Frame^);
    Exit;
  B11636:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 11645;
    D.Invoke(D.Target(2),3);
    Exit;
  B11645:
    v1 := D.Check(D.Frame^+16);
    v2 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 11654;
    D.Invoke(D.Target(2),3);
    Exit;
  B11654:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 11659;
    D.Invoke(D.Target(1),3);
    Exit;
  B11659:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11677); goto B11677 end else begin D.Step(11665); goto B11665 end;
  B11665:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+32;
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(127);
    PC := 11677;
    D.Enter(3,D.Frame^);
    Exit;
  B11677:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B11678, B11689, B11699, B11710, B11721, B11732, B11743, B11754, B11764, B11775, B11786, B11797, B11807, B11818, B11829, B11840, B11851, B11862;
  var v1, v2: LongInt;
  begin
    case PC of
      11678: goto B11678;
      11689: goto B11689;
      11699: goto B11699;
      11710: goto B11710;
      11721: goto B11721;
      11732: goto B11732;
      11743: goto B11743;
      11754: goto B11754;
      11764: goto B11764;
      11775: goto B11775;
      11786: goto B11786;
      11797: goto B11797;
      11807: goto B11807;
      11818: goto B11818;
      11829: goto B11829;
      11840: goto B11840;
      11851: goto B11851;
      11862: goto B11862;
    else D.Trap('invalid continuation') end;
  B11678:
    v1 := D.Pool()+773;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11689;
    D.Invoke(D.Target(4),12);
    Exit;
  B11689:
    v1 := D.Pool()+789;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11699;
    D.Invoke(D.Target(4),12);
    Exit;
  B11699:
    v1 := D.Pool()+792;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(66);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11710;
    D.Invoke(D.Target(4),12);
    Exit;
  B11710:
    v1 := D.Pool()+809;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11721;
    D.Invoke(D.Target(4),12);
    Exit;
  B11721:
    v1 := D.Pool()+822;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11732;
    D.Invoke(D.Target(4),12);
    Exit;
  B11732:
    v1 := D.Pool()+831;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11743;
    D.Invoke(D.Target(4),12);
    Exit;
  B11743:
    v1 := D.Pool()+840;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11754;
    D.Invoke(D.Target(4),12);
    Exit;
  B11754:
    v1 := D.Pool()+849;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11764;
    D.Invoke(D.Target(4),12);
    Exit;
  B11764:
    v1 := D.Pool()+850;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(54);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11775;
    D.Invoke(D.Target(4),12);
    Exit;
  B11775:
    v1 := D.Pool()+864;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11786;
    D.Invoke(D.Target(4),12);
    Exit;
  B11786:
    v1 := D.Pool()+876;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(44);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11797;
    D.Invoke(D.Target(4),12);
    Exit;
  B11797:
    v1 := D.Pool()+888;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11807;
    D.Invoke(D.Target(4),12);
    Exit;
  B11807:
    v1 := D.Pool()+889;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(58);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11818;
    D.Invoke(D.Target(4),12);
    Exit;
  B11818:
    v1 := D.Pool()+904;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11829;
    D.Invoke(D.Target(4),12);
    Exit;
  B11829:
    v1 := D.Pool()+917;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(47);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11840;
    D.Invoke(D.Target(4),12);
    Exit;
  B11840:
    v1 := D.Pool()+929;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11851;
    D.Invoke(D.Target(4),12);
    Exit;
  B11851:
    v1 := D.Pool()+941;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11862;
    D.Invoke(D.Target(4),12);
    Exit;
  B11862:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B11863, B11899, B11906, B11908, B11909, B11912, B11921, B11924, B11929, B11938, B11941, B11945, B11952, B11969, B11971, B11973, B11979, B11982, B11984, B11995, B12001, B12025, B12031, B12038, B12040, B12047, B12048, B12050, B12082, B12085, B12087, B12094, B12096, B12103, B12104, B12106, B12138, B12141, B12143, B12150, B12152, B12159, B12160, B12162, B12169, B12190, B12192, B12224, B12227, B12234, B12236, B12253, B12260, B12262, B12271, B12273, B12295, B12297, B12330, B12332, B12339, B12341, B12363, B12365, B12372, B12374, B12391, B12393, B12400, B12402, B12435, B12437, B12444, B12446, B12463, B12465, B12472, B12474, B12475;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      11863: goto B11863;
      11899: goto B11899;
      11906: goto B11906;
      11908: goto B11908;
      11909: goto B11909;
      11912: goto B11912;
      11921: goto B11921;
      11924: goto B11924;
      11929: goto B11929;
      11938: goto B11938;
      11941: goto B11941;
      11945: goto B11945;
      11952: goto B11952;
      11969: goto B11969;
      11971: goto B11971;
      11973: goto B11973;
      11979: goto B11979;
      11982: goto B11982;
      11984: goto B11984;
      11995: goto B11995;
      12001: goto B12001;
      12025: goto B12025;
      12031: goto B12031;
      12038: goto B12038;
      12040: goto B12040;
      12047: goto B12047;
      12048: goto B12048;
      12050: goto B12050;
      12082: goto B12082;
      12085: goto B12085;
      12087: goto B12087;
      12094: goto B12094;
      12096: goto B12096;
      12103: goto B12103;
      12104: goto B12104;
      12106: goto B12106;
      12138: goto B12138;
      12141: goto B12141;
      12143: goto B12143;
      12150: goto B12150;
      12152: goto B12152;
      12159: goto B12159;
      12160: goto B12160;
      12162: goto B12162;
      12169: goto B12169;
      12190: goto B12190;
      12192: goto B12192;
      12224: goto B12224;
      12227: goto B12227;
      12234: goto B12234;
      12236: goto B12236;
      12253: goto B12253;
      12260: goto B12260;
      12262: goto B12262;
      12271: goto B12271;
      12273: goto B12273;
      12295: goto B12295;
      12297: goto B12297;
      12330: goto B12330;
      12332: goto B12332;
      12339: goto B12339;
      12341: goto B12341;
      12363: goto B12363;
      12365: goto B12365;
      12372: goto B12372;
      12374: goto B12374;
      12391: goto B12391;
      12393: goto B12393;
      12400: goto B12400;
      12402: goto B12402;
      12435: goto B12435;
      12437: goto B12437;
      12444: goto B12444;
      12446: goto B12446;
      12463: goto B12463;
      12465: goto B12465;
      12472: goto B12472;
      12474: goto B12474;
      12475: goto B12475;
    else D.Trap('invalid continuation') end;
  B11863:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(31)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(32)] := v1;
    D.Words[D.Global(33)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(34)] := v2;
    v3 := D.ExternalWord(D.Target(7),3);
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(11906); goto B11906 end end else begin D.Step(11899); goto B11899 end;
  B11899:
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 11906;
    D.Invoke(D.Target(7),3);
    Exit;
  B11906:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11912); goto B11912 end else begin D.Step(11908); goto B11908 end;
  B11908:
    PC := 11909;
    D.Enter(1,D.Frame^);
    Exit;
  B11909:
    D.Finished^ := True;
    Exit;
  B11912:
    v1 := D.Pool()+957;
    v2 := D.Global(17);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 11921;
    D.Invoke(D.Target(7),5);
    Exit;
  B11921:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11929); goto B11929 end else begin D.Step(11924); goto B11924 end;
  B11924:
    D.Words[D.Global(17)] := 512;
    begin D.Step(11929); goto B11929 end;
  B11929:
    v1 := D.Pool()+959;
    v2 := D.Global(13);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 11938;
    D.Invoke(D.Target(7),5);
    Exit;
  B11938:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11945); goto B11945 end else begin D.Step(11941); goto B11941 end;
  B11941:
    v1 := D.ExternalWord(D.Target(9),4);
    D.Words[D.Global(13)] := v1;
    begin D.Step(11945); goto B11945 end;
  B11945:
    D.ResultWord(45);
    D.ResultWord(118);
    PC := 11952;
    D.Invoke(D.Target(7),3);
    Exit;
  B11952:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(7)] := v2;
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(8)] := 4;
    D.ResultWord(45);
    D.ResultWord(48);
    PC := 11969;
    D.Invoke(D.Target(7),3);
    Exit;
  B11969:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11973); goto B11973 end else begin D.Step(11971); goto B11971 end;
  B11971:
    D.Words[D.Global(8)] := 0;
    begin D.Step(11973); goto B11973 end;
  B11973:
    v1 := D.ExternalWord(D.Target(4),7);
    D.ResultWord(v1);
    PC := 11979;
    D.Invoke(D.Target(4),6);
    Exit;
  B11979:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11984); goto B11984 end else begin D.Step(11982); goto B11982 end;
  B11982:
    D.Words[D.Global(7)] := 0;
    begin D.Step(11984); goto B11984 end;
  B11984:
    v1 := D.Global(14);
    v2 := D.ExternalWord(D.Target(14),1);
    v3 := LongInt(Int64(v2) + (10));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 11995;
    D.Invoke(D.Target(1),62);
    Exit;
  B11995:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12031); goto B12031 end else begin D.Step(12001); goto B12001 end;
  B12001:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+960;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(51);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.ExternalWord(D.Target(14),1);
    v6 := LongInt(Int64(v5) + (10));
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 12025;
    D.Invoke(D.Target(4),13);
    Exit;
  B12025:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),4);
    D.Words[D.Global(14)] := v1;
    begin D.Step(12031); goto B12031 end;
  B12031:
    D.ResultWord(45);
    D.ResultWord(98);
    PC := 12038;
    D.Invoke(D.Target(7),3);
    Exit;
  B12038:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12087); goto B12087 end else begin D.Step(12040); goto B12040 end;
  B12040:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(12050); goto B12050 end else begin D.Step(12047); goto B12047 end;
  B12047:
    PC := 12048;
    D.Enter(1,D.Frame^);
    Exit;
  B12048:
    begin D.Step(12082); goto B12082 end;
  B12050:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    v7 := D.ExternalWord(D.Target(7),2);
    v8 := D.ExternalWord(D.Target(7),3);
    if (1<0) or (1>v8) then D.Trap('range');
    v9 := LongInt(Int64(1) + (1));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v10)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 12082;
    D.Enter(84,D.Frame^);
    Exit;
  B12082:
    D.Finished^ := True;
    Exit;
  B12085:
    begin D.Step(12227); goto B12227 end;
  B12087:
    D.ResultWord(45);
    D.ResultWord(66);
    PC := 12094;
    D.Invoke(D.Target(7),3);
    Exit;
  B12094:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12143); goto B12143 end else begin D.Step(12096); goto B12096 end;
  B12096:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(12106); goto B12106 end else begin D.Step(12103); goto B12103 end;
  B12103:
    PC := 12104;
    D.Enter(1,D.Frame^);
    Exit;
  B12104:
    begin D.Step(12138); goto B12138 end;
  B12106:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    v7 := D.ExternalWord(D.Target(7),2);
    v8 := D.ExternalWord(D.Target(7),3);
    if (1<0) or (1>v8) then D.Trap('range');
    v9 := LongInt(Int64(1) + (1));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v10)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 12138;
    D.Enter(85,D.Frame^);
    Exit;
  B12138:
    D.Finished^ := True;
    Exit;
  B12141:
    begin D.Step(12227); goto B12227 end;
  B12143:
    D.ResultWord(45);
    D.ResultWord(73);
    PC := 12150;
    D.Invoke(D.Target(7),3);
    Exit;
  B12150:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12227); goto B12227 end else begin D.Step(12152); goto B12152 end;
  B12152:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(12162); goto B12162 end else begin D.Step(12159); goto B12159 end;
  B12159:
    PC := 12160;
    D.Enter(1,D.Frame^);
    Exit;
  B12160:
    begin D.Step(12224); goto B12224 end;
  B12162:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(12192); goto B12192 end else begin D.Step(12169); goto B12169 end;
  B12169:
    v1 := D.Pool()+973;
    v2 := D.ExternalWord(D.Target(7),2);
    v3 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 12190;
    D.Enter(86,D.Frame^);
    Exit;
  B12190:
    begin D.Step(12224); goto B12224 end;
  B12192:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    v7 := D.ExternalWord(D.Target(7),2);
    v8 := D.ExternalWord(D.Target(7),3);
    if (1<0) or (1>v8) then D.Trap('range');
    v9 := LongInt(Int64(1) + (1));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v10)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 12224;
    D.Enter(86,D.Frame^);
    Exit;
  B12224:
    D.Finished^ := True;
    Exit;
  B12227:
    D.ResultWord(45);
    D.ResultWord(109);
    PC := 12234;
    D.Invoke(D.Target(7),3);
    Exit;
  B12234:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12253); goto B12253 end else begin D.Step(12236); goto B12236 end;
  B12236:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 12253;
    D.Enter(16,D.Frame^);
    Exit;
  B12253:
    D.ResultWord(45);
    D.ResultWord(99);
    PC := 12260;
    D.Invoke(D.Target(7),3);
    Exit;
  B12260:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12332); goto B12332 end else begin D.Step(12262); goto B12262 end;
  B12262:
    v1 := D.Pool()+974;
    v2 := D.Global(33);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 12271;
    D.Invoke(D.Target(7),4);
    Exit;
  B12271:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12297); goto B12297 end else begin D.Step(12273); goto B12273 end;
  B12273:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    v7 := D.Words[D.Global(33)];
    v8 := D.Words[D.Global(34)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 12295;
    D.Enter(33,D.Frame^);
    Exit;
  B12295:
    begin D.Step(12475); goto B12475 end;
  B12297:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    v7 := D.ExternalWord(D.Target(7),2);
    v8 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v8) then D.Trap('range');
    v9 := LongInt(Int64(0) + (0));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v10)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 12330;
    D.Enter(33,D.Frame^);
    Exit;
  B12330:
    begin D.Step(12475); goto B12475 end;
  B12332:
    D.ResultWord(45);
    D.ResultWord(114);
    PC := 12339;
    D.Invoke(D.Target(7),3);
    Exit;
  B12339:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12365); goto B12365 end else begin D.Step(12341); goto B12341 end;
  B12341:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    v7 := D.Pool()+975;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 12363;
    D.Enter(33,D.Frame^);
    Exit;
  B12363:
    begin D.Step(12475); goto B12475 end;
  B12365:
    D.ResultWord(45);
    D.ResultWord(82);
    PC := 12372;
    D.Invoke(D.Target(7),3);
    Exit;
  B12372:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12393); goto B12393 end else begin D.Step(12374); goto B12374 end;
  B12374:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 12391;
    D.Enter(82,D.Frame^);
    Exit;
  B12391:
    begin D.Step(12475); goto B12475 end;
  B12393:
    D.ResultWord(45);
    D.ResultWord(101);
    PC := 12400;
    D.Invoke(D.Target(7),3);
    Exit;
  B12400:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12437); goto B12437 end else begin D.Step(12402); goto B12402 end;
  B12402:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    v7 := D.ExternalWord(D.Target(7),2);
    v8 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v8) then D.Trap('range');
    v9 := LongInt(Int64(0) + (0));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v10)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 12435;
    D.Enter(33,D.Frame^);
    Exit;
  B12435:
    begin D.Step(12475); goto B12475 end;
  B12437:
    D.ResultWord(45);
    D.ResultWord(108);
    PC := 12444;
    D.Invoke(D.Target(7),3);
    Exit;
  B12444:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12465); goto B12465 end else begin D.Step(12446); goto B12446 end;
  B12446:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 12463;
    D.Enter(34,D.Frame^);
    Exit;
  B12463:
    begin D.Step(12475); goto B12475 end;
  B12465:
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 12472;
    D.Invoke(D.Target(7),3);
    Exit;
  B12472:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12475); goto B12475 end else begin D.Step(12474); goto B12474 end;
  B12474:
    PC := 12475;
    D.Enter(1,D.Frame^);
    Exit;
  B12475:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    356..363: Routine2;
    365..421: Routine3;
    422..441: Routine4;
    442..481: Routine5;
    497..543: Routine6;
    551..574: Routine7;
    576..1083: Routine9;
    1084..1104: Routine8;
    1105..1230: Routine10;
    1240..1286: Routine11;
    1291..1320: Routine13;
    1322..1496: Routine12;
    1501..1584: Routine15;
    1585..1831: Routine14;
    1832..2096: Routine16;
    2097..2111: Routine17;
    2112..2130: Routine18;
    2131..2150: Routine19;
    2151..2232: Routine20;
    2233..2233: Routine21;
    2283..2387: Routine22;
    2388..2411: Routine23;
    2412..2438: Routine24;
    2439..2574: Routine25;
    2575..2688: Routine26;
    2689..2748: Routine27;
    2749..3005: Routine28;
    3006..3368: Routine29;
    3369..3964: Routine30;
    3965..4068: Routine31;
    4074..4357: Routine32;
    4358..4582: Routine33;
    4583..4709: Routine35;
    4712..4801: Routine36;
    4804..5313: Routine34;
    5314..5323: Routine37;
    5349..5376: Routine38;
    5377..5400: Routine40;
    5401..5420: Routine41;
    5441..5462: Routine42;
    5477..5523: Routine39;
    5533..5587: Routine43;
    5588..5695: Routine45;
    5696..6369: Routine44;
    6372..6466: Routine46;
    6467..6519: Routine47;
    6520..6759: Routine48;
    6760..6846: Routine49;
    6847..6952: Routine50;
    6953..7027: Routine51;
    7028..7060: Routine53;
    7061..7126: Routine54;
    7127..7165: Routine55;
    7166..7201: Routine56;
    7202..7269: Routine57;
    7270..7356: Routine58;
    7357..7389: Routine59;
    7392..7439: Routine60;
    7440..7535: Routine61;
    7536..7578: Routine62;
    7581..7637: Routine63;
    7640..7775: Routine64;
    7777..7809: Routine65;
    7811..7856: Routine66;
    7861..7943: Routine67;
    7944..8056: Routine69;
    8057..8116: Routine68;
    8118..8185: Routine70;
    8186..8231: Routine71;
    8232..8269: Routine72;
    8273..8279: Routine74;
    8320..8457: Routine75;
    8459..8925: Routine76;
    8927..8969: Routine77;
    8970..9248: Routine78;
    9249..9280: Routine73;
    9281..9374: Routine79;
    9379..9474: Routine80;
    9479..9546: Routine81;
    9547..9961: Routine52;
    9962..10101: Routine82;
    10102..10153: Routine83;
    10154..10549: Routine84;
    10550..10886: Routine85;
    10887..10916: Routine87;
    10932..11191: Routine88;
    11194..11677: Routine86;
    11678..11862: Routine1;
    11863..12475: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

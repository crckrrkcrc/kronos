unit ExAot158_config;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/config.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init158(var Image: TCodeModule);
procedure Run158(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init158(var Image: TCodeModule);
  const DataBytes: array[0..4315] of Byte = (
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
    37,45,42,46,42,115,0,0,32,0,0,0,38,0,0,0,104,26,0,0,127,26,0,0,187,26,0,0,37,45,42,46,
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
    103,117,109,101,110,116,115,0,168,35,0,0,240,35,0,0,91,36,0,0,85,39,0,0,69,39,0,0,69,39,0,0,
    69,39,0,0,33,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,47,39,0,0,69,39,0,0,69,39,0,0,
    69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,
    69,39,0,0,69,39,0,0,69,39,0,0,208,38,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,
    47,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,
    69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,
    69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,
    69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,
    69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,
    69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,
    69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,
    69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,
    69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,
    69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,
    69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,
    69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,
    213,38,0,0,236,38,0,0,24,39,0,0,15,39,0,0,223,38,0,0,247,38,0,0,6,39,0,0,10,39,0,0,
    69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,69,39,0,0,
    69,39,0,0,69,39,0,0,69,39,0,0,53,39,0,0,58,39,0,0,63,39,0,0,85,39,0,0,139,38,0,0,
    139,38,0,0,139,38,0,0,113,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,126,38,0,0,139,38,0,0,
    139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,
    139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,63,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,
    139,38,0,0,126,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,
    139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,
    139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,
    139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,
    139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,
    139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,
    139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,
    139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,
    139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,
    139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,
    139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,
    139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,
    139,38,0,0,68,38,0,0,76,38,0,0,104,38,0,0,92,38,0,0,72,38,0,0,88,38,0,0,80,38,0,0,
    84,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,
    139,38,0,0,139,38,0,0,139,38,0,0,139,38,0,0,132,38,0,0,37,115,46,37,115,0,0,0,0,0,0,0,
    99,117,116,0,37,99,92,110,0,0,0,0,37,115,46,37,115,0,0,0,114,0,0,0,37,115,83,89,83,84,69,77,
    46,66,79,79,84,0,0,0,37,115,47,83,89,83,84,69,77,46,66,79,79,84,0,0,119,0,0,0,103,101,116,95,
    97,116,116,114,115,0,0,0,110,111,110,101,32,98,111,111,116,32,102,105,108,101,32,34,37,115,34,32,105,110,111,100,
    101,35,49,92,110,0,0,0,99,111,112,121,32,98,111,111,116,97,98,108,101,32,115,121,115,116,101,109,32,116,111,32,
    34,37,115,34,63,32,0,0,99,117,116,0,37,115,46,37,115,0,0,0,114,0,0,0,114,119,0,0,102,105,108,101,
    32,34,37,115,34,32,105,115,32,110,111,116,32,108,101,103,97,108,32,100,101,118,105,99,101,92,110,0,102,105,108,101,
    32,34,37,115,34,32,108,111,110,103,101,114,32,116,104,101,110,32,52,75,66,92,110,0,99,111,112,121,32,99,111,108,
    100,32,98,111,111,116,101,114,32,34,37,115,34,32,116,111,32,100,101,118,105,99,101,32,34,37,115,34,63,32,0,0,
    105,99,101,32,98,111,111,116,101,114,32,34,37,115,34,32,108,111,110,103,101,114,32,116,104,101,110,32,52,75,66,92,
    110,0,0,0,87,65,82,78,73,78,71,33,32,78,111,32,103,108,111,98,97,108,32,100,97,116,97,32,111,114,32,105,
    109,112,111,114,116,32,105,110,32,73,67,69,32,98,111,111,116,101,114,33,92,110,92,110,0,0,0,0,105,99,101,32,
    98,111,111,116,101,114,32,34,37,115,46,98,111,111,116,34,32,37,100,44,37,48,51,100,32,98,121,116,101,115,92,110,
    0,0,0,0,37,115,46,37,115,0,0,0,99,111,100,0,114,0,0,0,0,0,0,0,114,119,0,0,102,105,108,101,
    32,34,37,115,34,32,105,115,32,110,111,116,32,108,101,103,97,108,32,100,101,118,105,99,101,92,110,0,37,115,0,0,
    37,115,46,37,115,0,0,0,119,0,0,0,102,105,108,101,32,34,37,115,34,32,108,111,110,103,101,114,32,116,104,101,
    110,32,52,75,66,92,110,0,0,0,0,0,99,111,112,121,32,105,99,101,32,98,111,111,116,101,114,32,34,37,115,46,
    98,111,111,116,34,32,116,111,32,100,101,118,105,99,101,32,34,37,115,34,63,32,0,0,32,32,34,99,111,110,102,105,
    103,34,32,32,115,121,115,116,101,109,32,99,111,110,102,105,103,117,114,97,116,105,111,110,32,117,116,105,108,105,116,121,
    32,112,114,111,103,114,97,109,32,32,32,40,99,41,32,75,82,79,78,79,83,92,110,0,117,115,97,103,101,58,92,110,
    0,0,0,0,32,32,32,99,111,110,102,105,103,32,45,109,32,91,45,99,118,93,32,115,121,115,116,101,109,95,110,97,
    109,101,32,123,99,111,100,101,115,125,32,91,99,112,117,61,78,93,32,91,115,116,97,99,107,61,78,93,32,91,82,69,
    83,61,78,93,92,110,0,0,32,32,32,99,111,110,102,105,103,32,45,99,32,91,45,118,93,32,32,115,121,115,116,101,
    109,95,110,97,109,101,32,123,99,111,100,101,115,125,32,91,99,112,117,61,78,93,92,110,0,0,0,0,32,32,32,99,
    111,110,102,105,103,32,45,114,32,91,45,118,93,32,32,115,121,115,116,101,109,95,110,97,109,101,92,110,0,0,0,0,
    32,32,32,99,111,110,102,105,103,32,45,108,32,32,32,32,32,32,32,115,121,115,116,101,109,95,110,97,109,101,92,110,
    0,0,0,0,32,32,32,99,111,110,102,105,103,32,45,82,32,91,45,102,93,32,32,115,121,115,116,101,109,95,110,97,
    109,101,32,91,99,110,102,61,99,110,102,95,110,97,109,101,93,92,110,0,92,110,0,0,32,32,32,99,111,110,102,105,
    103,32,45,98,32,32,98,111,111,116,95,100,101,118,105,99,101,95,114,111,111,116,95,100,105,114,101,99,116,111,114,121,
    32,115,121,115,116,101,109,95,110,97,109,101,92,110,0,0,32,32,32,99,111,110,102,105,103,32,45,66,32,32,98,111,
    111,116,95,100,101,118,105,99,101,32,32,99,111,108,100,95,98,111,111,116,101,114,95,110,97,109,101,92,110,0,0,0,
    32,32,32,99,111,110,102,105,103,32,45,73,32,91,98,111,111,116,95,100,101,118,105,99,101,93,32,105,99,101,95,98,
    111,111,116,101,114,95,110,97,109,101,92,110,0,0,0,0,92,110,0,0,32,32,32,45,99,32,99,111,110,102,105,103,
    117,114,97,116,101,32,115,121,115,116,101,109,46,99,110,102,32,102,105,108,101,32,119,105,116,104,32,102,111,108,108,111,
    119,105,110,103,32,115,121,110,116,97,120,58,92,110,0,0,32,32,32,32,32,123,32,91,32,34,91,34,115,116,107,34,
    93,34,32,93,32,117,116,105,108,32,91,32,97,114,103,115,32,93,32,91,32,34,38,34,32,93,32,125,92,110,92,110,
    0,0,0,0,32,32,32,99,112,117,32,45,32,118,101,114,115,105,111,110,32,111,102,32,105,110,115,116,114,117,99,116,
    105,111,110,32,115,101,116,32,40,48,44,49,44,50,41,92,110,92,110,0,32,32,32,82,69,83,32,45,32,114,101,115,
    101,114,118,101,115,32,78,32,119,111,114,100,115,32,102,114,111,109,32,97,100,100,114,101,115,115,32,48,65,48,104,92,
    110,0,0,0,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,76,101,111,112,111,108,100,44,32,77,97,114,32,48,54,32,57,
    49,92,110,0,115,116,97,99,107,0,0,0,99,112,117,0,103,101,116,95,112,97,116,104,115,40,34,37,115,34,41,58,
    32,37,37,115,59,32,34,46,34,32,119,105,108,108,32,98,101,32,117,115,101,100,32,105,110,115,116,101,97,100,32,105,
    116,92,110,0,0,0,0,0,99,110,102,0,0,0,0,0,99,110,102,0,0,0,0,0,70,47,0,0,141,46,0,0,
    108,1,0,0,117,1,0,0,174,1,0,0,194,1,0,0,249,1,0,0,47,2,0,0,68,4,0,0,72,2,0,0,
    89,4,0,0,224,4,0,0,50,5,0,0,19,5,0,0,57,6,0,0,229,5,0,0,48,7,0,0,57,8,0,0,
    72,8,0,0,91,8,0,0,111,8,0,0,193,8,0,0,243,8,0,0,92,9,0,0,116,9,0,0,143,9,0,0,
    23,10,0,0,137,10,0,0,197,10,0,0,198,11,0,0,49,13,0,0,133,15,0,0,254,15,0,0,107,16,0,0,
    135,17,0,0,69,19,0,0,104,18,0,0,233,18,0,0,67,21,0,0,102,21,0,0,230,21,0,0,130,21,0,0,
    154,21,0,0,194,21,0,0,30,22,0,0,193,22,0,0,85,22,0,0,101,25,0,0,196,25,0,0,249,25,0,0,
    233,26,0,0,64,27,0,0,170,27,0,0,204,37,0,0,245,27,0,0,22,28,0,0,88,28,0,0,127,28,0,0,
    163,28,0,0,231,28,0,0,62,29,0,0,97,29,0,0,145,29,0,0,241,29,0,0,30,30,0,0,89,30,0,0,
    226,30,0,0,4,31,0,0,54,31,0,0,250,31,0,0,137,31,0,0,55,32,0,0,123,32,0,0,169,32,0,0,
    162,36,0,0,210,32,0,0,1,33,0,0,140,33,0,0,96,35,0,0,139,35,0,0,194,36,0,0,36,37,0,0,
    136,37,0,0,107,39,0,0,202,39,0,0,101,40,0,0,153,40,0,0,37,42,0,0,169,44,0,0,118,43,0,0,
    163,43,0,0,16,0,0,0,12,0,0,0,15,0,0,0,160,0,0,0,11,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'config'; Path := Name+'.pas';
    Pool := 982; Procs := 91; Code := Procs;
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

procedure Run158(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B364, B367, B369, B371;
  var v1: LongInt;
  begin
    case PC of
      364: goto B364;
      367: goto B367;
      369: goto B369;
      371: goto B371;
    else D.Trap('invalid continuation') end;
  B364:
    PC := 367;
    D.Invoke(D.Target(14),7);
    Exit;
  B367:
    v1 := D.Argument();
    if v1=0 then begin D.Step(371); goto B371 end else begin D.Step(369); goto B369 end;
  B369:
    D.Words[D.Global(7)] := 0;
    begin D.Step(371); goto B371 end;
  B371:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B373, B382, B402, B406, B423, B425, B429;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      373: goto B373;
      382: goto B382;
      402: goto B402;
      406: goto B406;
      423: goto B423;
      425: goto B425;
      429: goto B429;
    else D.Trap('invalid continuation') end;
  B373:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+38;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(406); goto B406 end else begin D.Step(382); goto B382 end;
  B382:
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
    PC := 402;
    D.Invoke(D.Target(4),13);
    Exit;
  B402:
    D.Release(2);
    begin D.Step(425); goto B425 end;
  B406:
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
    PC := 423;
    D.Invoke(D.Target(4),13);
    Exit;
  B423:
    D.Release(1);
    begin D.Step(425); goto B425 end;
  B425:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B429:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B430, B440, B449;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      430: goto B430;
      440: goto B440;
      449: goto B449;
    else D.Trap('invalid continuation') end;
  B430:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(1),8);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(449); goto B449 end else begin D.Step(440); goto B440 end;
  B440:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(31);
    PC := 449;
    D.Enter(3,D.Frame^);
    Exit;
  B449:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B450, B464, B489;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      450: goto B450;
      464: goto B464;
      489: goto B489;
    else D.Trap('invalid continuation') end;
  B450:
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
    if v7=0 then begin D.Step(489); goto B489 end else begin D.Step(464); goto B464 end;
  B464:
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
  B489:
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
  label B505, B513, B522, B528, B541, B551;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      505: goto B505;
      513: goto B513;
      522: goto B522;
      528: goto B528;
      541: goto B541;
      551: goto B551;
    else D.Trap('invalid continuation') end;
  B505:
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
    begin D.Step(513); goto B513 end;
  B513:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    v4 := v3 and (255);
    if v4=0 then begin D.Step(528); goto B528 end else begin D.Step(522); goto B522 end;
  B522:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(513); goto B513 end;
  B528:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v4 and (255);
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(551); goto B551 end else begin D.Step(541); goto B541 end;
  B541:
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
  B551:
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
  label B559, B564, B569, B577, B582;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      559: goto B559;
      564: goto B564;
      569: goto B569;
      577: goto B577;
      582: goto B582;
    else D.Trap('invalid continuation') end;
  B559:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(582); goto B582 end else begin D.Step(569); goto B569 end;
  B569:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(582); goto B582 end else begin D.Step(577); goto B577 end;
  B577:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(564); goto B564 end;
  B582:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B584, B611, B617, B622, B652, B655, B657, B671, B673, B688, B696, B708, B712, B728, B735, B742, B748, B760, B769, B775, B787, B793, B801, B813, B815, B830, B842, B845, B864, B872, B897, B904, B909, B915, B927, B940, B952, B957, B963, B971, B972, B977, B984, B1000, B1013, B1019, B1026, B1052, B1058, B1062, B1069, B1079, B1091;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      584: goto B584;
      611: goto B611;
      617: goto B617;
      622: goto B622;
      652: goto B652;
      655: goto B655;
      657: goto B657;
      671: goto B671;
      673: goto B673;
      688: goto B688;
      696: goto B696;
      708: goto B708;
      712: goto B712;
      728: goto B728;
      735: goto B735;
      742: goto B742;
      748: goto B748;
      760: goto B760;
      769: goto B769;
      775: goto B775;
      787: goto B787;
      793: goto B793;
      801: goto B801;
      813: goto B813;
      815: goto B815;
      830: goto B830;
      842: goto B842;
      845: goto B845;
      864: goto B864;
      872: goto B872;
      897: goto B897;
      904: goto B904;
      909: goto B909;
      915: goto B915;
      927: goto B927;
      940: goto B940;
      952: goto B952;
      957: goto B957;
      963: goto B963;
      971: goto B971;
      972: goto B972;
      977: goto B977;
      984: goto B984;
      1000: goto B1000;
      1013: goto B1013;
      1019: goto B1019;
      1026: goto B1026;
      1052: goto B1052;
      1058: goto B1058;
      1062: goto B1062;
      1069: goto B1069;
      1079: goto B1079;
      1091: goto B1091;
    else D.Trap('invalid continuation') end;
  B584:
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
    PC := 611;
    D.IndirectCall();
    Exit;
  B611:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(622); goto B622 end else begin D.Step(617); goto B617 end;
  B617:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+16);
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  B622:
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
    PC := 652;
    D.Invoke(D.Target(3),4);
    Exit;
  B652:
    D.Release(3);
    PC := 655;
    D.Enter(2,D.Frame^);
    Exit;
  B655:
    v1 := D.Argument();
    if v1=0 then begin D.Step(673); goto B673 end else begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Pool()+4;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 671;
    D.Invoke(D.Target(4),12);
    Exit;
  B671:
    D.Release(1);
    begin D.Step(673); goto B673 end;
  B673:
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
    PC := 688;
    D.Invoke(D.Target(1),63);
    Exit;
  B688:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(708); goto B708 end else begin D.Step(696); goto B696 end;
  B696:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+49;
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 708;
    D.Enter(3,D.Frame^);
    Exit;
  B708:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 712;
    D.Invoke(D.Target(1),18);
    Exit;
  B712:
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
    PC := 728;
    D.Invoke(D.Target(2),1);
    Exit;
  B728:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 735;
    D.Invoke(D.Target(9),3);
    Exit;
  B735:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 742;
    D.Invoke(D.Target(1),30);
    Exit;
  B742:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(760); goto B760 end else begin D.Step(748); goto B748 end;
  B748:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+34;
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 760;
    D.Enter(3,D.Frame^);
    Exit;
  B760:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := LongInt(Int64(v3) + (14));
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v4);
    PC := 769;
    D.Invoke(D.Target(1),24);
    Exit;
  B769:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(787); goto B787 end else begin D.Step(775); goto B775 end;
  B775:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+51;
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 787;
    D.Enter(3,D.Frame^);
    Exit;
  B787:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(815); goto B815 end else begin D.Step(793); goto B793 end;
  B793:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v2 <> v5);
    if v6=0 then begin D.Step(815); goto B815 end else begin D.Step(801); goto B801 end;
  B801:
    v1 := D.Pool()+53;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(139);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 813;
    D.Enter(3,D.Frame^);
    Exit;
  B813:
    begin D.Step(842); goto B842 end;
  B815:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (-16777216);
    v5 := LongInt(RolDWord(Cardinal(v4),8 and 31));
    v6 := D.Words[D.Global(13)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(842); goto B842 end else begin D.Step(830); goto B830 end;
  B830:
    v1 := D.Pool()+56;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(139);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 842;
    D.Enter(3,D.Frame^);
    Exit;
  B842:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(897); goto B897 end else begin D.Step(845); goto B845 end;
  B845:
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
    PC := 864;
    D.Invoke(D.Target(2),3);
    Exit;
  B864:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(Int64(v1)+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 872;
    D.Invoke(D.Target(9),5);
    Exit;
  B872:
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
    begin D.Step(904); goto B904 end;
  B897:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+11)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+12)] := v3;
    begin D.Step(904); goto B904 end;
  B904:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 909;
    D.Invoke(D.Target(1),3);
    Exit;
  B909:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(927); goto B927 end else begin D.Step(915); goto B915 end;
  B915:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+59;
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 927;
    D.Enter(3,D.Frame^);
    Exit;
  B927:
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
    PC := 940;
    D.Enter(5,D.Frame^);
    Exit;
  B940:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1079); goto B1079 end else begin D.Step(952); goto B952 end;
  B952:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 957;
    D.Enter(7,D.Frame^);
    Exit;
  B957:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(972); goto B972 end else begin D.Step(963); goto B963 end;
  B963:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(31);
    PC := 971;
    D.IndirectCall();
    Exit;
  B971:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(972); goto B972 end;
  B972:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1013); goto B1013 end else begin D.Step(977); goto B977 end;
  B977:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 984;
    D.Invoke(D.Target(2),1);
    Exit;
  B984:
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
    PC := 1000;
    D.Invoke(D.Target(3),3);
    Exit;
  B1000:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v2)+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+16)] := 1;
    begin D.Step(1062); goto B1062 end;
  B1013:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1058); goto B1058 end else begin D.Step(1019); goto B1019 end;
  B1019:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1058); goto B1058 end else begin D.Step(1026); goto B1026 end;
  B1026:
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
    PC := 1052;
    D.Invoke(D.Target(4),13);
    Exit;
  B1052:
    D.Release(2);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+16);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1062); goto B1062 end;
  B1062:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Check(D.Frame^+15);
    v4 := D.Check(D.Frame^+17);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1069;
    D.Enter(6,D.Frame^);
    Exit;
  B1069:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(952); goto B952 end else begin D.Step(1079); goto B1079 end;
  B1079:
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
    PC := 1091;
    D.Enter(8,D.Frame^);
    Exit;
  B1091:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1092, B1095, B1100, B1108, B1112;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1092: goto B1092;
      1095: goto B1095;
      1100: goto B1100;
      1108: goto B1108;
      1112: goto B1112;
    else D.Trap('invalid continuation') end;
  B1092:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    begin D.Step(1095); goto B1095 end;
  B1095:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1112); goto B1112 end else begin D.Step(1100); goto B1100 end;
  B1100:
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
    PC := 1108;
    D.Enter(9,D.Frame^);
    Exit;
  B1108:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1095); goto B1095 end;
  B1112:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1113, B1124, B1125, B1135, B1164, B1169, B1175, B1178, B1194, B1196, B1203, B1212, B1225, B1230, B1238;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1113: goto B1113;
      1124: goto B1124;
      1125: goto B1125;
      1135: goto B1135;
      1164: goto B1164;
      1169: goto B1169;
      1175: goto B1175;
      1178: goto B1178;
      1194: goto B1194;
      1196: goto B1196;
      1203: goto B1203;
      1212: goto B1212;
      1225: goto B1225;
      1230: goto B1230;
      1238: goto B1238;
    else D.Trap('invalid continuation') end;
  B1113:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    if v3=0 then begin D.Step(1125); goto B1125 end else begin D.Step(1124); goto B1124 end;
  B1124:
    D.ReturnFrame();
    Exit;
  B1125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+9)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1135;
    D.Enter(5,D.Frame^);
    Exit;
  B1135:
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
    if v16=0 then begin D.Step(1212); goto B1212 end else begin D.Step(1164); goto B1164 end;
  B1164:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 1169;
    D.Enter(7,D.Frame^);
    Exit;
  B1169:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1178); goto B1178 end else begin D.Step(1175); goto B1175 end;
  B1175:
    D.Trap('TRAP 72');
    Exit;
  B1178:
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
    if v11=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1194); goto B1194 end;
  B1194:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1196;
    D.Enter(10,D.Frame^);
    Exit;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Check(D.Frame^+10);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1203;
    D.Enter(6,D.Frame^);
    Exit;
  B1203:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1164); goto B1164 end else begin D.Step(1212); goto B1212 end;
  B1212:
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
    if v9=0 then begin D.Step(1230); goto B1230 end else begin D.Step(1225); goto B1225 end;
  B1225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Global(5)] := v2;
    begin D.Step(1238); goto B1238 end;
  B1230:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Check(v2);
    if (1<0) or (1>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.Words[D.Check(Int64(v4)+(1))] := v6;
    begin D.Step(1238); goto B1238 end;
  B1238:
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
  label B1248, B1267, B1272, B1294;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1248: goto B1248;
      1267: goto B1267;
      1272: goto B1272;
      1294: goto B1294;
    else D.Trap('invalid continuation') end;
  B1248:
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
    begin D.Step(1267); goto B1267 end;
  B1267:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1294); goto B1294 end else begin D.Step(1272); goto B1272 end;
  B1272:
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
    begin D.Step(1267); goto B1267 end;
  B1294:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1299, B1309, B1328;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1299: goto B1299;
      1309: goto B1309;
      1328: goto B1328;
    else D.Trap('invalid continuation') end;
  B1299:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 3;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1309); goto B1309 end;
  B1309:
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
    if v11=0 then begin D.Step(1309); goto B1309 end else begin D.Step(1328); goto B1328 end;
  B1328:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1330, B1337, B1399, B1424, B1451, B1477, B1504;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1330: goto B1330;
      1337: goto B1337;
      1399: goto B1399;
      1424: goto B1424;
      1451: goto B1451;
      1477: goto B1477;
      1504: goto B1504;
    else D.Trap('invalid continuation') end;
  B1330:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 1337;
    D.Invoke(D.Target(9),5);
    Exit;
  B1337:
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
    PC := 1399;
    D.Enter(13,D.Frame^);
    Exit;
  B1399:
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
    PC := 1424;
    D.Enter(13,D.Frame^);
    Exit;
  B1424:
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
    PC := 1451;
    D.Enter(13,D.Frame^);
    Exit;
  B1451:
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
    PC := 1477;
    D.Enter(13,D.Frame^);
    Exit;
  B1477:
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
    PC := 1504;
    D.Enter(13,D.Frame^);
    Exit;
  B1504:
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
  label B1509, B1556, B1592;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      1509: goto B1509;
      1556: goto B1556;
      1592: goto B1592;
    else D.Trap('invalid continuation') end;
  B1509:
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
    if v27=0 then begin D.Step(1592); goto B1592 end else begin D.Step(1556); goto B1556 end;
  B1556:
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
    if v25=0 then begin D.Step(1556); goto B1556 end else begin D.Step(1592); goto B1592 end;
  B1592:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1593, B1600, B1603, B1610, B1627, B1632, B1639, B1644, B1648, B1653, B1665, B1670, B1672, B1677, B1713, B1720, B1723, B1743, B1748, B1759, B1764, B1766, B1771, B1775, B1782, B1785, B1795, B1800, B1808, B1813, B1817, B1823, B1826, B1834, B1839;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      1593: goto B1593;
      1600: goto B1600;
      1603: goto B1603;
      1610: goto B1610;
      1627: goto B1627;
      1632: goto B1632;
      1639: goto B1639;
      1644: goto B1644;
      1648: goto B1648;
      1653: goto B1653;
      1665: goto B1665;
      1670: goto B1670;
      1672: goto B1672;
      1677: goto B1677;
      1713: goto B1713;
      1720: goto B1720;
      1723: goto B1723;
      1743: goto B1743;
      1748: goto B1748;
      1759: goto B1759;
      1764: goto B1764;
      1766: goto B1766;
      1771: goto B1771;
      1775: goto B1775;
      1782: goto B1782;
      1785: goto B1785;
      1795: goto B1795;
      1800: goto B1800;
      1808: goto B1808;
      1813: goto B1813;
      1817: goto B1817;
      1823: goto B1823;
      1826: goto B1826;
      1834: goto B1834;
      1839: goto B1839;
    else D.Trap('invalid continuation') end;
  B1593:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1600;
    D.Enter(10,D.Frame^);
    Exit;
  B1600:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1603;
    D.Enter(11,D.Frame^);
    Exit;
  B1603:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v2);
    D.ResultWord(159);
    PC := 1610;
    D.Invoke(D.Target(9),5);
    Exit;
  B1610:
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
    PC := 1627;
    D.Invoke(D.Target(13),1);
    Exit;
  B1627:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+140)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    PC := 1632;
    D.Enter(12,D.Frame^);
    Exit;
  B1632:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(17)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(1639); goto B1639 end;
  B1639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1653); goto B1653 end else begin D.Step(1644); goto B1644 end;
  B1644:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1648;
    D.Enter(15,D.Frame^);
    Exit;
  B1648:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1639); goto B1639 end;
  B1653:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+133)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Global(15)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(640);
    PC := 1665;
    D.Invoke(D.Target(1),31);
    Exit;
  B1665:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1670;
    D.Enter(4,D.Frame^);
    Exit;
  B1670:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1672); goto B1672 end;
  B1672:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1764); goto B1764 end else begin D.Step(1677); goto B1677 end;
  B1677:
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
    PC := 1713;
    D.Invoke(D.Target(1),17);
    Exit;
  B1713:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Argument();
    v5 := Ord(v4 <> v3);
    if v5=0 then begin D.Step(1723); goto B1723 end else begin D.Step(1720); goto B1720 end;
  B1720:
    D.Trap('TRAP 72');
    Exit;
  B1723:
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
    PC := 1743;
    D.Invoke(D.Target(1),31);
    Exit;
  B1743:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1748;
    D.Enter(4,D.Frame^);
    Exit;
  B1748:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1759;
    D.Invoke(D.Target(2),3);
    Exit;
  B1759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1672); goto B1672 end;
  B1764:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1766); goto B1766 end;
  B1766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1813); goto B1813 end else begin D.Step(1771); goto B1771 end;
  B1771:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 1775;
    D.Invoke(D.Target(1),17);
    Exit;
  B1775:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Argument();
    v5 := Ord(v4 <> v3);
    if v5=0 then begin D.Step(1785); goto B1785 end else begin D.Step(1782); goto B1782 end;
  B1782:
    D.Trap('TRAP 72');
    Exit;
  B1785:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1795;
    D.Invoke(D.Target(1),31);
    Exit;
  B1795:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1800;
    D.Enter(4,D.Frame^);
    Exit;
  B1800:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1808;
    D.Invoke(D.Target(2),2);
    Exit;
  B1808:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1766); goto B1766 end;
  B1813:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 1817;
    D.Invoke(D.Target(1),17);
    Exit;
  B1817:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(1826); goto B1826 end else begin D.Step(1823); goto B1823 end;
  B1823:
    D.Trap('TRAP 72');
    Exit;
  B1826:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(48);
    PC := 1834;
    D.Invoke(D.Target(1),31);
    Exit;
  B1834:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1839;
    D.Enter(4,D.Frame^);
    Exit;
  B1839:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1840, B1876, B1894, B1901, B1909, B1914, B1926, B1928, B1934, B1936, B1941, B1952, B1957, B1964, B1977, B1996, B1997, B1999, B2010, B2012, B2016, B2022, B2028, B2051, B2057, B2058, B2060, B2082, B2084, B2091, B2094, B2099, B2104;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1840: goto B1840;
      1876: goto B1876;
      1894: goto B1894;
      1901: goto B1901;
      1909: goto B1909;
      1914: goto B1914;
      1926: goto B1926;
      1928: goto B1928;
      1934: goto B1934;
      1936: goto B1936;
      1941: goto B1941;
      1952: goto B1952;
      1957: goto B1957;
      1964: goto B1964;
      1977: goto B1977;
      1996: goto B1996;
      1997: goto B1997;
      1999: goto B1999;
      2010: goto B2010;
      2012: goto B2012;
      2016: goto B2016;
      2022: goto B2022;
      2028: goto B2028;
      2051: goto B2051;
      2057: goto B2057;
      2058: goto B2058;
      2060: goto B2060;
      2082: goto B2082;
      2084: goto B2084;
      2091: goto B2091;
      2094: goto B2094;
      2099: goto B2099;
      2104: goto B2104;
    else D.Trap('invalid continuation') end;
  B1840:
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
    PC := 1876;
    D.Invoke(D.Target(3),4);
    Exit;
  B1876:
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
    PC := 1894;
    D.Invoke(D.Target(1),2);
    Exit;
  B1894:
    D.Release(1);
    v1 := D.Pool()+26;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1901;
    D.Enter(4,D.Frame^);
    Exit;
  B1901:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 1909;
    D.Invoke(D.Target(1),28);
    Exit;
  B1909:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1914;
    D.Enter(4,D.Frame^);
    Exit;
  B1914:
    D.Words[D.Global(10)] := 160;
    v1 := D.Pool()+70;
    v2 := D.Global(12);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 1926;
    D.Invoke(D.Target(7),5);
    Exit;
  B1926:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1934); goto B1934 end else begin D.Step(1928); goto B1928 end;
  B1928:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(12)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Global(10)] := v3;
    begin D.Step(1936); goto B1936 end;
  B1934:
    D.Words[D.Global(12)] := 0;
    begin D.Step(1936); goto B1936 end;
  B1936:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1957); goto B1957 end else begin D.Step(1941); goto B1941 end;
  B1941:
    v1 := D.Pool()+71;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1952;
    D.Invoke(D.Target(4),12);
    Exit;
  B1952:
    D.ResultWord(132);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1957:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 1964;
    D.Invoke(D.Target(2),1);
    Exit;
  B1964:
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
    PC := 1977;
    D.Invoke(D.Target(3),3);
    Exit;
  B1977:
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
    PC := 1996;
    D.Enter(8,D.Frame^);
    Exit;
  B1996:
    PC := 1997;
    D.Enter(2,D.Frame^);
    Exit;
  B1997:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2010); goto B2010 end else begin D.Step(1999); goto B1999 end;
  B1999:
    v1 := D.Pool()+14;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2010;
    D.Invoke(D.Target(4),12);
    Exit;
  B2010:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2012;
    D.Enter(14,D.Frame^);
    Exit;
  B2012:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 2016;
    D.Invoke(D.Target(1),17);
    Exit;
  B2016:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2022;
    D.Invoke(D.Target(1),19);
    Exit;
  B2022:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2057); goto B2057 end else begin D.Step(2028); goto B2028 end;
  B2028:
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
    PC := 2051;
    D.Invoke(D.Target(4),13);
    Exit;
  B2051:
    D.Release(2);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2057:
    PC := 2058;
    D.Enter(2,D.Frame^);
    Exit;
  B2058:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2084); goto B2084 end else begin D.Step(2060); goto B2060 end;
  B2060:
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
    PC := 2082;
    D.Invoke(D.Target(4),12);
    Exit;
  B2082:
    D.Release(3);
    begin D.Step(2084); goto B2084 end;
  B2084:
    D.ResultWord(45);
    D.ResultWord(99);
    PC := 2091;
    D.Invoke(D.Target(7),3);
    Exit;
  B2091:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2104); goto B2104 end else begin D.Step(2094); goto B2094 end;
  B2094:
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 2099;
    D.Invoke(D.Target(1),3);
    Exit;
  B2099:
    v1 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2104;
    D.Enter(4,D.Frame^);
    Exit;
  B2104:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2105, B2114, B2119;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2105: goto B2105;
      2114: goto B2114;
      2119: goto B2119;
    else D.Trap('invalid continuation') end;
  B2105:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 2114;
    D.Invoke(D.Target(1),16);
    Exit;
  B2114:
    v1 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2119;
    D.Enter(4,D.Frame^);
    Exit;
  B2119:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2120, B2127, B2133, B2138;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2120: goto B2120;
      2127: goto B2127;
      2133: goto B2133;
      2138: goto B2138;
    else D.Trap('invalid continuation') end;
  B2120:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 2127;
    D.Enter(17,D.Frame^);
    Exit;
  B2127:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2133;
    D.Invoke(D.Target(1),30);
    Exit;
  B2133:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2138;
    D.Enter(4,D.Frame^);
    Exit;
  B2138:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2139, B2146, B2153, B2158;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2139: goto B2139;
      2146: goto B2146;
      2153: goto B2153;
      2158: goto B2158;
    else D.Trap('invalid continuation') end;
  B2139:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 2146;
    D.Enter(17,D.Frame^);
    Exit;
  B2146:
    v1 := D.Words[D.Global(9)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2153;
    D.Invoke(D.Target(1),31);
    Exit;
  B2153:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2158;
    D.Enter(4,D.Frame^);
    Exit;
  B2158:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2159, B2171, B2178, B2183, B2205, B2214, B2221, B2231, B2240;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2159: goto B2159;
      2171: goto B2171;
      2178: goto B2178;
      2183: goto B2183;
      2205: goto B2205;
      2214: goto B2214;
      2221: goto B2221;
      2231: goto B2231;
      2240: goto B2240;
    else D.Trap('invalid continuation') end;
  B2159:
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
    PC := 2171;
    D.Enter(17,D.Frame^);
    Exit;
  B2171:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 2178;
    D.Invoke(D.Target(1),30);
    Exit;
  B2178:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2183;
    D.Enter(4,D.Frame^);
    Exit;
  B2183:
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
    if v12=0 then begin D.Step(2240); goto B2240 end else begin D.Step(2205); goto B2205 end;
  B2205:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2214;
    D.Enter(18,D.Frame^);
    Exit;
  B2214:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2221;
    D.Enter(18,D.Frame^);
    Exit;
  B2221:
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
    PC := 2231;
    D.Enter(19,D.Frame^);
    Exit;
  B2231:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2205); goto B2205 end else begin D.Step(2240); goto B2240 end;
  B2240:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2241;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      2241: goto B2241;
    else D.Trap('invalid continuation') end;
  B2241:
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
  label B2291, B2302, B2305, B2312, B2335, B2342, B2349, B2357, B2360, B2369, B2374, B2377, B2385, B2389, B2392, B2395;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2291: goto B2291;
      2302: goto B2302;
      2305: goto B2305;
      2312: goto B2312;
      2335: goto B2335;
      2342: goto B2342;
      2349: goto B2349;
      2357: goto B2357;
      2360: goto B2360;
      2369: goto B2369;
      2374: goto B2374;
      2377: goto B2377;
      2385: goto B2385;
      2389: goto B2389;
      2392: goto B2392;
      2395: goto B2395;
    else D.Trap('invalid continuation') end;
  B2291:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Global(2)] := 2147483520;
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(Int64(v2)+132)];
    D.Words[D.Global(10)] := v3;
    begin D.Step(2302); goto B2302 end;
  B2302:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(2389); goto B2389 end else begin D.Step(2305); goto B2305 end;
  B2305:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 2312;
    D.Invoke(D.Target(2),1);
    Exit;
  B2312:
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
    PC := 2335;
    D.Enter(18,D.Frame^);
    Exit;
  B2335:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2342;
    D.Enter(18,D.Frame^);
    Exit;
  B2342:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2349;
    D.Enter(18,D.Frame^);
    Exit;
  B2349:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (15));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (15));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2357;
    D.Enter(18,D.Frame^);
    Exit;
  B2357:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2360;
    D.Enter(17,D.Frame^);
    Exit;
  B2360:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 2369;
    D.Invoke(D.Target(1),30);
    Exit;
  B2369:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2374;
    D.Enter(4,D.Frame^);
    Exit;
  B2374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2385); goto B2385 end else begin D.Step(2377); goto B2377 end;
  B2377:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2385;
    D.Enter(20,D.Frame^);
    Exit;
  B2385:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(10)] := v1;
    begin D.Step(2302); goto B2302 end;
  B2389:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2395); goto B2395 end else begin D.Step(2392); goto B2392 end;
  B2392:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2395;
    D.Enter(21,D.Frame^);
    Exit;
  B2395:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2396, B2407, B2413, B2415, B2419;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2396: goto B2396;
      2407: goto B2407;
      2413: goto B2413;
      2415: goto B2415;
      2419: goto B2419;
    else D.Trap('invalid continuation') end;
  B2396:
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
    PC := 2407;
    D.Enter(7,D.Frame^);
    Exit;
  B2407:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2415); goto B2415 end else begin D.Step(2413); goto B2413 end;
  B2413:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2415:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2419;
    D.Enter(7,D.Frame^);
    Exit;
  B2419:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2420, B2425, B2431, B2442, B2446;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2420: goto B2420;
      2425: goto B2425;
      2431: goto B2431;
      2442: goto B2442;
      2446: goto B2446;
    else D.Trap('invalid continuation') end;
  B2420:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(2425); goto B2425 end;
  B2425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(2446); goto B2446 end else begin D.Step(2431); goto B2431 end;
  B2431:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 32);
    if v6=0 then begin D.Step(2446); goto B2446 end else begin D.Step(2442); goto B2442 end;
  B2442:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2425); goto B2425 end;
  B2446:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2447, B2456, B2465, B2467, B2471, B2486, B2490, B2495, B2503, B2505, B2509, B2512, B2531, B2537, B2539, B2545, B2550, B2552, B2566, B2572, B2582;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2447: goto B2447;
      2456: goto B2456;
      2465: goto B2465;
      2467: goto B2467;
      2471: goto B2471;
      2486: goto B2486;
      2490: goto B2490;
      2495: goto B2495;
      2503: goto B2503;
      2505: goto B2505;
      2509: goto B2509;
      2512: goto B2512;
      2531: goto B2531;
      2537: goto B2537;
      2539: goto B2539;
      2545: goto B2545;
      2550: goto B2550;
      2552: goto B2552;
      2566: goto B2566;
      2572: goto B2572;
      2582: goto B2582;
    else D.Trap('invalid continuation') end;
  B2447:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2465); goto B2465 end end else begin D.Step(2456); goto B2456 end;
  B2456:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 91);
    D.ResultWord(v6);
    begin D.Step(2465); goto B2465 end;
  B2465:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2471); goto B2471 end else begin D.Step(2467); goto B2467 end;
  B2467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B2471:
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
    PC := 2486;
    D.Invoke(D.Target(3),15);
    Exit;
  B2486:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2503); goto B2503 end end else begin D.Step(2490); goto B2490 end;
  B2490:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2503); goto B2503 end end else begin D.Step(2495); goto B2495 end;
  B2495:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 93);
    D.ResultWord(v5);
    begin D.Step(2503); goto B2503 end;
  B2503:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2539); goto B2539 end else begin D.Step(2505); goto B2505 end;
  B2505:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2512); goto B2512 end else begin D.Step(2509); goto B2509 end;
  B2509:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(2512); goto B2512 end;
  B2512:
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
    PC := 2531;
    D.Invoke(D.Target(4),12);
    Exit;
  B2531:
    D.Release(3);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2537:
    begin D.Step(2572); goto B2572 end;
  B2539:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2550); goto B2550 end end else begin D.Step(2545); goto B2545 end;
  B2545:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 64);
    D.ResultWord(v3);
    begin D.Step(2550); goto B2550 end;
  B2550:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2572); goto B2572 end else begin D.Step(2552); goto B2552 end;
  B2552:
    v1 := D.Pool()+100;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2566;
    D.Invoke(D.Target(4),12);
    Exit;
  B2566:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2572:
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
    PC := 2582;
    D.Enter(24,D.Frame^);
    Exit;
  B2582:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2583, B2587, B2594, B2600, B2610, B2623, B2636, B2656, B2662, B2668, B2676, B2690, B2696;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2583: goto B2583;
      2587: goto B2587;
      2594: goto B2594;
      2600: goto B2600;
      2610: goto B2610;
      2623: goto B2623;
      2636: goto B2636;
      2656: goto B2656;
      2662: goto B2662;
      2668: goto B2668;
      2676: goto B2676;
      2690: goto B2690;
      2696: goto B2696;
    else D.Trap('invalid continuation') end;
  B2583:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(2587); goto B2587 end;
  B2587:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(2656); goto B2656 end else begin D.Step(2594); goto B2594 end;
  B2594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(2656); goto B2656 end else begin D.Step(2600); goto B2600 end;
  B2600:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    if v5=0 then begin D.Step(2656); goto B2656 end else begin D.Step(2610); goto B2610 end;
  B2610:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 32);
    if v6=0 then begin D.Step(2656); goto B2656 end else begin D.Step(2623); goto B2623 end;
  B2623:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 38);
    if v6=0 then begin D.Step(2656); goto B2656 end else begin D.Step(2636); goto B2636 end;
  B2636:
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
    begin D.Step(2587); goto B2587 end;
  B2656:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2676); goto B2676 end else begin D.Step(2662); goto B2662 end;
  B2662:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(2676); goto B2676 end else begin D.Step(2668); goto B2668 end;
  B2668:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B2676:
    v1 := D.Pool()+109;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2690;
    D.Invoke(D.Target(4),12);
    Exit;
  B2690:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2696:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2697, B2712, B2716, B2717, B2724, B2744, B2756;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2697: goto B2697;
      2712: goto B2712;
      2716: goto B2716;
      2717: goto B2717;
      2724: goto B2724;
      2744: goto B2744;
      2756: goto B2756;
    else D.Trap('invalid continuation') end;
  B2697:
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
    PC := 2712;
    D.Enter(23,D.Frame^);
    Exit;
  B2712:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2717); goto B2717 end else begin D.Step(2716); goto B2716 end;
  B2716:
    D.ReturnFrame();
    Exit;
  B2717:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 2724;
    D.Invoke(D.Target(2),1);
    Exit;
  B2724:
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
    PC := 2744;
    D.Invoke(D.Target(3),3);
    Exit;
  B2744:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+16)] := 0;
    v2 := D.Global(3);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Token(0,23);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 2756;
    D.Enter(8,D.Frame^);
    Exit;
  B2756:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2757, B2780, B2788, B2804, B2812, B2819, B2824, B2830, B2840, B2844, B2847, B2852, B2862, B2873, B2879, B2901, B2915, B2926, B2943, B2957, B2967, B2981, B2986, B2992, B2995, B3000, B3002, B3013;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2757: goto B2757;
      2780: goto B2780;
      2788: goto B2788;
      2804: goto B2804;
      2812: goto B2812;
      2819: goto B2819;
      2824: goto B2824;
      2830: goto B2830;
      2840: goto B2840;
      2844: goto B2844;
      2847: goto B2847;
      2852: goto B2852;
      2862: goto B2862;
      2873: goto B2873;
      2879: goto B2879;
      2901: goto B2901;
      2915: goto B2915;
      2926: goto B2926;
      2943: goto B2943;
      2957: goto B2957;
      2967: goto B2967;
      2981: goto B2981;
      2986: goto B2986;
      2992: goto B2992;
      2995: goto B2995;
      3000: goto B3000;
      3002: goto B3002;
      3013: goto B3013;
    else D.Trap('invalid continuation') end;
  B2757:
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
    PC := 2780;
    D.Enter(24,D.Frame^);
    Exit;
  B2780:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2788;
    D.Enter(25,D.Frame^);
    Exit;
  B2788:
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
    PC := 2804;
    D.Enter(26,D.Frame^);
    Exit;
  B2804:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2812;
    D.Enter(24,D.Frame^);
    Exit;
  B2812:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 2819;
    D.Invoke(D.Target(3),7);
    Exit;
  B2819:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2824;
    D.Invoke(D.Target(3),1);
    Exit;
  B2824:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2840); goto B2840 end end else begin D.Step(2830); goto B2830 end;
  B2830:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 38);
    D.ResultWord(v6);
    begin D.Step(2840); goto B2840 end;
  B2840:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(2847); goto B2847 end else begin D.Step(2844); goto B2844 end;
  B2844:
    v1 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2847); goto B2847 end;
  B2847:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2873); goto B2873 end else begin D.Step(2852); goto B2852 end;
  B2852:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(2873); goto B2873 end else begin D.Step(2862); goto B2862 end;
  B2862:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v4 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v4)],1);
    begin D.Step(2847); goto B2847 end;
  B2873:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2879;
    D.Invoke(D.Target(2),1);
    Exit;
  B2879:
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
    PC := 2901;
    D.Invoke(D.Target(2),3);
    Exit;
  B2901:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v1)+3)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 2915;
    D.Invoke(D.Target(9),5);
    Exit;
  B2915:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v1)+3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(31);
    PC := 2926;
    D.Invoke(D.Target(3),3);
    Exit;
  B2926:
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
    PC := 2943;
    D.Invoke(D.Target(2),3);
    Exit;
  B2943:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v1)+5)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 2957;
    D.Invoke(D.Target(9),5);
    Exit;
  B2957:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v1)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2967;
    D.Invoke(D.Target(3),3);
    Exit;
  B2967:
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
    PC := 2981;
    D.Enter(27,D.Frame^);
    Exit;
  B2981:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 2986;
    D.Enter(7,D.Frame^);
    Exit;
  B2986:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2995); goto B2995 end else begin D.Step(2992); goto B2992 end;
  B2992:
    D.Trap('TRAP 72');
    Exit;
  B2995:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(Int64(v1)+16);
    Inc(D.Words[D.Check(v2)],1);
    PC := 3000;
    D.Enter(2,D.Frame^);
    Exit;
  B3000:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3013); goto B3013 end else begin D.Step(3002); goto B3002 end;
  B3002:
    v1 := D.Pool()+14;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3013;
    D.Invoke(D.Target(4),12);
    Exit;
  B3013:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B3014, B3025, B3026, B3030, B3035, B3049, B3051, B3056, B3087, B3102, B3107, B3112, B3124, B3126, B3129, B3139, B3144, B3148, B3158, B3166, B3183, B3197, B3202, B3219, B3233, B3238, B3246, B3251, B3253, B3283, B3285, B3289, B3294, B3298, B3310, B3315, B3328, B3339, B3344, B3345, B3347, B3358, B3373, B3376;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      3014: goto B3014;
      3025: goto B3025;
      3026: goto B3026;
      3030: goto B3030;
      3035: goto B3035;
      3049: goto B3049;
      3051: goto B3051;
      3056: goto B3056;
      3087: goto B3087;
      3102: goto B3102;
      3107: goto B3107;
      3112: goto B3112;
      3124: goto B3124;
      3126: goto B3126;
      3129: goto B3129;
      3139: goto B3139;
      3144: goto B3144;
      3148: goto B3148;
      3158: goto B3158;
      3166: goto B3166;
      3183: goto B3183;
      3197: goto B3197;
      3202: goto B3202;
      3219: goto B3219;
      3233: goto B3233;
      3238: goto B3238;
      3246: goto B3246;
      3251: goto B3251;
      3253: goto B3253;
      3283: goto B3283;
      3285: goto B3285;
      3289: goto B3289;
      3294: goto B3294;
      3298: goto B3298;
      3310: goto B3310;
      3315: goto B3315;
      3328: goto B3328;
      3339: goto B3339;
      3344: goto B3344;
      3345: goto B3345;
      3347: goto B3347;
      3358: goto B3358;
      3373: goto B3373;
      3376: goto B3376;
    else D.Trap('invalid continuation') end;
  B3014:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3026); goto B3026 end else begin D.Step(3025); goto B3025 end;
  B3025:
    D.ReturnFrame();
    Exit;
  B3026:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3030); goto B3030 end;
  B3030:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3049); goto B3049 end else begin D.Step(3035); goto B3035 end;
  B3035:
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
    begin D.Step(3030); goto B3030 end;
  B3049:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3051); goto B3051 end;
  B3051:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3087); goto B3087 end else begin D.Step(3056); goto B3056 end;
  B3056:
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
    begin D.Step(3051); goto B3051 end;
  B3087:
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
    PC := 3102;
    D.Invoke(D.Target(1),21);
    Exit;
  B3102:
    v1 := D.Pool()+117;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 3107;
    D.Enter(4,D.Frame^);
    Exit;
  B3107:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3126); goto B3126 end else begin D.Step(3112); goto B3112 end;
  B3112:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Global(2)] := v3;
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    D.ResultWord(17);
    PC := 3124;
    D.Invoke(D.Target(2),2);
    Exit;
  B3124:
    begin D.Step(3107); goto B3107 end;
  B3126:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3129;
    D.Enter(22,D.Frame^);
    Exit;
  B3129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(10)] := v1;
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v2)+134)] := v3;
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3139); goto B3139 end;
  B3139:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3246); goto B3246 end else begin D.Step(3144); goto B3144 end;
  B3144:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3148;
    D.Enter(19,D.Frame^);
    Exit;
  B3148:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Global(10);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3158;
    D.Enter(19,D.Frame^);
    Exit;
  B3158:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3166;
    D.Enter(19,D.Frame^);
    Exit;
  B3166:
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
    PC := 3183;
    D.Invoke(D.Target(1),31);
    Exit;
  B3183:
    v1 := D.Global(10);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    Inc(D.Words[D.Check(v1)],v5);
    v6 := D.Pool()+30;
    D.ResultWord(v6);
    D.ResultWord(5);
    PC := 3197;
    D.Enter(4,D.Frame^);
    Exit;
  B3197:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3202;
    D.Enter(19,D.Frame^);
    Exit;
  B3202:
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
    PC := 3219;
    D.Invoke(D.Target(1),31);
    Exit;
  B3219:
    v1 := D.Global(10);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    Inc(D.Words[D.Check(v1)],v5);
    v6 := D.Pool()+30;
    D.ResultWord(v6);
    D.ResultWord(5);
    PC := 3233;
    D.Enter(4,D.Frame^);
    Exit;
  B3233:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3238;
    D.Enter(19,D.Frame^);
    Exit;
  B3238:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3139); goto B3139 end;
  B3246:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+131)] := v2;
    PC := 3251;
    D.Enter(2,D.Frame^);
    Exit;
  B3251:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3285); goto B3285 end else begin D.Step(3253); goto B3253 end;
  B3253:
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
    PC := 3283;
    D.Invoke(D.Target(4),12);
    Exit;
  B3283:
    D.Release(3);
    begin D.Step(3285); goto B3285 end;
  B3285:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3289); goto B3289 end;
  B3289:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3344); goto B3344 end else begin D.Step(3294); goto B3294 end;
  B3294:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3298;
    D.Enter(19,D.Frame^);
    Exit;
  B3298:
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
    PC := 3310;
    D.Invoke(D.Target(1),31);
    Exit;
  B3310:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3315;
    D.Enter(4,D.Frame^);
    Exit;
  B3315:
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
    PC := 3328;
    D.Enter(19,D.Frame^);
    Exit;
  B3328:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3339;
    D.Invoke(D.Target(2),2);
    Exit;
  B3339:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3289); goto B3289 end;
  B3344:
    PC := 3345;
    D.Enter(2,D.Frame^);
    Exit;
  B3345:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3358); goto B3358 end else begin D.Step(3347); goto B3347 end;
  B3347:
    v1 := D.Pool()+14;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3358;
    D.Invoke(D.Target(4),12);
    Exit;
  B3358:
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
    if v8=0 then begin D.Step(3376); goto B3376 end else begin D.Step(3373); goto B3373 end;
  B3373:
    D.Trap('TRAP 72');
    Exit;
  B3376:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3377, B3408, B3413, B3421, B3426, B3434, B3439, B3449, B3454, B3462, B3467, B3473, B3481, B3487, B3494, B3500, B3502, B3508, B3513, B3526, B3540, B3547, B3555, B3560, B3565, B3572, B3578, B3580, B3586, B3591, B3597, B3602, B3608, B3617, B3621, B3626, B3631, B3636, B3637, B3642, B3652, B3654, B3664, B3667, B3673, B3678, B3687, B3695, B3715, B3729, B3734, B3748, B3768, B3782, B3787, B3802, B3814, B3824, B3832, B3835, B3840, B3848, B3853, B3860, B3869, B3874, B3886, B3894, B3904, B3909, B3917, B3922, B3957, B3962, B3967, B3972;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3377: goto B3377;
      3408: goto B3408;
      3413: goto B3413;
      3421: goto B3421;
      3426: goto B3426;
      3434: goto B3434;
      3439: goto B3439;
      3449: goto B3449;
      3454: goto B3454;
      3462: goto B3462;
      3467: goto B3467;
      3473: goto B3473;
      3481: goto B3481;
      3487: goto B3487;
      3494: goto B3494;
      3500: goto B3500;
      3502: goto B3502;
      3508: goto B3508;
      3513: goto B3513;
      3526: goto B3526;
      3540: goto B3540;
      3547: goto B3547;
      3555: goto B3555;
      3560: goto B3560;
      3565: goto B3565;
      3572: goto B3572;
      3578: goto B3578;
      3580: goto B3580;
      3586: goto B3586;
      3591: goto B3591;
      3597: goto B3597;
      3602: goto B3602;
      3608: goto B3608;
      3617: goto B3617;
      3621: goto B3621;
      3626: goto B3626;
      3631: goto B3631;
      3636: goto B3636;
      3637: goto B3637;
      3642: goto B3642;
      3652: goto B3652;
      3654: goto B3654;
      3664: goto B3664;
      3667: goto B3667;
      3673: goto B3673;
      3678: goto B3678;
      3687: goto B3687;
      3695: goto B3695;
      3715: goto B3715;
      3729: goto B3729;
      3734: goto B3734;
      3748: goto B3748;
      3768: goto B3768;
      3782: goto B3782;
      3787: goto B3787;
      3802: goto B3802;
      3814: goto B3814;
      3824: goto B3824;
      3832: goto B3832;
      3835: goto B3835;
      3840: goto B3840;
      3848: goto B3848;
      3853: goto B3853;
      3860: goto B3860;
      3869: goto B3869;
      3874: goto B3874;
      3886: goto B3886;
      3894: goto B3894;
      3904: goto B3904;
      3909: goto B3909;
      3917: goto B3917;
      3922: goto B3922;
      3957: goto B3957;
      3962: goto B3962;
      3967: goto B3967;
      3972: goto B3972;
    else D.Trap('invalid continuation') end;
  B3377:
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
    PC := 3408;
    D.Invoke(D.Target(1),1);
    Exit;
  B3408:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3413;
    D.Enter(4,D.Frame^);
    Exit;
  B3413:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 3421;
    D.Invoke(D.Target(1),28);
    Exit;
  B3421:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 3426;
    D.Enter(4,D.Frame^);
    Exit;
  B3426:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(640);
    PC := 3434;
    D.Invoke(D.Target(1),30);
    Exit;
  B3434:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3439;
    D.Enter(4,D.Frame^);
    Exit;
  B3439:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(Int64(v2)+144)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 3449;
    D.Invoke(D.Target(1),16);
    Exit;
  B3449:
    v1 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3454;
    D.Enter(4,D.Frame^);
    Exit;
  B3454:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(48);
    PC := 3462;
    D.Invoke(D.Target(1),30);
    Exit;
  B3462:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3467;
    D.Enter(4,D.Frame^);
    Exit;
  B3467:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+134)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3481); goto B3481 end else begin D.Step(3473); goto B3473 end;
  B3473:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+144)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(3487); goto B3487 end;
  B3481:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+134)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(3487); goto B3487 end;
  B3487:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 32768);
    if v2=0 then begin D.Step(3500); goto B3500 end else begin D.Step(3494); goto B3494 end;
  B3494:
    D.Words[D.Check(D.Frame^+7)] := 32768;
    begin D.Step(3502); goto B3502 end;
  B3500:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3502); goto B3502 end;
  B3502:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3508;
    D.Invoke(D.Target(1),16);
    Exit;
  B3508:
    v1 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3513;
    D.Enter(4,D.Frame^);
    Exit;
  B3513:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 3526;
    D.Invoke(D.Target(2),3);
    Exit;
  B3526:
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
    PC := 3540;
    D.Invoke(D.Target(1),2);
    Exit;
  B3540:
    D.Release(1);
    v1 := D.Pool()+26;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 3547;
    D.Enter(4,D.Frame^);
    Exit;
  B3547:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 3555;
    D.Invoke(D.Target(1),28);
    Exit;
  B3555:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 3560;
    D.Enter(4,D.Frame^);
    Exit;
  B3560:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3608); goto B3608 end else begin D.Step(3565); goto B3565 end;
  B3565:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(3578); goto B3578 end else begin D.Step(3572); goto B3572 end;
  B3572:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3580); goto B3580 end;
  B3578:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3580); goto B3580 end;
  B3580:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3586;
    D.Invoke(D.Target(1),30);
    Exit;
  B3586:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3591;
    D.Enter(4,D.Frame^);
    Exit;
  B3591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3597;
    D.Invoke(D.Target(1),31);
    Exit;
  B3597:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3602;
    D.Enter(4,D.Frame^);
    Exit;
  B3602:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(3560); goto B3560 end;
  B3608:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3617;
    D.Invoke(D.Target(2),3);
    Exit;
  B3617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3637); goto B3637 end else begin D.Step(3621); goto B3621 end;
  B3621:
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 3626;
    D.Invoke(D.Target(1),3);
    Exit;
  B3626:
    v1 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3631;
    D.Enter(4,D.Frame^);
    Exit;
  B3631:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(9)] := v1;
    D.ResultWord(0);
    PC := 3636;
    D.Enter(17,D.Frame^);
    Exit;
  B3636:
    D.ReturnFrame();
    Exit;
  B3637:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+134)];
    if v2=0 then begin D.Step(3652); goto B3652 end else begin D.Step(3642); goto B3642 end;
  B3642:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+134)];
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(Int64(v3)+144)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+13)] := v5;
    begin D.Step(3654); goto B3654 end;
  B3652:
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(3654); goto B3654 end;
  B3654:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 131;
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(131);
    D.ResultWord(v1);
    PC := 3664;
    D.Enter(18,D.Frame^);
    Exit;
  B3664:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3814); goto B3814 end else begin D.Step(3667); goto B3667 end;
  B3667:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 3673;
    D.Invoke(D.Target(2),1);
    Exit;
  B3673:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3678;
    D.Enter(18,D.Frame^);
    Exit;
  B3678:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3687;
    D.Enter(18,D.Frame^);
    Exit;
  B3687:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3695;
    D.Enter(18,D.Frame^);
    Exit;
  B3695:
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
    PC := 3715;
    D.Invoke(D.Target(2),3);
    Exit;
  B3715:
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
    PC := 3729;
    D.Invoke(D.Target(1),30);
    Exit;
  B3729:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3734;
    D.Enter(4,D.Frame^);
    Exit;
  B3734:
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
    PC := 3748;
    D.Enter(18,D.Frame^);
    Exit;
  B3748:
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
    PC := 3768;
    D.Invoke(D.Target(2),3);
    Exit;
  B3768:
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
    PC := 3782;
    D.Invoke(D.Target(1),30);
    Exit;
  B3782:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3787;
    D.Enter(4,D.Frame^);
    Exit;
  B3787:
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
    PC := 3802;
    D.Enter(18,D.Frame^);
    Exit;
  B3802:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Global(4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(3664); goto B3664 end;
  B3814:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 135;
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(135);
    D.ResultWord(v1);
    PC := 3824;
    D.Enter(18,D.Frame^);
    Exit;
  B3824:
    D.Words[D.Check(D.Frame^+7)] := 139;
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(139);
    D.ResultWord(v1);
    PC := 3832;
    D.Enter(18,D.Frame^);
    Exit;
  B3832:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3957); goto B3957 end else begin D.Step(3835); goto B3835 end;
  B3835:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3840;
    D.Enter(18,D.Frame^);
    Exit;
  B3840:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 3848;
    D.Invoke(D.Target(1),30);
    Exit;
  B3848:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3853;
    D.Enter(4,D.Frame^);
    Exit;
  B3853:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 3860;
    D.Invoke(D.Target(2),1);
    Exit;
  B3860:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 3869;
    D.Invoke(D.Target(1),30);
    Exit;
  B3869:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3874;
    D.Enter(4,D.Frame^);
    Exit;
  B3874:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (2));
    D.Words[D.Check(Int64(v1)+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v7);
    PC := 3886;
    D.Enter(17,D.Frame^);
    Exit;
  B3886:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3894;
    D.Invoke(D.Target(2),1);
    Exit;
  B3894:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 3904;
    D.Invoke(D.Target(1),30);
    Exit;
  B3904:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3909;
    D.Enter(4,D.Frame^);
    Exit;
  B3909:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 3917;
    D.Invoke(D.Target(1),30);
    Exit;
  B3917:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3922;
    D.Enter(4,D.Frame^);
    Exit;
  B3922:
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
    begin D.Step(3832); goto B3832 end;
  B3957:
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 3962;
    D.Invoke(D.Target(1),3);
    Exit;
  B3962:
    v1 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 3967;
    D.Enter(4,D.Frame^);
    Exit;
  B3967:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    PC := 3972;
    D.Enter(22,D.Frame^);
    Exit;
  B3972:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3973, B3987, B3998, B4003, B4011, B4013, B4018, B4026, B4028, B4033, B4036, B4044, B4048, B4054, B4062, B4066, B4072, B4078, B4080, B4086, B4090;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3973: goto B3973;
      3987: goto B3987;
      3998: goto B3998;
      4003: goto B4003;
      4011: goto B4011;
      4013: goto B4013;
      4018: goto B4018;
      4026: goto B4026;
      4028: goto B4028;
      4033: goto B4033;
      4036: goto B4036;
      4044: goto B4044;
      4048: goto B4048;
      4054: goto B4054;
      4062: goto B4062;
      4066: goto B4066;
      4072: goto B4072;
      4078: goto B4078;
      4080: goto B4080;
      4086: goto B4086;
      4090: goto B4090;
    else D.Trap('invalid continuation') end;
  B3973:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 3987;
    D.Invoke(D.Target(3),12);
    Exit;
  B3987:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 3998;
    D.Invoke(D.Target(3),12);
    Exit;
  B3998:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4011); goto B4011 end else begin D.Step(4003); goto B4003 end;
  B4003:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(4013); goto B4013 end;
  B4011:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(4013); goto B4013 end;
  B4013:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4026); goto B4026 end else begin D.Step(4018); goto B4018 end;
  B4018:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    begin D.Step(4028); goto B4028 end;
  B4026:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(4028); goto B4028 end;
  B4028:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4090); goto B4090 end else begin D.Step(4033); goto B4033 end;
  B4033:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(4090); goto B4090 end else begin D.Step(4036); goto B4036 end;
  B4036:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4048); goto B4048 end else begin D.Step(4044); goto B4044 end;
  B4044:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(4054); goto B4054 end;
  B4048:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(4054); goto B4054 end;
  B4054:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4066); goto B4066 end else begin D.Step(4062); goto B4062 end;
  B4062:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(4072); goto B4072 end;
  B4066:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    begin D.Step(4072); goto B4072 end;
  B4072:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(4080); goto B4080 end else begin D.Step(4078); goto B4078 end;
  B4078:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(4080); goto B4080 end;
  B4080:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(4028); goto B4028 end else begin D.Step(4086); goto B4086 end;
  B4086:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(4028); goto B4028 end;
  B4090:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B4094, B4114, B4121, B4144, B4158, B4168, B4183, B4197;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4094: goto B4094;
      4114: goto B4114;
      4121: goto B4121;
      4144: goto B4144;
      4158: goto B4158;
      4168: goto B4168;
      4183: goto B4183;
      4197: goto B4197;
    else D.Trap('invalid continuation') end;
  B4094:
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
    PC := 4114;
    D.Invoke(D.Target(3),1);
    Exit;
  B4114:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 4121;
    D.Invoke(D.Target(2),1);
    Exit;
  B4121:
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
    PC := 4144;
    D.Invoke(D.Target(2),3);
    Exit;
  B4144:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v1)+3)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 4158;
    D.Invoke(D.Target(9),5);
    Exit;
  B4158:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v1)+3)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4168;
    D.Invoke(D.Target(3),3);
    Exit;
  B4168:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 4183;
    D.Invoke(D.Target(2),3);
    Exit;
  B4183:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v1)+5)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 4197;
    D.Invoke(D.Target(9),5);
    Exit;
  B4197:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(4)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B4203, B4247, B4261, B4267, B4278, B4291, B4296, B4303, B4307, B4313, B4324, B4329, B4335, B4346, B4359, B4361, B4366, B4376, B4381, B4396, B4404, B4420, B4421, B4423, B4437, B4439, B4449, B4453, B4455, B4459, B4468, B4477, B4486;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4203: goto B4203;
      4247: goto B4247;
      4261: goto B4261;
      4267: goto B4267;
      4278: goto B4278;
      4291: goto B4291;
      4296: goto B4296;
      4303: goto B4303;
      4307: goto B4307;
      4313: goto B4313;
      4324: goto B4324;
      4329: goto B4329;
      4335: goto B4335;
      4346: goto B4346;
      4359: goto B4359;
      4361: goto B4361;
      4366: goto B4366;
      4376: goto B4376;
      4381: goto B4381;
      4396: goto B4396;
      4404: goto B4404;
      4420: goto B4420;
      4421: goto B4421;
      4423: goto B4423;
      4437: goto B4437;
      4439: goto B4439;
      4449: goto B4449;
      4453: goto B4453;
      4455: goto B4455;
      4459: goto B4459;
      4468: goto B4468;
      4477: goto B4477;
      4486: goto B4486;
    else D.Trap('invalid continuation') end;
  B4203:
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
    PC := 4247;
    D.Invoke(D.Target(3),4);
    Exit;
  B4247:
    D.Release(3);
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Pool()+127;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 4261;
    D.Invoke(D.Target(1),1);
    Exit;
  B4261:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4278); goto B4278 end else begin D.Step(4267); goto B4267 end;
  B4267:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+24;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 4278;
    D.Enter(3,D.Frame^);
    Exit;
  B4278:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 4291;
    D.Invoke(D.Target(1),18);
    Exit;
  B4291:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(1);
    PC := 4296;
    D.Invoke(D.Target(2),3);
    Exit;
  B4296:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 4303;
    D.Invoke(D.Target(1),18);
    Exit;
  B4303:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4307;
    D.Invoke(D.Target(1),30);
    Exit;
  B4307:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4324); goto B4324 end else begin D.Step(4313); goto B4313 end;
  B4313:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+34;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 4324;
    D.Enter(3,D.Frame^);
    Exit;
  B4324:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4329;
    D.Invoke(D.Target(1),3);
    Exit;
  B4329:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4346); goto B4346 end else begin D.Step(4335); goto B4335 end;
  B4335:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+32;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 4346;
    D.Enter(3,D.Frame^);
    Exit;
  B4346:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(4359); goto B4359 end;
  B4359:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(4361); goto B4361 end;
  B4361:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4381); goto B4381 end else begin D.Step(4366); goto B4366 end;
  B4366:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 30);
    if v5=0 then begin D.Step(4381); goto B4381 end else begin D.Step(4376); goto B4376 end;
  B4376:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4361); goto B4361 end;
  B4381:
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
    PC := 4396;
    D.Invoke(D.Target(2),3);
    Exit;
  B4396:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4404;
    D.Invoke(D.Target(9),2);
    Exit;
  B4404:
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
    if v9=0 then begin D.Step(4459); goto B4459 end else begin D.Step(4420); goto B4420 end;
  B4420:
    PC := 4421;
    D.Enter(2,D.Frame^);
    Exit;
  B4421:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4439); goto B4439 end else begin D.Step(4423); goto B4423 end;
  B4423:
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
    PC := 4437;
    D.Invoke(D.Target(4),12);
    Exit;
  B4437:
    D.Release(2);
    begin D.Step(4439); goto B4439 end;
  B4439:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3 <> 36);
    if v4=0 then begin D.Step(4455); goto B4455 end else begin D.Step(4449); goto B4449 end;
  B4449:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4453;
    D.Enter(28,D.Frame^);
    Exit;
  B4453:
    begin D.Step(4459); goto B4459 end;
  B4455:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4459;
    D.Enter(32,D.Frame^);
    Exit;
  B4459:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4359); goto B4359 end else begin D.Step(4468); goto B4468 end;
  B4468:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 4477;
    D.Invoke(D.Target(2),3);
    Exit;
  B4477:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 4486;
    D.Invoke(D.Target(2),3);
    Exit;
  B4486:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B4487, B4525, B4534, B4537, B4540, B4545, B4555, B4557, B4560, B4579, B4583, B4594, B4595, B4597, B4621, B4623, B4640, B4649, B4651, B4654, B4662, B4667, B4672, B4680, B4685, B4696, B4701, B4706, B4711;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4487: goto B4487;
      4525: goto B4525;
      4534: goto B4534;
      4537: goto B4537;
      4540: goto B4540;
      4545: goto B4545;
      4555: goto B4555;
      4557: goto B4557;
      4560: goto B4560;
      4579: goto B4579;
      4583: goto B4583;
      4594: goto B4594;
      4595: goto B4595;
      4597: goto B4597;
      4621: goto B4621;
      4623: goto B4623;
      4640: goto B4640;
      4649: goto B4649;
      4651: goto B4651;
      4654: goto B4654;
      4662: goto B4662;
      4667: goto B4667;
      4672: goto B4672;
      4680: goto B4680;
      4685: goto B4685;
      4696: goto B4696;
      4701: goto B4701;
      4706: goto B4706;
      4711: goto B4711;
    else D.Trap('invalid continuation') end;
  B4487:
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
    PC := 4525;
    D.Invoke(D.Target(3),4);
    Exit;
  B4525:
    D.Release(4);
    D.ResultWord(45);
    D.ResultWord(109);
    PC := 4534;
    D.Invoke(D.Target(7),3);
    Exit;
  B4534:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4540); goto B4540 end else begin D.Step(4537); goto B4537 end;
  B4537:
    D.ResultWord(0);
    PC := 4540;
    D.Enter(30,D.Frame^);
    Exit;
  B4540:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+134)];
    if v2=0 then begin D.Step(4555); goto B4555 end else begin D.Step(4545); goto B4545 end;
  B4545:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+134)];
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(Int64(v3)+144)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(4557); goto B4557 end;
  B4555:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(4557); goto B4557 end;
  B4557:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4560;
    D.Enter(22,D.Frame^);
    Exit;
  B4560:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+134)] := 0;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v2)+131)] := 0;
    v3 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v3)+135)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=0 then begin D.Step(4649); goto B4649 end else begin D.Step(4579); goto B4579 end;
  B4579:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4583;
    D.Enter(33,D.Frame^);
    Exit;
  B4583:
    D.Words[D.Check(D.Frame^+9)] := 1;
    v1 := D.ExternalWord(D.Target(7),3);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(4649); goto B4649 end else begin D.Step(4594); goto B4594 end;
  B4594:
    PC := 4595;
    D.Enter(2,D.Frame^);
    Exit;
  B4595:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4623); goto B4623 end else begin D.Step(4597); goto B4597 end;
  B4597:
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
    PC := 4621;
    D.Invoke(D.Target(4),12);
    Exit;
  B4621:
    D.Release(1);
    begin D.Step(4623); goto B4623 end;
  B4623:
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
    PC := 4640;
    D.Enter(27,D.Frame^);
    Exit;
  B4640:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4594); goto B4594 end else begin D.Step(4649); goto B4649 end;
  B4649:
    PC := 4651;
    D.Enter(29,D.Frame^);
    Exit;
  B4651:
    D.ResultWord(0);
    PC := 4654;
    D.Enter(17,D.Frame^);
    Exit;
  B4654:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(640);
    PC := 4662;
    D.Invoke(D.Target(1),31);
    Exit;
  B4662:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 4667;
    D.Enter(4,D.Frame^);
    Exit;
  B4667:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+144)];
    D.ResultWord(v2);
    PC := 4672;
    D.Enter(17,D.Frame^);
    Exit;
  B4672:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(48);
    PC := 4680;
    D.Invoke(D.Target(1),31);
    Exit;
  B4680:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 4685;
    D.Enter(4,D.Frame^);
    Exit;
  B4685:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(Int64(v2)+144)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := D.Check(Int64(v4)+48);
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4696;
    D.Invoke(D.Target(1),19);
    Exit;
  B4696:
    v1 := D.Pool()+139;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 4701;
    D.Enter(4,D.Frame^);
    Exit;
  B4701:
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 4706;
    D.Invoke(D.Target(1),3);
    Exit;
  B4706:
    v1 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 4711;
    D.Enter(4,D.Frame^);
    Exit;
  B4711:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B4712, B4737, B4766, B4791, B4820, B4838;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4712: goto B4712;
      4737: goto B4737;
      4766: goto B4766;
      4791: goto B4791;
      4820: goto B4820;
      4838: goto B4838;
    else D.Trap('invalid continuation') end;
  B4712:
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
    PC := 4737;
    D.Invoke(D.Target(13),9);
    Exit;
  B4737:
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
    PC := 4766;
    D.Invoke(D.Target(4),12);
    Exit;
  B4766:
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
    PC := 4791;
    D.Invoke(D.Target(13),9);
    Exit;
  B4791:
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
    PC := 4820;
    D.Invoke(D.Target(4),12);
    Exit;
  B4820:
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
    PC := 4838;
    D.Invoke(D.Target(4),12);
    Exit;
  B4838:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B4841, B4868, B4916, B4930;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4841: goto B4841;
      4868: goto B4868;
      4916: goto B4916;
      4930: goto B4930;
    else D.Trap('invalid continuation') end;
  B4841:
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
    PC := 4868;
    D.Invoke(D.Target(13),9);
    Exit;
  B4868:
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
    PC := 4916;
    D.Invoke(D.Target(3),4);
    Exit;
  B4916:
    D.Release(8);
    v1 := D.Pool()+170;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4930;
    D.Invoke(D.Target(4),12);
    Exit;
  B4930:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B4933, B4988, B5002, B5007, B5015, B5020, B5032, B5042, B5045, B5053, B5056, B5061, B5068, B5075, B5081, B5088, B5093, B5096, B5103, B5108, B5110, B5112, B5122, B5136, B5168, B5171, B5176, B5184, B5192, B5206, B5218, B5223, B5236, B5250, B5264, B5269, B5283, B5326, B5332, B5341, B5350, B5364, B5374, B5382, B5385, B5390, B5397, B5402, B5409, B5414, B5421, B5423, B5430, B5432, B5442;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4933: goto B4933;
      4988: goto B4988;
      5002: goto B5002;
      5007: goto B5007;
      5015: goto B5015;
      5020: goto B5020;
      5032: goto B5032;
      5042: goto B5042;
      5045: goto B5045;
      5053: goto B5053;
      5056: goto B5056;
      5061: goto B5061;
      5068: goto B5068;
      5075: goto B5075;
      5081: goto B5081;
      5088: goto B5088;
      5093: goto B5093;
      5096: goto B5096;
      5103: goto B5103;
      5108: goto B5108;
      5110: goto B5110;
      5112: goto B5112;
      5122: goto B5122;
      5136: goto B5136;
      5168: goto B5168;
      5171: goto B5171;
      5176: goto B5176;
      5184: goto B5184;
      5192: goto B5192;
      5206: goto B5206;
      5218: goto B5218;
      5223: goto B5223;
      5236: goto B5236;
      5250: goto B5250;
      5264: goto B5264;
      5269: goto B5269;
      5283: goto B5283;
      5326: goto B5326;
      5332: goto B5332;
      5341: goto B5341;
      5350: goto B5350;
      5364: goto B5364;
      5374: goto B5374;
      5382: goto B5382;
      5385: goto B5385;
      5390: goto B5390;
      5397: goto B5397;
      5402: goto B5402;
      5409: goto B5409;
      5414: goto B5414;
      5421: goto B5421;
      5423: goto B5423;
      5430: goto B5430;
      5432: goto B5432;
      5442: goto B5442;
    else D.Trap('invalid continuation') end;
  B4933:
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
    PC := 4988;
    D.Invoke(D.Target(3),4);
    Exit;
  B4988:
    D.Release(4);
    v1 := D.Global(9);
    v2 := D.Words[D.Global(11)];
    v3 := D.Pool()+175;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 5002;
    D.Invoke(D.Target(1),1);
    Exit;
  B5002:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5007;
    D.Enter(4,D.Frame^);
    Exit;
  B5007:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 5015;
    D.Invoke(D.Target(1),28);
    Exit;
  B5015:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 5020;
    D.Enter(4,D.Frame^);
    Exit;
  B5020:
    v1 := D.Pool()+176;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(11)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5032;
    D.Invoke(D.Target(4),12);
    Exit;
  B5032:
    D.Release(1);
    D.Words[D.Check(D.Frame^+9)] := 140;
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(140);
    D.ResultWord(v1);
    PC := 5042;
    D.Enter(18,D.Frame^);
    Exit;
  B5042:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 5045;
    D.Enter(37,D.Frame^);
    Exit;
  B5045:
    D.Words[D.Check(D.Frame^+9)] := 132;
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(132);
    D.ResultWord(v1);
    PC := 5053;
    D.Enter(18,D.Frame^);
    Exit;
  B5053:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5112); goto B5112 end else begin D.Step(5056); goto B5056 end;
  B5056:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5061;
    D.Enter(18,D.Frame^);
    Exit;
  B5061:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5068;
    D.Enter(18,D.Frame^);
    Exit;
  B5068:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5075;
    D.Enter(18,D.Frame^);
    Exit;
  B5075:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) - (16));
    D.ResultWord(v2);
    PC := 5081;
    D.Enter(17,D.Frame^);
    Exit;
  B5081:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 5088;
    D.Invoke(D.Target(1),30);
    Exit;
  B5088:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5093;
    D.Enter(4,D.Frame^);
    Exit;
  B5093:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 5096;
    D.Enter(17,D.Frame^);
    Exit;
  B5096:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(32);
    PC := 5103;
    D.Invoke(D.Target(1),30);
    Exit;
  B5103:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5108;
    D.Enter(4,D.Frame^);
    Exit;
  B5108:
    PC := 5110;
    D.Enter(36,D.Frame^);
    Exit;
  B5110:
    begin D.Step(5053); goto B5053 end;
  B5112:
    v1 := D.Pool()+178;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5122;
    D.Invoke(D.Target(4),12);
    Exit;
  B5122:
    v1 := D.Pool()+179;
    v2 := D.Reserve(0);
    v3 := D.Pool()+181;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5136;
    D.Invoke(D.Target(4),12);
    Exit;
  B5136:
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
    PC := 5168;
    D.Enter(18,D.Frame^);
    Exit;
  B5168:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5332); goto B5332 end else begin D.Step(5171); goto B5171 end;
  B5171:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5176;
    D.Enter(18,D.Frame^);
    Exit;
  B5176:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+12);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5184;
    D.Enter(18,D.Frame^);
    Exit;
  B5184:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5192;
    D.Enter(18,D.Frame^);
    Exit;
  B5192:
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
    PC := 5206;
    D.Invoke(D.Target(2),3);
    Exit;
  B5206:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 5218;
    D.Invoke(D.Target(1),30);
    Exit;
  B5218:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5223;
    D.Enter(4,D.Frame^);
    Exit;
  B5223:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := SarLongInt(v3,2 and 31);
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Check(D.Frame^+10);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5236;
    D.Enter(18,D.Frame^);
    Exit;
  B5236:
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
    PC := 5250;
    D.Invoke(D.Target(2),3);
    Exit;
  B5250:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 5264;
    D.Invoke(D.Target(1),30);
    Exit;
  B5264:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5269;
    D.Enter(4,D.Frame^);
    Exit;
  B5269:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := SarLongInt(v3,2 and 31);
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Check(D.Frame^+10);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5283;
    D.Enter(18,D.Frame^);
    Exit;
  B5283:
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
    PC := 5326;
    D.Invoke(D.Target(4),12);
    Exit;
  B5326:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(5168); goto B5168 end;
  B5332:
    v1 := D.Check(D.Frame^+16);
    v2 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 5341;
    D.Invoke(D.Target(2),3);
    Exit;
  B5341:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 5350;
    D.Invoke(D.Target(2),3);
    Exit;
  B5350:
    v1 := D.Pool()+193;
    v2 := D.Reserve(0);
    v3 := D.Pool()+195;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5364;
    D.Invoke(D.Target(4),12);
    Exit;
  B5364:
    D.Release(1);
    D.Words[D.Check(D.Frame^+9)] := 135;
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(135);
    D.ResultWord(v1);
    PC := 5374;
    D.Enter(18,D.Frame^);
    Exit;
  B5374:
    D.Words[D.Check(D.Frame^+11)] := 139;
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(139);
    D.ResultWord(v1);
    PC := 5382;
    D.Enter(18,D.Frame^);
    Exit;
  B5382:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(5432); goto B5432 end else begin D.Step(5385); goto B5385 end;
  B5385:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 5390;
    D.Enter(17,D.Frame^);
    Exit;
  B5390:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 5397;
    D.Invoke(D.Target(1),30);
    Exit;
  B5397:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5402;
    D.Enter(4,D.Frame^);
    Exit;
  B5402:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(32);
    PC := 5409;
    D.Invoke(D.Target(1),30);
    Exit;
  B5409:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5414;
    D.Enter(4,D.Frame^);
    Exit;
  B5414:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5421;
    D.Enter(18,D.Frame^);
    Exit;
  B5421:
    PC := 5423;
    D.Enter(36,D.Frame^);
    Exit;
  B5423:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5430;
    D.Enter(18,D.Frame^);
    Exit;
  B5430:
    begin D.Step(5382); goto B5382 end;
  B5432:
    v1 := D.Pool()+199;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5442;
    D.Invoke(D.Target(4),12);
    Exit;
  B5442:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B5443, B5452;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5443: goto B5443;
      5452: goto B5452;
    else D.Trap('invalid continuation') end;
  B5443:
    D.Reserve(1);
    v1 := D.Global(18);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 5452;
    D.Invoke(D.Target(2),1);
    Exit;
  B5452:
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
  procedure Routine39;
  label B5478, B5483, B5489, B5503, B5505;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5478: goto B5478;
      5483: goto B5483;
      5489: goto B5489;
      5503: goto B5503;
      5505: goto B5505;
    else D.Trap('invalid continuation') end;
  B5478:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(5483); goto B5483 end;
  B5483:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(5505); goto B5505 end else begin D.Step(5489); goto B5489 end;
  B5489:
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
    PC := 5503;
    D.Invoke(D.Target(2),2);
    Exit;
  B5503:
    begin D.Step(5483); goto B5483 end;
  B5505:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B5506, B5512, B5529;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5506: goto B5506;
      5512: goto B5512;
      5529: goto B5529;
    else D.Trap('invalid continuation') end;
  B5506:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 5512;
    D.Invoke(D.Target(2),1);
    Exit;
  B5512:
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
    PC := 5529;
    D.Invoke(D.Target(9),6);
    Exit;
  B5529:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B5530, B5538, B5549;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      5530: goto B5530;
      5538: goto B5538;
      5549: goto B5549;
    else D.Trap('invalid continuation') end;
  B5530:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(5549); goto B5549 end else begin D.Step(5538); goto B5538 end;
  B5538:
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
  B5549:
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
  procedure Routine43;
  label B5570, B5577, B5583, B5588, B5591;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5570: goto B5570;
      5577: goto B5577;
      5583: goto B5583;
      5588: goto B5588;
      5591: goto B5591;
    else D.Trap('invalid continuation') end;
  B5570:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 >= 3);
    if v4=0 then begin D.Step(5591); goto B5591 end else begin D.Step(5577); goto B5577 end;
  B5577:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 5583;
    D.Enter(41,v3);
    Exit;
  B5583:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 5588;
    D.Enter(42,v3);
    Exit;
  B5588:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    begin D.Step(5591); goto B5591 end;
  B5591:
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
  procedure Routine40;
  label B5606, B5618, B5624, B5629, B5632, B5637, B5641, B5646, B5650, B5652;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5606: goto B5606;
      5618: goto B5618;
      5624: goto B5624;
      5629: goto B5629;
      5632: goto B5632;
      5637: goto B5637;
      5641: goto B5641;
      5646: goto B5646;
      5650: goto B5650;
      5652: goto B5652;
    else D.Trap('invalid continuation') end;
  B5606:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 5618;
    D.Enter(39,D.Frame^);
    Exit;
  B5618:
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 3;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(5624); goto B5624 end;
  B5624:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5637); goto B5637 end else begin D.Step(5629); goto B5629 end;
  B5629:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5632;
    D.Enter(43,D.Frame^);
    Exit;
  B5632:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5624); goto B5624 end;
  B5637:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 5641;
    D.Enter(43,D.Frame^);
    Exit;
  B5641:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 3);
    if v2=0 then begin D.Step(5652); goto B5652 end else begin D.Step(5646); goto B5646 end;
  B5646:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 5650;
    D.Enter(43,D.Frame^);
    Exit;
  B5650:
    begin D.Step(5641); goto B5641 end;
  B5652:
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
  procedure Routine44;
  label B5662, B5669, B5673, B5680, B5691, B5701, B5706, B5712, B5716;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5662: goto B5662;
      5669: goto B5669;
      5673: goto B5673;
      5680: goto B5680;
      5691: goto B5691;
      5701: goto B5701;
      5706: goto B5706;
      5712: goto B5712;
      5716: goto B5716;
    else D.Trap('invalid continuation') end;
  B5662:
    D.SaveValues();
    v1 := D.Words[D.Global(30)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5669;
    D.Invoke(D.Target(10),8);
    Exit;
  B5669:
    D.ResultWord(0);
    PC := 5673;
    D.Invoke(D.Target(10),13);
    Exit;
  B5673:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5680;
    D.Invoke(D.Target(10),5);
    Exit;
  B5680:
    v1 := D.Words[D.Global(30)];
    v2 := D.ExternalWord(D.Target(10),5);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) - (10));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 5691;
    D.Invoke(D.Target(10),8);
    Exit;
  B5691:
    v1 := D.Pool()+201;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5701;
    D.Invoke(D.Target(10),5);
    Exit;
  B5701:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 5706;
    D.Invoke(D.Target(12),1);
    Exit;
  B5706:
    v1 := D.Words[D.Global(30)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5712;
    D.Invoke(D.Target(10),8);
    Exit;
  B5712:
    D.ResultWord(0);
    PC := 5716;
    D.Invoke(D.Target(10),13);
    Exit;
  B5716:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B5717, B5746, B5797, B5803, B5818, B5824;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      5717: goto B5717;
      5746: goto B5746;
      5797: goto B5797;
      5803: goto B5803;
      5818: goto B5818;
      5824: goto B5824;
    else D.Trap('invalid continuation') end;
  B5717:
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
    PC := 5746;
    D.Invoke(D.Target(13),9);
    Exit;
  B5746:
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
    PC := 5797;
    D.Invoke(D.Target(3),4);
    Exit;
  B5797:
    D.Release(9);
    D.ResultWord(1);
    PC := 5803;
    D.Invoke(D.Target(10),28);
    Exit;
  B5803:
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
    PC := 5818;
    D.Invoke(D.Target(10),5);
    Exit;
  B5818:
    D.Release(2);
    D.ResultWord(0);
    PC := 5824;
    D.Invoke(D.Target(10),28);
    Exit;
  B5824:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B5825, B5831, B5834, B5838, B5847, B5884, B5887, B5942, B5968, B5982, B6008, B6019, B6037, B6041, B6047, B6056, B6071, B6083, B6099, B6114, B6125, B6130, B6142, B6170, B6182, B6210, B6221, B6241, B6250, B6313, B6317, B6323, B6332, B6347, B6360, B6375, B6388, B6408, B6415, B6427, B6498;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      5825: goto B5825;
      5831: goto B5831;
      5834: goto B5834;
      5838: goto B5838;
      5847: goto B5847;
      5884: goto B5884;
      5887: goto B5887;
      5942: goto B5942;
      5968: goto B5968;
      5982: goto B5982;
      6008: goto B6008;
      6019: goto B6019;
      6037: goto B6037;
      6041: goto B6041;
      6047: goto B6047;
      6056: goto B6056;
      6071: goto B6071;
      6083: goto B6083;
      6099: goto B6099;
      6114: goto B6114;
      6125: goto B6125;
      6130: goto B6130;
      6142: goto B6142;
      6170: goto B6170;
      6182: goto B6182;
      6210: goto B6210;
      6221: goto B6221;
      6241: goto B6241;
      6250: goto B6250;
      6313: goto B6313;
      6317: goto B6317;
      6323: goto B6323;
      6332: goto B6332;
      6347: goto B6347;
      6360: goto B6360;
      6375: goto B6375;
      6388: goto B6388;
      6408: goto B6408;
      6415: goto B6415;
      6427: goto B6427;
      6498: goto B6498;
    else D.Trap('invalid continuation') end;
  B5825:
    D.Reserve(4);
    D.ResultWord(0);
    PC := 5831;
    D.Invoke(D.Target(10),27);
    Exit;
  B5831:
    PC := 5834;
    D.Invoke(D.Target(10),9);
    Exit;
  B5834:
    D.ResultWord(0);
    PC := 5838;
    D.Invoke(D.Target(10),12);
    Exit;
  B5838:
    v1 := D.ExternalWord(D.Target(10),5);
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    PC := 5847;
    D.Enter(46,D.Frame^);
    Exit;
  B5847:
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
    if v14=0 then begin D.Step(5887); goto B5887 end else begin D.Step(5884); goto B5884 end;
  B5884:
    D.Trap('TRAP 72');
    Exit;
  B5887:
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
    PC := 5942;
    D.Invoke(D.Target(10),8);
    Exit;
  B5942:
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
    PC := 5968;
    D.Invoke(D.Target(10),5);
    Exit;
  B5968:
    D.Release(3);
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(6019); goto B6019 end else begin D.Step(5982); goto B5982 end;
  B5982:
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
    PC := 6008;
    D.Invoke(D.Target(10),5);
    Exit;
  B6008:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5982); goto B5982 end else begin D.Step(6019); goto B6019 end;
  B6019:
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
    PC := 6037;
    D.Invoke(D.Target(10),5);
    Exit;
  B6037:
    D.Release(1);
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(6041); goto B6041 end;
  B6041:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(29)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(6130); goto B6130 end else begin D.Step(6047); goto B6047 end;
  B6047:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(19)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6056;
    D.Invoke(D.Target(10),8);
    Exit;
  B6056:
    v1 := D.Pool()+219;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6071;
    D.Invoke(D.Target(10),5);
    Exit;
  B6071:
    D.Release(1);
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(6125); goto B6125 end else begin D.Step(6083); goto B6083 end;
  B6083:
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
    PC := 6099;
    D.Invoke(D.Target(10),8);
    Exit;
  B6099:
    v1 := D.Pool()+220;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6114;
    D.Invoke(D.Target(10),5);
    Exit;
  B6114:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6083); goto B6083 end else begin D.Step(6125); goto B6125 end;
  B6125:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6041); goto B6041 end;
  B6130:
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(29)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(19)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6142;
    D.Invoke(D.Target(10),8);
    Exit;
  B6142:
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
    PC := 6170;
    D.Invoke(D.Target(10),5);
    Exit;
  B6170:
    D.Release(3);
    D.Words[D.Check(D.Frame^+5)] := 2;
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(6221); goto B6221 end else begin D.Step(6182); goto B6182 end;
  B6182:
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
    PC := 6210;
    D.Invoke(D.Target(10),5);
    Exit;
  B6210:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6182); goto B6182 end else begin D.Step(6221); goto B6221 end;
  B6221:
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
    PC := 6241;
    D.Invoke(D.Target(10),5);
    Exit;
  B6241:
    D.Release(1);
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6250;
    D.Invoke(D.Target(10),8);
    Exit;
  B6250:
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
    PC := 6313;
    D.Invoke(D.Target(10),5);
    Exit;
  B6313:
    D.Release(9);
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(6317); goto B6317 end;
  B6317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(29)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(6415); goto B6415 end else begin D.Step(6323); goto B6323 end;
  B6323:
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(23)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6332;
    D.Invoke(D.Target(10),8);
    Exit;
  B6332:
    v1 := D.Pool()+231;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6347;
    D.Invoke(D.Target(10),5);
    Exit;
  B6347:
    D.Release(1);
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(26)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6360;
    D.Invoke(D.Target(10),8);
    Exit;
  B6360:
    v1 := D.Pool()+232;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),5);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6375;
    D.Invoke(D.Target(10),5);
    Exit;
  B6375:
    D.Release(1);
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(27)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 6388;
    D.Invoke(D.Target(10),8);
    Exit;
  B6388:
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
    PC := 6408;
    D.Invoke(D.Target(10),5);
    Exit;
  B6408:
    D.Release(2);
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6317); goto B6317 end;
  B6415:
    v1 := D.Words[D.Global(24)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(29)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(23)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6427;
    D.Invoke(D.Target(10),8);
    Exit;
  B6427:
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
    PC := 6498;
    D.Invoke(D.Target(10),5);
    Exit;
  B6498:
    D.Release(9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B6501, B6521, B6531, B6548, B6552, B6557, B6569, B6573, B6578, B6595;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      6501: goto B6501;
      6521: goto B6521;
      6531: goto B6531;
      6548: goto B6548;
      6552: goto B6552;
      6557: goto B6557;
      6569: goto B6569;
      6573: goto B6573;
      6578: goto B6578;
      6595: goto B6595;
    else D.Trap('invalid continuation') end;
  B6501:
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
    PC := 6521;
    D.Invoke(D.Target(2),3);
    Exit;
  B6521:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(32)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6548); goto B6548 end else begin D.Step(6531); goto B6531 end;
  B6531:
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
    if v7=0 then begin D.Step(6531); goto B6531 end else begin D.Step(6548); goto B6548 end;
  B6548:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Global(4)] := 2147483520;
    begin D.Step(6552); goto B6552 end;
  B6552:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6569); goto B6569 end else begin D.Step(6557); goto B6557 end;
  B6557:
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
    begin D.Step(6552); goto B6552 end;
  B6569:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(6573); goto B6573 end;
  B6573:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6595); goto B6595 end else begin D.Step(6578); goto B6578 end;
  B6578:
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
    begin D.Step(6573); goto B6573 end;
  B6595:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B6596, B6612, B6625, B6630, B6639, B6648;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6596: goto B6596;
      6612: goto B6612;
      6625: goto B6625;
      6630: goto B6630;
      6639: goto B6639;
      6648: goto B6648;
    else D.Trap('invalid continuation') end;
  B6596:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(32)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6639); goto B6639 end else begin D.Step(6612); goto B6612 end;
  B6612:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(32)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(6630); goto B6630 end else begin D.Step(6625); goto B6625 end;
  B6625:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(4)] := v3;
    begin D.Step(6630); goto B6630 end;
  B6630:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6612); goto B6612 end else begin D.Step(6639); goto B6639 end;
  B6639:
    v1 := D.Global(31);
    v2 := D.Global(32);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 6648;
    D.Invoke(D.Target(2),3);
    Exit;
  B6648:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B6649, B6663, B6667, B6679, B6685, B6702, B6707, B6711, B6712, B6718, B6732, B6740, B6750, B6751, B6757, B6760, B6766, B6779, B6783, B6813, B6821, B6839, B6843, B6849, B6853, B6863, B6865, B6875, B6877, B6881, B6884, B6888;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      6649: goto B6649;
      6663: goto B6663;
      6667: goto B6667;
      6679: goto B6679;
      6685: goto B6685;
      6702: goto B6702;
      6707: goto B6707;
      6711: goto B6711;
      6712: goto B6712;
      6718: goto B6718;
      6732: goto B6732;
      6740: goto B6740;
      6750: goto B6750;
      6751: goto B6751;
      6757: goto B6757;
      6760: goto B6760;
      6766: goto B6766;
      6779: goto B6779;
      6783: goto B6783;
      6813: goto B6813;
      6821: goto B6821;
      6839: goto B6839;
      6843: goto B6843;
      6849: goto B6849;
      6853: goto B6853;
      6863: goto B6863;
      6865: goto B6865;
      6875: goto B6875;
      6877: goto B6877;
      6881: goto B6881;
      6884: goto B6884;
      6888: goto B6888;
    else D.Trap('invalid continuation') end;
  B6649:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Pool()+252;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then begin D.Step(6667); goto B6667 end else begin D.Step(6663); goto B6663 end;
  B6663:
    D.ResultWord(1);
    PC := 6667;
    D.Invoke(D.Target(10),28);
    Exit;
  B6667:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(24)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(6751); goto B6751 end else begin D.Step(6679); goto B6679 end;
  B6679:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6685;
    D.Invoke(D.Target(10),8);
    Exit;
  B6685:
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
    PC := 6702;
    D.Invoke(D.Target(10),5);
    Exit;
  B6702:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(6712); goto B6712 end else begin D.Step(6707); goto B6707 end;
  B6707:
    D.ResultWord(0);
    PC := 6711;
    D.Invoke(D.Target(10),28);
    Exit;
  B6711:
    D.ReturnFrame();
    Exit;
  B6712:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6718;
    D.Invoke(D.Target(10),8);
    Exit;
  B6718:
    v1 := D.Pool()+242;
    v2 := D.Reserve(0);
    v3 := D.Pool()+243;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6732;
    D.Invoke(D.Target(10),5);
    Exit;
  B6732:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6740;
    D.Invoke(D.Target(10),8);
    Exit;
  B6740:
    v1 := D.Pool()+244;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6750;
    D.Invoke(D.Target(10),5);
    Exit;
  B6750:
    D.ReturnFrame();
    Exit;
  B6751:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(6877); goto B6877 end else begin D.Step(6757); goto B6757 end;
  B6757:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6760:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6766;
    D.Invoke(D.Target(10),8);
    Exit;
  B6766:
    v1 := D.Pool()+245;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6779;
    D.Invoke(D.Target(10),5);
    Exit;
  B6779:
    D.Release(1);
    begin D.Step(6881); goto B6881 end;
  B6783:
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
    PC := 6813;
    D.Invoke(D.Target(3),4);
    Exit;
  B6813:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6821;
    D.Invoke(D.Target(10),8);
    Exit;
  B6821:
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
    PC := 6839;
    D.Invoke(D.Target(10),5);
    Exit;
  B6839:
    D.Release(3);
    begin D.Step(6881); goto B6881 end;
  B6843:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6849;
    D.Invoke(D.Target(10),8);
    Exit;
  B6849:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(6865); goto B6865 end else begin D.Step(6853); goto B6853 end;
  B6853:
    v1 := D.Pool()+250;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6863;
    D.Invoke(D.Target(10),5);
    Exit;
  B6863:
    begin D.Step(6881); goto B6881 end;
  B6865:
    v1 := D.Pool()+251;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6875;
    D.Invoke(D.Target(10),5);
    Exit;
  B6875:
    begin D.Step(6881); goto B6881 end;
  B6877:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B6881:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(6888); goto B6888 end else begin D.Step(6884); goto B6884 end;
  B6884:
    D.ResultWord(0);
    PC := 6888;
    D.Invoke(D.Target(10),28);
    Exit;
  B6888:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B6889, B6903, B6916, B6928, B6930, B6942, B6954, B6966, B6975;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      6889: goto B6889;
      6903: goto B6903;
      6916: goto B6916;
      6928: goto B6928;
      6930: goto B6930;
      6942: goto B6942;
      6954: goto B6954;
      6966: goto B6966;
      6975: goto B6975;
    else D.Trap('invalid continuation') end;
  B6889:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(32)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6975); goto B6975 end else begin D.Step(6903); goto B6903 end;
  B6903:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(32)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(6930); goto B6930 end else begin D.Step(6916); goto B6916 end;
  B6916:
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
    PC := 6928;
    D.Enter(49,D.Frame^);
    Exit;
  B6928:
    begin D.Step(6966); goto B6966 end;
  B6930:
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
    PC := 6942;
    D.Enter(49,D.Frame^);
    Exit;
  B6942:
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
    PC := 6954;
    D.Enter(49,D.Frame^);
    Exit;
  B6954:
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
    PC := 6966;
    D.Enter(49,D.Frame^);
    Exit;
  B6966:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6903); goto B6903 end else begin D.Step(6975); goto B6975 end;
  B6975:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B6976, B6997, B7002, B7008, B7012, B7015, B7019, B7039, B7044, B7048, B7054, B7058, B7059, B7079, B7081;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      6976: goto B6976;
      6997: goto B6997;
      7002: goto B7002;
      7008: goto B7008;
      7012: goto B7012;
      7015: goto B7015;
      7019: goto B7019;
      7039: goto B7039;
      7044: goto B7044;
      7048: goto B7048;
      7054: goto B7054;
      7058: goto B7058;
      7059: goto B7059;
      7079: goto B7079;
      7081: goto B7081;
    else D.Trap('invalid continuation') end;
  B6976:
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
    PC := 6997;
    D.Invoke(D.Target(10),8);
    Exit;
  B6997:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7059); goto B7059 end else begin D.Step(7002); goto B7002 end;
  B7002:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7012); goto B7012 end else begin D.Step(7008); goto B7008 end;
  B7008:
    D.ResultWord(1);
    PC := 7012;
    D.Invoke(D.Target(10),29);
    Exit;
  B7012:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(7019); goto B7019 end else begin D.Step(7015); goto B7015 end;
  B7015:
    D.ResultWord(1);
    PC := 7019;
    D.Invoke(D.Target(10),28);
    Exit;
  B7019:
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
    PC := 7039;
    D.Invoke(D.Target(10),5);
    Exit;
  B7039:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(7048); goto B7048 end else begin D.Step(7044); goto B7044 end;
  B7044:
    D.ResultWord(0);
    PC := 7048;
    D.Invoke(D.Target(10),28);
    Exit;
  B7048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7081); goto B7081 end else begin D.Step(7054); goto B7054 end;
  B7054:
    D.ResultWord(0);
    PC := 7058;
    D.Invoke(D.Target(10),29);
    Exit;
  B7058:
    D.ReturnFrame();
    Exit;
  B7059:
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
    PC := 7079;
    D.Invoke(D.Target(10),5);
    Exit;
  B7079:
    D.Release(3);
    begin D.Step(7081); goto B7081 end;
  B7081:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B7082, B7091, B7097, B7102, B7106, B7118, B7127, B7132, B7136, B7142, B7151, B7156;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7082: goto B7082;
      7091: goto B7091;
      7097: goto B7097;
      7102: goto B7102;
      7106: goto B7106;
      7118: goto B7118;
      7127: goto B7127;
      7132: goto B7132;
      7136: goto B7136;
      7142: goto B7142;
      7151: goto B7151;
      7156: goto B7156;
    else D.Trap('invalid continuation') end;
  B7082:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(7091); goto B7091 end;
  B7091:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(29)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(7156); goto B7156 end else begin D.Step(7097); goto B7097 end;
  B7097:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7132); goto B7132 end else begin D.Step(7102); goto B7102 end;
  B7102:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(7106); goto B7106 end;
  B7106:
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
    PC := 7118;
    D.Enter(51,D.Frame^);
    Exit;
  B7118:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7106); goto B7106 end else begin D.Step(7127); goto B7127 end;
  B7127:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(7151); goto B7151 end;
  B7132:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(7136); goto B7136 end;
  B7136:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    PC := 7142;
    D.Enter(51,D.Frame^);
    Exit;
  B7142:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7136); goto B7136 end else begin D.Step(7151); goto B7151 end;
  B7151:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7091); goto B7091 end;
  B7156:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B7157, B7164, B7175, B7180, B7189;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7157: goto B7157;
      7164: goto B7164;
      7175: goto B7175;
      7180: goto B7180;
      7189: goto B7189;
    else D.Trap('invalid continuation') end;
  B7157:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(7189); goto B7189 end else begin D.Step(7164); goto B7164 end;
  B7164:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v1)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(7180); goto B7180 end else begin D.Step(7175); goto B7175 end;
  B7175:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    Dec(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  B7180:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v1)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.ResultWord(v6);
    PC := 7189;
    D.Enter(52,D.Frame^);
    Exit;
  B7189:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B7190, B7194, B7199, B7206, B7220, B7226, B7227, B7241, B7248, B7251, B7255;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7190: goto B7190;
      7194: goto B7194;
      7199: goto B7199;
      7206: goto B7206;
      7220: goto B7220;
      7226: goto B7226;
      7227: goto B7227;
      7241: goto B7241;
      7248: goto B7248;
      7251: goto B7251;
      7255: goto B7255;
    else D.Trap('invalid continuation') end;
  B7190:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 8;
    begin D.Step(7194); goto B7194 end;
  B7194:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7220); goto B7220 end else begin D.Step(7199); goto B7199 end;
  B7199:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(7220); goto B7220 end else begin D.Step(7206); goto B7206 end;
  B7206:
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
    begin D.Step(7194); goto B7194 end;
  B7220:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7227); goto B7227 end else begin D.Step(7226); goto B7226 end;
  B7226:
    D.ReturnFrame();
    Exit;
  B7227:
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
    if v9=0 then begin D.Step(7227); goto B7227 end else begin D.Step(7241); goto B7241 end;
  B7241:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(7251); goto B7251 end else begin D.Step(7248); goto B7248 end;
  B7248:
    D.Trap('TRAP 72');
    Exit;
  B7251:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 7255;
    D.Enter(52,D.Frame^);
    Exit;
  B7255:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B7256, B7263, B7271, B7283, B7294;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      7256: goto B7256;
      7263: goto B7263;
      7271: goto B7271;
      7283: goto B7283;
      7294: goto B7294;
    else D.Trap('invalid continuation') end;
  B7256:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(7271); goto B7271 end else begin D.Step(7263); goto B7263 end;
  B7263:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+6)] := 0;
    D.ReturnFrame();
    Exit;
  B7271:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v1)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(7271); goto B7271 end else begin D.Step(7283); goto B7283 end;
  B7283:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+6)] := 0;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.ResultWord(v6);
    PC := 7294;
    D.Enter(52,D.Frame^);
    Exit;
  B7294:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B7295, B7302, B7316, B7321, B7330;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7295: goto B7295;
      7302: goto B7302;
      7316: goto B7316;
      7321: goto B7321;
      7330: goto B7330;
    else D.Trap('invalid continuation') end;
  B7295:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(7330); goto B7330 end else begin D.Step(7302); goto B7302 end;
  B7302:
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
    if v9=0 then begin D.Step(7321); goto B7321 end else begin D.Step(7316); goto B7316 end;
  B7316:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  B7321:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.ResultWord(v6);
    PC := 7330;
    D.Enter(52,D.Frame^);
    Exit;
  B7330:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B7331, B7335, B7342, B7347, B7361, B7368, B7369, B7384, B7387, B7394, B7398;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7331: goto B7331;
      7335: goto B7335;
      7342: goto B7342;
      7347: goto B7347;
      7361: goto B7361;
      7368: goto B7368;
      7369: goto B7369;
      7384: goto B7384;
      7387: goto B7387;
      7394: goto B7394;
      7398: goto B7398;
    else D.Trap('invalid continuation') end;
  B7331:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 8;
    begin D.Step(7335); goto B7335 end;
  B7335:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(7361); goto B7361 end else begin D.Step(7342); goto B7342 end;
  B7342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7361); goto B7361 end else begin D.Step(7347); goto B7347 end;
  B7347:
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
    begin D.Step(7335); goto B7335 end;
  B7361:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(7369); goto B7369 end else begin D.Step(7368); goto B7368 end;
  B7368:
    D.ReturnFrame();
    Exit;
  B7369:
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
    if v9=0 then begin D.Step(7387); goto B7387 end else begin D.Step(7384); goto B7384 end;
  B7384:
    D.Trap('TRAP 72');
    Exit;
  B7387:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(7369); goto B7369 end else begin D.Step(7394); goto B7394 end;
  B7394:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 7398;
    D.Enter(52,D.Frame^);
    Exit;
  B7398:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B7399, B7406, B7407, B7423, B7437, B7448, B7455, B7456, B7462, B7465, B7481, B7485;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      7399: goto B7399;
      7406: goto B7406;
      7407: goto B7407;
      7423: goto B7423;
      7437: goto B7437;
      7448: goto B7448;
      7455: goto B7455;
      7456: goto B7456;
      7462: goto B7462;
      7465: goto B7465;
      7481: goto B7481;
      7485: goto B7485;
    else D.Trap('invalid continuation') end;
  B7399:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(7407); goto B7407 end else begin D.Step(7406); goto B7406 end;
  B7406:
    D.ReturnFrame();
    Exit;
  B7407:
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
    if v10=0 then begin D.Step(7407); goto B7407 end else begin D.Step(7423); goto B7423 end;
  B7423:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if (v5<0) or (v5>2) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := D.Words[D.Global(18)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(7448); goto B7448 end else begin D.Step(7437); goto B7437 end;
  B7437:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(21)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(1,v4,kdMod);
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(Int64(v1)+7)] := v6;
    begin D.Step(7423); goto B7423 end;
  B7448:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(29)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(7456); goto B7456 end else begin D.Step(7455); goto B7455 end;
  B7455:
    D.ReturnFrame();
    Exit;
  B7456:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(7465); goto B7465 end else begin D.Step(7462); goto B7462 end;
  B7462:
    D.Trap('TRAP 72');
    Exit;
  B7465:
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
    if v10=0 then begin D.Step(7456); goto B7456 end else begin D.Step(7481); goto B7481 end;
  B7481:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 7485;
    D.Enter(52,D.Frame^);
    Exit;
  B7485:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B7486, B7501, B7518;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7486: goto B7486;
      7501: goto B7501;
      7518: goto B7518;
    else D.Trap('invalid continuation') end;
  B7486:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(10),5);
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(30)];
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 7501;
    D.Invoke(D.Target(10),8);
    Exit;
  B7501:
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
    PC := 7518;
    D.Invoke(D.Target(10),5);
    Exit;
  B7518:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B7521, B7528, B7532, B7539, B7550, B7560, B7565, B7568;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7521: goto B7521;
      7528: goto B7528;
      7532: goto B7532;
      7539: goto B7539;
      7550: goto B7550;
      7560: goto B7560;
      7565: goto B7565;
      7568: goto B7568;
    else D.Trap('invalid continuation') end;
  B7521:
    D.SaveValues();
    v1 := D.Words[D.Global(30)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7528;
    D.Invoke(D.Target(10),8);
    Exit;
  B7528:
    D.ResultWord(0);
    PC := 7532;
    D.Invoke(D.Target(10),13);
    Exit;
  B7532:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7539;
    D.Invoke(D.Target(10),5);
    Exit;
  B7539:
    v1 := D.Words[D.Global(30)];
    v2 := D.ExternalWord(D.Target(10),5);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) - (10));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 7550;
    D.Invoke(D.Target(10),8);
    Exit;
  B7550:
    v1 := D.Pool()+300;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 7560;
    D.Invoke(D.Target(10),5);
    Exit;
  B7560:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 7565;
    D.Invoke(D.Target(12),1);
    Exit;
  B7565:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7568;
    D.Enter(60,v1);
    Exit;
  B7568:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B7569, B7580, B7584, B7597, B7603, B7641, B7647, B7650, B7658, B7664;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      7569: goto B7569;
      7580: goto B7580;
      7584: goto B7584;
      7597: goto B7597;
      7603: goto B7603;
      7641: goto B7641;
      7647: goto B7647;
      7650: goto B7650;
      7658: goto B7658;
      7664: goto B7664;
    else D.Trap('invalid continuation') end;
  B7569:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(Int64(v2)+5)] := 4;
    v3 := D.Words[D.Global(30)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 7580;
    D.Invoke(D.Target(10),8);
    Exit;
  B7580:
    D.ResultWord(0);
    PC := 7584;
    D.Invoke(D.Target(10),13);
    Exit;
  B7584:
    v1 := D.Pool()+303;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7597;
    D.Invoke(D.Target(10),5);
    Exit;
  B7597:
    D.Release(1);
    D.ResultWord(1);
    PC := 7603;
    D.Invoke(D.Target(10),27);
    Exit;
  B7603:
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
    PC := 7641;
    D.Invoke(D.Target(15),2);
    Exit;
  B7641:
    D.Release(6);
    D.ResultWord(0);
    PC := 7647;
    D.Invoke(D.Target(10),27);
    Exit;
  B7647:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7650;
    D.Enter(60,v1);
    Exit;
  B7650:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 27);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7664); goto B7664 end end else begin D.Step(7658); goto B7658 end;
  B7658:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+305;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(7664); goto B7664 end;
  B7664:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B7665, B7680, B7707;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      7665: goto B7665;
      7680: goto B7680;
      7707: goto B7707;
    else D.Trap('invalid continuation') end;
  B7665:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 7680;
    D.Invoke(D.Target(9),6);
    Exit;
  B7680:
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
    PC := 7707;
    D.Enter(62,v12);
    Exit;
  B7707:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B7710, B7766;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      7710: goto B7710;
      7766: goto B7766;
    else D.Trap('invalid continuation') end;
  B7710:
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
    PC := 7766;
    D.Enter(63,v28);
    Exit;
  B7766:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B7769, B7784, B7790, B7794, B7795, B7800, B7802, B7827, B7843, B7851, B7881, B7895, B7899, B7904;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7769: goto B7769;
      7784: goto B7784;
      7790: goto B7790;
      7794: goto B7794;
      7795: goto B7795;
      7800: goto B7800;
      7802: goto B7802;
      7827: goto B7827;
      7843: goto B7843;
      7851: goto B7851;
      7881: goto B7881;
      7895: goto B7895;
      7899: goto B7899;
      7904: goto B7904;
    else D.Trap('invalid continuation') end;
  B7769:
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
    PC := 7784;
    D.Enter(7,D.Frame^);
    Exit;
  B7784:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7795); goto B7795 end else begin D.Step(7790); goto B7790 end;
  B7790:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7794;
    D.Enter(7,D.Frame^);
    Exit;
  B7794:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(7795); goto B7795 end;
  B7795:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7802); goto B7802 end else begin D.Step(7800); goto B7800 end;
  B7800:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7802:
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
    PC := 7827;
    D.Invoke(D.Target(3),4);
    Exit;
  B7827:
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
    PC := 7843;
    D.Invoke(D.Target(1),63);
    Exit;
  B7843:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7899); goto B7899 end else begin D.Step(7851); goto B7851 end;
  B7851:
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
    PC := 7881;
    D.Invoke(D.Target(16),6);
    Exit;
  B7881:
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
    PC := 7895;
    D.Enter(61,v4);
    Exit;
  B7895:
    D.Release(1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7899:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 7904;
    D.Invoke(D.Target(1),3);
    Exit;
  B7904:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B7906, B7919, B7921, B7923, B7929, B7931, B7936, B7938;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7906: goto B7906;
      7919: goto B7919;
      7921: goto B7921;
      7923: goto B7923;
      7929: goto B7929;
      7931: goto B7931;
      7936: goto B7936;
      7938: goto B7938;
    else D.Trap('invalid continuation') end;
  B7906:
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
    PC := 7919;
    D.Enter(64,v4);
    Exit;
  B7919:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7923); goto B7923 end else begin D.Step(7921); goto B7921 end;
  B7921:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7923:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 7929;
    D.Enter(65,v2);
    Exit;
  B7929:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7938); goto B7938 end else begin D.Step(7931); goto B7931 end;
  B7931:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 7936;
    D.Enter(27,D.Frame^);
    Exit;
  B7936:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7938:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B7940, B7951, B7956, B7961, B7968, B7973, B7976, B7981, B7985;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7940: goto B7940;
      7951: goto B7951;
      7956: goto B7956;
      7961: goto B7961;
      7968: goto B7968;
      7973: goto B7973;
      7976: goto B7976;
      7981: goto B7981;
      7985: goto B7985;
    else D.Trap('invalid continuation') end;
  B7940:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(7951); goto B7951 end;
  B7951:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(7968); goto B7968 end else begin D.Step(7956); goto B7956 end;
  B7956:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(7968); goto B7968 end else begin D.Step(7961); goto B7961 end;
  B7961:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(7951); goto B7951 end;
  B7968:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7976); goto B7976 end else begin D.Step(7973); goto B7973 end;
  B7973:
    D.Trap('TRAP 72');
    Exit;
  B7976:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(7985); goto B7985 end else begin D.Step(7981); goto B7981 end;
  B7981:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(3)] := v2;
    D.ReturnFrame();
    Exit;
  B7985:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B7990, B8004, B8005, B8012, B8025, B8030, B8034, B8039, B8045, B8052, B8056, B8063, B8072;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7990: goto B7990;
      8004: goto B8004;
      8005: goto B8005;
      8012: goto B8012;
      8025: goto B8025;
      8030: goto B8030;
      8034: goto B8034;
      8039: goto B8039;
      8045: goto B8045;
      8052: goto B8052;
      8056: goto B8056;
      8063: goto B8063;
      8072: goto B8072;
    else D.Trap('invalid continuation') end;
  B7990:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(8005); goto B8005 end else begin D.Step(8004); goto B8004 end;
  B8004:
    D.ReturnFrame();
    Exit;
  B8005:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8012;
    D.Enter(5,D.Frame^);
    Exit;
  B8012:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := Ord(v4 >= 1);
    if v5=0 then begin D.Step(8072); goto B8072 end else begin D.Step(8025); goto B8025 end;
  B8025:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 8030;
    D.Enter(7,D.Frame^);
    Exit;
  B8030:
    v1 := D.Argument();
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(8056); goto B8056 end else begin D.Step(8034); goto B8034 end;
  B8034:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 8039;
    D.Enter(7,D.Frame^);
    Exit;
  B8039:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8056); goto B8056 end else begin D.Step(8045); goto B8045 end;
  B8045:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(8056); goto B8056 end else begin D.Step(8052); goto B8052 end;
  B8052:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+16);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(8056); goto B8056 end;
  B8056:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8063;
    D.Enter(6,D.Frame^);
    Exit;
  B8063:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8025); goto B8025 end else begin D.Step(8072); goto B8072 end;
  B8072:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B8073, B8087, B8088, B8095, B8108, B8113, B8117, B8122, B8128, B8135, B8145, B8150, B8154, B8162, B8169, B8176, B8185;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8073: goto B8073;
      8087: goto B8087;
      8088: goto B8088;
      8095: goto B8095;
      8108: goto B8108;
      8113: goto B8113;
      8117: goto B8117;
      8122: goto B8122;
      8128: goto B8128;
      8135: goto B8135;
      8145: goto B8145;
      8150: goto B8150;
      8154: goto B8154;
      8162: goto B8162;
      8169: goto B8169;
      8176: goto B8176;
      8185: goto B8185;
    else D.Trap('invalid continuation') end;
  B8073:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(8088); goto B8088 end else begin D.Step(8087); goto B8087 end;
  B8087:
    D.ReturnFrame();
    Exit;
  B8088:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8095;
    D.Enter(5,D.Frame^);
    Exit;
  B8095:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := Ord(v4 >= 1);
    if v5=0 then begin D.Step(8185); goto B8185 end else begin D.Step(8108); goto B8108 end;
  B8108:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 8113;
    D.Enter(7,D.Frame^);
    Exit;
  B8113:
    v1 := D.Argument();
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(8169); goto B8169 end else begin D.Step(8117); goto B8117 end;
  B8117:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 8122;
    D.Enter(7,D.Frame^);
    Exit;
  B8122:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8169); goto B8169 end else begin D.Step(8128); goto B8128 end;
  B8128:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(8169); goto B8169 end else begin D.Step(8135); goto B8135 end;
  B8135:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+16);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(8169); goto B8169 end else begin D.Step(8145); goto B8145 end;
  B8145:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    PC := 8150;
    D.Enter(67,v3);
    Exit;
  B8150:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8154;
    D.Enter(70,v2);
    Exit;
  B8154:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 8162;
    D.Invoke(D.Target(2),2);
    Exit;
  B8162:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 8169;
    D.Invoke(D.Target(2),2);
    Exit;
  B8169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8176;
    D.Enter(6,D.Frame^);
    Exit;
  B8176:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(8108); goto B8108 end else begin D.Step(8185); goto B8185 end;
  B8185:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B8186, B8195, B8210, B8214, B8218, B8221, B8224, B8226, B8230, B8238, B8245;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8186: goto B8186;
      8195: goto B8195;
      8210: goto B8210;
      8214: goto B8214;
      8218: goto B8218;
      8221: goto B8221;
      8224: goto B8224;
      8226: goto B8226;
      8230: goto B8230;
      8238: goto B8238;
      8245: goto B8245;
    else D.Trap('invalid continuation') end;
  B8186:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    if v4=0 then begin D.Step(8214); goto B8214 end else begin D.Step(8195); goto B8195 end;
  B8195:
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
    PC := 8210;
    D.Enter(61,v5);
    Exit;
  B8210:
    D.Release(1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8218;
    D.Enter(67,v2);
    Exit;
  B8218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(8226); goto B8226 end else begin D.Step(8221); goto B8221 end;
  B8221:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8224;
    D.Enter(70,D.Frame^);
    Exit;
  B8224:
    begin D.Step(8230); goto B8230 end;
  B8226:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8230;
    D.Enter(68,v2);
    Exit;
  B8230:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (13));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 8238;
    D.Invoke(D.Target(2),2);
    Exit;
  B8238:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 8245;
    D.Invoke(D.Target(2),2);
    Exit;
  B8245:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B8247, B8255, B8269, B8273, B8275, B8281, B8286, B8288, B8293, B8297, B8300, B8314;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8247: goto B8247;
      8255: goto B8255;
      8269: goto B8269;
      8273: goto B8273;
      8275: goto B8275;
      8281: goto B8281;
      8286: goto B8286;
      8288: goto B8288;
      8293: goto B8293;
      8297: goto B8297;
      8300: goto B8300;
      8314: goto B8314;
    else D.Trap('invalid continuation') end;
  B8247:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.ResultWord(v4);
    begin D.Step(8255); goto B8255 end;
  B8255:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(18)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.ResultWord(0); begin D.Step(8273); goto B8273 end end else begin D.Step(8269); goto B8269 end;
  B8269:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8273;
    D.Enter(66,v2);
    Exit;
  B8273:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(8286); goto B8286 end end else begin D.Step(8275); goto B8275 end;
  B8275:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(18)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(8314); goto B8314 end else begin D.Step(8281); goto B8281 end;
  B8281:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8286;
    D.Enter(69,v3);
    Exit;
  B8286:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8314); goto B8314 end else begin D.Step(8288); goto B8288 end;
  B8288:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 8293;
    D.Enter(40,D.Frame^);
    Exit;
  B8293:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 8297;
    D.Enter(52,D.Frame^);
    Exit;
  B8297:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 8300;
    D.Enter(60,v1);
    Exit;
  B8300:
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
    begin D.Step(8314); goto B8314 end;
  B8314:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B8315, B8331, B8332, B8339, B8345, B8356, B8360;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      8315: goto B8315;
      8331: goto B8331;
      8332: goto B8332;
      8339: goto B8339;
      8345: goto B8345;
      8356: goto B8356;
      8360: goto B8360;
    else D.Trap('invalid continuation') end;
  B8315:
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
    if v7=0 then begin D.Step(8332); goto B8332 end else begin D.Step(8331); goto B8331 end;
  B8331:
    D.ReturnFrame();
    Exit;
  B8332:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8339;
    D.Enter(7,D.Frame^);
    Exit;
  B8339:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(8360); goto B8360 end else begin D.Step(8345); goto B8345 end;
  B8345:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+16);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(8360); goto B8360 end else begin D.Step(8356); goto B8356 end;
  B8356:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 8360;
    D.Enter(52,D.Frame^);
    Exit;
  B8360:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B8361, B8368, B8369, B8381, B8393, B8398;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      8361: goto B8361;
      8368: goto B8368;
      8369: goto B8369;
      8381: goto B8381;
      8393: goto B8393;
      8398: goto B8398;
    else D.Trap('invalid continuation') end;
  B8361:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(8369); goto B8369 end else begin D.Step(8368); goto B8368 end;
  B8368:
    D.ReturnFrame();
    Exit;
  B8369:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8381;
    D.Invoke(D.Target(2),3);
    Exit;
  B8381:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 8393;
    D.Invoke(D.Target(2),3);
    Exit;
  B8393:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 8398;
    D.Invoke(D.Target(2),2);
    Exit;
  B8398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B8402, B8408;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      8402: goto B8402;
      8408: goto B8408;
    else D.Trap('invalid continuation') end;
  B8402:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 8408;
    D.Invoke(D.Target(2),1);
    Exit;
  B8408:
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
  procedure Routine76;
  label B8449, B8462, B8474, B8500, B8502, B8540, B8544, B8546, B8559, B8562, B8568, B8571, B8579, B8586;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      8449: goto B8449;
      8462: goto B8462;
      8474: goto B8474;
      8500: goto B8500;
      8502: goto B8502;
      8540: goto B8540;
      8544: goto B8544;
      8546: goto B8546;
      8559: goto B8559;
      8562: goto B8562;
      8568: goto B8568;
      8571: goto B8571;
      8579: goto B8579;
      8586: goto B8586;
    else D.Trap('invalid continuation') end;
  B8449:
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
    PC := 8462;
    D.Invoke(D.Target(9),6);
    Exit;
  B8462:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Pool()+328;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(8502); goto B8502 end else begin D.Step(8474); goto B8474 end;
  B8474:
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
    PC := 8500;
    D.Invoke(D.Target(3),4);
    Exit;
  B8500:
    D.Release(3);
    begin D.Step(8502); goto B8502 end;
  B8502:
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
    PC := 8540;
    D.Enter(62,v17);
    Exit;
  B8540:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(8546); goto B8546 end else begin D.Step(8544); goto B8544 end;
  B8544:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8546:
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
    PC := 8559;
    D.Invoke(D.Target(3),15);
    Exit;
  B8559:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(8586); goto B8586 end else begin D.Step(8562); goto B8562 end;
  B8562:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(8571); goto B8571 end else begin D.Step(8568); goto B8568 end;
  B8568:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(8571); goto B8571 end;
  B8571:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 9999);
    if v3=0 then begin D.Step(8586); goto B8586 end else begin D.Step(8579); goto B8579 end;
  B8579:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 99999;
    begin D.Step(8586); goto B8586 end;
  B8586:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B8588, B8605, B8617, B8623, B8655, B8657, B8699, B8703, B8705, B8709, B8711, B8717, B8728, B8733, B8739, B8744, B8746, B8757, B8763, B8784, B8807, B8811, B8813, B8819, B8830, B8838, B8843, B8863, B8886, B8898, B8899, B8907, B8916, B8918, B8926, B8946, B8969, B8971, B8981, B8983, B8991, B8999, B9005, B9008, B9024, B9047, B9049, B9054;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      8588: goto B8588;
      8605: goto B8605;
      8617: goto B8617;
      8623: goto B8623;
      8655: goto B8655;
      8657: goto B8657;
      8699: goto B8699;
      8703: goto B8703;
      8705: goto B8705;
      8709: goto B8709;
      8711: goto B8711;
      8717: goto B8717;
      8728: goto B8728;
      8733: goto B8733;
      8739: goto B8739;
      8744: goto B8744;
      8746: goto B8746;
      8757: goto B8757;
      8763: goto B8763;
      8784: goto B8784;
      8807: goto B8807;
      8811: goto B8811;
      8813: goto B8813;
      8819: goto B8819;
      8830: goto B8830;
      8838: goto B8838;
      8843: goto B8843;
      8863: goto B8863;
      8886: goto B8886;
      8898: goto B8898;
      8899: goto B8899;
      8907: goto B8907;
      8916: goto B8916;
      8918: goto B8918;
      8926: goto B8926;
      8946: goto B8946;
      8969: goto B8969;
      8971: goto B8971;
      8981: goto B8981;
      8983: goto B8983;
      8991: goto B8991;
      8999: goto B8999;
      9005: goto B9005;
      9008: goto B9008;
      9024: goto B9024;
      9047: goto B9047;
      9049: goto B9049;
      9054: goto B9054;
    else D.Trap('invalid continuation') end;
  B8588:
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
    PC := 8605;
    D.Invoke(D.Target(9),6);
    Exit;
  B8605:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Pool()+336;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(8657); goto B8657 end else begin D.Step(8617); goto B8617 end;
  B8617:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(8657); goto B8657 end else begin D.Step(8623); goto B8623 end;
  B8623:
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
    PC := 8655;
    D.Invoke(D.Target(3),4);
    Exit;
  B8655:
    D.Release(4);
    begin D.Step(8657); goto B8657 end;
  B8657:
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
    PC := 8699;
    D.Enter(62,v20);
    Exit;
  B8699:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(8705); goto B8705 end else begin D.Step(8703); goto B8703 end;
  B8703:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8705:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 8709;
    D.Enter(75,v2);
    Exit;
  B8709:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(8711); goto B8711 end;
  B8711:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 79);
    if v2=0 then begin D.Step(8733); goto B8733 end else begin D.Step(8717); goto B8717 end;
  B8717:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(8733); goto B8733 end else begin D.Step(8728); goto B8728 end;
  B8728:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(8711); goto B8711 end;
  B8733:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 79);
    if v2=0 then begin D.Step(8746); goto B8746 end else begin D.Step(8739); goto B8739 end;
  B8739:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    PC := 8744;
    D.Enter(73,v3);
    Exit;
  B8744:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8746:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 36);
    if v4=0 then begin D.Step(8811); goto B8811 end else begin D.Step(8757); goto B8757 end;
  B8757:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 8763;
    D.Invoke(D.Target(3),1);
    Exit;
  B8763:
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
    PC := 8784;
    D.Invoke(D.Target(2),3);
    Exit;
  B8784:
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
    PC := 8807;
    D.Invoke(D.Target(3),10);
    Exit;
  B8807:
    D.Release(2);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8811:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(8813); goto B8813 end;
  B8813:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 79);
    if v2=0 then begin D.Step(8843); goto B8843 end else begin D.Step(8819); goto B8819 end;
  B8819:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(8843); goto B8843 end else begin D.Step(8830); goto B8830 end;
  B8830:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(8843); goto B8843 end else begin D.Step(8838); goto B8838 end;
  B8838:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(8813); goto B8813 end;
  B8843:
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
    PC := 8863;
    D.Invoke(D.Target(2),3);
    Exit;
  B8863:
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
    PC := 8886;
    D.Invoke(D.Target(3),10);
    Exit;
  B8886:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(79);
    PC := 8898;
    D.Invoke(D.Target(3),1);
    Exit;
  B8898:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(8899); goto B8899 end;
  B8899:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <= v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(8916); goto B8916 end end else begin D.Step(8907); goto B8907 end;
  B8907:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    D.ResultWord(v4);
    begin D.Step(8916); goto B8916 end;
  B8916:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8899); goto B8899 end else begin D.Step(8918); goto B8918 end;
  B8918:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(8971); goto B8971 end else begin D.Step(8926); goto B8926 end;
  B8926:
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
    PC := 8946;
    D.Invoke(D.Target(2),3);
    Exit;
  B8946:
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
    PC := 8969;
    D.Invoke(D.Target(3),10);
    Exit;
  B8969:
    D.Release(2);
    begin D.Step(8971); goto B8971 end;
  B8971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v2)+3)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8981;
    D.Enter(65,v6);
    Exit;
  B8981:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9049); goto B9049 end else begin D.Step(8983); goto B8983 end;
  B8983:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8991;
    D.Enter(27,D.Frame^);
    Exit;
  B8991:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8999;
    D.Enter(7,D.Frame^);
    Exit;
  B8999:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9008); goto B9008 end else begin D.Step(9005); goto B9005 end;
  B9005:
    D.Trap('TRAP 72');
    Exit;
  B9008:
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
    PC := 9024;
    D.Enter(40,D.Frame^);
    Exit;
  B9024:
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
    PC := 9047;
    D.Enter(52,D.Frame^);
    Exit;
  B9047:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B9049:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.ResultWord(v1);
    PC := 9054;
    D.Enter(73,v3);
    Exit;
  B9054:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B9056, B9069, B9073, B9076, B9083, B9085, B9098;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      9056: goto B9056;
      9069: goto B9069;
      9073: goto B9073;
      9076: goto B9076;
      9083: goto B9083;
      9085: goto B9085;
      9098: goto B9098;
    else D.Trap('invalid continuation') end;
  B9056:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.ResultWord(0);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 9069;
    D.Invoke(D.Target(6),1);
    Exit;
  B9069:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(9076); goto B9076 end else begin D.Step(9073); goto B9073 end;
  B9073:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(9076); goto B9076 end;
  B9076:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 9083;
    D.Enter(77,v4);
    Exit;
  B9083:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9098); goto B9098 end else begin D.Step(9085); goto B9085 end;
  B9085:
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
    begin D.Step(9098); goto B9098 end;
  B9098:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B9099, B9125, B9128, B9133, B9137, B9144, B9146, B9158, B9163, B9167, B9169, B9186, B9188, B9200, B9205, B9210, B9217, B9219, B9232, B9245, B9259, B9265, B9267, B9280, B9293, B9307, B9313, B9335, B9342, B9354, B9361, B9373, B9377;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      9099: goto B9099;
      9125: goto B9125;
      9128: goto B9128;
      9133: goto B9133;
      9137: goto B9137;
      9144: goto B9144;
      9146: goto B9146;
      9158: goto B9158;
      9163: goto B9163;
      9167: goto B9167;
      9169: goto B9169;
      9186: goto B9186;
      9188: goto B9188;
      9200: goto B9200;
      9205: goto B9205;
      9210: goto B9210;
      9217: goto B9217;
      9219: goto B9219;
      9232: goto B9232;
      9245: goto B9245;
      9259: goto B9259;
      9265: goto B9265;
      9267: goto B9267;
      9280: goto B9280;
      9293: goto B9293;
      9307: goto B9307;
      9313: goto B9313;
      9335: goto B9335;
      9342: goto B9342;
      9354: goto B9354;
      9361: goto B9361;
      9373: goto B9373;
      9377: goto B9377;
    else D.Trap('invalid continuation') end;
  B9099:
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
    if v11=0 then begin D.Step(9373); goto B9373 end else begin D.Step(9125); goto B9125 end;
  B9125:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9128:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 9133;
    D.Invoke(D.Target(6),1);
    Exit;
  B9133:
    v1 := D.Argument();
    v2 := v1 and (4);
    if v2=0 then begin D.Step(9158); goto B9158 end else begin D.Step(9137); goto B9137 end;
  B9137:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 9144;
    D.Enter(76,v4);
    Exit;
  B9144:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9377); goto B9377 end else begin D.Step(9146); goto B9146 end;
  B9146:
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
  B9158:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9167); goto B9167 end end else begin D.Step(9163); goto B9163 end;
  B9163:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 13);
    D.ResultWord(v3);
    begin D.Step(9167); goto B9167 end;
  B9167:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9377); goto B9377 end else begin D.Step(9169); goto B9169 end;
  B9169:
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
    PC := 9186;
    D.Enter(76,v9);
    Exit;
  B9186:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9377); goto B9377 end else begin D.Step(9188); goto B9188 end;
  B9188:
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
  B9200:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 9205;
    D.Invoke(D.Target(6),1);
    Exit;
  B9205:
    v1 := D.Argument();
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9259); goto B9259 end else begin D.Step(9210); goto B9210 end;
  B9210:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 9217;
    D.Enter(77,v4);
    Exit;
  B9217:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9377); goto B9377 end else begin D.Step(9219); goto B9219 end;
  B9219:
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
    PC := 9232;
    D.Enter(72,v8);
    Exit;
  B9232:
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
    PC := 9245;
    D.Enter(73,v8);
    Exit;
  B9245:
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
  B9259:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 9265;
    D.Enter(77,v2);
    Exit;
  B9265:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9377); goto B9377 end else begin D.Step(9267); goto B9267 end;
  B9267:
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
    PC := 9280;
    D.Enter(72,v8);
    Exit;
  B9280:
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
    PC := 9293;
    D.Enter(73,v8);
    Exit;
  B9293:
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
  B9307:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 13);
    if v3=0 then begin D.Step(9335); goto B9335 end else begin D.Step(9313); goto B9313 end;
  B9313:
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
  B9335:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(9354); goto B9354 end else begin D.Step(9342); goto B9342 end;
  B9342:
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
  B9354:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 38);
    if v3=0 then begin D.Step(9377); goto B9377 end else begin D.Step(9361); goto B9361 end;
  B9361:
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
  B9373:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B9377:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B9378, B9395, B9397, B9399, B9401, B9404, B9406, B9409;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      9378: goto B9378;
      9395: goto B9395;
      9397: goto B9397;
      9399: goto B9399;
      9401: goto B9401;
      9404: goto B9404;
      9406: goto B9406;
      9409: goto B9409;
    else D.Trap('invalid continuation') end;
  B9378:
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
    if v7=0 then begin D.Step(9399); goto B9399 end else begin D.Step(9395); goto B9395 end;
  B9395:
    PC := 9397;
    D.Enter(78,D.Frame^);
    Exit;
  B9397:
    begin D.Step(9401); goto B9401 end;
  B9399:
    PC := 9401;
    D.Enter(79,D.Frame^);
    Exit;
  B9401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(9409); goto B9409 end else begin D.Step(9404); goto B9404 end;
  B9404:
    PC := 9406;
    D.Enter(50,D.Frame^);
    Exit;
  B9406:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 9409;
    D.Enter(60,v1);
    Exit;
  B9409:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B9410, B9419, B9420, B9462, B9480, B9494, B9503;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      9410: goto B9410;
      9419: goto B9419;
      9420: goto B9420;
      9462: goto B9462;
      9480: goto B9480;
      9494: goto B9494;
      9503: goto B9503;
    else D.Trap('invalid continuation') end;
  B9410:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9420); goto B9420 end else begin D.Step(9419); goto B9419 end;
  B9419:
    D.ReturnFrame();
    Exit;
  B9420:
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
    begin D.Step(9462); goto B9462 end;
  B9462:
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
    PC := 9480;
    D.Enter(49,D.Frame^);
    Exit;
  B9480:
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
    PC := 9494;
    D.Enter(49,D.Frame^);
    Exit;
  B9494:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(9462); goto B9462 end else begin D.Step(9503); goto B9503 end;
  B9503:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (13));
    Dec(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B9508, B9519, B9520, B9562, B9580, B9594, B9603;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      9508: goto B9508;
      9519: goto B9519;
      9520: goto B9520;
      9562: goto B9562;
      9580: goto B9580;
      9594: goto B9594;
      9603: goto B9603;
    else D.Trap('invalid continuation') end;
  B9508:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Global(32)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(9520); goto B9520 end else begin D.Step(9519); goto B9519 end;
  B9519:
    D.ReturnFrame();
    Exit;
  B9520:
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
    begin D.Step(9562); goto B9562 end;
  B9562:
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
    PC := 9580;
    D.Enter(49,D.Frame^);
    Exit;
  B9580:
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
    PC := 9594;
    D.Enter(49,D.Frame^);
    Exit;
  B9594:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(9562); goto B9562 end else begin D.Step(9603); goto B9603 end;
  B9603:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (13));
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B9608, B9626, B9630, B9635, B9638, B9644, B9665, B9675;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9608: goto B9608;
      9626: goto B9626;
      9630: goto B9630;
      9635: goto B9635;
      9638: goto B9638;
      9644: goto B9644;
      9665: goto B9665;
      9675: goto B9675;
    else D.Trap('invalid continuation') end;
  B9608:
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
    if v6=0 then begin D.Step(9635); goto B9635 end else begin D.Step(9626); goto B9626 end;
  B9626:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9630;
    D.Enter(72,v2);
    Exit;
  B9630:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 9635;
    D.Enter(73,v2);
    Exit;
  B9635:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(9638); goto B9638 end;
  B9638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(32)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(9665); goto B9665 end else begin D.Step(9644); goto B9644 end;
  B9644:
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
    begin D.Step(9638); goto B9638 end;
  B9665:
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(32)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    PC := 9675;
    D.Enter(50,D.Frame^);
    Exit;
  B9675:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B9676, B9702, B9708, B9714, B9716, B9719, B9721, B9723, B9734, B9746, B9749, B9761, B9766, B9778, B9787, B9791, B9794, B9796, B9798, B9800, B9802, B9804, B9806, B9808, B9810, B9812, B9814, B9816, B9818, B9820, B9832, B9841, B9852, B9854, B9858, B9860, B9864, B9866, B9867, B9871, B9876, B9888, B9892, B9894, B9906, B9911, B9923, B9932, B9936, B9939, B9941, B9946, B9951, B9960, B9964, B9970, B9975, B9985, B9990, B9994, B9999, B10008, B10017, B10028, B10031, B10034, B10037, B10039, B10042, B10044, B10047, B10049, B10052, B10053, B10057, B10063, B10066, B10069, B10074, B10076, B10080, B10086, B10090;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      9676: goto B9676;
      9702: goto B9702;
      9708: goto B9708;
      9714: goto B9714;
      9716: goto B9716;
      9719: goto B9719;
      9721: goto B9721;
      9723: goto B9723;
      9734: goto B9734;
      9746: goto B9746;
      9749: goto B9749;
      9761: goto B9761;
      9766: goto B9766;
      9778: goto B9778;
      9787: goto B9787;
      9791: goto B9791;
      9794: goto B9794;
      9796: goto B9796;
      9798: goto B9798;
      9800: goto B9800;
      9802: goto B9802;
      9804: goto B9804;
      9806: goto B9806;
      9808: goto B9808;
      9810: goto B9810;
      9812: goto B9812;
      9814: goto B9814;
      9816: goto B9816;
      9818: goto B9818;
      9820: goto B9820;
      9832: goto B9832;
      9841: goto B9841;
      9852: goto B9852;
      9854: goto B9854;
      9858: goto B9858;
      9860: goto B9860;
      9864: goto B9864;
      9866: goto B9866;
      9867: goto B9867;
      9871: goto B9871;
      9876: goto B9876;
      9888: goto B9888;
      9892: goto B9892;
      9894: goto B9894;
      9906: goto B9906;
      9911: goto B9911;
      9923: goto B9923;
      9932: goto B9932;
      9936: goto B9936;
      9939: goto B9939;
      9941: goto B9941;
      9946: goto B9946;
      9951: goto B9951;
      9960: goto B9960;
      9964: goto B9964;
      9970: goto B9970;
      9975: goto B9975;
      9985: goto B9985;
      9990: goto B9990;
      9994: goto B9994;
      9999: goto B9999;
      10008: goto B10008;
      10017: goto B10017;
      10028: goto B10028;
      10031: goto B10031;
      10034: goto B10034;
      10037: goto B10037;
      10039: goto B10039;
      10042: goto B10042;
      10044: goto B10044;
      10047: goto B10047;
      10049: goto B10049;
      10052: goto B10052;
      10053: goto B10053;
      10057: goto B10057;
      10063: goto B10063;
      10066: goto B10066;
      10069: goto B10069;
      10074: goto B10074;
      10076: goto B10076;
      10080: goto B10080;
      10086: goto B10086;
      10090: goto B10090;
    else D.Trap('invalid continuation') end;
  B9676:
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
    PC := 9702;
    D.Enter(38,D.Frame^);
    Exit;
  B9702:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 9708;
    D.Invoke(D.Target(15),3);
    Exit;
  B9708:
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 9714;
    D.Enter(40,D.Frame^);
    Exit;
  B9714:
    PC := 9716;
    D.Enter(45,D.Frame^);
    Exit;
  B9716:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9719;
    D.Enter(52,D.Frame^);
    Exit;
  B9719:
    PC := 9721;
    D.Enter(47,D.Frame^);
    Exit;
  B9721:
    PC := 9723;
    D.Enter(50,D.Frame^);
    Exit;
  B9723:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+260;
    D.ForwardWords(v1,v2,20);
    PC := 9734;
    D.Enter(60,D.Frame^);
    Exit;
  B9734:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(9746); goto B9746 end;
  B9746:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(9894); goto B9894 end else begin D.Step(9749); goto B9749 end;
  B9749:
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
    PC := 9761;
    D.Enter(51,D.Frame^);
    Exit;
  B9761:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 9766;
    D.Invoke(D.Target(12),1);
    Exit;
  B9766:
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
    PC := 9778;
    D.Enter(51,D.Frame^);
    Exit;
  B9778:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (5));
    v3 := Ord((v2>=0) and (v2<=142));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(9866); goto B9866 end else begin D.Step(9787); goto B9787 end;
  B9787:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9791:
    D.Finished^ := True;
    Exit;
  B9794:
    begin D.Step(9746); goto B9746 end;
  B9796:
    PC := 9798;
    D.Enter(54,D.Frame^);
    Exit;
  B9798:
    begin D.Step(9746); goto B9746 end;
  B9800:
    PC := 9802;
    D.Enter(55,D.Frame^);
    Exit;
  B9802:
    begin D.Step(9746); goto B9746 end;
  B9804:
    PC := 9806;
    D.Enter(57,D.Frame^);
    Exit;
  B9806:
    begin D.Step(9746); goto B9746 end;
  B9808:
    PC := 9810;
    D.Enter(56,D.Frame^);
    Exit;
  B9810:
    begin D.Step(9746); goto B9746 end;
  B9812:
    PC := 9814;
    D.Enter(59,D.Frame^);
    Exit;
  B9814:
    begin D.Step(9746); goto B9746 end;
  B9816:
    PC := 9818;
    D.Enter(58,D.Frame^);
    Exit;
  B9818:
    begin D.Step(9746); goto B9746 end;
  B9820:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(21)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Global(21)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(9746); goto B9746 end;
  B9832:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(21)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(9746); goto B9746 end;
  B9841:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+260;
    D.ForwardWords(v1,v2,20);
    PC := 9852;
    D.Enter(60,D.Frame^);
    Exit;
  B9852:
    begin D.Step(9746); goto B9746 end;
  B9854:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 9858;
    D.Enter(71,D.Frame^);
    Exit;
  B9858:
    begin D.Step(9746); goto B9746 end;
  B9860:
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 9864;
    D.Enter(71,D.Frame^);
    Exit;
  B9864:
    begin D.Step(9746); goto B9746 end;
  B9866:
    v1 := D.Argument();
    begin D.Step(9867); goto B9867 end;
  B9867:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9871;
    D.Invoke(D.Target(6),1);
    Exit;
  B9871:
    v1 := D.Argument();
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9746); goto B9746 end else begin D.Step(9876); goto B9876 end;
  B9876:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Global(18)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(9746); goto B9746 end else begin D.Step(9888); goto B9888 end;
  B9888:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 9892;
    D.Enter(71,D.Frame^);
    Exit;
  B9892:
    begin D.Step(9746); goto B9746 end;
  B9894:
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
    PC := 9906;
    D.Enter(49,D.Frame^);
    Exit;
  B9906:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 9911;
    D.Invoke(D.Target(12),1);
    Exit;
  B9911:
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
    PC := 9923;
    D.Enter(49,D.Frame^);
    Exit;
  B9923:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (5));
    v3 := Ord((v2>=0) and (v2<=144));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(10052); goto B10052 end else begin D.Step(9932); goto B9932 end;
  B9932:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9936:
    D.Finished^ := True;
    Exit;
  B9939:
    begin D.Step(9746); goto B9746 end;
  B9941:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(9746); goto B9746 end else begin D.Step(9946); goto B9946 end;
  B9946:
    v1 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(9746); goto B9746 end;
  B9951:
    v1 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v1)],8);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(9746); goto B9746 end else begin D.Step(9960); goto B9960 end;
  B9960:
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(9746); goto B9746 end;
  B9964:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Global(32)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(9746); goto B9746 end else begin D.Step(9970); goto B9970 end;
  B9970:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(9746); goto B9746 end;
  B9975:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],8);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Global(32)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(9746); goto B9746 end else begin D.Step(9985); goto B9985 end;
  B9985:
    v1 := D.Words[D.Global(32)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(9746); goto B9746 end;
  B9990:
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(9746); goto B9746 end;
  B9994:
    v1 := D.Words[D.Global(32)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(9746); goto B9746 end;
  B9999:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := KronosDivide(v2,3,kdMod);
    D.Words[D.Check(D.Frame^+14)] := v3;
    begin D.Step(9746); goto B9746 end;
  B10008:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := KronosDivide(v2,3,kdMod);
    D.Words[D.Check(D.Frame^+14)] := v3;
    begin D.Step(9746); goto B9746 end;
  B10017:
    D.Words[D.Check(D.Frame^+12)] := 1;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+280;
    D.ForwardWords(v1,v2,18);
    PC := 10028;
    D.Enter(60,D.Frame^);
    Exit;
  B10028:
    begin D.Step(9746); goto B9746 end;
  B10031:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10034;
    D.Enter(74,D.Frame^);
    Exit;
  B10034:
    begin D.Step(9746); goto B9746 end;
  B10037:
    PC := 10039;
    D.Enter(82,D.Frame^);
    Exit;
  B10039:
    begin D.Step(9746); goto B9746 end;
  B10042:
    PC := 10044;
    D.Enter(80,D.Frame^);
    Exit;
  B10044:
    begin D.Step(9746); goto B9746 end;
  B10047:
    PC := 10049;
    D.Enter(81,D.Frame^);
    Exit;
  B10049:
    begin D.Step(9746); goto B9746 end;
  B10052:
    v1 := D.Argument();
    begin D.Step(10053); goto B10053 end;
  B10053:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10057;
    D.Invoke(D.Target(6),1);
    Exit;
  B10057:
    v1 := D.Argument();
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9746); goto B9746 end else begin D.Step(10063); goto B10063 end;
  B10063:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10066;
    D.Enter(74,D.Frame^);
    Exit;
  B10066:
    begin D.Step(9746); goto B9746 end;
  B10069:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 10074;
    D.Invoke(D.Target(15),4);
    Exit;
  B10074:
    PC := 10076;
    D.Enter(48,D.Frame^);
    Exit;
  B10076:
    D.ResultWord(1);
    PC := 10080;
    D.Invoke(D.Target(10),27);
    Exit;
  B10080:
    v1 := D.Words[D.Global(30)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 10086;
    D.Invoke(D.Target(10),8);
    Exit;
  B10086:
    D.ResultWord(0);
    PC := 10090;
    D.Invoke(D.Target(10),13);
    Exit;
  B10090:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B10091, B10097, B10102, B10121, B10127, B10138, B10145, B10151, B10155, B10166, B10177, B10183, B10185;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      10091: goto B10091;
      10097: goto B10097;
      10102: goto B10102;
      10121: goto B10121;
      10127: goto B10127;
      10138: goto B10138;
      10145: goto B10145;
      10151: goto B10151;
      10155: goto B10155;
      10166: goto B10166;
      10177: goto B10177;
      10183: goto B10183;
      10185: goto B10185;
    else D.Trap('invalid continuation') end;
  B10091:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(10097); goto B10097 end;
  B10097:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(10185); goto B10185 end else begin D.Step(10102); goto B10102 end;
  B10102:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(4)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(Int64(v3)+3)];
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(32);
    PC := 10121;
    D.Invoke(D.Target(3),12);
    Exit;
  B10121:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(10155); goto B10155 end else begin D.Step(10127); goto B10127 end;
  B10127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Bytes[D.ByteIndex(v5,v3)];
    v7 := Ord(v6 <> 36);
    if v7=0 then begin D.Step(10155); goto B10155 end else begin D.Step(10138); goto B10138 end;
  B10138:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10145;
    D.Enter(7,D.Frame^);
    Exit;
  B10145:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(10155); goto B10155 end else begin D.Step(10151); goto B10151 end;
  B10151:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+16);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(10155); goto B10155 end;
  B10155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 10166;
    D.Invoke(D.Target(2),3);
    Exit;
  B10166:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 10177;
    D.Invoke(D.Target(2),3);
    Exit;
  B10177:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 10183;
    D.Invoke(D.Target(2),2);
    Exit;
  B10183:
    begin D.Step(10097); goto B10097 end;
  B10185:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B10186, B10219, B10224, B10228, B10239, B10243, B10246, B10254, B10256, B10260, B10262, B10264, B10278, B10280, B10283, B10291, B10296, B10301, B10309, B10314, B10325, B10330, B10335, B10340;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      10186: goto B10186;
      10219: goto B10219;
      10224: goto B10224;
      10228: goto B10228;
      10239: goto B10239;
      10243: goto B10243;
      10246: goto B10246;
      10254: goto B10254;
      10256: goto B10256;
      10260: goto B10260;
      10262: goto B10262;
      10264: goto B10264;
      10278: goto B10278;
      10280: goto B10280;
      10283: goto B10283;
      10291: goto B10291;
      10296: goto B10296;
      10301: goto B10301;
      10309: goto B10309;
      10314: goto B10314;
      10325: goto B10325;
      10330: goto B10330;
      10335: goto B10335;
      10340: goto B10340;
    else D.Trap('invalid continuation') end;
  B10186:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+637;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Pool()+2;
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 10219;
    D.Invoke(D.Target(3),4);
    Exit;
  B10219:
    D.Release(4);
    D.ResultWord(1);
    PC := 10224;
    D.Enter(30,D.Frame^);
    Exit;
  B10224:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 10228;
    D.Invoke(D.Target(1),18);
    Exit;
  B10228:
    v1 := D.Argument();
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Global(9)];
    D.ResultWord(v5);
    PC := 10239;
    D.Invoke(D.Target(1),18);
    Exit;
  B10239:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(10246); goto B10246 end else begin D.Step(10243); goto B10243 end;
  B10243:
    D.Trap('TRAP 72');
    Exit;
  B10246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+639;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(10262); goto B10262 end else begin D.Step(10254); goto B10254 end;
  B10254:
    PC := 10256;
    D.Enter(83,D.Frame^);
    Exit;
  B10256:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10260;
    D.Enter(33,D.Frame^);
    Exit;
  B10260:
    begin D.Step(10264); goto B10264 end;
  B10262:
    PC := 10264;
    D.Enter(53,D.Frame^);
    Exit;
  B10264:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+134)] := 0;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v2)+131)] := 0;
    v3 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v3)+135)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    PC := 10278;
    D.Enter(12,D.Frame^);
    Exit;
  B10278:
    PC := 10280;
    D.Enter(29,D.Frame^);
    Exit;
  B10280:
    D.ResultWord(0);
    PC := 10283;
    D.Enter(17,D.Frame^);
    Exit;
  B10283:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(640);
    PC := 10291;
    D.Invoke(D.Target(1),31);
    Exit;
  B10291:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 10296;
    D.Enter(4,D.Frame^);
    Exit;
  B10296:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+144)];
    D.ResultWord(v2);
    PC := 10301;
    D.Enter(17,D.Frame^);
    Exit;
  B10301:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(48);
    PC := 10309;
    D.Invoke(D.Target(1),31);
    Exit;
  B10309:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 10314;
    D.Enter(4,D.Frame^);
    Exit;
  B10314:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(Int64(v2)+144)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := D.Check(Int64(v4)+48);
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 10325;
    D.Invoke(D.Target(1),19);
    Exit;
  B10325:
    v1 := D.Pool()+640;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 10330;
    D.Enter(4,D.Frame^);
    Exit;
  B10330:
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 10335;
    D.Invoke(D.Target(1),3);
    Exit;
  B10335:
    v1 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 10340;
    D.Enter(4,D.Frame^);
    Exit;
  B10340:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B10341, B10343, B10348, B10357, B10364, B10366, B10378, B10389, B10392;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      10341: goto B10341;
      10343: goto B10343;
      10348: goto B10348;
      10357: goto B10357;
      10364: goto B10364;
      10366: goto B10366;
      10378: goto B10378;
      10389: goto B10389;
      10392: goto B10392;
    else D.Trap('invalid continuation') end;
  B10341:
    D.Reserve(1);
    begin D.Step(10343); goto B10343 end;
  B10343:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 10348;
    D.Invoke(D.Target(12),1);
    Exit;
  B10348:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 89);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10364); goto B10364 end end else begin D.Step(10357); goto B10357 end;
  B10357:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 78);
    D.ResultWord(v3);
    begin D.Step(10364); goto B10364 end;
  B10364:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10343); goto B10343 end else begin D.Step(10366); goto B10366 end;
  B10366:
    v1 := D.Pool()+641;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 10378;
    D.Invoke(D.Target(10),5);
    Exit;
  B10378:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    v3 := Ord(v2 <> 89);
    if v3=0 then begin D.Step(10392); goto B10392 end else begin D.Step(10389); goto B10389 end;
  B10389:
    D.Finished^ := True;
    Exit;
  B10392:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B10393, B10437, B10451, B10456, B10461, B10469, B10470, B10473, B10483, B10508, B10512, B10537, B10539, B10551, B10557, B10568, B10575, B10581, B10592, B10597, B10610, B10616, B10620, B10630, B10638, B10640, B10653, B10657, B10670, B10675, B10682, B10688, B10690, B10696, B10701, B10707, B10713, B10724, B10730, B10739, B10745, B10749, B10755, B10766, B10771, B10777, B10788;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      10393: goto B10393;
      10437: goto B10437;
      10451: goto B10451;
      10456: goto B10456;
      10461: goto B10461;
      10469: goto B10469;
      10470: goto B10470;
      10473: goto B10473;
      10483: goto B10483;
      10508: goto B10508;
      10512: goto B10512;
      10537: goto B10537;
      10539: goto B10539;
      10551: goto B10551;
      10557: goto B10557;
      10568: goto B10568;
      10575: goto B10575;
      10581: goto B10581;
      10592: goto B10592;
      10597: goto B10597;
      10610: goto B10610;
      10616: goto B10616;
      10620: goto B10620;
      10630: goto B10630;
      10638: goto B10638;
      10640: goto B10640;
      10653: goto B10653;
      10657: goto B10657;
      10670: goto B10670;
      10675: goto B10675;
      10682: goto B10682;
      10688: goto B10688;
      10690: goto B10690;
      10696: goto B10696;
      10701: goto B10701;
      10707: goto B10707;
      10713: goto B10713;
      10724: goto B10724;
      10730: goto B10730;
      10739: goto B10739;
      10745: goto B10745;
      10749: goto B10749;
      10755: goto B10755;
      10766: goto B10766;
      10771: goto B10771;
      10777: goto B10777;
      10788: goto B10788;
    else D.Trap('invalid continuation') end;
  B10393:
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
    v6 := D.Pool()+643;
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
    PC := 10437;
    D.Invoke(D.Target(3),4);
    Exit;
  B10437:
    D.Release(4);
    v1 := D.Global(9);
    v2 := D.Words[D.Global(11)];
    v3 := D.Pool()+645;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 10451;
    D.Invoke(D.Target(1),1);
    Exit;
  B10451:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 10456;
    D.Enter(4,D.Frame^);
    Exit;
  B10456:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10461;
    D.Invoke(D.Target(3),1);
    Exit;
  B10461:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(10473); goto B10473 end else begin D.Step(10469); goto B10469 end;
  B10469:
    PC := 10470;
    D.Enter(1,D.Frame^);
    Exit;
  B10470:
    D.Finished^ := True;
    Exit;
  B10473:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 47);
    if v5=0 then begin D.Step(10512); goto B10512 end else begin D.Step(10483); goto B10483 end;
  B10483:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+646;
    D.ResultWord(v4);
    D.ResultWord(13);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 10508;
    D.Invoke(D.Target(3),4);
    Exit;
  B10508:
    D.Release(3);
    begin D.Step(10539); goto B10539 end;
  B10512:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+650;
    D.ResultWord(v4);
    D.ResultWord(14);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 10537;
    D.Invoke(D.Target(3),4);
    Exit;
  B10537:
    D.Release(3);
    begin D.Step(10539); goto B10539 end;
  B10539:
    v1 := D.Check(D.Frame^+13);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Pool()+654;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 10551;
    D.Invoke(D.Target(1),1);
    Exit;
  B10551:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10568); goto B10568 end else begin D.Step(10557); goto B10557 end;
  B10557:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+24;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 10568;
    D.Enter(3,D.Frame^);
    Exit;
  B10568:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 10575;
    D.Invoke(D.Target(1),24);
    Exit;
  B10575:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10592); goto B10592 end else begin D.Step(10581); goto B10581 end;
  B10581:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+655;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 10592;
    D.Enter(3,D.Frame^);
    Exit;
  B10592:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(10616); goto B10616 end else begin D.Step(10597); goto B10597 end;
  B10597:
    v1 := D.Pool()+658;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 10610;
    D.Invoke(D.Target(4),12);
    Exit;
  B10610:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B10616:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 10620;
    D.Invoke(D.Target(1),18);
    Exit;
  B10620:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1 > 65536);
    if v2=0 then begin D.Step(10638); goto B10638 end else begin D.Step(10630); goto B10630 end;
  B10630:
    D.Words[D.Check(D.Frame^+9)] := 65536;
    begin D.Step(10640); goto B10640 end;
  B10638:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(10640); goto B10640 end;
  B10640:
    v1 := D.Pool()+666;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 10653;
    D.Invoke(D.Target(10),5);
    Exit;
  B10653:
    D.Release(1);
    PC := 10657;
    D.Enter(85,D.Frame^);
    Exit;
  B10657:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 10670;
    D.Invoke(D.Target(2),3);
    Exit;
  B10670:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(10730); goto B10730 end else begin D.Step(10675); goto B10675 end;
  B10675:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(10688); goto B10688 end else begin D.Step(10682); goto B10682 end;
  B10682:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(10690); goto B10690 end;
  B10688:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(10690); goto B10690 end;
  B10690:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10696;
    D.Invoke(D.Target(1),30);
    Exit;
  B10696:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 10701;
    D.Enter(4,D.Frame^);
    Exit;
  B10701:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10707;
    D.Invoke(D.Target(1),31);
    Exit;
  B10707:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10724); goto B10724 end else begin D.Step(10713); goto B10713 end;
  B10713:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+30;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 10724;
    D.Enter(3,D.Frame^);
    Exit;
  B10724:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(10670); goto B10670 end;
  B10730:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 10739;
    D.Invoke(D.Target(2),3);
    Exit;
  B10739:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    PC := 10745;
    D.Invoke(D.Target(1),17);
    Exit;
  B10745:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 10749;
    D.Invoke(D.Target(1),19);
    Exit;
  B10749:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10766); goto B10766 end else begin D.Step(10755); goto B10755 end;
  B10755:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+674;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 10766;
    D.Enter(3,D.Frame^);
    Exit;
  B10766:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 10771;
    D.Invoke(D.Target(1),3);
    Exit;
  B10771:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10788); goto B10788 end else begin D.Step(10777); goto B10777 end;
  B10777:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+32;
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 10788;
    D.Enter(3,D.Frame^);
    Exit;
  B10788:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B10789, B10832, B10846, B10851, B10862, B10868, B10878, B10884, B10889, B10902, B10908, B10912, B10920, B10933, B10939, B10954, B10969, B10973, B10984, B10990, B10995, B11001, B11007, B11017, B11025, B11031, B11041, B11047, B11053, B11063, B11071, B11079, B11085, B11095, B11104, B11109, B11115, B11125;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      10789: goto B10789;
      10832: goto B10832;
      10846: goto B10846;
      10851: goto B10851;
      10862: goto B10862;
      10868: goto B10868;
      10878: goto B10878;
      10884: goto B10884;
      10889: goto B10889;
      10902: goto B10902;
      10908: goto B10908;
      10912: goto B10912;
      10920: goto B10920;
      10933: goto B10933;
      10939: goto B10939;
      10954: goto B10954;
      10969: goto B10969;
      10973: goto B10973;
      10984: goto B10984;
      10990: goto B10990;
      10995: goto B10995;
      11001: goto B11001;
      11007: goto B11007;
      11017: goto B11017;
      11025: goto B11025;
      11031: goto B11031;
      11041: goto B11041;
      11047: goto B11047;
      11053: goto B11053;
      11063: goto B11063;
      11071: goto B11071;
      11079: goto B11079;
      11085: goto B11085;
      11095: goto B11095;
      11104: goto B11104;
      11109: goto B11109;
      11115: goto B11115;
      11125: goto B11125;
    else D.Trap('invalid continuation') end;
  B10789:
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
    v6 := D.Pool()+675;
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
    PC := 10832;
    D.Invoke(D.Target(3),4);
    Exit;
  B10832:
    D.Release(4);
    v1 := D.Global(9);
    v2 := D.Words[D.Global(11)];
    v3 := D.Pool()+677;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 10846;
    D.Invoke(D.Target(1),1);
    Exit;
  B10846:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 10851;
    D.Enter(4,D.Frame^);
    Exit;
  B10851:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Pool()+678;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 10862;
    D.Invoke(D.Target(1),1);
    Exit;
  B10862:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10878); goto B10878 end else begin D.Step(10868); goto B10868 end;
  B10868:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+24;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10878;
    D.Enter(3,D.Frame^);
    Exit;
  B10878:
    D.ResultWord(4);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 10884;
    D.Invoke(D.Target(1),22);
    Exit;
  B10884:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(10908); goto B10908 end else begin D.Step(10889); goto B10889 end;
  B10889:
    v1 := D.Pool()+679;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 10902;
    D.Invoke(D.Target(4),12);
    Exit;
  B10902:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B10908:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 10912;
    D.Invoke(D.Target(1),18);
    Exit;
  B10912:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := Ord(v1 > 4096);
    if v2=0 then begin D.Step(10939); goto B10939 end else begin D.Step(10920); goto B10920 end;
  B10920:
    v1 := D.Pool()+687;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(11)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 10933;
    D.Invoke(D.Target(4),12);
    Exit;
  B10933:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B10939:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    D.ResultWord(1);
    PC := 10954;
    D.Invoke(D.Target(2),3);
    Exit;
  B10954:
    v1 := D.Pool()+694;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(11)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 10969;
    D.Invoke(D.Target(10),5);
    Exit;
  B10969:
    D.Release(2);
    PC := 10973;
    D.Enter(85,D.Frame^);
    Exit;
  B10973:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 10984;
    D.Invoke(D.Target(9),5);
    Exit;
  B10984:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10990;
    D.Invoke(D.Target(1),30);
    Exit;
  B10990:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 10995;
    D.Enter(4,D.Frame^);
    Exit;
  B10995:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    PC := 11001;
    D.Invoke(D.Target(1),16);
    Exit;
  B11001:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11017); goto B11017 end else begin D.Step(11007); goto B11007 end;
  B11007:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+36;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11017;
    D.Enter(3,D.Frame^);
    Exit;
  B11017:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 11025;
    D.Invoke(D.Target(1),34);
    Exit;
  B11025:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11041); goto B11041 end else begin D.Step(11031); goto B11031 end;
  B11031:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+34;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11041;
    D.Enter(3,D.Frame^);
    Exit;
  B11041:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 11047;
    D.Invoke(D.Target(1),16);
    Exit;
  B11047:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11063); goto B11063 end else begin D.Step(11053); goto B11053 end;
  B11053:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+36;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11063;
    D.Enter(3,D.Frame^);
    Exit;
  B11063:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 11071;
    D.Invoke(D.Target(9),1);
    Exit;
  B11071:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 11079;
    D.Invoke(D.Target(1),31);
    Exit;
  B11079:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11095); goto B11095 end else begin D.Step(11085); goto B11085 end;
  B11085:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+30;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11095;
    D.Enter(3,D.Frame^);
    Exit;
  B11095:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 11104;
    D.Invoke(D.Target(2),3);
    Exit;
  B11104:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 11109;
    D.Invoke(D.Target(1),3);
    Exit;
  B11109:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11125); goto B11125 end else begin D.Step(11115); goto B11115 end;
  B11115:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+32;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11125;
    D.Enter(3,D.Frame^);
    Exit;
  B11125:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B11126, B11134, B11148, B11155;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      11126: goto B11126;
      11134: goto B11134;
      11148: goto B11148;
      11155: goto B11155;
    else D.Trap('invalid continuation') end;
  B11126:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(11155); goto B11155 end else begin D.Step(11134); goto B11134 end;
  B11134:
    v1 := D.Pool()+704;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 11148;
    D.Invoke(D.Target(4),12);
    Exit;
  B11148:
    D.Release(1);
    D.ResultWord(165);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B11155:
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
  procedure Routine90;
  label B11171, B11216, B11220, B11224, B11228, B11232, B11236, B11240, B11244, B11249, B11253, B11259, B11265, B11269, B11273, B11278, B11283, B11291, B11295, B11301, B11308, B11312, B11327, B11331, B11340, B11346, B11350, B11352, B11363, B11367, B11371, B11380, B11392, B11430;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      11171: goto B11171;
      11216: goto B11216;
      11220: goto B11220;
      11224: goto B11224;
      11228: goto B11228;
      11232: goto B11232;
      11236: goto B11236;
      11240: goto B11240;
      11244: goto B11244;
      11249: goto B11249;
      11253: goto B11253;
      11259: goto B11259;
      11265: goto B11265;
      11269: goto B11269;
      11273: goto B11273;
      11278: goto B11278;
      11283: goto B11283;
      11291: goto B11291;
      11295: goto B11295;
      11301: goto B11301;
      11308: goto B11308;
      11312: goto B11312;
      11327: goto B11327;
      11331: goto B11331;
      11340: goto B11340;
      11346: goto B11346;
      11350: goto B11350;
      11352: goto B11352;
      11363: goto B11363;
      11367: goto B11367;
      11371: goto B11371;
      11380: goto B11380;
      11392: goto B11392;
      11430: goto B11430;
    else D.Trap('invalid continuation') end;
  B11171:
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
    PC := 11216;
    D.Enter(89,v23);
    Exit;
  B11216:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(6);
    PC := 11220;
    D.Enter(89,v1);
    Exit;
  B11220:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 11224;
    D.Enter(89,v1);
    Exit;
  B11224:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 11228;
    D.Enter(89,v1);
    Exit;
  B11228:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 11232;
    D.Enter(89,v1);
    Exit;
  B11232:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 11236;
    D.Enter(89,v1);
    Exit;
  B11236:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 11240;
    D.Enter(89,v2);
    Exit;
  B11240:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 11244;
    D.Enter(89,v2);
    Exit;
  B11244:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 11249;
    D.Enter(89,v3);
    Exit;
  B11249:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 11253;
    D.Enter(89,v1);
    Exit;
  B11253:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 11259;
    D.Enter(89,v3);
    Exit;
  B11259:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(65535);
    PC := 11265;
    D.Enter(89,v1);
    Exit;
  B11265:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 11269;
    D.Enter(89,v1);
    Exit;
  B11269:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(11273); goto B11273 end;
  B11273:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(11291); goto B11291 end else begin D.Step(11278); goto B11278 end;
  B11278:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 11283;
    D.Enter(89,v3);
    Exit;
  B11283:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(11273); goto B11273 end;
  B11291:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 11295;
    D.Enter(89,v2);
    Exit;
  B11295:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (2));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 11301;
    D.Enter(89,v3);
    Exit;
  B11301:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(13) + (v2));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 11308;
    D.Enter(89,v4);
    Exit;
  B11308:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(13);
    PC := 11312;
    D.Enter(89,v1);
    Exit;
  B11312:
    D.Words[D.Check(D.Frame^+4)] := 2;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := Ord(v6 >= 2);
    if v7=0 then begin D.Step(11340); goto B11340 end else begin D.Step(11327); goto B11327 end;
  B11327:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 11331;
    D.Enter(89,v1);
    Exit;
  B11331:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(11327); goto B11327 end else begin D.Step(11340); goto B11340 end;
  B11340:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 > 2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(11350); goto B11350 end end else begin D.Step(11346); goto B11346 end;
  B11346:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 0);
    D.ResultWord(v3);
    begin D.Step(11350); goto B11350 end;
  B11350:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11363); goto B11363 end else begin D.Step(11352); goto B11352 end;
  B11352:
    v1 := D.Pool()+713;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(52);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11363;
    D.Invoke(D.Target(10),5);
    Exit;
  B11363:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 4;
    begin D.Step(11367); goto B11367 end;
  B11367:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 11371;
    D.Enter(89,v1);
    Exit;
  B11371:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(11367); goto B11367 end else begin D.Step(11380); goto B11380 end;
  B11380:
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
    PC := 11392;
    D.Invoke(D.Target(2),3);
    Exit;
  B11392:
    v1 := D.Pool()+727;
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
    PC := 11430;
    D.Invoke(D.Target(4),12);
    Exit;
  B11430:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B11433, B11490, B11504, B11509, B11517, B11528, B11534, B11544, B11550, B11555, B11568, B11574, B11602, B11606, B11639, B11656, B11663, B11667, B11675, B11686, B11691, B11704, B11717, B11722, B11737, B11739, B11747, B11762, B11766, B11772, B11778, B11788, B11796, B11802, B11812, B11818, B11824, B11834, B11843, B11857, B11863, B11875, B11884, B11893, B11898, B11904, B11916;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      11433: goto B11433;
      11490: goto B11490;
      11504: goto B11504;
      11509: goto B11509;
      11517: goto B11517;
      11528: goto B11528;
      11534: goto B11534;
      11544: goto B11544;
      11550: goto B11550;
      11555: goto B11555;
      11568: goto B11568;
      11574: goto B11574;
      11602: goto B11602;
      11606: goto B11606;
      11639: goto B11639;
      11656: goto B11656;
      11663: goto B11663;
      11667: goto B11667;
      11675: goto B11675;
      11686: goto B11686;
      11691: goto B11691;
      11704: goto B11704;
      11717: goto B11717;
      11722: goto B11722;
      11737: goto B11737;
      11739: goto B11739;
      11747: goto B11747;
      11762: goto B11762;
      11766: goto B11766;
      11772: goto B11772;
      11778: goto B11778;
      11788: goto B11788;
      11796: goto B11796;
      11802: goto B11802;
      11812: goto B11812;
      11818: goto B11818;
      11824: goto B11824;
      11834: goto B11834;
      11843: goto B11843;
      11857: goto B11857;
      11863: goto B11863;
      11875: goto B11875;
      11884: goto B11884;
      11893: goto B11893;
      11898: goto B11898;
      11904: goto B11904;
      11916: goto B11916;
    else D.Trap('invalid continuation') end;
  B11433:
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
    v8 := D.Pool()+737;
    D.ResultWord(v8);
    D.ResultWord(5);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Pool()+739;
    D.Words[D.Check(Int64(v9)+1)] := v11;
    D.RestoreValues(v9);
    D.ResultWord(1);
    PC := 11490;
    D.Invoke(D.Target(3),4);
    Exit;
  B11490:
    D.Release(4);
    v1 := D.Global(9);
    v2 := D.Words[D.Global(11)];
    v3 := D.Pool()+740;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 11504;
    D.Invoke(D.Target(1),1);
    Exit;
  B11504:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 11509;
    D.Enter(4,D.Frame^);
    Exit;
  B11509:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+741;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(11606); goto B11606 end else begin D.Step(11517); goto B11517 end;
  B11517:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Pool()+742;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 11528;
    D.Invoke(D.Target(1),1);
    Exit;
  B11528:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11544); goto B11544 end else begin D.Step(11534); goto B11534 end;
  B11534:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+24;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11544;
    D.Enter(3,D.Frame^);
    Exit;
  B11544:
    D.ResultWord(4);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 11550;
    D.Invoke(D.Target(1),22);
    Exit;
  B11550:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(11574); goto B11574 end else begin D.Step(11555); goto B11555 end;
  B11555:
    v1 := D.Pool()+743;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 11568;
    D.Invoke(D.Target(4),12);
    Exit;
  B11568:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B11574:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+751;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 11602;
    D.Invoke(D.Target(3),4);
    Exit;
  B11602:
    D.Release(3);
    begin D.Step(11663); goto B11663 end;
  B11606:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+752;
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
    PC := 11639;
    D.Invoke(D.Target(3),4);
    Exit;
  B11639:
    D.Release(4);
    v1 := D.Check(D.Frame^+14);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Pool()+754;
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 11656;
    D.Invoke(D.Target(1),2);
    Exit;
  B11656:
    D.Release(1);
    v1 := D.Pool()+26;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 11663;
    D.Enter(4,D.Frame^);
    Exit;
  B11663:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 11667;
    D.Invoke(D.Target(1),18);
    Exit;
  B11667:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := Ord(v1 > 4096);
    if v2=0 then begin D.Step(11691); goto B11691 end else begin D.Step(11675); goto B11675 end;
  B11675:
    v1 := D.Pool()+755;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11686;
    D.Invoke(D.Target(4),12);
    Exit;
  B11686:
    D.ResultWord(165);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B11691:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 11704;
    D.Invoke(D.Target(2),3);
    Exit;
  B11704:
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
    PC := 11717;
    D.Invoke(D.Target(1),34);
    Exit;
  B11717:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 11722;
    D.Enter(4,D.Frame^);
    Exit;
  B11722:
    v1 := D.Check(D.Frame^+16);
    v2 := D.Check(D.Frame^+17);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    D.ResultWord(4);
    PC := 11737;
    D.Invoke(D.Target(2),3);
    Exit;
  B11737:
    PC := 11739;
    D.Enter(90,D.Frame^);
    Exit;
  B11739:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+762;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(11843); goto B11843 end else begin D.Step(11747); goto B11747 end;
  B11747:
    v1 := D.Pool()+763;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 11762;
    D.Invoke(D.Target(10),5);
    Exit;
  B11762:
    D.Release(2);
    PC := 11766;
    D.Enter(85,D.Frame^);
    Exit;
  B11766:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    PC := 11772;
    D.Invoke(D.Target(1),16);
    Exit;
  B11772:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11788); goto B11788 end else begin D.Step(11778); goto B11778 end;
  B11778:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+36;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11788;
    D.Enter(3,D.Frame^);
    Exit;
  B11788:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 11796;
    D.Invoke(D.Target(1),34);
    Exit;
  B11796:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11812); goto B11812 end else begin D.Step(11802); goto B11802 end;
  B11802:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+34;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11812;
    D.Enter(3,D.Frame^);
    Exit;
  B11812:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 11818;
    D.Invoke(D.Target(1),16);
    Exit;
  B11818:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11834); goto B11834 end else begin D.Step(11824); goto B11824 end;
  B11824:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+36;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11834;
    D.Enter(3,D.Frame^);
    Exit;
  B11834:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 11843;
    D.Invoke(D.Target(9),1);
    Exit;
  B11843:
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
    PC := 11857;
    D.Invoke(D.Target(1),35);
    Exit;
  B11857:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11875); goto B11875 end else begin D.Step(11863); goto B11863 end;
  B11863:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+30;
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(127);
    PC := 11875;
    D.Enter(3,D.Frame^);
    Exit;
  B11875:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 11884;
    D.Invoke(D.Target(2),3);
    Exit;
  B11884:
    v1 := D.Check(D.Frame^+16);
    v2 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 11893;
    D.Invoke(D.Target(2),3);
    Exit;
  B11893:
    v1 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    PC := 11898;
    D.Invoke(D.Target(1),3);
    Exit;
  B11898:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11916); goto B11916 end else begin D.Step(11904); goto B11904 end;
  B11904:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+32;
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(127);
    PC := 11916;
    D.Enter(3,D.Frame^);
    Exit;
  B11916:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B11917, B11928, B11938, B11949, B11960, B11971, B11982, B11993, B12003, B12014, B12025, B12036, B12046, B12057, B12068, B12079, B12090, B12101;
  var v1, v2: LongInt;
  begin
    case PC of
      11917: goto B11917;
      11928: goto B11928;
      11938: goto B11938;
      11949: goto B11949;
      11960: goto B11960;
      11971: goto B11971;
      11982: goto B11982;
      11993: goto B11993;
      12003: goto B12003;
      12014: goto B12014;
      12025: goto B12025;
      12036: goto B12036;
      12046: goto B12046;
      12057: goto B12057;
      12068: goto B12068;
      12079: goto B12079;
      12090: goto B12090;
      12101: goto B12101;
    else D.Trap('invalid continuation') end;
  B11917:
    v1 := D.Pool()+774;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11928;
    D.Invoke(D.Target(4),12);
    Exit;
  B11928:
    v1 := D.Pool()+790;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11938;
    D.Invoke(D.Target(4),12);
    Exit;
  B11938:
    v1 := D.Pool()+793;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(66);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11949;
    D.Invoke(D.Target(4),12);
    Exit;
  B11949:
    v1 := D.Pool()+810;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11960;
    D.Invoke(D.Target(4),12);
    Exit;
  B11960:
    v1 := D.Pool()+823;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11971;
    D.Invoke(D.Target(4),12);
    Exit;
  B11971:
    v1 := D.Pool()+832;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11982;
    D.Invoke(D.Target(4),12);
    Exit;
  B11982:
    v1 := D.Pool()+841;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(47);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 11993;
    D.Invoke(D.Target(4),12);
    Exit;
  B11993:
    v1 := D.Pool()+853;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 12003;
    D.Invoke(D.Target(4),12);
    Exit;
  B12003:
    v1 := D.Pool()+854;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(54);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 12014;
    D.Invoke(D.Target(4),12);
    Exit;
  B12014:
    v1 := D.Pool()+868;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 12025;
    D.Invoke(D.Target(4),12);
    Exit;
  B12025:
    v1 := D.Pool()+880;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(44);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 12036;
    D.Invoke(D.Target(4),12);
    Exit;
  B12036:
    v1 := D.Pool()+892;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 12046;
    D.Invoke(D.Target(4),12);
    Exit;
  B12046:
    v1 := D.Pool()+893;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(58);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 12057;
    D.Invoke(D.Target(4),12);
    Exit;
  B12057:
    v1 := D.Pool()+908;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 12068;
    D.Invoke(D.Target(4),12);
    Exit;
  B12068:
    v1 := D.Pool()+921;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(47);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 12079;
    D.Invoke(D.Target(4),12);
    Exit;
  B12079:
    v1 := D.Pool()+933;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 12090;
    D.Invoke(D.Target(4),12);
    Exit;
  B12090:
    v1 := D.Pool()+945;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 12101;
    D.Invoke(D.Target(4),12);
    Exit;
  B12101:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B12102, B12138, B12145, B12147, B12148, B12151, B12160, B12163, B12168, B12177, B12180, B12184, B12191, B12208, B12210, B12212, B12218, B12221, B12223, B12234, B12240, B12264, B12270, B12277, B12279, B12286, B12287, B12289, B12321, B12324, B12326, B12333, B12335, B12342, B12343, B12345, B12377, B12380, B12382, B12389, B12391, B12398, B12399, B12401, B12408, B12429, B12431, B12463, B12466, B12473, B12475, B12492, B12499, B12501, B12510, B12512, B12534, B12537, B12570, B12572, B12579, B12581, B12603, B12605, B12612, B12614, B12621, B12623, B12632, B12634, B12655, B12657, B12689, B12691, B12712, B12714, B12721, B12723, B12756, B12758, B12765, B12767, B12784, B12786, B12793, B12795, B12796;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      12102: goto B12102;
      12138: goto B12138;
      12145: goto B12145;
      12147: goto B12147;
      12148: goto B12148;
      12151: goto B12151;
      12160: goto B12160;
      12163: goto B12163;
      12168: goto B12168;
      12177: goto B12177;
      12180: goto B12180;
      12184: goto B12184;
      12191: goto B12191;
      12208: goto B12208;
      12210: goto B12210;
      12212: goto B12212;
      12218: goto B12218;
      12221: goto B12221;
      12223: goto B12223;
      12234: goto B12234;
      12240: goto B12240;
      12264: goto B12264;
      12270: goto B12270;
      12277: goto B12277;
      12279: goto B12279;
      12286: goto B12286;
      12287: goto B12287;
      12289: goto B12289;
      12321: goto B12321;
      12324: goto B12324;
      12326: goto B12326;
      12333: goto B12333;
      12335: goto B12335;
      12342: goto B12342;
      12343: goto B12343;
      12345: goto B12345;
      12377: goto B12377;
      12380: goto B12380;
      12382: goto B12382;
      12389: goto B12389;
      12391: goto B12391;
      12398: goto B12398;
      12399: goto B12399;
      12401: goto B12401;
      12408: goto B12408;
      12429: goto B12429;
      12431: goto B12431;
      12463: goto B12463;
      12466: goto B12466;
      12473: goto B12473;
      12475: goto B12475;
      12492: goto B12492;
      12499: goto B12499;
      12501: goto B12501;
      12510: goto B12510;
      12512: goto B12512;
      12534: goto B12534;
      12537: goto B12537;
      12570: goto B12570;
      12572: goto B12572;
      12579: goto B12579;
      12581: goto B12581;
      12603: goto B12603;
      12605: goto B12605;
      12612: goto B12612;
      12614: goto B12614;
      12621: goto B12621;
      12623: goto B12623;
      12632: goto B12632;
      12634: goto B12634;
      12655: goto B12655;
      12657: goto B12657;
      12689: goto B12689;
      12691: goto B12691;
      12712: goto B12712;
      12714: goto B12714;
      12721: goto B12721;
      12723: goto B12723;
      12756: goto B12756;
      12758: goto B12758;
      12765: goto B12765;
      12767: goto B12767;
      12784: goto B12784;
      12786: goto B12786;
      12793: goto B12793;
      12795: goto B12795;
      12796: goto B12796;
    else D.Trap('invalid continuation') end;
  B12102:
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
    if v4<>0 then begin D.ResultWord(1); begin D.Step(12145); goto B12145 end end else begin D.Step(12138); goto B12138 end;
  B12138:
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 12145;
    D.Invoke(D.Target(7),3);
    Exit;
  B12145:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12151); goto B12151 end else begin D.Step(12147); goto B12147 end;
  B12147:
    PC := 12148;
    D.Enter(1,D.Frame^);
    Exit;
  B12148:
    D.Finished^ := True;
    Exit;
  B12151:
    v1 := D.Pool()+961;
    v2 := D.Global(17);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 12160;
    D.Invoke(D.Target(7),5);
    Exit;
  B12160:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12168); goto B12168 end else begin D.Step(12163); goto B12163 end;
  B12163:
    D.Words[D.Global(17)] := 512;
    begin D.Step(12168); goto B12168 end;
  B12168:
    v1 := D.Pool()+963;
    v2 := D.Global(13);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 12177;
    D.Invoke(D.Target(7),5);
    Exit;
  B12177:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12184); goto B12184 end else begin D.Step(12180); goto B12180 end;
  B12180:
    v1 := D.ExternalWord(D.Target(9),4);
    D.Words[D.Global(13)] := v1;
    begin D.Step(12184); goto B12184 end;
  B12184:
    D.ResultWord(45);
    D.ResultWord(118);
    PC := 12191;
    D.Invoke(D.Target(7),3);
    Exit;
  B12191:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(7)] := v2;
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(8)] := 4;
    D.ResultWord(45);
    D.ResultWord(48);
    PC := 12208;
    D.Invoke(D.Target(7),3);
    Exit;
  B12208:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12212); goto B12212 end else begin D.Step(12210); goto B12210 end;
  B12210:
    D.Words[D.Global(8)] := 0;
    begin D.Step(12212); goto B12212 end;
  B12212:
    v1 := D.ExternalWord(D.Target(4),7);
    D.ResultWord(v1);
    PC := 12218;
    D.Invoke(D.Target(4),6);
    Exit;
  B12218:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12223); goto B12223 end else begin D.Step(12221); goto B12221 end;
  B12221:
    D.Words[D.Global(7)] := 0;
    begin D.Step(12223); goto B12223 end;
  B12223:
    v1 := D.Global(14);
    v2 := D.ExternalWord(D.Target(14),1);
    v3 := LongInt(Int64(v2) + (10));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 12234;
    D.Invoke(D.Target(1),62);
    Exit;
  B12234:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12270); goto B12270 end else begin D.Step(12240); goto B12240 end;
  B12240:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+964;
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
    PC := 12264;
    D.Invoke(D.Target(4),13);
    Exit;
  B12264:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),4);
    D.Words[D.Global(14)] := v1;
    begin D.Step(12270); goto B12270 end;
  B12270:
    D.ResultWord(45);
    D.ResultWord(98);
    PC := 12277;
    D.Invoke(D.Target(7),3);
    Exit;
  B12277:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12326); goto B12326 end else begin D.Step(12279); goto B12279 end;
  B12279:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(12289); goto B12289 end else begin D.Step(12286); goto B12286 end;
  B12286:
    PC := 12287;
    D.Enter(1,D.Frame^);
    Exit;
  B12287:
    begin D.Step(12321); goto B12321 end;
  B12289:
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
    PC := 12321;
    D.Enter(86,D.Frame^);
    Exit;
  B12321:
    D.Finished^ := True;
    Exit;
  B12324:
    begin D.Step(12466); goto B12466 end;
  B12326:
    D.ResultWord(45);
    D.ResultWord(66);
    PC := 12333;
    D.Invoke(D.Target(7),3);
    Exit;
  B12333:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12382); goto B12382 end else begin D.Step(12335); goto B12335 end;
  B12335:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(12345); goto B12345 end else begin D.Step(12342); goto B12342 end;
  B12342:
    PC := 12343;
    D.Enter(1,D.Frame^);
    Exit;
  B12343:
    begin D.Step(12377); goto B12377 end;
  B12345:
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
    PC := 12377;
    D.Enter(87,D.Frame^);
    Exit;
  B12377:
    D.Finished^ := True;
    Exit;
  B12380:
    begin D.Step(12466); goto B12466 end;
  B12382:
    D.ResultWord(45);
    D.ResultWord(73);
    PC := 12389;
    D.Invoke(D.Target(7),3);
    Exit;
  B12389:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12466); goto B12466 end else begin D.Step(12391); goto B12391 end;
  B12391:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(12401); goto B12401 end else begin D.Step(12398); goto B12398 end;
  B12398:
    PC := 12399;
    D.Enter(1,D.Frame^);
    Exit;
  B12399:
    begin D.Step(12463); goto B12463 end;
  B12401:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(12431); goto B12431 end else begin D.Step(12408); goto B12408 end;
  B12408:
    v1 := D.Pool()+977;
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
    PC := 12429;
    D.Enter(88,D.Frame^);
    Exit;
  B12429:
    begin D.Step(12463); goto B12463 end;
  B12431:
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
    PC := 12463;
    D.Enter(88,D.Frame^);
    Exit;
  B12463:
    D.Finished^ := True;
    Exit;
  B12466:
    D.ResultWord(45);
    D.ResultWord(109);
    PC := 12473;
    D.Invoke(D.Target(7),3);
    Exit;
  B12473:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12492); goto B12492 end else begin D.Step(12475); goto B12475 end;
  B12475:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 12492;
    D.Enter(16,D.Frame^);
    Exit;
  B12492:
    D.ResultWord(45);
    D.ResultWord(99);
    PC := 12499;
    D.Invoke(D.Target(7),3);
    Exit;
  B12499:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12572); goto B12572 end else begin D.Step(12501); goto B12501 end;
  B12501:
    v1 := D.Pool()+978;
    v2 := D.Global(33);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 12510;
    D.Invoke(D.Target(7),4);
    Exit;
  B12510:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12537); goto B12537 end else begin D.Step(12512); goto B12512 end;
  B12512:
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
    PC := 12534;
    D.Enter(34,D.Frame^);
    Exit;
  B12534:
    begin D.Step(12796); goto B12796 end;
  B12537:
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
    PC := 12570;
    D.Enter(34,D.Frame^);
    Exit;
  B12570:
    begin D.Step(12796); goto B12796 end;
  B12572:
    D.ResultWord(45);
    D.ResultWord(114);
    PC := 12579;
    D.Invoke(D.Target(7),3);
    Exit;
  B12579:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12605); goto B12605 end else begin D.Step(12581); goto B12581 end;
  B12581:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    v7 := D.Pool()+979;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 12603;
    D.Enter(34,D.Frame^);
    Exit;
  B12603:
    begin D.Step(12796); goto B12796 end;
  B12605:
    D.ResultWord(45);
    D.ResultWord(82);
    PC := 12612;
    D.Invoke(D.Target(7),3);
    Exit;
  B12612:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12714); goto B12714 end else begin D.Step(12614); goto B12614 end;
  B12614:
    D.ResultWord(45);
    D.ResultWord(102);
    PC := 12621;
    D.Invoke(D.Target(7),3);
    Exit;
  B12621:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12691); goto B12691 end else begin D.Step(12623); goto B12623 end;
  B12623:
    v1 := D.Pool()+980;
    v2 := D.Global(33);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 12632;
    D.Invoke(D.Target(7),4);
    Exit;
  B12632:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12657); goto B12657 end else begin D.Step(12634); goto B12634 end;
  B12634:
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
    PC := 12655;
    D.Enter(84,D.Frame^);
    Exit;
  B12655:
    begin D.Step(12796); goto B12796 end;
  B12657:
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
    PC := 12689;
    D.Enter(84,D.Frame^);
    Exit;
  B12689:
    begin D.Step(12796); goto B12796 end;
  B12691:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    v7 := D.Pool()+981;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 12712;
    D.Enter(84,D.Frame^);
    Exit;
  B12712:
    begin D.Step(12796); goto B12796 end;
  B12714:
    D.ResultWord(45);
    D.ResultWord(101);
    PC := 12721;
    D.Invoke(D.Target(7),3);
    Exit;
  B12721:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12758); goto B12758 end else begin D.Step(12723); goto B12723 end;
  B12723:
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
    PC := 12756;
    D.Enter(34,D.Frame^);
    Exit;
  B12756:
    begin D.Step(12796); goto B12796 end;
  B12758:
    D.ResultWord(45);
    D.ResultWord(108);
    PC := 12765;
    D.Invoke(D.Target(7),3);
    Exit;
  B12765:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12786); goto B12786 end else begin D.Step(12767); goto B12767 end;
  B12767:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 12784;
    D.Enter(35,D.Frame^);
    Exit;
  B12784:
    begin D.Step(12796); goto B12796 end;
  B12786:
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 12793;
    D.Invoke(D.Target(7),3);
    Exit;
  B12793:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12796); goto B12796 end else begin D.Step(12795); goto B12795 end;
  B12795:
    PC := 12796;
    D.Enter(1,D.Frame^);
    Exit;
  B12796:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    364..371: Routine2;
    373..429: Routine3;
    430..449: Routine4;
    450..489: Routine5;
    505..551: Routine6;
    559..582: Routine7;
    584..1091: Routine9;
    1092..1112: Routine8;
    1113..1238: Routine10;
    1248..1294: Routine11;
    1299..1328: Routine13;
    1330..1504: Routine12;
    1509..1592: Routine15;
    1593..1839: Routine14;
    1840..2104: Routine16;
    2105..2119: Routine17;
    2120..2138: Routine18;
    2139..2158: Routine19;
    2159..2240: Routine20;
    2241..2241: Routine21;
    2291..2395: Routine22;
    2396..2419: Routine23;
    2420..2446: Routine24;
    2447..2582: Routine25;
    2583..2696: Routine26;
    2697..2756: Routine27;
    2757..3013: Routine28;
    3014..3376: Routine29;
    3377..3972: Routine30;
    3973..4090: Routine31;
    4094..4197: Routine32;
    4203..4486: Routine33;
    4487..4711: Routine34;
    4712..4838: Routine36;
    4841..4930: Routine37;
    4933..5442: Routine35;
    5443..5452: Routine38;
    5478..5505: Routine39;
    5506..5529: Routine41;
    5530..5549: Routine42;
    5570..5591: Routine43;
    5606..5652: Routine40;
    5662..5716: Routine44;
    5717..5824: Routine46;
    5825..6498: Routine45;
    6501..6595: Routine47;
    6596..6648: Routine48;
    6649..6888: Routine49;
    6889..6975: Routine50;
    6976..7081: Routine51;
    7082..7156: Routine52;
    7157..7189: Routine54;
    7190..7255: Routine55;
    7256..7294: Routine56;
    7295..7330: Routine57;
    7331..7398: Routine58;
    7399..7485: Routine59;
    7486..7518: Routine60;
    7521..7568: Routine61;
    7569..7664: Routine62;
    7665..7707: Routine63;
    7710..7766: Routine64;
    7769..7904: Routine65;
    7906..7938: Routine66;
    7940..7985: Routine67;
    7990..8072: Routine68;
    8073..8185: Routine70;
    8186..8245: Routine69;
    8247..8314: Routine71;
    8315..8360: Routine72;
    8361..8398: Routine73;
    8402..8408: Routine75;
    8449..8586: Routine76;
    8588..9054: Routine77;
    9056..9098: Routine78;
    9099..9377: Routine79;
    9378..9409: Routine74;
    9410..9503: Routine80;
    9508..9603: Routine81;
    9608..9675: Routine82;
    9676..10090: Routine53;
    10091..10185: Routine83;
    10186..10340: Routine84;
    10341..10392: Routine85;
    10393..10788: Routine86;
    10789..11125: Routine87;
    11126..11155: Routine89;
    11171..11430: Routine90;
    11433..11916: Routine88;
    11917..12101: Routine1;
    12102..12796: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

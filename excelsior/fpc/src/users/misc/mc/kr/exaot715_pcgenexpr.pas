unit ExAot715_pcGenExpr;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from kr/pcGenExpr.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init715(var Image: TCodeModule);
procedure Run715(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init715(var Image: TCodeModule);
  const DataBytes: array[0..5715] of Byte = (
    112,99,71,101,110,69,120,112,114,0,0,0,117,110,100,101,102,105,110,101,100,32,101,114,114,111,114,44,32,99,111,109,
    112,105,108,97,116,105,111,110,32,102,97,117,108,116,0,0,117,110,114,101,97,108,105,122,101,100,44,32,99,111,109,112,
    105,108,97,116,105,111,110,32,102,97,117,108,116,0,0,0,105,110,99,111,109,112,97,116,105,98,108,101,32,116,121,112,
    101,115,0,0,110,117,109,101,114,105,99,32,111,118,101,114,102,108,111,119,32,40,37,36,50,104,104,41,0,0,0,0,
    109,117,115,116,32,98,101,32,99,111,110,115,116,97,110,116,0,0,0,0,99,97,110,32,110,111,116,32,108,111,97,100,
    32,118,97,108,117,101,32,111,110,32,115,116,97,99,107,0,112,97,114,97,109,32,116,121,112,101,32,61,32,78,73,76,
    0,0,0,0,116,111,111,32,109,97,110,121,32,112,114,111,99,101,100,117,114,101,115,0,116,111,111,32,109,97,110,121,
    32,109,111,100,117,108,101,115,0,0,0,0,42,6,0,0,81,6,0,0,42,6,0,0,81,6,0,0,81,6,0,0,
    46,6,0,0,81,6,0,0,81,6,0,0,81,6,0,0,81,6,0,0,81,6,0,0,81,6,0,0,81,6,0,0,
    81,6,0,0,81,6,0,0,81,6,0,0,81,6,0,0,81,6,0,0,81,6,0,0,81,6,0,0,81,6,0,0,
    81,6,0,0,81,6,0,0,81,6,0,0,81,6,0,0,81,6,0,0,81,6,0,0,81,6,0,0,81,6,0,0,
    42,6,0,0,42,6,0,0,81,6,0,0,42,6,0,0,81,6,0,0,42,6,0,0,81,6,0,0,42,6,0,0,
    42,6,0,0,42,6,0,0,42,6,0,0,42,6,0,0,81,6,0,0,81,6,0,0,81,6,0,0,42,6,0,0,
    42,6,0,0,42,6,0,0,42,6,0,0,42,6,0,0,42,6,0,0,42,6,0,0,42,6,0,0,42,6,0,0,
    42,6,0,0,42,6,0,0,42,6,0,0,42,6,0,0,42,6,0,0,42,6,0,0,42,6,0,0,42,6,0,0,
    42,6,0,0,42,6,0,0,42,6,0,0,42,6,0,0,42,6,0,0,42,6,0,0,42,6,0,0,81,6,0,0,
    81,6,0,0,81,6,0,0,81,6,0,0,81,6,0,0,42,6,0,0,156,6,0,0,152,6,0,0,156,6,0,0,
    156,6,0,0,156,6,0,0,156,6,0,0,154,6,0,0,150,6,0,0,179,6,0,0,179,6,0,0,179,6,0,0,
    179,6,0,0,179,6,0,0,158,6,0,0,158,6,0,0,158,6,0,0,179,6,0,0,156,6,0,0,109,117,115,116,
    32,98,101,32,115,99,97,108,97,114,32,111,114,32,115,101,116,0,0,0,98,7,0,0,177,7,0,0,177,7,0,0,
    177,7,0,0,177,7,0,0,114,7,0,0,110,7,0,0,160,7,0,0,124,7,0,0,142,7,0,0,118,7,0,0,
    177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,
    177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,164,7,0,0,170,7,0,0,177,7,0,0,
    177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,
    177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,
    177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,
    177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,
    177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,177,7,0,0,104,7,0,0,109,117,115,116,
    32,98,101,32,115,99,97,108,97,114,32,111,114,32,115,101,116,0,0,0,227,7,0,0,89,8,0,0,89,8,0,0,
    89,8,0,0,89,8,0,0,243,7,0,0,239,7,0,0,71,8,0,0,31,8,0,0,51,8,0,0,24,8,0,0,
    89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,
    89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,76,8,0,0,82,8,0,0,89,8,0,0,
    89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,
    89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,
    89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,
    89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,
    89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,89,8,0,0,233,7,0,0,109,117,115,116,
    32,98,101,32,97,114,114,97,121,0,0,0,109,117,115,116,32,98,101,32,97,114,114,97,121,0,0,0,149,8,0,0,
    157,8,0,0,149,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,
    157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,136,8,0,0,142,8,0,0,
    157,8,0,0,142,8,0,0,157,8,0,0,136,8,0,0,142,8,0,0,142,8,0,0,157,8,0,0,157,8,0,0,
    157,8,0,0,149,8,0,0,149,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,
    157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,
    157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,
    157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,
    157,8,0,0,157,8,0,0,157,8,0,0,157,8,0,0,149,8,0,0,149,8,0,0,157,8,0,0,157,8,0,0,
    157,8,0,0,149,8,0,0,149,8,0,0,109,117,115,116,32,98,101,32,97,114,114,97,121,0,0,0,109,117,115,116,
    32,98,101,32,97,114,114,97,121,0,0,0,212,8,0,0,219,8,0,0,228,8,0,0,43,9,0,0,43,9,0,0,
    43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,
    43,9,0,0,43,9,0,0,206,8,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,206,8,0,0,
    43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,212,8,0,0,212,8,0,0,43,9,0,0,
    43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,
    43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,
    43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,
    43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,43,9,0,0,
    228,8,0,0,228,8,0,0,43,9,0,0,43,9,0,0,43,9,0,0,228,8,0,0,212,8,0,0,110,117,109,101,
    114,105,99,32,111,118,101,114,102,108,111,119,0,0,0,0,105,108,108,101,103,97,108,32,111,112,101,114,97,110,100,32,
    102,111,114,32,76,69,78,0,170,9,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,123,9,0,0,
    105,9,0,0,96,9,0,0,248,9,0,0,248,9,0,0,112,9,0,0,105,10,0,0,105,10,0,0,163,9,0,0,
    105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,163,9,0,0,105,10,0,0,105,10,0,0,105,10,0,0,
    105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,
    105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,
    105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,
    105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,
    105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,105,10,0,0,170,9,0,0,170,9,0,0,105,10,0,0,
    105,10,0,0,105,10,0,0,170,9,0,0,8,11,0,0,169,11,0,0,8,11,0,0,183,11,0,0,183,11,0,0,
    183,11,0,0,183,11,0,0,4,11,0,0,4,11,0,0,4,11,0,0,4,11,0,0,4,11,0,0,4,11,0,0,
    4,11,0,0,121,11,0,0,14,11,0,0,159,11,0,0,159,11,0,0,4,11,0,0,121,11,0,0,121,11,0,0,
    159,11,0,0,4,11,0,0,121,11,0,0,4,11,0,0,4,11,0,0,163,11,0,0,163,11,0,0,183,11,0,0,
    183,11,0,0,183,11,0,0,183,11,0,0,163,11,0,0,183,11,0,0,183,11,0,0,183,11,0,0,183,11,0,0,
    183,11,0,0,163,11,0,0,183,11,0,0,183,11,0,0,183,11,0,0,183,11,0,0,183,11,0,0,183,11,0,0,
    183,11,0,0,183,11,0,0,183,11,0,0,183,11,0,0,183,11,0,0,183,11,0,0,183,11,0,0,183,11,0,0,
    183,11,0,0,183,11,0,0,183,11,0,0,183,11,0,0,183,11,0,0,183,11,0,0,183,11,0,0,183,11,0,0,
    163,11,0,0,163,11,0,0,183,11,0,0,183,11,0,0,183,11,0,0,163,11,0,0,8,11,0,0,130,12,0,0,
    101,13,0,0,130,12,0,0,109,13,0,0,109,13,0,0,109,13,0,0,109,13,0,0,16,12,0,0,126,12,0,0,
    50,12,0,0,60,12,0,0,54,12,0,0,45,12,0,0,45,12,0,0,135,12,0,0,142,12,0,0,254,12,0,0,
    254,12,0,0,45,12,0,0,3,13,0,0,147,12,0,0,254,12,0,0,45,12,0,0,3,13,0,0,45,12,0,0,
    45,12,0,0,8,13,0,0,8,13,0,0,109,13,0,0,109,13,0,0,109,13,0,0,109,13,0,0,101,13,0,0,
    109,13,0,0,109,13,0,0,109,13,0,0,109,13,0,0,109,13,0,0,101,13,0,0,109,13,0,0,109,13,0,0,
    109,13,0,0,109,13,0,0,109,13,0,0,109,13,0,0,109,13,0,0,109,13,0,0,109,13,0,0,109,13,0,0,
    109,13,0,0,109,13,0,0,109,13,0,0,109,13,0,0,109,13,0,0,109,13,0,0,109,13,0,0,109,13,0,0,
    109,13,0,0,109,13,0,0,109,13,0,0,109,13,0,0,40,13,0,0,15,13,0,0,109,13,0,0,109,13,0,0,
    109,13,0,0,101,13,0,0,130,12,0,0,157,13,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,
    31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,
    31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,
    31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,
    31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,
    31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,
    31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,
    31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,31,14,0,0,157,13,0,0,157,13,0,0,
    31,14,0,0,31,14,0,0,31,14,0,0,157,13,0,0,174,14,0,0,79,15,0,0,79,15,0,0,79,15,0,0,
    79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,
    79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,
    79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,
    79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,
    79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,
    79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,
    79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,79,15,0,0,174,14,0,0,
    174,14,0,0,79,15,0,0,79,15,0,0,79,15,0,0,174,14,0,0,146,15,0,0,62,16,0,0,62,16,0,0,
    62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,
    62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,
    62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,
    62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,
    62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,
    62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,
    62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,62,16,0,0,
    146,15,0,0,146,15,0,0,62,16,0,0,62,16,0,0,62,16,0,0,146,15,0,0,99,97,108,108,94,46,108,61,
    78,73,76,0,102,117,110,99,32,99,97,108,108,94,46,100,119,61,78,73,76,0,0,0,109,117,115,116,32,98,101,32,
    112,114,111,99,101,100,117,114,101,0,0,0,110,101,119,94,46,100,119,35,112,114,111,99,101,100,117,114,101,0,0,0,
    105,108,108,101,103,97,108,32,98,97,115,101,32,115,105,122,101,0,0,0,109,117,115,116,32,98,101,32,100,121,110,97,
    114,114,32,111,114,32,112,111,105,110,116,101,114,0,0,0,110,101,119,94,46,100,119,35,112,114,111,99,101,100,117,114,
    101,0,0,0,105,108,108,101,103,97,108,32,98,97,115,101,32,115,105,122,101,0,0,0,103,101,110,32,114,101,115,105,
    122,101,58,32,109,117,115,116,32,98,101,32,100,121,110,97,114,114,0,0,110,101,119,94,46,100,119,35,112,114,111,99,
    101,100,117,114,101,0,0,0,105,108,108,101,103,97,108,32,98,97,115,101,32,115,105,122,101,0,0,0,109,117,115,116,
    32,98,101,32,100,121,110,97,114,114,32,111,114,32,112,111,105,110,116,101,114,0,0,0,198,22,0,0,195,23,0,0,
    59,22,0,0,71,23,0,0,16,25,0,0,31,26,0,0,158,24,0,0,157,25,0,0,168,26,0,0,145,27,0,0,
    145,27,0,0,29,27,0,0,46,28,0,0,171,28,0,0,171,28,0,0,72,28,0,0,63,30,0,0,44,31,0,0,
    44,31,0,0,188,30,0,0,166,32,0,0,80,33,0,0,179,33,0,0,186,33,0,0,193,33,0,0,200,33,0,0,
    165,33,0,0,172,33,0,0,213,32,0,0,221,32,0,0,229,32,0,0,237,32,0,0,197,32,0,0,205,32,0,0,
    109,117,115,116,32,98,101,32,115,101,116,0,121,36,0,0,126,36,0,0,126,36,0,0,126,36,0,0,121,36,0,0,
    121,36,0,0,121,36,0,0,156,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,
    197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,
    197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,
    197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,
    197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,
    197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,
    197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,
    197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,197,36,0,0,156,36,0,0,156,36,0,0,197,36,0,0,
    197,36,0,0,197,36,0,0,156,36,0,0,114,97,110,103,101,32,99,104,101,99,107,32,118,105,111,108,97,116,105,111,
    110,0,0,0,108,111,97,100,95,114,97,110,103,101,95,99,104,101,99,107,44,32,105,108,108,101,103,97,108,32,116,121,
    112,101,0,0,66,38,0,0,66,38,0,0,72,38,0,0,66,38,0,0,66,38,0,0,66,38,0,0,66,38,0,0,
    66,38,0,0,66,38,0,0,103,101,110,32,108,111,97,100,105,110,103,32,102,97,105,108,101,100,0,0,113,39,0,0,
    222,38,0,0,222,38,0,0,222,38,0,0,35,41,0,0,35,41,0,0,222,38,0,0,35,41,0,0,35,41,0,0,
    35,41,0,0,35,41,0,0,35,41,0,0,35,41,0,0,35,41,0,0,35,41,0,0,35,41,0,0,35,41,0,0,
    35,41,0,0,35,41,0,0,35,41,0,0,35,41,0,0,35,41,0,0,35,41,0,0,35,41,0,0,35,41,0,0,
    35,41,0,0,35,41,0,0,35,41,0,0,35,41,0,0,35,41,0,0,181,39,0,0,187,39,0,0,35,41,0,0,
    141,39,0,0,134,39,0,0,167,39,0,0,199,39,0,0,148,39,0,0,154,39,0,0,160,39,0,0,192,39,0,0,
    206,39,0,0,113,40,0,0,127,39,0,0,120,39,0,0,247,39,0,0,4,40,0,0,17,40,0,0,30,40,0,0,
    43,40,0,0,56,40,0,0,120,40,0,0,69,40,0,0,89,40,0,0,79,40,0,0,130,40,0,0,140,40,0,0,
    150,40,0,0,160,40,0,0,170,40,0,0,180,40,0,0,190,40,0,0,222,38,0,0,222,38,0,0,224,40,0,0,
    1,41,0,0,174,39,0,0,222,38,0,0,222,38,0,0,35,41,0,0,35,41,0,0,35,41,0,0,35,41,0,0,
    35,41,0,0,55,39,0,0,105,108,108,101,103,97,108,32,115,105,122,101,0,0,0,0,98,98,108,116,32,45,32,117,
    110,114,101,97,108,105,122,101,100,0,0,0,97,115,115,105,103,110,58,32,115,116,107,32,35,32,48,0,109,117,115,116,
    32,98,101,32,115,101,116,0,114,97,110,103,101,32,99,104,101,99,107,32,118,105,111,108,97,116,105,111,110,0,0,0,
    114,101,99,111,114,100,32,102,105,101,108,100,32,109,117,115,116,32,104,97,118,101,32,99,111,110,115,116,97,110,116,32,
    115,105,122,101,0,0,0,0,109,117,115,116,32,98,101,32,118,97,114,105,97,98,108,101,0,0,0,0,99,97,115,101,
    32,119,105,116,104,111,117,116,32,101,108,115,101,0,0,0,99,97,115,101,32,108,97,98,101,108,115,32,109,117,115,116,
    32,98,101,32,99,111,110,115,116,97,110,116,0,0,0,0,99,97,115,101,32,108,97,98,101,108,115,32,109,117,115,116,
    32,98,101,32,99,111,110,115,116,97,110,116,0,0,0,0,108,97,98,101,108,32,97,108,114,101,97,100,121,32,101,120,
    105,115,116,0,116,111,111,32,108,97,114,103,101,32,108,97,98,101,108,115,32,114,97,110,103,101,0,0,105,110,108,105,
    110,101,32,111,110,108,121,32,102,111,114,32,99,111,100,101,0,0,0,0,109,117,115,116,32,98,101,32,99,111,110,115,
    116,97,110,116,0,0,0,0,109,117,115,116,32,98,101,32,105,110,32,114,97,110,103,101,32,48,46,46,50,53,53,0,
    112,114,111,103,114,97,109,95,99,104,101,99,107,32,109,117,115,116,32,98,101,32,99,111,110,115,116,97,110,116,0,0,
    115,111,109,101,116,104,105,110,103,32,119,114,111,110,103,0,105,108,108,101,103,97,108,32,104,97,108,116,32,110,117,109,
    98,101,114,0,127,59,0,0,134,59,0,0,141,59,0,0,195,60,0,0,185,60,0,0,185,60,0,0,253,59,0,0,
    2,60,0,0,40,60,0,0,66,60,0,0,195,60,0,0,195,60,0,0,195,60,0,0,136,60,0,0,141,60,0,0,
    195,60,0,0,195,60,0,0,195,60,0,0,195,60,0,0,195,60,0,0,185,60,0,0,195,60,0,0,71,60,0,0,
    195,60,0,0,195,60,0,0,195,60,0,0,76,60,0,0,195,60,0,0,81,60,0,0,185,60,0,0,185,60,0,0,
    185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,
    185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,
    185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,
    185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,
    185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,185,60,0,0,
    48,60,0,0,146,60,0,0,154,60,0,0,17,60,0,0,35,60,0,0,86,60,0,0,185,60,0,0,92,60,0,0,
    97,60,0,0,102,60,0,0,107,60,0,0,44,60,0,0,112,60,0,0,118,60,0,0,185,60,0,0,185,60,0,0,
    124,60,0,0,130,60,0,0,12,60,0,0,164,60,0,0,159,60,0,0,169,60,0,0,179,60,0,0,174,60,0,0,
    198,63,0,0,18,2,0,0,204,2,0,0,148,1,0,0,198,1,0,0,6,6,0,0,104,3,0,0,219,3,0,0,
    242,3,0,0,172,38,0,0,79,36,0,0,62,7,0,0,188,7,0,0,224,10,0,0,229,11,0,0,46,41,0,0,
    63,63,0,0,93,2,0,0,120,2,0,0,170,2,0,0,186,2,0,0,28,3,0,0,76,3,0,0,92,3,0,0,
    3,4,0,0,102,4,0,0,4,5,0,0,214,5,0,0,95,6,0,0,181,6,0,0,212,6,0,0,243,6,0,0,
    0,7,0,0,100,8,0,0,167,8,0,0,53,9,0,0,116,10,0,0,194,11,0,0,220,49,0,0,109,15,0,0,
    120,13,0,0,131,14,0,0,35,14,0,0,131,36,0,0,152,17,0,0,66,16,0,0,246,18,0,0,58,20,0,0,
    8,21,0,0,10,22,0,0,66,24,0,0,109,24,0,0,120,26,0,0,25,28,0,0,201,28,0,0,8,29,0,0,
    113,29,0,0,13,30,0,0,194,31,0,0,111,32,0,0,71,34,0,0,3,35,0,0,99,35,0,0,195,35,0,0,
    201,36,0,0,42,38,0,0,100,38,0,0,137,38,0,0,155,42,0,0,64,44,0,0,121,44,0,0,123,45,0,0,
    228,59,0,0,54,46,0,0,132,46,0,0,188,46,0,0,18,49,0,0,34,48,0,0,182,48,0,0,134,48,0,0,
    38,49,0,0,133,49,0,0,90,49,0,0,246,49,0,0,33,53,0,0,206,53,0,0,43,54,0,0,241,55,0,0,
    91,54,0,0,127,55,0,0,133,57,0,0,63,57,0,0,183,57,0,0,153,58,0,0,51,59,0,0,87,59,0,0,
    167,59,0,0,221,60,0,0,133,61,0,0,86,61,0,0,203,62,0,0);

  begin with Image do begin
    Name := 'pcGenExpr'; Path := Name+'.pas';
    Pool := 1328; Procs := 101; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 19; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 714;
    Imports[1].Target := 713;
    Imports[2].Target := 234;
    Imports[3].Target := 231;
    Imports[4].Target := 226;
    Imports[5].Target := 55;
    Imports[6].Target := 862;
    Imports[7].Target := 227;
  end end;

procedure Run715(var PC: Integer; const D: TDirectContext);
  procedure Routine3;
  label B404;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      404: goto B404;
    else D.Trap('invalid continuation') end;
  B404:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(8),8);
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.ExternalWord(D.Target(8),21);
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.ExternalWord(D.Target(8),22);
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.ExternalWord(D.Target(8),23);
    D.Words[D.Check(Int64(v10)+5)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.ExternalWord(D.Target(8),24);
    D.Words[D.Check(Int64(v12)+6)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.ExternalWord(D.Target(8),5);
    D.Words[D.Check(Int64(v14)+7)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v16)+8)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.ExternalWord(D.Target(7),5);
    D.Words[D.Check(Int64(v18)+9)] := v19;
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.ExternalWord(D.Target(7),6);
    D.Words[D.Check(Int64(v20)+10)] := v21;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B454;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      454: goto B454;
    else D.Trap('invalid continuation') end;
  B454:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.ExternalAddress(D.Target(7),4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.ExternalAddress(D.Target(8),8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.ExternalAddress(D.Target(8),21)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.Words[D.ExternalAddress(D.Target(8),22)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    D.Words[D.ExternalAddress(D.Target(8),23)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    D.Words[D.ExternalAddress(D.Target(8),24)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    D.Words[D.ExternalAddress(D.Target(8),5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+8)];
    D.Words[D.Global(8)] := v17;
    if v17=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v17)+0)] := 2147483520;
    v18 := D.Words[D.Global(8)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v18)+1)] := 2147483520;
    v19 := D.Words[D.Global(8)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v19)+2)] := 0;
    v20 := D.Words[D.Global(8)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := LongInt(Int64(v20) + (3));
    v22 := LongInt(Int64(v21) + (1));
    v23 := -(1);
    D.Words[D.Check(Int64(v22)+0)] := v23;
    D.Words[D.Check(Int64(v21)+0)] := 2147483520;
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(Int64(v24)+9)];
    D.Words[D.ExternalAddress(D.Target(7),5)] := v25;
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := D.Words[D.Check(Int64(v26)+10)];
    D.Words[D.ExternalAddress(D.Target(7),6)] := v27;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B530, B540, B547, B552, B554, B572, B576, B598, B600, B604;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      530: goto B530;
      540: goto B540;
      547: goto B547;
      552: goto B552;
      554: goto B554;
      572: goto B572;
      576: goto B576;
      598: goto B598;
      600: goto B600;
      604: goto B604;
    else D.Trap('invalid continuation') end;
  B530:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(552); goto B552 end end else begin D.Step(540); goto B540 end;
  B540:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(552); goto B552 end end else begin D.Step(547); goto B547 end;
  B547:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(552); goto B552 end;
  B552:
    v1 := D.Argument();
    if v1=0 then begin D.Step(576); goto B576 end else begin D.Step(554); goto B554 end;
  B554:
    v1 := D.Words[D.Global(6)];
    v2 := SarLongInt(v1,12 and 31);
    D.Store(v2);
    v3 := D.Words[D.Global(6)];
    v4 := v3 and (4095);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.ExternalWord(D.Target(1),10);
    D.Store(v9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 572;
    D.IndirectCall();
    Exit;
  B572:
    D.Release(1);
    begin D.Step(600); goto B600 end;
  B576:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := SarLongInt(v2,12 and 31);
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := v5 and (4095);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.ExternalWord(D.Target(1),10);
    D.Store(v11);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 598;
    D.IndirectCall();
    Exit;
  B598:
    D.Release(1);
    begin D.Step(600); goto B600 end;
  B600:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B604:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B605, B622, B625;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      605: goto B605;
      622: goto B622;
      625: goto B625;
    else D.Trap('invalid continuation') end;
  B605:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Mask^;
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := v1 and not (v2);
    D.Mask^ := v3;
    v4 := D.Words[D.Check(D.Frame^+2)];
    v5 := Ord((Cardinal(30)<32) and Odd(Cardinal(v4) shr (30 and 31)));
    if v5=0 then begin D.Step(625); goto B625 end else begin D.Step(622); goto B622 end;
  B622:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v1;
    begin D.Step(625); goto B625 end;
  B625:
    v1 := D.ProcessBase^;
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+6)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B632, B657, B660, B663, B679, B681;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      632: goto B632;
      657: goto B657;
      660: goto B660;
      663: goto B663;
      679: goto B679;
      681: goto B681;
    else D.Trap('invalid continuation') end;
  B632:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.ProcessBase^;
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Mask^;
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v5 := v3 or (v4);
    D.Mask^ := v5;
    v6 := D.Words[D.Check(D.Frame^+2)];
    v7 := Ord((Cardinal(30)<32) and Odd(Cardinal(v6) shr (30 and 31)));
    if v7=0 then begin D.Step(660); goto B660 end else begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Mask^;
    D.Words[D.Check(D.Frame^+3)] := v1;
    begin D.Step(660); goto B660 end;
  B660:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(681); goto B681 end else begin D.Step(663); goto B663 end;
  B663:
    v1 := D.Pool()+25;
    v2 := D.Reserve(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 679;
    D.Enter(1,D.Frame^);
    Exit;
  B679:
    D.Release(1);
    begin D.Step(681); goto B681 end;
  B681:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B682, B687, B697;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      682: goto B682;
      687: goto B687;
      697: goto B697;
    else D.Trap('invalid continuation') end;
  B682:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=0 then begin D.Step(697); goto B697 end else begin D.Step(687); goto B687 end;
  B687:
    v1 := D.Pool()+32;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 697;
    D.Enter(1,D.Frame^);
    Exit;
  B697:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B698, B705, B715;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      698: goto B698;
      705: goto B705;
      715: goto B715;
    else D.Trap('invalid continuation') end;
  B698:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(715); goto B715 end else begin D.Step(705); goto B705 end;
  B705:
    v1 := D.Pool()+37;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 715;
    D.Enter(1,D.Frame^);
    Exit;
  B715:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B716, B727;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      716: goto B716;
      727: goto B727;
    else D.Trap('invalid continuation') end;
  B716:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 727;
    D.Invoke(D.Target(4),8);
    Exit;
  B727:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+5)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+6)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (3));
    v8 := LongInt(Int64(v7) + (1));
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v10)+7)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v13)+8)] := 0;
    v14 := D.Words[D.Check(D.Frame^+4)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v14)+11)] := 0;
    v15 := D.Words[D.Check(D.Frame^+4)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v15)+12)] := 0;
    v16 := D.Words[D.Check(D.Frame^+4)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v16)+10)] := 0;
    v17 := D.Words[D.Check(D.Frame^+4)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v17)+13)] := 2147483520;
    v18 := D.Words[D.Check(D.Frame^+4)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v18)+14)] := 0;
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v19);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B796, B807;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      796: goto B796;
      807: goto B807;
    else D.Trap('invalid continuation') end;
  B796:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 807;
    D.Invoke(D.Target(4),8);
    Exit;
  B807:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>92) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+4)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+3)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+6)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+5)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v7)+7)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+0)] := 0;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v9)+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B844, B849, B859;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      844: goto B844;
      849: goto B849;
      859: goto B859;
    else D.Trap('invalid continuation') end;
  B844:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(859); goto B859 end else begin D.Step(849); goto B849 end;
  B849:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(7),4);
    v3 := D.Words[D.Global(8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+8)] := v5;
    begin D.Step(859); goto B859 end;
  B859:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B860, B863;
  var v1, v2: LongInt;
  begin
    case PC of
      860: goto B860;
      863: goto B863;
    else D.Trap('invalid continuation') end;
  B860:
    v1 := D.Argument();
    D.Store(v1);
    PC := 863;
    D.Enter(22,D.Frame^);
    Exit;
  B863:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(8)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Check(Int64(v1)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B872, B887, B892, B893, B895, B900, B907, B913, B919, B929, B931, B936, B949, B956, B959, B964, B980, B986;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      872: goto B872;
      887: goto B887;
      892: goto B892;
      893: goto B893;
      895: goto B895;
      900: goto B900;
      907: goto B907;
      913: goto B913;
      919: goto B919;
      929: goto B929;
      931: goto B931;
      936: goto B936;
      949: goto B949;
      956: goto B956;
      959: goto B959;
      964: goto B964;
      980: goto B980;
      986: goto B986;
    else D.Trap('invalid continuation') end;
  B872:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.ExternalWord(D.Target(7),6);
    v6 := Ord(v5 > 8);
    if v6=0 then begin D.Step(893); goto B893 end else begin D.Step(887); goto B887 end;
  B887:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 892;
    D.IndirectCall();
    Exit;
  B892:
    D.ReturnFrame();
    Exit;
  B893:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 895;
    D.Enter(3,D.Frame^);
    Exit;
  B895:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 900;
    D.IndirectCall();
    Exit;
  B900:
    v1 := D.ExternalWord(D.Target(7),6);
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(986); goto B986 end else begin D.Step(907); goto B907 end;
  B907:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 < 8);
    if v3=0 then begin D.Step(986); goto B986 end else begin D.Step(913); goto B913 end;
  B913:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(986); goto B986 end else begin D.Step(919); goto B919 end;
  B919:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.ExternalWord(D.Target(7),5);
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(986); goto B986 end else begin D.Step(929); goto B929 end;
  B929:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 931;
    D.Enter(4,D.Frame^);
    Exit;
  B931:
    D.ResultWord(179);
    PC := 936;
    D.Invoke(D.Target(7),3);
    Exit;
  B936:
    D.Words[D.ExternalAddress(D.Target(7),5)] := 0;
    D.Words[D.ExternalAddress(D.Target(7),6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 949;
    D.IndirectCall();
    Exit;
  B949:
    v1 := D.ExternalWord(D.Target(7),5);
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(959); goto B959 end else begin D.Step(956); goto B956 end;
  B956:
    D.Trap('TRAP 72');
    Exit;
  B959:
    D.ResultWord(178);
    PC := 964;
    D.Invoke(D.Target(7),3);
    Exit;
  B964:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.ExternalAddress(D.Target(7),5)] := v3;
    v4 := D.ExternalWord(D.Target(7),6);
    v5 := D.ExternalWord(D.Target(7),5);
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(986); goto B986 end else begin D.Step(980); goto B980 end;
  B980:
    v1 := D.ExternalWord(D.Target(7),5);
    D.Words[D.ExternalAddress(D.Target(7),6)] := v1;
    begin D.Step(986); goto B986 end;
  B986:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B987, B996, B1001, B1006, B1009;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      987: goto B987;
      996: goto B996;
      1001: goto B1001;
      1006: goto B1006;
      1009: goto B1009;
    else D.Trap('invalid continuation') end;
  B987:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 996;
    D.Enter(6,D.Frame^);
    Exit;
  B996:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1009); goto B1009 end else begin D.Step(1001); goto B1001 end;
  B1001:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1006;
    D.Invoke(D.Target(7),4);
    Exit;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(1009); goto B1009 end;
  B1009:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1010, B1020, B1024, B1026;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1010: goto B1010;
      1020: goto B1020;
      1024: goto B1024;
      1026: goto B1026;
    else D.Trap('invalid continuation') end;
  B1010:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.ResultWord(v4);
    PC := 1020;
    D.Enter(3,D.Frame^);
    Exit;
  B1020:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1024;
    D.Enter(6,D.Frame^);
    Exit;
  B1024:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1026;
    D.Enter(4,D.Frame^);
    Exit;
  B1026:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1027, B1039, B1041, B1049, B1052, B1058, B1063, B1070, B1077, B1085, B1091, B1093, B1099, B1107, B1113, B1115, B1118, B1124;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1027: goto B1027;
      1039: goto B1039;
      1041: goto B1041;
      1049: goto B1049;
      1052: goto B1052;
      1058: goto B1058;
      1063: goto B1063;
      1070: goto B1070;
      1077: goto B1077;
      1085: goto B1085;
      1091: goto B1091;
      1093: goto B1093;
      1099: goto B1099;
      1107: goto B1107;
      1113: goto B1113;
      1115: goto B1115;
      1118: goto B1118;
      1124: goto B1124;
    else D.Trap('invalid continuation') end;
  B1027:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1041); goto B1041 end else begin D.Step(1039); goto B1039 end;
  B1039:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1041:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 26);
    if v3=0 then begin D.Step(1052); goto B1052 end else begin D.Step(1049); goto B1049 end;
  B1049:
    D.Trap('TRAP 72');
    Exit;
  B1052:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1058); goto B1058 end;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1124); goto B1124 end else begin D.Step(1063); goto B1063 end;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1118); goto B1118 end else begin D.Step(1070); goto B1070 end;
  B1070:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(1077); goto B1077 end;
  B1077:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1091); goto B1091 end end else begin D.Step(1085); goto B1085 end;
  B1085:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    D.ResultWord(v3);
    begin D.Step(1091); goto B1091 end;
  B1091:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1099); goto B1099 end else begin D.Step(1093); goto B1093 end;
  B1093:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1077); goto B1077 end;
  B1099:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 19);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1113); goto B1113 end end else begin D.Step(1107); goto B1107 end;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    D.ResultWord(v3);
    begin D.Step(1113); goto B1113 end;
  B1113:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1118); goto B1118 end else begin D.Step(1115); goto B1115 end;
  B1115:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1118); goto B1118 end;
  B1118:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1058); goto B1058 end;
  B1124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1126, B1140, B1142, B1150, B1153, B1159, B1164, B1171, B1177, B1183, B1185, B1190, B1197, B1204, B1209, B1219, B1227, B1233, B1235, B1241, B1249, B1255, B1257, B1260, B1265, B1267, B1272, B1276, B1282;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1126: goto B1126;
      1140: goto B1140;
      1142: goto B1142;
      1150: goto B1150;
      1153: goto B1153;
      1159: goto B1159;
      1164: goto B1164;
      1171: goto B1171;
      1177: goto B1177;
      1183: goto B1183;
      1185: goto B1185;
      1190: goto B1190;
      1197: goto B1197;
      1204: goto B1204;
      1209: goto B1209;
      1219: goto B1219;
      1227: goto B1227;
      1233: goto B1233;
      1235: goto B1235;
      1241: goto B1241;
      1249: goto B1249;
      1255: goto B1255;
      1257: goto B1257;
      1260: goto B1260;
      1265: goto B1265;
      1267: goto B1267;
      1272: goto B1272;
      1276: goto B1276;
      1282: goto B1282;
    else D.Trap('invalid continuation') end;
  B1126:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1142); goto B1142 end else begin D.Step(1140); goto B1140 end;
  B1140:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1142:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 26);
    if v3=0 then begin D.Step(1153); goto B1153 end else begin D.Step(1150); goto B1150 end;
  B1150:
    D.Trap('TRAP 72');
    Exit;
  B1153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(1159); goto B1159 end;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1183); goto B1183 end else begin D.Step(1164); goto B1164 end;
  B1164:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1177); goto B1177 end else begin D.Step(1171); goto B1171 end;
  B1171:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1177); goto B1177 end;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1159); goto B1159 end;
  B1183:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1185); goto B1185 end;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1282); goto B1282 end else begin D.Step(1190); goto B1190 end;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1276); goto B1276 end else begin D.Step(1197); goto B1197 end;
  B1197:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(1204); goto B1204 end;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1219); goto B1219 end else begin D.Step(1209); goto B1209 end;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+44;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1219;
    D.Enter(1,D.Frame^);
    Exit;
  B1219:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1233); goto B1233 end end else begin D.Step(1227); goto B1227 end;
  B1227:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    D.ResultWord(v3);
    begin D.Step(1233); goto B1233 end;
  B1233:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1241); goto B1241 end else begin D.Step(1235); goto B1235 end;
  B1235:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1204); goto B1204 end;
  B1241:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 19);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1255); goto B1255 end end else begin D.Step(1249); goto B1249 end;
  B1249:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    D.ResultWord(v3);
    begin D.Step(1255); goto B1255 end;
  B1255:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1260); goto B1260 end else begin D.Step(1257); goto B1257 end;
  B1257:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1260); goto B1260 end;
  B1260:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(1267); goto B1267 end else begin D.Step(1265); goto B1265 end;
  B1265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1267:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 5);
    if v2=0 then begin D.Step(1276); goto B1276 end else begin D.Step(1272); goto B1272 end;
  B1272:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (2));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1276:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1185); goto B1185 end;
  B1282:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1284, B1294, B1297, B1304, B1311, B1333, B1339, B1341, B1351, B1357, B1363, B1365, B1375, B1379, B1384, B1389, B1394, B1396, B1401, B1407, B1413, B1415, B1422, B1430, B1432, B1437, B1442, B1444, B1450, B1459, B1464, B1469, B1471, B1481, B1484, B1489;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1284: goto B1284;
      1294: goto B1294;
      1297: goto B1297;
      1304: goto B1304;
      1311: goto B1311;
      1333: goto B1333;
      1339: goto B1339;
      1341: goto B1341;
      1351: goto B1351;
      1357: goto B1357;
      1363: goto B1363;
      1365: goto B1365;
      1375: goto B1375;
      1379: goto B1379;
      1384: goto B1384;
      1389: goto B1389;
      1394: goto B1394;
      1396: goto B1396;
      1401: goto B1401;
      1407: goto B1407;
      1413: goto B1413;
      1415: goto B1415;
      1422: goto B1422;
      1430: goto B1430;
      1432: goto B1432;
      1437: goto B1437;
      1442: goto B1442;
      1444: goto B1444;
      1450: goto B1450;
      1459: goto B1459;
      1464: goto B1464;
      1469: goto B1469;
      1471: goto B1471;
      1481: goto B1481;
      1484: goto B1484;
      1489: goto B1489;
    else D.Trap('invalid continuation') end;
  B1284:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1294); goto B1294 end;
  B1294:
    D.Trap('TRAP 72');
    Exit;
  B1297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1311); goto B1311 end end else begin D.Step(1304); goto B1304 end;
  B1304:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 2147483520);
    D.ResultWord(v4);
    begin D.Step(1311); goto B1311 end;
  B1311:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(8),11);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(8),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord(v8 < 0);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(1339); goto B1339 end end else begin D.Step(1333); goto B1333 end;
  B1333:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 >= 256);
    D.ResultWord(v3);
    begin D.Step(1339); goto B1339 end;
  B1339:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1351); goto B1351 end else begin D.Step(1341); goto B1341 end;
  B1341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+49;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1351;
    D.Enter(1,D.Frame^);
    Exit;
  B1351:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1363); goto B1363 end end else begin D.Step(1357); goto B1357 end;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 256);
    D.ResultWord(v3);
    begin D.Step(1363); goto B1363 end;
  B1363:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1375); goto B1375 end else begin D.Step(1365); goto B1365 end;
  B1365:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+54;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1375;
    D.Enter(1,D.Frame^);
    Exit;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1396); goto B1396 end else begin D.Step(1379); goto B1379 end;
  B1379:
    D.ResultWord(204);
    PC := 1384;
    D.Invoke(D.Target(7),3);
    Exit;
  B1384:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1389;
    D.Invoke(D.Target(7),2);
    Exit;
  B1389:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1394;
    D.Invoke(D.Target(7),2);
    Exit;
  B1394:
    begin D.Step(1481); goto B1481 end;
  B1396:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1413); goto B1413 end end else begin D.Step(1401); goto B1401 end;
  B1401:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1413); goto B1413 end end else begin D.Step(1407); goto B1407 end;
  B1407:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := Ord(v2 = v4);
    D.ResultWord(v5);
    begin D.Step(1413); goto B1413 end;
  B1413:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1444); goto B1444 end else begin D.Step(1415); goto B1415 end;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 16);
    if v3=0 then begin D.Step(1432); goto B1432 end else begin D.Step(1422); goto B1422 end;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(208) + (v2));
    D.ResultWord(v3);
    PC := 1430;
    D.Invoke(D.Target(7),3);
    Exit;
  B1430:
    begin D.Step(1481); goto B1481 end;
  B1432:
    D.ResultWord(207);
    PC := 1437;
    D.Invoke(D.Target(7),3);
    Exit;
  B1437:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1442;
    D.Invoke(D.Target(7),2);
    Exit;
  B1442:
    begin D.Step(1481); goto B1481 end;
  B1444:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(1471); goto B1471 end else begin D.Step(1450); goto B1450 end;
  B1450:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v5);
    PC := 1459;
    D.Invoke(D.Target(7),25);
    Exit;
  B1459:
    D.ResultWord(205);
    PC := 1464;
    D.Invoke(D.Target(7),3);
    Exit;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1469;
    D.Invoke(D.Target(7),2);
    Exit;
  B1469:
    begin D.Step(1481); goto B1481 end;
  B1471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1481;
    D.Enter(1,D.Frame^);
    Exit;
  B1481:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1489); goto B1489 end else begin D.Step(1484); goto B1484 end;
  B1484:
    D.Words[D.ExternalAddress(D.Target(7),5)] := 1;
    D.ReturnFrame();
    Exit;
  B1489:
    D.Words[D.ExternalAddress(D.Target(7),5)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1494, B1501, B1515, B1540;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1494: goto B1494;
      1501: goto B1501;
      1515: goto B1515;
      1540: goto B1540;
    else D.Trap('invalid continuation') end;
  B1494:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1515); goto B1515 end else begin D.Step(1501); goto B1501 end;
  B1501:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v4)],v5);
    begin D.Step(1540); goto B1540 end;
  B1515:
    v1 := D.ExternalWord(D.Target(8),11);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(8),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (3));
    v11 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v10)],v11);
    begin D.Step(1540); goto B1540 end;
  B1540:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1542, B1554, B1564, B1575, B1578, B1582, B1586, B1594, B1600, B1608, B1614, B1616, B1617, B1627, B1630;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1542: goto B1542;
      1554: goto B1554;
      1564: goto B1564;
      1575: goto B1575;
      1578: goto B1578;
      1582: goto B1582;
      1586: goto B1586;
      1594: goto B1594;
      1600: goto B1600;
      1608: goto B1608;
      1614: goto B1614;
      1616: goto B1616;
      1617: goto B1617;
      1627: goto B1627;
      1630: goto B1630;
    else D.Trap('invalid continuation') end;
  B1542:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+59;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1564); goto B1564 end else begin D.Step(1554); goto B1554 end;
  B1554:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1564;
    D.Enter(1,D.Frame^);
    Exit;
  B1564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=73));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1616); goto B1616 end else begin D.Step(1575); goto B1575 end;
  B1575:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1578:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1586); goto B1586 end;
  B1586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    if v3=0 then begin D.Step(1600); goto B1600 end else begin D.Step(1594); goto B1594 end;
  B1594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1586); goto B1586 end;
  B1600:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    if v3=0 then begin D.Step(1614); goto B1614 end else begin D.Step(1608); goto B1608 end;
  B1608:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1586); goto B1586 end;
  B1614:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1616:
    v1 := D.Argument();
    begin D.Step(1617); goto B1617 end;
  B1617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1627;
    D.Enter(1,D.Frame^);
    Exit;
  B1627:
    D.Trap('TRAP 70');
    Exit;
  B1630:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1631, B1643, B1653, B1662, B1672, B1683, B1686, B1688, B1690, B1692, B1694, B1701, B1710, B1712, B1714, B1715;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1631: goto B1631;
      1643: goto B1643;
      1653: goto B1653;
      1662: goto B1662;
      1672: goto B1672;
      1683: goto B1683;
      1686: goto B1686;
      1688: goto B1688;
      1690: goto B1690;
      1692: goto B1692;
      1694: goto B1694;
      1701: goto B1701;
      1710: goto B1710;
      1712: goto B1712;
      1714: goto B1714;
      1715: goto B1715;
    else D.Trap('invalid continuation') end;
  B1631:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+133;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1653); goto B1653 end else begin D.Step(1643); goto B1643 end;
  B1643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1653;
    D.Enter(1,D.Frame^);
    Exit;
  B1653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1672); goto B1672 end else begin D.Step(1662); goto B1662 end;
  B1662:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1672;
    D.Enter(1,D.Frame^);
    Exit;
  B1672:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (8));
    v4 := Ord((v3>=0) and (v3<=17));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1714); goto B1714 end else begin D.Step(1683); goto B1683 end;
  B1683:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1686:
    D.ResultWord(4);
    D.ReturnFrame();
    Exit;
  B1688:
    D.ResultWord(3);
    D.ReturnFrame();
    Exit;
  B1690:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1692:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1694:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1712); goto B1712 end else begin D.Step(1701); goto B1701 end;
  B1701:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(1712); goto B1712 end else begin D.Step(1710); goto B1710 end;
  B1710:
    D.ResultWord(2);
    D.ReturnFrame();
    Exit;
  B1712:
    D.ResultWord(5);
    D.ReturnFrame();
    Exit;
  B1714:
    v1 := D.Argument();
    begin D.Step(1715); goto B1715 end;
  B1715:
    D.ResultWord(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1717, B1723, B1733, B1741, B1747;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1717: goto B1717;
      1723: goto B1723;
      1733: goto B1733;
      1741: goto B1741;
      1747: goto B1747;
    else D.Trap('invalid continuation') end;
  B1717:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1733); goto B1733 end else begin D.Step(1723); goto B1723 end;
  B1723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1733;
    D.Enter(1,D.Frame^);
    Exit;
  B1733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 17);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1747); goto B1747 end end else begin D.Step(1741); goto B1741 end;
  B1741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 22);
    D.ResultWord(v3);
    begin D.Step(1747); goto B1747 end;
  B1747:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1748, B1754, B1764, B1772, B1778;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1748: goto B1748;
      1754: goto B1754;
      1764: goto B1764;
      1772: goto B1772;
      1778: goto B1778;
    else D.Trap('invalid continuation') end;
  B1748:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1764); goto B1764 end else begin D.Step(1754); goto B1754 end;
  B1754:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1764;
    D.Enter(1,D.Frame^);
    Exit;
  B1764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 19);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1778); goto B1778 end end else begin D.Step(1772); goto B1772 end;
  B1772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    D.ResultWord(v3);
    begin D.Step(1778); goto B1778 end;
  B1778:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1779, B1785, B1791;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1779: goto B1779;
      1785: goto B1785;
      1791: goto B1791;
    else D.Trap('invalid continuation') end;
  B1779:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1791); goto B1791 end end else begin D.Step(1785); goto B1785 end;
  B1785:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 25);
    D.ResultWord(v3);
    begin D.Step(1791); goto B1791 end;
  B1791:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B1792, B1802, B1810, B1816, B1821, B1837, B1850;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1792: goto B1792;
      1802: goto B1802;
      1810: goto B1810;
      1816: goto B1816;
      1821: goto B1821;
      1837: goto B1837;
      1850: goto B1850;
    else D.Trap('invalid continuation') end;
  B1792:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 5);
    if v5=0 then begin D.Step(1810); goto B1810 end else begin D.Step(1802); goto B1802 end;
  B1802:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.ReturnFrame();
    Exit;
  B1810:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(1837); goto B1837 end else begin D.Step(1816); goto B1816 end;
  B1816:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1837); goto B1837 end else begin D.Step(1821); goto B1821 end;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.ExternalWord(D.Target(8),6);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(32);
    D.BitTransfer(False);
    D.ReturnFrame();
    Exit;
  B1837:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(32);
    PC := 1850;
    D.Invoke(D.Target(7),30);
    Exit;
  B1850:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1854, B1870, B1876, B1887, B1890, B1895, B1896, B1901, B1902, B1906, B1910, B1916, B1933, B1934, B1951, B1952, B1956, B1961, B1962, B1967, B1968, B1969, B1979;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1854: goto B1854;
      1870: goto B1870;
      1876: goto B1876;
      1887: goto B1887;
      1890: goto B1890;
      1895: goto B1895;
      1896: goto B1896;
      1901: goto B1901;
      1902: goto B1902;
      1906: goto B1906;
      1910: goto B1910;
      1916: goto B1916;
      1933: goto B1933;
      1934: goto B1934;
      1951: goto B1951;
      1952: goto B1952;
      1956: goto B1956;
      1961: goto B1961;
      1962: goto B1962;
      1967: goto B1967;
      1968: goto B1968;
      1969: goto B1969;
      1979: goto B1979;
    else D.Trap('invalid continuation') end;
  B1854:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+157;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(1876); goto B1876 end else begin D.Step(1870); goto B1870 end;
  B1870:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  B1876:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1968); goto B1968 end else begin D.Step(1887); goto B1887 end;
  B1887:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1890:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1895;
    D.Enter(11,D.Frame^);
    Exit;
  B1895:
    D.ReturnFrame();
    Exit;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1901;
    D.Enter(11,D.Frame^);
    Exit;
  B1901:
    D.ReturnFrame();
    Exit;
  B1902:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B1906:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B1910:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  B1916:
    v1 := D.ExternalWord(D.Target(8),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1933;
    D.Enter(32,D.Frame^);
    Exit;
  B1933:
    D.ReturnFrame();
    Exit;
  B1934:
    v1 := D.ExternalWord(D.Target(8),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1951;
    D.Enter(32,D.Frame^);
    Exit;
  B1951:
    D.ReturnFrame();
    Exit;
  B1952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B1956:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1961;
    D.Enter(11,D.Frame^);
    Exit;
  B1961:
    D.ReturnFrame();
    Exit;
  B1962:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1967;
    D.Enter(11,D.Frame^);
    Exit;
  B1967:
    D.ReturnFrame();
    Exit;
  B1968:
    v1 := D.Argument();
    begin D.Step(1969); goto B1969 end;
  B1969:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+151;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1979;
    D.Enter(1,D.Frame^);
    Exit;
  B1979:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1980, B1998, B2005, B2016, B2019, B2024, B2025, B2030, B2031, B2035, B2043, B2048, B2055, B2062, B2072, B2079, B2098, B2099, B2118, B2119, B2124, B2129, B2130, B2135, B2136, B2137, B2147;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1980: goto B1980;
      1998: goto B1998;
      2005: goto B2005;
      2016: goto B2016;
      2019: goto B2019;
      2024: goto B2024;
      2025: goto B2025;
      2030: goto B2030;
      2031: goto B2031;
      2035: goto B2035;
      2043: goto B2043;
      2048: goto B2048;
      2055: goto B2055;
      2062: goto B2062;
      2072: goto B2072;
      2079: goto B2079;
      2098: goto B2098;
      2099: goto B2099;
      2118: goto B2118;
      2119: goto B2119;
      2124: goto B2124;
      2129: goto B2129;
      2130: goto B2130;
      2135: goto B2135;
      2136: goto B2136;
      2137: goto B2137;
      2147: goto B2147;
    else D.Trap('invalid continuation') end;
  B1980:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+229;
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(2005); goto B2005 end else begin D.Step(1998); goto B1998 end;
  B1998:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(2);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B2005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2136); goto B2136 end else begin D.Step(2016); goto B2016 end;
  B2016:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2019:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2024;
    D.Enter(12,D.Frame^);
    Exit;
  B2024:
    D.ReturnFrame();
    Exit;
  B2025:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2030;
    D.Enter(12,D.Frame^);
    Exit;
  B2030:
    D.ReturnFrame();
    Exit;
  B2031:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.ReturnFrame();
    Exit;
  B2035:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(2043); goto B2043 end;
  B2043:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2147); goto B2147 end else begin D.Step(2048); goto B2048 end;
  B2048:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(2147); goto B2147 end else begin D.Step(2055); goto B2055 end;
  B2055:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2147); goto B2147 end else begin D.Step(2062); goto B2062 end;
  B2062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(2043); goto B2043 end;
  B2072:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(2);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B2079:
    v1 := D.ExternalWord(D.Target(8),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2098;
    D.Enter(32,D.Frame^);
    Exit;
  B2098:
    D.ReturnFrame();
    Exit;
  B2099:
    v1 := D.ExternalWord(D.Target(8),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2118;
    D.Enter(32,D.Frame^);
    Exit;
  B2118:
    D.ReturnFrame();
    Exit;
  B2119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 255;
    D.ReturnFrame();
    Exit;
  B2124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2129;
    D.Enter(12,D.Frame^);
    Exit;
  B2129:
    D.ReturnFrame();
    Exit;
  B2130:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2135;
    D.Enter(12,D.Frame^);
    Exit;
  B2135:
    D.ReturnFrame();
    Exit;
  B2136:
    v1 := D.Argument();
    begin D.Step(2137); goto B2137 end;
  B2137:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+223;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2147;
    D.Enter(1,D.Frame^);
    Exit;
  B2147:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2148, B2161, B2170, B2181, B2184, B2189, B2190, B2197, B2203, B2204, B2205, B2214;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2148: goto B2148;
      2161: goto B2161;
      2170: goto B2170;
      2181: goto B2181;
      2184: goto B2184;
      2189: goto B2189;
      2190: goto B2190;
      2197: goto B2197;
      2203: goto B2203;
      2204: goto B2204;
      2205: goto B2205;
      2214: goto B2214;
    else D.Trap('invalid continuation') end;
  B2148:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+303;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(2170); goto B2170 end else begin D.Step(2161); goto B2161 end;
  B2161:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+295;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2170;
    D.Enter(1,D.Frame^);
    Exit;
  B2170:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=67));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2204); goto B2204 end else begin D.Step(2181); goto B2181 end;
  B2181:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2184:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2189;
    D.Enter(11,D.Frame^);
    Exit;
  B2189:
    D.ReturnFrame();
    Exit;
  B2190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2197:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2203;
    D.Enter(33,D.Frame^);
    Exit;
  B2203:
    D.ReturnFrame();
    Exit;
  B2204:
    v1 := D.Argument();
    begin D.Step(2205); goto B2205 end;
  B2205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+299;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2214;
    D.Enter(1,D.Frame^);
    Exit;
  B2214:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2215, B2231, B2240, B2251, B2254, B2259, B2260, B2266, B2267, B2276, B2281, B2283, B2291, B2306, B2307, B2312, B2314, B2322, B2338, B2339, B2345, B2346, B2347, B2356;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2215: goto B2215;
      2231: goto B2231;
      2240: goto B2240;
      2251: goto B2251;
      2254: goto B2254;
      2259: goto B2259;
      2260: goto B2260;
      2266: goto B2266;
      2267: goto B2267;
      2276: goto B2276;
      2281: goto B2281;
      2283: goto B2283;
      2291: goto B2291;
      2306: goto B2306;
      2307: goto B2307;
      2312: goto B2312;
      2314: goto B2314;
      2322: goto B2322;
      2338: goto B2338;
      2339: goto B2339;
      2345: goto B2345;
      2346: goto B2346;
      2347: goto B2347;
      2356: goto B2356;
    else D.Trap('invalid continuation') end;
  B2215:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+379;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(2240); goto B2240 end else begin D.Step(2231); goto B2231 end;
  B2231:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+371;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2240;
    D.Enter(1,D.Frame^);
    Exit;
  B2240:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=67));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2346); goto B2346 end else begin D.Step(2251); goto B2251 end;
  B2251:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2254:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2259;
    D.Enter(12,D.Frame^);
    Exit;
  B2259:
    D.ReturnFrame();
    Exit;
  B2260:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2266;
    D.Enter(34,D.Frame^);
    Exit;
  B2266:
    D.ReturnFrame();
    Exit;
  B2267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2276:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2281;
    D.Enter(29,D.Frame^);
    Exit;
  B2281:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2307); goto B2307 end else begin D.Step(2283); goto B2283 end;
  B2283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2291;
    D.Invoke(D.Target(8),11);
    Exit;
  B2291:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Check(Int64(v8)+32);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(32);
    PC := 2306;
    D.Invoke(D.Target(7),30);
    Exit;
  B2306:
    D.ReturnFrame();
    Exit;
  B2307:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2312;
    D.Enter(30,D.Frame^);
    Exit;
  B2312:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2339); goto B2339 end else begin D.Step(2314); goto B2314 end;
  B2314:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2322;
    D.Invoke(D.Target(8),11);
    Exit;
  B2322:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v8) - (32));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(32);
    PC := 2338;
    D.Invoke(D.Target(7),30);
    Exit;
  B2338:
    D.ReturnFrame();
    Exit;
  B2339:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2345;
    D.Enter(34,D.Frame^);
    Exit;
  B2345:
    D.ReturnFrame();
    Exit;
  B2346:
    v1 := D.Argument();
    begin D.Step(2347); goto B2347 end;
  B2347:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+375;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2356;
    D.Enter(1,D.Frame^);
    Exit;
  B2356:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2357, B2375, B2385, B2397, B2400, B2409, B2416, B2426, B2427, B2438, B2443, B2450, B2457, B2467, B2473, B2474, B2479, B2481, B2489, B2504, B2508, B2509, B2514, B2516, B2524, B2540, B2544, B2545, B2551, B2552, B2573, B2578, B2584, B2586, B2597, B2598, B2605, B2618, B2623, B2627, B2633, B2640, B2641, B2654, B2659, B2663, B2664, B2665, B2675;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2357: goto B2357;
      2375: goto B2375;
      2385: goto B2385;
      2397: goto B2397;
      2400: goto B2400;
      2409: goto B2409;
      2416: goto B2416;
      2426: goto B2426;
      2427: goto B2427;
      2438: goto B2438;
      2443: goto B2443;
      2450: goto B2450;
      2457: goto B2457;
      2467: goto B2467;
      2473: goto B2473;
      2474: goto B2474;
      2479: goto B2479;
      2481: goto B2481;
      2489: goto B2489;
      2504: goto B2504;
      2508: goto B2508;
      2509: goto B2509;
      2514: goto B2514;
      2516: goto B2516;
      2524: goto B2524;
      2540: goto B2540;
      2544: goto B2544;
      2545: goto B2545;
      2551: goto B2551;
      2552: goto B2552;
      2573: goto B2573;
      2578: goto B2578;
      2584: goto B2584;
      2586: goto B2586;
      2597: goto B2597;
      2598: goto B2598;
      2605: goto B2605;
      2618: goto B2618;
      2623: goto B2623;
      2627: goto B2627;
      2633: goto B2633;
      2640: goto B2640;
      2641: goto B2641;
      2654: goto B2654;
      2659: goto B2659;
      2663: goto B2663;
      2664: goto B2664;
      2665: goto B2665;
      2675: goto B2675;
    else D.Trap('invalid continuation') end;
  B2357:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+458;
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(2385); goto B2385 end else begin D.Step(2375); goto B2375 end;
  B2375:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2385;
    D.Enter(1,D.Frame^);
    Exit;
  B2385:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=64));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2664); goto B2664 end else begin D.Step(2397); goto B2397 end;
  B2397:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2400:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 256;
    D.ReturnFrame();
    Exit;
  B2409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 2;
    D.ReturnFrame();
    Exit;
  B2416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+447;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2426;
    D.Enter(1,D.Frame^);
    Exit;
  B2426:
    D.ReturnFrame();
    Exit;
  B2427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(2438); goto B2438 end;
  B2438:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2675); goto B2675 end else begin D.Step(2443); goto B2443 end;
  B2443:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(2675); goto B2675 end else begin D.Step(2450); goto B2450 end;
  B2450:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2675); goto B2675 end else begin D.Step(2457); goto B2457 end;
  B2457:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(2438); goto B2438 end;
  B2467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2473;
    D.Enter(35,D.Frame^);
    Exit;
  B2473:
    D.ReturnFrame();
    Exit;
  B2474:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2479;
    D.Enter(29,D.Frame^);
    Exit;
  B2479:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2509); goto B2509 end else begin D.Step(2481); goto B2481 end;
  B2481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2489;
    D.Invoke(D.Target(8),11);
    Exit;
  B2489:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Check(Int64(v8)+32);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(32);
    PC := 2504;
    D.Invoke(D.Target(7),30);
    Exit;
  B2504:
    D.ResultWord(1);
    PC := 2508;
    D.Invoke(D.Target(7),5);
    Exit;
  B2508:
    D.ReturnFrame();
    Exit;
  B2509:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2514;
    D.Enter(30,D.Frame^);
    Exit;
  B2514:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2545); goto B2545 end else begin D.Step(2516); goto B2516 end;
  B2516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2524;
    D.Invoke(D.Target(8),11);
    Exit;
  B2524:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v8) - (32));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(32);
    PC := 2540;
    D.Invoke(D.Target(7),30);
    Exit;
  B2540:
    D.ResultWord(1);
    PC := 2544;
    D.Invoke(D.Target(7),5);
    Exit;
  B2544:
    D.ReturnFrame();
    Exit;
  B2545:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2551;
    D.Enter(35,D.Frame^);
    Exit;
  B2551:
    D.ReturnFrame();
    Exit;
  B2552:
    v1 := D.ExternalWord(D.Target(8),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2573;
    D.Enter(32,D.Frame^);
    Exit;
  B2573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2627); goto B2627 end else begin D.Step(2578); goto B2578 end;
  B2578:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(2598); goto B2598 end else begin D.Step(2584); goto B2584 end;
  B2584:
    PC := 2586;
    D.Enter(17,D.Frame^);
    Exit;
  B2586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v7;
    PC := 2597;
    D.Enter(18,D.Frame^);
    Exit;
  B2597:
    D.ReturnFrame();
    Exit;
  B2598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 2605;
    D.Invoke(D.Target(7),4);
    Exit;
  B2605:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(32);
    PC := 2618;
    D.Invoke(D.Target(7),30);
    Exit;
  B2618:
    D.ResultWord(137);
    PC := 2623;
    D.Invoke(D.Target(7),3);
    Exit;
  B2623:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B2627:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(2641); goto B2641 end else begin D.Step(2633); goto B2633 end;
  B2633:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(1) - (v2));
    D.ResultWord(v3);
    PC := 2640;
    D.Invoke(D.Target(7),5);
    Exit;
  B2640:
    D.ReturnFrame();
    Exit;
  B2641:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(32);
    PC := 2654;
    D.Invoke(D.Target(7),30);
    Exit;
  B2654:
    D.ResultWord(137);
    PC := 2659;
    D.Invoke(D.Target(7),3);
    Exit;
  B2659:
    D.ResultWord(1);
    PC := 2663;
    D.Invoke(D.Target(7),5);
    Exit;
  B2663:
    D.ReturnFrame();
    Exit;
  B2664:
    v1 := D.Argument();
    begin D.Step(2665); goto B2665 end;
  B2665:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+452;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2675;
    D.Enter(1,D.Frame^);
    Exit;
  B2675:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2676, B2685, B2690, B2696, B2698, B2703, B2709, B2718, B2722, B2727, B2731, B2732, B2736, B2745, B2754, B2758, B2763, B2764, B2769, B2773, B2778, B2783;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2676: goto B2676;
      2685: goto B2685;
      2690: goto B2690;
      2696: goto B2696;
      2698: goto B2698;
      2703: goto B2703;
      2709: goto B2709;
      2718: goto B2718;
      2722: goto B2722;
      2727: goto B2727;
      2731: goto B2731;
      2732: goto B2732;
      2736: goto B2736;
      2745: goto B2745;
      2754: goto B2754;
      2758: goto B2758;
      2763: goto B2763;
      2764: goto B2764;
      2769: goto B2769;
      2773: goto B2773;
      2778: goto B2778;
      2783: goto B2783;
    else D.Trap('invalid continuation') end;
  B2676:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(2696); goto B2696 end else begin D.Step(2685); goto B2685 end;
  B2685:
    D.ResultWord(167);
    PC := 2690;
    D.Invoke(D.Target(7),3);
    Exit;
  B2690:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := -(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(2696); goto B2696 end;
  B2696:
    D.Words[D.Check(D.Frame^+6)] := 5;
    begin D.Step(2698); goto B2698 end;
  B2698:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2718); goto B2718 end else begin D.Step(2703); goto B2703 end;
  B2703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2718); goto B2718 end else begin D.Step(2709); goto B2709 end;
  B2709:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(2698); goto B2698 end;
  B2718:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2732); goto B2732 end else begin D.Step(2722); goto B2722 end;
  B2722:
    D.ResultWord(177);
    PC := 2727;
    D.Invoke(D.Target(7),3);
    Exit;
  B2727:
    D.ResultWord(0);
    PC := 2731;
    D.Invoke(D.Target(7),3);
    Exit;
  B2731:
    D.ReturnFrame();
    Exit;
  B2732:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2736;
    D.Invoke(D.Target(7),28);
    Exit;
  B2736:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) * (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(2764); goto B2764 end else begin D.Step(2745); goto B2745 end;
  B2745:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if Cardinal(v1)>31 then D.Trap('set element');
    v2 := LongInt(Cardinal(1) shl v1);
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 2754;
    D.Invoke(D.Target(7),5);
    Exit;
  B2754:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2758;
    D.Invoke(D.Target(7),4);
    Exit;
  B2758:
    D.ResultWord(141);
    PC := 2763;
    D.Invoke(D.Target(7),3);
    Exit;
  B2763:
    D.ReturnFrame();
    Exit;
  B2764:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2783); goto B2783 end else begin D.Step(2769); goto B2769 end;
  B2769:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2773;
    D.Invoke(D.Target(7),5);
    Exit;
  B2773:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 2778;
    D.Invoke(D.Target(7),4);
    Exit;
  B2778:
    D.ResultWord(140);
    PC := 2783;
    D.Invoke(D.Target(7),3);
    Exit;
  B2783:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2784, B2802, B2806, B2817, B2820, B2824, B2829, B2830, B2836, B2845, B2850, B2854, B2856, B2864, B2865, B2870, B2874, B2878, B2888, B2889, B2895, B2899, B2903, B2904, B2909, B2914, B2915, B2925, B2926, B2936, B2937, B2940, B2945, B2954, B2960, B2965, B2969, B2974, B2975, B2979, B2984, B2985, B2998, B2999, B3009;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2784: goto B2784;
      2802: goto B2802;
      2806: goto B2806;
      2817: goto B2817;
      2820: goto B2820;
      2824: goto B2824;
      2829: goto B2829;
      2830: goto B2830;
      2836: goto B2836;
      2845: goto B2845;
      2850: goto B2850;
      2854: goto B2854;
      2856: goto B2856;
      2864: goto B2864;
      2865: goto B2865;
      2870: goto B2870;
      2874: goto B2874;
      2878: goto B2878;
      2888: goto B2888;
      2889: goto B2889;
      2895: goto B2895;
      2899: goto B2899;
      2903: goto B2903;
      2904: goto B2904;
      2909: goto B2909;
      2914: goto B2914;
      2915: goto B2915;
      2925: goto B2925;
      2926: goto B2926;
      2936: goto B2936;
      2937: goto B2937;
      2940: goto B2940;
      2945: goto B2945;
      2954: goto B2954;
      2960: goto B2960;
      2965: goto B2965;
      2969: goto B2969;
      2974: goto B2974;
      2975: goto B2975;
      2979: goto B2979;
      2984: goto B2984;
      2985: goto B2985;
      2998: goto B2998;
      2999: goto B2999;
      3009: goto B3009;
    else D.Trap('invalid continuation') end;
  B2784:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+523;
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(2806); goto B2806 end else begin D.Step(2802); goto B2802 end;
  B2802:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.ReturnFrame();
    Exit;
  B2806:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=67));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2998); goto B2998 end else begin D.Step(2817); goto B2817 end;
  B2817:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2820:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.ReturnFrame();
    Exit;
  B2824:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2829;
    D.Enter(13,D.Frame^);
    Exit;
  B2829:
    D.ReturnFrame();
    Exit;
  B2830:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2836;
    D.Enter(35,D.Frame^);
    Exit;
  B2836:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Token(0,13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2845;
    D.Enter(6,D.Frame^);
    Exit;
  B2845:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2889); goto B2889 end else begin D.Step(2850); goto B2850 end;
  B2850:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2865); goto B2865 end else begin D.Step(2854); goto B2854 end;
  B2854:
    PC := 2856;
    D.Enter(17,D.Frame^);
    Exit;
  B2856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) * (v3));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    PC := 2864;
    D.Enter(18,D.Frame^);
    Exit;
  B2864:
    D.ReturnFrame();
    Exit;
  B2865:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2878); goto B2878 end else begin D.Step(2870); goto B2870 end;
  B2870:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2874;
    D.Invoke(D.Target(7),28);
    Exit;
  B2874:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B2878:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2888;
    D.Enter(1,D.Frame^);
    Exit;
  B2888:
    D.ReturnFrame();
    Exit;
  B2889:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2926); goto B2926 end else begin D.Step(2895); goto B2895 end;
  B2895:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2904); goto B2904 end else begin D.Step(2899); goto B2899 end;
  B2899:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2903;
    D.Invoke(D.Target(7),28);
    Exit;
  B2903:
    D.ReturnFrame();
    Exit;
  B2904:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2915); goto B2915 end else begin D.Step(2909); goto B2909 end;
  B2909:
    D.ResultWord(138);
    PC := 2914;
    D.Invoke(D.Target(7),3);
    Exit;
  B2914:
    D.ReturnFrame();
    Exit;
  B2915:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2925;
    D.Enter(1,D.Frame^);
    Exit;
  B2925:
    D.ReturnFrame();
    Exit;
  B2926:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2936;
    D.Enter(1,D.Frame^);
    Exit;
  B2936:
    D.ReturnFrame();
    Exit;
  B2937:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2940;
    D.Enter(14,D.Frame^);
    Exit;
  B2940:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2954); goto B2954 end else begin D.Step(2945); goto B2945 end;
  B2945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Check(Int64(v2)+31);
    v4 := SarLongInt(v3,5 and 31);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.ReturnFrame();
    Exit;
  B2954:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3009); goto B3009 end else begin D.Step(2960); goto B2960 end;
  B2960:
    D.ResultWord(31);
    PC := 2965;
    D.Invoke(D.Target(7),5);
    Exit;
  B2965:
    D.ResultWord(5);
    PC := 2969;
    D.Invoke(D.Target(7),4);
    Exit;
  B2969:
    D.ResultWord(141);
    PC := 2974;
    D.Invoke(D.Target(7),3);
    Exit;
  B2974:
    D.ReturnFrame();
    Exit;
  B2975:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 2;
    D.ReturnFrame();
    Exit;
  B2979:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2984;
    D.Enter(13,D.Frame^);
    Exit;
  B2984:
    D.ReturnFrame();
    Exit;
  B2985:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.Words[D.Check(Int64(v2)+1)] := v6;
    D.ReturnFrame();
    Exit;
  B2998:
    v1 := D.Argument();
    begin D.Step(2999); goto B2999 end;
  B2999:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3009;
    D.Enter(1,D.Frame^);
    Exit;
  B3009:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3010, B3017, B3022, B3029, B3035, B3039, B3044;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3010: goto B3010;
      3017: goto B3017;
      3022: goto B3022;
      3029: goto B3029;
      3035: goto B3035;
      3039: goto B3039;
      3044: goto B3044;
    else D.Trap('invalid continuation') end;
  B3010:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3017;
    D.Enter(13,D.Frame^);
    Exit;
  B3017:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3029); goto B3029 end else begin D.Step(3022); goto B3022 end;
  B3022:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B3029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3044); goto B3044 end else begin D.Step(3035); goto B3035 end;
  B3035:
    D.ResultWord(5);
    PC := 3039;
    D.Invoke(D.Target(7),4);
    Exit;
  B3039:
    D.ResultWord(140);
    PC := 3044;
    D.Invoke(D.Target(7),3);
    Exit;
  B3044:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B3045, B3063, B3073, B3085, B3088, B3092, B3096, B3101, B3107, B3117, B3122, B3126, B3131, B3132, B3153, B3159, B3165, B3169, B3171, B3176, B3181, B3188, B3198, B3202, B3206, B3207, B3213, B3214, B3218, B3219, B3225, B3234, B3239, B3243, B3245, B3253, B3254, B3259, B3263, B3267, B3277, B3278, B3284, B3288, B3292, B3293, B3298, B3303, B3304, B3314, B3315, B3325, B3326, B3331, B3335, B3336, B3342, B3343, B3355, B3360, B3361, B3367, B3368, B3380, B3385, B3386, B3398, B3403, B3404, B3416, B3421, B3422, B3428, B3429, B3435, B3436, B3437, B3447;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3045: goto B3045;
      3063: goto B3063;
      3073: goto B3073;
      3085: goto B3085;
      3088: goto B3088;
      3092: goto B3092;
      3096: goto B3096;
      3101: goto B3101;
      3107: goto B3107;
      3117: goto B3117;
      3122: goto B3122;
      3126: goto B3126;
      3131: goto B3131;
      3132: goto B3132;
      3153: goto B3153;
      3159: goto B3159;
      3165: goto B3165;
      3169: goto B3169;
      3171: goto B3171;
      3176: goto B3176;
      3181: goto B3181;
      3188: goto B3188;
      3198: goto B3198;
      3202: goto B3202;
      3206: goto B3206;
      3207: goto B3207;
      3213: goto B3213;
      3214: goto B3214;
      3218: goto B3218;
      3219: goto B3219;
      3225: goto B3225;
      3234: goto B3234;
      3239: goto B3239;
      3243: goto B3243;
      3245: goto B3245;
      3253: goto B3253;
      3254: goto B3254;
      3259: goto B3259;
      3263: goto B3263;
      3267: goto B3267;
      3277: goto B3277;
      3278: goto B3278;
      3284: goto B3284;
      3288: goto B3288;
      3292: goto B3292;
      3293: goto B3293;
      3298: goto B3298;
      3303: goto B3303;
      3304: goto B3304;
      3314: goto B3314;
      3315: goto B3315;
      3325: goto B3325;
      3326: goto B3326;
      3331: goto B3331;
      3335: goto B3335;
      3336: goto B3336;
      3342: goto B3342;
      3343: goto B3343;
      3355: goto B3355;
      3360: goto B3360;
      3361: goto B3361;
      3367: goto B3367;
      3368: goto B3368;
      3380: goto B3380;
      3385: goto B3385;
      3386: goto B3386;
      3398: goto B3398;
      3403: goto B3403;
      3404: goto B3404;
      3416: goto B3416;
      3421: goto B3421;
      3422: goto B3422;
      3428: goto B3428;
      3429: goto B3429;
      3435: goto B3435;
      3436: goto B3436;
      3437: goto B3437;
      3447: goto B3447;
    else D.Trap('invalid continuation') end;
  B3045:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+591;
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(3073); goto B3073 end else begin D.Step(3063); goto B3063 end;
  B3063:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3073;
    D.Enter(1,D.Frame^);
    Exit;
  B3073:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=67));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3436); goto B3436 end else begin D.Step(3085); goto B3085 end;
  B3085:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3088:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3092;
    D.Enter(12,D.Frame^);
    Exit;
  B3092:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3096;
    D.Enter(19,D.Frame^);
    Exit;
  B3096:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(3101); goto B3101 end;
  B3101:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3447); goto B3447 end else begin D.Step(3107); goto B3107 end;
  B3107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(3101); goto B3101 end;
  B3117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 32;
    D.ReturnFrame();
    Exit;
  B3122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 8;
    D.ReturnFrame();
    Exit;
  B3126:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3131;
    D.Enter(14,D.Frame^);
    Exit;
  B3131:
    D.ReturnFrame();
    Exit;
  B3132:
    v1 := D.ExternalWord(D.Target(8),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 <> 5);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(3169); goto B3169 end end else begin D.Step(3153); goto B3153 end;
  B3153:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 5);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3169); goto B3169 end end else begin D.Step(3159); goto B3159 end;
  B3159:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3169); goto B3169 end end else begin D.Step(3165); goto B3165 end;
  B3165:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    D.ResultWord(v3);
    begin D.Step(3169); goto B3169 end;
  B3169:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3176); goto B3176 end else begin D.Step(3171); goto B3171 end;
  B3171:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 32;
    D.ReturnFrame();
    Exit;
  B3176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(3181); goto B3181 end;
  B3181:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(3447); goto B3447 end else begin D.Step(3188); goto B3188 end;
  B3188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(3181); goto B3181 end;
  B3198:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.ReturnFrame();
    Exit;
  B3202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3206;
    D.Enter(37,D.Frame^);
    Exit;
  B3206:
    D.ReturnFrame();
    Exit;
  B3207:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3213;
    D.Enter(35,D.Frame^);
    Exit;
  B3213:
    D.ReturnFrame();
    Exit;
  B3214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3218;
    D.Enter(37,D.Frame^);
    Exit;
  B3218:
    D.ReturnFrame();
    Exit;
  B3219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3225;
    D.Enter(35,D.Frame^);
    Exit;
  B3225:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Token(0,14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3234;
    D.Enter(6,D.Frame^);
    Exit;
  B3234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3278); goto B3278 end else begin D.Step(3239); goto B3239 end;
  B3239:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3254); goto B3254 end else begin D.Step(3243); goto B3243 end;
  B3243:
    PC := 3245;
    D.Enter(17,D.Frame^);
    Exit;
  B3245:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v2) * (v3));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    PC := 3253;
    D.Enter(18,D.Frame^);
    Exit;
  B3253:
    D.ReturnFrame();
    Exit;
  B3254:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3267); goto B3267 end else begin D.Step(3259); goto B3259 end;
  B3259:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3263;
    D.Invoke(D.Target(7),28);
    Exit;
  B3263:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B3267:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3277;
    D.Enter(1,D.Frame^);
    Exit;
  B3277:
    D.ReturnFrame();
    Exit;
  B3278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3315); goto B3315 end else begin D.Step(3284); goto B3284 end;
  B3284:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3293); goto B3293 end else begin D.Step(3288); goto B3288 end;
  B3288:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 3292;
    D.Invoke(D.Target(7),28);
    Exit;
  B3292:
    D.ReturnFrame();
    Exit;
  B3293:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3304); goto B3304 end else begin D.Step(3298); goto B3298 end;
  B3298:
    D.ResultWord(138);
    PC := 3303;
    D.Invoke(D.Target(7),3);
    Exit;
  B3303:
    D.ReturnFrame();
    Exit;
  B3304:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3314;
    D.Enter(1,D.Frame^);
    Exit;
  B3314:
    D.ReturnFrame();
    Exit;
  B3315:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3325;
    D.Enter(1,D.Frame^);
    Exit;
  B3325:
    D.ReturnFrame();
    Exit;
  B3326:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 64;
    D.ReturnFrame();
    Exit;
  B3331:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3335;
    D.Enter(38,D.Frame^);
    Exit;
  B3335:
    D.ReturnFrame();
    Exit;
  B3336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3342;
    D.Enter(37,D.Frame^);
    Exit;
  B3342:
    D.ReturnFrame();
    Exit;
  B3343:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 24);
    if v5=0 then begin D.Step(3361); goto B3361 end else begin D.Step(3355); goto B3355 end;
  B3355:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3360;
    D.Enter(14,D.Frame^);
    Exit;
  B3360:
    D.ReturnFrame();
    Exit;
  B3361:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3367;
    D.Enter(37,D.Frame^);
    Exit;
  B3367:
    D.ReturnFrame();
    Exit;
  B3368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 21);
    if v5=0 then begin D.Step(3386); goto B3386 end else begin D.Step(3380); goto B3380 end;
  B3380:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3385;
    D.Enter(14,D.Frame^);
    Exit;
  B3385:
    D.ReturnFrame();
    Exit;
  B3386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 22);
    if v5=0 then begin D.Step(3404); goto B3404 end else begin D.Step(3398); goto B3398 end;
  B3398:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3403;
    D.Enter(14,D.Frame^);
    Exit;
  B3403:
    D.ReturnFrame();
    Exit;
  B3404:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 23);
    if v5=0 then begin D.Step(3422); goto B3422 end else begin D.Step(3416); goto B3416 end;
  B3416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3421;
    D.Enter(14,D.Frame^);
    Exit;
  B3421:
    D.ReturnFrame();
    Exit;
  B3422:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3428;
    D.Enter(37,D.Frame^);
    Exit;
  B3428:
    D.ReturnFrame();
    Exit;
  B3429:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3435;
    D.Enter(37,D.Frame^);
    Exit;
  B3435:
    D.ReturnFrame();
    Exit;
  B3436:
    v1 := D.Argument();
    begin D.Step(3437); goto B3437 end;
  B3437:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3447;
    D.Enter(1,D.Frame^);
    Exit;
  B3447:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3448, B3461, B3471, B3482, B3485, B3495, B3503, B3505, B3511, B3517, B3521, B3532, B3536, B3540, B3541, B3546, B3551, B3552, B3558, B3568, B3576, B3578, B3582, B3587, B3594, B3600, B3604, B3609, B3610, B3613, B3614, B3615, B3618;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3448: goto B3448;
      3461: goto B3461;
      3471: goto B3471;
      3482: goto B3482;
      3485: goto B3485;
      3495: goto B3495;
      3503: goto B3503;
      3505: goto B3505;
      3511: goto B3511;
      3517: goto B3517;
      3521: goto B3521;
      3532: goto B3532;
      3536: goto B3536;
      3540: goto B3540;
      3541: goto B3541;
      3546: goto B3546;
      3551: goto B3551;
      3552: goto B3552;
      3558: goto B3558;
      3568: goto B3568;
      3576: goto B3576;
      3578: goto B3578;
      3582: goto B3582;
      3587: goto B3587;
      3594: goto B3594;
      3600: goto B3600;
      3604: goto B3604;
      3609: goto B3609;
      3610: goto B3610;
      3613: goto B3613;
      3614: goto B3614;
      3615: goto B3615;
      3618: goto B3618;
    else D.Trap('invalid continuation') end;
  B3448:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+659;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(3471); goto B3471 end else begin D.Step(3461); goto B3461 end;
  B3461:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3471;
    D.Enter(1,D.Frame^);
    Exit;
  B3471:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=64));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3614); goto B3614 end else begin D.Step(3482); goto B3482 end;
  B3482:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3485:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 22);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3503); goto B3503 end end else begin D.Step(3495); goto B3495 end;
  B3495:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 23);
    D.ResultWord(v4);
    begin D.Step(3503); goto B3503 end;
  B3503:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3558); goto B3558 end else begin D.Step(3505); goto B3505 end;
  B3505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Token(0,34);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3511;
    D.Enter(7,D.Frame^);
    Exit;
  B3511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3618); goto B3618 end else begin D.Step(3517); goto B3517 end;
  B3517:
    D.ResultWord(1);
    PC := 3521;
    D.Invoke(D.Target(7),5);
    Exit;
  B3521:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Token(0,14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3532;
    D.Enter(6,D.Frame^);
    Exit;
  B3532:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3541); goto B3541 end else begin D.Step(3536); goto B3536 end;
  B3536:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3540;
    D.Invoke(D.Target(7),28);
    Exit;
  B3540:
    D.ReturnFrame();
    Exit;
  B3541:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3552); goto B3552 end else begin D.Step(3546); goto B3546 end;
  B3546:
    D.ResultWord(138);
    PC := 3551;
    D.Invoke(D.Target(7),3);
    Exit;
  B3551:
    D.ReturnFrame();
    Exit;
  B3552:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B3558:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 17);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3576); goto B3576 end end else begin D.Step(3568); goto B3568 end;
  B3568:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 19);
    D.ResultWord(v4);
    begin D.Step(3576); goto B3576 end;
  B3576:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3610); goto B3610 end else begin D.Step(3578); goto B3578 end;
  B3578:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3582;
    D.Enter(39,D.Frame^);
    Exit;
  B3582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3594); goto B3594 end else begin D.Step(3587); goto B3587 end;
  B3587:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B3594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3618); goto B3618 end else begin D.Step(3600); goto B3600 end;
  B3600:
    D.ResultWord(5);
    PC := 3604;
    D.Invoke(D.Target(7),4);
    Exit;
  B3604:
    D.ResultWord(140);
    PC := 3609;
    D.Invoke(D.Target(7),3);
    Exit;
  B3609:
    D.ReturnFrame();
    Exit;
  B3610:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3613;
    D.Enter(14,D.Frame^);
    Exit;
  B3613:
    D.ReturnFrame();
    Exit;
  B3614:
    v1 := D.Argument();
    begin D.Step(3615); goto B3615 end;
  B3615:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3618;
    D.Enter(14,D.Frame^);
    Exit;
  B3618:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B3619, B3628, B3629, B3635, B3641, B3651, B3657, B3665, B3669, B3673, B3674, B3680, B3684, B3688, B3696, B3697, B3701, B3705, B3709, B3714;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3619: goto B3619;
      3628: goto B3628;
      3629: goto B3629;
      3635: goto B3635;
      3641: goto B3641;
      3651: goto B3651;
      3657: goto B3657;
      3665: goto B3665;
      3669: goto B3669;
      3673: goto B3673;
      3674: goto B3674;
      3680: goto B3680;
      3684: goto B3684;
      3688: goto B3688;
      3696: goto B3696;
      3697: goto B3697;
      3701: goto B3701;
      3705: goto B3705;
      3709: goto B3709;
      3714: goto B3714;
    else D.Trap('invalid continuation') end;
  B3619:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3629); goto B3629 end else begin D.Step(3628); goto B3628 end;
  B3628:
    D.ReturnFrame();
    Exit;
  B3629:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3651); goto B3651 end else begin D.Step(3635); goto B3635 end;
  B3635:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3651); goto B3651 end else begin D.Step(3641); goto B3641 end;
  B3641:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(3629); goto B3629 end;
  B3651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdMod);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3674); goto B3674 end else begin D.Step(3657); goto B3657 end;
  B3657:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    v4 := LongInt(Int64(1) - (v3));
    D.ResultWord(v4);
    PC := 3665;
    D.Invoke(D.Target(7),5);
    Exit;
  B3665:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3669;
    D.Invoke(D.Target(7),28);
    Exit;
  B3669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3673;
    D.Invoke(D.Target(7),29);
    Exit;
  B3673:
    D.ReturnFrame();
    Exit;
  B3674:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdMod);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3697); goto B3697 end else begin D.Step(3680); goto B3680 end;
  B3680:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3684;
    D.Invoke(D.Target(7),28);
    Exit;
  B3684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3688;
    D.Invoke(D.Target(7),29);
    Exit;
  B3688:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v4);
    PC := 3696;
    D.Invoke(D.Target(7),5);
    Exit;
  B3696:
    D.ReturnFrame();
    Exit;
  B3697:
    D.ResultWord(1);
    PC := 3701;
    D.Invoke(D.Target(7),5);
    Exit;
  B3701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3705;
    D.Invoke(D.Target(7),28);
    Exit;
  B3705:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3709;
    D.Invoke(D.Target(7),29);
    Exit;
  B3709:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 3714;
    D.Invoke(D.Target(7),5);
    Exit;
  B3714:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B3715, B3729, B3732, B3734, B3744, B3755, B3758, B3768, B3776, B3778, B3786, B3790, B3795, B3805, B3811, B3814, B3818, B3819, B3829, B3837, B3839, B3847, B3851, B3856, B3866, B3880, B3883, B3887, B3888, B3891, B3896, B3905, B3908, B3912, B3917, B3918, B3919, B3922, B3927, B3936, B3939, B3943, B3948;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3715: goto B3715;
      3729: goto B3729;
      3732: goto B3732;
      3734: goto B3734;
      3744: goto B3744;
      3755: goto B3755;
      3758: goto B3758;
      3768: goto B3768;
      3776: goto B3776;
      3778: goto B3778;
      3786: goto B3786;
      3790: goto B3790;
      3795: goto B3795;
      3805: goto B3805;
      3811: goto B3811;
      3814: goto B3814;
      3818: goto B3818;
      3819: goto B3819;
      3829: goto B3829;
      3837: goto B3837;
      3839: goto B3839;
      3847: goto B3847;
      3851: goto B3851;
      3856: goto B3856;
      3866: goto B3866;
      3880: goto B3880;
      3883: goto B3883;
      3887: goto B3887;
      3888: goto B3888;
      3891: goto B3891;
      3896: goto B3896;
      3905: goto B3905;
      3908: goto B3908;
      3912: goto B3912;
      3917: goto B3917;
      3918: goto B3918;
      3919: goto B3919;
      3922: goto B3922;
      3927: goto B3927;
      3936: goto B3936;
      3939: goto B3939;
      3943: goto B3943;
      3948: goto B3948;
    else D.Trap('invalid continuation') end;
  B3715:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+724;
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(3732); goto B3732 end end else begin D.Step(3729); goto B3729 end;
  B3729:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(3732); goto B3732 end;
  B3732:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3744); goto B3744 end else begin D.Step(3734); goto B3734 end;
  B3734:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3744;
    D.Enter(1,D.Frame^);
    Exit;
  B3744:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=64));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3918); goto B3918 end else begin D.Step(3755); goto B3755 end;
  B3755:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3758:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 22);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3776); goto B3776 end end else begin D.Step(3768); goto B3768 end;
  B3768:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 23);
    D.ResultWord(v4);
    begin D.Step(3776); goto B3776 end;
  B3776:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3819); goto B3819 end else begin D.Step(3778); goto B3778 end;
  B3778:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3786;
    D.Enter(14,D.Frame^);
    Exit;
  B3786:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3790;
    D.Enter(19,D.Frame^);
    Exit;
  B3790:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(3805); goto B3805 end else begin D.Step(3795); goto B3795 end;
  B3795:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3805;
    D.Enter(1,D.Frame^);
    Exit;
  B3805:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Token(0,34);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3811;
    D.Enter(7,D.Frame^);
    Exit;
  B3811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3814;
    D.Enter(20,D.Frame^);
    Exit;
  B3814:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3818;
    D.Enter(42,D.Frame^);
    Exit;
  B3818:
    D.ReturnFrame();
    Exit;
  B3819:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 17);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3837); goto B3837 end end else begin D.Step(3829); goto B3829 end;
  B3829:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 19);
    D.ResultWord(v4);
    begin D.Step(3837); goto B3837 end;
  B3837:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3888); goto B3888 end else begin D.Step(3839); goto B3839 end;
  B3839:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3847;
    D.Enter(14,D.Frame^);
    Exit;
  B3847:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3851;
    D.Enter(19,D.Frame^);
    Exit;
  B3851:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(3866); goto B3866 end else begin D.Step(3856); goto B3856 end;
  B3856:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3866;
    D.Enter(1,D.Frame^);
    Exit;
  B3866:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+31);
    v3 := SarLongInt(v2,5 and 31);
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Token(0,34);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3880;
    D.Enter(7,D.Frame^);
    Exit;
  B3880:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3883;
    D.Enter(20,D.Frame^);
    Exit;
  B3883:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3887;
    D.Enter(42,D.Frame^);
    Exit;
  B3887:
    D.ReturnFrame();
    Exit;
  B3888:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3891;
    D.Enter(14,D.Frame^);
    Exit;
  B3891:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3905); goto B3905 end else begin D.Step(3896); goto B3896 end;
  B3896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(Int64(v1)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B3905:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3908;
    D.Enter(20,D.Frame^);
    Exit;
  B3908:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3912;
    D.Invoke(D.Target(7),29);
    Exit;
  B3912:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 3917;
    D.Invoke(D.Target(7),5);
    Exit;
  B3917:
    D.ReturnFrame();
    Exit;
  B3918:
    v1 := D.Argument();
    begin D.Step(3919); goto B3919 end;
  B3919:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3922;
    D.Enter(14,D.Frame^);
    Exit;
  B3922:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3936); goto B3936 end else begin D.Step(3927); goto B3927 end;
  B3927:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(Int64(v1)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B3936:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3939;
    D.Enter(20,D.Frame^);
    Exit;
  B3939:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3943;
    D.Invoke(D.Target(7),29);
    Exit;
  B3943:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 3948;
    D.Invoke(D.Target(7),5);
    Exit;
  B3948:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3949, B3962, B3972, B3983, B3986, B3996, B4004, B4006, B4012, B4018, B4022, B4033, B4037, B4041, B4042, B4047, B4052, B4053, B4059, B4069, B4077, B4079, B4085, B4091, B4102, B4106, B4110, B4111, B4116, B4120, B4131, B4136, B4141, B4146, B4147, B4153, B4156, B4157, B4158, B4161;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3949: goto B3949;
      3962: goto B3962;
      3972: goto B3972;
      3983: goto B3983;
      3986: goto B3986;
      3996: goto B3996;
      4004: goto B4004;
      4006: goto B4006;
      4012: goto B4012;
      4018: goto B4018;
      4022: goto B4022;
      4033: goto B4033;
      4037: goto B4037;
      4041: goto B4041;
      4042: goto B4042;
      4047: goto B4047;
      4052: goto B4052;
      4053: goto B4053;
      4059: goto B4059;
      4069: goto B4069;
      4077: goto B4077;
      4079: goto B4079;
      4085: goto B4085;
      4091: goto B4091;
      4102: goto B4102;
      4106: goto B4106;
      4110: goto B4110;
      4111: goto B4111;
      4116: goto B4116;
      4120: goto B4120;
      4131: goto B4131;
      4136: goto B4136;
      4141: goto B4141;
      4146: goto B4146;
      4147: goto B4147;
      4153: goto B4153;
      4156: goto B4156;
      4157: goto B4157;
      4158: goto B4158;
      4161: goto B4161;
    else D.Trap('invalid continuation') end;
  B3949:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+789;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(3972); goto B3972 end else begin D.Step(3962); goto B3962 end;
  B3962:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3972;
    D.Enter(1,D.Frame^);
    Exit;
  B3972:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=64));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(4157); goto B4157 end else begin D.Step(3983); goto B3983 end;
  B3983:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3986:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 17);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4004); goto B4004 end end else begin D.Step(3996); goto B3996 end;
  B3996:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 19);
    D.ResultWord(v4);
    begin D.Step(4004); goto B4004 end;
  B4004:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4059); goto B4059 end else begin D.Step(4006); goto B4006 end;
  B4006:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Token(0,34);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4012;
    D.Enter(7,D.Frame^);
    Exit;
  B4012:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4161); goto B4161 end else begin D.Step(4018); goto B4018 end;
  B4018:
    D.ResultWord(1);
    PC := 4022;
    D.Invoke(D.Target(7),5);
    Exit;
  B4022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Token(0,13);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4033;
    D.Enter(6,D.Frame^);
    Exit;
  B4033:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4042); goto B4042 end else begin D.Step(4037); goto B4037 end;
  B4037:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4041;
    D.Invoke(D.Target(7),28);
    Exit;
  B4041:
    D.ReturnFrame();
    Exit;
  B4042:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4053); goto B4053 end else begin D.Step(4047); goto B4047 end;
  B4047:
    D.ResultWord(138);
    PC := 4052;
    D.Invoke(D.Target(7),3);
    Exit;
  B4052:
    D.ReturnFrame();
    Exit;
  B4053:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B4059:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 22);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4077); goto B4077 end end else begin D.Step(4069); goto B4069 end;
  B4069:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 23);
    D.ResultWord(v4);
    begin D.Step(4077); goto B4077 end;
  B4077:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4153); goto B4153 end else begin D.Step(4079); goto B4079 end;
  B4079:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Token(0,34);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4085;
    D.Enter(7,D.Frame^);
    Exit;
  B4085:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4161); goto B4161 end else begin D.Step(4091); goto B4091 end;
  B4091:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Token(0,14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4102;
    D.Enter(8,D.Frame^);
    Exit;
  B4102:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4111); goto B4111 end else begin D.Step(4106); goto B4106 end;
  B4106:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 4110;
    D.Enter(36,D.Frame^);
    Exit;
  B4110:
    D.ReturnFrame();
    Exit;
  B4111:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4147); goto B4147 end else begin D.Step(4116); goto B4116 end;
  B4116:
    D.ResultWord(1);
    PC := 4120;
    D.Invoke(D.Target(7),5);
    Exit;
  B4120:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Token(0,14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4131;
    D.Enter(7,D.Frame^);
    Exit;
  B4131:
    D.ResultWord(138);
    PC := 4136;
    D.Invoke(D.Target(7),3);
    Exit;
  B4136:
    D.ResultWord(31);
    PC := 4141;
    D.Invoke(D.Target(7),5);
    Exit;
  B4141:
    D.ResultWord(32);
    PC := 4146;
    D.Invoke(D.Target(7),29);
    Exit;
  B4146:
    D.ReturnFrame();
    Exit;
  B4147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B4153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4156;
    D.Enter(13,D.Frame^);
    Exit;
  B4156:
    D.ReturnFrame();
    Exit;
  B4157:
    v1 := D.Argument();
    begin D.Step(4158); goto B4158 end;
  B4158:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4161;
    D.Enter(13,D.Frame^);
    Exit;
  B4161:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B4162, B4177, B4183, B4192, B4207, B4218, B4222, B4227, B4238, B4240, B4248, B4254, B4262, B4268, B4271, B4273, B4280, B4284, B4292, B4298, B4300, B4307, B4311, B4317, B4321, B4325, B4327, B4331, B4350, B4355, B4360, B4367, B4385, B4392, B4396, B4415, B4420, B4426, B4445, B4452, B4456, B4475, B4480, B4486, B4496, B4503;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4162: goto B4162;
      4177: goto B4177;
      4183: goto B4183;
      4192: goto B4192;
      4207: goto B4207;
      4218: goto B4218;
      4222: goto B4222;
      4227: goto B4227;
      4238: goto B4238;
      4240: goto B4240;
      4248: goto B4248;
      4254: goto B4254;
      4262: goto B4262;
      4268: goto B4268;
      4271: goto B4271;
      4273: goto B4273;
      4280: goto B4280;
      4284: goto B4284;
      4292: goto B4292;
      4298: goto B4298;
      4300: goto B4300;
      4307: goto B4307;
      4311: goto B4311;
      4317: goto B4317;
      4321: goto B4321;
      4325: goto B4325;
      4327: goto B4327;
      4331: goto B4331;
      4350: goto B4350;
      4355: goto B4355;
      4360: goto B4360;
      4367: goto B4367;
      4385: goto B4385;
      4392: goto B4392;
      4396: goto B4396;
      4415: goto B4415;
      4420: goto B4420;
      4426: goto B4426;
      4445: goto B4445;
      4452: goto B4452;
      4456: goto B4456;
      4475: goto B4475;
      4480: goto B4480;
      4486: goto B4486;
      4496: goto B4496;
      4503: goto B4503;
    else D.Trap('invalid continuation') end;
  B4162:
    D.Reserve(8);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(4177); goto B4177 end;
  B4177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4503); goto B4503 end else begin D.Step(4183); goto B4183 end;
  B4183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 73);
    if v3=0 then begin D.Step(4496); goto B4496 end else begin D.Step(4192); goto B4192 end;
  B4192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 <> 6);
    if v7=0 then begin D.Step(4218); goto B4218 end else begin D.Step(4207); goto B4207 end;
  B4207:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+3;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4218;
    D.Enter(1,D.Frame^);
    Exit;
  B4218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(4222); goto B4222 end;
  B4222:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4240); goto B4240 end else begin D.Step(4227); goto B4227 end;
  B4227:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+3;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4238;
    D.Enter(1,D.Frame^);
    Exit;
  B4238:
    begin D.Step(4222); goto B4222 end;
  B4240:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    if v3=0 then begin D.Step(4254); goto B4254 end else begin D.Step(4248); goto B4248 end;
  B4248:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(4222); goto B4222 end;
  B4254:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    if v3=0 then begin D.Step(4268); goto B4268 end else begin D.Step(4262); goto B4262 end;
  B4262:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(4222); goto B4222 end;
  B4268:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4271;
    D.Enter(30,D.Frame^);
    Exit;
  B4271:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4367); goto B4367 end else begin D.Step(4273); goto B4273 end;
  B4273:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Token(0,43);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4280;
    D.Enter(7,D.Frame^);
    Exit;
  B4280:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 4284;
    D.Enter(20,D.Frame^);
    Exit;
  B4284:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    if v3=0 then begin D.Step(4300); goto B4300 end else begin D.Step(4292); goto B4292 end;
  B4292:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4298;
    D.Enter(14,D.Frame^);
    Exit;
  B4298:
    begin D.Step(4307); goto B4307 end;
  B4300:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4307;
    D.Enter(37,D.Frame^);
    Exit;
  B4307:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4311;
    D.Enter(19,D.Frame^);
    Exit;
  B4311:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4317;
    D.Enter(41,D.Frame^);
    Exit;
  B4317:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4327); goto B4327 end else begin D.Step(4321); goto B4321 end;
  B4321:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4325;
    D.Invoke(D.Target(7),4);
    Exit;
  B4325:
    begin D.Step(4331); goto B4331 end;
  B4327:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 4331;
    D.Enter(20,D.Frame^);
    Exit;
  B4331:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := Ord(v7 < 0);
    if v8=0 then begin D.Step(4496); goto B4496 end else begin D.Step(4350); goto B4350 end;
  B4350:
    D.ResultWord(232);
    PC := 4355;
    D.Invoke(D.Target(7),3);
    Exit;
  B4355:
    D.ResultWord(232);
    PC := 4360;
    D.Invoke(D.Target(7),3);
    Exit;
  B4360:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    Inc(D.Words[D.Check(v2)],2);
    begin D.Step(4496); goto B4496 end;
  B4367:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(4426); goto B4426 end else begin D.Step(4385); goto B4385 end;
  B4385:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4392;
    D.Enter(7,D.Frame^);
    Exit;
  B4392:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 4396;
    D.Enter(20,D.Frame^);
    Exit;
  B4396:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := Ord(v7 < 0);
    if v8=0 then begin D.Step(4496); goto B4496 end else begin D.Step(4415); goto B4415 end;
  B4415:
    D.ResultWord(232);
    PC := 4420;
    D.Invoke(D.Target(7),3);
    Exit;
  B4420:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(4496); goto B4496 end;
  B4426:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 1);
    if v8=0 then begin D.Step(4486); goto B4486 end else begin D.Step(4445); goto B4445 end;
  B4445:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Token(0,10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4452;
    D.Enter(7,D.Frame^);
    Exit;
  B4452:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 4456;
    D.Enter(20,D.Frame^);
    Exit;
  B4456:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v7 < 0);
    if v8=0 then begin D.Step(4496); goto B4496 end else begin D.Step(4475); goto B4475 end;
  B4475:
    D.ResultWord(232);
    PC := 4480;
    D.Invoke(D.Target(7),3);
    Exit;
  B4480:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(4496); goto B4496 end;
  B4486:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4496;
    D.Enter(1,D.Frame^);
    Exit;
  B4496:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(4177); goto B4177 end;
  B4503:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B4504, B4515, B4518, B4526, B4529, B4538, B4547, B4550, B4553, B4560, B4570, B4572, B4581, B4590, B4601, B4610, B4612, B4614, B4627, B4630, B4632, B4639, B4662, B4682, B4691, B4693, B4703, B4705, B4712, B4716, B4725, B4730, B4742, B4747, B4749, B4754, B4756, B4759, B4769, B4774, B4786, B4790, B4794, B4796, B4800, B4802, B4806, B4810, B4812, B4816, B4821, B4826, B4829, B4835, B4839, B4844, B4848, B4853;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4504: goto B4504;
      4515: goto B4515;
      4518: goto B4518;
      4526: goto B4526;
      4529: goto B4529;
      4538: goto B4538;
      4547: goto B4547;
      4550: goto B4550;
      4553: goto B4553;
      4560: goto B4560;
      4570: goto B4570;
      4572: goto B4572;
      4581: goto B4581;
      4590: goto B4590;
      4601: goto B4601;
      4610: goto B4610;
      4612: goto B4612;
      4614: goto B4614;
      4627: goto B4627;
      4630: goto B4630;
      4632: goto B4632;
      4639: goto B4639;
      4662: goto B4662;
      4682: goto B4682;
      4691: goto B4691;
      4693: goto B4693;
      4703: goto B4703;
      4705: goto B4705;
      4712: goto B4712;
      4716: goto B4716;
      4725: goto B4725;
      4730: goto B4730;
      4742: goto B4742;
      4747: goto B4747;
      4749: goto B4749;
      4754: goto B4754;
      4756: goto B4756;
      4759: goto B4759;
      4769: goto B4769;
      4774: goto B4774;
      4786: goto B4786;
      4790: goto B4790;
      4794: goto B4794;
      4796: goto B4796;
      4800: goto B4800;
      4802: goto B4802;
      4806: goto B4806;
      4810: goto B4810;
      4812: goto B4812;
      4816: goto B4816;
      4821: goto B4821;
      4826: goto B4826;
      4829: goto B4829;
      4835: goto B4835;
      4839: goto B4839;
      4844: goto B4844;
      4848: goto B4848;
      4853: goto B4853;
    else D.Trap('invalid continuation') end;
  B4504:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.ExternalWord(D.Target(7),5);
    if v3=0 then begin D.Step(4518); goto B4518 end else begin D.Step(4515); goto B4515 end;
  B4515:
    D.Trap('TRAP 72');
    Exit;
  B4518:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 74);
    if v3=0 then begin D.Step(4529); goto B4529 end else begin D.Step(4526); goto B4526 end;
  B4526:
    D.Trap('TRAP 72');
    Exit;
  B4529:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4550); goto B4550 end else begin D.Step(4538); goto B4538 end;
  B4538:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+854;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4547;
    D.Enter(1,D.Frame^);
    Exit;
  B4547:
    begin D.Step(4826); goto B4826 end;
  B4550:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4572); goto B4572 end else begin D.Step(4553); goto B4553 end;
  B4553:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4572); goto B4572 end else begin D.Step(4560); goto B4560 end;
  B4560:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+857;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4570;
    D.Enter(1,D.Frame^);
    Exit;
  B4570:
    begin D.Step(4826); goto B4826 end;
  B4572:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(4705); goto B4705 end else begin D.Step(4581); goto B4581 end;
  B4581:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(4705); goto B4705 end else begin D.Step(4590); goto B4590 end;
  B4590:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4610); goto B4610 end end else begin D.Step(4601); goto B4601 end;
  B4601:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 5);
    D.ResultWord(v5);
    begin D.Step(4610); goto B4610 end;
  B4610:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4705); goto B4705 end else begin D.Step(4612); goto B4612 end;
  B4612:
    PC := 4614;
    D.Enter(45,D.Frame^);
    Exit;
  B4614:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(4632); goto B4632 end else begin D.Step(4627); goto B4627 end;
  B4627:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4630;
    D.Enter(26,D.Frame^);
    Exit;
  B4630:
    begin D.Step(4826); goto B4826 end;
  B4632:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(4693); goto B4693 end else begin D.Step(4639); goto B4639 end;
  B4639:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.ExternalWord(D.Target(8),19);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),20);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(4826); goto B4826 end else begin D.Step(4662); goto B4662 end;
  B4662:
    v1 := D.ExternalWord(D.Target(8),19);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),20);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Bytes[D.ByteIndex(v9,v7)];
    D.ResultWord(v10);
    PC := 4682;
    D.Invoke(D.Target(7),2);
    Exit;
  B4682:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4662); goto B4662 end else begin D.Step(4691); goto B4691 end;
  B4691:
    begin D.Step(4826); goto B4826 end;
  B4693:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+862;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4703;
    D.Enter(1,D.Frame^);
    Exit;
  B4703:
    begin D.Step(4826); goto B4826 end;
  B4705:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4712;
    D.Enter(24,D.Frame^);
    Exit;
  B4712:
    v1 := D.Argument();
    v2 := Ord(v1 <= 5);
    if v2=0 then begin D.Step(4756); goto B4756 end else begin D.Step(4716); goto B4716 end;
  B4716:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Token(0,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4725;
    D.Enter(7,D.Frame^);
    Exit;
  B4725:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(4742); goto B4742 end else begin D.Step(4730); goto B4730 end;
  B4730:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+12;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4742;
    D.Enter(1,D.Frame^);
    Exit;
  B4742:
    D.ResultWord(232);
    PC := 4747;
    D.Invoke(D.Target(7),3);
    Exit;
  B4747:
    PC := 4749;
    D.Enter(45,D.Frame^);
    Exit;
  B4749:
    D.ResultWord(206);
    PC := 4754;
    D.Invoke(D.Target(7),3);
    Exit;
  B4754:
    begin D.Step(4826); goto B4826 end;
  B4756:
    D.ResultWord(1);
    PC := 4759;
    D.Enter(27,D.Frame^);
    Exit;
  B4759:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+9);
    v5 := D.Token(0,9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4769;
    D.Enter(7,D.Frame^);
    Exit;
  B4769:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(4786); goto B4786 end else begin D.Step(4774); goto B4774 end;
  B4774:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+12;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4786;
    D.Enter(1,D.Frame^);
    Exit;
  B4786:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4796); goto B4796 end else begin D.Step(4790); goto B4790 end;
  B4790:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4794;
    D.Invoke(D.Target(7),6);
    Exit;
  B4794:
    begin D.Step(4800); goto B4800 end;
  B4796:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4800;
    D.Invoke(D.Target(7),9);
    Exit;
  B4800:
    PC := 4802;
    D.Enter(45,D.Frame^);
    Exit;
  B4802:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4812); goto B4812 end else begin D.Step(4806); goto B4806 end;
  B4806:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4810;
    D.Invoke(D.Target(7),15);
    Exit;
  B4810:
    begin D.Step(4816); goto B4816 end;
  B4812:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4816;
    D.Invoke(D.Target(7),19);
    Exit;
  B4816:
    D.ResultWord(232);
    PC := 4821;
    D.Invoke(D.Target(7),3);
    Exit;
  B4821:
    D.ResultWord(206);
    PC := 4826;
    D.Invoke(D.Target(7),3);
    Exit;
  B4826:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4835); goto B4835 end else begin D.Step(4829); goto B4829 end;
  B4829:
    D.Words[D.ExternalAddress(D.Target(7),5)] := 1;
    begin D.Step(4839); goto B4839 end;
  B4835:
    D.Words[D.ExternalAddress(D.Target(7),5)] := 0;
    begin D.Step(4839); goto B4839 end;
  B4839:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4853); goto B4853 end else begin D.Step(4844); goto B4844 end;
  B4844:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4848;
    D.Invoke(D.Target(7),4);
    Exit;
  B4848:
    D.ResultWord(176);
    PC := 4853;
    D.Invoke(D.Target(7),3);
    Exit;
  B4853:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B4854, B4864, B4871, B4873, B4883, B4884, B4891, B4898, B4900, B4909, B4913, B4926, B4930, B4935, B4936, B4943, B4950, B4952, B4961, B4965, B4972, B4978, B4987, B4992, B4996, B5001, B5005, B5010, B5015, B5020, B5021, B5026, B5031, B5036, B5040, B5047, B5051, B5053, B5062, B5066, B5078, B5091, B5095, B5097, B5103, B5105, B5107, B5111, B5115, B5117, B5130, B5134, B5139, B5149, B5151, B5157, B5159, B5164, B5165, B5177;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4854: goto B4854;
      4864: goto B4864;
      4871: goto B4871;
      4873: goto B4873;
      4883: goto B4883;
      4884: goto B4884;
      4891: goto B4891;
      4898: goto B4898;
      4900: goto B4900;
      4909: goto B4909;
      4913: goto B4913;
      4926: goto B4926;
      4930: goto B4930;
      4935: goto B4935;
      4936: goto B4936;
      4943: goto B4943;
      4950: goto B4950;
      4952: goto B4952;
      4961: goto B4961;
      4965: goto B4965;
      4972: goto B4972;
      4978: goto B4978;
      4987: goto B4987;
      4992: goto B4992;
      4996: goto B4996;
      5001: goto B5001;
      5005: goto B5005;
      5010: goto B5010;
      5015: goto B5015;
      5020: goto B5020;
      5021: goto B5021;
      5026: goto B5026;
      5031: goto B5031;
      5036: goto B5036;
      5040: goto B5040;
      5047: goto B5047;
      5051: goto B5051;
      5053: goto B5053;
      5062: goto B5062;
      5066: goto B5066;
      5078: goto B5078;
      5091: goto B5091;
      5095: goto B5095;
      5097: goto B5097;
      5103: goto B5103;
      5105: goto B5105;
      5107: goto B5107;
      5111: goto B5111;
      5115: goto B5115;
      5117: goto B5117;
      5130: goto B5130;
      5134: goto B5134;
      5139: goto B5139;
      5149: goto B5149;
      5151: goto B5151;
      5157: goto B5157;
      5159: goto B5159;
      5164: goto B5164;
      5165: goto B5165;
      5177: goto B5177;
    else D.Trap('invalid continuation') end;
  B4854:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4871); goto B4871 end end else begin D.Step(4864); goto B4864 end;
  B4864:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 4);
    D.ResultWord(v4);
    begin D.Step(4871); goto B4871 end;
  B4871:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4884); goto B4884 end else begin D.Step(4873); goto B4873 end;
  B4873:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+867;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4883;
    D.Enter(1,D.Frame^);
    Exit;
  B4883:
    D.ReturnFrame();
    Exit;
  B4884:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(4936); goto B4936 end else begin D.Step(4891); goto B4891 end;
  B4891:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4898;
    D.Enter(31,D.Frame^);
    Exit;
  B4898:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4936); goto B4936 end else begin D.Step(4900); goto B4900 end;
  B4900:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Token(0,10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4909;
    D.Enter(7,D.Frame^);
    Exit;
  B4909:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 4913;
    D.Enter(20,D.Frame^);
    Exit;
  B4913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Check(D.Frame^+5);
    v6 := D.Token(0,13);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4926;
    D.Enter(7,D.Frame^);
    Exit;
  B4926:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 4930;
    D.Enter(20,D.Frame^);
    Exit;
  B4930:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4935;
    D.Enter(26,D.Frame^);
    Exit;
  B4935:
    D.ReturnFrame();
    Exit;
  B4936:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(5165); goto B5165 end else begin D.Step(4943); goto B4943 end;
  B4943:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4950;
    D.Enter(29,D.Frame^);
    Exit;
  B4950:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5165); goto B5165 end else begin D.Step(4952); goto B4952 end;
  B4952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Token(0,10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4961;
    D.Enter(7,D.Frame^);
    Exit;
  B4961:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 4965;
    D.Enter(20,D.Frame^);
    Exit;
  B4965:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4978); goto B4978 end else begin D.Step(4972); goto B4972 end;
  B4972:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(4987); goto B4987 end;
  B4978:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Token(0,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4987;
    D.Enter(8,D.Frame^);
    Exit;
  B4987:
    D.ResultWord(181);
    PC := 4992;
    D.Invoke(D.Target(7),3);
    Exit;
  B4992:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5021); goto B5021 end else begin D.Step(4996); goto B4996 end;
  B4996:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(5021); goto B5021 end else begin D.Step(5001); goto B5001 end;
  B5001:
    D.ResultWord(2147483520);
    PC := 5005;
    D.Invoke(D.Target(7),4);
    Exit;
  B5005:
    D.ResultWord(112);
    PC := 5010;
    D.Invoke(D.Target(7),3);
    Exit;
  B5010:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 5015;
    D.Invoke(D.Target(7),4);
    Exit;
  B5015:
    D.ResultWord(113);
    PC := 5020;
    D.Invoke(D.Target(7),3);
    Exit;
  B5020:
    D.ReturnFrame();
    Exit;
  B5021:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 5026;
    D.Invoke(D.Target(7),4);
    Exit;
  B5026:
    D.ResultWord(113);
    PC := 5031;
    D.Invoke(D.Target(7),3);
    Exit;
  B5031:
    D.ResultWord(181);
    PC := 5036;
    D.Invoke(D.Target(7),3);
    Exit;
  B5036:
    D.ResultWord(1);
    PC := 5040;
    D.Invoke(D.Target(7),5);
    Exit;
  B5040:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(5053); goto B5053 end else begin D.Step(5047); goto B5047 end;
  B5047:
    D.ResultWord(0);
    PC := 5051;
    D.Invoke(D.Target(7),4);
    Exit;
  B5051:
    begin D.Step(5066); goto B5066 end;
  B5053:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Token(0,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5062;
    D.Enter(7,D.Frame^);
    Exit;
  B5062:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5066;
    D.Enter(20,D.Frame^);
    Exit;
  B5066:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 17);
    if v5=0 then begin D.Step(5117); goto B5117 end else begin D.Step(5078); goto B5078 end;
  B5078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Check(D.Frame^+5);
    v6 := D.Token(0,13);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5091;
    D.Enter(6,D.Frame^);
    Exit;
  B5091:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5107); goto B5107 end else begin D.Step(5095); goto B5095 end;
  B5095:
    PC := 5097;
    D.Enter(17,D.Frame^);
    Exit;
  B5097:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.ResultWord(v2);
    PC := 5103;
    D.Invoke(D.Target(7),4);
    Exit;
  B5103:
    PC := 5105;
    D.Enter(18,D.Frame^);
    Exit;
  B5105:
    begin D.Step(5159); goto B5159 end;
  B5107:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5111;
    D.Enter(20,D.Frame^);
    Exit;
  B5111:
    D.ResultWord(4);
    PC := 5115;
    D.Invoke(D.Target(7),28);
    Exit;
  B5115:
    begin D.Step(5159); goto B5159 end;
  B5117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Check(D.Frame^+5);
    v6 := D.Token(0,14);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5130;
    D.Enter(6,D.Frame^);
    Exit;
  B5130:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5134;
    D.Enter(19,D.Frame^);
    Exit;
  B5134:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (7);
    if v2=0 then begin D.Step(5149); goto B5149 end else begin D.Step(5139); goto B5139 end;
  B5139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+872;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5149;
    D.Enter(1,D.Frame^);
    Exit;
  B5149:
    PC := 5151;
    D.Enter(17,D.Frame^);
    Exit;
  B5151:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,3 and 31);
    D.ResultWord(v2);
    PC := 5157;
    D.Invoke(D.Target(7),4);
    Exit;
  B5157:
    PC := 5159;
    D.Enter(18,D.Frame^);
    Exit;
  B5159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5164;
    D.Enter(26,D.Frame^);
    Exit;
  B5164:
    D.ReturnFrame();
    Exit;
  B5165:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+877;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5177;
    D.Enter(1,D.Frame^);
    Exit;
  B5177:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B5178, B5188, B5195, B5197, B5207, B5208, B5215, B5222, B5224, B5233, B5237, B5242, B5246, B5253, B5257, B5259, B5268, B5272, B5284, B5297, B5301, B5303, B5309, B5311, B5313, B5317, B5321, B5323, B5336, B5340, B5345, B5355, B5357, B5363, B5365, B5370, B5371, B5383;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5178: goto B5178;
      5188: goto B5188;
      5195: goto B5195;
      5197: goto B5197;
      5207: goto B5207;
      5208: goto B5208;
      5215: goto B5215;
      5222: goto B5222;
      5224: goto B5224;
      5233: goto B5233;
      5237: goto B5237;
      5242: goto B5242;
      5246: goto B5246;
      5253: goto B5253;
      5257: goto B5257;
      5259: goto B5259;
      5268: goto B5268;
      5272: goto B5272;
      5284: goto B5284;
      5297: goto B5297;
      5301: goto B5301;
      5303: goto B5303;
      5309: goto B5309;
      5311: goto B5311;
      5313: goto B5313;
      5317: goto B5317;
      5321: goto B5321;
      5323: goto B5323;
      5336: goto B5336;
      5340: goto B5340;
      5345: goto B5345;
      5355: goto B5355;
      5357: goto B5357;
      5363: goto B5363;
      5365: goto B5365;
      5370: goto B5370;
      5371: goto B5371;
      5383: goto B5383;
    else D.Trap('invalid continuation') end;
  B5178:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5195); goto B5195 end end else begin D.Step(5188); goto B5188 end;
  B5188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 4);
    D.ResultWord(v4);
    begin D.Step(5195); goto B5195 end;
  B5195:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5208); goto B5208 end else begin D.Step(5197); goto B5197 end;
  B5197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+884;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5207;
    D.Enter(1,D.Frame^);
    Exit;
  B5207:
    D.ReturnFrame();
    Exit;
  B5208:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(5371); goto B5371 end else begin D.Step(5215); goto B5215 end;
  B5215:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 5222;
    D.Enter(29,D.Frame^);
    Exit;
  B5222:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5371); goto B5371 end else begin D.Step(5224); goto B5224 end;
  B5224:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Token(0,10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5233;
    D.Enter(7,D.Frame^);
    Exit;
  B5233:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5237;
    D.Enter(20,D.Frame^);
    Exit;
  B5237:
    D.ResultWord(181);
    PC := 5242;
    D.Invoke(D.Target(7),3);
    Exit;
  B5242:
    D.ResultWord(1);
    PC := 5246;
    D.Invoke(D.Target(7),5);
    Exit;
  B5246:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(5259); goto B5259 end else begin D.Step(5253); goto B5253 end;
  B5253:
    D.ResultWord(0);
    PC := 5257;
    D.Invoke(D.Target(7),4);
    Exit;
  B5257:
    begin D.Step(5272); goto B5272 end;
  B5259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Token(0,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5268;
    D.Enter(7,D.Frame^);
    Exit;
  B5268:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5272;
    D.Enter(20,D.Frame^);
    Exit;
  B5272:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 17);
    if v5=0 then begin D.Step(5323); goto B5323 end else begin D.Step(5284); goto B5284 end;
  B5284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Check(D.Frame^+5);
    v6 := D.Token(0,13);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5297;
    D.Enter(6,D.Frame^);
    Exit;
  B5297:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5313); goto B5313 end else begin D.Step(5301); goto B5301 end;
  B5301:
    PC := 5303;
    D.Enter(17,D.Frame^);
    Exit;
  B5303:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.ResultWord(v2);
    PC := 5309;
    D.Invoke(D.Target(7),4);
    Exit;
  B5309:
    PC := 5311;
    D.Enter(18,D.Frame^);
    Exit;
  B5311:
    begin D.Step(5365); goto B5365 end;
  B5313:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5317;
    D.Enter(20,D.Frame^);
    Exit;
  B5317:
    D.ResultWord(4);
    PC := 5321;
    D.Invoke(D.Target(7),28);
    Exit;
  B5321:
    begin D.Step(5365); goto B5365 end;
  B5323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Check(D.Frame^+5);
    v6 := D.Token(0,14);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5336;
    D.Enter(6,D.Frame^);
    Exit;
  B5336:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5340;
    D.Enter(19,D.Frame^);
    Exit;
  B5340:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (7);
    if v2=0 then begin D.Step(5355); goto B5355 end else begin D.Step(5345); goto B5345 end;
  B5345:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+889;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5355;
    D.Enter(1,D.Frame^);
    Exit;
  B5355:
    PC := 5357;
    D.Enter(17,D.Frame^);
    Exit;
  B5357:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,3 and 31);
    D.ResultWord(v2);
    PC := 5363;
    D.Invoke(D.Target(7),4);
    Exit;
  B5363:
    PC := 5365;
    D.Enter(18,D.Frame^);
    Exit;
  B5365:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5370;
    D.Enter(26,D.Frame^);
    Exit;
  B5370:
    D.ReturnFrame();
    Exit;
  B5371:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+894;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5383;
    D.Enter(1,D.Frame^);
    Exit;
  B5383:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B5384, B5394, B5401, B5403, B5413, B5414, B5421, B5428, B5430, B5439, B5443, B5456, B5460, B5465, B5466, B5473, B5480, B5482, B5491, B5495, B5500, B5504, B5511, B5515, B5517, B5526, B5530, B5542, B5555, B5559, B5561, B5567, B5569, B5571, B5575, B5579, B5581, B5594, B5598, B5603, B5613, B5615, B5621, B5623, B5628, B5629, B5641;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5384: goto B5384;
      5394: goto B5394;
      5401: goto B5401;
      5403: goto B5403;
      5413: goto B5413;
      5414: goto B5414;
      5421: goto B5421;
      5428: goto B5428;
      5430: goto B5430;
      5439: goto B5439;
      5443: goto B5443;
      5456: goto B5456;
      5460: goto B5460;
      5465: goto B5465;
      5466: goto B5466;
      5473: goto B5473;
      5480: goto B5480;
      5482: goto B5482;
      5491: goto B5491;
      5495: goto B5495;
      5500: goto B5500;
      5504: goto B5504;
      5511: goto B5511;
      5515: goto B5515;
      5517: goto B5517;
      5526: goto B5526;
      5530: goto B5530;
      5542: goto B5542;
      5555: goto B5555;
      5559: goto B5559;
      5561: goto B5561;
      5567: goto B5567;
      5569: goto B5569;
      5571: goto B5571;
      5575: goto B5575;
      5579: goto B5579;
      5581: goto B5581;
      5594: goto B5594;
      5598: goto B5598;
      5603: goto B5603;
      5613: goto B5613;
      5615: goto B5615;
      5621: goto B5621;
      5623: goto B5623;
      5628: goto B5628;
      5629: goto B5629;
      5641: goto B5641;
    else D.Trap('invalid continuation') end;
  B5384:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5401); goto B5401 end end else begin D.Step(5394); goto B5394 end;
  B5394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 4);
    D.ResultWord(v4);
    begin D.Step(5401); goto B5401 end;
  B5401:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5414); goto B5414 end else begin D.Step(5403); goto B5403 end;
  B5403:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+901;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5413;
    D.Enter(1,D.Frame^);
    Exit;
  B5413:
    D.ReturnFrame();
    Exit;
  B5414:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(5466); goto B5466 end else begin D.Step(5421); goto B5421 end;
  B5421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 5428;
    D.Enter(31,D.Frame^);
    Exit;
  B5428:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5466); goto B5466 end else begin D.Step(5430); goto B5430 end;
  B5430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Token(0,10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5439;
    D.Enter(7,D.Frame^);
    Exit;
  B5439:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5443;
    D.Enter(20,D.Frame^);
    Exit;
  B5443:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Check(D.Frame^+5);
    v6 := D.Token(0,13);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5456;
    D.Enter(7,D.Frame^);
    Exit;
  B5456:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5460;
    D.Enter(20,D.Frame^);
    Exit;
  B5460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5465;
    D.Enter(26,D.Frame^);
    Exit;
  B5465:
    D.ReturnFrame();
    Exit;
  B5466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(5629); goto B5629 end else begin D.Step(5473); goto B5473 end;
  B5473:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 5480;
    D.Enter(29,D.Frame^);
    Exit;
  B5480:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5629); goto B5629 end else begin D.Step(5482); goto B5482 end;
  B5482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Token(0,10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5491;
    D.Enter(7,D.Frame^);
    Exit;
  B5491:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5495;
    D.Enter(20,D.Frame^);
    Exit;
  B5495:
    D.ResultWord(181);
    PC := 5500;
    D.Invoke(D.Target(7),3);
    Exit;
  B5500:
    D.ResultWord(1);
    PC := 5504;
    D.Invoke(D.Target(7),5);
    Exit;
  B5504:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(5517); goto B5517 end else begin D.Step(5511); goto B5511 end;
  B5511:
    D.ResultWord(0);
    PC := 5515;
    D.Invoke(D.Target(7),4);
    Exit;
  B5515:
    begin D.Step(5530); goto B5530 end;
  B5517:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Token(0,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5526;
    D.Enter(7,D.Frame^);
    Exit;
  B5526:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5530;
    D.Enter(20,D.Frame^);
    Exit;
  B5530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 17);
    if v5=0 then begin D.Step(5581); goto B5581 end else begin D.Step(5542); goto B5542 end;
  B5542:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Check(D.Frame^+5);
    v6 := D.Token(0,13);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5555;
    D.Enter(6,D.Frame^);
    Exit;
  B5555:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5571); goto B5571 end else begin D.Step(5559); goto B5559 end;
  B5559:
    PC := 5561;
    D.Enter(17,D.Frame^);
    Exit;
  B5561:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.ResultWord(v2);
    PC := 5567;
    D.Invoke(D.Target(7),4);
    Exit;
  B5567:
    PC := 5569;
    D.Enter(18,D.Frame^);
    Exit;
  B5569:
    begin D.Step(5623); goto B5623 end;
  B5571:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5575;
    D.Enter(20,D.Frame^);
    Exit;
  B5575:
    D.ResultWord(4);
    PC := 5579;
    D.Invoke(D.Target(7),28);
    Exit;
  B5579:
    begin D.Step(5623); goto B5623 end;
  B5581:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Check(D.Frame^+5);
    v6 := D.Token(0,14);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5594;
    D.Enter(6,D.Frame^);
    Exit;
  B5594:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5598;
    D.Enter(19,D.Frame^);
    Exit;
  B5598:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (7);
    if v2=0 then begin D.Step(5613); goto B5613 end else begin D.Step(5603); goto B5603 end;
  B5603:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+906;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5613;
    D.Enter(1,D.Frame^);
    Exit;
  B5613:
    PC := 5615;
    D.Enter(17,D.Frame^);
    Exit;
  B5615:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,3 and 31);
    D.ResultWord(v2);
    PC := 5621;
    D.Invoke(D.Target(7),4);
    Exit;
  B5621:
    PC := 5623;
    D.Enter(18,D.Frame^);
    Exit;
  B5623:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5628;
    D.Enter(26,D.Frame^);
    Exit;
  B5628:
    D.ReturnFrame();
    Exit;
  B5629:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+911;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5641;
    D.Enter(1,D.Frame^);
    Exit;
  B5641:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B5642, B5657, B5665, B5669, B5679, B5688, B5691, B5695, B5699, B5702, B5709, B5712, B5713, B5718, B5723, B5731, B5739, B5743, B5747, B5758, B5762, B5766, B5768, B5773, B5779, B5791, B5801, B5824, B5830, B5834, B5838, B5844, B5847, B5848, B5852, B5856, B5862, B5868, B5877, B5882, B5886, B5891, B5892, B5898, B5903, B5910, B5914, B5920, B5926, B5930, B5935, B5936, B5941, B5946, B5947, B5953, B5959, B5963, B5967, B5971, B5974, B5975, B5979, B5983, B5987, B5993, B6002, B6007, B6011, B6016, B6017, B6023, B6028, B6035, B6039, B6043, B6049, B6053, B6058, B6059, B6064, B6069, B6070, B6076, B6082, B6083, B6087, B6091, B6095, B6098, B6099, B6103, B6107, B6111, B6117, B6119;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5642: goto B5642;
      5657: goto B5657;
      5665: goto B5665;
      5669: goto B5669;
      5679: goto B5679;
      5688: goto B5688;
      5691: goto B5691;
      5695: goto B5695;
      5699: goto B5699;
      5702: goto B5702;
      5709: goto B5709;
      5712: goto B5712;
      5713: goto B5713;
      5718: goto B5718;
      5723: goto B5723;
      5731: goto B5731;
      5739: goto B5739;
      5743: goto B5743;
      5747: goto B5747;
      5758: goto B5758;
      5762: goto B5762;
      5766: goto B5766;
      5768: goto B5768;
      5773: goto B5773;
      5779: goto B5779;
      5791: goto B5791;
      5801: goto B5801;
      5824: goto B5824;
      5830: goto B5830;
      5834: goto B5834;
      5838: goto B5838;
      5844: goto B5844;
      5847: goto B5847;
      5848: goto B5848;
      5852: goto B5852;
      5856: goto B5856;
      5862: goto B5862;
      5868: goto B5868;
      5877: goto B5877;
      5882: goto B5882;
      5886: goto B5886;
      5891: goto B5891;
      5892: goto B5892;
      5898: goto B5898;
      5903: goto B5903;
      5910: goto B5910;
      5914: goto B5914;
      5920: goto B5920;
      5926: goto B5926;
      5930: goto B5930;
      5935: goto B5935;
      5936: goto B5936;
      5941: goto B5941;
      5946: goto B5946;
      5947: goto B5947;
      5953: goto B5953;
      5959: goto B5959;
      5963: goto B5963;
      5967: goto B5967;
      5971: goto B5971;
      5974: goto B5974;
      5975: goto B5975;
      5979: goto B5979;
      5983: goto B5983;
      5987: goto B5987;
      5993: goto B5993;
      6002: goto B6002;
      6007: goto B6007;
      6011: goto B6011;
      6016: goto B6016;
      6017: goto B6017;
      6023: goto B6023;
      6028: goto B6028;
      6035: goto B6035;
      6039: goto B6039;
      6043: goto B6043;
      6049: goto B6049;
      6053: goto B6053;
      6058: goto B6058;
      6059: goto B6059;
      6064: goto B6064;
      6069: goto B6069;
      6070: goto B6070;
      6076: goto B6076;
      6082: goto B6082;
      6083: goto B6083;
      6087: goto B6087;
      6091: goto B6091;
      6095: goto B6095;
      6098: goto B6098;
      6099: goto B6099;
      6103: goto B6103;
      6107: goto B6107;
      6111: goto B6111;
      6117: goto B6117;
      6119: goto B6119;
    else D.Trap('invalid continuation') end;
  B5642:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+918;
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 1;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    PC := 5657;
    D.Enter(28,D.Frame^);
    Exit;
  B5657:
    v1 := D.Argument();
    if (v1<0) or (v1>5) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 5665;
    D.Enter(28,D.Frame^);
    Exit;
  B5665:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(5679); goto B5679 end else begin D.Step(5669); goto B5669 end;
  B5669:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+20;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5679;
    D.Enter(1,D.Frame^);
    Exit;
  B5679:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(6082); goto B6082 end else begin D.Step(5688); goto B5688 end;
  B5688:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5691:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5695;
    D.Enter(9,D.Frame^);
    Exit;
  B5695:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5713); goto B5713 end else begin D.Step(5699); goto B5699 end;
  B5699:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(5709); goto B5709 end else begin D.Step(5702); goto B5702 end;
  B5702:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B5709:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5712;
    D.Enter(9,D.Frame^);
    Exit;
  B5712:
    D.ReturnFrame();
    Exit;
  B5713:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(5824); goto B5824 end else begin D.Step(5718); goto B5718 end;
  B5718:
    D.ResultWord(190);
    PC := 5723;
    D.Invoke(D.Target(7),3);
    Exit;
  B5723:
    v1 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.ResultWord(0);
    PC := 5731;
    D.Invoke(D.Target(7),2);
    Exit;
  B5731:
    v1 := D.ExternalAddress(D.Target(7),5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5739;
    D.Enter(9,D.Frame^);
    Exit;
  B5739:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5758); goto B5758 end else begin D.Step(5743); goto B5743 end;
  B5743:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5758); goto B5758 end else begin D.Step(5747); goto B5747 end;
  B5747:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.ExternalAddress(D.Target(7),4)] := v2;
    v3 := D.ExternalAddress(D.Target(7),5);
    Inc(D.Words[D.Check(v3)],1);
    D.ReturnFrame();
    Exit;
  B5758:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5768); goto B5768 end else begin D.Step(5762); goto B5762 end;
  B5762:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 5766;
    D.Invoke(D.Target(7),4);
    Exit;
  B5766:
    begin D.Step(5779); goto B5779 end;
  B5768:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(5779); goto B5779 end else begin D.Step(5773); goto B5773 end;
  B5773:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B5779:
    v1 := D.ExternalWord(D.Target(7),4);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v4 > 255);
    if v5=0 then begin D.Step(5801); goto B5801 end else begin D.Step(5791); goto B5791 end;
  B5791:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5801;
    D.Enter(1,D.Frame^);
    Exit;
  B5801:
    v1 := D.ExternalWord(D.Target(7),2);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(7),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.ExternalWord(D.Target(7),4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Words[D.Global(8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+9)] := v9;
    D.ReturnFrame();
    Exit;
  B5824:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B5830:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5834;
    D.Enter(9,D.Frame^);
    Exit;
  B5834:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5898); goto B5898 end else begin D.Step(5838); goto B5838 end;
  B5838:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(0)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(0)));
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5848); goto B5848 end else begin D.Step(5844); goto B5844 end;
  B5844:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5847;
    D.Enter(9,D.Frame^);
    Exit;
  B5847:
    D.ReturnFrame();
    Exit;
  B5848:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5852;
    D.Enter(9,D.Frame^);
    Exit;
  B5852:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5877); goto B5877 end else begin D.Step(5856); goto B5856 end;
  B5856:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(0)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(0)));
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5868); goto B5868 end else begin D.Step(5862); goto B5862 end;
  B5862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+9);
    D.ForwardWords(v1,v2,2);
    D.ReturnFrame();
    Exit;
  B5868:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := RealBits(RealValue(v3) + RealValue(v4));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B5877:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(5892); goto B5892 end else begin D.Step(5882); goto B5882 end;
  B5882:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 5886;
    D.Invoke(D.Target(7),4);
    Exit;
  B5886:
    D.ResultWord(152);
    PC := 5891;
    D.Invoke(D.Target(7),3);
    Exit;
  B5891:
    D.ReturnFrame();
    Exit;
  B5892:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B5898:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(5953); goto B5953 end else begin D.Step(5903); goto B5903 end;
  B5903:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5910;
    D.Enter(6,D.Frame^);
    Exit;
  B5910:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5936); goto B5936 end else begin D.Step(5914); goto B5914 end;
  B5914:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(0)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(0)));
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5926); goto B5926 end else begin D.Step(5920); goto B5920 end;
  B5920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+9);
    D.ForwardWords(v1,v2,2);
    D.ReturnFrame();
    Exit;
  B5926:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 5930;
    D.Invoke(D.Target(7),4);
    Exit;
  B5930:
    D.ResultWord(152);
    PC := 5935;
    D.Invoke(D.Target(7),3);
    Exit;
  B5935:
    D.ReturnFrame();
    Exit;
  B5936:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(5947); goto B5947 end else begin D.Step(5941); goto B5941 end;
  B5941:
    D.ResultWord(152);
    PC := 5946;
    D.Invoke(D.Target(7),3);
    Exit;
  B5946:
    D.ReturnFrame();
    Exit;
  B5947:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B5953:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B5959:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5963;
    D.Enter(9,D.Frame^);
    Exit;
  B5963:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6023); goto B6023 end else begin D.Step(5967); goto B5967 end;
  B5967:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5975); goto B5975 end else begin D.Step(5971); goto B5971 end;
  B5971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5974;
    D.Enter(9,D.Frame^);
    Exit;
  B5974:
    D.ReturnFrame();
    Exit;
  B5975:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5979;
    D.Enter(9,D.Frame^);
    Exit;
  B5979:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6002); goto B6002 end else begin D.Step(5983); goto B5983 end;
  B5983:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5993); goto B5993 end else begin D.Step(5987); goto B5987 end;
  B5987:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+9);
    D.ForwardWords(v1,v2,2);
    D.ReturnFrame();
    Exit;
  B5993:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := v3 or (v4);
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B6002:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6017); goto B6017 end else begin D.Step(6007); goto B6007 end;
  B6007:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 6011;
    D.Invoke(D.Target(7),4);
    Exit;
  B6011:
    D.ResultWord(168);
    PC := 6016;
    D.Invoke(D.Target(7),3);
    Exit;
  B6016:
    D.ReturnFrame();
    Exit;
  B6017:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6023:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6076); goto B6076 end else begin D.Step(6028); goto B6028 end;
  B6028:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6035;
    D.Enter(6,D.Frame^);
    Exit;
  B6035:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6059); goto B6059 end else begin D.Step(6039); goto B6039 end;
  B6039:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6049); goto B6049 end else begin D.Step(6043); goto B6043 end;
  B6043:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+9);
    D.ForwardWords(v1,v2,2);
    D.ReturnFrame();
    Exit;
  B6049:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 6053;
    D.Invoke(D.Target(7),4);
    Exit;
  B6053:
    D.ResultWord(168);
    PC := 6058;
    D.Invoke(D.Target(7),3);
    Exit;
  B6058:
    D.ReturnFrame();
    Exit;
  B6059:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6070); goto B6070 end else begin D.Step(6064); goto B6064 end;
  B6064:
    D.ResultWord(168);
    PC := 6069;
    D.Invoke(D.Target(7),3);
    Exit;
  B6069:
    D.ReturnFrame();
    Exit;
  B6070:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6082:
    v1 := D.Argument();
    begin D.Step(6083); goto B6083 end;
  B6083:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6087;
    D.Enter(9,D.Frame^);
    Exit;
  B6087:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin PC := 6151; Exit end else begin D.Step(6091); goto B6091 end;
  B6091:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6099); goto B6099 end else begin D.Step(6095); goto B6095 end;
  B6095:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6098;
    D.Enter(9,D.Frame^);
    Exit;
  B6098:
    D.ReturnFrame();
    Exit;
  B6099:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6103;
    D.Enter(9,D.Frame^);
    Exit;
  B6103:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin PC := 6130; Exit end else begin D.Step(6107); goto B6107 end;
  B6107:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6117); goto B6117 end else begin D.Step(6111); goto B6111 end;
  B6111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+9);
    D.ForwardWords(v1,v2,2);
    D.ReturnFrame();
    Exit;
  B6117:
    PC := 6119;
    D.Enter(17,D.Frame^);
    Exit;
  B6119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    PC := 6129;
    D.Enter(18,D.Frame^);
    Exit;
  end;
  procedure Routine49_1;
  label B6129, B6130, B6135, B6139, B6144, B6145, B6151, B6156, B6163, B6167, B6171, B6177, B6181, B6186, B6187, B6192, B6197, B6198, B6204;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6129: goto B6129;
      6130: goto B6130;
      6135: goto B6135;
      6139: goto B6139;
      6144: goto B6144;
      6145: goto B6145;
      6151: goto B6151;
      6156: goto B6156;
      6163: goto B6163;
      6167: goto B6167;
      6171: goto B6171;
      6177: goto B6177;
      6181: goto B6181;
      6186: goto B6186;
      6187: goto B6187;
      6192: goto B6192;
      6197: goto B6197;
      6198: goto B6198;
      6204: goto B6204;
    else D.Trap('invalid continuation') end;
  B6129:
    D.ReturnFrame();
    Exit;
  B6130:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6145); goto B6145 end else begin D.Step(6135); goto B6135 end;
  B6135:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 6139;
    D.Invoke(D.Target(7),4);
    Exit;
  B6139:
    D.ResultWord(136);
    PC := 6144;
    D.Invoke(D.Target(7),3);
    Exit;
  B6144:
    D.ReturnFrame();
    Exit;
  B6145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6151:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6204); goto B6204 end else begin D.Step(6156); goto B6156 end;
  B6156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6163;
    D.Enter(6,D.Frame^);
    Exit;
  B6163:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6187); goto B6187 end else begin D.Step(6167); goto B6167 end;
  B6167:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6177); goto B6177 end else begin D.Step(6171); goto B6171 end;
  B6171:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+9);
    D.ForwardWords(v1,v2,2);
    D.ReturnFrame();
    Exit;
  B6177:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 6181;
    D.Invoke(D.Target(7),4);
    Exit;
  B6181:
    D.ResultWord(136);
    PC := 6186;
    D.Invoke(D.Target(7),3);
    Exit;
  B6186:
    D.ReturnFrame();
    Exit;
  B6187:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6198); goto B6198 end else begin D.Step(6192); goto B6192 end;
  B6192:
    D.ResultWord(136);
    PC := 6197;
    D.Invoke(D.Target(7),3);
    Exit;
  B6197:
    D.ReturnFrame();
    Exit;
  B6198:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B6210, B6219, B6221, B6226, B6231, B6240, B6249, B6252;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6210: goto B6210;
      6219: goto B6219;
      6221: goto B6221;
      6226: goto B6226;
      6231: goto B6231;
      6240: goto B6240;
      6249: goto B6249;
      6252: goto B6252;
    else D.Trap('invalid continuation') end;
  B6210:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(6221); goto B6221 end else begin D.Step(6219); goto B6219 end;
  B6219:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6221:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 30;
    begin D.Step(6226); goto B6226 end;
  B6226:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(6240); goto B6240 end else begin D.Step(6231); goto B6231 end;
  B6231:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if Cardinal(v4)>31 then D.Trap('set element');
    v5 := LongInt(Cardinal(1) shl v4);
    v6 := v3 and not (v5);
    v7 := Ord(v6=0);
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B6240:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6226); goto B6226 end else begin D.Step(6249); goto B6249 end;
  B6249:
    D.Trap('TRAP 70');
    Exit;
  B6252:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B6253, B6268, B6276, B6280, B6290, B6299, B6302, B6306, B6310, B6314, B6321, B6324, B6325, B6330, B6335, B6343, B6354, B6359, B6365, B6377, B6387, B6410, B6416, B6420, B6424, B6434, B6437, B6438, B6442, B6446, B6456, B6462, B6471, B6476, B6480, B6485, B6486, B6492, B6497, B6504, B6508, B6518, B6524, B6528, B6533, B6534, B6539, B6544, B6545, B6551, B6557, B6561, B6565, B6571, B6574, B6575, B6579, B6583, B6589, B6595, B6604, B6609, B6613, B6618, B6619, B6625, B6630, B6637, B6641, B6647, B6653, B6657, B6662, B6663, B6668, B6673, B6674, B6680, B6686, B6687, B6691, B6695, B6699, B6703, B6705, B6715, B6716, B6721, B6725, B6726, B6732, B6737, B6744, B6748, B6752, B6753;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      6253: goto B6253;
      6268: goto B6268;
      6276: goto B6276;
      6280: goto B6280;
      6290: goto B6290;
      6299: goto B6299;
      6302: goto B6302;
      6306: goto B6306;
      6310: goto B6310;
      6314: goto B6314;
      6321: goto B6321;
      6324: goto B6324;
      6325: goto B6325;
      6330: goto B6330;
      6335: goto B6335;
      6343: goto B6343;
      6354: goto B6354;
      6359: goto B6359;
      6365: goto B6365;
      6377: goto B6377;
      6387: goto B6387;
      6410: goto B6410;
      6416: goto B6416;
      6420: goto B6420;
      6424: goto B6424;
      6434: goto B6434;
      6437: goto B6437;
      6438: goto B6438;
      6442: goto B6442;
      6446: goto B6446;
      6456: goto B6456;
      6462: goto B6462;
      6471: goto B6471;
      6476: goto B6476;
      6480: goto B6480;
      6485: goto B6485;
      6486: goto B6486;
      6492: goto B6492;
      6497: goto B6497;
      6504: goto B6504;
      6508: goto B6508;
      6518: goto B6518;
      6524: goto B6524;
      6528: goto B6528;
      6533: goto B6533;
      6534: goto B6534;
      6539: goto B6539;
      6544: goto B6544;
      6545: goto B6545;
      6551: goto B6551;
      6557: goto B6557;
      6561: goto B6561;
      6565: goto B6565;
      6571: goto B6571;
      6574: goto B6574;
      6575: goto B6575;
      6579: goto B6579;
      6583: goto B6583;
      6589: goto B6589;
      6595: goto B6595;
      6604: goto B6604;
      6609: goto B6609;
      6613: goto B6613;
      6618: goto B6618;
      6619: goto B6619;
      6625: goto B6625;
      6630: goto B6630;
      6637: goto B6637;
      6641: goto B6641;
      6647: goto B6647;
      6653: goto B6653;
      6657: goto B6657;
      6662: goto B6662;
      6663: goto B6663;
      6668: goto B6668;
      6673: goto B6673;
      6674: goto B6674;
      6680: goto B6680;
      6686: goto B6686;
      6687: goto B6687;
      6691: goto B6691;
      6695: goto B6695;
      6699: goto B6699;
      6703: goto B6703;
      6705: goto B6705;
      6715: goto B6715;
      6716: goto B6716;
      6721: goto B6721;
      6725: goto B6725;
      6726: goto B6726;
      6732: goto B6732;
      6737: goto B6737;
      6744: goto B6744;
      6748: goto B6748;
      6752: goto B6752;
      6753: goto B6753;
    else D.Trap('invalid continuation') end;
  B6253:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+922;
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 1;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    PC := 6268;
    D.Enter(28,D.Frame^);
    Exit;
  B6268:
    v1 := D.Argument();
    if (v1<0) or (v1>5) then D.Trap('range');
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 6276;
    D.Enter(28,D.Frame^);
    Exit;
  B6276:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(6290); goto B6290 end else begin D.Step(6280); goto B6280 end;
  B6280:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+20;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6290;
    D.Enter(1,D.Frame^);
    Exit;
  B6290:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(6686); goto B6686 end else begin D.Step(6299); goto B6299 end;
  B6299:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6302:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6306;
    D.Enter(9,D.Frame^);
    Exit;
  B6306:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6325); goto B6325 end else begin D.Step(6310); goto B6310 end;
  B6310:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6321); goto B6321 end else begin D.Step(6314); goto B6314 end;
  B6314:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B6321:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6324;
    D.Enter(9,D.Frame^);
    Exit;
  B6324:
    D.ReturnFrame();
    Exit;
  B6325:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6410); goto B6410 end else begin D.Step(6330); goto B6330 end;
  B6330:
    D.ResultWord(191);
    PC := 6335;
    D.Invoke(D.Target(7),3);
    Exit;
  B6335:
    v1 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.ResultWord(0);
    PC := 6343;
    D.Invoke(D.Target(7),2);
    Exit;
  B6343:
    v1 := D.ExternalAddress(D.Target(7),5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Token(0,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6354;
    D.Enter(7,D.Frame^);
    Exit;
  B6354:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(6365); goto B6365 end else begin D.Step(6359); goto B6359 end;
  B6359:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6365:
    v1 := D.ExternalWord(D.Target(7),4);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v4 > 255);
    if v5=0 then begin D.Step(6387); goto B6387 end else begin D.Step(6377); goto B6377 end;
  B6377:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6387;
    D.Enter(1,D.Frame^);
    Exit;
  B6387:
    v1 := D.ExternalWord(D.Target(7),2);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.ExternalWord(D.Target(7),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.ExternalWord(D.Target(7),4);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Words[D.Global(8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+9)] := v9;
    D.ReturnFrame();
    Exit;
  B6410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6416:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6420;
    D.Enter(9,D.Frame^);
    Exit;
  B6420:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6492); goto B6492 end else begin D.Step(6424); goto B6424 end;
  B6424:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(1065353216)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(1065353216)));
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6438); goto B6438 end else begin D.Step(6434); goto B6434 end;
  B6434:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6437;
    D.Enter(9,D.Frame^);
    Exit;
  B6437:
    D.ReturnFrame();
    Exit;
  B6438:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6442;
    D.Enter(9,D.Frame^);
    Exit;
  B6442:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6471); goto B6471 end else begin D.Step(6446); goto B6446 end;
  B6446:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(1065353216)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(1065353216)));
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6462); goto B6462 end else begin D.Step(6456); goto B6456 end;
  B6456:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+7);
    D.ForwardWords(v1,v2,2);
    D.ReturnFrame();
    Exit;
  B6462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := RealBits(RealValue(v3) * RealValue(v4));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B6471:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6486); goto B6486 end else begin D.Step(6476); goto B6476 end;
  B6476:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6480;
    D.Invoke(D.Target(7),4);
    Exit;
  B6480:
    D.ResultWord(154);
    PC := 6485;
    D.Invoke(D.Target(7),3);
    Exit;
  B6485:
    D.ReturnFrame();
    Exit;
  B6486:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6492:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6551); goto B6551 end else begin D.Step(6497); goto B6497 end;
  B6497:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+9);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6504;
    D.Enter(6,D.Frame^);
    Exit;
  B6504:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6534); goto B6534 end else begin D.Step(6508); goto B6508 end;
  B6508:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(1065353216)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(1065353216)));
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6524); goto B6524 end else begin D.Step(6518); goto B6518 end;
  B6518:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+7);
    D.ForwardWords(v1,v2,2);
    D.ReturnFrame();
    Exit;
  B6524:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 6528;
    D.Invoke(D.Target(7),4);
    Exit;
  B6528:
    D.ResultWord(154);
    PC := 6533;
    D.Invoke(D.Target(7),3);
    Exit;
  B6533:
    D.ReturnFrame();
    Exit;
  B6534:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6545); goto B6545 end else begin D.Step(6539); goto B6539 end;
  B6539:
    D.ResultWord(154);
    PC := 6544;
    D.Invoke(D.Target(7),3);
    Exit;
  B6544:
    D.ReturnFrame();
    Exit;
  B6545:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6557:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6561;
    D.Enter(9,D.Frame^);
    Exit;
  B6561:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6625); goto B6625 end else begin D.Step(6565); goto B6565 end;
  B6565:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6575); goto B6575 end else begin D.Step(6571); goto B6571 end;
  B6571:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6574;
    D.Enter(9,D.Frame^);
    Exit;
  B6574:
    D.ReturnFrame();
    Exit;
  B6575:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6579;
    D.Enter(9,D.Frame^);
    Exit;
  B6579:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6604); goto B6604 end else begin D.Step(6583); goto B6583 end;
  B6583:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6595); goto B6595 end else begin D.Step(6589); goto B6589 end;
  B6589:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+7);
    D.ForwardWords(v1,v2,2);
    D.ReturnFrame();
    Exit;
  B6595:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := v3 and (v4);
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B6604:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6619); goto B6619 end else begin D.Step(6609); goto B6609 end;
  B6609:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6613;
    D.Invoke(D.Target(7),4);
    Exit;
  B6613:
    D.ResultWord(169);
    PC := 6618;
    D.Invoke(D.Target(7),3);
    Exit;
  B6618:
    D.ReturnFrame();
    Exit;
  B6619:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6625:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6680); goto B6680 end else begin D.Step(6630); goto B6630 end;
  B6630:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+9);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6637;
    D.Enter(6,D.Frame^);
    Exit;
  B6637:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6663); goto B6663 end else begin D.Step(6641); goto B6641 end;
  B6641:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6653); goto B6653 end else begin D.Step(6647); goto B6647 end;
  B6647:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+7);
    D.ForwardWords(v1,v2,2);
    D.ReturnFrame();
    Exit;
  B6653:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 6657;
    D.Invoke(D.Target(7),4);
    Exit;
  B6657:
    D.ResultWord(169);
    PC := 6662;
    D.Invoke(D.Target(7),3);
    Exit;
  B6662:
    D.ReturnFrame();
    Exit;
  B6663:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6674); goto B6674 end else begin D.Step(6668); goto B6668 end;
  B6668:
    D.ResultWord(169);
    PC := 6673;
    D.Invoke(D.Target(7),3);
    Exit;
  B6673:
    D.ReturnFrame();
    Exit;
  B6674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6680:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6686:
    v1 := D.Argument();
    begin D.Step(6687); goto B6687 end;
  B6687:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6691;
    D.Enter(9,D.Frame^);
    Exit;
  B6691:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6732); goto B6732 end else begin D.Step(6695); goto B6695 end;
  B6695:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6699;
    D.Enter(9,D.Frame^);
    Exit;
  B6699:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6716); goto B6716 end else begin D.Step(6703); goto B6703 end;
  B6703:
    PC := 6705;
    D.Enter(17,D.Frame^);
    Exit;
  B6705:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) * (v3));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    PC := 6715;
    D.Enter(18,D.Frame^);
    Exit;
  B6715:
    D.ReturnFrame();
    Exit;
  B6716:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6726); goto B6726 end else begin D.Step(6721); goto B6721 end;
  B6721:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6725;
    D.Invoke(D.Target(7),28);
    Exit;
  B6725:
    D.ReturnFrame();
    Exit;
  B6726:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6732:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin PC := 6770; Exit end else begin D.Step(6737); goto B6737 end;
  B6737:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+9);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6744;
    D.Enter(6,D.Frame^);
    Exit;
  B6744:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6753); goto B6753 end else begin D.Step(6748); goto B6748 end;
  B6748:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 6752;
    D.Invoke(D.Target(7),28);
    Exit;
  B6752:
    D.ReturnFrame();
    Exit;
  B6753:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin PC := 6764; Exit end else begin PC := 6758; Exit end;
  end;
  procedure Routine51_1;
  label B6758, B6763, B6764, B6770;
  var v1, v2: LongInt;
  begin
    case PC of
      6758: goto B6758;
      6763: goto B6763;
      6764: goto B6764;
      6770: goto B6770;
    else D.Trap('invalid continuation') end;
  B6758:
    D.ResultWord(138);
    PC := 6763;
    D.Invoke(D.Target(7),3);
    Exit;
  B6763:
    D.ReturnFrame();
    Exit;
  B6764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6770:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B6776, B6791, B6799, B6803, B6813, B6821, B6824, B6828, B6832, B6839, B6843, B6852, B6857, B6861, B6868, B6873, B6874, B6880, B6885, B6892, B6896, B6902, B6908, B6912, B6917, B6918, B6923, B6928, B6929, B6935, B6941, B6945, B6949, B6956, B6960, B6969, B6974, B6978, B6985, B6990, B6991, B6997, B7002, B7009, B7013, B7017, B7023, B7027, B7032, B7033, B7038, B7043, B7044, B7050, B7056, B7057, B7061, B7065, B7072, B7076, B7078, B7088, B7089, B7094, B7098, B7105, B7110, B7111, B7115, B7122, B7127, B7128, B7134, B7139, B7146, B7150, B7154, B7160, B7164, B7169, B7170, B7175, B7180, B7181, B7187;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6776: goto B6776;
      6791: goto B6791;
      6799: goto B6799;
      6803: goto B6803;
      6813: goto B6813;
      6821: goto B6821;
      6824: goto B6824;
      6828: goto B6828;
      6832: goto B6832;
      6839: goto B6839;
      6843: goto B6843;
      6852: goto B6852;
      6857: goto B6857;
      6861: goto B6861;
      6868: goto B6868;
      6873: goto B6873;
      6874: goto B6874;
      6880: goto B6880;
      6885: goto B6885;
      6892: goto B6892;
      6896: goto B6896;
      6902: goto B6902;
      6908: goto B6908;
      6912: goto B6912;
      6917: goto B6917;
      6918: goto B6918;
      6923: goto B6923;
      6928: goto B6928;
      6929: goto B6929;
      6935: goto B6935;
      6941: goto B6941;
      6945: goto B6945;
      6949: goto B6949;
      6956: goto B6956;
      6960: goto B6960;
      6969: goto B6969;
      6974: goto B6974;
      6978: goto B6978;
      6985: goto B6985;
      6990: goto B6990;
      6991: goto B6991;
      6997: goto B6997;
      7002: goto B7002;
      7009: goto B7009;
      7013: goto B7013;
      7017: goto B7017;
      7023: goto B7023;
      7027: goto B7027;
      7032: goto B7032;
      7033: goto B7033;
      7038: goto B7038;
      7043: goto B7043;
      7044: goto B7044;
      7050: goto B7050;
      7056: goto B7056;
      7057: goto B7057;
      7061: goto B7061;
      7065: goto B7065;
      7072: goto B7072;
      7076: goto B7076;
      7078: goto B7078;
      7088: goto B7088;
      7089: goto B7089;
      7094: goto B7094;
      7098: goto B7098;
      7105: goto B7105;
      7110: goto B7110;
      7111: goto B7111;
      7115: goto B7115;
      7122: goto B7122;
      7127: goto B7127;
      7128: goto B7128;
      7134: goto B7134;
      7139: goto B7139;
      7146: goto B7146;
      7150: goto B7150;
      7154: goto B7154;
      7160: goto B7160;
      7164: goto B7164;
      7169: goto B7169;
      7170: goto B7170;
      7175: goto B7175;
      7180: goto B7180;
      7181: goto B7181;
      7187: goto B7187;
    else D.Trap('invalid continuation') end;
  B6776:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+926;
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 1;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    PC := 6791;
    D.Enter(28,D.Frame^);
    Exit;
  B6791:
    v1 := D.Argument();
    if (v1<0) or (v1>5) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 6799;
    D.Enter(28,D.Frame^);
    Exit;
  B6799:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(6813); goto B6813 end else begin D.Step(6803); goto B6803 end;
  B6803:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+20;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6813;
    D.Enter(1,D.Frame^);
    Exit;
  B6813:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(7056); goto B7056 end else begin D.Step(6821); goto B6821 end;
  B6821:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6824:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6828;
    D.Enter(9,D.Frame^);
    Exit;
  B6828:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6880); goto B6880 end else begin D.Step(6832); goto B6832 end;
  B6832:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6839;
    D.Enter(8,D.Frame^);
    Exit;
  B6839:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6852); goto B6852 end else begin D.Step(6843); goto B6843 end;
  B6843:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := RealBits(RealValue(v3) - RealValue(v4));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B6852:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6874); goto B6874 end else begin D.Step(6857); goto B6857 end;
  B6857:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 6861;
    D.Invoke(D.Target(7),4);
    Exit;
  B6861:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6868;
    D.Enter(7,D.Frame^);
    Exit;
  B6868:
    D.ResultWord(153);
    PC := 6873;
    D.Invoke(D.Target(7),3);
    Exit;
  B6873:
    D.ReturnFrame();
    Exit;
  B6874:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6880:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6935); goto B6935 end else begin D.Step(6885); goto B6885 end;
  B6885:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6892;
    D.Enter(6,D.Frame^);
    Exit;
  B6892:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6918); goto B6918 end else begin D.Step(6896); goto B6896 end;
  B6896:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(0)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(0)));
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6908); goto B6908 end else begin D.Step(6902); goto B6902 end;
  B6902:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+9);
    D.ForwardWords(v1,v2,2);
    D.ReturnFrame();
    Exit;
  B6908:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 6912;
    D.Invoke(D.Target(7),4);
    Exit;
  B6912:
    D.ResultWord(153);
    PC := 6917;
    D.Invoke(D.Target(7),3);
    Exit;
  B6917:
    D.ReturnFrame();
    Exit;
  B6918:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6929); goto B6929 end else begin D.Step(6923); goto B6923 end;
  B6923:
    D.ResultWord(153);
    PC := 6928;
    D.Invoke(D.Target(7),3);
    Exit;
  B6928:
    D.ReturnFrame();
    Exit;
  B6929:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6935:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6941:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6945;
    D.Enter(9,D.Frame^);
    Exit;
  B6945:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6997); goto B6997 end else begin D.Step(6949); goto B6949 end;
  B6949:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6956;
    D.Enter(8,D.Frame^);
    Exit;
  B6956:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6969); goto B6969 end else begin D.Step(6960); goto B6960 end;
  B6960:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := v3 and not (v4);
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B6969:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(6991); goto B6991 end else begin D.Step(6974); goto B6974 end;
  B6974:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 6978;
    D.Invoke(D.Target(7),4);
    Exit;
  B6978:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6985;
    D.Enter(7,D.Frame^);
    Exit;
  B6985:
    D.ResultWord(171);
    PC := 6990;
    D.Invoke(D.Target(7),3);
    Exit;
  B6990:
    D.ReturnFrame();
    Exit;
  B6991:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B6997:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7050); goto B7050 end else begin D.Step(7002); goto B7002 end;
  B7002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7009;
    D.Enter(6,D.Frame^);
    Exit;
  B7009:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7033); goto B7033 end else begin D.Step(7013); goto B7013 end;
  B7013:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7023); goto B7023 end else begin D.Step(7017); goto B7017 end;
  B7017:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+9);
    D.ForwardWords(v1,v2,2);
    D.ReturnFrame();
    Exit;
  B7023:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 7027;
    D.Invoke(D.Target(7),4);
    Exit;
  B7027:
    D.ResultWord(171);
    PC := 7032;
    D.Invoke(D.Target(7),3);
    Exit;
  B7032:
    D.ReturnFrame();
    Exit;
  B7033:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7044); goto B7044 end else begin D.Step(7038); goto B7038 end;
  B7038:
    D.ResultWord(171);
    PC := 7043;
    D.Invoke(D.Target(7),3);
    Exit;
  B7043:
    D.ReturnFrame();
    Exit;
  B7044:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7050:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7056:
    v1 := D.Argument();
    begin D.Step(7057); goto B7057 end;
  B7057:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7061;
    D.Enter(9,D.Frame^);
    Exit;
  B7061:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7134); goto B7134 end else begin D.Step(7065); goto B7065 end;
  B7065:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7072;
    D.Enter(8,D.Frame^);
    Exit;
  B7072:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7089); goto B7089 end else begin D.Step(7076); goto B7076 end;
  B7076:
    PC := 7078;
    D.Enter(17,D.Frame^);
    Exit;
  B7078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    PC := 7088;
    D.Enter(18,D.Frame^);
    Exit;
  B7088:
    D.ReturnFrame();
    Exit;
  B7089:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7128); goto B7128 end else begin D.Step(7094); goto B7094 end;
  B7094:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7111); goto B7111 end else begin D.Step(7098); goto B7098 end;
  B7098:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7105;
    D.Enter(7,D.Frame^);
    Exit;
  B7105:
    D.ResultWord(167);
    PC := 7110;
    D.Invoke(D.Target(7),3);
    Exit;
  B7110:
    D.ReturnFrame();
    Exit;
  B7111:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 7115;
    D.Invoke(D.Target(7),4);
    Exit;
  B7115:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7122;
    D.Enter(7,D.Frame^);
    Exit;
  B7122:
    D.ResultWord(137);
    PC := 7127;
    D.Invoke(D.Target(7),3);
    Exit;
  B7127:
    D.ReturnFrame();
    Exit;
  B7128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7134:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7187); goto B7187 end else begin D.Step(7139); goto B7139 end;
  B7139:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+11);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7146;
    D.Enter(6,D.Frame^);
    Exit;
  B7146:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7170); goto B7170 end else begin D.Step(7150); goto B7150 end;
  B7150:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7160); goto B7160 end else begin D.Step(7154); goto B7154 end;
  B7154:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+9);
    D.ForwardWords(v1,v2,2);
    D.ReturnFrame();
    Exit;
  B7160:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 7164;
    D.Invoke(D.Target(7),4);
    Exit;
  B7164:
    D.ResultWord(137);
    PC := 7169;
    D.Invoke(D.Target(7),3);
    Exit;
  B7169:
    D.ReturnFrame();
    Exit;
  B7170:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7181); goto B7181 end else begin D.Step(7175); goto B7175 end;
  B7175:
    D.ResultWord(137);
    PC := 7180;
    D.Invoke(D.Target(7),3);
    Exit;
  B7180:
    D.ReturnFrame();
    Exit;
  B7181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7187:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B7193, B7204, B7211, B7214, B7217, B7222, B7228, B7234, B7239, B7240, B7246, B7249, B7259, B7265, B7268, B7278, B7281, B7294, B7310, B7315, B7322, B7328, B7332, B7337, B7338, B7339, B7342, B7347, B7349, B7356, B7357, B7363, B7368;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7193: goto B7193;
      7204: goto B7204;
      7211: goto B7211;
      7214: goto B7214;
      7217: goto B7217;
      7222: goto B7222;
      7228: goto B7228;
      7234: goto B7234;
      7239: goto B7239;
      7240: goto B7240;
      7246: goto B7246;
      7249: goto B7249;
      7259: goto B7259;
      7265: goto B7265;
      7268: goto B7268;
      7278: goto B7278;
      7281: goto B7281;
      7294: goto B7294;
      7310: goto B7310;
      7315: goto B7315;
      7322: goto B7322;
      7328: goto B7328;
      7332: goto B7332;
      7337: goto B7337;
      7338: goto B7338;
      7339: goto B7339;
      7342: goto B7342;
      7347: goto B7347;
      7349: goto B7349;
      7356: goto B7356;
      7357: goto B7357;
      7363: goto B7363;
      7368: goto B7368;
    else D.Trap('invalid continuation') end;
  B7193:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+930;
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 7204;
    D.Enter(28,D.Frame^);
    Exit;
  B7204:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(7338); goto B7338 end else begin D.Step(7211); goto B7211 end;
  B7211:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7217;
    D.Enter(9,D.Frame^);
    Exit;
  B7217:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7228); goto B7228 end else begin D.Step(7222); goto B7222 end;
  B7222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := RealBits(-RealValue(v2));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B7228:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(7368); goto B7368 end else begin D.Step(7234); goto B7234 end;
  B7234:
    D.ResultWord(158);
    PC := 7239;
    D.Invoke(D.Target(7),3);
    Exit;
  B7239:
    D.ReturnFrame();
    Exit;
  B7240:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7246;
    D.Enter(11,D.Frame^);
    Exit;
  B7246:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(7259); goto B7259 end else begin D.Step(7249); goto B7249 end;
  B7249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7259;
    D.Enter(1,D.Frame^);
    Exit;
  B7259:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7265;
    D.Enter(12,D.Frame^);
    Exit;
  B7265:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(7278); goto B7278 end else begin D.Step(7268); goto B7268 end;
  B7268:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7278;
    D.Enter(1,D.Frame^);
    Exit;
  B7278:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7281;
    D.Enter(9,D.Frame^);
    Exit;
  B7281:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(7310); goto B7310 end else begin D.Step(7294); goto B7294 end;
  B7294:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(7294); goto B7294 end else begin D.Step(7310); goto B7310 end;
  B7310:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7322); goto B7322 end else begin D.Step(7315); goto B7315 end;
  B7315:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := v2 xor (v3);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.ReturnFrame();
    Exit;
  B7322:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(7368); goto B7368 end else begin D.Step(7328); goto B7328 end;
  B7328:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 7332;
    D.Invoke(D.Target(7),4);
    Exit;
  B7332:
    D.ResultWord(170);
    PC := 7337;
    D.Invoke(D.Target(7),3);
    Exit;
  B7337:
    D.ReturnFrame();
    Exit;
  B7338:
    v1 := D.Argument();
    begin D.Step(7339); goto B7339 end;
  B7339:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7342;
    D.Enter(9,D.Frame^);
    Exit;
  B7342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7357); goto B7357 end else begin D.Step(7347); goto B7347 end;
  B7347:
    PC := 7349;
    D.Enter(17,D.Frame^);
    Exit;
  B7349:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    PC := 7356;
    D.Enter(18,D.Frame^);
    Exit;
  B7356:
    D.ReturnFrame();
    Exit;
  B7357:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(7368); goto B7368 end else begin D.Step(7363); goto B7363 end;
  B7363:
    D.ResultWord(167);
    PC := 7368;
    D.Invoke(D.Target(7),3);
    Exit;
  B7368:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B7369, B7376, B7380, B7383, B7388, B7394, B7400, B7405, B7406, B7409, B7414, B7420, B7426, B7431;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7369: goto B7369;
      7376: goto B7376;
      7380: goto B7380;
      7383: goto B7383;
      7388: goto B7388;
      7394: goto B7394;
      7400: goto B7400;
      7405: goto B7405;
      7406: goto B7406;
      7409: goto B7409;
      7414: goto B7414;
      7420: goto B7420;
      7426: goto B7426;
      7431: goto B7431;
    else D.Trap('invalid continuation') end;
  B7369:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 7376;
    D.Enter(28,D.Frame^);
    Exit;
  B7376:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7406); goto B7406 end else begin D.Step(7380); goto B7380 end;
  B7380:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7383;
    D.Enter(9,D.Frame^);
    Exit;
  B7383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7394); goto B7394 end else begin D.Step(7388); goto B7388 end;
  B7388:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := RealBits(Abs(RealValue(v2)));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B7394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(7431); goto B7431 end else begin D.Step(7400); goto B7400 end;
  B7400:
    D.ResultWord(157);
    PC := 7405;
    D.Invoke(D.Target(7),3);
    Exit;
  B7405:
    D.ReturnFrame();
    Exit;
  B7406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7409;
    D.Enter(9,D.Frame^);
    Exit;
  B7409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(7420); goto B7420 end else begin D.Step(7414); goto B7414 end;
  B7414:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Abs(v2);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B7420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(7431); goto B7431 end else begin D.Step(7426); goto B7426 end;
  B7426:
    D.ResultWord(166);
    PC := 7431;
    D.Invoke(D.Target(7),3);
    Exit;
  B7431:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B7432, B7444, B7448, B7455, B7459, B7468, B7473, B7477, B7481, B7486, B7487, B7493, B7498, B7505, B7509, B7513, B7514, B7519, B7524, B7525, B7531;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      7432: goto B7432;
      7444: goto B7444;
      7448: goto B7448;
      7455: goto B7455;
      7459: goto B7459;
      7468: goto B7468;
      7473: goto B7473;
      7477: goto B7477;
      7481: goto B7481;
      7486: goto B7486;
      7487: goto B7487;
      7493: goto B7493;
      7498: goto B7498;
      7505: goto B7505;
      7509: goto B7509;
      7513: goto B7513;
      7514: goto B7514;
      7519: goto B7519;
      7524: goto B7524;
      7525: goto B7525;
      7531: goto B7531;
    else D.Trap('invalid continuation') end;
  B7432:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 1;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(D.Frame^+9);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 7444;
    D.Enter(9,D.Frame^);
    Exit;
  B7444:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7493); goto B7493 end else begin D.Step(7448); goto B7448 end;
  B7448:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7455;
    D.Enter(8,D.Frame^);
    Exit;
  B7455:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7468); goto B7468 end else begin D.Step(7459); goto B7459 end;
  B7459:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B7468:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7487); goto B7487 end else begin D.Step(7473); goto B7473 end;
  B7473:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 7477;
    D.Invoke(D.Target(7),4);
    Exit;
  B7477:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7481;
    D.Enter(9,D.Frame^);
    Exit;
  B7481:
    D.ResultWord(139);
    PC := 7486;
    D.Invoke(D.Target(7),3);
    Exit;
  B7486:
    D.ReturnFrame();
    Exit;
  B7487:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7493:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7531); goto B7531 end else begin D.Step(7498); goto B7498 end;
  B7498:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7505;
    D.Enter(6,D.Frame^);
    Exit;
  B7505:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7514); goto B7514 end else begin D.Step(7509); goto B7509 end;
  B7509:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7513;
    D.Invoke(D.Target(7),29);
    Exit;
  B7513:
    D.ReturnFrame();
    Exit;
  B7514:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7525); goto B7525 end else begin D.Step(7519); goto B7519 end;
  B7519:
    D.ResultWord(139);
    PC := 7524;
    D.Invoke(D.Target(7),3);
    Exit;
  B7524:
    D.ReturnFrame();
    Exit;
  B7525:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7531:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B7537, B7549, B7553, B7560, B7564, B7573, B7578, B7582, B7586, B7591, B7592, B7598, B7603, B7610, B7614, B7619, B7621, B7634, B7650, B7654, B7659, B7660, B7664, B7669, B7670, B7675, B7680, B7681, B7687;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7537: goto B7537;
      7549: goto B7549;
      7553: goto B7553;
      7560: goto B7560;
      7564: goto B7564;
      7573: goto B7573;
      7578: goto B7578;
      7582: goto B7582;
      7586: goto B7586;
      7591: goto B7591;
      7592: goto B7592;
      7598: goto B7598;
      7603: goto B7603;
      7610: goto B7610;
      7614: goto B7614;
      7619: goto B7619;
      7621: goto B7621;
      7634: goto B7634;
      7650: goto B7650;
      7654: goto B7654;
      7659: goto B7659;
      7660: goto B7660;
      7664: goto B7664;
      7669: goto B7669;
      7670: goto B7670;
      7675: goto B7675;
      7680: goto B7680;
      7681: goto B7681;
      7687: goto B7687;
    else D.Trap('invalid continuation') end;
  B7537:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 1;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(D.Frame^+9);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 7549;
    D.Enter(9,D.Frame^);
    Exit;
  B7549:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7598); goto B7598 end else begin D.Step(7553); goto B7553 end;
  B7553:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7560;
    D.Enter(8,D.Frame^);
    Exit;
  B7560:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7573); goto B7573 end else begin D.Step(7564); goto B7564 end;
  B7564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdMod);
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B7573:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7592); goto B7592 end else begin D.Step(7578); goto B7578 end;
  B7578:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 7582;
    D.Invoke(D.Target(7),4);
    Exit;
  B7582:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7586;
    D.Enter(9,D.Frame^);
    Exit;
  B7586:
    D.ResultWord(175);
    PC := 7591;
    D.Invoke(D.Target(7),3);
    Exit;
  B7591:
    D.ReturnFrame();
    Exit;
  B7592:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7598:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7687); goto B7687 end else begin D.Step(7603); goto B7603 end;
  B7603:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7610;
    D.Enter(6,D.Frame^);
    Exit;
  B7610:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7670); goto B7670 end else begin D.Step(7614); goto B7614 end;
  B7614:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7619;
    D.Enter(50,D.Frame^);
    Exit;
  B7619:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7660); goto B7660 end else begin D.Step(7621); goto B7621 end;
  B7621:
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(7650); goto B7650 end else begin D.Step(7634); goto B7634 end;
  B7634:
    v1 := D.Check(D.Frame^+13);
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(7634); goto B7634 end else begin D.Step(7650); goto B7650 end;
  B7650:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 7654;
    D.Invoke(D.Target(7),4);
    Exit;
  B7654:
    D.ResultWord(169);
    PC := 7659;
    D.Invoke(D.Target(7),3);
    Exit;
  B7659:
    D.ReturnFrame();
    Exit;
  B7660:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7664;
    D.Invoke(D.Target(7),4);
    Exit;
  B7664:
    D.ResultWord(175);
    PC := 7669;
    D.Invoke(D.Target(7),3);
    Exit;
  B7669:
    D.ReturnFrame();
    Exit;
  B7670:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7681); goto B7681 end else begin D.Step(7675); goto B7675 end;
  B7675:
    D.ResultWord(175);
    PC := 7680;
    D.Invoke(D.Target(7),3);
    Exit;
  B7680:
    D.ReturnFrame();
    Exit;
  B7681:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7687:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B7693, B7705, B7711, B7715, B7725, B7732, B7740, B7743, B7747, B7754, B7758, B7767, B7772, B7776, B7780, B7785, B7786, B7792, B7797, B7804, B7808, B7818, B7819, B7829, B7834, B7835, B7839, B7844, B7845, B7850, B7855, B7856, B7862, B7868, B7872, B7879, B7883, B7892, B7897, B7901, B7904, B7905, B7909, B7913, B7918, B7919, B7925, B7930, B7937, B7941, B7945, B7946, B7950, B7955, B7956, B7961, B7966, B7967, B7973, B7979, B7980, B7984, B7991, B7995, B8005, B8010, B8014, B8018, B8023, B8027, B8028, B8034, B8039, B8046, B8050, B8055, B8056, B8062, B8067, B8068, B8073, B8075, B8079, B8084, B8088, B8089, B8093, B8098, B8102, B8103, B8108, B8113, B8117, B8118, B8124;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7693: goto B7693;
      7705: goto B7705;
      7711: goto B7711;
      7715: goto B7715;
      7725: goto B7725;
      7732: goto B7732;
      7740: goto B7740;
      7743: goto B7743;
      7747: goto B7747;
      7754: goto B7754;
      7758: goto B7758;
      7767: goto B7767;
      7772: goto B7772;
      7776: goto B7776;
      7780: goto B7780;
      7785: goto B7785;
      7786: goto B7786;
      7792: goto B7792;
      7797: goto B7797;
      7804: goto B7804;
      7808: goto B7808;
      7818: goto B7818;
      7819: goto B7819;
      7829: goto B7829;
      7834: goto B7834;
      7835: goto B7835;
      7839: goto B7839;
      7844: goto B7844;
      7845: goto B7845;
      7850: goto B7850;
      7855: goto B7855;
      7856: goto B7856;
      7862: goto B7862;
      7868: goto B7868;
      7872: goto B7872;
      7879: goto B7879;
      7883: goto B7883;
      7892: goto B7892;
      7897: goto B7897;
      7901: goto B7901;
      7904: goto B7904;
      7905: goto B7905;
      7909: goto B7909;
      7913: goto B7913;
      7918: goto B7918;
      7919: goto B7919;
      7925: goto B7925;
      7930: goto B7930;
      7937: goto B7937;
      7941: goto B7941;
      7945: goto B7945;
      7946: goto B7946;
      7950: goto B7950;
      7955: goto B7955;
      7956: goto B7956;
      7961: goto B7961;
      7966: goto B7966;
      7967: goto B7967;
      7973: goto B7973;
      7979: goto B7979;
      7980: goto B7980;
      7984: goto B7984;
      7991: goto B7991;
      7995: goto B7995;
      8005: goto B8005;
      8010: goto B8010;
      8014: goto B8014;
      8018: goto B8018;
      8023: goto B8023;
      8027: goto B8027;
      8028: goto B8028;
      8034: goto B8034;
      8039: goto B8039;
      8046: goto B8046;
      8050: goto B8050;
      8055: goto B8055;
      8056: goto B8056;
      8062: goto B8062;
      8067: goto B8067;
      8068: goto B8068;
      8073: goto B8073;
      8075: goto B8075;
      8079: goto B8079;
      8084: goto B8084;
      8088: goto B8088;
      8089: goto B8089;
      8093: goto B8093;
      8098: goto B8098;
      8102: goto B8102;
      8103: goto B8103;
      8108: goto B8108;
      8113: goto B8113;
      8117: goto B8117;
      8118: goto B8118;
      8124: goto B8124;
    else D.Trap('invalid continuation') end;
  B7693:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+934;
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    PC := 7705;
    D.Enter(28,D.Frame^);
    Exit;
  B7705:
    v1 := D.Argument();
    if (v1<0) or (v1>5) then D.Trap('range');
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 7711;
    D.Enter(28,D.Frame^);
    Exit;
  B7711:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(7725); goto B7725 end else begin D.Step(7715); goto B7715 end;
  B7715:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+20;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 7725;
    D.Enter(1,D.Frame^);
    Exit;
  B7725:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7732;
    D.Enter(9,D.Frame^);
    Exit;
  B7732:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(7979); goto B7979 end else begin D.Step(7740); goto B7740 end;
  B7740:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7743:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7792); goto B7792 end else begin D.Step(7747); goto B7747 end;
  B7747:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7754;
    D.Enter(8,D.Frame^);
    Exit;
  B7754:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7767); goto B7767 end else begin D.Step(7758); goto B7758 end;
  B7758:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if RealValue(v4)=0 then D.Trap('real division by zero');
    v5 := RealBits(RealValue(v3) / RealValue(v4));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B7767:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7786); goto B7786 end else begin D.Step(7772); goto B7772 end;
  B7772:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 7776;
    D.Invoke(D.Target(7),4);
    Exit;
  B7776:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7780;
    D.Enter(9,D.Frame^);
    Exit;
  B7780:
    D.ResultWord(155);
    PC := 7785;
    D.Invoke(D.Target(7),3);
    Exit;
  B7785:
    D.ReturnFrame();
    Exit;
  B7786:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7792:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7862); goto B7862 end else begin D.Step(7797); goto B7797 end;
  B7797:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7804;
    D.Enter(6,D.Frame^);
    Exit;
  B7804:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7845); goto B7845 end else begin D.Step(7808); goto B7808 end;
  B7808:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(1065353216)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(1065353216)));
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(7819); goto B7819 end else begin D.Step(7818); goto B7818 end;
  B7818:
    D.ReturnFrame();
    Exit;
  B7819:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(-1082130432)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(-1082130432)));
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(7835); goto B7835 end else begin D.Step(7829); goto B7829 end;
  B7829:
    D.ResultWord(158);
    PC := 7834;
    D.Invoke(D.Target(7),3);
    Exit;
  B7834:
    D.ReturnFrame();
    Exit;
  B7835:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7839;
    D.Invoke(D.Target(7),4);
    Exit;
  B7839:
    D.ResultWord(155);
    PC := 7844;
    D.Invoke(D.Target(7),3);
    Exit;
  B7844:
    D.ReturnFrame();
    Exit;
  B7845:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7856); goto B7856 end else begin D.Step(7850); goto B7850 end;
  B7850:
    D.ResultWord(155);
    PC := 7855;
    D.Invoke(D.Target(7),3);
    Exit;
  B7855:
    D.ReturnFrame();
    Exit;
  B7856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7868:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7925); goto B7925 end else begin D.Step(7872); goto B7872 end;
  B7872:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7879;
    D.Enter(8,D.Frame^);
    Exit;
  B7879:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7892); goto B7892 end else begin D.Step(7883); goto B7883 end;
  B7883:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := v3 xor (v4);
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B7892:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7919); goto B7919 end else begin D.Step(7897); goto B7897 end;
  B7897:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7905); goto B7905 end else begin D.Step(7901); goto B7901 end;
  B7901:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7904;
    D.Enter(9,D.Frame^);
    Exit;
  B7904:
    D.ReturnFrame();
    Exit;
  B7905:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 7909;
    D.Invoke(D.Target(7),4);
    Exit;
  B7909:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7913;
    D.Enter(9,D.Frame^);
    Exit;
  B7913:
    D.ResultWord(170);
    PC := 7918;
    D.Invoke(D.Target(7),3);
    Exit;
  B7918:
    D.ReturnFrame();
    Exit;
  B7919:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7925:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7973); goto B7973 end else begin D.Step(7930); goto B7930 end;
  B7930:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7937;
    D.Enter(6,D.Frame^);
    Exit;
  B7937:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7956); goto B7956 end else begin D.Step(7941); goto B7941 end;
  B7941:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7946); goto B7946 end else begin D.Step(7945); goto B7945 end;
  B7945:
    D.ReturnFrame();
    Exit;
  B7946:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 7950;
    D.Invoke(D.Target(7),4);
    Exit;
  B7950:
    D.ResultWord(170);
    PC := 7955;
    D.Invoke(D.Target(7),3);
    Exit;
  B7955:
    D.ReturnFrame();
    Exit;
  B7956:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(7967); goto B7967 end else begin D.Step(7961); goto B7961 end;
  B7961:
    D.ResultWord(170);
    PC := 7966;
    D.Invoke(D.Target(7),3);
    Exit;
  B7966:
    D.ReturnFrame();
    Exit;
  B7967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7973:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B7979:
    v1 := D.Argument();
    begin D.Step(7980); goto B7980 end;
  B7980:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8034); goto B8034 end else begin D.Step(7984); goto B7984 end;
  B7984:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7991;
    D.Enter(8,D.Frame^);
    Exit;
  B7991:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8005); goto B8005 end else begin D.Step(7995); goto B7995 end;
  B7995:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdQuot);
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B8005:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8028); goto B8028 end else begin D.Step(8010); goto B8010 end;
  B8010:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 8014;
    D.Invoke(D.Target(7),4);
    Exit;
  B8014:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8018;
    D.Enter(9,D.Frame^);
    Exit;
  B8018:
    D.ResultWord(227);
    PC := 8023;
    D.Invoke(D.Target(7),3);
    Exit;
  B8023:
    D.ResultWord(1);
    PC := 8027;
    D.Invoke(D.Target(7),2);
    Exit;
  B8027:
    D.ReturnFrame();
    Exit;
  B8028:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B8034:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8124); goto B8124 end else begin D.Step(8039); goto B8039 end;
  B8039:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8046;
    D.Enter(6,D.Frame^);
    Exit;
  B8046:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8103); goto B8103 end else begin D.Step(8050); goto B8050 end;
  B8050:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8056); goto B8056 end else begin D.Step(8055); goto B8055 end;
  B8055:
    D.ReturnFrame();
    Exit;
  B8056:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(8068); goto B8068 end else begin D.Step(8062); goto B8062 end;
  B8062:
    D.ResultWord(167);
    PC := 8067;
    D.Invoke(D.Target(7),3);
    Exit;
  B8067:
    D.ReturnFrame();
    Exit;
  B8068:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8073;
    D.Enter(50,D.Frame^);
    Exit;
  B8073:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8089); goto B8089 end else begin D.Step(8075); goto B8075 end;
  B8075:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 8079;
    D.Invoke(D.Target(7),4);
    Exit;
  B8079:
    D.ResultWord(227);
    PC := 8084;
    D.Invoke(D.Target(7),3);
    Exit;
  B8084:
    D.ResultWord(0);
    PC := 8088;
    D.Invoke(D.Target(7),2);
    Exit;
  B8088:
    D.ReturnFrame();
    Exit;
  B8089:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 8093;
    D.Invoke(D.Target(7),4);
    Exit;
  B8093:
    D.ResultWord(227);
    PC := 8098;
    D.Invoke(D.Target(7),3);
    Exit;
  B8098:
    D.ResultWord(1);
    PC := 8102;
    D.Invoke(D.Target(7),2);
    Exit;
  B8102:
    D.ReturnFrame();
    Exit;
  B8103:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8118); goto B8118 end else begin D.Step(8108); goto B8108 end;
  B8108:
    D.ResultWord(227);
    PC := 8113;
    D.Invoke(D.Target(7),3);
    Exit;
  B8113:
    D.ResultWord(1);
    PC := 8117;
    D.Invoke(D.Target(7),2);
    Exit;
  B8117:
    D.ReturnFrame();
    Exit;
  B8118:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B8124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B8130, B8142, B8146, B8153, B8157, B8167, B8172, B8176, B8180, B8185, B8189, B8190, B8196, B8201, B8208, B8212, B8217, B8219, B8232, B8248, B8252, B8257, B8261, B8262, B8266, B8271, B8275, B8276, B8281, B8286, B8290, B8291, B8297;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      8130: goto B8130;
      8142: goto B8142;
      8146: goto B8146;
      8153: goto B8153;
      8157: goto B8157;
      8167: goto B8167;
      8172: goto B8172;
      8176: goto B8176;
      8180: goto B8180;
      8185: goto B8185;
      8189: goto B8189;
      8190: goto B8190;
      8196: goto B8196;
      8201: goto B8201;
      8208: goto B8208;
      8212: goto B8212;
      8217: goto B8217;
      8219: goto B8219;
      8232: goto B8232;
      8248: goto B8248;
      8252: goto B8252;
      8257: goto B8257;
      8261: goto B8261;
      8262: goto B8262;
      8266: goto B8266;
      8271: goto B8271;
      8275: goto B8275;
      8276: goto B8276;
      8281: goto B8281;
      8286: goto B8286;
      8290: goto B8290;
      8291: goto B8291;
      8297: goto B8297;
    else D.Trap('invalid continuation') end;
  B8130:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 1;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(D.Frame^+9);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8142;
    D.Enter(9,D.Frame^);
    Exit;
  B8142:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8196); goto B8196 end else begin D.Step(8146); goto B8146 end;
  B8146:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8153;
    D.Enter(8,D.Frame^);
    Exit;
  B8153:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8167); goto B8167 end else begin D.Step(8157); goto B8157 end;
  B8157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdRem);
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B8167:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8190); goto B8190 end else begin D.Step(8172); goto B8172 end;
  B8172:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 8176;
    D.Invoke(D.Target(7),4);
    Exit;
  B8176:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8180;
    D.Enter(9,D.Frame^);
    Exit;
  B8180:
    D.ResultWord(227);
    PC := 8185;
    D.Invoke(D.Target(7),3);
    Exit;
  B8185:
    D.ResultWord(3);
    PC := 8189;
    D.Invoke(D.Target(7),2);
    Exit;
  B8189:
    D.ReturnFrame();
    Exit;
  B8190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B8196:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8297); goto B8297 end else begin D.Step(8201); goto B8201 end;
  B8201:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8208;
    D.Enter(6,D.Frame^);
    Exit;
  B8208:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8276); goto B8276 end else begin D.Step(8212); goto B8212 end;
  B8212:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8217;
    D.Enter(50,D.Frame^);
    Exit;
  B8217:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8262); goto B8262 end else begin D.Step(8219); goto B8219 end;
  B8219:
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(8248); goto B8248 end else begin D.Step(8232); goto B8232 end;
  B8232:
    v1 := D.Check(D.Frame^+13);
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(8232); goto B8232 end else begin D.Step(8248); goto B8248 end;
  B8248:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 8252;
    D.Invoke(D.Target(7),4);
    Exit;
  B8252:
    D.ResultWord(227);
    PC := 8257;
    D.Invoke(D.Target(7),3);
    Exit;
  B8257:
    D.ResultWord(2);
    PC := 8261;
    D.Invoke(D.Target(7),2);
    Exit;
  B8261:
    D.ReturnFrame();
    Exit;
  B8262:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 8266;
    D.Invoke(D.Target(7),4);
    Exit;
  B8266:
    D.ResultWord(227);
    PC := 8271;
    D.Invoke(D.Target(7),3);
    Exit;
  B8271:
    D.ResultWord(3);
    PC := 8275;
    D.Invoke(D.Target(7),2);
    Exit;
  B8275:
    D.ReturnFrame();
    Exit;
  B8276:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8291); goto B8291 end else begin D.Step(8281); goto B8281 end;
  B8281:
    D.ResultWord(227);
    PC := 8286;
    D.Invoke(D.Target(7),3);
    Exit;
  B8286:
    D.ResultWord(3);
    PC := 8290;
    D.Invoke(D.Target(7),2);
    Exit;
  B8290:
    D.ReturnFrame();
    Exit;
  B8291:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B8297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B8303, B8325, B8333, B8337, B8347, B8355, B8358, B8362, B8366, B8373, B8377, B8386, B8389, B8397, B8405, B8413, B8421, B8429, B8437, B8441, B8445, B8450, B8454, B8461, B8466, B8476, B8477, B8483, B8488, B8495, B8500, B8505, B8515, B8516, B8522, B8528, B8535, B8540, B8546, B8553, B8558, B8564, B8569, B8579, B8580, B8585, B8589, B8596, B8600, B8609, B8613, B8620, B8627, B8634, B8641, B8648, B8655, B8659, B8663, B8668, B8671, B8675, B8681, B8687, B8688, B8692, B8699, B8709, B8710, B8716, B8721, B8728, B8733, B8736, B8740, B8746, B8752, B8762, B8763, B8769;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8303: goto B8303;
      8325: goto B8325;
      8333: goto B8333;
      8337: goto B8337;
      8347: goto B8347;
      8355: goto B8355;
      8358: goto B8358;
      8362: goto B8362;
      8366: goto B8366;
      8373: goto B8373;
      8377: goto B8377;
      8386: goto B8386;
      8389: goto B8389;
      8397: goto B8397;
      8405: goto B8405;
      8413: goto B8413;
      8421: goto B8421;
      8429: goto B8429;
      8437: goto B8437;
      8441: goto B8441;
      8445: goto B8445;
      8450: goto B8450;
      8454: goto B8454;
      8461: goto B8461;
      8466: goto B8466;
      8476: goto B8476;
      8477: goto B8477;
      8483: goto B8483;
      8488: goto B8488;
      8495: goto B8495;
      8500: goto B8500;
      8505: goto B8505;
      8515: goto B8515;
      8516: goto B8516;
      8522: goto B8522;
      8528: goto B8528;
      8535: goto B8535;
      8540: goto B8540;
      8546: goto B8546;
      8553: goto B8553;
      8558: goto B8558;
      8564: goto B8564;
      8569: goto B8569;
      8579: goto B8579;
      8580: goto B8580;
      8585: goto B8585;
      8589: goto B8589;
      8596: goto B8596;
      8600: goto B8600;
      8609: goto B8609;
      8613: goto B8613;
      8620: goto B8620;
      8627: goto B8627;
      8634: goto B8634;
      8641: goto B8641;
      8648: goto B8648;
      8655: goto B8655;
      8659: goto B8659;
      8663: goto B8663;
      8668: goto B8668;
      8671: goto B8671;
      8675: goto B8675;
      8681: goto B8681;
      8687: goto B8687;
      8688: goto B8688;
      8692: goto B8692;
      8699: goto B8699;
      8709: goto B8709;
      8710: goto B8710;
      8716: goto B8716;
      8721: goto B8721;
      8728: goto B8728;
      8733: goto B8733;
      8736: goto B8736;
      8740: goto B8740;
      8746: goto B8746;
      8752: goto B8752;
      8762: goto B8762;
      8763: goto B8763;
      8769: goto B8769;
    else D.Trap('invalid continuation') end;
  B8303:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Pool()+938;
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Pool()+940;
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Pool()+946;
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 1;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    PC := 8325;
    D.Enter(28,D.Frame^);
    Exit;
  B8325:
    v1 := D.Argument();
    if (v1<0) or (v1>5) then D.Trap('range');
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    PC := 8333;
    D.Enter(28,D.Frame^);
    Exit;
  B8333:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(8347); goto B8347 end else begin D.Step(8337); goto B8337 end;
  B8337:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+20;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 8347;
    D.Enter(1,D.Frame^);
    Exit;
  B8347:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=1));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(8580); goto B8580 end else begin D.Step(8355); goto B8355 end;
  B8355:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8358:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8362;
    D.Enter(9,D.Frame^);
    Exit;
  B8362:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8483); goto B8483 end else begin D.Step(8366); goto B8366 end;
  B8366:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+12);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8373;
    D.Enter(8,D.Frame^);
    Exit;
  B8373:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8445); goto B8445 end else begin D.Step(8377); goto B8377 end;
  B8377:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (160));
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(8437); goto B8437 end else begin D.Step(8386); goto B8386 end;
  B8386:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8389:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v2)>RealValue(v3)));
    v5 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v2)<RealValue(v3)));
    v6 := Ord(v4 = v5);
    D.Words[D.Check(Int64(v1)+1)] := v6;
    begin D.Step(8441); goto B8441 end;
  B8397:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v2)>RealValue(v3)));
    v5 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v2)<RealValue(v3)));
    v6 := Ord(v4 <> v5);
    D.Words[D.Check(Int64(v1)+1)] := v6;
    begin D.Step(8441); goto B8441 end;
  B8405:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v2)>RealValue(v3)));
    v5 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v2)<RealValue(v3)));
    v6 := Ord(v4 < v5);
    D.Words[D.Check(Int64(v1)+1)] := v6;
    begin D.Step(8441); goto B8441 end;
  B8413:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v2)>RealValue(v3)));
    v5 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v2)<RealValue(v3)));
    v6 := Ord(v4 <= v5);
    D.Words[D.Check(Int64(v1)+1)] := v6;
    begin D.Step(8441); goto B8441 end;
  B8421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v2)>RealValue(v3)));
    v5 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v2)<RealValue(v3)));
    v6 := Ord(v4 > v5);
    D.Words[D.Check(Int64(v1)+1)] := v6;
    begin D.Step(8441); goto B8441 end;
  B8429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v2)>RealValue(v3)));
    v5 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v3 and $7fffffff)<=$7f800000) and (RealValue(v2)<RealValue(v3)));
    v6 := Ord(v4 >= v5);
    D.Words[D.Check(Int64(v1)+1)] := v6;
    begin D.Step(8441); goto B8441 end;
  B8437:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B8441:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B8445:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8477); goto B8477 end else begin D.Step(8450); goto B8450 end;
  B8450:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 8454;
    D.Invoke(D.Target(7),4);
    Exit;
  B8454:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+12);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8461;
    D.Enter(7,D.Frame^);
    Exit;
  B8461:
    D.ResultWord(156);
    PC := 8466;
    D.Invoke(D.Target(7),3);
    Exit;
  B8466:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 8476;
    D.Invoke(D.Target(7),3);
    Exit;
  B8476:
    D.ReturnFrame();
    Exit;
  B8477:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B8483:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8522); goto B8522 end else begin D.Step(8488); goto B8488 end;
  B8488:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+12);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8495;
    D.Enter(7,D.Frame^);
    Exit;
  B8495:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8516); goto B8516 end else begin D.Step(8500); goto B8500 end;
  B8500:
    D.ResultWord(156);
    PC := 8505;
    D.Invoke(D.Target(7),3);
    Exit;
  B8505:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 8515;
    D.Invoke(D.Target(7),3);
    Exit;
  B8515:
    D.ReturnFrame();
    Exit;
  B8516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B8522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B8528:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Token(0,43);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8535;
    D.Enter(7,D.Frame^);
    Exit;
  B8535:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(8546); goto B8546 end else begin D.Step(8540); goto B8540 end;
  B8540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B8546:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+12);
    v3 := D.Token(0,43);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8553;
    D.Enter(7,D.Frame^);
    Exit;
  B8553:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(8564); goto B8564 end else begin D.Step(8558); goto B8558 end;
  B8558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B8564:
    D.ResultWord(195);
    PC := 8569;
    D.Invoke(D.Target(7),3);
    Exit;
  B8569:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 8579;
    D.Invoke(D.Target(7),3);
    Exit;
  B8579:
    D.ReturnFrame();
    Exit;
  B8580:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8585;
    D.Enter(9,D.Frame^);
    Exit;
  B8585:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8716); goto B8716 end else begin D.Step(8589); goto B8589 end;
  B8589:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+12);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8596;
    D.Enter(8,D.Frame^);
    Exit;
  B8596:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8663); goto B8663 end else begin D.Step(8600); goto B8600 end;
  B8600:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (160));
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(8655); goto B8655 end else begin D.Step(8609); goto B8609 end;
  B8609:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8613:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 = v3);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    begin D.Step(8659); goto B8659 end;
  B8620:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 <> v3);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    begin D.Step(8659); goto B8659 end;
  B8627:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 < v3);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    begin D.Step(8659); goto B8659 end;
  B8634:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 <= v3);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    begin D.Step(8659); goto B8659 end;
  B8641:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    begin D.Step(8659); goto B8659 end;
  B8648:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 >= v3);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    begin D.Step(8659); goto B8659 end;
  B8655:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B8659:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B8663:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8710); goto B8710 end else begin D.Step(8668); goto B8668 end;
  B8668:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(8688); goto B8688 end else begin D.Step(8671); goto B8671 end;
  B8671:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8688); goto B8688 end else begin D.Step(8675); goto B8675 end;
  B8675:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 165);
    if v2=0 then begin D.Step(8688); goto B8688 end else begin D.Step(8681); goto B8681 end;
  B8681:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8687;
    D.Enter(7,D.Frame^);
    Exit;
  B8687:
    D.ReturnFrame();
    Exit;
  B8688:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 8692;
    D.Invoke(D.Target(7),4);
    Exit;
  B8692:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+12);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8699;
    D.Enter(7,D.Frame^);
    Exit;
  B8699:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 8709;
    D.Invoke(D.Target(7),3);
    Exit;
  B8709:
    D.ReturnFrame();
    Exit;
  B8710:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B8716:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8769); goto B8769 end else begin D.Step(8721); goto B8721 end;
  B8721:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+12);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8728;
    D.Enter(7,D.Frame^);
    Exit;
  B8728:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8763); goto B8763 end else begin D.Step(8733); goto B8733 end;
  B8733:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(8752); goto B8752 end else begin D.Step(8736); goto B8736 end;
  B8736:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8752); goto B8752 end else begin D.Step(8740); goto B8740 end;
  B8740:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 165);
    if v2=0 then begin D.Step(8752); goto B8752 end else begin D.Step(8746); goto B8746 end;
  B8746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+12);
    D.ForwardWords(v1,v2,2);
    D.ReturnFrame();
    Exit;
  B8752:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 8762;
    D.Invoke(D.Target(7),3);
    Exit;
  B8762:
    D.ReturnFrame();
    Exit;
  B8763:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B8769:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B8775, B8786, B8790, B8799, B8806, B8811, B8821, B8832, B8836, B8841, B8843, B8848, B8853, B8855, B8865, B8874, B8878, B8883, B8890, B8895, B8905, B8910, B8911, B8918, B8923, B8933, B8942, B8947, B8957, B8962;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8775: goto B8775;
      8786: goto B8786;
      8790: goto B8790;
      8799: goto B8799;
      8806: goto B8806;
      8811: goto B8811;
      8821: goto B8821;
      8832: goto B8832;
      8836: goto B8836;
      8841: goto B8841;
      8843: goto B8843;
      8848: goto B8848;
      8853: goto B8853;
      8855: goto B8855;
      8865: goto B8865;
      8874: goto B8874;
      8878: goto B8878;
      8883: goto B8883;
      8890: goto B8890;
      8895: goto B8895;
      8905: goto B8905;
      8910: goto B8910;
      8911: goto B8911;
      8918: goto B8918;
      8923: goto B8923;
      8933: goto B8933;
      8942: goto B8942;
      8947: goto B8947;
      8957: goto B8957;
      8962: goto B8962;
    else D.Trap('invalid continuation') end;
  B8775:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 1;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    PC := 8786;
    D.Enter(28,D.Frame^);
    Exit;
  B8786:
    v1 := D.Argument();
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(8799); goto B8799 end else begin D.Step(8790); goto B8790 end;
  B8790:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+952;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 8799;
    D.Enter(1,D.Frame^);
    Exit;
  B8799:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8806;
    D.Enter(7,D.Frame^);
    Exit;
  B8806:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(8821); goto B8821 end else begin D.Step(8811); goto B8811 end;
  B8811:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 8821;
    D.Enter(1,D.Frame^);
    Exit;
  B8821:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+11);
    v5 := D.Token(0,11);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 8832;
    D.Enter(6,D.Frame^);
    Exit;
  B8832:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8843); goto B8843 end else begin D.Step(8836); goto B8836 end;
  B8836:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 8841;
    D.Invoke(D.Target(7),5);
    Exit;
  B8841:
    begin D.Step(8865); goto B8865 end;
  B8843:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8855); goto B8855 end else begin D.Step(8848); goto B8848 end;
  B8848:
    D.ResultWord(137);
    PC := 8853;
    D.Invoke(D.Target(7),3);
    Exit;
  B8853:
    begin D.Step(8865); goto B8865 end;
  B8855:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 8865;
    D.Enter(1,D.Frame^);
    Exit;
  B8865:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+13);
    v4 := D.Token(0,13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8874;
    D.Enter(8,D.Frame^);
    Exit;
  B8874:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8911); goto B8911 end else begin D.Step(8878); goto B8878 end;
  B8878:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(8911); goto B8911 end else begin D.Step(8883); goto B8883 end;
  B8883:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+9);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8890;
    D.Enter(7,D.Frame^);
    Exit;
  B8890:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(8905); goto B8905 end else begin D.Step(8895); goto B8895 end;
  B8895:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 8905;
    D.Enter(1,D.Frame^);
    Exit;
  B8905:
    D.ResultWord(172);
    PC := 8910;
    D.Invoke(D.Target(7),3);
    Exit;
  B8910:
    D.ReturnFrame();
    Exit;
  B8911:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+9);
    v3 := D.Token(0,10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8918;
    D.Enter(7,D.Frame^);
    Exit;
  B8918:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(8933); goto B8933 end else begin D.Step(8923); goto B8923 end;
  B8923:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 8933;
    D.Enter(1,D.Frame^);
    Exit;
  B8933:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+13);
    v4 := D.Token(0,14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8942;
    D.Enter(7,D.Frame^);
    Exit;
  B8942:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(8957); goto B8957 end else begin D.Step(8947); goto B8947 end;
  B8947:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 8957;
    D.Enter(1,D.Frame^);
    Exit;
  B8957:
    D.ResultWord(226);
    PC := 8962;
    D.Invoke(D.Target(7),3);
    Exit;
  B8962:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B8963, B8975, B8979, B8986, B8990, B8999, B9004, B9008, B9012, B9017, B9018, B9024, B9029, B9036, B9041, B9046, B9047, B9053;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      8963: goto B8963;
      8975: goto B8975;
      8979: goto B8979;
      8986: goto B8986;
      8990: goto B8990;
      8999: goto B8999;
      9004: goto B9004;
      9008: goto B9008;
      9012: goto B9012;
      9017: goto B9017;
      9018: goto B9018;
      9024: goto B9024;
      9029: goto B9029;
      9036: goto B9036;
      9041: goto B9041;
      9046: goto B9046;
      9047: goto B9047;
      9053: goto B9053;
    else D.Trap('invalid continuation') end;
  B8963:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 1;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(D.Frame^+9);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 8975;
    D.Enter(9,D.Frame^);
    Exit;
  B8975:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9024); goto B9024 end else begin D.Step(8979); goto B8979 end;
  B8979:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8986;
    D.Enter(8,D.Frame^);
    Exit;
  B8986:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8999); goto B8999 end else begin D.Step(8990); goto B8990 end;
  B8990:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(RolDWord(Cardinal(v3),v4 and 31));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B8999:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(9018); goto B9018 end else begin D.Step(9004); goto B9004 end;
  B9004:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 9008;
    D.Invoke(D.Target(7),4);
    Exit;
  B9008:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9012;
    D.Enter(9,D.Frame^);
    Exit;
  B9012:
    D.ResultWord(142);
    PC := 9017;
    D.Invoke(D.Target(7),3);
    Exit;
  B9017:
    D.ReturnFrame();
    Exit;
  B9018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B9024:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(9053); goto B9053 end else begin D.Step(9029); goto B9029 end;
  B9029:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9036;
    D.Enter(7,D.Frame^);
    Exit;
  B9036:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(9047); goto B9047 end else begin D.Step(9041); goto B9041 end;
  B9041:
    D.ResultWord(142);
    PC := 9046;
    D.Invoke(D.Target(7),3);
    Exit;
  B9046:
    D.ReturnFrame();
    Exit;
  B9047:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B9053:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B9059, B9071, B9075, B9082, B9086, B9095, B9100, B9104, B9108, B9113, B9114, B9120, B9125, B9132, B9137, B9142, B9143, B9149;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      9059: goto B9059;
      9071: goto B9071;
      9075: goto B9075;
      9082: goto B9082;
      9086: goto B9086;
      9095: goto B9095;
      9100: goto B9100;
      9104: goto B9104;
      9108: goto B9108;
      9113: goto B9113;
      9114: goto B9114;
      9120: goto B9120;
      9125: goto B9125;
      9132: goto B9132;
      9137: goto B9137;
      9142: goto B9142;
      9143: goto B9143;
      9149: goto B9149;
    else D.Trap('invalid continuation') end;
  B9059:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 1;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(D.Frame^+9);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 9071;
    D.Enter(9,D.Frame^);
    Exit;
  B9071:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9120); goto B9120 end else begin D.Step(9075); goto B9075 end;
  B9075:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9082;
    D.Enter(8,D.Frame^);
    Exit;
  B9082:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9095); goto B9095 end else begin D.Step(9086); goto B9086 end;
  B9086:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(RorDWord(Cardinal(v3),v4 and 31));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B9095:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(9114); goto B9114 end else begin D.Step(9100); goto B9100 end;
  B9100:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 9104;
    D.Invoke(D.Target(7),4);
    Exit;
  B9104:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9108;
    D.Enter(9,D.Frame^);
    Exit;
  B9108:
    D.ResultWord(143);
    PC := 9113;
    D.Invoke(D.Target(7),3);
    Exit;
  B9113:
    D.ReturnFrame();
    Exit;
  B9114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B9120:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(9149); goto B9149 end else begin D.Step(9125); goto B9125 end;
  B9125:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9132;
    D.Enter(7,D.Frame^);
    Exit;
  B9132:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(9143); goto B9143 end else begin D.Step(9137); goto B9137 end;
  B9137:
    D.ResultWord(143);
    PC := 9142;
    D.Invoke(D.Target(7),3);
    Exit;
  B9142:
    D.ReturnFrame();
    Exit;
  B9143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B9149:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B9155, B9172, B9186, B9193, B9215, B9220, B9236, B9242;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      9155: goto B9155;
      9172: goto B9172;
      9186: goto B9186;
      9193: goto B9193;
      9215: goto B9215;
      9220: goto B9220;
      9236: goto B9236;
      9242: goto B9242;
    else D.Trap('invalid continuation') end;
  B9155:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.ResultWord(v5);
    PC := 9172;
    D.Invoke(D.Target(8),5);
    Exit;
  B9172:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(8),6);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.ExternalWord(D.Target(8),7);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(9186); goto B9186 end;
  B9186:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(9215); goto B9215 end else begin D.Step(9193); goto B9193 end;
  B9193:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>16777215) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Bytes[D.ByteIndex(v7,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v8);
    v9 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(9186); goto B9186 end;
  B9215:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (3);
    if v2=0 then begin D.Step(9236); goto B9236 end else begin D.Step(9220); goto B9220 end;
  B9220:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>16777215) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(9215); goto B9215 end;
  B9236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    PC := 9242;
    D.Invoke(D.Target(8),2);
    Exit;
  B9242:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(8),9);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(8),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v9)+0)] := 4;
    v10 := D.ExternalWord(D.Target(8),9);
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+4)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(8),10);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := LongInt(Cardinal(v12) shl (2 and 31));
    v15 := LongInt(Int64(v10) + (v14));
    D.Words[D.Check(Int64(v15)+1)] := 0;
    v16 := D.ExternalWord(D.Target(8),9);
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(D.Frame^+4)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+7)];
    v19 := D.ExternalWord(D.Target(8),10);
    if (v18<0) or (v18>v19) then D.Trap('range');
    v20 := LongInt(Cardinal(v18) shl (2 and 31));
    v21 := LongInt(Int64(v16) + (v20));
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := LongInt(Cardinal(v22) shl (5 and 31));
    D.Words[D.Check(Int64(v21)+3)] := v23;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B9295, B9311, B9321, B9325, B9334, B9337, B9341, B9342, B9346;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      9295: goto B9295;
      9311: goto B9311;
      9321: goto B9321;
      9325: goto B9325;
      9334: goto B9334;
      9337: goto B9337;
      9341: goto B9341;
      9342: goto B9342;
      9346: goto B9346;
    else D.Trap('invalid continuation') end;
  B9295:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+955;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 9311;
    D.Invoke(D.Target(8),11);
    Exit;
  B9311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := v3 and (31);
    if v4=0 then begin D.Step(9325); goto B9325 end else begin D.Step(9321); goto B9321 end;
  B9321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B9325:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (5));
    v4 := Ord((v3>=0) and (v3<=6));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(9341); goto B9341 end else begin D.Step(9334); goto B9334 end;
  B9334:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B9341:
    v1 := D.Argument();
    begin D.Step(9342); goto B9342 end;
  B9342:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 9346;
    D.Invoke(D.Target(8),10);
    Exit;
  B9346:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B9347, B9369, B9372, B9377, B9379, B9384, B9386, B9391, B9404, B9408, B9411, B9412, B9413, B9416;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      9347: goto B9347;
      9369: goto B9369;
      9372: goto B9372;
      9377: goto B9377;
      9379: goto B9379;
      9384: goto B9384;
      9386: goto B9386;
      9391: goto B9391;
      9404: goto B9404;
      9408: goto B9408;
      9411: goto B9411;
      9412: goto B9412;
      9413: goto B9413;
      9416: goto B9416;
    else D.Trap('invalid continuation') end;
  B9347:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+962;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := Ord((v7>=0) and (v7<=64));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(9412); goto B9412 end else begin D.Step(9369); goto B9369 end;
  B9369:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9372:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 9377;
    D.Enter(29,D.Frame^);
    Exit;
  B9377:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9384); goto B9384 end end else begin D.Step(9379); goto B9379 end;
  B9379:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 9384;
    D.Enter(30,D.Frame^);
    Exit;
  B9384:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9408); goto B9408 end else begin D.Step(9386); goto B9386 end;
  B9386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9391;
    D.Invoke(D.Target(8),11);
    Exit;
  B9391:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(32);
    PC := 9404;
    D.Invoke(D.Target(7),30);
    Exit;
  B9404:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B9408:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9411;
    D.Enter(10,D.Frame^);
    Exit;
  B9411:
    D.ReturnFrame();
    Exit;
  B9412:
    v1 := D.Argument();
    begin D.Step(9413); goto B9413 end;
  B9413:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9416;
    D.Enter(10,D.Frame^);
    Exit;
  B9416:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B9417, B9426, B9435, B9457, B9463, B9469, B9476, B9481, B9484, B9494, B9495, B9500, B9505, B9510, B9516, B9517, B9523, B9528, B9541, B9546, B9547, B9560, B9573, B9578, B9579, B9588, B9594, B9597, B9607, B9612, B9618, B9622, B9624, B9634, B9635, B9641, B9645, B9650, B9651, B9660, B9665, B9671, B9676, B9678, B9688, B9689, B9695, B9700, B9705, B9706, B9715, B9720, B9726, B9730, B9732, B9742, B9743, B9749, B9753, B9758, B9759, B9769;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      9417: goto B9417;
      9426: goto B9426;
      9435: goto B9435;
      9457: goto B9457;
      9463: goto B9463;
      9469: goto B9469;
      9476: goto B9476;
      9481: goto B9481;
      9484: goto B9484;
      9494: goto B9494;
      9495: goto B9495;
      9500: goto B9500;
      9505: goto B9505;
      9510: goto B9510;
      9516: goto B9516;
      9517: goto B9517;
      9523: goto B9523;
      9528: goto B9528;
      9541: goto B9541;
      9546: goto B9546;
      9547: goto B9547;
      9560: goto B9560;
      9573: goto B9573;
      9578: goto B9578;
      9579: goto B9579;
      9588: goto B9588;
      9594: goto B9594;
      9597: goto B9597;
      9607: goto B9607;
      9612: goto B9612;
      9618: goto B9618;
      9622: goto B9622;
      9624: goto B9624;
      9634: goto B9634;
      9635: goto B9635;
      9641: goto B9641;
      9645: goto B9645;
      9650: goto B9650;
      9651: goto B9651;
      9660: goto B9660;
      9665: goto B9665;
      9671: goto B9671;
      9676: goto B9676;
      9678: goto B9678;
      9688: goto B9688;
      9689: goto B9689;
      9695: goto B9695;
      9700: goto B9700;
      9705: goto B9705;
      9706: goto B9706;
      9715: goto B9715;
      9720: goto B9720;
      9726: goto B9726;
      9730: goto B9730;
      9732: goto B9732;
      9742: goto B9742;
      9743: goto B9743;
      9749: goto B9749;
      9753: goto B9753;
      9758: goto B9758;
      9759: goto B9759;
      9769: goto B9769;
    else D.Trap('invalid continuation') end;
  B9417:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 9426;
    D.Enter(9,D.Frame^);
    Exit;
  B9426:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 11);
    if v4=0 then begin D.Step(9579); goto B9579 end else begin D.Step(9435); goto B9435 end;
  B9435:
    v1 := D.ExternalWord(D.Target(8),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(8),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (3 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(9495); goto B9495 end else begin D.Step(9457); goto B9457 end;
  B9457:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(9495); goto B9495 end else begin D.Step(9463); goto B9463 end;
  B9463:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(9495); goto B9495 end else begin D.Step(9469); goto B9469 end;
  B9469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(9481); goto B9481 end end else begin D.Step(9476); goto B9476 end;
  B9476:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(9481); goto B9481 end;
  B9481:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9769); goto B9769 end else begin D.Step(9484); goto B9484 end;
  B9484:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+1027;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 9494;
    D.Enter(1,D.Frame^);
    Exit;
  B9494:
    D.ReturnFrame();
    Exit;
  B9495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9510); goto B9510 end else begin D.Step(9500); goto B9500 end;
  B9500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 9505;
    D.Invoke(D.Target(7),4);
    Exit;
  B9505:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(9517); goto B9517 end;
  B9510:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(9517); goto B9517 end else begin D.Step(9516); goto B9516 end;
  B9516:
    D.ReturnFrame();
    Exit;
  B9517:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(9547); goto B9547 end else begin D.Step(9523); goto B9523 end;
  B9523:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9547); goto B9547 end else begin D.Step(9528); goto B9528 end;
  B9528:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(32);
    PC := 9541;
    D.Invoke(D.Target(7),30);
    Exit;
  B9541:
    D.ResultWord(199);
    PC := 9546;
    D.Invoke(D.Target(7),3);
    Exit;
  B9546:
    D.ReturnFrame();
    Exit;
  B9547:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(32);
    PC := 9560;
    D.Invoke(D.Target(7),30);
    Exit;
  B9560:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(32);
    PC := 9573;
    D.Invoke(D.Target(7),30);
    Exit;
  B9573:
    D.ResultWord(198);
    PC := 9578;
    D.Invoke(D.Target(7),3);
    Exit;
  B9578:
    D.ReturnFrame();
    Exit;
  B9579:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(9651); goto B9651 end else begin D.Step(9588); goto B9588 end;
  B9588:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9594;
    D.Enter(12,D.Frame^);
    Exit;
  B9594:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(9607); goto B9607 end else begin D.Step(9597); goto B9597 end;
  B9597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 9607;
    D.Enter(1,D.Frame^);
    Exit;
  B9607:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9635); goto B9635 end else begin D.Step(9612); goto B9612 end;
  B9612:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9622); goto B9622 end end else begin D.Step(9618); goto B9618 end;
  B9618:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v4);
    begin D.Step(9622); goto B9622 end;
  B9622:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9769); goto B9769 end else begin D.Step(9624); goto B9624 end;
  B9624:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+1027;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 9634;
    D.Enter(1,D.Frame^);
    Exit;
  B9634:
    D.ReturnFrame();
    Exit;
  B9635:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(9769); goto B9769 end else begin D.Step(9641); goto B9641 end;
  B9641:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 9645;
    D.Invoke(D.Target(7),4);
    Exit;
  B9645:
    D.ResultWord(199);
    PC := 9650;
    D.Invoke(D.Target(7),3);
    Exit;
  B9650:
    D.ReturnFrame();
    Exit;
  B9651:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(9706); goto B9706 end else begin D.Step(9660); goto B9660 end;
  B9660:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9689); goto B9689 end else begin D.Step(9665); goto B9665 end;
  B9665:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9676); goto B9676 end end else begin D.Step(9671); goto B9671 end;
  B9671:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 255);
    D.ResultWord(v3);
    begin D.Step(9676); goto B9676 end;
  B9676:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9769); goto B9769 end else begin D.Step(9678); goto B9678 end;
  B9678:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+1027;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 9688;
    D.Enter(1,D.Frame^);
    Exit;
  B9688:
    D.ReturnFrame();
    Exit;
  B9689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(9769); goto B9769 end else begin D.Step(9695); goto B9695 end;
  B9695:
    D.ResultWord(255);
    PC := 9700;
    D.Invoke(D.Target(7),4);
    Exit;
  B9700:
    D.ResultWord(199);
    PC := 9705;
    D.Invoke(D.Target(7),3);
    Exit;
  B9705:
    D.ReturnFrame();
    Exit;
  B9706:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 9);
    if v4=0 then begin D.Step(9759); goto B9759 end else begin D.Step(9715); goto B9715 end;
  B9715:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9743); goto B9743 end else begin D.Step(9720); goto B9720 end;
  B9720:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(9730); goto B9730 end end else begin D.Step(9726); goto B9726 end;
  B9726:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 1);
    D.ResultWord(v3);
    begin D.Step(9730); goto B9730 end;
  B9730:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9769); goto B9769 end else begin D.Step(9732); goto B9732 end;
  B9732:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+1027;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 9742;
    D.Enter(1,D.Frame^);
    Exit;
  B9742:
    D.ReturnFrame();
    Exit;
  B9743:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(9769); goto B9769 end else begin D.Step(9749); goto B9749 end;
  B9749:
    D.ResultWord(1);
    PC := 9753;
    D.Invoke(D.Target(7),4);
    Exit;
  B9753:
    D.ResultWord(199);
    PC := 9758;
    D.Invoke(D.Target(7),3);
    Exit;
  B9758:
    D.ReturnFrame();
    Exit;
  B9759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+1033;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 9769;
    D.Enter(1,D.Frame^);
    Exit;
  B9769:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B9770, B9791, B9794, B9798, B9799, B9800, B9809, B9813, B9819, B9822, B9823, B9827;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      9770: goto B9770;
      9791: goto B9791;
      9794: goto B9794;
      9798: goto B9798;
      9799: goto B9799;
      9800: goto B9800;
      9809: goto B9809;
      9813: goto B9813;
      9819: goto B9819;
      9822: goto B9822;
      9823: goto B9823;
      9827: goto B9827;
    else D.Trap('invalid continuation') end;
  B9770:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+1041;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (16));
    v8 := Ord((v7>=0) and (v7<=8));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(9799); goto B9799 end else begin D.Step(9791); goto B9791 end;
  B9791:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9794:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9798;
    D.Enter(43,D.Frame^);
    Exit;
  B9798:
    D.ReturnFrame();
    Exit;
  B9799:
    v1 := D.Argument();
    begin D.Step(9800); goto B9800 end;
  B9800:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Token(0,14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9809;
    D.Enter(8,D.Frame^);
    Exit;
  B9809:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9823); goto B9823 end else begin D.Step(9813); goto B9813 end;
  B9813:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 32);
    if v2=0 then begin D.Step(9823); goto B9823 end else begin D.Step(9819); goto B9819 end;
  B9819:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9822;
    D.Enter(9,D.Frame^);
    Exit;
  B9822:
    D.ReturnFrame();
    Exit;
  B9823:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9827;
    D.Enter(43,D.Frame^);
    Exit;
  B9827:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B9828, B9835, B9840, B9848, B9854, B9859, B9864;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9828: goto B9828;
      9835: goto B9835;
      9840: goto B9840;
      9848: goto B9848;
      9854: goto B9854;
      9859: goto B9859;
      9864: goto B9864;
    else D.Trap('invalid continuation') end;
  B9828:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9835;
    D.Enter(9,D.Frame^);
    Exit;
  B9835:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9848); goto B9848 end else begin D.Step(9840); goto B9840 end;
  B9840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := v2 and not (96);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B9848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(9864); goto B9864 end else begin D.Step(9854); goto B9854 end;
  B9854:
    D.ResultWord(32);
    PC := 9859;
    D.Invoke(D.Target(7),4);
    Exit;
  B9859:
    D.ResultWord(171);
    PC := 9864;
    D.Invoke(D.Target(7),3);
    Exit;
  B9864:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B9865, B9872, B9877, B9884, B9890, B9894, B9899;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9865: goto B9865;
      9872: goto B9872;
      9877: goto B9877;
      9884: goto B9884;
      9890: goto B9890;
      9894: goto B9894;
      9899: goto B9899;
    else D.Trap('invalid continuation') end;
  B9865:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9872;
    D.Enter(9,D.Frame^);
    Exit;
  B9872:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9884); goto B9884 end else begin D.Step(9877); goto B9877 end;
  B9877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := v2 and (1);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B9884:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(9899); goto B9899 end else begin D.Step(9890); goto B9890 end;
  B9890:
    D.ResultWord(1);
    PC := 9894;
    D.Invoke(D.Target(7),3);
    Exit;
  B9894:
    D.ResultWord(169);
    PC := 9899;
    D.Invoke(D.Target(7),3);
    Exit;
  B9899:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B9900, B9916, B9926, B9933, B9937, B9947, B9950, B9955, B9962, B9965, B9969, B9971, B9975, B9981, B9989, B9995, B10013, B10019, B10023, B10035, B10039, B10044, B10049, B10061, B10066, B10081, B10089, B10093, B10097, B10104, B10110, B10111, B10117, B10118, B10124, B10125, B10131, B10132, B10137, B10138, B10143, B10144, B10150, B10151, B10157, B10158, B10164, B10165, B10170, B10171, B10175, B10176, B10182, B10183, B10189, B10190, B10196, B10201, B10210, B10217, B10221, B10225, B10230, B10231, B10243, B10244, B10256, B10257, B10269, B10270, B10282, B10283, B10295, B10296, B10308, B10309, B10318, B10319, B10328, B10329, B10336, B10342, B10343, B10352, B10353, B10359, B10360, B10369, B10370, B10379, B10380, B10389, B10390, B10399, B10400, B10409;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      9900: goto B9900;
      9916: goto B9916;
      9926: goto B9926;
      9933: goto B9933;
      9937: goto B9937;
      9947: goto B9947;
      9950: goto B9950;
      9955: goto B9955;
      9962: goto B9962;
      9965: goto B9965;
      9969: goto B9969;
      9971: goto B9971;
      9975: goto B9975;
      9981: goto B9981;
      9989: goto B9989;
      9995: goto B9995;
      10013: goto B10013;
      10019: goto B10019;
      10023: goto B10023;
      10035: goto B10035;
      10039: goto B10039;
      10044: goto B10044;
      10049: goto B10049;
      10061: goto B10061;
      10066: goto B10066;
      10081: goto B10081;
      10089: goto B10089;
      10093: goto B10093;
      10097: goto B10097;
      10104: goto B10104;
      10110: goto B10110;
      10111: goto B10111;
      10117: goto B10117;
      10118: goto B10118;
      10124: goto B10124;
      10125: goto B10125;
      10131: goto B10131;
      10132: goto B10132;
      10137: goto B10137;
      10138: goto B10138;
      10143: goto B10143;
      10144: goto B10144;
      10150: goto B10150;
      10151: goto B10151;
      10157: goto B10157;
      10158: goto B10158;
      10164: goto B10164;
      10165: goto B10165;
      10170: goto B10170;
      10171: goto B10171;
      10175: goto B10175;
      10176: goto B10176;
      10182: goto B10182;
      10183: goto B10183;
      10189: goto B10189;
      10190: goto B10190;
      10196: goto B10196;
      10201: goto B10201;
      10210: goto B10210;
      10217: goto B10217;
      10221: goto B10221;
      10225: goto B10225;
      10230: goto B10230;
      10231: goto B10231;
      10243: goto B10243;
      10244: goto B10244;
      10256: goto B10256;
      10257: goto B10257;
      10269: goto B10269;
      10270: goto B10270;
      10282: goto B10282;
      10283: goto B10283;
      10295: goto B10295;
      10296: goto B10296;
      10308: goto B10308;
      10309: goto B10309;
      10318: goto B10318;
      10319: goto B10319;
      10328: goto B10328;
      10329: goto B10329;
      10336: goto B10336;
      10342: goto B10342;
      10343: goto B10343;
      10352: goto B10352;
      10353: goto B10353;
      10359: goto B10359;
      10360: goto B10360;
      10369: goto B10369;
      10370: goto B10370;
      10379: goto B10379;
      10380: goto B10380;
      10389: goto B10389;
      10390: goto B10390;
      10399: goto B10399;
      10400: goto B10400;
      10409: goto B10409;
    else D.Trap('invalid continuation') end;
  B9900:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+1055;
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(9926); goto B9926 end else begin D.Step(9916); goto B9916 end;
  B9916:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 9926;
    D.Enter(1,D.Frame^);
    Exit;
  B9926:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(9937); goto B9937 end else begin D.Step(9933); goto B9933 end;
  B9933:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(6)] := v2;
    begin D.Step(9937); goto B9937 end;
  B9937:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord((v2>=0) and (v2<=74));
    D.ResultWord(v2);
    if v3=0 then begin PC := 10530; Exit end else begin D.Step(9947); goto B9947 end;
  B9947:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9950:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 9955;
    D.Invoke(D.Target(8),11);
    Exit;
  B9955:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Token(0,14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9962;
    D.Enter(8,D.Frame^);
    Exit;
  B9962:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9969); goto B9969 end end else begin D.Step(9965); goto B9965 end;
  B9965:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 32);
    D.ResultWord(v2);
    begin D.Step(9969); goto B9969 end;
  B9969:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9975); goto B9975 end else begin D.Step(9971); goto B9971 end;
  B9971:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B9975:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(9989); goto B9989 end else begin D.Step(9981); goto B9981 end;
  B9981:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.ReturnFrame();
    Exit;
  B9989:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(10013); goto B10013 end else begin D.Step(9995); goto B9995 end;
  B9995:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.ExternalWord(D.Target(8),6);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.BitTransfer(False);
    D.ReturnFrame();
    Exit;
  B10013:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(10023); goto B10023 end else begin D.Step(10019); goto B10019 end;
  B10019:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B10023:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 10035;
    D.Invoke(D.Target(7),30);
    Exit;
  B10035:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B10039:
    v1 := D.ExternalWord(D.Target(7),5);
    if v1=0 then begin D.Step(10089); goto B10089 end else begin D.Step(10044); goto B10044 end;
  B10044:
    D.ResultWord(179);
    PC := 10049;
    D.Invoke(D.Target(7),3);
    Exit;
  B10049:
    v1 := D.ExternalWord(D.Target(7),5);
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.ExternalAddress(D.Target(7),5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 10061;
    D.Enter(44,D.Frame^);
    Exit;
  B10061:
    D.ResultWord(178);
    PC := 10066;
    D.Invoke(D.Target(7),3);
    Exit;
  B10066:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.ExternalAddress(D.Target(7),5)] := v2;
    v3 := D.ExternalWord(D.Target(7),6);
    v4 := D.ExternalWord(D.Target(7),5);
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(10093); goto B10093 end else begin D.Step(10081); goto B10081 end;
  B10081:
    v1 := D.ExternalWord(D.Target(7),5);
    D.Words[D.ExternalAddress(D.Target(7),6)] := v1;
    begin D.Step(10093); goto B10093 end;
  B10089:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 10093;
    D.Enter(44,D.Frame^);
    Exit;
  B10093:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B10097:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B10104:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10110;
    D.Enter(66,D.Frame^);
    Exit;
  B10110:
    D.ReturnFrame();
    Exit;
  B10111:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10117;
    D.Enter(67,D.Frame^);
    Exit;
  B10117:
    D.ReturnFrame();
    Exit;
  B10118:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10124;
    D.Enter(33,D.Frame^);
    Exit;
  B10124:
    D.ReturnFrame();
    Exit;
  B10125:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10131;
    D.Enter(34,D.Frame^);
    Exit;
  B10131:
    D.ReturnFrame();
    Exit;
  B10132:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10137;
    D.Enter(11,D.Frame^);
    Exit;
  B10137:
    D.ReturnFrame();
    Exit;
  B10138:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10143;
    D.Enter(12,D.Frame^);
    Exit;
  B10143:
    D.ReturnFrame();
    Exit;
  B10144:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10150;
    D.Enter(43,D.Frame^);
    Exit;
  B10150:
    D.ReturnFrame();
    Exit;
  B10151:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10157;
    D.Enter(35,D.Frame^);
    Exit;
  B10157:
    D.ReturnFrame();
    Exit;
  B10158:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10164;
    D.Enter(65,D.Frame^);
    Exit;
  B10164:
    D.ReturnFrame();
    Exit;
  B10165:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10170;
    D.Enter(9,D.Frame^);
    Exit;
  B10170:
    D.ReturnFrame();
    Exit;
  B10171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10175;
    D.Enter(64,D.Frame^);
    Exit;
  B10175:
    D.ReturnFrame();
    Exit;
  B10176:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10182;
    D.Enter(39,D.Frame^);
    Exit;
  B10182:
    D.ReturnFrame();
    Exit;
  B10183:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10189;
    D.Enter(40,D.Frame^);
    Exit;
  B10189:
    D.ReturnFrame();
    Exit;
  B10190:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10196;
    D.Enter(40,D.Frame^);
    Exit;
  B10196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(10210); goto B10210 end else begin D.Step(10201); goto B10201 end;
  B10201:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (7));
    v4 := SarLongInt(v3,3 and 31);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.ReturnFrame();
    Exit;
  B10210:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin PC := 10541; Exit end else begin D.Step(10217); goto B10217 end;
  B10217:
    D.ResultWord(7);
    PC := 10221;
    D.Invoke(D.Target(7),5);
    Exit;
  B10221:
    D.ResultWord(3);
    PC := 10225;
    D.Invoke(D.Target(7),3);
    Exit;
  B10225:
    D.ResultWord(141);
    PC := 10230;
    D.Invoke(D.Target(7),3);
    Exit;
  B10230:
    D.ReturnFrame();
    Exit;
  B10231:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(164);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 10243;
    D.Enter(59,D.Frame^);
    Exit;
  B10243:
    D.ReturnFrame();
    Exit;
  B10244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(165);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 10256;
    D.Enter(59,D.Frame^);
    Exit;
  B10256:
    D.ReturnFrame();
    Exit;
  B10257:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(160);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 10269;
    D.Enter(59,D.Frame^);
    Exit;
  B10269:
    D.ReturnFrame();
    Exit;
  B10270:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(161);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 10282;
    D.Enter(59,D.Frame^);
    Exit;
  B10282:
    D.ReturnFrame();
    Exit;
  B10283:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(162);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 10295;
    D.Enter(59,D.Frame^);
    Exit;
  B10295:
    D.ReturnFrame();
    Exit;
  B10296:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(163);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 10308;
    D.Enter(59,D.Frame^);
    Exit;
  B10308:
    D.ReturnFrame();
    Exit;
  B10309:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10318;
    D.Enter(49,D.Frame^);
    Exit;
  B10318:
    D.ReturnFrame();
    Exit;
  B10319:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10328;
    D.Enter(51,D.Frame^);
    Exit;
  B10328:
    D.ReturnFrame();
    Exit;
  B10329:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(10343); goto B10343 end else begin D.Step(10336); goto B10336 end;
  B10336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10342;
    D.Enter(53,D.Frame^);
    Exit;
  B10342:
    D.ReturnFrame();
    Exit;
  B10343:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10352;
    D.Enter(52,D.Frame^);
    Exit;
  B10352:
    D.ReturnFrame();
    Exit;
  B10353:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10359;
    D.Enter(54,D.Frame^);
    Exit;
  B10359:
    D.ReturnFrame();
    Exit;
  B10360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10369;
    D.Enter(60,D.Frame^);
    Exit;
  B10369:
    D.ReturnFrame();
    Exit;
  B10370:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10379;
    D.Enter(57,D.Frame^);
    Exit;
  B10379:
    D.ReturnFrame();
    Exit;
  B10380:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10389;
    D.Enter(55,D.Frame^);
    Exit;
  B10389:
    D.ReturnFrame();
    Exit;
  B10390:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10399;
    D.Enter(56,D.Frame^);
    Exit;
  B10399:
    D.ReturnFrame();
    Exit;
  B10400:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10409;
    D.Enter(58,D.Frame^);
    Exit;
  B10409:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9_1;
  label B10410, B10419, B10420, B10429, B10430, B10435, B10440, B10446, B10452, B10463, B10464, B10469, B10474, B10481, B10487, B10492, B10496, B10497, B10502, B10507, B10514, B10520, B10525, B10529, B10530, B10531, B10541;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10410: goto B10410;
      10419: goto B10419;
      10420: goto B10420;
      10429: goto B10429;
      10430: goto B10430;
      10435: goto B10435;
      10440: goto B10440;
      10446: goto B10446;
      10452: goto B10452;
      10463: goto B10463;
      10464: goto B10464;
      10469: goto B10469;
      10474: goto B10474;
      10481: goto B10481;
      10487: goto B10487;
      10492: goto B10492;
      10496: goto B10496;
      10497: goto B10497;
      10502: goto B10502;
      10507: goto B10507;
      10514: goto B10514;
      10520: goto B10520;
      10525: goto B10525;
      10529: goto B10529;
      10530: goto B10530;
      10531: goto B10531;
      10541: goto B10541;
    else D.Trap('invalid continuation') end;
  B10410:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10419;
    D.Enter(61,D.Frame^);
    Exit;
  B10419:
    D.ReturnFrame();
    Exit;
  B10420:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10429;
    D.Enter(62,D.Frame^);
    Exit;
  B10429:
    D.ReturnFrame();
    Exit;
  B10430:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10435;
    D.Enter(9,D.Frame^);
    Exit;
  B10435:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(10446); goto B10446 end else begin D.Step(10440); goto B10440 end;
  B10440:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B10446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(10541); goto B10541 end else begin D.Step(10452); goto B10452 end;
  B10452:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    D.ResultWord(174);
    PC := 10463;
    D.Invoke(D.Target(7),3);
    Exit;
  B10463:
    D.ReturnFrame();
    Exit;
  B10464:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10469;
    D.Enter(9,D.Frame^);
    Exit;
  B10469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(10481); goto B10481 end else begin D.Step(10474); goto B10474 end;
  B10474:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B10481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(10541); goto B10541 end else begin D.Step(10487); goto B10487 end;
  B10487:
    D.ResultWord(159);
    PC := 10492;
    D.Invoke(D.Target(7),3);
    Exit;
  B10492:
    D.ResultWord(1);
    PC := 10496;
    D.Invoke(D.Target(7),2);
    Exit;
  B10496:
    D.ReturnFrame();
    Exit;
  B10497:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10502;
    D.Enter(9,D.Frame^);
    Exit;
  B10502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(10514); goto B10514 end else begin D.Step(10507); goto B10507 end;
  B10507:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := RealBits(v2);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B10514:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(10541); goto B10541 end else begin D.Step(10520); goto B10520 end;
  B10520:
    D.ResultWord(159);
    PC := 10525;
    D.Invoke(D.Target(7),3);
    Exit;
  B10525:
    D.ResultWord(0);
    PC := 10529;
    D.Invoke(D.Target(7),2);
    Exit;
  B10529:
    D.ReturnFrame();
    Exit;
  B10530:
    v1 := D.Argument();
    begin D.Step(10531); goto B10531 end;
  B10531:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+1050;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10541;
    D.Enter(1,D.Frame^);
    Exit;
  B10541:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B10542, B10551, B10574, B10578, B10583, B10588, B10599, B10604, B10609, B10613, B10617, B10622, B10634, B10666, B10670, B10675, B10680, B10683, B10688, B10690, B10694, B10699, B10703, B10708, B10723, B10728, B10733, B10735, B10739, B10743, B10745, B10750, B10765, B10770, B10775, B10780, B10790, B10803, B10807, B10820, B10821, B10831, B10839, B10841, B10854, B10858, B10871, B10886, B10891, B10906;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      10542: goto B10542;
      10551: goto B10551;
      10574: goto B10574;
      10578: goto B10578;
      10583: goto B10583;
      10588: goto B10588;
      10599: goto B10599;
      10604: goto B10604;
      10609: goto B10609;
      10613: goto B10613;
      10617: goto B10617;
      10622: goto B10622;
      10634: goto B10634;
      10666: goto B10666;
      10670: goto B10670;
      10675: goto B10675;
      10680: goto B10680;
      10683: goto B10683;
      10688: goto B10688;
      10690: goto B10690;
      10694: goto B10694;
      10699: goto B10699;
      10703: goto B10703;
      10708: goto B10708;
      10723: goto B10723;
      10728: goto B10728;
      10733: goto B10733;
      10735: goto B10735;
      10739: goto B10739;
      10743: goto B10743;
      10745: goto B10745;
      10750: goto B10750;
      10765: goto B10765;
      10770: goto B10770;
      10775: goto B10775;
      10780: goto B10780;
      10790: goto B10790;
      10803: goto B10803;
      10807: goto B10807;
      10820: goto B10820;
      10821: goto B10821;
      10831: goto B10831;
      10839: goto B10839;
      10841: goto B10841;
      10854: goto B10854;
      10858: goto B10858;
      10871: goto B10871;
      10886: goto B10886;
      10891: goto B10891;
      10906: goto B10906;
    else D.Trap('invalid continuation') end;
  B10542:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.SaveValues();
    PC := 10551;
    D.Invoke(D.Target(8),2);
    Exit;
  B10551:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(8),9);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(8),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := D.Check(D.Frame^+5);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 10574;
    D.Enter(13,D.Frame^);
    Exit;
  B10574:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10609); goto B10609 end else begin D.Step(10578); goto B10578 end;
  B10578:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 3);
    if v2=0 then begin D.Step(10609); goto B10609 end else begin D.Step(10583); goto B10583 end;
  B10583:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 10588;
    D.Enter(27,D.Frame^);
    Exit;
  B10588:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+3)] := v3;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Global(7)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(10604); goto B10604 end else begin D.Step(10599); goto B10599 end;
  B10599:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(10775); goto B10775 end;
  B10604:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(10775); goto B10775 end;
  B10609:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10666); goto B10666 end else begin D.Step(10613); goto B10613 end;
  B10613:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10666); goto B10666 end else begin D.Step(10617); goto B10617 end;
  B10617:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(1);
    PC := 10622;
    D.Enter(27,D.Frame^);
    Exit;
  B10622:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+0)] := 3;
    D.ResultWord(1);
    PC := 10634;
    D.Invoke(D.Target(8),6);
    Exit;
  B10634:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(8),3);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.ExternalWord(D.Target(8),4);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.ExternalWord(D.Target(8),3);
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.ExternalWord(D.Target(8),4);
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := LongInt(Int64(v10) + (v10));
    v13 := LongInt(Int64(v9) + (v12));
    v14 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v13)+1)] := v14;
    begin D.Step(10775); goto B10775 end;
  B10666:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10735); goto B10735 end else begin D.Step(10670); goto B10670 end;
  B10670:
    D.ResultWord(181);
    PC := 10675;
    D.Invoke(D.Target(7),3);
    Exit;
  B10675:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(10690); goto B10690 end else begin D.Step(10680); goto B10680 end;
  B10680:
    D.ResultWord(1);
    PC := 10683;
    D.Enter(27,D.Frame^);
    Exit;
  B10683:
    v1 := D.Argument();
    D.Words[D.Global(9)] := v1;
    D.ResultWord(4);
    PC := 10688;
    D.Invoke(D.Target(7),5);
    Exit;
  B10688:
    begin D.Step(10699); goto B10699 end;
  B10690:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 10694;
    D.Invoke(D.Target(7),15);
    Exit;
  B10694:
    D.ResultWord(136);
    PC := 10699;
    D.Invoke(D.Target(7),3);
    Exit;
  B10699:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 10703;
    D.Invoke(D.Target(7),6);
    Exit;
  B10703:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(1);
    PC := 10708;
    D.Enter(27,D.Frame^);
    Exit;
  B10708:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+0)] := 3;
    v8 := D.Check(D.Frame^+5);
    D.ResultWord(v8);
    PC := 10723;
    D.Enter(20,D.Frame^);
    Exit;
  B10723:
    D.ResultWord(200);
    PC := 10728;
    D.Invoke(D.Target(7),3);
    Exit;
  B10728:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 10733;
    D.Invoke(D.Target(7),6);
    Exit;
  B10733:
    begin D.Step(10775); goto B10775 end;
  B10735:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10745); goto B10745 end else begin D.Step(10739); goto B10739 end;
  B10739:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 10743;
    D.Invoke(D.Target(7),4);
    Exit;
  B10743:
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(10745); goto B10745 end;
  B10745:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(1);
    PC := 10750;
    D.Enter(27,D.Frame^);
    Exit;
  B10750:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+0)] := 1;
    v8 := D.Check(D.Frame^+5);
    D.ResultWord(v8);
    PC := 10765;
    D.Enter(20,D.Frame^);
    Exit;
  B10765:
    D.ResultWord(200);
    PC := 10770;
    D.Invoke(D.Target(7),3);
    Exit;
  B10770:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 10775;
    D.Invoke(D.Target(7),9);
    Exit;
  B10775:
    v1 := D.ExternalWord(D.Target(1),12);
    if v1=0 then begin D.Step(10906); goto B10906 end else begin D.Step(10780); goto B10780 end;
  B10780:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 25);
    if v4=0 then begin D.Step(10821); goto B10821 end else begin D.Step(10790); goto B10790 end;
  B10790:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(32);
    PC := 10803;
    D.Invoke(D.Target(7),31);
    Exit;
  B10803:
    D.ResultWord(2147483520);
    PC := 10807;
    D.Invoke(D.Target(7),4);
    Exit;
  B10807:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(32);
    PC := 10820;
    D.Invoke(D.Target(7),32);
    Exit;
  B10820:
    D.ReturnFrame();
    Exit;
  B10821:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 22);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(10839); goto B10839 end end else begin D.Step(10831); goto B10831 end;
  B10831:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 17);
    D.ResultWord(v4);
    begin D.Step(10839); goto B10839 end;
  B10839:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10906); goto B10906 end else begin D.Step(10841); goto B10841 end;
  B10841:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(32);
    PC := 10854;
    D.Invoke(D.Target(7),31);
    Exit;
  B10854:
    D.ResultWord(2147483520);
    PC := 10858;
    D.Invoke(D.Target(7),4);
    Exit;
  B10858:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(32);
    PC := 10871;
    D.Invoke(D.Target(7),32);
    Exit;
  B10871:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Check(Int64(v8)+32);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(32);
    PC := 10886;
    D.Invoke(D.Target(7),31);
    Exit;
  B10886:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 10891;
    D.Invoke(D.Target(7),4);
    Exit;
  B10891:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Check(Int64(v8)+32);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(32);
    PC := 10906;
    D.Invoke(D.Target(7),32);
    Exit;
  B10906:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B10907, B10931, B10934, B10942, B10945, B10952, B10957, B10959, B10969, B10972, B10979, B10988, B10992, B10997, B11000, B11003, B11007, B11013, B11025, B11034, B11039, B11049, B11061, B11063, B11066, B11075, B11084, B11089, B11094, B11103, B11107, B11116, B11120, B11126, B11135, B11140, B11142, B11143, B11146, B11152, B11157, B11168, B11190, B11195, B11200, B11209, B11214, B11216, B11217, B11220, B11226, B11231, B11240, B11244, B11255, B11277, B11282, B11287, B11296, B11301, B11303, B11313, B11318, B11327;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      10907: goto B10907;
      10931: goto B10931;
      10934: goto B10934;
      10942: goto B10942;
      10945: goto B10945;
      10952: goto B10952;
      10957: goto B10957;
      10959: goto B10959;
      10969: goto B10969;
      10972: goto B10972;
      10979: goto B10979;
      10988: goto B10988;
      10992: goto B10992;
      10997: goto B10997;
      11000: goto B11000;
      11003: goto B11003;
      11007: goto B11007;
      11013: goto B11013;
      11025: goto B11025;
      11034: goto B11034;
      11039: goto B11039;
      11049: goto B11049;
      11061: goto B11061;
      11063: goto B11063;
      11066: goto B11066;
      11075: goto B11075;
      11084: goto B11084;
      11089: goto B11089;
      11094: goto B11094;
      11103: goto B11103;
      11107: goto B11107;
      11116: goto B11116;
      11120: goto B11120;
      11126: goto B11126;
      11135: goto B11135;
      11140: goto B11140;
      11142: goto B11142;
      11143: goto B11143;
      11146: goto B11146;
      11152: goto B11152;
      11157: goto B11157;
      11168: goto B11168;
      11190: goto B11190;
      11195: goto B11195;
      11200: goto B11200;
      11209: goto B11209;
      11214: goto B11214;
      11216: goto B11216;
      11217: goto B11217;
      11220: goto B11220;
      11226: goto B11226;
      11231: goto B11231;
      11240: goto B11240;
      11244: goto B11244;
      11255: goto B11255;
      11277: goto B11277;
      11282: goto B11282;
      11287: goto B11287;
      11296: goto B11296;
      11301: goto B11301;
      11303: goto B11303;
      11313: goto B11313;
      11318: goto B11318;
      11327: goto B11327;
    else D.Trap('invalid continuation') end;
  B10907:
    D.Reserve(16);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+17)] := v4;
    D.Words[D.Check(D.Frame^+18)] := 2147483520;
    D.Words[D.Check(D.Frame^+19)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(10934); goto B10934 end else begin D.Step(10931); goto B10931 end;
  B10931:
    D.Trap('TRAP 72');
    Exit;
  B10934:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 73);
    if v3=0 then begin D.Step(10945); goto B10945 end else begin D.Step(10942); goto B10942 end;
  B10942:
    D.Trap('TRAP 72');
    Exit;
  B10945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10957); goto B10957 end end else begin D.Step(10952); goto B10952 end;
  B10952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    D.ResultWord(v3);
    begin D.Step(10957); goto B10957 end;
  B10957:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10969); goto B10969 end else begin D.Step(10959); goto B10959 end;
  B10959:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10969;
    D.Enter(1,D.Frame^);
    Exit;
  B10969:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 10972;
    D.Enter(3,D.Frame^);
    Exit;
  B10972:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10979;
    D.Invoke(D.Target(8),11);
    Exit;
  B10979:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+11);
    v4 := D.Token(0,40);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10988;
    D.Enter(8,D.Frame^);
    Exit;
  B10988:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11003); goto B11003 end else begin D.Step(10992); goto B10992 end;
  B10992:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(11003); goto B11003 end else begin D.Step(10997); goto B10997 end;
  B10997:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 11000;
    D.Enter(4,D.Frame^);
    Exit;
  B11000:
    begin D.Step(11313); goto B11313 end;
  B11003:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11063); goto B11063 end else begin D.Step(11007); goto B11007 end;
  B11007:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 32);
    if v2=0 then begin D.Step(11063); goto B11063 end else begin D.Step(11013); goto B11013 end;
  B11013:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 11025;
    D.Invoke(D.Target(7),31);
    Exit;
  B11025:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Token(0,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11034;
    D.Enter(7,D.Frame^);
    Exit;
  B11034:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(11049); goto B11049 end else begin D.Step(11039); goto B11039 end;
  B11039:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 11049;
    D.Enter(1,D.Frame^);
    Exit;
  B11049:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 11061;
    D.Invoke(D.Target(7),32);
    Exit;
  B11061:
    begin D.Step(11313); goto B11313 end;
  B11063:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 11066;
    D.Enter(4,D.Frame^);
    Exit;
  B11066:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Token(0,43);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11075;
    D.Enter(7,D.Frame^);
    Exit;
  B11075:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Token(0,43);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11084;
    D.Enter(7,D.Frame^);
    Exit;
  B11084:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(11303); goto B11303 end else begin D.Step(11089); goto B11089 end;
  B11089:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(11303); goto B11303 end else begin D.Step(11094); goto B11094 end;
  B11094:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+15);
    v4 := D.Token(0,39);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11103;
    D.Enter(6,D.Frame^);
    Exit;
  B11103:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11216); goto B11216 end else begin D.Step(11107); goto B11107 end;
  B11107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+13);
    v4 := D.Token(0,39);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11116;
    D.Enter(6,D.Frame^);
    Exit;
  B11116:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11142); goto B11142 end else begin D.Step(11120); goto B11120 end;
  B11120:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(11135); goto B11135 end else begin D.Step(11126); goto B11126 end;
  B11126:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+1130;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 11135;
    D.Enter(1,D.Frame^);
    Exit;
  B11135:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 11140;
    D.Invoke(D.Target(7),4);
    Exit;
  B11140:
    begin D.Step(11296); goto B11296 end;
  B11142:
    PC := 11143;
    D.Enter(2,D.Frame^);
    Exit;
  B11143:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    PC := 11146;
    D.Enter(2,D.Frame^);
    Exit;
  B11146:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    PC := 11152;
    D.Enter(20,D.Frame^);
    Exit;
  B11152:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 11157;
    D.Invoke(D.Target(7),4);
    Exit;
  B11157:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    D.ResultWord(160);
    PC := 11168;
    D.Invoke(D.Target(7),3);
    Exit;
  B11168:
    v1 := D.ExternalAddress(D.Target(7),5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Global(8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+2)] := 2;
    v7 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v7);
    PC := 11190;
    D.Enter(23,D.Frame^);
    Exit;
  B11190:
    D.ResultWord(74);
    PC := 11195;
    D.Invoke(D.Target(7),4);
    Exit;
  B11195:
    D.ResultWord(132);
    PC := 11200;
    D.Invoke(D.Target(7),3);
    Exit;
  B11200:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v3);
    PC := 11209;
    D.Enter(23,D.Frame^);
    Exit;
  B11209:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 11214;
    D.Invoke(D.Target(7),4);
    Exit;
  B11214:
    begin D.Step(11296); goto B11296 end;
  B11216:
    PC := 11217;
    D.Enter(2,D.Frame^);
    Exit;
  B11217:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    PC := 11220;
    D.Enter(2,D.Frame^);
    Exit;
  B11220:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Check(D.Frame^+15);
    D.ResultWord(v2);
    PC := 11226;
    D.Enter(20,D.Frame^);
    Exit;
  B11226:
    D.ResultWord(181);
    PC := 11231;
    D.Invoke(D.Target(7),3);
    Exit;
  B11231:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+13);
    v4 := D.Token(0,39);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11240;
    D.Enter(7,D.Frame^);
    Exit;
  B11240:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 11244;
    D.Enter(20,D.Frame^);
    Exit;
  B11244:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    D.ResultWord(162);
    PC := 11255;
    D.Invoke(D.Target(7),3);
    Exit;
  B11255:
    v1 := D.ExternalAddress(D.Target(7),5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Global(8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+2)] := 2;
    v7 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v7);
    PC := 11277;
    D.Enter(23,D.Frame^);
    Exit;
  B11277:
    D.ResultWord(74);
    PC := 11282;
    D.Invoke(D.Target(7),4);
    Exit;
  B11282:
    D.ResultWord(132);
    PC := 11287;
    D.Invoke(D.Target(7),3);
    Exit;
  B11287:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v3);
    PC := 11296;
    D.Enter(23,D.Frame^);
    Exit;
  B11296:
    D.ResultWord(192);
    PC := 11301;
    D.Invoke(D.Target(7),3);
    Exit;
  B11301:
    begin D.Step(11313); goto B11313 end;
  B11303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+1134;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 11313;
    D.Enter(1,D.Frame^);
    Exit;
  B11313:
    v1 := D.ExternalWord(D.Target(7),5);
    if v1=0 then begin D.Step(11327); goto B11327 end else begin D.Step(11318); goto B11318 end;
  B11318:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+1139;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 11327;
    D.Enter(1,D.Frame^);
    Exit;
  B11327:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B11328, B11335, B11339, B11341, B11348, B11357, B11362, B11372, B11377, B11382, B11384;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      11328: goto B11328;
      11335: goto B11335;
      11339: goto B11339;
      11341: goto B11341;
      11348: goto B11348;
      11357: goto B11357;
      11362: goto B11362;
      11372: goto B11372;
      11377: goto B11377;
      11382: goto B11382;
      11384: goto B11384;
    else D.Trap('invalid continuation') end;
  B11328:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(11341); goto B11341 end else begin D.Step(11335); goto B11335 end;
  B11335:
    D.ResultWord(0);
    PC := 11339;
    D.Invoke(D.Target(7),3);
    Exit;
  B11339:
    begin D.Step(11372); goto B11372 end;
  B11341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(11372); goto B11372 end else begin D.Step(11348); goto B11348 end;
  B11348:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Token(0,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11357;
    D.Enter(7,D.Frame^);
    Exit;
  B11357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(11372); goto B11372 end else begin D.Step(11362); goto B11362 end;
  B11362:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 11372;
    D.Enter(1,D.Frame^);
    Exit;
  B11372:
    D.ResultWord(202);
    PC := 11377;
    D.Invoke(D.Target(7),3);
    Exit;
  B11377:
    D.Words[D.ExternalAddress(D.Target(7),5)] := 0;
    PC := 11382;
    D.Enter(2,D.Frame^);
    Exit;
  B11382:
    PC := 11384;
    D.Enter(23,D.Frame^);
    Exit;
  B11384:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B11385, B11394, B11398, B11409, B11418, B11422, B11431, B11435, B11439, B11441, B11445, B11458, B11462, B11467, B11480, B11484, B11488, B11493, B11496, B11498, B11510, B11512, B11518, B11523, B11525, B11530, B11535, B11540, B11542, B11554, B11556, B11561, B11574, B11579, B11591, B11596, B11609, B11614, B11616, B11628, B11631, B11636, B11637, B11642;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      11385: goto B11385;
      11394: goto B11394;
      11398: goto B11398;
      11409: goto B11409;
      11418: goto B11418;
      11422: goto B11422;
      11431: goto B11431;
      11435: goto B11435;
      11439: goto B11439;
      11441: goto B11441;
      11445: goto B11445;
      11458: goto B11458;
      11462: goto B11462;
      11467: goto B11467;
      11480: goto B11480;
      11484: goto B11484;
      11488: goto B11488;
      11493: goto B11493;
      11496: goto B11496;
      11498: goto B11498;
      11510: goto B11510;
      11512: goto B11512;
      11518: goto B11518;
      11523: goto B11523;
      11525: goto B11525;
      11530: goto B11530;
      11535: goto B11535;
      11540: goto B11540;
      11542: goto B11542;
      11554: goto B11554;
      11556: goto B11556;
      11561: goto B11561;
      11574: goto B11574;
      11579: goto B11579;
      11591: goto B11591;
      11596: goto B11596;
      11609: goto B11609;
      11614: goto B11614;
      11616: goto B11616;
      11628: goto B11628;
      11631: goto B11631;
      11636: goto B11636;
      11637: goto B11637;
      11642: goto B11642;
    else D.Trap('invalid continuation') end;
  B11385:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v4);
    PC := 11394;
    D.Enter(28,D.Frame^);
    Exit;
  B11394:
    v1 := D.Argument();
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(11409); goto B11409 end else begin D.Step(11398); goto B11398 end;
  B11398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+1143;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 11409;
    D.Enter(1,D.Frame^);
    Exit;
  B11409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Token(0,10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11418;
    D.Enter(7,D.Frame^);
    Exit;
  B11418:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 11422;
    D.Enter(20,D.Frame^);
    Exit;
  B11422:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Token(0,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11431;
    D.Enter(6,D.Frame^);
    Exit;
  B11431:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11441); goto B11441 end else begin D.Step(11435); goto B11435 end;
  B11435:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 11439;
    D.Invoke(D.Target(7),4);
    Exit;
  B11439:
    begin D.Step(11445); goto B11445 end;
  B11441:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 11445;
    D.Enter(20,D.Frame^);
    Exit;
  B11445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Check(D.Frame^+10);
    v6 := D.Token(0,11);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 11458;
    D.Enter(6,D.Frame^);
    Exit;
  B11458:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11556); goto B11556 end else begin D.Step(11462); goto B11462 end;
  B11462:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 11467;
    D.Invoke(D.Target(7),5);
    Exit;
  B11467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Check(D.Frame^+12);
    v6 := D.Token(0,12);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 11480;
    D.Enter(6,D.Frame^);
    Exit;
  B11480:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11525); goto B11525 end else begin D.Step(11484); goto B11484 end;
  B11484:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11512); goto B11512 end else begin D.Step(11488); goto B11488 end;
  B11488:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(11496); goto B11496 end end else begin D.Step(11493); goto B11493 end;
  B11493:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(11496); goto B11496 end;
  B11496:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11628); goto B11628 end else begin D.Step(11498); goto B11498 end;
  B11498:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+1146;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 11510;
    D.Enter(1,D.Frame^);
    Exit;
  B11510:
    begin D.Step(11628); goto B11628 end;
  B11512:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    PC := 11518;
    D.Invoke(D.Target(7),4);
    Exit;
  B11518:
    D.ResultWord(199);
    PC := 11523;
    D.Invoke(D.Target(7),3);
    Exit;
  B11523:
    begin D.Step(11628); goto B11628 end;
  B11525:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(11542); goto B11542 end else begin D.Step(11530); goto B11530 end;
  B11530:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 11535;
    D.Invoke(D.Target(7),5);
    Exit;
  B11535:
    D.ResultWord(199);
    PC := 11540;
    D.Invoke(D.Target(7),3);
    Exit;
  B11540:
    begin D.Step(11628); goto B11628 end;
  B11542:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+12;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 11554;
    D.Enter(1,D.Frame^);
    Exit;
  B11554:
    begin D.Step(11628); goto B11628 end;
  B11556:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(11616); goto B11616 end else begin D.Step(11561); goto B11561 end;
  B11561:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Check(D.Frame^+12);
    v6 := D.Token(0,12);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 11574;
    D.Enter(7,D.Frame^);
    Exit;
  B11574:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(11591); goto B11591 end else begin D.Step(11579); goto B11579 end;
  B11579:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+12;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 11591;
    D.Enter(1,D.Frame^);
    Exit;
  B11591:
    D.ResultWord(198);
    PC := 11596;
    D.Invoke(D.Target(7),3);
    Exit;
  B11596:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Check(D.Frame^+10);
    v6 := D.Token(0,11);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 11609;
    D.Enter(7,D.Frame^);
    Exit;
  B11609:
    D.ResultWord(137);
    PC := 11614;
    D.Invoke(D.Target(7),3);
    Exit;
  B11614:
    begin D.Step(11628); goto B11628 end;
  B11616:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+12;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 11628;
    D.Enter(1,D.Frame^);
    Exit;
  B11628:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(11637); goto B11637 end else begin D.Step(11631); goto B11631 end;
  B11631:
    D.ResultWord(225);
    PC := 11636;
    D.Invoke(D.Target(7),3);
    Exit;
  B11636:
    D.ReturnFrame();
    Exit;
  B11637:
    D.ResultWord(224);
    PC := 11642;
    D.Invoke(D.Target(7),3);
    Exit;
  B11642:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B11643, B11655, B11665, B11673, B11680, B11681, B11689, B11694, B11698, B11703, B11707, B11708, B11716, B11719, B11726, B11727, B11735, B11740, B11744, B11749, B11753, B11754, B11762, B11765, B11772, B11773, B11780, B11785, B11802, B11806, B11809, B11814, B11819, B11829;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      11643: goto B11643;
      11655: goto B11655;
      11665: goto B11665;
      11673: goto B11673;
      11680: goto B11680;
      11681: goto B11681;
      11689: goto B11689;
      11694: goto B11694;
      11698: goto B11698;
      11703: goto B11703;
      11707: goto B11707;
      11708: goto B11708;
      11716: goto B11716;
      11719: goto B11719;
      11726: goto B11726;
      11727: goto B11727;
      11735: goto B11735;
      11740: goto B11740;
      11744: goto B11744;
      11749: goto B11749;
      11753: goto B11753;
      11754: goto B11754;
      11762: goto B11762;
      11765: goto B11765;
      11772: goto B11772;
      11773: goto B11773;
      11780: goto B11780;
      11785: goto B11785;
      11802: goto B11802;
      11806: goto B11806;
      11809: goto B11809;
      11814: goto B11814;
      11819: goto B11819;
      11829: goto B11829;
    else D.Trap('invalid continuation') end;
  B11643:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(11665); goto B11665 end else begin D.Step(11655); goto B11655 end;
  B11655:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 11665;
    D.Enter(1,D.Frame^);
    Exit;
  B11665:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 61);
    if v3=0 then begin D.Step(11681); goto B11681 end else begin D.Step(11673); goto B11673 end;
  B11673:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11680;
    D.Enter(71,D.Frame^);
    Exit;
  B11680:
    D.ReturnFrame();
    Exit;
  B11681:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 52);
    if v3=0 then begin D.Step(11727); goto B11727 end else begin D.Step(11689); goto B11689 end;
  B11689:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 11694;
    D.Enter(28,D.Frame^);
    Exit;
  B11694:
    v1 := D.Argument();
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(11727); goto B11727 end else begin D.Step(11698); goto B11698 end;
  B11698:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 11703;
    D.Enter(28,D.Frame^);
    Exit;
  B11703:
    v1 := D.Argument();
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(11727); goto B11727 end else begin D.Step(11707); goto B11707 end;
  B11707:
    PC := 11708;
    D.Enter(2,D.Frame^);
    Exit;
  B11708:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 11716;
    D.Enter(71,D.Frame^);
    Exit;
  B11716:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 11719;
    D.Enter(23,D.Frame^);
    Exit;
  B11719:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11726;
    D.Enter(71,D.Frame^);
    Exit;
  B11726:
    D.ReturnFrame();
    Exit;
  B11727:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 54);
    if v3=0 then begin D.Step(11773); goto B11773 end else begin D.Step(11735); goto B11735 end;
  B11735:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 11740;
    D.Enter(28,D.Frame^);
    Exit;
  B11740:
    v1 := D.Argument();
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(11773); goto B11773 end else begin D.Step(11744); goto B11744 end;
  B11744:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 11749;
    D.Enter(28,D.Frame^);
    Exit;
  B11749:
    v1 := D.Argument();
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(11773); goto B11773 end else begin D.Step(11753); goto B11753 end;
  B11753:
    PC := 11754;
    D.Enter(2,D.Frame^);
    Exit;
  B11754:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 11762;
    D.Enter(71,D.Frame^);
    Exit;
  B11762:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 11765;
    D.Enter(23,D.Frame^);
    Exit;
  B11765:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11772;
    D.Enter(71,D.Frame^);
    Exit;
  B11772:
    D.ReturnFrame();
    Exit;
  B11773:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11780;
    D.Enter(6,D.Frame^);
    Exit;
  B11780:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(11802); goto B11802 end else begin D.Step(11785); goto B11785 end;
  B11785:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Global(8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+2)] := 2;
    v6 := D.ExternalAddress(D.Target(7),5);
    Dec(D.Words[D.Check(v6)],1);
    D.ReturnFrame();
    Exit;
  B11802:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11819); goto B11819 end else begin D.Step(11806); goto B11806 end;
  B11806:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(11814); goto B11814 end else begin D.Step(11809); goto B11809 end;
  B11809:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B11814:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B11819:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 11829;
    D.Enter(1,D.Frame^);
    Exit;
  B11829:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B11830, B11842, B11844, B11846, B11854, B11857, B11861, B11866, B11869, B11875, B11882, B11886, B11891, B11894, B11900, B11907;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      11830: goto B11830;
      11842: goto B11842;
      11844: goto B11844;
      11846: goto B11846;
      11854: goto B11854;
      11857: goto B11857;
      11861: goto B11861;
      11866: goto B11866;
      11869: goto B11869;
      11875: goto B11875;
      11882: goto B11882;
      11886: goto B11886;
      11891: goto B11891;
      11894: goto B11894;
      11900: goto B11900;
      11907: goto B11907;
    else D.Trap('invalid continuation') end;
  B11830:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 11842;
    D.Enter(2,D.Frame^);
    Exit;
  B11842:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 11844;
    D.Enter(2,D.Frame^);
    Exit;
  B11844:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 11846;
    D.Enter(2,D.Frame^);
    Exit;
  B11846:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 11854;
    D.Enter(71,D.Frame^);
    Exit;
  B11854:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 11857;
    D.Enter(23,D.Frame^);
    Exit;
  B11857:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(11861); goto B11861 end;
  B11861:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(11875); goto B11875 end else begin D.Step(11866); goto B11866 end;
  B11866:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 11869;
    D.Enter(72,D.Frame^);
    Exit;
  B11869:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(11861); goto B11861 end;
  B11875:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 11882;
    D.Enter(23,D.Frame^);
    Exit;
  B11882:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(11886); goto B11886 end;
  B11886:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(11900); goto B11900 end else begin D.Step(11891); goto B11891 end;
  B11891:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 11894;
    D.Enter(72,D.Frame^);
    Exit;
  B11894:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(11886); goto B11886 end;
  B11900:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 11907;
    D.Enter(23,D.Frame^);
    Exit;
  B11907:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B11908, B11917, B11959;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      11908: goto B11908;
      11917: goto B11917;
      11959: goto B11959;
    else D.Trap('invalid continuation') end;
  B11908:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.SaveValues();
    PC := 11917;
    D.Invoke(D.Target(8),3);
    Exit;
  B11917:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(8),11);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(8),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(D.Frame^+5)] := v9;
    D.Words[D.Check(Int64(v9)+0)] := 0;
    v10 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v11)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v14)],1);
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Global(7)];
    v17 := LongInt(Int64(v16) + (1));
    D.Words[D.Check(Int64(v15)+1)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v18);
    D.SaveValues();
    v19 := D.Words[D.Check(D.Frame^+4)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+5)];
    D.ResultWord(v20);
    PC := 11959;
    D.Enter(25,D.Frame^);
    Exit;
  B11959:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+3)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B11964, B11979, B11984, B11991, B11997, B12003, B12005, B12011, B12017, B12025, B12031, B12039, B12047, B12055, B12061, B12064, B12066, B12087, B12090, B12095, B12098, B12121, B12126, B12132, B12135, B12153, B12162, B12166, B12171, B12189, B12205, B12210, B12213, B12231, B12251, B12283, B12288, B12293, B12296, B12321;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      11964: goto B11964;
      11979: goto B11979;
      11984: goto B11984;
      11991: goto B11991;
      11997: goto B11997;
      12003: goto B12003;
      12005: goto B12005;
      12011: goto B12011;
      12017: goto B12017;
      12025: goto B12025;
      12031: goto B12031;
      12039: goto B12039;
      12047: goto B12047;
      12055: goto B12055;
      12061: goto B12061;
      12064: goto B12064;
      12066: goto B12066;
      12087: goto B12087;
      12090: goto B12090;
      12095: goto B12095;
      12098: goto B12098;
      12121: goto B12121;
      12126: goto B12126;
      12132: goto B12132;
      12135: goto B12135;
      12153: goto B12153;
      12162: goto B12162;
      12166: goto B12166;
      12171: goto B12171;
      12189: goto B12189;
      12205: goto B12205;
      12210: goto B12210;
      12213: goto B12213;
      12231: goto B12231;
      12251: goto B12251;
      12283: goto B12283;
      12288: goto B12288;
      12293: goto B12293;
      12296: goto B12296;
      12321: goto B12321;
    else D.Trap('invalid continuation') end;
  B11964:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(11979); goto B11979 end;
  B11979:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(12003); goto B12003 end else begin D.Step(11984); goto B11984 end;
  B11984:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(11997); goto B11997 end else begin D.Step(11991); goto B11991 end;
  B11991:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(11997); goto B11997 end;
  B11997:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(11979); goto B11979 end;
  B12003:
    D.Words[D.Check(D.Frame^+8)] := 4;
    begin D.Step(12005); goto B12005 end;
  B12005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(12321); goto B12321 end else begin D.Step(12011); goto B12011 end;
  B12011:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    PC := 12017;
    D.Invoke(D.Target(8),2);
    Exit;
  B12017:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(12025); goto B12025 end;
  B12025:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(12061); goto B12061 end else begin D.Step(12031); goto B12031 end;
  B12031:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    if v3=0 then begin D.Step(12047); goto B12047 end else begin D.Step(12039); goto B12039 end;
  B12039:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(12025); goto B12025 end;
  B12047:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    if v3=0 then begin D.Step(12061); goto B12061 end else begin D.Step(12055); goto B12055 end;
  B12055:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(12025); goto B12025 end;
  B12061:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 12064;
    D.Enter(30,D.Frame^);
    Exit;
  B12064:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12132); goto B12132 end else begin D.Step(12066); goto B12066 end;
  B12066:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := Ord(v7 >= 8);
    if v8=0 then begin D.Step(12090); goto B12090 end else begin D.Step(12087); goto B12087 end;
  B12087:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(12090); goto B12090 end;
  B12090:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(12098); goto B12098 end else begin D.Step(12095); goto B12095 end;
  B12095:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(12098); goto B12098 end;
  B12098:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Cardinal(v7) shl (5 and 31));
    D.Words[D.Check(Int64(v6)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := Ord(v9 > 0);
    if v10=0 then begin D.Step(12126); goto B12126 end else begin D.Step(12121); goto B12121 end;
  B12121:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(12296); goto B12296 end;
  B12126:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],2);
    begin D.Step(12296); goto B12296 end;
  B12132:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(12153); goto B12153 end else begin D.Step(12135); goto B12135 end;
  B12135:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 1;
    begin D.Step(12205); goto B12205 end;
  B12153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+10);
    v4 := D.Token(0,13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 12162;
    D.Enter(8,D.Frame^);
    Exit;
  B12162:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12189); goto B12189 end else begin D.Step(12166); goto B12166 end;
  B12166:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(12189); goto B12189 end else begin D.Step(12171); goto B12171 end;
  B12171:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 0;
    begin D.Step(12205); goto B12205 end;
  B12189:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 1;
    begin D.Step(12205); goto B12205 end;
  B12205:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 9);
    if v2=0 then begin D.Step(12213); goto B12213 end else begin D.Step(12210); goto B12210 end;
  B12210:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(12213); goto B12213 end;
  B12213:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(12251); goto B12251 end else begin D.Step(12231); goto B12231 end;
  B12231:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Cardinal(v7) shl (5 and 31));
    D.Words[D.Check(Int64(v6)+3)] := v8;
    begin D.Step(12283); goto B12283 end;
  B12251:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+3)] := 0;
    v7 := D.ExternalWord(D.Target(8),9);
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(8),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+2)] := v13;
    begin D.Step(12283); goto B12283 end;
  B12283:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(12293); goto B12293 end else begin D.Step(12288); goto B12288 end;
  B12288:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(12296); goto B12296 end;
  B12293:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(12296); goto B12296 end;
  B12296:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(7)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Words[D.Check(D.Frame^+5)] := v10;
    begin D.Step(12005); goto B12005 end;
  B12321:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B12322, B12333, B12336, B12342, B12381, B12387, B12389, B12395, B12398, B12408, B12412, B12416;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      12322: goto B12322;
      12333: goto B12333;
      12336: goto B12336;
      12342: goto B12342;
      12381: goto B12381;
      12387: goto B12387;
      12389: goto B12389;
      12395: goto B12395;
      12398: goto B12398;
      12408: goto B12408;
      12412: goto B12412;
      12416: goto B12416;
    else D.Trap('invalid continuation') end;
  B12322:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 6);
    if v5=0 then begin D.Step(12336); goto B12336 end else begin D.Step(12333); goto B12333 end;
  B12333:
    D.Trap('TRAP 72');
    Exit;
  B12336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    PC := 12342;
    D.Invoke(D.Target(8),2);
    Exit;
  B12342:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(8),9);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(8),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v9)+0)] := 6;
    v10 := D.ExternalWord(D.Target(8),9);
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(D.Frame^+5)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(8),10);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := LongInt(Cardinal(v12) shl (2 and 31));
    v15 := LongInt(Int64(v10) + (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.Words[D.Check(Int64(v15)+3)] := v17;
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(Int64(v18)+5)];
    if v19=0 then begin D.Step(12389); goto B12389 end else begin D.Step(12381); goto B12381 end;
  B12381:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12387;
    D.Enter(14,D.Frame^);
    Exit;
  B12387:
    begin D.Step(12395); goto B12395 end;
  B12389:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12395;
    D.Enter(13,D.Frame^);
    Exit;
  B12395:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(12408); goto B12408 end else begin D.Step(12398); goto B12398 end;
  B12398:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+1152;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(36);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 12408;
    D.Enter(1,D.Frame^);
    Exit;
  B12408:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(12416); goto B12416 end else begin D.Step(12412); goto B12412 end;
  B12412:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  B12416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    Inc(D.Words[D.Check(v1)],v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B12422, B12426, B12431, B12438, B12443, B12445, B12453, B12458, B12460, B12463, B12469;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      12422: goto B12422;
      12426: goto B12426;
      12431: goto B12431;
      12438: goto B12438;
      12443: goto B12443;
      12445: goto B12445;
      12453: goto B12453;
      12458: goto B12458;
      12460: goto B12460;
      12463: goto B12463;
      12469: goto B12469;
    else D.Trap('invalid continuation') end;
  B12422:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(12426); goto B12426 end;
  B12426:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(12469); goto B12469 end else begin D.Step(12431); goto B12431 end;
  B12431:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(12445); goto B12445 end else begin D.Step(12438); goto B12438 end;
  B12438:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 12443;
    D.Enter(77,v3);
    Exit;
  B12443:
    begin D.Step(12463); goto B12463 end;
  B12445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 77);
    if v3=0 then begin D.Step(12460); goto B12460 end else begin D.Step(12453); goto B12453 end;
  B12453:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 12458;
    D.Enter(78,v3);
    Exit;
  B12458:
    begin D.Step(12463); goto B12463 end;
  B12460:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 12463;
    D.Enter(72,D.Frame^);
    Exit;
  B12463:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(12426); goto B12426 end;
  B12469:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B12470, B12485, B12492, B12502, B12507, B12515, B12522, B12524, B12527, B12533, B12536, B12545, B12552, B12558, B12561;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      12470: goto B12470;
      12485: goto B12485;
      12492: goto B12492;
      12502: goto B12502;
      12507: goto B12507;
      12515: goto B12515;
      12522: goto B12522;
      12524: goto B12524;
      12527: goto B12527;
      12533: goto B12533;
      12536: goto B12536;
      12545: goto B12545;
      12552: goto B12552;
      12558: goto B12558;
      12561: goto B12561;
    else D.Trap('invalid continuation') end;
  B12470:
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
    if v5=0 then begin D.Step(12492); goto B12492 end else begin D.Step(12485); goto B12485 end;
  B12485:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12492;
    D.Enter(77,v4);
    Exit;
  B12492:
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
    begin D.Step(12502); goto B12502 end;
  B12502:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(12545); goto B12545 end else begin D.Step(12507); goto B12507 end;
  B12507:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 75);
    if v3=0 then begin D.Step(12524); goto B12524 end else begin D.Step(12515); goto B12515 end;
  B12515:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12522;
    D.Enter(79,v4);
    Exit;
  B12522:
    begin D.Step(12527); goto B12527 end;
  B12524:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 12527;
    D.Enter(72,D.Frame^);
    Exit;
  B12527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(12536); goto B12536 end else begin D.Step(12533); goto B12533 end;
  B12533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(12536); goto B12536 end;
  B12536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(12502); goto B12502 end;
  B12545:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12552;
    D.Enter(79,v4);
    Exit;
  B12552:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(12561); goto B12561 end else begin D.Step(12558); goto B12558 end;
  B12558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(12561); goto B12561 end;
  B12561:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B12562, B12581;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      12562: goto B12562;
      12581: goto B12581;
    else D.Trap('invalid continuation') end;
  B12562:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 24);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Check(D.Frame^+6);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 12581;
    D.Enter(79,D.Frame^);
    Exit;
  B12581:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B12582, B12593, B12596, B12600, B12606, B12608, B12614, B12617, B12620, B12624, B12628;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      12582: goto B12582;
      12593: goto B12593;
      12596: goto B12596;
      12600: goto B12600;
      12606: goto B12606;
      12608: goto B12608;
      12614: goto B12614;
      12617: goto B12617;
      12620: goto B12620;
      12624: goto B12624;
      12628: goto B12628;
    else D.Trap('invalid continuation') end;
  B12582:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 6);
    if v5=0 then begin D.Step(12596); goto B12596 end else begin D.Step(12593); goto B12593 end;
  B12593:
    D.Trap('TRAP 72');
    Exit;
  B12596:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(12608); goto B12608 end else begin D.Step(12600); goto B12600 end;
  B12600:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12606;
    D.Enter(14,D.Frame^);
    Exit;
  B12606:
    begin D.Step(12614); goto B12614 end;
  B12608:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12614;
    D.Enter(13,D.Frame^);
    Exit;
  B12614:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(12620); goto B12620 end else begin D.Step(12617); goto B12617 end;
  B12617:
    D.Trap('TRAP 72');
    Exit;
  B12620:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(12628); goto B12628 end else begin D.Step(12624); goto B12624 end;
  B12624:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  B12628:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    Inc(D.Words[D.Check(v1)],v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B12634, B12638, B12643, B12650, B12655, B12657, B12665, B12670, B12676;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      12634: goto B12634;
      12638: goto B12638;
      12643: goto B12643;
      12650: goto B12650;
      12655: goto B12655;
      12657: goto B12657;
      12665: goto B12665;
      12670: goto B12670;
      12676: goto B12676;
    else D.Trap('invalid continuation') end;
  B12634:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(12638); goto B12638 end;
  B12638:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(12676); goto B12676 end else begin D.Step(12643); goto B12643 end;
  B12643:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(12657); goto B12657 end else begin D.Step(12650); goto B12650 end;
  B12650:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 12655;
    D.Enter(80,v3);
    Exit;
  B12655:
    begin D.Step(12670); goto B12670 end;
  B12657:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 77);
    if v3=0 then begin D.Step(12670); goto B12670 end else begin D.Step(12665); goto B12665 end;
  B12665:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 12670;
    D.Enter(81,v3);
    Exit;
  B12670:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(12638); goto B12638 end;
  B12676:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B12677, B12692, B12699, B12709, B12714, B12722, B12729, B12735, B12738, B12747, B12754, B12760, B12763;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      12677: goto B12677;
      12692: goto B12692;
      12699: goto B12699;
      12709: goto B12709;
      12714: goto B12714;
      12722: goto B12722;
      12729: goto B12729;
      12735: goto B12735;
      12738: goto B12738;
      12747: goto B12747;
      12754: goto B12754;
      12760: goto B12760;
      12763: goto B12763;
    else D.Trap('invalid continuation') end;
  B12677:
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
    if v5=0 then begin D.Step(12699); goto B12699 end else begin D.Step(12692); goto B12692 end;
  B12692:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12699;
    D.Enter(80,v4);
    Exit;
  B12699:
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
    begin D.Step(12709); goto B12709 end;
  B12709:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(12747); goto B12747 end else begin D.Step(12714); goto B12714 end;
  B12714:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 75);
    if v3=0 then begin D.Step(12729); goto B12729 end else begin D.Step(12722); goto B12722 end;
  B12722:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12729;
    D.Enter(82,v4);
    Exit;
  B12729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(12738); goto B12738 end else begin D.Step(12735); goto B12735 end;
  B12735:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(12738); goto B12738 end;
  B12738:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(12709); goto B12709 end;
  B12747:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12754;
    D.Enter(82,v4);
    Exit;
  B12754:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(12763); goto B12763 end else begin D.Step(12760); goto B12760 end;
  B12760:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(12763); goto B12763 end;
  B12763:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B12764, B12789;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      12764: goto B12764;
      12789: goto B12789;
    else D.Trap('invalid continuation') end;
  B12764:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 24);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 12789;
    D.Enter(82,D.Frame^);
    Exit;
  B12789:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B12790, B12819, B12833, B12843, B12848, B12856, B12870, B12877, B12880, B12886, B12890, B12894, B12896, B12900, B12917, B12928, B12932, B12936, B12938, B12943, B12957, B12974, B12986, B12991, B12999, B13004, B13012, B13017, B13027, B13033, B13039, B13049, B13054, B13057, B13062, B13066, B13068, B13072, B13074, B13077, B13088, B13090, B13092, B13098, B13108, B13111, B13122, B13124, B13128, B13132, B13136, B13140, B13145, B13150, B13151, B13156, B13157, B13158, B13168, B13173, B13178, B13181, B13183, B13190, B13194, B13198, B13200, B13204, B13221, B13225, B13229, B13231, B13235, B13239, B13241, B13245, B13256, B13261, B13263, B13268, B13276, B13287, B13291, B13295, B13300, B13303, B13309, B13313, B13317, B13320, B13327, B13331, B13335, B13337, B13341, B13346;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      12790: goto B12790;
      12819: goto B12819;
      12833: goto B12833;
      12843: goto B12843;
      12848: goto B12848;
      12856: goto B12856;
      12870: goto B12870;
      12877: goto B12877;
      12880: goto B12880;
      12886: goto B12886;
      12890: goto B12890;
      12894: goto B12894;
      12896: goto B12896;
      12900: goto B12900;
      12917: goto B12917;
      12928: goto B12928;
      12932: goto B12932;
      12936: goto B12936;
      12938: goto B12938;
      12943: goto B12943;
      12957: goto B12957;
      12974: goto B12974;
      12986: goto B12986;
      12991: goto B12991;
      12999: goto B12999;
      13004: goto B13004;
      13012: goto B13012;
      13017: goto B13017;
      13027: goto B13027;
      13033: goto B13033;
      13039: goto B13039;
      13049: goto B13049;
      13054: goto B13054;
      13057: goto B13057;
      13062: goto B13062;
      13066: goto B13066;
      13068: goto B13068;
      13072: goto B13072;
      13074: goto B13074;
      13077: goto B13077;
      13088: goto B13088;
      13090: goto B13090;
      13092: goto B13092;
      13098: goto B13098;
      13108: goto B13108;
      13111: goto B13111;
      13122: goto B13122;
      13124: goto B13124;
      13128: goto B13128;
      13132: goto B13132;
      13136: goto B13136;
      13140: goto B13140;
      13145: goto B13145;
      13150: goto B13150;
      13151: goto B13151;
      13156: goto B13156;
      13157: goto B13157;
      13158: goto B13158;
      13168: goto B13168;
      13173: goto B13173;
      13178: goto B13178;
      13181: goto B13181;
      13183: goto B13183;
      13190: goto B13190;
      13194: goto B13194;
      13198: goto B13198;
      13200: goto B13200;
      13204: goto B13204;
      13221: goto B13221;
      13225: goto B13225;
      13229: goto B13229;
      13231: goto B13231;
      13235: goto B13235;
      13239: goto B13239;
      13241: goto B13241;
      13245: goto B13245;
      13256: goto B13256;
      13261: goto B13261;
      13263: goto B13263;
      13268: goto B13268;
      13276: goto B13276;
      13287: goto B13287;
      13291: goto B13291;
      13295: goto B13295;
      13300: goto B13300;
      13303: goto B13303;
      13309: goto B13309;
      13313: goto B13313;
      13317: goto B13317;
      13320: goto B13320;
      13327: goto B13327;
      13331: goto B13331;
      13335: goto B13335;
      13337: goto B13337;
      13341: goto B13341;
      13346: goto B13346;
    else D.Trap('invalid continuation') end;
  B12790:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+18)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v7 <> 3);
    if v8=0 then begin D.Step(12833); goto B12833 end else begin D.Step(12819); goto B12819 end;
  B12819:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Pool()+1162;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 12833;
    D.Enter(1,D.Frame^);
    Exit;
  B12833:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 12843;
    D.Invoke(D.Target(8),11);
    Exit;
  B12843:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 12848;
    D.Invoke(D.Target(8),9);
    Exit;
  B12848:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (31);
    if v3=0 then begin D.Step(12870); goto B12870 end else begin D.Step(12856); goto B12856 end;
  B12856:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Pool()+12;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 12870;
    D.Enter(1,D.Frame^);
    Exit;
  B12870:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(12900); goto B12900 end else begin D.Step(12877); goto B12877 end;
  B12877:
    D.ResultWord(1);
    PC := 12880;
    D.Enter(27,D.Frame^);
    Exit;
  B12880:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.ResultWord(181);
    PC := 12886;
    D.Invoke(D.Target(7),3);
    Exit;
  B12886:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12896); goto B12896 end else begin D.Step(12890); goto B12890 end;
  B12890:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 12894;
    D.Invoke(D.Target(7),6);
    Exit;
  B12894:
    begin D.Step(12900); goto B12900 end;
  B12896:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 12900;
    D.Invoke(D.Target(7),9);
    Exit;
  B12900:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(32);
    PC := 12917;
    D.Invoke(D.Target(7),31);
    Exit;
  B12917:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Token(0,9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 12928;
    D.Enter(6,D.Frame^);
    Exit;
  B12928:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12938); goto B12938 end else begin D.Step(12932); goto B12932 end;
  B12932:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 12936;
    D.Invoke(D.Target(7),4);
    Exit;
  B12936:
    begin D.Step(12957); goto B12957 end;
  B12938:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(12957); goto B12957 end else begin D.Step(12943); goto B12943 end;
  B12943:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Pool()+12;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 12957;
    D.Enter(1,D.Frame^);
    Exit;
  B12957:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(32);
    PC := 12974;
    D.Invoke(D.Target(7),32);
    Exit;
  B12974:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+15)] := v3;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    begin D.Step(12986); goto B12986 end;
  B12986:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(13033); goto B13033 end else begin D.Step(12991); goto B12991 end;
  B12991:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 79);
    if v3=0 then begin D.Step(13004); goto B13004 end else begin D.Step(12999); goto B12999 end;
  B12999:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    begin D.Step(13027); goto B13027 end;
  B13004:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 52);
    if v3=0 then begin D.Step(13017); goto B13017 end else begin D.Step(13012); goto B13012 end;
  B13012:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    begin D.Step(13027); goto B13027 end;
  B13017:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 13027;
    D.Enter(1,D.Frame^);
    Exit;
  B13027:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    begin D.Step(12986); goto B12986 end;
  B13033:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(13090); goto B13090 end else begin D.Step(13039); goto B13039 end;
  B13039:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Token(0,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 13049;
    D.Enter(6,D.Frame^);
    Exit;
  B13049:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(13074); goto B13074 end else begin D.Step(13054); goto B13054 end;
  B13054:
    D.ResultWord(1);
    PC := 13057;
    D.Enter(27,D.Frame^);
    Exit;
  B13057:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(13068); goto B13068 end else begin D.Step(13062); goto B13062 end;
  B13062:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 13066;
    D.Invoke(D.Target(7),6);
    Exit;
  B13066:
    begin D.Step(13092); goto B13092 end;
  B13068:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 13072;
    D.Invoke(D.Target(7),9);
    Exit;
  B13072:
    begin D.Step(13092); goto B13092 end;
  B13074:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(13092); goto B13092 end else begin D.Step(13077); goto B13077 end;
  B13077:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 13088;
    D.Enter(1,D.Frame^);
    Exit;
  B13088:
    begin D.Step(13092); goto B13092 end;
  B13090:
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(13092); goto B13092 end;
  B13092:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(13124); goto B13124 end else begin D.Step(13098); goto B13098 end;
  B13098:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+10);
    v4 := D.Token(0,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 13108;
    D.Enter(6,D.Frame^);
    Exit;
  B13108:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(13128); goto B13128 end else begin D.Step(13111); goto B13111 end;
  B13111:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 13122;
    D.Enter(1,D.Frame^);
    Exit;
  B13122:
    begin D.Step(13128); goto B13128 end;
  B13124:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 1;
    begin D.Step(13128); goto B13128 end;
  B13128:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13157); goto B13157 end else begin D.Step(13132); goto B13132 end;
  B13132:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13157); goto B13157 end else begin D.Step(13136); goto B13136 end;
  B13136:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13157); goto B13157 end else begin D.Step(13140); goto B13140 end;
  B13140:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(13151); goto B13151 end else begin D.Step(13145); goto B13145 end;
  B13145:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(13157); goto B13157 end else begin D.Step(13150); goto B13150 end;
  B13150:
    D.ReturnFrame();
    Exit;
  B13151:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(13157); goto B13157 end else begin D.Step(13156); goto B13156 end;
  B13156:
    D.ReturnFrame();
    Exit;
  B13157:
    PC := 13158;
    D.Enter(2,D.Frame^);
    Exit;
  B13158:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Global(8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 13168;
    D.Enter(23,D.Frame^);
    Exit;
  B13168:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(13181); goto B13181 end end else begin D.Step(13173); goto B13173 end;
  B13173:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(13291); goto B13291 end else begin D.Step(13178); goto B13178 end;
  B13178:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2);
    D.ResultWord(v2);
    begin D.Step(13181); goto B13181 end;
  B13181:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13291); goto B13291 end else begin D.Step(13183); goto B13183 end;
  B13183:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(13204); goto B13204 end else begin D.Step(13190); goto B13190 end;
  B13190:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13200); goto B13200 end else begin D.Step(13194); goto B13194 end;
  B13194:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 13198;
    D.Invoke(D.Target(7),15);
    Exit;
  B13198:
    begin D.Step(13204); goto B13204 end;
  B13200:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 13204;
    D.Invoke(D.Target(7),19);
    Exit;
  B13204:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(32);
    PC := 13221;
    D.Invoke(D.Target(7),30);
    Exit;
  B13221:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13231); goto B13231 end else begin D.Step(13225); goto B13225 end;
  B13225:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 13229;
    D.Invoke(D.Target(7),4);
    Exit;
  B13229:
    begin D.Step(13245); goto B13245 end;
  B13231:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13241); goto B13241 end else begin D.Step(13235); goto B13235 end;
  B13235:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 13239;
    D.Invoke(D.Target(7),15);
    Exit;
  B13239:
    begin D.Step(13245); goto B13245 end;
  B13241:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 13245;
    D.Invoke(D.Target(7),19);
    Exit;
  B13245:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(13263); goto B13263 end else begin D.Step(13256); goto B13256 end;
  B13256:
    D.ResultWord(161);
    PC := 13261;
    D.Invoke(D.Target(7),3);
    Exit;
  B13261:
    begin D.Step(13268); goto B13268 end;
  B13263:
    D.ResultWord(163);
    PC := 13268;
    D.Invoke(D.Target(7),3);
    Exit;
  B13268:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    D.SaveValues();
    PC := 13276;
    D.Enter(2,D.Frame^);
    Exit;
  B13276:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Global(8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+2)] := 2;
    v5 := D.Words[D.Global(8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 13287;
    D.Enter(23,D.Frame^);
    Exit;
  B13287:
    v1 := D.ExternalAddress(D.Target(7),5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(13291); goto B13291 end;
  B13291:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    begin D.Step(13295); goto B13295 end;
  B13295:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(13309); goto B13309 end else begin D.Step(13300); goto B13300 end;
  B13300:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 13303;
    D.Enter(72,D.Frame^);
    Exit;
  B13303:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    begin D.Step(13295); goto B13295 end;
  B13309:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin PC := 13512; Exit end else begin D.Step(13313); goto B13313 end;
  B13313:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin PC := 13512; Exit end else begin D.Step(13317); goto B13317 end;
  B13317:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin PC := 13506; Exit end else begin D.Step(13320); goto B13320 end;
  B13320:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin PC := 13410; Exit end else begin D.Step(13327); goto B13327 end;
  B13327:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13337); goto B13337 end else begin D.Step(13331); goto B13331 end;
  B13331:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 13335;
    D.Invoke(D.Target(7),15);
    Exit;
  B13335:
    begin D.Step(13341); goto B13341 end;
  B13337:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 13341;
    D.Invoke(D.Target(7),19);
    Exit;
  B13341:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 13346;
    D.Invoke(D.Target(8),10);
    Exit;
  B13346:
    D.ResultWord(181);
    PC := 13351;
    D.Invoke(D.Target(7),3);
    Exit;
  end;
  procedure Routine83_1;
  label B13351, B13357, B13362, B13367, B13369, B13375, B13380, B13382, B13387, B13392, B13394, B13398, B13403, B13408, B13410, B13427, B13431, B13436, B13443, B13451, B13453, B13461, B13465, B13476, B13481, B13483, B13488, B13506, B13512, B13515, B13522, B13526, B13530, B13532, B13536, B13541, B13547, B13552, B13557, B13559, B13565, B13570, B13572, B13577, B13582, B13584, B13588, B13593, B13597, B13600;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      13351: goto B13351;
      13357: goto B13357;
      13362: goto B13362;
      13367: goto B13367;
      13369: goto B13369;
      13375: goto B13375;
      13380: goto B13380;
      13382: goto B13382;
      13387: goto B13387;
      13392: goto B13392;
      13394: goto B13394;
      13398: goto B13398;
      13403: goto B13403;
      13408: goto B13408;
      13410: goto B13410;
      13427: goto B13427;
      13431: goto B13431;
      13436: goto B13436;
      13443: goto B13443;
      13451: goto B13451;
      13453: goto B13453;
      13461: goto B13461;
      13465: goto B13465;
      13476: goto B13476;
      13481: goto B13481;
      13483: goto B13483;
      13488: goto B13488;
      13506: goto B13506;
      13512: goto B13512;
      13515: goto B13515;
      13522: goto B13522;
      13526: goto B13526;
      13530: goto B13530;
      13532: goto B13532;
      13536: goto B13536;
      13541: goto B13541;
      13547: goto B13547;
      13552: goto B13552;
      13557: goto B13557;
      13559: goto B13559;
      13565: goto B13565;
      13570: goto B13570;
      13572: goto B13572;
      13577: goto B13577;
      13582: goto B13582;
      13584: goto B13584;
      13588: goto B13588;
      13593: goto B13593;
      13597: goto B13597;
      13600: goto B13600;
    else D.Trap('invalid continuation') end;
  B13351:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := -(1);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(13369); goto B13369 end else begin D.Step(13357); goto B13357 end;
  B13357:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 13362;
    D.Invoke(D.Target(7),4);
    Exit;
  B13362:
    D.ResultWord(231);
    PC := 13367;
    D.Invoke(D.Target(7),3);
    Exit;
  B13367:
    begin D.Step(13403); goto B13403 end;
  B13369:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(13382); goto B13382 end else begin D.Step(13375); goto B13375 end;
  B13375:
    D.ResultWord(229);
    PC := 13380;
    D.Invoke(D.Target(7),3);
    Exit;
  B13380:
    begin D.Step(13403); goto B13403 end;
  B13382:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(13394); goto B13394 end else begin D.Step(13387); goto B13387 end;
  B13387:
    D.ResultWord(228);
    PC := 13392;
    D.Invoke(D.Target(7),3);
    Exit;
  B13392:
    begin D.Step(13403); goto B13403 end;
  B13394:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 13398;
    D.Invoke(D.Target(7),4);
    Exit;
  B13398:
    D.ResultWord(230);
    PC := 13403;
    D.Invoke(D.Target(7),3);
    Exit;
  B13403:
    D.ResultWord(96);
    PC := 13408;
    D.Invoke(D.Target(7),3);
    Exit;
  B13408:
    begin D.Step(13461); goto B13461 end;
  B13410:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(32);
    PC := 13427;
    D.Invoke(D.Target(7),30);
    Exit;
  B13427:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 13431;
    D.Invoke(D.Target(7),5);
    Exit;
  B13431:
    D.ResultWord(181);
    PC := 13436;
    D.Invoke(D.Target(7),3);
    Exit;
  B13436:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(13453); goto B13453 end else begin D.Step(13443); goto B13443 end;
  B13443:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v3);
    PC := 13451;
    D.Invoke(D.Target(7),6);
    Exit;
  B13451:
    begin D.Step(13461); goto B13461 end;
  B13453:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v3);
    PC := 13461;
    D.Invoke(D.Target(7),9);
    Exit;
  B13461:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 13465;
    D.Invoke(D.Target(7),4);
    Exit;
  B13465:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(13483); goto B13483 end else begin D.Step(13476); goto B13476 end;
  B13476:
    D.ResultWord(161);
    PC := 13481;
    D.Invoke(D.Target(7),3);
    Exit;
  B13481:
    begin D.Step(13488); goto B13488 end;
  B13483:
    D.ResultWord(163);
    PC := 13488;
    D.Invoke(D.Target(7),3);
    Exit;
  B13488:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+2)] := 2;
    v6 := D.ExternalAddress(D.Target(7),5);
    Dec(D.Words[D.Check(v6)],1);
    begin D.Step(13597); goto B13597 end;
  B13506:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(13597); goto B13597 end;
  B13512:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(13593); goto B13593 end else begin D.Step(13515); goto B13515 end;
  B13515:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(13536); goto B13536 end else begin D.Step(13522); goto B13522 end;
  B13522:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13532); goto B13532 end else begin D.Step(13526); goto B13526 end;
  B13526:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 13530;
    D.Invoke(D.Target(7),15);
    Exit;
  B13530:
    begin D.Step(13536); goto B13536 end;
  B13532:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 13536;
    D.Invoke(D.Target(7),19);
    Exit;
  B13536:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 13541;
    D.Invoke(D.Target(8),10);
    Exit;
  B13541:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := -(1);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(13559); goto B13559 end else begin D.Step(13547); goto B13547 end;
  B13547:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 13552;
    D.Invoke(D.Target(7),4);
    Exit;
  B13552:
    D.ResultWord(231);
    PC := 13557;
    D.Invoke(D.Target(7),3);
    Exit;
  B13557:
    begin D.Step(13593); goto B13593 end;
  B13559:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(13572); goto B13572 end else begin D.Step(13565); goto B13565 end;
  B13565:
    D.ResultWord(229);
    PC := 13570;
    D.Invoke(D.Target(7),3);
    Exit;
  B13570:
    begin D.Step(13593); goto B13593 end;
  B13572:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(13584); goto B13584 end else begin D.Step(13577); goto B13577 end;
  B13577:
    D.ResultWord(228);
    PC := 13582;
    D.Invoke(D.Target(7),3);
    Exit;
  B13582:
    begin D.Step(13593); goto B13593 end;
  B13584:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 13588;
    D.Invoke(D.Target(7),4);
    Exit;
  B13588:
    D.ResultWord(230);
    PC := 13593;
    D.Invoke(D.Target(7),3);
    Exit;
  B13593:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(13597); goto B13597 end;
  B13597:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 13600;
    D.Enter(23,D.Frame^);
    Exit;
  B13600:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B13601, B13613, B13625, B13635, B13639, B13641, B13642, B13644, B13652, B13659, B13662, B13666, B13671, B13674, B13680, B13687, B13689, B13696, B13697, B13705, B13709, B13714, B13717, B13723, B13730, B13733, B13735, B13736, B13744, B13748, B13753, B13756, B13762, B13769;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      13601: goto B13601;
      13613: goto B13613;
      13625: goto B13625;
      13635: goto B13635;
      13639: goto B13639;
      13641: goto B13641;
      13642: goto B13642;
      13644: goto B13644;
      13652: goto B13652;
      13659: goto B13659;
      13662: goto B13662;
      13666: goto B13666;
      13671: goto B13671;
      13674: goto B13674;
      13680: goto B13680;
      13687: goto B13687;
      13689: goto B13689;
      13696: goto B13696;
      13697: goto B13697;
      13705: goto B13705;
      13709: goto B13709;
      13714: goto B13714;
      13717: goto B13717;
      13723: goto B13723;
      13730: goto B13730;
      13733: goto B13733;
      13735: goto B13735;
      13736: goto B13736;
      13744: goto B13744;
      13748: goto B13748;
      13753: goto B13753;
      13756: goto B13756;
      13762: goto B13762;
      13769: goto B13769;
    else D.Trap('invalid continuation') end;
  B13601:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 13613;
    D.Enter(2,D.Frame^);
    Exit;
  B13613:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(13689); goto B13689 end else begin D.Step(13625); goto B13625 end;
  B13625:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 73);
    if v4=0 then begin D.Step(13641); goto B13641 end else begin D.Step(13635); goto B13635 end;
  B13635:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 13639;
    D.Enter(83,D.Frame^);
    Exit;
  B13639:
    begin D.Step(13769); goto B13769 end;
  B13641:
    PC := 13642;
    D.Enter(2,D.Frame^);
    Exit;
  B13642:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 13644;
    D.Enter(2,D.Frame^);
    Exit;
  B13644:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 13652;
    D.Enter(23,D.Frame^);
    Exit;
  B13652:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 13659;
    D.Enter(71,D.Frame^);
    Exit;
  B13659:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 13662;
    D.Enter(23,D.Frame^);
    Exit;
  B13662:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(13666); goto B13666 end;
  B13666:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(13680); goto B13680 end else begin D.Step(13671); goto B13671 end;
  B13671:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 13674;
    D.Enter(72,D.Frame^);
    Exit;
  B13674:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(13666); goto B13666 end;
  B13680:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 13687;
    D.Enter(23,D.Frame^);
    Exit;
  B13687:
    begin D.Step(13769); goto B13769 end;
  B13689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(13735); goto B13735 end else begin D.Step(13696); goto B13696 end;
  B13696:
    PC := 13697;
    D.Enter(2,D.Frame^);
    Exit;
  B13697:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 13705;
    D.Enter(23,D.Frame^);
    Exit;
  B13705:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(13709); goto B13709 end;
  B13709:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(13723); goto B13723 end else begin D.Step(13714); goto B13714 end;
  B13714:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 13717;
    D.Enter(72,D.Frame^);
    Exit;
  B13717:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(13709); goto B13709 end;
  B13723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 13730;
    D.Enter(71,D.Frame^);
    Exit;
  B13730:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 13733;
    D.Enter(23,D.Frame^);
    Exit;
  B13733:
    begin D.Step(13769); goto B13769 end;
  B13735:
    PC := 13736;
    D.Enter(2,D.Frame^);
    Exit;
  B13736:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 13744;
    D.Enter(23,D.Frame^);
    Exit;
  B13744:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(13748); goto B13748 end;
  B13748:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(13762); goto B13762 end else begin D.Step(13753); goto B13753 end;
  B13753:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 13756;
    D.Enter(72,D.Frame^);
    Exit;
  B13756:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(13748); goto B13748 end;
  B13762:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 13769;
    D.Enter(23,D.Frame^);
    Exit;
  B13769:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+7)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B13774, B13787, B13792, B13804, B13811, B13814, B13819, B13820, B13825, B13826, B13835, B13840, B13852, B13855, B13860, B13861, B13866;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      13774: goto B13774;
      13787: goto B13787;
      13792: goto B13792;
      13804: goto B13804;
      13811: goto B13811;
      13814: goto B13814;
      13819: goto B13819;
      13820: goto B13820;
      13825: goto B13825;
      13826: goto B13826;
      13835: goto B13835;
      13840: goto B13840;
      13852: goto B13852;
      13855: goto B13855;
      13860: goto B13860;
      13861: goto B13861;
      13866: goto B13866;
    else D.Trap('invalid continuation') end;
  B13774:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(D.Frame^+6);
    v6 := D.Token(0,10);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 13787;
    D.Enter(7,D.Frame^);
    Exit;
  B13787:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(13804); goto B13804 end else begin D.Step(13792); goto B13792 end;
  B13792:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+12;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 13804;
    D.Enter(1,D.Frame^);
    Exit;
  B13804:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(13826); goto B13826 end else begin D.Step(13811); goto B13811 end;
  B13811:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(13820); goto B13820 end else begin D.Step(13814); goto B13814 end;
  B13814:
    D.ResultWord(229);
    PC := 13819;
    D.Invoke(D.Target(7),3);
    Exit;
  B13819:
    D.ReturnFrame();
    Exit;
  B13820:
    D.ResultWord(228);
    PC := 13825;
    D.Invoke(D.Target(7),3);
    Exit;
  B13825:
    D.ReturnFrame();
    Exit;
  B13826:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Token(0,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 13835;
    D.Enter(7,D.Frame^);
    Exit;
  B13835:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(13852); goto B13852 end else begin D.Step(13840); goto B13840 end;
  B13840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+12;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 13852;
    D.Enter(1,D.Frame^);
    Exit;
  B13852:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(13861); goto B13861 end else begin D.Step(13855); goto B13855 end;
  B13855:
    D.ResultWord(231);
    PC := 13860;
    D.Invoke(D.Target(7),3);
    Exit;
  B13860:
    D.ReturnFrame();
    Exit;
  B13861:
    D.ResultWord(230);
    PC := 13866;
    D.Invoke(D.Target(7),3);
    Exit;
  B13866:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B13867, B13875, B13885, B13891, B13893, B13903, B13912, B13914;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      13867: goto B13867;
      13875: goto B13875;
      13885: goto B13885;
      13891: goto B13891;
      13893: goto B13893;
      13903: goto B13903;
      13912: goto B13912;
      13914: goto B13914;
    else D.Trap('invalid continuation') end;
  B13867:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(13891); goto B13891 end end else begin D.Step(13875); goto B13875 end;
  B13875:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 78);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(13891); goto B13891 end end else begin D.Step(13885); goto B13885 end;
  B13885:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(13891); goto B13891 end;
  B13891:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13903); goto B13903 end else begin D.Step(13893); goto B13893 end;
  B13893:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 13903;
    D.Enter(1,D.Frame^);
    Exit;
  B13903:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    PC := 13912;
    D.Enter(2,D.Frame^);
    Exit;
  B13912:
    PC := 13914;
    D.Enter(23,D.Frame^);
    Exit;
  B13914:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B13915, B13939, B13976, B13981, B13989, B13994, B13995, B13997, B13999, B14012, B14019, B14027, B14032, B14037, B14078, B14086, B14091, B14100, B14112, B14120, B14125, B14128, B14134, B14144, B14151, B14156, B14163, B14173, B14178, B14183, B14185, B14190, B14193, B14199, B14206;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      13915: goto B13915;
      13939: goto B13939;
      13976: goto B13976;
      13981: goto B13981;
      13989: goto B13989;
      13994: goto B13994;
      13995: goto B13995;
      13997: goto B13997;
      13999: goto B13999;
      14012: goto B14012;
      14019: goto B14019;
      14027: goto B14027;
      14032: goto B14032;
      14037: goto B14037;
      14078: goto B14078;
      14086: goto B14086;
      14091: goto B14091;
      14100: goto B14100;
      14112: goto B14112;
      14120: goto B14120;
      14125: goto B14125;
      14128: goto B14128;
      14134: goto B14134;
      14144: goto B14144;
      14151: goto B14151;
      14156: goto B14156;
      14163: goto B14163;
      14173: goto B14173;
      14178: goto B14178;
      14183: goto B14183;
      14185: goto B14185;
      14190: goto B14190;
      14193: goto B14193;
      14199: goto B14199;
      14206: goto B14206;
    else D.Trap('invalid continuation') end;
  B13915:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v6);
    PC := 13939;
    D.Invoke(D.Target(8),5);
    Exit;
  B13939:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.ExternalWord(D.Target(8),6);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.ExternalWord(D.Target(8),7);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v2) + (v3));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := LongInt(Int64(v9) - (v11));
    if (v12<0) or (v12>999) then D.Trap('range');
    v13 := LongInt(Int64(v7) + (v12));
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+8)];
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+7)];
    v18 := LongInt(Int64(v15) - (v17));
    v19 := LongInt(Int64(v18) + (1));
    D.ForwardWords(v5,v13,v19);
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := D.Words[D.Check(Int64(v20)+7)];
    v22 := -(v21);
    D.ResultWord(v22);
    PC := 13976;
    D.Invoke(D.Target(7),5);
    Exit;
  B13976:
    D.ResultWord(181);
    PC := 13981;
    D.Invoke(D.Target(7),3);
    Exit;
  B13981:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) - (v4));
    D.ResultWord(v5);
    PC := 13989;
    D.Invoke(D.Target(7),4);
    Exit;
  B13989:
    D.ResultWord(246);
    PC := 13994;
    D.Invoke(D.Target(7),3);
    Exit;
  B13994:
    PC := 13995;
    D.Enter(2,D.Frame^);
    Exit;
  B13995:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 13997;
    D.Enter(2,D.Frame^);
    Exit;
  B13997:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 13999;
    D.Enter(2,D.Frame^);
    Exit;
  B13999:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+2)] := 2;
    v3 := D.Words[D.Global(8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Global(8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    D.SaveValues();
    PC := 14012;
    D.Enter(2,D.Frame^);
    Exit;
  B14012:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Global(8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 14019;
    D.Enter(23,D.Frame^);
    Exit;
  B14019:
    v1 := D.ExternalAddress(D.Target(7),5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    PC := 14027;
    D.Invoke(D.Target(7),27);
    Exit;
  B14027:
    D.ResultWord(65);
    PC := 14032;
    D.Invoke(D.Target(7),3);
    Exit;
  B14032:
    D.ResultWord(189);
    PC := 14037;
    D.Invoke(D.Target(7),3);
    Exit;
  B14037:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := LongInt(Int64(v5) - (v7));
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(Int64(v3)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v10)+2)] := 1;
    v11 := D.Words[D.Check(D.Frame^+7)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := LongInt(Int64(v13) + (3));
    v15 := LongInt(Int64(v14) + (1));
    v16 := -(1);
    D.Words[D.Check(Int64(v15)+0)] := v16;
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+12)];
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v18);
    D.ResultWord(4);
    PC := 14078;
    D.Invoke(D.Target(4),10);
    Exit;
  B14078:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+12)] := 0;
    begin D.Step(14086); goto B14086 end;
  B14086:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(14144); goto B14144 end else begin D.Step(14091); goto B14091 end;
  B14091:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    D.ResultWord(v6);
    D.ResultWord(v4);
    D.SaveValues();
    PC := 14100;
    D.Enter(2,D.Frame^);
    Exit;
  B14100:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (3));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+12)];
    v9 := D.Check(v6);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Words[D.Check(Int64(v10)+(v8))];
    D.ResultWord(v11);
    PC := 14112;
    D.Enter(23,D.Frame^);
    Exit;
  B14112:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(14120); goto B14120 end;
  B14120:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(14134); goto B14134 end else begin D.Step(14125); goto B14125 end;
  B14125:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 14128;
    D.Enter(72,D.Frame^);
    Exit;
  B14128:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(14120); goto B14120 end;
  B14134:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(14086); goto B14086 end;
  B14144:
    v1 := D.ExternalAddress(D.Target(7),5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 14151;
    D.Enter(23,D.Frame^);
    Exit;
  B14151:
    D.ResultWord(177);
    PC := 14156;
    D.Invoke(D.Target(7),3);
    Exit;
  B14156:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 14163;
    D.Enter(23,D.Frame^);
    Exit;
  B14163:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(14185); goto B14185 end else begin D.Step(14173); goto B14173 end;
  B14173:
    D.ResultWord(69);
    PC := 14178;
    D.Invoke(D.Target(7),4);
    Exit;
  B14178:
    D.ResultWord(132);
    PC := 14183;
    D.Invoke(D.Target(7),3);
    Exit;
  B14183:
    begin D.Step(14199); goto B14199 end;
  B14185:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(14199); goto B14199 end else begin D.Step(14190); goto B14190 end;
  B14190:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 14193;
    D.Enter(72,D.Frame^);
    Exit;
  B14193:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(14185); goto B14185 end;
  B14199:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 14206;
    D.Enter(23,D.Frame^);
    Exit;
  B14206:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B14207, B14218, B14222, B14224, B14229, B14241, B14246, B14252, B14255, B14263, B14269, B14279, B14285, B14295, B14306, B14311, B14314, B14320;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      14207: goto B14207;
      14218: goto B14218;
      14222: goto B14222;
      14224: goto B14224;
      14229: goto B14229;
      14241: goto B14241;
      14246: goto B14246;
      14252: goto B14252;
      14255: goto B14255;
      14263: goto B14263;
      14269: goto B14269;
      14279: goto B14279;
      14285: goto B14285;
      14295: goto B14295;
      14306: goto B14306;
      14311: goto B14311;
      14314: goto B14314;
      14320: goto B14320;
    else D.Trap('invalid continuation') end;
  B14207:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(14222); goto B14222 end end else begin D.Step(14218); goto B14218 end;
  B14218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(14222); goto B14222 end;
  B14222:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14229); goto B14229 end else begin D.Step(14224); goto B14224 end;
  B14224:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(14241); goto B14241 end;
  B14229:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) - (v5));
    if (v6<0) or (v6>999) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v2)+(v6))];
    D.Words[D.Check(D.Frame^+4)] := v7;
    begin D.Step(14241); goto B14241 end;
  B14241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(14285); goto B14285 end else begin D.Step(14246); goto B14246 end;
  B14246:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(14255); goto B14255 end else begin D.Step(14252); goto B14252 end;
  B14252:
    D.Trap('TRAP 72');
    Exit;
  B14255:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+12)] := 0;
    begin D.Step(14263); goto B14263 end;
  B14263:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(14279); goto B14279 end else begin D.Step(14269); goto B14269 end;
  B14269:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (12));
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(14263); goto B14263 end;
  B14279:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(14306); goto B14306 end;
  B14285:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(14306); goto B14306 end else begin D.Step(14295); goto B14295 end;
  B14295:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Pool()+1167;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 14306;
    D.Enter(1,D.Frame^);
    Exit;
  B14306:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(14320); goto B14320 end else begin D.Step(14311); goto B14311 end;
  B14311:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 14314;
    D.Enter(72,D.Frame^);
    Exit;
  B14314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(14306); goto B14306 end;
  B14320:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B14321, B14339, B14342, B14358, B14377, B14388, B14391, B14392, B14397, B14405, B14409, B14414, B14421, B14427, B14436, B14446, B14453, B14459, B14465, B14475, B14480, B14485, B14487, B14492, B14494, B14499, B14508, B14513, B14526, B14536, B14551, B14554, B14560, B14565, B14568, B14574, B14579, B14589, B14598, B14608, B14613, B14616, B14625, B14629, B14633, B14634, B14639, B14641, B14642, B14654;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      14321: goto B14321;
      14339: goto B14339;
      14342: goto B14342;
      14358: goto B14358;
      14377: goto B14377;
      14388: goto B14388;
      14391: goto B14391;
      14392: goto B14392;
      14397: goto B14397;
      14405: goto B14405;
      14409: goto B14409;
      14414: goto B14414;
      14421: goto B14421;
      14427: goto B14427;
      14436: goto B14436;
      14446: goto B14446;
      14453: goto B14453;
      14459: goto B14459;
      14465: goto B14465;
      14475: goto B14475;
      14480: goto B14480;
      14485: goto B14485;
      14487: goto B14487;
      14492: goto B14492;
      14494: goto B14494;
      14499: goto B14499;
      14508: goto B14508;
      14513: goto B14513;
      14526: goto B14526;
      14536: goto B14536;
      14551: goto B14551;
      14554: goto B14554;
      14560: goto B14560;
      14565: goto B14565;
      14568: goto B14568;
      14574: goto B14574;
      14579: goto B14579;
      14589: goto B14589;
      14598: goto B14598;
      14608: goto B14608;
      14613: goto B14613;
      14616: goto B14616;
      14625: goto B14625;
      14629: goto B14629;
      14633: goto B14633;
      14634: goto B14634;
      14639: goto B14639;
      14641: goto B14641;
      14642: goto B14642;
      14654: goto B14654;
    else D.Trap('invalid continuation') end;
  B14321:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(1000);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v3 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+17)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(14339); goto B14339 end;
  B14339:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 14342;
    D.Enter(3,D.Frame^);
    Exit;
  B14342:
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 999;
    begin D.Step(14358); goto B14358 end;
  B14358:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>999) then D.Trap('range');
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(14358); goto B14358 end else begin D.Step(14377); goto B14377 end;
  B14377:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(14392); goto B14392 end else begin D.Step(14388); goto B14388 end;
  B14388:
    D.ResultWord(0);
    PC := 14391;
    D.Enter(89,D.Frame^);
    Exit;
  B14391:
    D.ReturnFrame();
    Exit;
  B14392:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(14574); goto B14574 end else begin D.Step(14397); goto B14397 end;
  B14397:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 75);
    if v3=0 then begin D.Step(14565); goto B14565 end else begin D.Step(14405); goto B14405 end;
  B14405:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    begin D.Step(14409); goto B14409 end;
  B14409:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(14560); goto B14560 end else begin D.Step(14414); goto B14414 end;
  B14414:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(14551); goto B14551 end else begin D.Step(14421); goto B14421 end;
  B14421:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 14427;
    D.Enter(9,D.Frame^);
    Exit;
  B14427:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    if v3=0 then begin D.Step(14446); goto B14446 end else begin D.Step(14436); goto B14436 end;
  B14436:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Pool()+1172;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 14446;
    D.Enter(1,D.Frame^);
    Exit;
  B14446:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(14475); goto B14475 end else begin D.Step(14453); goto B14453 end;
  B14453:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 14459;
    D.Enter(9,D.Frame^);
    Exit;
  B14459:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+15)];
    if v2=0 then begin D.Step(14475); goto B14475 end else begin D.Step(14465); goto B14465 end;
  B14465:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Pool()+1180;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 14475;
    D.Enter(1,D.Frame^);
    Exit;
  B14475:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(14554); goto B14554 end else begin D.Step(14480); goto B14480 end;
  B14480:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(14487); goto B14487 end else begin D.Step(14485); goto B14485 end;
  B14485:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(14487); goto B14487 end;
  B14487:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(14494); goto B14494 end else begin D.Step(14492); goto B14492 end;
  B14492:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(14494); goto B14494 end;
  B14494:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(14554); goto B14554 end else begin D.Step(14499); goto B14499 end;
  B14499:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (999));
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(14554); goto B14554 end else begin D.Step(14508); goto B14508 end;
  B14508:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(14554); goto B14554 end else begin D.Step(14513); goto B14513 end;
  B14513:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    if (v4<0) or (v4>999) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(14536); goto B14536 end else begin D.Step(14526); goto B14526 end;
  B14526:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Pool()+1188;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 14536;
    D.Enter(1,D.Frame^);
    Exit;
  B14536:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    if (v4<0) or (v4>999) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+(v4))] := v5;
    v6 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(14508); goto B14508 end;
  B14551:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 14554;
    D.Enter(72,D.Frame^);
    Exit;
  B14554:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    begin D.Step(14409); goto B14409 end;
  B14560:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(14568); goto B14568 end;
  B14565:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 14568;
    D.Enter(72,D.Frame^);
    Exit;
  B14568:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(14392); goto B14392 end;
  B14574:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(14589); goto B14589 end else begin D.Step(14579); goto B14579 end;
  B14579:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (999));
    v4 := Ord(v1 <= v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(14616); goto B14616 end else begin D.Step(14589); goto B14589 end;
  B14589:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 > 999);
    if v4=0 then begin D.Step(14608); goto B14608 end else begin D.Step(14598); goto B14598 end;
  B14598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+1193;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 14608;
    D.Enter(1,D.Frame^);
    Exit;
  B14608:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v2);
    PC := 14613;
    D.Enter(4,D.Frame^);
    Exit;
  B14613:
    begin D.Step(14339); goto B14339 end;
  B14616:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+15);
    v4 := D.Token(0,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 14625;
    D.Enter(6,D.Frame^);
    Exit;
  B14625:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14634); goto B14634 end else begin D.Step(14629); goto B14629 end;
  B14629:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 14633;
    D.Enter(89,D.Frame^);
    Exit;
  B14633:
    D.ReturnFrame();
    Exit;
  B14634:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(14642); goto B14642 end else begin D.Step(14639); goto B14639 end;
  B14639:
    PC := 14641;
    D.Enter(88,D.Frame^);
    Exit;
  B14641:
    D.ReturnFrame();
    Exit;
  B14642:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Pool()+12;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 14654;
    D.Enter(1,D.Frame^);
    Exit;
  B14654:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B14655, B14666, B14670, B14677, B14682, B14685, B14695, B14702, B14703, B14713, B14714, B14724;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      14655: goto B14655;
      14666: goto B14666;
      14670: goto B14670;
      14677: goto B14677;
      14682: goto B14682;
      14685: goto B14685;
      14695: goto B14695;
      14702: goto B14702;
      14703: goto B14703;
      14713: goto B14713;
      14714: goto B14714;
      14724: goto B14724;
    else D.Trap('invalid continuation') end;
  B14655:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Token(0,9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 14666;
    D.Enter(6,D.Frame^);
    Exit;
  B14666:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14677); goto B14677 end else begin D.Step(14670); goto B14670 end;
  B14670:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    D.ReturnFrame();
    Exit;
  B14677:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(14714); goto B14714 end else begin D.Step(14682); goto B14682 end;
  B14682:
    D.ResultWord(1);
    PC := 14685;
    D.Enter(27,D.Frame^);
    Exit;
  B14685:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    D.Words[D.Check(Int64(v2)+3)] := v4;
    v5 := D.Words[D.Global(7)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(14703); goto B14703 end else begin D.Step(14695); goto B14695 end;
  B14695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 14702;
    D.Invoke(D.Target(7),6);
    Exit;
  B14702:
    D.ReturnFrame();
    Exit;
  B14703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    PC := 14713;
    D.Invoke(D.Target(7),9);
    Exit;
  B14713:
    D.ReturnFrame();
    Exit;
  B14714:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 14724;
    D.Enter(1,D.Frame^);
    Exit;
  B14724:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B14725, B14732, B14753, B14774;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      14725: goto B14725;
      14732: goto B14732;
      14753: goto B14753;
      14774: goto B14774;
    else D.Trap('invalid continuation') end;
  B14725:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v2);
    D.SaveValues();
    PC := 14732;
    D.Invoke(D.Target(8),7);
    Exit;
  B14732:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.ExternalWord(D.Target(8),17);
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.ExternalWord(D.Target(8),18);
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := LongInt(Cardinal(v8) shl (3 and 31));
    v11 := LongInt(Int64(v6) + (v10));
    D.ResultWord(v5);
    D.ResultWord(v11);
    PC := 14753;
    D.Enter(91,D.Frame^);
    Exit;
  B14753:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.ExternalWord(D.Target(8),17);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(8),18);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Cardinal(v5) shl (3 and 31));
    v8 := LongInt(Int64(v3) + (v7));
    v9 := LongInt(Int64(v8) + (4));
    D.ResultWord(v2);
    D.ResultWord(v9);
    PC := 14774;
    D.Enter(91,D.Frame^);
    Exit;
  B14774:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B14775, B14790, B14799, B14809, B14819, B14829, B14839, B14849, B14851, B14860, B14864, B14897, B14902, B14920, B14930, B14937, B14938, B14948, B14949, B14951, B14971, B14990, B15000;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      14775: goto B14775;
      14790: goto B14790;
      14799: goto B14799;
      14809: goto B14809;
      14819: goto B14819;
      14829: goto B14829;
      14839: goto B14839;
      14849: goto B14849;
      14851: goto B14851;
      14860: goto B14860;
      14864: goto B14864;
      14897: goto B14897;
      14902: goto B14902;
      14920: goto B14920;
      14930: goto B14930;
      14937: goto B14937;
      14938: goto B14938;
      14948: goto B14948;
      14949: goto B14949;
      14951: goto B14951;
      14971: goto B14971;
      14990: goto B14990;
      15000: goto B15000;
    else D.Trap('invalid continuation') end;
  B14775:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v4);
    D.SaveValues();
    PC := 14790;
    D.Invoke(D.Target(8),2);
    Exit;
  B14790:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(14809); goto B14809 end else begin D.Step(14799); goto B14799 end;
  B14799:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 14809;
    D.Enter(1,D.Frame^);
    Exit;
  B14809:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 16);
    if v4=0 then begin D.Step(14951); goto B14951 end else begin D.Step(14819); goto B14819 end;
  B14819:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 21);
    if v4=0 then begin D.Step(14951); goto B14951 end else begin D.Step(14829); goto B14829 end;
  B14829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 20);
    if v4=0 then begin D.Step(14951); goto B14951 end else begin D.Step(14839); goto B14839 end;
  B14839:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 24);
    if v4=0 then begin D.Step(14951); goto B14951 end else begin D.Step(14849); goto B14849 end;
  B14849:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 14851;
    D.Enter(3,D.Frame^);
    Exit;
  B14851:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Token(0,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 14860;
    D.Enter(6,D.Frame^);
    Exit;
  B14860:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14897); goto B14897 end else begin D.Step(14864); goto B14864 end;
  B14864:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 5;
    v7 := D.ExternalWord(D.Target(8),9);
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(8),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v12)+2)] := v13;
    D.ReturnFrame();
    Exit;
  B14897:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(14949); goto B14949 end else begin D.Step(14902); goto B14902 end;
  B14902:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+12)] := v6;
    D.ResultWord(1);
    PC := 14920;
    D.Enter(27,D.Frame^);
    Exit;
  B14920:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    D.Words[D.Check(Int64(v2)+3)] := v4;
    v5 := D.Words[D.Global(7)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(14938); goto B14938 end else begin D.Step(14930); goto B14930 end;
  B14930:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    PC := 14937;
    D.Invoke(D.Target(7),6);
    Exit;
  B14937:
    D.ReturnFrame();
    Exit;
  B14938:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v4);
    PC := 14948;
    D.Invoke(D.Target(7),9);
    Exit;
  B14948:
    D.ReturnFrame();
    Exit;
  B14949:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 14951;
    D.Enter(4,D.Frame^);
    Exit;
  B14951:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.ExternalWord(D.Target(8),9);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(8),10);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Cardinal(v5) shl (2 and 31));
    v8 := LongInt(Int64(v3) + (v7));
    D.ResultWord(v2);
    D.ResultWord(v8);
    PC := 14971;
    D.Invoke(D.Target(8),11);
    Exit;
  B14971:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 <> 4);
    if v8=0 then begin D.Step(15000); goto B15000 end else begin D.Step(14990); goto B14990 end;
  B14990:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 15000;
    D.Enter(1,D.Frame^);
    Exit;
  B15000:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B15001, B15013, B15020, B15022, B15032, B15038, B15043, B15052, B15076, B15082, B15087, B15091, B15094, B15104, B15109, B15113, B15115, B15125, B15154;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      15001: goto B15001;
      15013: goto B15013;
      15020: goto B15020;
      15022: goto B15022;
      15032: goto B15032;
      15038: goto B15038;
      15043: goto B15043;
      15052: goto B15052;
      15076: goto B15076;
      15082: goto B15082;
      15087: goto B15087;
      15091: goto B15091;
      15094: goto B15094;
      15104: goto B15104;
      15109: goto B15109;
      15113: goto B15113;
      15115: goto B15115;
      15125: goto B15125;
      15154: goto B15154;
    else D.Trap('invalid continuation') end;
  B15001:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(15020); goto B15020 end end else begin D.Step(15013); goto B15013 end;
  B15013:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 5);
    D.ResultWord(v4);
    begin D.Step(15020); goto B15020 end;
  B15020:
    v1 := D.Argument();
    if v1=0 then begin D.Step(15032); goto B15032 end else begin D.Step(15022); goto B15022 end;
  B15022:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+1199;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 15032;
    D.Enter(1,D.Frame^);
    Exit;
  B15032:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(15038); goto B15038 end;
  B15038:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(15052); goto B15052 end else begin D.Step(15043); goto B15043 end;
  B15043:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(15038); goto B15038 end;
  B15052:
    v1 := D.ExternalWord(D.Target(8),19);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(8),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v4));
    v7 := LongInt(Int64(v1) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 15076;
    D.Invoke(D.Target(4),10);
    Exit;
  B15076:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(15082); goto B15082 end;
  B15082:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(15154); goto B15154 end else begin D.Step(15087); goto B15087 end;
  B15087:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 15091;
    D.Enter(9,D.Frame^);
    Exit;
  B15091:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(15104); goto B15104 end else begin D.Step(15094); goto B15094 end;
  B15094:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+1205;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 15104;
    D.Enter(1,D.Frame^);
    Exit;
  B15104:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(15113); goto B15113 end end else begin D.Step(15109); goto B15109 end;
  B15109:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 255);
    D.ResultWord(v2);
    begin D.Step(15113); goto B15113 end;
  B15113:
    v1 := D.Argument();
    if v1=0 then begin D.Step(15125); goto B15125 end else begin D.Step(15115); goto B15115 end;
  B15115:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+1210;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 15125;
    D.Enter(1,D.Frame^);
    Exit;
  B15125:
    v1 := D.ExternalWord(D.Target(8),19);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(8),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v4));
    v7 := LongInt(Int64(v1) + (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Check(v7);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v10,v8)] := Byte(v11);
    v12 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.Words[D.Check(D.Frame^+6)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+3)];
    D.Words[D.Check(D.Frame^+6)] := v14;
    begin D.Step(15082); goto B15082 end;
  B15154:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B15155, B15164, B15167, B15177, B15181, B15190;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      15155: goto B15155;
      15164: goto B15164;
      15167: goto B15167;
      15177: goto B15177;
      15181: goto B15181;
      15190: goto B15190;
    else D.Trap('invalid continuation') end;
  B15155:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 15164;
    D.Enter(9,D.Frame^);
    Exit;
  B15164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(15177); goto B15177 end else begin D.Step(15167); goto B15167 end;
  B15167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+1216;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 15177;
    D.Enter(1,D.Frame^);
    Exit;
  B15177:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15190); goto B15190 end else begin D.Step(15181); goto B15181 end;
  B15181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+1224;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 15190;
    D.Enter(1,D.Frame^);
    Exit;
  B15190:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B15191, B15205, B15210, B15212, B15218, B15222, B15228, B15231, B15236, B15238, B15243, B15245, B15250, B15252, B15265, B15270;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      15191: goto B15191;
      15205: goto B15205;
      15210: goto B15210;
      15212: goto B15212;
      15218: goto B15218;
      15222: goto B15222;
      15228: goto B15228;
      15231: goto B15231;
      15236: goto B15236;
      15238: goto B15238;
      15243: goto B15243;
      15245: goto B15245;
      15250: goto B15250;
      15252: goto B15252;
      15265: goto B15265;
      15270: goto B15270;
    else D.Trap('invalid continuation') end;
  B15191:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+1233;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(15212); goto B15212 end else begin D.Step(15205); goto B15205 end;
  B15205:
    D.ResultWord(71);
    PC := 15210;
    D.Invoke(D.Target(7),4);
    Exit;
  B15210:
    begin D.Step(15265); goto B15265 end;
  B15212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 15218;
    D.Enter(9,D.Frame^);
    Exit;
  B15218:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 15222;
    D.Enter(19,D.Frame^);
    Exit;
  B15222:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(15252); goto B15252 end else begin D.Step(15228); goto B15228 end;
  B15228:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B15231:
    D.ResultWord(71);
    PC := 15236;
    D.Invoke(D.Target(7),4);
    Exit;
  B15236:
    begin D.Step(15265); goto B15265 end;
  B15238:
    D.ResultWord(77);
    PC := 15243;
    D.Invoke(D.Target(7),4);
    Exit;
  B15243:
    begin D.Step(15265); goto B15265 end;
  B15245:
    D.ResultWord(80);
    PC := 15250;
    D.Invoke(D.Target(7),4);
    Exit;
  B15250:
    begin D.Step(15265); goto B15265 end;
  B15252:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Pool()+1228;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 15265;
    D.Enter(1,D.Frame^);
    Exit;
  B15265:
    D.ResultWord(132);
    PC := 15270;
    D.Invoke(D.Target(7),3);
    Exit;
  B15270:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B15271, B15279, B15281, B15289, B15292, B15299, B15304, B15306, B15315, B15319, B15324, B15331;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      15271: goto B15271;
      15279: goto B15279;
      15281: goto B15281;
      15289: goto B15289;
      15292: goto B15292;
      15299: goto B15299;
      15304: goto B15304;
      15306: goto B15306;
      15315: goto B15315;
      15319: goto B15319;
      15324: goto B15324;
      15331: goto B15331;
    else D.Trap('invalid continuation') end;
  B15271:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    PC := 15279;
    D.Enter(2,D.Frame^);
    Exit;
  B15279:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 15281;
    D.Enter(2,D.Frame^);
    Exit;
  B15281:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 15289;
    D.Enter(71,D.Frame^);
    Exit;
  B15289:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 15292;
    D.Enter(23,D.Frame^);
    Exit;
  B15292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(15306); goto B15306 end else begin D.Step(15299); goto B15299 end;
  B15299:
    D.ResultWord(72);
    PC := 15304;
    D.Invoke(D.Target(7),4);
    Exit;
  B15304:
    begin D.Step(15319); goto B15319 end;
  B15306:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Token(0,9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 15315;
    D.Enter(7,D.Frame^);
    Exit;
  B15315:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 15319;
    D.Enter(20,D.Frame^);
    Exit;
  B15319:
    D.ResultWord(132);
    PC := 15324;
    D.Invoke(D.Target(7),3);
    Exit;
  B15324:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 15331;
    D.Enter(23,D.Frame^);
    Exit;
  B15331:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B15332, B15354, B15357, B15360, B15362, B15368, B15372, B15375, B15377, B15381, B15386, B15389, B15395, B15398, B15400, B15402, B15404, B15407, B15408, B15412, B15417, B15420, B15426, B15429, B15431, B15434, B15436, B15439, B15441, B15444, B15446, B15450, B15452, B15455, B15457, B15460, B15462, B15465, B15467, B15470, B15472, B15476, B15478, B15482, B15484, B15488, B15490, B15494, B15496, B15499, B15501, B15504, B15506, B15514, B15517, B15519, B15522, B15524, B15527, B15529, B15532, B15534, B15537, B15539, B15542, B15544, B15545, B15555, B15560, B15563, B15570, B15580;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      15332: goto B15332;
      15354: goto B15354;
      15357: goto B15357;
      15360: goto B15360;
      15362: goto B15362;
      15368: goto B15368;
      15372: goto B15372;
      15375: goto B15375;
      15377: goto B15377;
      15381: goto B15381;
      15386: goto B15386;
      15389: goto B15389;
      15395: goto B15395;
      15398: goto B15398;
      15400: goto B15400;
      15402: goto B15402;
      15404: goto B15404;
      15407: goto B15407;
      15408: goto B15408;
      15412: goto B15412;
      15417: goto B15417;
      15420: goto B15420;
      15426: goto B15426;
      15429: goto B15429;
      15431: goto B15431;
      15434: goto B15434;
      15436: goto B15436;
      15439: goto B15439;
      15441: goto B15441;
      15444: goto B15444;
      15446: goto B15446;
      15450: goto B15450;
      15452: goto B15452;
      15455: goto B15455;
      15457: goto B15457;
      15460: goto B15460;
      15462: goto B15462;
      15465: goto B15465;
      15467: goto B15467;
      15470: goto B15470;
      15472: goto B15472;
      15476: goto B15476;
      15478: goto B15478;
      15482: goto B15482;
      15484: goto B15484;
      15488: goto B15488;
      15490: goto B15490;
      15494: goto B15494;
      15496: goto B15496;
      15499: goto B15499;
      15501: goto B15501;
      15504: goto B15504;
      15506: goto B15506;
      15514: goto B15514;
      15517: goto B15517;
      15519: goto B15519;
      15522: goto B15522;
      15524: goto B15524;
      15527: goto B15527;
      15529: goto B15529;
      15532: goto B15532;
      15534: goto B15534;
      15537: goto B15537;
      15539: goto B15539;
      15542: goto B15542;
      15544: goto B15544;
      15545: goto B15545;
      15555: goto B15555;
      15560: goto B15560;
      15563: goto B15563;
      15570: goto B15570;
      15580: goto B15580;
    else D.Trap('invalid continuation') end;
  B15332:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+1236;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Global(6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := Ord((v7>=0) and (v7<=91));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(15544); goto B15544 end else begin D.Step(15354); goto B15354 end;
  B15354:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B15357:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15360;
    D.Enter(74,D.Frame^);
    Exit;
  B15360:
    begin D.Step(15555); goto B15555 end;
  B15362:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.SaveValues();
    PC := 15368;
    D.Invoke(D.Target(8),8);
    Exit;
  B15368:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    begin D.Step(15555); goto B15555 end;
  B15372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15375;
    D.Enter(94,D.Frame^);
    Exit;
  B15375:
    begin D.Step(15555); goto B15555 end;
  B15377:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(15381); goto B15381 end;
  B15381:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(15555); goto B15555 end else begin D.Step(15386); goto B15386 end;
  B15386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15389;
    D.Enter(72,D.Frame^);
    Exit;
  B15389:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(15381); goto B15381 end;
  B15395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15398;
    D.Enter(68,D.Frame^);
    Exit;
  B15398:
    begin D.Step(15555); goto B15555 end;
  B15400:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15402;
    D.Enter(15,D.Frame^);
    Exit;
  B15402:
    begin D.Step(15555); goto B15555 end;
  B15404:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15407;
    D.Enter(69,D.Frame^);
    Exit;
  B15407:
    D.ReturnFrame();
    Exit;
  B15408:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(15412); goto B15412 end;
  B15412:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(15555); goto B15555 end else begin D.Step(15417); goto B15417 end;
  B15417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15420;
    D.Enter(72,D.Frame^);
    Exit;
  B15420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(15412); goto B15412 end;
  B15426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15429;
    D.Enter(92,D.Frame^);
    Exit;
  B15429:
    begin D.Step(15555); goto B15555 end;
  B15431:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15434;
    D.Enter(76,D.Frame^);
    Exit;
  B15434:
    begin D.Step(15555); goto B15555 end;
  B15436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15439;
    D.Enter(76,D.Frame^);
    Exit;
  B15439:
    begin D.Step(15555); goto B15555 end;
  B15441:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15444;
    D.Enter(75,D.Frame^);
    Exit;
  B15444:
    begin D.Step(15555); goto B15555 end;
  B15446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 15450;
    D.Enter(44,D.Frame^);
    Exit;
  B15450:
    begin D.Step(15555); goto B15555 end;
  B15452:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15455;
    D.Enter(73,D.Frame^);
    Exit;
  B15455:
    begin D.Step(15555); goto B15555 end;
  B15457:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15460;
    D.Enter(87,D.Frame^);
    Exit;
  B15460:
    begin D.Step(15555); goto B15555 end;
  B15462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15465;
    D.Enter(84,D.Frame^);
    Exit;
  B15465:
    begin D.Step(15555); goto B15555 end;
  B15467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15470;
    D.Enter(86,D.Frame^);
    Exit;
  B15470:
    begin D.Step(15555); goto B15555 end;
  B15472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 15476;
    D.Enter(70,D.Frame^);
    Exit;
  B15476:
    begin D.Step(15555); goto B15555 end;
  B15478:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 15482;
    D.Enter(70,D.Frame^);
    Exit;
  B15482:
    begin D.Step(15555); goto B15555 end;
  B15484:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 15488;
    D.Enter(85,D.Frame^);
    Exit;
  B15488:
    begin D.Step(15555); goto B15555 end;
  B15490:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 15494;
    D.Enter(85,D.Frame^);
    Exit;
  B15494:
    begin D.Step(15555); goto B15555 end;
  B15496:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15499;
    D.Enter(90,D.Frame^);
    Exit;
  B15499:
    begin D.Step(15555); goto B15555 end;
  B15501:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15504;
    D.Enter(90,D.Frame^);
    Exit;
  B15504:
    begin D.Step(15555); goto B15555 end;
  B15506:
    v1 := D.Words[D.Global(5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v3;
    begin D.Step(15555); goto B15555 end;
  B15514:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15517;
    D.Enter(93,D.Frame^);
    Exit;
  B15517:
    begin D.Step(15555); goto B15555 end;
  B15519:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15522;
    D.Enter(95,D.Frame^);
    Exit;
  B15522:
    begin D.Step(15555); goto B15555 end;
  B15524:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15527;
    D.Enter(96,D.Frame^);
    Exit;
  B15527:
    begin D.Step(15555); goto B15555 end;
  B15529:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15532;
    D.Enter(46,D.Frame^);
    Exit;
  B15532:
    begin D.Step(15555); goto B15555 end;
  B15534:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15537;
    D.Enter(47,D.Frame^);
    Exit;
  B15537:
    begin D.Step(15555); goto B15555 end;
  B15539:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15542;
    D.Enter(48,D.Frame^);
    Exit;
  B15542:
    begin D.Step(15555); goto B15555 end;
  B15544:
    v1 := D.Argument();
    begin D.Step(15545); goto B15545 end;
  B15545:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 15555;
    D.Enter(1,D.Frame^);
    Exit;
  B15555:
    v1 := D.ExternalWord(D.Target(7),5);
    if v1=0 then begin D.Step(15563); goto B15563 end else begin D.Step(15560); goto B15560 end;
  B15560:
    D.Trap('TRAP 72');
    Exit;
  B15563:
    v1 := D.ExternalWord(D.Target(7),6);
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(15580); goto B15580 end else begin D.Step(15570); goto B15570 end;
  B15570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 15580;
    D.Enter(1,D.Frame^);
    Exit;
  B15580:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B15581, B15587, B15588, B15595, B15624, B15628, B15630, B15635, B15639, B15644, B15646, B15651, B15655, B15660, B15665, B15667, B15672, B15685, B15693, B15698, B15701;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      15581: goto B15581;
      15587: goto B15587;
      15588: goto B15588;
      15595: goto B15595;
      15624: goto B15624;
      15628: goto B15628;
      15630: goto B15630;
      15635: goto B15635;
      15639: goto B15639;
      15644: goto B15644;
      15646: goto B15646;
      15651: goto B15651;
      15655: goto B15655;
      15660: goto B15660;
      15665: goto B15665;
      15667: goto B15667;
      15672: goto B15672;
      15685: goto B15685;
      15693: goto B15693;
      15698: goto B15698;
      15701: goto B15701;
    else D.Trap('invalid continuation') end;
  B15581:
    D.Reserve(2);
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15588); goto B15588 end else begin D.Step(15587); goto B15587 end;
  B15587:
    D.ReturnFrame();
    Exit;
  B15588:
    v1 := D.Words[D.Global(4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    PC := 15595;
    D.Enter(25,D.Frame^);
    Exit;
  B15595:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(8),11);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Global(4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(8),12);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Cardinal(v5) shl (2 and 31));
    v8 := LongInt(Int64(v2) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) - (4));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(7),5)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := Ord(v12=0);
    if v13=0 then begin D.Step(15630); goto B15630 end else begin D.Step(15624); goto B15624 end;
  B15624:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 15628;
    D.Invoke(D.Target(7),26);
    Exit;
  B15628:
    begin D.Step(15693); goto B15693 end;
  B15630:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(15646); goto B15646 end else begin D.Step(15635); goto B15635 end;
  B15635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 15639;
    D.Invoke(D.Target(7),26);
    Exit;
  B15639:
    D.ResultWord(52);
    PC := 15644;
    D.Invoke(D.Target(7),3);
    Exit;
  B15644:
    begin D.Step(15693); goto B15693 end;
  B15646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(15667); goto B15667 end else begin D.Step(15651); goto B15651 end;
  B15651:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 15655;
    D.Invoke(D.Target(7),26);
    Exit;
  B15655:
    D.ResultWord(52);
    PC := 15660;
    D.Invoke(D.Target(7),3);
    Exit;
  B15660:
    D.ResultWord(53);
    PC := 15665;
    D.Invoke(D.Target(7),3);
    Exit;
  B15665:
    begin D.Step(15693); goto B15693 end;
  B15667:
    D.ResultWord(179);
    PC := 15672;
    D.Invoke(D.Target(7),3);
    Exit;
  B15672:
    D.Words[D.ExternalAddress(D.Target(7),5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(15693); goto B15693 end else begin D.Step(15685); goto B15685 end;
  B15685:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v4);
    PC := 15693;
    D.Invoke(D.Target(7),26);
    Exit;
  B15693:
    v1 := D.ExternalWord(D.Target(7),5);
    if v1=0 then begin D.Step(15701); goto B15701 end else begin D.Step(15698); goto B15698 end;
  B15698:
    D.Trap('TRAP 72');
    Exit;
  B15701:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B15702, B15712, B15720, B15729, B15731, B15740, B15744, B15748;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      15702: goto B15702;
      15712: goto B15712;
      15720: goto B15720;
      15729: goto B15729;
      15731: goto B15731;
      15740: goto B15740;
      15744: goto B15744;
      15748: goto B15748;
    else D.Trap('invalid continuation') end;
  B15702:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v4);
    PC := 15712;
    D.Invoke(D.Target(7),19);
    Exit;
  B15712:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    if v3=0 then begin D.Step(15731); goto B15731 end else begin D.Step(15720); goto B15720 end;
  B15720:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Token(0,14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 15729;
    D.Enter(6,D.Frame^);
    Exit;
  B15729:
    begin D.Step(15740); goto B15740 end;
  B15731:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Token(0,37);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 15740;
    D.Enter(6,D.Frame^);
    Exit;
  B15740:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 15744;
    D.Enter(19,D.Frame^);
    Exit;
  B15744:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 15748;
    D.Enter(36,D.Frame^);
    Exit;
  B15748:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine98;
  label B15749, B15759, B15760, B15768, B15774, B15781, B15784, B15787, B15796, B15806, B15808, B15817, B15826, B15829, B15831, B15854, B15861, B15865, B15869, B15874, B15878, B15880, B15884, B15889, B15894, B15898, B15903, B15907, B15911, B15916, B15918, B15937, B15958, B15965, B15969, B15976, B15981, B15991, B15996, B16000, B16002, B16009, B16014, B16024, B16029, B16034, B16038, B16043, B16047, B16054, B16059, B16066, B16071, B16074;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      15749: goto B15749;
      15759: goto B15759;
      15760: goto B15760;
      15768: goto B15768;
      15774: goto B15774;
      15781: goto B15781;
      15784: goto B15784;
      15787: goto B15787;
      15796: goto B15796;
      15806: goto B15806;
      15808: goto B15808;
      15817: goto B15817;
      15826: goto B15826;
      15829: goto B15829;
      15831: goto B15831;
      15854: goto B15854;
      15861: goto B15861;
      15865: goto B15865;
      15869: goto B15869;
      15874: goto B15874;
      15878: goto B15878;
      15880: goto B15880;
      15884: goto B15884;
      15889: goto B15889;
      15894: goto B15894;
      15898: goto B15898;
      15903: goto B15903;
      15907: goto B15907;
      15911: goto B15911;
      15916: goto B15916;
      15918: goto B15918;
      15937: goto B15937;
      15958: goto B15958;
      15965: goto B15965;
      15969: goto B15969;
      15976: goto B15976;
      15981: goto B15981;
      15991: goto B15991;
      15996: goto B15996;
      16000: goto B16000;
      16002: goto B16002;
      16009: goto B16009;
      16014: goto B16014;
      16024: goto B16024;
      16029: goto B16029;
      16034: goto B16034;
      16038: goto B16038;
      16043: goto B16043;
      16047: goto B16047;
      16054: goto B16054;
      16059: goto B16059;
      16066: goto B16066;
      16071: goto B16071;
      16074: goto B16074;
    else D.Trap('invalid continuation') end;
  B15749:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15760); goto B15760 end else begin D.Step(15759); goto B15759 end;
  B15759:
    D.ReturnFrame();
    Exit;
  B15760:
    v1 := D.Words[D.Global(4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(15768); goto B15768 end;
  B15768:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(16066); goto B16066 end else begin D.Step(15774); goto B15774 end;
  B15774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 6);
    if v3=0 then begin D.Step(15787); goto B15787 end else begin D.Step(15781); goto B15781 end;
  B15781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 15784;
    D.Enter(72,D.Frame^);
    Exit;
  B15784:
    begin D.Step(16059); goto B16059 end;
  B15787:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(15808); goto B15808 end else begin D.Step(15796); goto B15796 end;
  B15796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+3;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 15806;
    D.Enter(1,D.Frame^);
    Exit;
  B15806:
    begin D.Step(16059); goto B16059 end;
  B15808:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(16059); goto B16059 end else begin D.Step(15817); goto B15817 end;
  B15817:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(16059); goto B16059 end else begin D.Step(15826); goto B15826 end;
  B15826:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 15829;
    D.Enter(30,D.Frame^);
    Exit;
  B15829:
    v1 := D.Argument();
    if v1=0 then begin D.Step(15918); goto B15918 end else begin D.Step(15831); goto B15831 end;
  B15831:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := SarLongInt(v7,5 and 31);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(15880); goto B15880 end else begin D.Step(15854); goto B15854 end;
  B15854:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(15880); goto B15880 end else begin D.Step(15861); goto B15861 end;
  B15861:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 15865;
    D.Invoke(D.Target(7),19);
    Exit;
  B15865:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 15869;
    D.Enter(99,D.Frame^);
    Exit;
  B15869:
    D.ResultWord(183);
    PC := 15874;
    D.Invoke(D.Target(7),3);
    Exit;
  B15874:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 15878;
    D.Invoke(D.Target(7),2);
    Exit;
  B15878:
    begin D.Step(16059); goto B16059 end;
  B15880:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 15884;
    D.Enter(99,D.Frame^);
    Exit;
  B15884:
    D.ResultWord(200);
    PC := 15889;
    D.Invoke(D.Target(7),3);
    Exit;
  B15889:
    D.ResultWord(181);
    PC := 15894;
    D.Invoke(D.Target(7),3);
    Exit;
  B15894:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 15898;
    D.Invoke(D.Target(7),19);
    Exit;
  B15898:
    D.ResultWord(240);
    PC := 15903;
    D.Invoke(D.Target(7),3);
    Exit;
  B15903:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 15907;
    D.Invoke(D.Target(7),9);
    Exit;
  B15907:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 15911;
    D.Enter(99,D.Frame^);
    Exit;
  B15911:
    D.ResultWord(192);
    PC := 15916;
    D.Invoke(D.Target(7),3);
    Exit;
  B15916:
    begin D.Step(16059); goto B16059 end;
  B15918:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 1);
    if v8=0 then begin D.Step(16059); goto B16059 end else begin D.Step(15937); goto B15937 end;
  B15937:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(16002); goto B16002 end else begin D.Step(15958); goto B15958 end;
  B15958:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(16002); goto B16002 end else begin D.Step(15965); goto B15965 end;
  B15965:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 15969;
    D.Invoke(D.Target(7),19);
    Exit;
  B15969:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Token(0,13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 15976;
    D.Enter(7,D.Frame^);
    Exit;
  B15976:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(15991); goto B15991 end else begin D.Step(15981); goto B15981 end;
  B15981:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 15991;
    D.Enter(1,D.Frame^);
    Exit;
  B15991:
    D.ResultWord(183);
    PC := 15996;
    D.Invoke(D.Target(7),3);
    Exit;
  B15996:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 16000;
    D.Invoke(D.Target(7),2);
    Exit;
  B16000:
    begin D.Step(16059); goto B16059 end;
  B16002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Token(0,13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 16009;
    D.Enter(7,D.Frame^);
    Exit;
  B16009:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(16024); goto B16024 end else begin D.Step(16014); goto B16014 end;
  B16014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 16024;
    D.Enter(1,D.Frame^);
    Exit;
  B16024:
    D.ResultWord(200);
    PC := 16029;
    D.Invoke(D.Target(7),3);
    Exit;
  B16029:
    D.ResultWord(181);
    PC := 16034;
    D.Invoke(D.Target(7),3);
    Exit;
  B16034:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 16038;
    D.Invoke(D.Target(7),19);
    Exit;
  B16038:
    D.ResultWord(240);
    PC := 16043;
    D.Invoke(D.Target(7),3);
    Exit;
  B16043:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 16047;
    D.Invoke(D.Target(7),9);
    Exit;
  B16047:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Token(0,13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 16054;
    D.Enter(7,D.Frame^);
    Exit;
  B16054:
    D.ResultWord(192);
    PC := 16059;
    D.Invoke(D.Target(7),3);
    Exit;
  B16059:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(15768); goto B15768 end;
  B16066:
    v1 := D.ExternalWord(D.Target(7),5);
    if v1=0 then begin D.Step(16074); goto B16074 end else begin D.Step(16071); goto B16071 end;
  B16071:
    D.Trap('TRAP 72');
    Exit;
  B16074:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine100;
  label B16075, B16087, B16090, B16094, B16099, B16102, B16108, B16112, B16113, B16117, B16122, B16126, B16128, B16132, B16137, B16142, B16149, B16152, B16161, B16164, B16175, B16180, B16185, B16190;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      16075: goto B16075;
      16087: goto B16087;
      16090: goto B16090;
      16094: goto B16094;
      16099: goto B16099;
      16102: goto B16102;
      16108: goto B16108;
      16112: goto B16112;
      16113: goto B16113;
      16117: goto B16117;
      16122: goto B16122;
      16126: goto B16126;
      16128: goto B16128;
      16132: goto B16132;
      16137: goto B16137;
      16142: goto B16142;
      16149: goto B16149;
      16152: goto B16152;
      16161: goto B16161;
      16164: goto B16164;
      16175: goto B16175;
      16180: goto B16180;
      16185: goto B16185;
      16190: goto B16190;
    else D.Trap('invalid continuation') end;
  B16075:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 70);
    if v3=0 then begin D.Step(16090); goto B16090 end else begin D.Step(16087); goto B16087 end;
  B16087:
    D.Trap('TRAP 72');
    Exit;
  B16090:
    v1 := D.Words[D.Global(4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(16094); goto B16094 end;
  B16094:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(16108); goto B16108 end else begin D.Step(16099); goto B16099 end;
  B16099:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 16102;
    D.Enter(72,D.Frame^);
    Exit;
  B16102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(16094); goto B16094 end;
  B16108:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(16113); goto B16113 end else begin D.Step(16112); goto B16112 end;
  B16112:
    D.ReturnFrame();
    Exit;
  B16113:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(16142); goto B16142 end else begin D.Step(16117); goto B16117 end;
  B16117:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(16128); goto B16128 end else begin D.Step(16122); goto B16122 end;
  B16122:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 16126;
    D.Invoke(D.Target(7),15);
    Exit;
  B16126:
    begin D.Step(16132); goto B16132 end;
  B16128:
    D.ResultWord(0);
    PC := 16132;
    D.Invoke(D.Target(7),3);
    Exit;
  B16132:
    D.ResultWord(202);
    PC := 16137;
    D.Invoke(D.Target(7),3);
    Exit;
  B16137:
    D.Words[D.ExternalAddress(D.Target(7),5)] := 0;
    D.ReturnFrame();
    Exit;
  B16142:
    v1 := D.Words[D.Global(4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(16152); goto B16152 end else begin D.Step(16149); goto B16149 end;
  B16149:
    D.Trap('TRAP 72');
    Exit;
  B16152:
    v1 := D.Words[D.Global(4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(16164); goto B16164 end else begin D.Step(16161); goto B16161 end;
  B16161:
    D.Trap('TRAP 72');
    Exit;
  B16164:
    v1 := D.Words[D.Global(4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(16185); goto B16185 end else begin D.Step(16175); goto B16175 end;
  B16175:
    D.ResultWord(70);
    PC := 16180;
    D.Invoke(D.Target(7),4);
    Exit;
  B16180:
    D.ResultWord(132);
    PC := 16185;
    D.Invoke(D.Target(7),3);
    Exit;
  B16185:
    D.ResultWord(202);
    PC := 16190;
    D.Invoke(D.Target(7),3);
    Exit;
  B16190:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B16191, B16202, B16205, B16213, B16216, B16226, B16230, B16239, B16242, B16251, B16254, B16266, B16269, B16287, B16303, B16307, B16309, B16310, B16314, B16316, B16318, B16324;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      16191: goto B16191;
      16202: goto B16202;
      16205: goto B16205;
      16213: goto B16213;
      16216: goto B16216;
      16226: goto B16226;
      16230: goto B16230;
      16239: goto B16239;
      16242: goto B16242;
      16251: goto B16251;
      16254: goto B16254;
      16266: goto B16266;
      16269: goto B16269;
      16287: goto B16287;
      16303: goto B16303;
      16307: goto B16307;
      16309: goto B16309;
      16310: goto B16310;
      16314: goto B16314;
      16316: goto B16316;
      16318: goto B16318;
      16324: goto B16324;
    else D.Trap('invalid continuation') end;
  B16191:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(16205); goto B16205 end else begin D.Step(16202); goto B16202 end;
  B16202:
    D.Trap('TRAP 72');
    Exit;
  B16205:
    v1 := D.Words[D.Global(4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 70);
    if v3=0 then begin D.Step(16216); goto B16216 end else begin D.Step(16213); goto B16213 end;
  B16213:
    D.Trap('TRAP 72');
    Exit;
  B16216:
    v1 := D.Words[D.Global(4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 69);
    if v4=0 then begin D.Step(16230); goto B16230 end else begin D.Step(16226); goto B16226 end;
  B16226:
    D.Words[D.Global(7)] := 0;
    begin D.Step(16287); goto B16287 end;
  B16230:
    v1 := D.Words[D.Global(4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(16242); goto B16242 end else begin D.Step(16239); goto B16239 end;
  B16239:
    D.Trap('TRAP 72');
    Exit;
  B16242:
    v1 := D.Words[D.Global(4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(16254); goto B16254 end else begin D.Step(16251); goto B16251 end;
  B16251:
    D.Trap('TRAP 72');
    Exit;
  B16254:
    v1 := D.Words[D.Global(4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 26);
    if v5=0 then begin D.Step(16269); goto B16269 end else begin D.Step(16266); goto B16266 end;
  B16266:
    D.Trap('TRAP 72');
    Exit;
  B16269:
    v1 := D.ExternalWord(D.Target(8),11);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(8),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Global(7)] := v8;
    begin D.Step(16287); goto B16287 end;
  B16287:
    D.Words[D.Global(6)] := 0;
    D.Words[D.ExternalAddress(D.Target(7),5)] := 0;
    D.Words[D.ExternalAddress(D.Target(7),6)] := 0;
    D.Words[D.Global(8)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(9)] := v1;
    PC := 16303;
    D.Enter(2,D.Frame^);
    Exit;
  B16303:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    PC := 16307;
    D.Enter(23,D.Frame^);
    Exit;
  B16307:
    PC := 16309;
    D.Enter(100,D.Frame^);
    Exit;
  B16309:
    PC := 16310;
    D.Enter(2,D.Frame^);
    Exit;
  B16310:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    PC := 16314;
    D.Enter(23,D.Frame^);
    Exit;
  B16314:
    PC := 16316;
    D.Enter(97,D.Frame^);
    Exit;
  B16316:
    PC := 16318;
    D.Enter(98,D.Frame^);
    Exit;
  B16318:
    v1 := D.Words[D.Global(8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    PC := 16324;
    D.Enter(22,D.Frame^);
    Exit;
  B16324:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B16326;
  begin
    case PC of
      16326: goto B16326;
    else D.Trap('invalid continuation') end;
  B16326:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    404..404: Routine3;
    454..454: Routine4;
    530..604: Routine1;
    605..625: Routine17;
    632..681: Routine18;
    682..697: Routine19;
    698..715: Routine20;
    716..727: Routine2;
    796..807: Routine21;
    844..859: Routine22;
    860..863: Routine23;
    872..986: Routine6;
    987..1009: Routine7;
    1010..1026: Routine8;
    1027..1124: Routine24;
    1126..1282: Routine25;
    1284..1489: Routine26;
    1494..1540: Routine27;
    1542..1630: Routine5;
    1631..1715: Routine28;
    1717..1747: Routine29;
    1748..1778: Routine30;
    1779..1791: Routine31;
    1792..1850: Routine32;
    1854..1979: Routine11;
    1980..2147: Routine12;
    2148..2214: Routine33;
    2215..2356: Routine34;
    2357..2675: Routine35;
    2676..2783: Routine36;
    2784..3009: Routine13;
    3010..3044: Routine37;
    3045..3447: Routine14;
    3448..3618: Routine40;
    3619..3714: Routine42;
    3715..3948: Routine41;
    3949..4161: Routine39;
    4162..4503: Routine45;
    4504..4853: Routine44;
    4854..5177: Routine46;
    5178..5383: Routine47;
    5384..5641: Routine48;
    5642..6119: Routine49;
    6129..6204: Routine49_1;
    6210..6252: Routine50;
    6253..6753: Routine51;
    6758..6770: Routine51_1;
    6776..7187: Routine52;
    7193..7368: Routine53;
    7369..7431: Routine54;
    7432..7531: Routine55;
    7537..7687: Routine56;
    7693..8124: Routine57;
    8130..8297: Routine58;
    8303..8769: Routine59;
    8775..8962: Routine60;
    8963..9053: Routine61;
    9059..9149: Routine62;
    9155..9242: Routine63;
    9295..9346: Routine10;
    9347..9416: Routine43;
    9417..9769: Routine64;
    9770..9827: Routine65;
    9828..9864: Routine66;
    9865..9899: Routine67;
    9900..10409: Routine9;
    10410..10541: Routine9_1;
    10542..10906: Routine15;
    10907..11327: Routine68;
    11328..11384: Routine69;
    11385..11642: Routine70;
    11643..11829: Routine71;
    11830..11907: Routine73;
    11908..11959: Routine74;
    11964..12321: Routine75;
    12322..12416: Routine77;
    12422..12469: Routine79;
    12470..12561: Routine78;
    12562..12581: Routine76;
    12582..12628: Routine80;
    12634..12676: Routine82;
    12677..12763: Routine81;
    12764..12789: Routine38;
    12790..13346: Routine83;
    13351..13600: Routine83_1;
    13601..13769: Routine84;
    13774..13866: Routine85;
    13867..13914: Routine86;
    13915..14206: Routine88;
    14207..14320: Routine89;
    14321..14654: Routine87;
    14655..14724: Routine91;
    14725..14774: Routine90;
    14775..15000: Routine92;
    15001..15154: Routine93;
    15155..15190: Routine94;
    15191..15270: Routine95;
    15271..15331: Routine96;
    15332..15580: Routine72;
    15581..15701: Routine97;
    15702..15748: Routine99;
    15749..16074: Routine98;
    16075..16190: Routine100;
    16191..16324: Routine16;
    16326..16326: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

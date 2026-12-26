unit ExAot271_pwb;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from pwb/pwb.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init271(var Image: TCodeModule);
procedure Run271(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init271(var Image: TCodeModule);
  const DataBytes: array[0..4235] of Byte = (
    112,119,98,0,80,87,66,32,118,48,46,48,57,49,0,0,111,112,101,110,0,0,0,0,207,212,203,210,0,0,0,0,
    101,120,105,116,0,0,0,0,211,212,207,208,0,0,0,0,110,101,119,0,206,207,215,0,70,105,108,101,115,0,0,0,
    230,193,202,204,217,32,70,0,79,112,101,110,0,0,0,0,239,212,203,210,217,212,216,32,91,79,93,0,83,97,118,101,
    0,0,0,0,243,207,200,210,193,206,201,212,216,32,91,83,93,0,0,0,83,97,118,101,32,65,115,0,243,207,200,210,
    193,206,201,212,216,32,203,193,203,32,32,91,65,93,0,0,82,101,110,97,109,101,0,0,240,197,210,197,201,205,197,206,
    207,215,193,212,216,32,91,82,93,0,0,0,78,101,119,0,238,207,215,217,202,32,91,78,93,0,0,0,67,108,101,97,
    114,0,0,0,240,207,222,201,211,212,201,212,216,32,91,67,93,0,0,0,81,117,105,116,0,0,0,0,247,217,200,207,
    196,32,91,81,93,0,0,0,69,100,105,116,0,0,0,0,242,197,196,32,69,0,0,0,83,101,116,117,112,0,0,0,
    245,211,212,32,83,0,0,0,78,32,101,32,119,0,0,0,238,32,207,32,215,32,217,32,202,0,0,0,85,32,110,32,
    116,32,105,32,116,32,108,32,101,32,100,0,238,32,197,32,32,206,32,193,32,218,32,215,32,193,32,206,0,0,0,0,
    121,89,101,115,0,0,0,0,121,228,193,0,110,78,111,0,110,238,197,212,0,0,0,0,13,83,97,118,101,0,0,0,
    13,243,207,200,210,193,206,201,212,216,0,0,110,68,111,110,96,116,32,83,97,118,101,0,110,238,197,32,243,207,200,210,
    193,206,209,212,216,0,0,0,27,69,115,99,97,112,101,0,27,239,212,205,197,206,201,212,216,0,0,0,67,108,111,115,
    101,0,0,0,250,193,203,210,217,212,216,0,37,115,32,91,37,115,93,32,115,104,97,114,101,100,32,119,105,116,104,32,
    111,116,104,101,114,32,119,105,110,100,111,119,0,0,0,0,37,115,32,91,37,115,93,32,210,193,211,208,210,197,196,197,
    204,197,206,207,32,205,197,214,196,213,32,207,203,206,193,205,201,0,0,0,69,110,116,101,114,32,110,101,119,32,110,97,
    109,101,58,32,0,0,0,0,247,215,197,196,201,212,197,32,206,207,215,207,197,32,201,205,209,58,32,0,34,112,119,98,
    46,115,101,116,117,112,34,32,105,108,108,101,103,97,108,32,118,101,114,115,105,111,110,32,111,114,32,115,116,114,117,99,
    116,117,114,101,0,0,0,0,34,112,119,98,46,115,101,116,117,112,34,32,206,197,208,210,193,215,201,204,216,206,193,209,
    32,215,197,210,211,201,209,32,201,204,201,32,211,212,210,213,203,212,213,210,193,32,198,193,202,204,193,0,80,114,101,115,
    115,32,34,111,112,101,110,34,32,111,114,32,34,70,57,34,32,119,104,101,110,32,89,111,117,32,110,101,101,100,32,116,
    111,32,111,112,101,110,32,99,108,111,115,101,100,32,119,105,110,100,111,119,115,0,0,0,238,193,214,205,201,212,197,32,
    34,207,212,203,210,34,32,201,204,201,32,70,57,32,196,204,209,32,207,212,203,210,217,212,201,209,32,218,193,203,210,217,
    212,217,200,32,207,203,207,206,0,0,0,0,89,111,117,32,104,97,118,101,32,110,111,116,104,105,110,103,32,104,101,114,
    101,0,0,0,250,196,197,211,216,32,206,201,222,197,199,207,32,206,197,212,0,0,0,0,67,117,114,114,101,110,116,32,
    109,111,100,101,108,32,119,97,115,32,99,104,97,110,103,101,100,46,32,83,97,118,101,32,105,116,63,46,0,0,0,0,
    238,213,214,206,207,32,211,207,200,210,193,206,201,212,216,63,0,0,0,0,65,108,108,32,99,104,97,110,103,101,115,32,
    105,110,32,34,37,115,34,32,119,105,108,108,32,98,101,32,108,111,115,116,33,32,65,114,101,32,121,111,117,114,32,115,
    117,114,101,63,0,0,0,0,247,211,197,32,201,218,205,197,206,197,206,201,209,32,215,32,34,37,115,34,32,194,213,196,
    213,212,32,208,207,212,197,210,209,206,217,33,32,247,217,32,213,215,197,210,197,206,217,63,0,0,0,0,65,108,108,32,
    99,104,97,110,103,101,115,32,119,105,108,108,32,98,101,32,108,111,115,116,33,32,65,114,101,32,121,111,117,114,32,115,
    117,114,101,63,0,0,0,0,247,211,197,32,201,218,205,197,206,197,206,201,209,32,194,213,196,213,212,32,208,207,212,197,
    210,209,206,217,33,32,247,217,32,213,215,197,210,197,206,217,63,0,0,0,78,111,32,99,104,97,110,103,101,115,33,32,
    87,114,105,116,101,32,34,37,115,34,63,0,238,197,212,32,201,218,205,197,206,197,206,201,202,33,32,247,211,197,32,210,
    193,215,206,207,32,218,193,208,201,211,193,212,216,32,34,37,115,34,63,0,70,105,108,101,32,34,37,115,34,32,97,108,
    114,101,97,100,121,32,101,120,105,115,116,46,32,79,118,101,114,119,114,105,116,101,63,0,230,193,202,204,32,34,37,115,
    34,32,213,214,197,32,211,213,221,197,211,212,215,213,197,212,46,32,247,211,197,32,210,193,215,206,207,32,218,193,208,201,
    211,193,212,216,63,0,0,0,85,32,78,32,78,32,65,32,77,32,69,32,68,0,0,0,225,32,206,32,207,32,206,32,
    201,32,205,0,83,101,108,101,99,116,32,97,32,99,111,114,110,101,114,46,0,0,0,0,239,212,205,197,212,216,212,197,
    32,213,199,207,204,46,0,0,83,101,108,101,99,116,32,97,110,111,116,104,101,114,32,99,111,114,110,101,114,46,0,0,
    239,212,205,197,212,216,212,197,32,196,210,213,199,207,202,32,213,199,207,204,46,0,0,0,210,213,211,0,101,110,103,0,
    115,99,114,111,108,108,32,76,61,37,48,50,100,0,0,0,210,207,204,201,203,32,236,61,37,48,50,100,0,0,0,0,
    115,99,114,111,108,108,32,82,61,37,48,50,100,0,0,0,210,207,204,201,203,32,240,61,37,48,50,100,0,0,0,0,
    115,99,114,111,108,108,32,85,61,37,48,50,100,0,0,0,210,207,204,201,203,32,247,61,37,48,50,100,0,0,0,0,
    115,99,114,111,108,108,32,68,61,37,48,50,100,0,0,0,210,207,204,201,203,32,238,61,37,48,50,100,0,0,0,0,
    112,97,110,32,37,115,0,0,208,193,206,32,37,115,0,0,70,82,65,77,69,0,0,0,242,225,237,235,225,0,0,0,
    76,73,78,69,0,0,0,0,236,233,238,233,241,0,0,0,67,85,82,83,79,82,0,0,235,245,242,243,239,242,0,0,
    76,79,67,65,84,79,82,0,236,239,235,225,244,239,242,0,37,37,115,0,0,0,0,0,37,115,58,32,37,37,115,0,
    37,46,46,49,115,0,0,0,37,37,115,0,37,100,46,37,48,51,100,32,37,100,46,37,48,51,100,32,91,37,100,32,
    37,100,93,0,37,100,46,37,48,51,100,32,37,100,46,37,48,51,100,0,0,0,0,0,46,0,0,0,42,46,112,119,
    98,0,0,0,37,115,0,0,37,56,48,115,0,0,0,0,32,32,0,0,37,56,48,115,0,0,0,0,32,32,0,0,
    0,0,0,0,0,0,0,0,37,115,32,91,37,115,93,0,37,115,0,0,37,115,0,0,37,115,0,0,0,0,0,0,
    46,112,119,98,0,0,0,0,114,119,0,0,114,0,0,0,0,0,0,0,219,30,0,0,224,30,0,0,230,30,0,0,
    236,30,0,0,241,30,0,0,246,30,0,0,251,30,0,0,37,48,50,100,0,0,0,0,37,115,32,58,61,32,0,0,
    37,115,32,91,49,46,46,50,51,93,0,0,37,115,0,0,108,32,0,0,120,32,0,0,132,32,0,0,144,32,0,0,
    156,32,0,0,214,32,0,0,17,33,0,0,37,99,0,0,37,115,0,0,37,49,46,49,115,0,0,0,42,0,0,0,
    37,99,0,0,0,0,0,0,110,37,0,0,116,37,0,0,126,37,0,0,136,37,0,0,37,48,52,100,92,110,0,0,
    112,119,98,46,115,101,116,117,112,0,0,0,119,104,0,0,37,115,92,110,0,0,0,0,80,82,79,74,69,67,84,92,
    110,0,0,0,37,115,92,110,0,0,0,0,0,0,0,0,112,119,98,46,115,101,116,117,112,0,0,0,112,119,98,46,
    115,101,116,117,112,0,0,0,114,0,0,0,80,82,79,74,69,67,84,0,37,99,0,0,46,46,102,114,101,101,46,46,
    0,0,0,0,0,0,0,0,80,87,66,32,112,97,100,32,37,115,32,37,100,32,37,100,92,110,0,0,0,0,0,0,
    85,115,101,32,70,105,108,101,115,32,47,32,83,97,118,101,32,65,115,0,83,97,118,101,100,32,37,115,0,0,0,0,
    80,87,66,32,115,97,118,101,100,32,37,115,92,110,0,0,83,116,111,112,112,101,100,0,78,111,32,110,97,109,101,100,
    32,110,101,116,115,0,0,0,46,46,102,114,101,101,46,46,0,0,0,0,0,0,0,0,37,115,32,76,37,100,0,0,
    79,117,116,115,105,100,101,32,98,111,97,114,100,0,0,0,68,101,108,101,116,101,0,0,68,101,108,101,116,101,100,32,
    37,115,0,0,80,87,66,32,100,101,108,101,116,101,100,32,37,115,92,110,0,0,0,0,78,111,32,116,114,97,99,107,
    32,111,110,32,37,115,0,0,78,111,32,99,111,110,110,101,99,116,101,100,32,112,97,100,0,0,0,0,82,111,117,116,
    101,0,0,0,83,104,111,114,116,32,99,105,114,99,117,105,116,0,0,0,80,87,66,32,115,104,111,114,116,92,110,0,
    80,87,66,32,116,114,97,99,107,32,37,115,32,76,37,100,32,37,100,32,37,100,32,37,100,32,37,100,92,110,0,0,
    37,115,32,76,37,100,32,37,100,44,37,100,0,0,0,0,80,87,66,32,111,112,101,110,101,100,32,37,115,92,110,0,
    80,87,66,32,99,97,110,110,111,116,32,111,112,101,110,32,37,115,92,110,0,0,0,0,79,112,101,110,32,102,97,105,
    108,101,100,58,32,37,115,0,140,55,0,0,171,55,0,0,163,55,0,0,171,55,0,0,149,55,0,0,171,55,0,0,
    171,55,0,0,156,55,0,0,81,55,0,0,105,55,0,0,105,55,0,0,105,55,0,0,13,55,0,0,19,55,0,0,
    105,55,0,0,98,55,0,0,25,55,0,0,105,55,0,0,31,55,0,0,43,55,0,0,56,55,0,0,68,55,0,0,
    105,55,0,0,92,55,0,0,86,55,0,0,209,54,0,0,233,54,0,0,233,54,0,0,233,54,0,0,233,54,0,0,
    233,54,0,0,233,54,0,0,233,54,0,0,233,54,0,0,233,54,0,0,225,54,0,0,233,54,0,0,233,54,0,0,
    218,54,0,0,71,54,0,0,185,54,0,0,71,54,0,0,71,54,0,0,185,54,0,0,185,54,0,0,110,54,0,0,
    185,54,0,0,116,54,0,0,185,54,0,0,185,54,0,0,71,54,0,0,185,54,0,0,71,54,0,0,95,54,0,0,
    185,54,0,0,185,54,0,0,101,54,0,0,185,54,0,0,71,54,0,0,185,54,0,0,185,54,0,0,71,54,0,0,
    83,54,0,0,185,54,0,0,89,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,
    185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,
    185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,
    185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,
    185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,
    185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,159,54,0,0,171,54,0,0,146,54,0,0,134,54,0,0,
    185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,185,54,0,0,
    185,54,0,0,185,54,0,0,185,54,0,0,122,54,0,0,128,54,0,0,18,54,0,0,48,54,0,0,48,54,0,0,
    48,54,0,0,48,54,0,0,13,54,0,0,48,54,0,0,48,54,0,0,48,54,0,0,29,54,0,0,24,54,0,0,
    37,54,0,0,42,54,0,0,214,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,
    243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,
    243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,
    243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,
    243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,
    243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,
    243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,
    243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,
    243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,
    243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,
    243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,
    243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,
    243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,
    243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,
    243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,
    243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,
    243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,
    243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,219,53,0,0,
    243,53,0,0,234,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,243,53,0,0,229,53,0,0,
    224,53,0,0,16,0,0,0,14,0,0,0,0,0,0,0,0,0,0,0,81,58,0,0,177,1,0,0,144,1,0,0,
    21,5,0,0,48,5,0,0,53,5,0,0,190,35,0,0,58,5,0,0,120,5,0,0,153,5,0,0,121,6,0,0,
    164,6,0,0,211,6,0,0,66,7,0,0,110,7,0,0,122,7,0,0,66,9,0,0,103,9,0,0,133,9,0,0,
    143,9,0,0,194,10,0,0,70,11,0,0,176,14,0,0,22,15,0,0,124,15,0,0,18,16,0,0,232,15,0,0,
    175,17,0,0,38,18,0,0,108,18,0,0,32,19,0,0,0,19,0,0,245,20,0,0,238,19,0,0,68,20,0,0,
    219,21,0,0,146,22,0,0,206,22,0,0,254,22,0,0,53,23,0,0,22,24,0,0,189,23,0,0,111,25,0,0,
    127,26,0,0,11,27,0,0,13,31,0,0,139,27,0,0,217,27,0,0,209,28,0,0,104,29,0,0,233,29,0,0,
    102,30,0,0,116,30,0,0,176,30,0,0,185,38,0,0,30,33,0,0,103,31,0,0,65,32,0,0,18,34,0,0,
    95,33,0,0,187,33,0,0,254,33,0,0,53,35,0,0,215,34,0,0,33,35,0,0,147,36,0,0,133,36,0,0,
    35,38,0,0,93,38,0,0,163,38,0,0,193,45,0,0,195,44,0,0,104,56,0,0,41,41,0,0,176,39,0,0,
    223,39,0,0,253,40,0,0,121,42,0,0,243,42,0,0,126,43,0,0,30,43,0,0,113,43,0,0,90,44,0,0,
    167,45,0,0,46,47,0,0,67,47,0,0,221,47,0,0,43,48,0,0,140,48,0,0,166,48,0,0,193,48,0,0,
    199,49,0,0,194,48,0,0,225,52,0,0,233,55,0,0,50,56,0,0,84,57,0,0,41,57,0,0,249,57,0,0,
    85,57,0,0,67,0,0,0,8,0,0,0,66,0,0,0,8,0,0,0,65,0,0,0,8,0,0,0,64,0,0,0,
    8,0,0,0,63,0,0,0,8,0,0,0,47,0,0,0,16,0,0,0,46,0,0,0,16,0,0,0,45,0,0,0,
    16,0,0,0,44,0,0,0,16,0,0,0,43,0,0,0,16,0,0,0,42,0,0,0,16,0,0,0,41,0,0,0,
    4,0,0,0,40,0,0,0,4,0,0,0,39,0,0,0,4,0,0,0,38,0,0,0,16,0,0,0,37,0,0,0,
    16,0,0,0,36,0,0,0,16,0,0,0,35,0,0,0,8,0,0,0,34,0,0,0,16,0,0,0,33,0,0,0,
    16,0,0,0,32,0,0,0,4,0,0,0,31,0,0,0,16,0,0,0,30,0,0,0,8,0,0,0,29,0,0,0,
    4,0,0,0,28,0,0,0,4,0,0,0,27,0,0,0,8,0,0,0,26,0,0,0,4,0,0,0,25,0,0,0,
    8,0,0,0,24,0,0,0,8,0,0,0,23,0,0,0,4,0,0,0,22,0,0,0,4,0,0,0,21,0,0,0,
    4,0,0,0,20,0,0,0,4,0,0,0,19,0,0,0,4,0,0,0,18,0,0,0,4,0,0,0,17,0,0,0,
    4,0,0,0,16,0,0,0,4,0,0,0,15,0,0,0,4,0,0,0,14,0,0,0,4,0,0,0,13,0,0,0,
    4,0,0,0,12,0,0,0,4,0,0,0,11,0,0,0,4,0,0,0,10,0,0,0,4,0,0,0,9,0,0,0,
    4,0,0,0,8,0,0,0,4,0,0,0,7,0,0,0,4,0,0,0,6,0,0,0,4,0,0,0,5,0,0,0,
    4,0,0,0,4,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'pwb'; Path := Name+'.pas';
    Pool := 861; Procs := 100; Code := Procs;
    Multi := 49; Extra := 380;
    Globals := 86; SetLength(Imports,17);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 131;
    Imports[1].Target := 132;
    Imports[2].Target := 67;
    Imports[3].Target := 68;
    Imports[4].Target := 134;
    Imports[5].Target := 133;
    Imports[6].Target := 43;
    Imports[7].Target := 37;
    Imports[8].Target := 6;
    Imports[9].Target := 34;
    Imports[10].Target := 36;
    Imports[11].Target := 72;
    Imports[12].Target := 272;
    Imports[13].Target := 56;
    Imports[14].Target := 32;
    Imports[15].Target := 7;
    Imports[16].Target := 45;
  end end;

procedure Run271(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B400, B413, B422, B423, B432;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      400: goto B400;
      413: goto B413;
      422: goto B422;
      423: goto B423;
      432: goto B432;
    else D.Trap('invalid continuation') end;
  B400:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 div 4+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+5)] := v8;
    D.CopyWords(v8,v5,v7);
    v9 := D.Words[D.Global(3)];
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(423); goto B423 end else begin D.Step(413); goto B413 end;
  B413:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 422;
    D.Invoke(D.Target(8),3);
    Exit;
  B422:
    D.ReturnFrame();
    Exit;
  B423:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 432;
    D.Invoke(D.Target(8),3);
    Exit;
  B432:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B433, B449, B467, B485, B504, B523, B542, B563, B584, B603, B623, B642, B660, B678, B697, B718, B736, B754, B773, B792, B811, B830, B852, B874, B896, B918, B940, B962, B984, B1006, B1028, B1050, B1070, B1091, B1113, B1131, B1149, B1167, B1185, B1203, B1222, B1241, B1260, B1279, B1298;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      433: goto B433;
      449: goto B449;
      467: goto B467;
      485: goto B485;
      504: goto B504;
      523: goto B523;
      542: goto B542;
      563: goto B563;
      584: goto B584;
      603: goto B603;
      623: goto B623;
      642: goto B642;
      660: goto B660;
      678: goto B678;
      697: goto B697;
      718: goto B718;
      736: goto B736;
      754: goto B754;
      773: goto B773;
      792: goto B792;
      811: goto B811;
      830: goto B830;
      852: goto B852;
      874: goto B874;
      896: goto B896;
      918: goto B918;
      940: goto B940;
      962: goto B962;
      984: goto B984;
      1006: goto B1006;
      1028: goto B1028;
      1050: goto B1050;
      1070: goto B1070;
      1091: goto B1091;
      1113: goto B1113;
      1131: goto B1131;
      1149: goto B1149;
      1167: goto B1167;
      1185: goto B1185;
      1203: goto B1203;
      1222: goto B1222;
      1241: goto B1241;
      1260: goto B1260;
      1279: goto B1279;
      1298: goto B1298;
    else D.Trap('invalid continuation') end;
  B433:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+4;
    v4 := D.Pool()+6;
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 449;
    D.Enter(2,D.Frame^);
    Exit;
  B449:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+8;
    v4 := D.Pool()+10;
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 467;
    D.Enter(2,D.Frame^);
    Exit;
  B467:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+12;
    v4 := D.Pool()+13;
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 485;
    D.Enter(2,D.Frame^);
    Exit;
  B485:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+14;
    v4 := D.Pool()+16;
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(v4);
    D.ResultWord(7);
    PC := 504;
    D.Enter(2,D.Frame^);
    Exit;
  B504:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+18;
    v4 := D.Pool()+20;
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(11);
    PC := 523;
    D.Enter(2,D.Frame^);
    Exit;
  B523:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+23;
    v4 := D.Pool()+25;
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(13);
    PC := 542;
    D.Enter(2,D.Frame^);
    Exit;
  B542:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.Pool()+29;
    v4 := D.Pool()+31;
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    D.ResultWord(18);
    PC := 563;
    D.Enter(2,D.Frame^);
    Exit;
  B563:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.Pool()+36;
    v4 := D.Pool()+38;
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    D.ResultWord(17);
    PC := 584;
    D.Enter(2,D.Frame^);
    Exit;
  B584:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+43;
    v4 := D.Pool()+44;
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(9);
    PC := 603;
    D.Enter(2,D.Frame^);
    Exit;
  B603:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(27)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.Pool()+47;
    v4 := D.Pool()+49;
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(v4);
    D.ResultWord(13);
    PC := 623;
    D.Enter(2,D.Frame^);
    Exit;
  B623:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+53;
    v4 := D.Pool()+55;
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(9);
    PC := 642;
    D.Enter(2,D.Frame^);
    Exit;
  B642:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+58;
    v4 := D.Pool()+60;
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(5);
    PC := 660;
    D.Enter(2,D.Frame^);
    Exit;
  B660:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+62;
    v4 := D.Pool()+64;
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(v4);
    D.ResultWord(5);
    PC := 678;
    D.Enter(2,D.Frame^);
    Exit;
  B678:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(29)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+66;
    v4 := D.Pool()+68;
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(v4);
    D.ResultWord(9);
    PC := 697;
    D.Enter(2,D.Frame^);
    Exit;
  B697:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(30)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.Pool()+71;
    v4 := D.Pool()+75;
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(v4);
    D.ResultWord(16);
    PC := 718;
    D.Enter(2,D.Frame^);
    Exit;
  B718:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+80;
    v4 := D.Pool()+82;
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 736;
    D.Enter(2,D.Frame^);
    Exit;
  B736:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+83;
    v4 := D.Pool()+84;
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 754;
    D.Enter(2,D.Frame^);
    Exit;
  B754:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(39)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+86;
    v4 := D.Pool()+88;
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(v4);
    D.ResultWord(10);
    PC := 773;
    D.Enter(2,D.Frame^);
    Exit;
  B773:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(40)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+91;
    v4 := D.Pool()+94;
    D.ResultWord(v3);
    D.ResultWord(11);
    D.ResultWord(v4);
    D.ResultWord(13);
    PC := 792;
    D.Enter(2,D.Frame^);
    Exit;
  B792:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(41)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+98;
    v4 := D.Pool()+100;
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    D.ResultWord(9);
    PC := 811;
    D.Enter(2,D.Frame^);
    Exit;
  B811:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(32)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+103;
    v4 := D.Pool()+105;
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(v4);
    D.ResultWord(7);
    PC := 830;
    D.Enter(2,D.Frame^);
    Exit;
  B830:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(33)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+107;
    v4 := D.Pool()+116;
    D.ResultWord(v3);
    D.ResultWord(32);
    D.ResultWord(v4);
    D.ResultWord(33);
    PC := 852;
    D.Enter(2,D.Frame^);
    Exit;
  B852:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(34)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+125;
    v4 := D.Pool()+130;
    D.ResultWord(v3);
    D.ResultWord(16);
    D.ResultWord(v4);
    D.ResultWord(19);
    PC := 874;
    D.Enter(2,D.Frame^);
    Exit;
  B874:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+135;
    v4 := D.Pool()+146;
    D.ResultWord(v3);
    D.ResultWord(40);
    D.ResultWord(v4);
    D.ResultWord(51);
    PC := 896;
    D.Enter(2,D.Frame^);
    Exit;
  B896:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(36)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+159;
    v4 := D.Pool()+174;
    D.ResultWord(v3);
    D.ResultWord(57);
    D.ResultWord(v4);
    D.ResultWord(48);
    PC := 918;
    D.Enter(2,D.Frame^);
    Exit;
  B918:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+187;
    v4 := D.Pool()+193;
    D.ResultWord(v3);
    D.ResultWord(21);
    D.ResultWord(v4);
    D.ResultWord(16);
    PC := 940;
    D.Enter(2,D.Frame^);
    Exit;
  B940:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(38)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+198;
    v4 := D.Pool()+208;
    D.ResultWord(v3);
    D.ResultWord(36);
    D.ResultWord(v4);
    D.ResultWord(16);
    PC := 962;
    D.Enter(2,D.Frame^);
    Exit;
  B962:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(42)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+213;
    v4 := D.Pool()+226;
    D.ResultWord(v3);
    D.ResultWord(48);
    D.ResultWord(v4);
    D.ResultWord(48);
    PC := 984;
    D.Enter(2,D.Frame^);
    Exit;
  B984:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(43)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+239;
    v4 := D.Pool()+250;
    D.ResultWord(v3);
    D.ResultWord(40);
    D.ResultWord(v4);
    D.ResultWord(41);
    PC := 1006;
    D.Enter(2,D.Frame^);
    Exit;
  B1006:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(44)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+261;
    v4 := D.Pool()+267;
    D.ResultWord(v3);
    D.ResultWord(23);
    D.ResultWord(v4);
    D.ResultWord(39);
    PC := 1028;
    D.Enter(2,D.Frame^);
    Exit;
  B1028:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(45)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+277;
    v4 := D.Pool()+286;
    D.ResultWord(v3);
    D.ResultWord(35);
    D.ResultWord(v4);
    D.ResultWord(45);
    PC := 1050;
    D.Enter(2,D.Frame^);
    Exit;
  B1050:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(35)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.Pool()+298;
    v4 := D.Pool()+302;
    D.ResultWord(v3);
    D.ResultWord(13);
    D.ResultWord(v4);
    D.ResultWord(11);
    PC := 1070;
    D.Enter(2,D.Frame^);
    Exit;
  B1070:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(46)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+305;
    v4 := D.Pool()+310;
    D.ResultWord(v3);
    D.ResultWord(16);
    D.ResultWord(v4);
    D.ResultWord(14);
    PC := 1091;
    D.Enter(2,D.Frame^);
    Exit;
  B1091:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(47)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+314;
    v4 := D.Pool()+320;
    D.ResultWord(v3);
    D.ResultWord(22);
    D.ResultWord(v4);
    D.ResultWord(21);
    PC := 1113;
    D.Enter(2,D.Frame^);
    Exit;
  B1113:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+326;
    v4 := D.Pool()+327;
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 1131;
    D.Enter(2,D.Frame^);
    Exit;
  B1131:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+328;
    v4 := D.Pool()+332;
    D.ResultWord(v3);
    D.ResultWord(13);
    D.ResultWord(v4);
    D.ResultWord(12);
    PC := 1149;
    D.Enter(2,D.Frame^);
    Exit;
  B1149:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+336;
    v4 := D.Pool()+340;
    D.ResultWord(v3);
    D.ResultWord(13);
    D.ResultWord(v4);
    D.ResultWord(12);
    PC := 1167;
    D.Enter(2,D.Frame^);
    Exit;
  B1167:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+344;
    v4 := D.Pool()+348;
    D.ResultWord(v3);
    D.ResultWord(13);
    D.ResultWord(v4);
    D.ResultWord(12);
    PC := 1185;
    D.Enter(2,D.Frame^);
    Exit;
  B1185:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+352;
    v4 := D.Pool()+356;
    D.ResultWord(v3);
    D.ResultWord(13);
    D.ResultWord(v4);
    D.ResultWord(12);
    PC := 1203;
    D.Enter(2,D.Frame^);
    Exit;
  B1203:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+360;
    v4 := D.Pool()+362;
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    D.ResultWord(6);
    PC := 1222;
    D.Enter(2,D.Frame^);
    Exit;
  B1222:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+364;
    v4 := D.Pool()+366;
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(v4);
    D.ResultWord(5);
    PC := 1241;
    D.Enter(2,D.Frame^);
    Exit;
  B1241:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+368;
    v4 := D.Pool()+370;
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(5);
    PC := 1260;
    D.Enter(2,D.Frame^);
    Exit;
  B1260:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+372;
    v4 := D.Pool()+374;
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    D.ResultWord(6);
    PC := 1279;
    D.Enter(2,D.Frame^);
    Exit;
  B1279:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+376;
    v4 := D.Pool()+378;
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    D.ResultWord(7);
    PC := 1298;
    D.Enter(2,D.Frame^);
    Exit;
  B1298:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1301, B1311, B1315, B1317, B1319;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1301: goto B1301;
      1311: goto B1311;
      1315: goto B1315;
      1317: goto B1317;
      1319: goto B1319;
    else D.Trap('invalid continuation') end;
  B1301:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1315); goto B1315 end end else begin D.Step(1311); goto B1311 end;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2 = 2147483520);
    D.ResultWord(v3);
    begin D.Step(1315); goto B1315 end;
  B1315:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1319); goto B1319 end else begin D.Step(1317); goto B1317 end;
  B1317:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(50)];
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1328, B1332;
  begin
    case PC of
      1328: goto B1328;
      1332: goto B1332;
    else D.Trap('invalid continuation') end;
  B1328:
    D.ResultWord(0);
    PC := 1332;
    D.Invoke(D.Target(17),5);
    Exit;
  B1332:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1333, B1337;
  begin
    case PC of
      1333: goto B1333;
      1337: goto B1337;
    else D.Trap('invalid continuation') end;
  B1333:
    D.ResultWord(1);
    PC := 1337;
    D.Invoke(D.Target(17),5);
    Exit;
  B1337:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1338, B1345, B1346, B1352, B1367, B1375, B1389, B1390, B1397, B1399;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1338: goto B1338;
      1345: goto B1345;
      1346: goto B1346;
      1352: goto B1352;
      1367: goto B1367;
      1375: goto B1375;
      1389: goto B1389;
      1390: goto B1390;
      1397: goto B1397;
      1399: goto B1399;
    else D.Trap('invalid continuation') end;
  B1338:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(57)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1346); goto B1346 end else begin D.Step(1345); goto B1345 end;
  B1345:
    D.ReturnFrame();
    Exit;
  B1346:
    v1 := D.Words[D.Global(57)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1367); goto B1367 end else begin D.Step(1352); goto B1352 end;
  B1352:
    v1 := D.Words[D.Global(57)];
    v2 := D.ExternalWord(D.Target(12),14);
    v3 := D.ExternalWord(D.Target(12),15);
    v4 := D.ExternalWord(D.Target(12),16);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1367;
    D.Invoke(D.Target(12),9);
    Exit;
  B1367:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(57)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1389); goto B1389 end else begin D.Step(1375); goto B1375 end;
  B1375:
    v1 := D.Words[D.Global(57)];
    v2 := D.Words[D.Global(60)];
    v3 := D.ExternalWord(D.Target(12),15);
    v4 := D.ExternalWord(D.Target(12),16);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1389;
    D.Invoke(D.Target(12),9);
    Exit;
  B1389:
    PC := 1390;
    D.Enter(4,D.Frame^);
    Exit;
  B1390:
    v1 := D.Words[D.Global(57)];
    v2 := D.Words[D.Global(58)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1397;
    D.Invoke(D.Target(13),13);
    Exit;
  B1397:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1399;
    D.Enter(6,D.Frame^);
    Exit;
  B1399:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1400, B1408, B1413, B1415, B1417, B1422, B1424, B1425, B1429, B1432;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1400: goto B1400;
      1408: goto B1408;
      1413: goto B1413;
      1415: goto B1415;
      1417: goto B1417;
      1422: goto B1422;
      1424: goto B1424;
      1425: goto B1425;
      1429: goto B1429;
      1432: goto B1432;
    else D.Trap('invalid continuation') end;
  B1400:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.ExternalWord(D.Target(13),7);
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1408); goto B1408 end;
  B1408:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1432); goto B1432 end else begin D.Step(1413); goto B1413 end;
  B1413:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1415;
    D.Enter(3,D.Frame^);
    Exit;
  B1415:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1425); goto B1425 end else begin D.Step(1417); goto B1417 end;
  B1417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1425); goto B1425 end else begin D.Step(1422); goto B1422 end;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1424;
    D.Enter(7,D.Frame^);
    Exit;
  B1424:
    D.ReturnFrame();
    Exit;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1429;
    D.Invoke(D.Target(13),21);
    Exit;
  B1429:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1408); goto B1408 end;
  B1432:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1433, B1440, B1446, B1475, B1478;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79: LongInt;
  begin
    case PC of
      1433: goto B1433;
      1440: goto B1440;
      1446: goto B1446;
      1475: goto B1475;
      1478: goto B1478;
    else D.Trap('invalid continuation') end;
  B1433:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(74);
    PC := 1440;
    D.Invoke(D.Target(10),4);
    Exit;
  B1440:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1478); goto B1478 end else begin D.Step(1446); goto B1446 end;
  B1446:
    D.Words[D.Global(48)] := 0;
    v1 := D.ExternalWord(D.Target(10),3);
    D.Words[D.Global(49)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(49)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(53)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Global(54)];
    v6 := D.Pool()+380;
    v7 := -(1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 1475;
    D.Invoke(D.Target(16),14);
    Exit;
  B1475:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B1478:
    D.Words[D.Global(48)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(Int64(v2)+26);
    v4 := D.Pool()+381;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v7)+64)] := 8;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v9)+68)] := 16;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v11)+22)] := 0;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v13)+65)] := 8;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v15)+20)] := 0;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.Words[D.Check(Int64(v17)+66)] := 4;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    D.Words[D.Check(Int64(v19)+69)] := 8;
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    D.Words[D.Check(Int64(v21)+21)] := 0;
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    D.Words[D.Check(Int64(v23)+67)] := 4;
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(Int64(v24)+0)];
    v26 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(Int64(v25)+11)] := v26;
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    D.Words[D.Check(Int64(v28)+14)] := 0;
    v29 := D.Words[D.Check(D.Frame^+4)];
    v30 := D.Words[D.Check(Int64(v29)+0)];
    D.Words[D.Check(Int64(v30)+17)] := 0;
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := D.Words[D.Check(Int64(v31)+0)];
    v33 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v32)+18)] := v33;
    v34 := D.Words[D.Check(D.Frame^+4)];
    v35 := D.Words[D.Check(Int64(v34)+0)];
    D.Words[D.Check(Int64(v35)+19)] := 1;
    v36 := D.Words[D.Check(D.Frame^+4)];
    v37 := D.Words[D.Check(Int64(v36)+0)];
    v38 := D.ExternalWord(D.Target(16),5);
    D.Words[D.Check(Int64(v37)+23)] := v38;
    v39 := D.Words[D.Check(D.Frame^+4)];
    v40 := D.Words[D.Check(Int64(v39)+0)];
    D.Words[D.Check(Int64(v40)+2)] := 0;
    v41 := D.Words[D.Check(D.Frame^+4)];
    v42 := D.Words[D.Check(Int64(v41)+0)];
    D.Words[D.Check(Int64(v42)+6)] := 0;
    v43 := D.Words[D.Check(D.Frame^+4)];
    v44 := D.Words[D.Check(Int64(v43)+0)];
    v45 := D.ExternalWord(D.Target(16),5);
    D.Words[D.Check(Int64(v44)+24)] := v45;
    v46 := D.Words[D.Check(D.Frame^+4)];
    v47 := D.Words[D.Check(Int64(v46)+0)];
    D.Words[D.Check(Int64(v47)+3)] := 0;
    v48 := D.Words[D.Check(D.Frame^+4)];
    v49 := D.Words[D.Check(Int64(v48)+0)];
    D.Words[D.Check(Int64(v49)+7)] := 0;
    v50 := D.Words[D.Check(D.Frame^+4)];
    v51 := D.Words[D.Check(Int64(v50)+0)];
    v52 := D.ExternalWord(D.Target(16),7);
    D.Words[D.Check(Int64(v51)+25)] := v52;
    v53 := D.Words[D.Check(D.Frame^+4)];
    v54 := D.Words[D.Check(Int64(v53)+0)];
    D.Words[D.Check(Int64(v54)+4)] := 0;
    v55 := D.Words[D.Check(D.Frame^+4)];
    v56 := D.Words[D.Check(Int64(v55)+0)];
    D.Words[D.Check(Int64(v56)+8)] := 0;
    v57 := D.Words[D.Check(D.Frame^+4)];
    v58 := D.Words[D.Check(Int64(v57)+0)];
    v59 := D.Words[D.Global(52)];
    D.Words[D.Check(Int64(v58)+1)] := v59;
    v60 := D.Words[D.Check(D.Frame^+4)];
    v61 := D.Words[D.Check(Int64(v60)+0)];
    D.Words[D.Check(Int64(v61)+5)] := 0;
    v62 := D.Words[D.Check(D.Frame^+4)];
    v63 := D.Words[D.Check(Int64(v62)+0)];
    D.Words[D.Check(Int64(v63)+73)] := 24;
    v64 := D.Words[D.Check(D.Frame^+4)];
    v65 := D.Words[D.Check(Int64(v64)+0)];
    D.Words[D.Check(Int64(v65)+70)] := 0;
    v66 := D.Words[D.Check(D.Frame^+4)];
    v67 := D.Words[D.Check(Int64(v66)+0)];
    v68 := -(1);
    D.Words[D.Check(Int64(v67)+72)] := v68;
    v69 := D.Words[D.Check(D.Frame^+4)];
    v70 := D.Words[D.Check(Int64(v69)+0)];
    D.Words[D.Check(Int64(v70)+71)] := 0;
    v71 := D.Words[D.Check(D.Frame^+4)];
    v72 := D.Words[D.Check(Int64(v71)+0)];
    v73 := D.Words[D.Global(50)];
    D.Words[D.Check(Int64(v72)+0)] := v73;
    v74 := D.Words[D.Check(D.Frame^+4)];
    v75 := D.Words[D.Check(Int64(v74)+0)];
    D.Words[D.Global(52)] := v75;
    v76 := D.Words[D.Check(D.Frame^+4)];
    v77 := D.Words[D.Check(Int64(v76)+0)];
    D.Words[D.Check(Int64(v77)+9)] := 0;
    v78 := D.Words[D.Check(D.Frame^+4)];
    v79 := D.Words[D.Check(Int64(v78)+0)];
    D.Words[D.Check(Int64(v79)+10)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1657, B1697;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1657: goto B1657;
      1697: goto B1697;
    else D.Trap('invalid continuation') end;
  B1657:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(48)] := 0;
    v3 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(49)] := v3;
    v4 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Reserve(2);
    v6 := D.Words[D.Global(49)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(53)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Global(54)];
    v9 := D.Pool()+382;
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(7);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 1697;
    D.Invoke(D.Target(16),14);
    Exit;
  B1697:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1700, B1709, B1713, B1719, B1725, B1729, B1734, B1737, B1741;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1700: goto B1700;
      1709: goto B1709;
      1713: goto B1713;
      1719: goto B1719;
      1725: goto B1725;
      1729: goto B1729;
      1734: goto B1734;
      1737: goto B1737;
      1741: goto B1741;
    else D.Trap('invalid continuation') end;
  B1700:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v4);
    PC := 1709;
    D.Invoke(D.Target(5),11);
    Exit;
  B1709:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1729); goto B1729 end else begin D.Step(1713); goto B1713 end;
  B1713:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1719;
    D.Invoke(D.Target(5),12);
    Exit;
  B1719:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1729); goto B1729 end else begin D.Step(1725); goto B1725 end;
  B1725:
    v1 := D.Words[D.Global(32)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1729;
    D.Enter(10,D.Frame^);
    Exit;
  B1729:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1734;
    D.Invoke(D.Target(5),11);
    Exit;
  B1734:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1741); goto B1741 end else begin D.Step(1737); goto B1737 end;
  B1737:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1741;
    D.Invoke(D.Target(5),3);
    Exit;
  B1741:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1747, B1760, B1761, B1769, B1772, B1782, B1791, B1798, B1805, B1812, B1817, B1823, B1830, B1835, B1842, B1847, B1857;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1747: goto B1747;
      1760: goto B1760;
      1761: goto B1761;
      1769: goto B1769;
      1772: goto B1772;
      1782: goto B1782;
      1791: goto B1791;
      1798: goto B1798;
      1805: goto B1805;
      1812: goto B1812;
      1817: goto B1817;
      1823: goto B1823;
      1830: goto B1830;
      1835: goto B1835;
      1842: goto B1842;
      1847: goto B1847;
      1857: goto B1857;
    else D.Trap('invalid continuation') end;
  B1747:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1761); goto B1761 end else begin D.Step(1760); goto B1760 end;
  B1760:
    D.ReturnFrame();
    Exit;
  B1761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(50)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1772); goto B1772 end else begin D.Step(1769); goto B1769 end;
  B1769:
    D.Trap('TRAP 72');
    Exit;
  B1772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.ExternalWord(D.Target(5),5);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1791); goto B1791 end else begin D.Step(1782); goto B1782 end;
  B1782:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(Int64(v2)+18);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+19)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1791;
    D.Enter(11,D.Frame^);
    Exit;
  B1791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(Int64(v2)+25);
    D.ResultWord(v3);
    PC := 1798;
    D.Invoke(D.Target(16),53);
    Exit;
  B1798:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 1805;
    D.Invoke(D.Target(16),41);
    Exit;
  B1805:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(Int64(v2)+23);
    D.ResultWord(v3);
    PC := 1812;
    D.Invoke(D.Target(16),41);
    Exit;
  B1812:
    v1 := D.Words[D.Global(52)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(1817); goto B1817 end;
  B1817:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(1830); goto B1830 end else begin D.Step(1823); goto B1823 end;
  B1823:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(1817); goto B1817 end;
  B1830:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1842); goto B1842 end else begin D.Step(1835); goto B1835 end;
  B1835:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Global(52)] := v3;
    begin D.Step(1847); goto B1847 end;
  B1842:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    begin D.Step(1847); goto B1847 end;
  B1847:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(74);
    PC := 1857;
    D.Invoke(D.Target(10),5);
    Exit;
  B1857:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1858, B1865, B1872, B1881, B1882, B1884, B1885, B1890, B1891, B1901;
  var v1, v2: LongInt;
  begin
    case PC of
      1858: goto B1858;
      1865: goto B1865;
      1872: goto B1872;
      1881: goto B1881;
      1882: goto B1882;
      1884: goto B1884;
      1885: goto B1885;
      1890: goto B1890;
      1891: goto B1891;
      1901: goto B1901;
    else D.Trap('invalid continuation') end;
  B1858:
    v1 := D.ExternalWord(D.Target(12),5);
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1882); goto B1882 end end else begin D.Step(1865); goto B1865 end;
  B1865:
    v1 := D.ExternalWord(D.Target(12),6);
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1882); goto B1882 end end else begin D.Step(1872); goto B1872 end;
  B1872:
    v1 := D.ExternalWord(D.Target(12),5);
    v2 := D.ExternalWord(D.Target(12),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1881;
    D.Invoke(D.Target(12),7);
    Exit;
  B1881:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1882); goto B1882 end;
  B1882:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1885); goto B1885 end else begin D.Step(1884); goto B1884 end;
  B1884:
    D.ReturnFrame();
    Exit;
  B1885:
    v1 := D.ExternalWord(D.Target(17),4);
    if v1=0 then begin D.Step(1891); goto B1891 end else begin D.Step(1890); goto B1890 end;
  B1890:
    PC := 1891;
    D.Enter(4,D.Frame^);
    Exit;
  B1891:
    v1 := D.ExternalWord(D.Target(12),5);
    v2 := D.ExternalWord(D.Target(12),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1901;
    D.Invoke(D.Target(12),8);
    Exit;
  B1901:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1902, B1908, B1911, B1913;
  var v1, v2: LongInt;
  begin
    case PC of
      1902: goto B1902;
      1908: goto B1908;
      1911: goto B1911;
      1913: goto B1913;
    else D.Trap('invalid continuation') end;
  B1902:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(1913); goto B1913 end else begin D.Step(1908); goto B1908 end;
  B1908:
    PC := 1911;
    D.Invoke(D.Target(17),2);
    Exit;
  B1911:
    begin D.Step(1902); goto B1902 end;
  B1913:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1914, B1923, B1928, B1932, B1942, B1955, B1971, B1990, B1995, B2000, B2003, B2026, B2047, B2074, B2109, B2131, B2151, B2165, B2189, B2223, B2242, B2246, B2249, B2253, B2256, B2265, B2268, B2272, B2277, B2284, B2294, B2311, B2315, B2325, B2332, B2339, B2345, B2346, B2348, B2356, B2359, B2360, B2362, B2363, B2368;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1914: goto B1914;
      1923: goto B1923;
      1928: goto B1928;
      1932: goto B1932;
      1942: goto B1942;
      1955: goto B1955;
      1971: goto B1971;
      1990: goto B1990;
      1995: goto B1995;
      2000: goto B2000;
      2003: goto B2003;
      2026: goto B2026;
      2047: goto B2047;
      2074: goto B2074;
      2109: goto B2109;
      2131: goto B2131;
      2151: goto B2151;
      2165: goto B2165;
      2189: goto B2189;
      2223: goto B2223;
      2242: goto B2242;
      2246: goto B2246;
      2249: goto B2249;
      2253: goto B2253;
      2256: goto B2256;
      2265: goto B2265;
      2268: goto B2268;
      2272: goto B2272;
      2277: goto B2277;
      2284: goto B2284;
      2294: goto B2294;
      2311: goto B2311;
      2315: goto B2315;
      2325: goto B2325;
      2332: goto B2332;
      2339: goto B2339;
      2345: goto B2345;
      2346: goto B2346;
      2348: goto B2348;
      2356: goto B2356;
      2359: goto B2359;
      2360: goto B2360;
      2362: goto B2362;
      2363: goto B2363;
      2368: goto B2368;
    else D.Trap('invalid continuation') end;
  B1914:
    D.SaveValues();
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+13)] := v1;
    PC := 1923;
    D.Enter(4,D.Frame^);
    Exit;
  B1923:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 1928;
    D.Invoke(D.Target(12),1);
    Exit;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1932;
    D.Invoke(D.Target(12),4);
    Exit;
  B1932:
    v1 := D.Words[D.Global(59)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1942;
    D.Invoke(D.Target(13),52);
    Exit;
  B1942:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1990); goto B1990 end else begin D.Step(1955); goto B1955 end;
  B1955:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(59)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v4))];
    v7 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 1971;
    D.Invoke(D.Target(13),52);
    Exit;
  B1971:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := LongInt(Int64(v4) + (8));
    v6 := D.Words[D.Global(59)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+18)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(1955); goto B1955 end else begin D.Step(1990); goto B1990 end;
  B1990:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2000); goto B2000 end else begin D.Step(1995); goto B1995 end;
  B1995:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    begin D.Step(2003); goto B2003 end;
  B2000:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    begin D.Step(2003); goto B2003 end;
  B2003:
    v1 := D.Check(D.Frame^+16);
    v2 := D.Words[D.Global(59)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) * (6));
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Global(59)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) * (5));
    D.Words[D.Check(D.Frame^+17)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+16)];
    v10 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2026;
    D.Invoke(D.Target(13),6);
    Exit;
  B2026:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := SarLongInt(v4,1 and 31);
    v6 := D.Words[D.Global(59)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) * (3));
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := LongInt(Int64(v9) + (8));
    v11 := D.Words[D.Global(59)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 2047;
    D.Invoke(D.Target(13),8);
    Exit;
  B2047:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.ExternalWord(D.Target(12),17);
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := LongInt(Int64(v12) - (1));
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 2074;
    D.Invoke(D.Target(13),38);
    Exit;
  B2074:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.ExternalWord(D.Target(12),14);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.ExternalWord(D.Target(12),17);
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Reserve(4);
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.Words[D.Check(Int64(v5)+2)] := 4;
    D.Words[D.Check(Int64(v5)+3)] := 0;
    v8 := D.Words[D.Global(59)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := -(1);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 2109;
    D.Invoke(D.Target(13),47);
    Exit;
  B2109:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(13),4);
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := SarLongInt(v4,1 and 31);
    v6 := D.ExternalWord(D.Target(13),5);
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := SarLongInt(v8,1 and 31);
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 2131;
    D.Invoke(D.Target(13),5);
    Exit;
  B2131:
    v1 := D.Words[D.Global(59)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (3));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Global(59)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+15)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+18)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(2242); goto B2242 end else begin D.Step(2151); goto B2151 end;
  B2151:
    v1 := D.Words[D.Global(59)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 2165;
    D.Invoke(D.Target(13),52);
    Exit;
  B2165:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (8));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Words[D.Global(59)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (2));
    D.ResultWord(1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 2189;
    D.Invoke(D.Target(12),6);
    Exit;
  B2189:
    D.Release(2);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Global(59)];
    v6 := D.Pool()+384;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(5);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v9))];
    D.Words[D.Check(Int64(v7)+0)] := v11;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2223;
    D.Invoke(D.Target(12),10);
    Exit;
  B2223:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) + (8));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(2151); goto B2151 end else begin D.Step(2242); goto B2242 end;
  B2242:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2246;
    D.Invoke(D.Target(13),3);
    Exit;
  B2246:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(2249); goto B2249 end;
  B2249:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2253;
    D.Invoke(D.Target(13),10);
    Exit;
  B2253:
    PC := 2256;
    D.Invoke(D.Target(12),5);
    Exit;
  B2256:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := v2 and (4);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2348); goto B2348 end else begin D.Step(2265); goto B2265 end;
  B2265:
    PC := 2268;
    D.Invoke(D.Target(9),5);
    Exit;
  B2268:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2325); goto B2325 end else begin D.Step(2272); goto B2272 end;
  B2272:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 2277;
    D.Invoke(D.Target(9),1);
    Exit;
  B2277:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 27);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2348); goto B2348 end else begin D.Step(2284); goto B2284 end;
  B2284:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2325); goto B2325 end else begin D.Step(2294); goto B2294 end;
  B2294:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and not (32);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v4))];
    v7 := D.Bytes[D.ByteIndex(v6,0)];
    v8 := v7 and not (32);
    v9 := Ord(v2 = v8);
    if v9=0 then begin D.Step(2315); goto B2315 end else begin D.Step(2311); goto B2311 end;
  B2311:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(2348); goto B2348 end;
  B2315:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2294); goto B2294 end else begin D.Step(2325); goto B2325 end;
  B2325:
    v1 := D.ExternalWord(D.Target(12),5);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2345); goto B2345 end else begin D.Step(2332); goto B2332 end;
  B2332:
    v1 := D.ExternalWord(D.Target(12),6);
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2345); goto B2345 end else begin D.Step(2339); goto B2339 end;
  B2339:
    v1 := D.ExternalWord(D.Target(12),6);
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(2348); goto B2348 end;
  B2345:
    PC := 2346;
    D.Enter(13,D.Frame^);
    Exit;
  B2346:
    begin D.Step(2249); goto B2249 end;
  B2348:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(2362); goto B2362 end else begin D.Step(2356); goto B2356 end;
  B2356:
    PC := 2359;
    D.Invoke(D.Target(12),5);
    Exit;
  B2359:
    PC := 2360;
    D.Enter(13,D.Frame^);
    Exit;
  B2360:
    begin D.Step(2348); goto B2348 end;
  B2362:
    PC := 2363;
    D.Enter(4,D.Frame^);
    Exit;
  B2363:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2368;
    D.Invoke(D.Target(12),2);
    Exit;
  B2368:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2370, B2390, B2403;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2370: goto B2370;
      2390: goto B2390;
      2403: goto B2403;
    else D.Trap('invalid continuation') end;
  B2370:
    D.SaveValues();
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2390;
    D.Invoke(D.Target(8),4);
    Exit;
  B2390:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(4)];
    D.Store(v3);
    v4 := D.Words[D.Global(5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2403;
    D.Enter(15,D.Frame^);
    Exit;
  B2403:
    D.Release(2);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2407, B2434;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2407: goto B2407;
      2434: goto B2434;
    else D.Trap('invalid continuation') end;
  B2407:
    v1 := D.Argument();
    D.Store(v1);
    D.Words[D.Global(48)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(49)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(53)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Global(54)];
    v7 := D.Pool()+386;
    v8 := -(1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v8);
    PC := 2434;
    D.Invoke(D.Target(16),14);
    Exit;
  B2434:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2437;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2437: goto B2437;
    else D.Trap('invalid continuation') end;
  B2437:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(2500) * (v2));
    v4 := KronosDivide(v3,96,kdDiv);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2447, B2460, B2463, B2464, B2495, B2513, B2524, B2530, B2531, B2547, B2574, B2628, B2637, B2675, B2678, B2684, B2693, B2695, B2745, B2753;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      2447: goto B2447;
      2460: goto B2460;
      2463: goto B2463;
      2464: goto B2464;
      2495: goto B2495;
      2513: goto B2513;
      2524: goto B2524;
      2530: goto B2530;
      2531: goto B2531;
      2547: goto B2547;
      2574: goto B2574;
      2628: goto B2628;
      2637: goto B2637;
      2675: goto B2675;
      2678: goto B2678;
      2684: goto B2684;
      2693: goto B2693;
      2695: goto B2695;
      2745: goto B2745;
      2753: goto B2753;
    else D.Trap('invalid continuation') end;
  B2447:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 2460;
    D.Enter(3,D.Frame^);
    Exit;
  B2460:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2464); goto B2464 end else begin D.Step(2463); goto B2463 end;
  B2463:
    D.ReturnFrame();
    Exit;
  B2464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+61)];
    v6 := LongInt(Int64(v5) + (15));
    D.ForwardWords(v3,v6,10);
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.ExternalWord(D.Target(12),16);
    D.Words[D.Check(Int64(v8)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.ExternalWord(D.Target(12),16);
    D.Words[D.Check(Int64(v10)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+61)];
    D.ResultWord(v13);
    D.ResultWord(2);
    PC := 2495;
    D.Invoke(D.Target(13),27);
    Exit;
  B2495:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := LongInt(Int64(v8) - (1));
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 2513;
    D.Invoke(D.Target(13),38);
    Exit;
  B2513:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.ExternalWord(D.Target(5),5);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2531); goto B2531 end else begin D.Step(2524); goto B2524 end;
  B2524:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    D.ResultWord(v2);
    PC := 2530;
    D.Invoke(D.Target(13),16);
    Exit;
  B2530:
    D.ReturnFrame();
    Exit;
  B2531:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+387;
    D.ForwardWords(v1,v2,6);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.ExternalWord(D.Target(12),14);
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+70)];
    D.ResultWord(v6);
    PC := 2547;
    D.Enter(18,D.Frame^);
    Exit;
  B2547:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := KronosDivide(v1,1000,kdDiv);
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Abs(v3);
    v5 := KronosDivide(v4,1000,kdMod);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+70)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+73)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v7,v9,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+71)];
    D.ResultWord(v12);
    PC := 2574;
    D.Enter(18,D.Frame^);
    Exit;
  B2574:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := KronosDivide(v1,1000,kdDiv);
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Abs(v3);
    v5 := KronosDivide(v4,1000,kdMod);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+71)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+73)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v7,v9,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Global(59)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Reserve(6);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(31);
    D.SaveValues();
    D.Store(v13);
    v14 := D.Take();
    v15 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v14)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v14)+1)] := v16;
    v17 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v14)+2)] := v17;
    v18 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v14)+3)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v14)+4)] := v19;
    v20 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v14)+5)] := v20;
    D.RestoreValues(v14);
    D.ResultWord(5);
    PC := 2628;
    D.Invoke(D.Target(13),52);
    Exit;
  B2628:
    D.Release(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(2678); goto B2678 end else begin D.Step(2637); goto B2637 end;
  B2637:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+393;
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Global(59)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Reserve(6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(31);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v6)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v6)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+5)] := v12;
    D.RestoreValues(v6);
    D.ResultWord(5);
    PC := 2675;
    D.Invoke(D.Target(13),52);
    Exit;
  B2675:
    D.Release(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(2678); goto B2678 end;
  B2678:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2693); goto B2693 end else begin D.Step(2684); goto B2684 end;
  B2684:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := SarLongInt(v4,1 and 31);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(2695); goto B2695 end;
  B2693:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(2695); goto B2695 end;
  B2695:
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+61)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+2)] := v6;
    D.Words[D.Check(Int64(v2)+3)] := 0;
    v7 := D.Words[D.Global(59)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(31);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+16)];
    v10 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v9)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v9)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v9)+3)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+5)] := v15;
    D.RestoreValues(v9);
    D.ResultWord(5);
    PC := 2745;
    D.Invoke(D.Target(13),47);
    Exit;
  B2745:
    D.Release(10);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    D.ResultWord(v2);
    PC := 2753;
    D.Invoke(D.Target(13),16);
    Exit;
  B2753:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2754, B2764, B2767, B2768, B2799, B2817, B2827, B2828, B2841, B2848, B2857, B2859, B2883;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2754: goto B2754;
      2764: goto B2764;
      2767: goto B2767;
      2768: goto B2768;
      2799: goto B2799;
      2817: goto B2817;
      2827: goto B2827;
      2828: goto B2828;
      2841: goto B2841;
      2848: goto B2848;
      2857: goto B2857;
      2859: goto B2859;
      2883: goto B2883;
    else D.Trap('invalid continuation') end;
  B2754:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 2764;
    D.Enter(3,D.Frame^);
    Exit;
  B2764:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2768); goto B2768 end else begin D.Step(2767); goto B2767 end;
  B2767:
    D.ReturnFrame();
    Exit;
  B2768:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+62)];
    v6 := LongInt(Int64(v5) + (15));
    D.ForwardWords(v3,v6,10);
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.ExternalWord(D.Target(12),16);
    D.Words[D.Check(Int64(v8)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.ExternalWord(D.Target(12),16);
    D.Words[D.Check(Int64(v10)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+62)];
    D.ResultWord(v13);
    D.ResultWord(3);
    PC := 2799;
    D.Invoke(D.Target(13),27);
    Exit;
  B2799:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := LongInt(Int64(v8) - (1));
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 2817;
    D.Invoke(D.Target(13),38);
    Exit;
  B2817:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+397;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2828); goto B2828 end else begin D.Step(2827); goto B2827 end;
  B2827:
    D.ReturnFrame();
    Exit;
  B2828:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(60)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(59)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2841;
    D.Invoke(D.Target(13),52);
    Exit;
  B2841:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2857); goto B2857 end else begin D.Step(2848); goto B2848 end;
  B2848:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := SarLongInt(v4,1 and 31);
    D.Words[D.Check(D.Frame^+12)] := v5;
    begin D.Step(2859); goto B2859 end;
  B2857:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(2859); goto B2859 end;
  B2859:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+62)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+2)] := v5;
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v6 := D.Words[D.Global(59)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2883;
    D.Invoke(D.Target(13),47);
    Exit;
  B2883:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2886, B2914, B2917, B2929, B2969, B3016, B3024, B3025, B3030, B3031, B3043, B3055, B3067, B3079, B3092, B3102, B3115, B3127, B3139, B3151, B3164, B3176, B3188, B3200, B3213, B3219, B3228, B3234, B3278, B3286, B3287, B3292, B3297, B3298, B3307, B3315, B3319, B3328, B3337, B3342, B3349, B3355, B3365, B3385, B3408, B3452, B3460, B3461, B3466, B3467, B3489, B3499, B3521, B3531, B3553, B3563, B3585, B3595, B3599, B3608, B3610, B3619, B3640, B3650, B3654, B3663, B3665, B3674, B3696, B3706, B3718, B3728, B3737, B3745, B3749, B3755;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      2886: goto B2886;
      2914: goto B2914;
      2917: goto B2917;
      2929: goto B2929;
      2969: goto B2969;
      3016: goto B3016;
      3024: goto B3024;
      3025: goto B3025;
      3030: goto B3030;
      3031: goto B3031;
      3043: goto B3043;
      3055: goto B3055;
      3067: goto B3067;
      3079: goto B3079;
      3092: goto B3092;
      3102: goto B3102;
      3115: goto B3115;
      3127: goto B3127;
      3139: goto B3139;
      3151: goto B3151;
      3164: goto B3164;
      3176: goto B3176;
      3188: goto B3188;
      3200: goto B3200;
      3213: goto B3213;
      3219: goto B3219;
      3228: goto B3228;
      3234: goto B3234;
      3278: goto B3278;
      3286: goto B3286;
      3287: goto B3287;
      3292: goto B3292;
      3297: goto B3297;
      3298: goto B3298;
      3307: goto B3307;
      3315: goto B3315;
      3319: goto B3319;
      3328: goto B3328;
      3337: goto B3337;
      3342: goto B3342;
      3349: goto B3349;
      3355: goto B3355;
      3365: goto B3365;
      3385: goto B3385;
      3408: goto B3408;
      3452: goto B3452;
      3460: goto B3460;
      3461: goto B3461;
      3466: goto B3466;
      3467: goto B3467;
      3489: goto B3489;
      3499: goto B3499;
      3521: goto B3521;
      3531: goto B3531;
      3553: goto B3553;
      3563: goto B3563;
      3585: goto B3585;
      3595: goto B3595;
      3599: goto B3599;
      3608: goto B3608;
      3610: goto B3610;
      3619: goto B3619;
      3640: goto B3640;
      3650: goto B3650;
      3654: goto B3654;
      3663: goto B3663;
      3665: goto B3665;
      3674: goto B3674;
      3696: goto B3696;
      3706: goto B3706;
      3718: goto B3718;
      3728: goto B3728;
      3737: goto B3737;
      3745: goto B3745;
      3749: goto B3749;
      3755: goto B3755;
    else D.Trap('invalid continuation') end;
  B2886:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+14)] := v3;
    D.Words[D.Global(48)] := 1;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Global(50)];
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(2917); goto B2917 end else begin D.Step(2914); goto B2914 end;
  B2914:
    D.Trap('TRAP 72');
    Exit;
  B2917:
    v1 := D.Words[D.Global(59)];
    v2 := D.Words[D.Global(24)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2929;
    D.Invoke(D.Target(13),52);
    Exit;
  B2929:
    v1 := D.Words[D.Global(59)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Global(59)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Cardinal(v8) shl (3 and 31));
    v10 := LongInt(Int64(v9) + (5));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.ExternalWord(D.Target(12),4);
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := LongInt(Int64(v15) + (4));
    D.Words[D.Check(D.Frame^+7)] := v16;
    D.ResultWord(v16);
    D.SaveValues();
    v17 := D.Words[D.Global(59)];
    v18 := D.Words[D.Global(21)];
    v19 := -(1);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v19);
    PC := 2969;
    D.Invoke(D.Target(13),52);
    Exit;
  B2969:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+15)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Global(59)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) - (v12));
    D.Words[D.Check(D.Frame^+8)] := v13;
    D.Words[D.Check(D.Frame^+16)] := v13;
    v14 := D.Reserve(5);
    v15 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v14)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v14)+1)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Check(Int64(v14)+2)] := v19;
    v20 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v14)+3)] := v20;
    v21 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v14)+4)] := v21;
    v22 := D.Words[D.Global(21)];
    v23 := -(1);
    D.ResultWord(15);
    D.ResultWord(v22);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v23);
    PC := 3016;
    D.Invoke(D.Target(16),40);
    Exit;
  B3016:
    D.Release(5);
    v1 := D.ExternalWord(D.Target(16),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3031); goto B3031 end else begin D.Step(3024); goto B3024 end;
  B3024:
    PC := 3025;
    D.Enter(4,D.Frame^);
    Exit;
  B3025:
    v1 := D.ExternalWord(D.Target(16),3);
    D.ResultWord(v1);
    PC := 3030;
    D.Enter(17,D.Frame^);
    Exit;
  B3030:
    D.ReturnFrame();
    Exit;
  B3031:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v1);
    v2 := D.Words[D.Global(22)];
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3043;
    D.Invoke(D.Target(16),42);
    Exit;
  B3043:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3055;
    D.Invoke(D.Target(16),44);
    Exit;
  B3055:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v1);
    v2 := D.Words[D.Global(23)];
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3067;
    D.Invoke(D.Target(16),42);
    Exit;
  B3067:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3079;
    D.Invoke(D.Target(16),44);
    Exit;
  B3079:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v1);
    v2 := D.Words[D.Global(24)];
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3092;
    D.Invoke(D.Target(16),42);
    Exit;
  B3092:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(65);
    D.ResultWord(1);
    PC := 3102;
    D.Invoke(D.Target(16),44);
    Exit;
  B3102:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v1);
    v2 := D.Words[D.Global(25)];
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3115;
    D.Invoke(D.Target(16),42);
    Exit;
  B3115:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Global(25)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3127;
    D.Invoke(D.Target(16),44);
    Exit;
  B3127:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v1);
    v2 := D.Words[D.Global(26)];
    v3 := -(1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3139;
    D.Invoke(D.Target(16),42);
    Exit;
  B3139:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Global(26)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3151;
    D.Invoke(D.Target(16),44);
    Exit;
  B3151:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v1);
    v2 := D.Words[D.Global(27)];
    v3 := -(1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3164;
    D.Invoke(D.Target(16),42);
    Exit;
  B3164:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Global(27)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3176;
    D.Invoke(D.Target(16),44);
    Exit;
  B3176:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v1);
    v2 := D.Words[D.Global(28)];
    v3 := -(1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3188;
    D.Invoke(D.Target(16),42);
    Exit;
  B3188:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Global(28)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3200;
    D.Invoke(D.Target(16),44);
    Exit;
  B3200:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.ExternalWord(D.Target(13),4);
    v4 := SarLongInt(v3,2 and 31);
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(3219); goto B3219 end else begin D.Step(3213); goto B3213 end;
  B3213:
    v1 := D.ExternalWord(D.Target(13),4);
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(3219); goto B3219 end;
  B3219:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(59)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(3) * (v3));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(3234); goto B3234 end else begin D.Step(3228); goto B3228 end;
  B3228:
    v1 := D.Words[D.Global(59)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(3) * (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    begin D.Step(3234); goto B3234 end;
  B3234:
    v1 := D.Reserve(6);
    v2 := D.Check(D.Frame^+11);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) - (8));
    D.Words[D.Check(Int64(v1)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v7) - (v9));
    v11 := LongInt(Int64(v10) + (8));
    D.Words[D.Check(Int64(v1)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v13) + (v13));
    D.Words[D.Check(Int64(v1)+4)] := v14;
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v15 := D.Pool()+398;
    v16 := D.Pool()+399;
    D.ResultWord(v15);
    D.ResultWord(1);
    D.ResultWord(v16);
    D.ResultWord(5);
    D.ResultWord(3);
    PC := 3278;
    D.Invoke(D.Target(16),52);
    Exit;
  B3278:
    D.Release(6);
    v1 := D.ExternalWord(D.Target(16),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3298); goto B3298 end else begin D.Step(3286); goto B3286 end;
  B3286:
    PC := 3287;
    D.Enter(4,D.Frame^);
    Exit;
  B3287:
    v1 := D.ExternalWord(D.Target(16),3);
    D.ResultWord(v1);
    PC := 3292;
    D.Enter(17,D.Frame^);
    Exit;
  B3292:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 3297;
    D.Invoke(D.Target(16),41);
    Exit;
  B3297:
    D.ReturnFrame();
    Exit;
  B3298:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := D.ExternalWord(D.Target(16),5);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3319); goto B3319 end else begin D.Step(3307); goto B3307 end;
  B3307:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+24)];
    D.ResultWord(v3);
    PC := 3315;
    D.Invoke(D.Target(16),50);
    Exit;
  B3315:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 3319;
    D.Invoke(D.Target(16),49);
    Exit;
  B3319:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+25)];
    v3 := D.ExternalWord(D.Target(16),7);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3349); goto B3349 end else begin D.Step(3328); goto B3328 end;
  B3328:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+25)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 3337;
    D.Invoke(D.Target(16),59);
    Exit;
  B3337:
    v1 := D.ExternalWord(D.Target(16),2);
    if v1=0 then begin D.Step(3349); goto B3349 end else begin D.Step(3342); goto B3342 end;
  B3342:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 3349;
    D.Invoke(D.Target(16),56);
    Exit;
  B3349:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+24);
    D.ResultWord(v2);
    PC := 3355;
    D.Invoke(D.Target(16),41);
    Exit;
  B3355:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+24)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+25);
    D.ResultWord(v4);
    PC := 3365;
    D.Invoke(D.Target(16),53);
    Exit;
  B3365:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+25)] := v2;
    v3 := D.Words[D.Global(59)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Reserve(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    D.Words[D.Check(Int64(v6)+0)] := 0;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 3385;
    D.Invoke(D.Target(13),52);
    Exit;
  B3385:
    D.Release(1);
    v1 := D.Words[D.Global(59)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Global(59)];
    v8 := D.Words[D.Global(11)];
    v9 := -(1);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v9);
    PC := 3408;
    D.Invoke(D.Target(13),52);
    Exit;
  B3408:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.Words[D.Check(D.Frame^+15)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Global(59)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Cardinal(v8) shl (3 and 31));
    v10 := LongInt(Int64(v9) + (5));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Reserve(5);
    v12 := D.Check(D.Frame^+12);
    D.Words[D.Check(Int64(v11)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := LongInt(Int64(v14) - (v15));
    D.Words[D.Check(Int64(v11)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v11)+3)] := v17;
    v18 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v11)+4)] := v18;
    v19 := D.Words[D.Global(11)];
    v20 := -(1);
    D.ResultWord(15);
    D.ResultWord(v19);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v20);
    PC := 3452;
    D.Invoke(D.Target(16),40);
    Exit;
  B3452:
    D.Release(5);
    v1 := D.ExternalWord(D.Target(16),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3467); goto B3467 end else begin D.Step(3460); goto B3460 end;
  B3460:
    PC := 3461;
    D.Enter(4,D.Frame^);
    Exit;
  B3461:
    v1 := D.ExternalWord(D.Target(16),3);
    D.ResultWord(v1);
    PC := 3466;
    D.Enter(17,D.Frame^);
    Exit;
  B3466:
    D.ReturnFrame();
    Exit;
  B3467:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v2);
    v3 := D.Words[D.Global(12)];
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(15);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+64)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3489;
    D.Invoke(D.Target(16),42);
    Exit;
  B3489:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(76);
    D.ResultWord(1);
    PC := 3499;
    D.Invoke(D.Target(16),44);
    Exit;
  B3499:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v2);
    v3 := D.Words[D.Global(13)];
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(15);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+65)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3521;
    D.Invoke(D.Target(16),42);
    Exit;
  B3521:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(82);
    D.ResultWord(1);
    PC := 3531;
    D.Invoke(D.Target(16),44);
    Exit;
  B3531:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v2);
    v3 := D.Words[D.Global(14)];
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(15);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+66)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3553;
    D.Invoke(D.Target(16),42);
    Exit;
  B3553:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(85);
    D.ResultWord(1);
    PC := 3563;
    D.Invoke(D.Target(16),44);
    Exit;
  B3563:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v2);
    v3 := D.Words[D.Global(15)];
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(15);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+67)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3585;
    D.Invoke(D.Target(16),42);
    Exit;
  B3585:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(68);
    D.ResultWord(1);
    PC := 3595;
    D.Invoke(D.Target(16),44);
    Exit;
  B3595:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(3610); goto B3610 end else begin D.Step(3599); goto B3599 end;
  B3599:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 3608;
    D.Invoke(D.Target(8),3);
    Exit;
  B3608:
    begin D.Step(3619); goto B3619 end;
  B3610:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 3619;
    D.Invoke(D.Target(8),3);
    Exit;
  B3619:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v2);
    v3 := D.Words[D.Global(18)];
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(15);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3640;
    D.Invoke(D.Target(16),42);
    Exit;
  B3640:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(80);
    D.ResultWord(1);
    PC := 3650;
    D.Invoke(D.Target(16),44);
    Exit;
  B3650:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(3665); goto B3665 end else begin D.Step(3654); goto B3654 end;
  B3654:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 3663;
    D.Invoke(D.Target(8),3);
    Exit;
  B3663:
    begin D.Step(3674); goto B3674 end;
  B3665:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 3674;
    D.Invoke(D.Target(8),3);
    Exit;
  B3674:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v2);
    v3 := D.Pool()+401;
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3696;
    D.Invoke(D.Target(16),42);
    Exit;
  B3696:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(67);
    D.ResultWord(1);
    PC := 3706;
    D.Invoke(D.Target(16),44);
    Exit;
  B3706:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v1);
    v2 := D.Words[D.Global(23)];
    v3 := -(1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3718;
    D.Invoke(D.Target(16),42);
    Exit;
  B3718:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(83);
    D.ResultWord(1);
    PC := 3728;
    D.Invoke(D.Target(16),44);
    Exit;
  B3728:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.ExternalWord(D.Target(16),5);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3749); goto B3749 end else begin D.Step(3737); goto B3737 end;
  B3737:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+23)];
    D.ResultWord(v3);
    PC := 3745;
    D.Invoke(D.Target(16),50);
    Exit;
  B3745:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 3749;
    D.Invoke(D.Target(16),49);
    Exit;
  B3749:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+23);
    D.ResultWord(v2);
    PC := 3755;
    D.Invoke(D.Target(16),41);
    Exit;
  B3755:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+23)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B3760, B3767, B3770, B3773, B3783, B3823, B3853, B3861;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3760: goto B3760;
      3767: goto B3767;
      3770: goto B3770;
      3773: goto B3773;
      3783: goto B3783;
      3823: goto B3823;
      3853: goto B3853;
      3861: goto B3861;
    else D.Trap('invalid continuation') end;
  B3760:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3767;
    D.Enter(3,D.Frame^);
    Exit;
  B3767:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3773); goto B3773 end else begin D.Step(3770); goto B3770 end;
  B3770:
    D.Trap('TRAP 72');
    Exit;
  B3773:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+62)];
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 3783;
    D.Invoke(D.Target(13),27);
    Exit;
  B3783:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+62)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+62)];
    v7 := LongInt(Int64(v6) + (15));
    D.Words[D.Check(Int64(v2)+1)] := v7;
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.Words[D.Check(Int64(v2)+3)] := 0;
    v8 := D.Words[D.Global(59)];
    v9 := D.Pool()+402;
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(4);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Pool()+404;
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 3823;
    D.Invoke(D.Target(13),47);
    Exit;
  B3823:
    D.Release(5);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+62)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+62)];
    v6 := LongInt(Int64(v5) + (15));
    D.Words[D.Check(Int64(v1)+1)] := v6;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v7 := D.Words[D.Global(59)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 3853;
    D.Invoke(D.Target(13),47);
    Exit;
  B3853:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    D.ResultWord(v2);
    PC := 3861;
    D.Invoke(D.Target(13),3);
    Exit;
  B3861:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B3862, B3869, B3872, B3875, B3885, B3925, B3955, B3963;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3862: goto B3862;
      3869: goto B3869;
      3872: goto B3872;
      3875: goto B3875;
      3885: goto B3885;
      3925: goto B3925;
      3955: goto B3955;
      3963: goto B3963;
    else D.Trap('invalid continuation') end;
  B3862:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3869;
    D.Enter(3,D.Frame^);
    Exit;
  B3869:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3875); goto B3875 end else begin D.Step(3872); goto B3872 end;
  B3872:
    D.Trap('TRAP 72');
    Exit;
  B3875:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+61)];
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 3885;
    D.Invoke(D.Target(13),27);
    Exit;
  B3885:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+61)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+61)];
    v7 := LongInt(Int64(v6) + (15));
    D.Words[D.Check(Int64(v2)+1)] := v7;
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.Words[D.Check(Int64(v2)+3)] := 0;
    v8 := D.Words[D.Global(59)];
    v9 := D.Pool()+405;
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(4);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Pool()+407;
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 3925;
    D.Invoke(D.Target(13),47);
    Exit;
  B3925:
    D.Release(5);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+61)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+61)];
    v6 := LongInt(Int64(v5) + (15));
    D.Words[D.Check(Int64(v1)+1)] := v6;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v7 := D.Words[D.Global(59)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 3955;
    D.Invoke(D.Target(13),47);
    Exit;
  B3955:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    D.ResultWord(v2);
    PC := 3963;
    D.Invoke(D.Target(13),3);
    Exit;
  B3963:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B3964, B3975, B3978, B3988, B3991, B3998, B3999, B4005, B4017, B4027, B4032, B4046, B4053, B4067;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3964: goto B3964;
      3975: goto B3975;
      3978: goto B3978;
      3988: goto B3988;
      3991: goto B3991;
      3998: goto B3998;
      3999: goto B3999;
      4005: goto B4005;
      4017: goto B4017;
      4027: goto B4027;
      4032: goto B4032;
      4046: goto B4046;
      4053: goto B4053;
      4067: goto B4067;
    else D.Trap('invalid continuation') end;
  B3964:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 1);
    if v4=0 then begin D.Step(3978); goto B3978 end else begin D.Step(3975); goto B3975 end;
  B3975:
    D.Trap('TRAP 72');
    Exit;
  B3978:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(50)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(3991); goto B3991 end else begin D.Step(3988); goto B3988 end;
  B3988:
    D.Trap('TRAP 72');
    Exit;
  B3991:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3999); goto B3999 end else begin D.Step(3998); goto B3998 end;
  B3998:
    D.ReturnFrame();
    Exit;
  B3999:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+73)];
    D.Words[D.Check(Int64(v1)+72)] := v2;
    begin D.Step(4005); goto B4005 end;
  B4005:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 > 4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(4027); goto B4027 end else begin D.Step(4017); goto B4017 end;
  B4017:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := LongInt(Int64(v2) + (v2));
    D.Words[D.Check(Int64(v1)+72)] := v3;
    begin D.Step(4005); goto B4005 end;
  B4027:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4046); goto B4046 end else begin D.Step(4032); goto B4032 end;
  B4032:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(12),16);
    v3 := D.ExternalWord(D.Target(12),15);
    v4 := D.ExternalWord(D.Target(12),16);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4046;
    D.Invoke(D.Target(12),9);
    Exit;
  B4046:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4067); goto B4067 end else begin D.Step(4053); goto B4053 end;
  B4053:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(12),14);
    v3 := D.ExternalWord(D.Target(12),15);
    v4 := D.ExternalWord(D.Target(12),16);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4067;
    D.Invoke(D.Target(12),9);
    Exit;
  B4067:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+22)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B4072, B4080, B4085, B4086, B4091, B4093, B4097, B4112;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4072: goto B4072;
      4080: goto B4080;
      4085: goto B4085;
      4086: goto B4086;
      4091: goto B4091;
      4093: goto B4093;
      4097: goto B4097;
      4112: goto B4112;
    else D.Trap('invalid continuation') end;
  B4072:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(4086); goto B4086 end else begin D.Step(4080); goto B4080 end;
  B4080:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 4085;
    D.Enter(26,v3);
    Exit;
  B4085:
    D.ReturnFrame();
    Exit;
  B4086:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(4093); goto B4093 end else begin D.Step(4091); goto B4091 end;
  B4091:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4093:
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(4097); goto B4097 end;
  B4097:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v5,v6,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v7 >= v8);
    if v9=0 then begin D.Step(4097); goto B4097 end else begin D.Step(4112); goto B4112 end;
  B4112:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B4114, B4122, B4134, B4141, B4146, B4162, B4165, B4170, B4186, B4189, B4205, B4207, B4208, B4220, B4224, B4225, B4232, B4236, B4241, B4245, B4249, B4250, B4257, B4261, B4266, B4273, B4277, B4278, B4283, B4305, B4309, B4314, B4337, B4342, B4346, B4355, B4360, B4361, B4375, B4379, B4383, B4395, B4398, B4463, B4490, B4507, B4524;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      4114: goto B4114;
      4122: goto B4122;
      4134: goto B4134;
      4141: goto B4141;
      4146: goto B4146;
      4162: goto B4162;
      4165: goto B4165;
      4170: goto B4170;
      4186: goto B4186;
      4189: goto B4189;
      4205: goto B4205;
      4207: goto B4207;
      4208: goto B4208;
      4220: goto B4220;
      4224: goto B4224;
      4225: goto B4225;
      4232: goto B4232;
      4236: goto B4236;
      4241: goto B4241;
      4245: goto B4245;
      4249: goto B4249;
      4250: goto B4250;
      4257: goto B4257;
      4261: goto B4261;
      4266: goto B4266;
      4273: goto B4273;
      4277: goto B4277;
      4278: goto B4278;
      4283: goto B4283;
      4305: goto B4305;
      4309: goto B4309;
      4314: goto B4314;
      4337: goto B4337;
      4342: goto B4342;
      4346: goto B4346;
      4355: goto B4355;
      4360: goto B4360;
      4361: goto B4361;
      4375: goto B4375;
      4379: goto B4379;
      4383: goto B4383;
      4395: goto B4395;
      4398: goto B4398;
      4463: goto B4463;
      4490: goto B4490;
      4507: goto B4507;
      4524: goto B4524;
    else D.Trap('invalid continuation') end;
  B4114:
    D.SaveValues();
    D.Reserve(12);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 1);
    if v2=0 then begin D.Step(4208); goto B4208 end else begin D.Step(4122); goto B4122 end;
  B4122:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4134;
    D.Invoke(D.Target(13),34);
    Exit;
  B4134:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4207); goto B4207 end else begin D.Step(4141); goto B4141 end;
  B4141:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4165); goto B4165 end else begin D.Step(4146); goto B4146 end;
  B4146:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4162;
    D.Invoke(D.Target(13),34);
    Exit;
  B4162:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4165:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4189); goto B4189 end else begin D.Step(4170); goto B4170 end;
  B4170:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 4186;
    D.Invoke(D.Target(13),34);
    Exit;
  B4186:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4189:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4205;
    D.Invoke(D.Target(13),34);
    Exit;
  B4205:
    D.Release(1);
    begin D.Step(4207); goto B4207 end;
  B4207:
    D.ReturnFrame();
    Exit;
  B4208:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(4241); goto B4241 end else begin D.Step(4220); goto B4220 end;
  B4220:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4225); goto B4225 end else begin D.Step(4224); goto B4224 end;
  B4224:
    D.ReturnFrame();
    Exit;
  B4225:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4236); goto B4236 end else begin D.Step(4232); goto B4232 end;
  B4232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(4375); goto B4375 end;
  B4236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(4375); goto B4375 end;
  B4241:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4266); goto B4266 end else begin D.Step(4245); goto B4245 end;
  B4245:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4250); goto B4250 end else begin D.Step(4249); goto B4249 end;
  B4249:
    D.ReturnFrame();
    Exit;
  B4250:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4261); goto B4261 end else begin D.Step(4257); goto B4257 end;
  B4257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(4375); goto B4375 end;
  B4261:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(4375); goto B4375 end;
  B4266:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Abs(v1);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Abs(v3);
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(4346); goto B4346 end else begin D.Step(4273); goto B4273 end;
  B4273:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4278); goto B4278 end else begin D.Step(4277); goto B4277 end;
  B4277:
    D.ReturnFrame();
    Exit;
  B4278:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4314); goto B4314 end else begin D.Step(4283); goto B4283 end;
  B4283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (20 and 31));
    v3 := LongInt(Int64(v2) + (741455));
    v4 := KronosDivide(v3,1482911,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(4309); goto B4309 end else begin D.Step(4305); goto B4305 end;
  B4305:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(4375); goto B4375 end;
  B4309:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(4375); goto B4375 end;
  B4314:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (20 and 31));
    v3 := LongInt(Int64(v2) + (741455));
    v4 := KronosDivide(v3,1482911,kdDiv);
    v5 := -(v4);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(4342); goto B4342 end else begin D.Step(4337); goto B4337 end;
  B4337:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(4375); goto B4375 end;
  B4342:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(4375); goto B4375 end;
  B4346:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) * (v1));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) * (v3));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 4355;
    D.Enter(26,D.Frame^);
    Exit;
  B4355:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4361); goto B4361 end else begin D.Step(4360); goto B4360 end;
  B4360:
    D.ReturnFrame();
    Exit;
  B4361:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdQuot);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := D.Words[D.Check(D.Frame^+11)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v8,v9,kdQuot);
    D.Words[D.Check(D.Frame^+13)] := v10;
    begin D.Step(4375); goto B4375 end;
  B4375:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4398); goto B4398 end else begin D.Step(4379); goto B4379 end;
  B4379:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4398); goto B4398 end else begin D.Step(4383); goto B4383 end;
  B4383:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4395;
    D.Invoke(D.Target(13),34);
    Exit;
  B4395:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4398:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+15)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+18)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+19)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(Int64(v13) - (v14));
    D.Words[D.Check(D.Frame^+16)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+12)];
    v18 := LongInt(Int64(v16) + (v17));
    D.Words[D.Check(D.Frame^+17)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+13)];
    v21 := LongInt(Int64(v19) + (v20));
    D.Words[D.Check(D.Frame^+20)] := v21;
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := LongInt(Int64(v22) - (v23));
    D.Words[D.Check(D.Frame^+21)] := v24;
    v25 := D.Reserve(4);
    v26 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v25)+0)] := v26;
    v27 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v25)+1)] := v27;
    v28 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v25)+2)] := v28;
    v29 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v25)+3)] := v29;
    v30 := D.Words[D.Check(D.Frame^+17)];
    v31 := D.Words[D.Check(D.Frame^+21)];
    v32 := D.Words[D.Check(D.Frame^+16)];
    v33 := D.Words[D.Check(D.Frame^+20)];
    v34 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v30);
    D.ResultWord(v31);
    D.ResultWord(v32);
    D.ResultWord(v33);
    D.ResultWord(v34);
    PC := 4463;
    D.Invoke(D.Target(13),42);
    Exit;
  B4463:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(D.Frame^+19)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4490;
    D.Invoke(D.Target(13),42);
    Exit;
  B4490:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+18)];
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4507;
    D.Invoke(D.Target(13),34);
    Exit;
  B4507:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(D.Frame^+21)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4524;
    D.Invoke(D.Target(13),34);
    Exit;
  B4524:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B4527, B4540, B4584, B4591, B4596, B4598, B4606, B4607, B4643;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      4527: goto B4527;
      4540: goto B4540;
      4584: goto B4584;
      4591: goto B4591;
      4596: goto B4596;
      4598: goto B4598;
      4606: goto B4606;
      4607: goto B4607;
      4643: goto B4643;
    else D.Trap('invalid continuation') end;
  B4527:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4540;
    D.Invoke(D.Target(5),58);
    Exit;
  B4540:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+20)];
    v10 := LongInt(Int64(v7) - (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+22)];
    if v12=0 then D.Trap('division by zero');
    v13 := KronosDivide(v10,v12,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v13;
    v14 := D.Words[D.Check(D.Frame^+14)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+21)];
    v18 := LongInt(Int64(v15) - (v17));
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(Int64(v19)+22)];
    if v20=0 then D.Trap('division by zero');
    v21 := KronosDivide(v18,v20,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v21;
    v22 := D.Words[D.Check(D.Frame^+14)];
    v23 := D.Words[D.Check(Int64(v22)+4)];
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := D.Words[D.Check(Int64(v24)+22)];
    if v25=0 then D.Trap('division by zero');
    v26 := KronosDivide(v23,v25,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v26;
    v27 := D.Words[D.Check(D.Frame^+14)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := D.Words[D.Check(D.Frame^+14)];
    v30 := D.Words[D.Check(Int64(v29)+2)];
    v31 := Ord(v28 = v30);
    if v31=0 then begin D.Step(4607); goto B4607 end else begin D.Step(4584); goto B4584 end;
  B4584:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(4607); goto B4607 end else begin D.Step(4591); goto B4591 end;
  B4591:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(4598); goto B4598 end else begin D.Step(4596); goto B4596 end;
  B4596:
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(4598); goto B4598 end;
  B4598:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4606;
    D.Invoke(D.Target(13),45);
    Exit;
  B4606:
    D.ReturnFrame();
    Exit;
  B4607:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+22)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+21)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+22)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v13,v15,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v16;
    v17 := D.Reserve(2);
    v18 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v17)+0)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v17)+1)] := v19;
    v20 := D.Words[D.Check(D.Frame^+8)];
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := D.Words[D.Check(D.Frame^+10)];
    v23 := D.Words[D.Check(D.Frame^+11)];
    v24 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(v24);
    PC := 4643;
    D.Enter(25,D.Frame^);
    Exit;
  B4643:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B4646, B4715;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43: LongInt;
  begin
    case PC of
      4646: goto B4646;
      4715: goto B4715;
    else D.Trap('invalid continuation') end;
  B4646:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+20)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+22)];
    v11 := LongInt(Int64(v8) * (v10));
    v12 := LongInt(Int64(v6) + (v11));
    D.Words[D.Check(Int64(v4)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+21)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+22)];
    v20 := LongInt(Int64(v17) * (v19));
    v21 := LongInt(Int64(v15) + (v20));
    D.Words[D.Check(Int64(v13)+1)] := v21;
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(Int64(v24)+2)];
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Check(Int64(v26)+22)];
    v28 := LongInt(Int64(v25) * (v27));
    v29 := LongInt(Int64(v23) + (v28));
    v30 := LongInt(Int64(v29) - (1));
    D.Words[D.Check(Int64(v22)+2)] := v30;
    v31 := D.Words[D.Check(D.Frame^+7)];
    v32 := D.Words[D.Check(Int64(v31)+1)];
    v33 := D.Words[D.Check(D.Frame^+4)];
    v34 := D.Words[D.Check(Int64(v33)+3)];
    v35 := D.Words[D.Check(D.Frame^+6)];
    v36 := D.Words[D.Check(Int64(v35)+22)];
    v37 := LongInt(Int64(v34) * (v36));
    v38 := LongInt(Int64(v32) + (v37));
    v39 := LongInt(Int64(v38) - (1));
    D.Words[D.Check(Int64(v31)+3)] := v39;
    v40 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v40)+5)] := 0;
    v41 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v41)+4)] := 0;
    v42 := D.Words[D.Check(D.Frame^+5)];
    v43 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v42);
    D.ResultWord(v43);
    PC := 4715;
    D.Invoke(D.Target(5),57);
    Exit;
  B4715:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B4716, B4739, B4742, B4751, B4752, B4769, B4812, B4819, B4825, B4836, B4843, B4849, B4863;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      4716: goto B4716;
      4739: goto B4739;
      4742: goto B4742;
      4751: goto B4751;
      4752: goto B4752;
      4769: goto B4769;
      4812: goto B4812;
      4819: goto B4819;
      4825: goto B4825;
      4836: goto B4836;
      4843: goto B4843;
      4849: goto B4849;
      4863: goto B4863;
    else D.Trap('invalid continuation') end;
  B4716:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v6 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+13)];
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Global(50)];
    v12 := Ord(v10 <> v11);
    if v12=0 then begin D.Step(4742); goto B4742 end else begin D.Step(4739); goto B4739 end;
  B4739:
    D.Trap('TRAP 72');
    Exit;
  B4742:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.ExternalWord(D.Target(5),5);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(4752); goto B4752 end else begin D.Step(4751); goto B4751 end;
  B4751:
    D.ReturnFrame();
    Exit;
  B4752:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v5,v6,4);
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(2);
    PC := 4769;
    D.Invoke(D.Target(13),27);
    Exit;
  B4769:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v2)+19);
    D.ForwardWords(v1,v3,4);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+72)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+22)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+20)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+22)];
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v11,v13,kdDiv);
    D.Words[D.Check(Int64(v9)+0)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+21)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+22)];
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v17,v19,kdDiv);
    D.Words[D.Check(Int64(v15)+1)] := v20;
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := Abs(v22);
    v24 := D.Words[D.Check(D.Frame^+8)];
    if v24=0 then D.Trap('division by zero');
    v25 := KronosDivide(v23,v24,kdMod);
    D.Words[D.Check(Int64(v21)+0)] := v25;
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := D.Words[D.Check(Int64(v26)+0)];
    if v27=0 then begin D.Step(4825); goto B4825 end else begin D.Step(4812); goto B4812 end;
  B4812:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(4825); goto B4825 end else begin D.Step(4819); goto B4819 end;
  B4819:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    begin D.Step(4825); goto B4825 end;
  B4825:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Abs(v2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdMod);
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if v7=0 then begin D.Step(4849); goto B4849 end else begin D.Step(4836); goto B4836 end;
  B4836:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(4849); goto B4849 end else begin D.Step(4843); goto B4843 end;
  B4843:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+1)] := v5;
    begin D.Step(4849); goto B4849 end;
  B4849:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+2)] := 12;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v6);
    PC := 4863;
    D.Invoke(D.Target(13),32);
    Exit;
  B4863:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B4864, B4867, B4895;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      4864: goto B4864;
      4867: goto B4867;
      4895: goto B4895;
    else D.Trap('invalid continuation') end;
  B4864:
    D.Reserve(1);
    PC := 4867;
    D.Enter(4,D.Frame^);
    Exit;
  B4867:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (15));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+9)];
    v17 := LongInt(Int64(v14) + (v16));
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(Int64(v18)+4)];
    v20 := D.Words[D.Check(Int64(v19)+2)];
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+4)];
    v23 := D.Words[D.Check(Int64(v22)+3)];
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v17);
    D.ResultWord(v20);
    D.ResultWord(v23);
    PC := 4895;
    D.Invoke(D.Target(13),14);
    Exit;
  B4895:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B4896, B4933, B4964, B4976, B4979, B4988, B4990, B4991, B4995, B4999, B5004, B5017, B5022, B5024, B5025, B5040, B5041, B5044, B5050, B5057, B5067, B5069, B5072, B5075, B5079, B5082, B5083, B5091, B5094, B5095, B5099, B5101;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      4896: goto B4896;
      4933: goto B4933;
      4964: goto B4964;
      4976: goto B4976;
      4979: goto B4979;
      4988: goto B4988;
      4990: goto B4990;
      4991: goto B4991;
      4995: goto B4995;
      4999: goto B4999;
      5004: goto B5004;
      5017: goto B5017;
      5022: goto B5022;
      5024: goto B5024;
      5025: goto B5025;
      5040: goto B5040;
      5041: goto B5041;
      5044: goto B5044;
      5050: goto B5050;
      5057: goto B5057;
      5067: goto B5067;
      5069: goto B5069;
      5072: goto B5072;
      5075: goto B5075;
      5079: goto B5079;
      5082: goto B5082;
      5083: goto B5083;
      5091: goto B5091;
      5094: goto B5094;
      5095: goto B5095;
      5099: goto B5099;
      5101: goto B5101;
    else D.Trap('invalid continuation') end;
  B4896:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+13)] := v6;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) + (15));
    D.ForwardWords(v7,v9,10);
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := LongInt(Int64(v10) + (4));
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v11,v12,4);
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v13);
    D.ResultWord(2);
    PC := 4933;
    D.Invoke(D.Target(13),27);
    Exit;
  B4933:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := LongInt(Int64(v14) - (1));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+3)];
    v20 := LongInt(Int64(v17) + (v19));
    v21 := LongInt(Int64(v20) - (1));
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v15);
    D.ResultWord(v21);
    PC := 4964;
    D.Invoke(D.Target(13),38);
    Exit;
  B4964:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(50)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(4979); goto B4979 end else begin D.Step(4976); goto B4976 end;
  B4976:
    D.Trap('TRAP 72');
    Exit;
  B4979:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.ExternalWord(D.Target(5),5);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(4991); goto B4991 end else begin D.Step(4988); goto B4988 end;
  B4988:
    PC := 4990;
    D.Enter(31,D.Frame^);
    Exit;
  B4990:
    D.ReturnFrame();
    Exit;
  B4991:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(4999); goto B4999 end else begin D.Step(4995); goto B4995 end;
  B4995:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4999;
    D.Enter(29,D.Frame^);
    Exit;
  B4999:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5004;
    D.Enter(28,D.Frame^);
    Exit;
  B5004:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Check(D.Frame^+14);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 5017;
    D.Invoke(D.Target(5),63);
    Exit;
  B5017:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5025); goto B5025 end else begin D.Step(5022); goto B5022 end;
  B5022:
    PC := 5024;
    D.Enter(31,D.Frame^);
    Exit;
  B5024:
    D.ReturnFrame();
    Exit;
  B5025:
    D.Words[D.Check(D.Frame^+9)] := 32;
    D.Words[D.Check(D.Frame^+10)] := 64;
    v1 := D.ExternalWord(D.Target(17),5);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := -(3);
    D.ResultWord(v2);
    PC := 5040;
    D.Invoke(D.Target(17),3);
    Exit;
  B5040:
    PC := 5041;
    D.Enter(5,D.Frame^);
    Exit;
  B5041:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(5044); goto B5044 end;
  B5044:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5050;
    D.Enter(27,D.Frame^);
    Exit;
  B5050:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5083); goto B5083 end else begin D.Step(5057); goto B5057 end;
  B5057:
    D.Words[D.Check(D.Frame^+9)] := 32;
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5072); goto B5072 end else begin D.Step(5067); goto B5067 end;
  B5067:
    PC := 5069;
    D.Enter(31,D.Frame^);
    Exit;
  B5069:
    D.Words[D.Check(D.Frame^+10)] := 64;
    begin D.Step(5072); goto B5072 end;
  B5072:
    PC := 5075;
    D.Invoke(D.Target(6),2);
    Exit;
  B5075:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5082); goto B5082 end else begin D.Step(5079); goto B5079 end;
  B5079:
    PC := 5082;
    D.Invoke(D.Target(17),2);
    Exit;
  B5082:
    PC := 5083;
    D.Enter(5,D.Frame^);
    Exit;
  B5083:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Check(D.Frame^+14);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5091;
    D.Invoke(D.Target(5),64);
    Exit;
  B5091:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5044); goto B5044 end else begin D.Step(5094); goto B5094 end;
  B5094:
    PC := 5095;
    D.Enter(4,D.Frame^);
    Exit;
  B5095:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 5099;
    D.Invoke(D.Target(17),3);
    Exit;
  B5099:
    PC := 5101;
    D.Enter(31,D.Frame^);
    Exit;
  B5101:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B5102, B5121, B5124, B5126, B5127, B5132, B5137, B5143, B5157, B5162, B5163, B5167, B5176, B5184, B5187;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5102: goto B5102;
      5121: goto B5121;
      5124: goto B5124;
      5126: goto B5126;
      5127: goto B5127;
      5132: goto B5132;
      5137: goto B5137;
      5143: goto B5143;
      5157: goto B5157;
      5162: goto B5162;
      5163: goto B5163;
      5167: goto B5167;
      5176: goto B5176;
      5184: goto B5184;
      5187: goto B5187;
    else D.Trap('invalid continuation') end;
  B5102:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6=0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(5124); goto B5124 end end else begin D.Step(5121); goto B5121 end;
  B5121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(5124); goto B5124 end;
  B5124:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5127); goto B5127 end else begin D.Step(5126); goto B5126 end;
  B5126:
    D.ReturnFrame();
    Exit;
  B5127:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=0 then begin D.Step(5137); goto B5137 end else begin D.Step(5132); goto B5132 end;
  B5132:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5137;
    D.Enter(29,D.Frame^);
    Exit;
  B5137:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5143;
    D.Enter(28,D.Frame^);
    Exit;
  B5143:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v6)+18)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 5157;
    D.Invoke(D.Target(5),63);
    Exit;
  B5157:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5163); goto B5163 end else begin D.Step(5162); goto B5162 end;
  B5162:
    D.ReturnFrame();
    Exit;
  B5163:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    begin D.Step(5167); goto B5167 end;
  B5167:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5176;
    D.Enter(27,D.Frame^);
    Exit;
  B5176:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5184;
    D.Invoke(D.Target(5),64);
    Exit;
  B5184:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5167); goto B5167 end else begin D.Step(5187); goto B5187 end;
  B5187:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B5188, B5196, B5199, B5203, B5206, B5208, B5240, B5254, B5266, B5284, B5286, B5291, B5297, B5304, B5314, B5316, B5331, B5336, B5337, B5338, B5353, B5358, B5361, B5364;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      5188: goto B5188;
      5196: goto B5196;
      5199: goto B5199;
      5203: goto B5203;
      5206: goto B5206;
      5208: goto B5208;
      5240: goto B5240;
      5254: goto B5254;
      5266: goto B5266;
      5284: goto B5284;
      5286: goto B5286;
      5291: goto B5291;
      5297: goto B5297;
      5304: goto B5304;
      5314: goto B5314;
      5316: goto B5316;
      5331: goto B5331;
      5336: goto B5336;
      5337: goto B5337;
      5338: goto B5338;
      5353: goto B5353;
      5358: goto B5358;
      5361: goto B5361;
      5364: goto B5364;
    else D.Trap('invalid continuation') end;
  B5188:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    begin D.Step(5196); goto B5196 end;
  B5196:
    PC := 5199;
    D.Invoke(D.Target(6),2);
    Exit;
  B5199:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5208); goto B5208 end else begin D.Step(5203); goto B5203 end;
  B5203:
    PC := 5206;
    D.Invoke(D.Target(17),2);
    Exit;
  B5206:
    begin D.Step(5196); goto B5196 end;
  B5208:
    v1 := D.ExternalWord(D.Target(17),6);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v1) - (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v5) - (v8));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.ExternalWord(D.Target(17),7);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v10) - (v13));
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    v17 := D.Words[D.Check(Int64(v16)+9)];
    v18 := LongInt(Int64(v14) - (v17));
    D.Words[D.Check(D.Frame^+5)] := v18;
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := D.Words[D.Check(Int64(v20)+7)];
    v22 := D.Words[D.Check(Int64(v21)+64)];
    v23 := Ord(v19 < v22);
    if v23=0 then begin D.Step(5254); goto B5254 end else begin D.Step(5240); goto B5240 end;
  B5240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(Int64(v3)+64)];
    v5 := LongInt(Int64(v1) - (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(Int64(v7)+68)];
    v9 := LongInt(Int64(v5) - (v8));
    D.Words[D.Check(D.Frame^+4)] := v9;
    begin D.Step(5286); goto B5286 end;
  B5254:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v6)+65)];
    v8 := LongInt(Int64(v4) - (v7));
    v9 := Ord(v1 >= v8);
    if v9=0 then begin D.Step(5284); goto B5284 end else begin D.Step(5266); goto B5266 end;
  B5266:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v1) - (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(Int64(v7)+65)];
    v9 := LongInt(Int64(v5) + (v8));
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := D.Words[D.Check(Int64(v11)+68)];
    v13 := LongInt(Int64(v9) + (v12));
    D.Words[D.Check(D.Frame^+4)] := v13;
    begin D.Step(5286); goto B5286 end;
  B5284:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(5286); goto B5286 end;
  B5286:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5297); goto B5297 end else begin D.Step(5291); goto B5291 end;
  B5291:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (8));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5316); goto B5316 end;
  B5297:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v1 >= v4);
    if v5=0 then begin D.Step(5314); goto B5314 end else begin D.Step(5304); goto B5304 end;
  B5304:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v1) - (v4));
    v6 := LongInt(Int64(v5) + (8));
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(5316); goto B5316 end;
  B5314:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(5316); goto B5316 end;
  B5316:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(5337); goto B5337 end else begin D.Step(5331); goto B5331 end;
  B5331:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5337); goto B5337 end else begin D.Step(5336); goto B5336 end;
  B5336:
    D.ReturnFrame();
    Exit;
  B5337:
    PC := 5338;
    D.Enter(4,D.Frame^);
    Exit;
  B5338:
    v1 := D.ExternalWord(D.Target(17),6);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.ExternalWord(D.Target(17),7);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) - (v7));
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 5353;
    D.Invoke(D.Target(17),4);
    Exit;
  B5353:
    D.ResultWord(40);
    PC := 5358;
    D.Invoke(D.Target(6),3);
    Exit;
  B5358:
    PC := 5361;
    D.Invoke(D.Target(6),2);
    Exit;
  B5361:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5196); goto B5196 end else begin D.Step(5364); goto B5364 end;
  B5364:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B5365, B5393, B5394, B5401, B5404, B5414, B5418, B5420, B5424, B5428, B5429, B5434, B5448, B5451, B5460, B5463, B5472, B5483, B5494, B5499, B5508, B5511, B5522, B5533, B5538, B5547, B5550, B5554, B5565, B5571, B5572, B5575, B5578, B5594;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5365: goto B5365;
      5393: goto B5393;
      5394: goto B5394;
      5401: goto B5401;
      5404: goto B5404;
      5414: goto B5414;
      5418: goto B5418;
      5420: goto B5420;
      5424: goto B5424;
      5428: goto B5428;
      5429: goto B5429;
      5434: goto B5434;
      5448: goto B5448;
      5451: goto B5451;
      5460: goto B5460;
      5463: goto B5463;
      5472: goto B5472;
      5483: goto B5483;
      5494: goto B5494;
      5499: goto B5499;
      5508: goto B5508;
      5511: goto B5511;
      5522: goto B5522;
      5533: goto B5533;
      5538: goto B5538;
      5547: goto B5547;
      5550: goto B5550;
      5554: goto B5554;
      5565: goto B5565;
      5571: goto B5571;
      5572: goto B5572;
      5575: goto B5575;
      5578: goto B5578;
      5594: goto B5594;
    else D.Trap('invalid continuation') end;
  B5365:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+13)];
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(Int64(v8)+18)];
    v10 := D.ExternalWord(D.Target(5),5);
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(5394); goto B5394 end else begin D.Step(5393); goto B5393 end;
  B5393:
    D.ReturnFrame();
    Exit;
  B5394:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(50)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(5404); goto B5404 end else begin D.Step(5401); goto B5401 end;
  B5401:
    D.Trap('TRAP 72');
    Exit;
  B5404:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(5420); goto B5420 end else begin D.Step(5414); goto B5414 end;
  B5414:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5420); goto B5420 end else begin D.Step(5418); goto B5418 end;
  B5418:
    PC := 5420;
    D.Enter(34,D.Frame^);
    Exit;
  B5420:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5429); goto B5429 end else begin D.Step(5424); goto B5424 end;
  B5424:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5429); goto B5429 end else begin D.Step(5428); goto B5428 end;
  B5428:
    D.ReturnFrame();
    Exit;
  B5429:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 5434;
    D.Invoke(D.Target(13),27);
    Exit;
  B5434:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v2)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 5448;
    D.Invoke(D.Target(13),40);
    Exit;
  B5448:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(5460); goto B5460 end else begin D.Step(5451); goto B5451 end;
  B5451:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+22)];
    v6 := LongInt(Int64(v3) * (v5));
    Inc(D.Words[D.Check(v2)],v6);
    begin D.Step(5460); goto B5460 end;
  B5460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5472); goto B5472 end else begin D.Step(5463); goto B5463 end;
  B5463:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+21);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+22)];
    v6 := LongInt(Int64(v3) * (v5));
    Inc(D.Words[D.Check(v2)],v6);
    begin D.Step(5472); goto B5472 end;
  B5472:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (4));
    D.ForwardWords(v1,v3,4);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(5494); goto B5494 end else begin D.Step(5483); goto B5483 end;
  B5483:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    begin D.Step(5511); goto B5511 end;
  B5494:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5508); goto B5508 end else begin D.Step(5499); goto B5499 end;
  B5499:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := -(v3);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(5511); goto B5511 end;
  B5508:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(5511); goto B5511 end;
  B5511:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (4));
    D.ForwardWords(v1,v3,4);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(5533); goto B5533 end else begin D.Step(5522); goto B5522 end;
  B5522:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    begin D.Step(5550); goto B5550 end;
  B5533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(5547); goto B5547 end else begin D.Step(5538); goto B5538 end;
  B5538:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := -(v3);
    D.Words[D.Check(Int64(v2)+3)] := v4;
    begin D.Step(5550); goto B5550 end;
  B5547:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(5550); goto B5550 end;
  B5550:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(5571); goto B5571 end else begin D.Step(5554); goto B5554 end;
  B5554:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    Dec(D.Words[D.Check(v2)],v4);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(5571); goto B5571 end else begin D.Step(5565); goto B5565 end;
  B5565:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    Inc(D.Words[D.Check(v2)],v4);
    begin D.Step(5571); goto B5571 end;
  B5571:
    PC := 5572;
    D.Enter(4,D.Frame^);
    Exit;
  B5572:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 5575;
    D.Enter(33,D.Frame^);
    Exit;
  B5575:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 5578;
    D.Enter(33,D.Frame^);
    Exit;
  B5578:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (15));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 5594;
    D.Invoke(D.Target(13),14);
    Exit;
  B5594:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B5595, B5610, B5613, B5622, B5623, B5629, B5639, B5648, B5652, B5660, B5669, B5673, B5681, B5686, B5690, B5692, B5705, B5710, B5712, B5725, B5730, B5732, B5739, B5746, B5751, B5753, B5765, B5771, B5777;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5595: goto B5595;
      5610: goto B5610;
      5613: goto B5613;
      5622: goto B5622;
      5623: goto B5623;
      5629: goto B5629;
      5639: goto B5639;
      5648: goto B5648;
      5652: goto B5652;
      5660: goto B5660;
      5669: goto B5669;
      5673: goto B5673;
      5681: goto B5681;
      5686: goto B5686;
      5690: goto B5690;
      5692: goto B5692;
      5705: goto B5705;
      5710: goto B5710;
      5712: goto B5712;
      5725: goto B5725;
      5730: goto B5730;
      5732: goto B5732;
      5739: goto B5739;
      5746: goto B5746;
      5751: goto B5751;
      5753: goto B5753;
      5765: goto B5765;
      5771: goto B5771;
      5777: goto B5777;
    else D.Trap('invalid continuation') end;
  B5595:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(50)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(5613); goto B5613 end else begin D.Step(5610); goto B5610 end;
  B5610:
    D.Trap('TRAP 72');
    Exit;
  B5613:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.ExternalWord(D.Target(5),5);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(5623); goto B5623 end else begin D.Step(5622); goto B5622 end;
  B5622:
    D.ReturnFrame();
    Exit;
  B5623:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(1);
    PC := 5629;
    D.Invoke(D.Target(12),8);
    Exit;
  B5629:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Check(D.Frame^+10);
    v4 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5639;
    D.Invoke(D.Target(5),8);
    Exit;
  B5639:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(5652); goto B5652 end else begin D.Step(5648); goto B5648 end;
  B5648:
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(5660); goto B5660 end;
  B5652:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+14)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v6;
    begin D.Step(5660); goto B5660 end;
  B5660:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(5673); goto B5673 end else begin D.Step(5669); goto B5669 end;
  B5669:
    D.Words[D.Check(D.Frame^+13)] := 1;
    begin D.Step(5681); goto B5681 end;
  B5673:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+15)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdDiv);
    D.Words[D.Check(D.Frame^+13)] := v6;
    begin D.Step(5681); goto B5681 end;
  B5681:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(5690); goto B5690 end else begin D.Step(5686); goto B5686 end;
  B5686:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(5692); goto B5692 end;
  B5690:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(5692); goto B5692 end;
  B5692:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(5710); goto B5710 end else begin D.Step(5705); goto B5705 end;
  B5705:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(5712); goto B5712 end;
  B5710:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(5712); goto B5712 end;
  B5712:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(5730); goto B5730 end else begin D.Step(5725); goto B5725 end;
  B5725:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(5732); goto B5732 end;
  B5730:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(5732); goto B5732 end;
  B5732:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5751); goto B5751 end end else begin D.Step(5739); goto B5739 end;
  B5739:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5751); goto B5751 end end else begin D.Step(5746); goto B5746 end;
  B5746:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(5751); goto B5751 end;
  B5751:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5771); goto B5771 end else begin D.Step(5753); goto B5753 end;
  B5753:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+21)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5765;
    D.Enter(24,D.Frame^);
    Exit;
  B5765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5771;
    D.Enter(30,D.Frame^);
    Exit;
  B5771:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(0);
    PC := 5777;
    D.Invoke(D.Target(12),8);
    Exit;
  B5777:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B5778, B5794, B5797, B5831, B5837;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      5778: goto B5778;
      5794: goto B5794;
      5797: goto B5797;
      5831: goto B5831;
      5837: goto B5837;
    else D.Trap('invalid continuation') end;
  B5778:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Global(50)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(5797); goto B5797 end else begin D.Step(5794); goto B5794 end;
  B5794:
    D.Trap('TRAP 72');
    Exit;
  B5797:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+21)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+22)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v4) * (v8));
    v10 := SarLongInt(v9,1 and 31);
    Inc(D.Words[D.Check(v2)],v10);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Check(Int64(v11)+21);
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+22)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+22)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := LongInt(Int64(v14) * (v18));
    v20 := SarLongInt(v19,1 and 31);
    Inc(D.Words[D.Check(v12)],v20);
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v21);
    D.ResultWord(v22);
    PC := 5831;
    D.Enter(24,D.Frame^);
    Exit;
  B5831:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5837;
    D.Enter(30,D.Frame^);
    Exit;
  B5837:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B5838, B5853, B5856, B5865, B5871, B5879, B5885;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5838: goto B5838;
      5853: goto B5853;
      5856: goto B5856;
      5865: goto B5865;
      5871: goto B5871;
      5879: goto B5879;
      5885: goto B5885;
    else D.Trap('invalid continuation') end;
  B5838:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(50)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(5856); goto B5856 end else begin D.Step(5853); goto B5853 end;
  B5853:
    D.Trap('TRAP 72');
    Exit;
  B5856:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.ExternalWord(D.Target(5),5);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(5879); goto B5879 end else begin D.Step(5865); goto B5865 end;
  B5865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(1);
    PC := 5871;
    D.Invoke(D.Target(12),8);
    Exit;
  B5871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 5879;
    D.Enter(36,D.Frame^);
    Exit;
  B5879:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(0);
    PC := 5885;
    D.Invoke(D.Target(12),8);
    Exit;
  B5885:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B5886, B5901, B5904, B5913, B5919, B5926, B5934, B5940;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5886: goto B5886;
      5901: goto B5901;
      5904: goto B5904;
      5913: goto B5913;
      5919: goto B5919;
      5926: goto B5926;
      5934: goto B5934;
      5940: goto B5940;
    else D.Trap('invalid continuation') end;
  B5886:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(50)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(5904); goto B5904 end else begin D.Step(5901); goto B5901 end;
  B5901:
    D.Trap('TRAP 72');
    Exit;
  B5904:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.ExternalWord(D.Target(5),5);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(5934); goto B5934 end else begin D.Step(5913); goto B5913 end;
  B5913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(1);
    PC := 5919;
    D.Invoke(D.Target(12),8);
    Exit;
  B5919:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(5934); goto B5934 end else begin D.Step(5926); goto B5926 end;
  B5926:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 5934;
    D.Enter(36,D.Frame^);
    Exit;
  B5934:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 5940;
    D.Invoke(D.Target(12),8);
    Exit;
  B5940:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B5941, B5956, B5959, B5968, B5972, B5980, B5989, B5993, B6001, B6006, B6010, B6012, B6016, B6031, B6039, B6043, B6058, B6066, B6070, B6076;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5941: goto B5941;
      5956: goto B5956;
      5959: goto B5959;
      5968: goto B5968;
      5972: goto B5972;
      5980: goto B5980;
      5989: goto B5989;
      5993: goto B5993;
      6001: goto B6001;
      6006: goto B6006;
      6010: goto B6010;
      6012: goto B6012;
      6016: goto B6016;
      6031: goto B6031;
      6039: goto B6039;
      6043: goto B6043;
      6058: goto B6058;
      6066: goto B6066;
      6070: goto B6070;
      6076: goto B6076;
    else D.Trap('invalid continuation') end;
  B5941:
    D.SaveValues();
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(50)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(5959); goto B5959 end else begin D.Step(5956); goto B5956 end;
  B5956:
    D.Trap('TRAP 72');
    Exit;
  B5959:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(5972); goto B5972 end else begin D.Step(5968); goto B5968 end;
  B5968:
    D.Words[D.Check(D.Frame^+11)] := 1;
    begin D.Step(5980); goto B5980 end;
  B5972:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+13)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v6;
    begin D.Step(5980); goto B5980 end;
  B5980:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(5993); goto B5993 end else begin D.Step(5989); goto B5989 end;
  B5989:
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(6001); goto B6001 end;
  B5993:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+14)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v6;
    begin D.Step(6001); goto B6001 end;
  B6001:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(6012); goto B6012 end else begin D.Step(6006); goto B6006 end;
  B6006:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6010;
    D.Enter(24,D.Frame^);
    Exit;
  B6010:
    begin D.Step(6016); goto B6016 end;
  B6012:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6016;
    D.Enter(24,D.Frame^);
    Exit;
  B6016:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := LongInt(Int64(v1) * (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := SarLongInt(v6,1 and 31);
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := Ord(v7 > 0);
    if v8=0 then begin D.Step(6039); goto B6039 end else begin D.Step(6031); goto B6031 end;
  B6031:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+20)] := v4;
    begin D.Step(6043); goto B6043 end;
  B6039:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+20)] := v2;
    begin D.Step(6043); goto B6043 end;
  B6043:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := LongInt(Int64(v1) * (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := SarLongInt(v6,1 and 31);
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := Ord(v7 > 0);
    if v8=0 then begin D.Step(6066); goto B6066 end else begin D.Step(6058); goto B6058 end;
  B6058:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+21)] := v4;
    begin D.Step(6070); goto B6070 end;
  B6066:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+21)] := v2;
    begin D.Step(6070); goto B6070 end;
  B6070:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6076;
    D.Enter(30,D.Frame^);
    Exit;
  B6076:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B6077, B6136, B6148, B6151, B6163;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43: LongInt;
  begin
    case PC of
      6077: goto B6077;
      6136: goto B6136;
      6148: goto B6148;
      6151: goto B6151;
      6163: goto B6163;
    else D.Trap('invalid continuation') end;
  B6077:
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    v6 := LongInt(Int64(v2) - (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(Int64(v8)+22)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v6,v9,kdDiv);
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+11)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := D.Words[D.Check(Int64(v14)+21)];
    v16 := LongInt(Int64(v12) - (v15));
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    v19 := D.Words[D.Check(Int64(v18)+22)];
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v16,v19,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v20;
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+12)];
    v23 := D.Words[D.Check(D.Frame^)];
    v24 := D.Words[D.Check(Int64(v23)+7)];
    v25 := D.Words[D.Check(Int64(v24)+20)];
    v26 := LongInt(Int64(v22) - (v25));
    v27 := D.Words[D.Check(D.Frame^)];
    v28 := D.Words[D.Check(Int64(v27)+7)];
    v29 := D.Words[D.Check(Int64(v28)+22)];
    if v29=0 then D.Trap('division by zero');
    v30 := KronosDivide(v26,v29,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v30;
    v31 := D.Words[D.Check(D.Frame^)];
    v32 := D.Words[D.Check(Int64(v31)+13)];
    v33 := D.Words[D.Check(D.Frame^)];
    v34 := D.Words[D.Check(Int64(v33)+7)];
    v35 := D.Words[D.Check(Int64(v34)+21)];
    v36 := LongInt(Int64(v32) - (v35));
    v37 := D.Words[D.Check(D.Frame^)];
    v38 := D.Words[D.Check(Int64(v37)+7)];
    v39 := D.Words[D.Check(Int64(v38)+22)];
    if v39=0 then D.Trap('division by zero');
    v40 := KronosDivide(v36,v39,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v40;
    v41 := D.Words[D.Check(D.Frame^)];
    v42 := D.Words[D.Check(Int64(v41)+7)];
    v43 := D.Words[D.Check(Int64(v42)+9)];
    if v43=0 then begin D.Step(6151); goto B6151 end else begin D.Step(6136); goto B6136 end;
  B6136:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 6148;
    D.Invoke(D.Target(13),39);
    Exit;
  B6148:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B6151:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 6163;
    D.Invoke(D.Target(13),34);
    Exit;
  B6163:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B6166, B6188, B6191, B6200, B6201, B6207, B6217, B6226, B6227, B6228, B6231, B6239, B6248, B6254, B6258, B6263, B6265, B6267, B6279, B6280, B6284, B6294, B6302, B6303, B6370, B6371, B6374, B6377, B6382, B6384, B6387, B6389, B6391, B6394, B6399, B6443, B6453, B6461, B6462, B6467, B6472, B6478, B6483, B6489, B6504, B6510;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38: LongInt;
  begin
    case PC of
      6166: goto B6166;
      6188: goto B6188;
      6191: goto B6191;
      6200: goto B6200;
      6201: goto B6201;
      6207: goto B6207;
      6217: goto B6217;
      6226: goto B6226;
      6227: goto B6227;
      6228: goto B6228;
      6231: goto B6231;
      6239: goto B6239;
      6248: goto B6248;
      6254: goto B6254;
      6258: goto B6258;
      6263: goto B6263;
      6265: goto B6265;
      6267: goto B6267;
      6279: goto B6279;
      6280: goto B6280;
      6284: goto B6284;
      6294: goto B6294;
      6302: goto B6302;
      6303: goto B6303;
      6370: goto B6370;
      6371: goto B6371;
      6374: goto B6374;
      6377: goto B6377;
      6382: goto B6382;
      6384: goto B6384;
      6387: goto B6387;
      6389: goto B6389;
      6391: goto B6391;
      6394: goto B6394;
      6399: goto B6399;
      6443: goto B6443;
      6453: goto B6453;
      6461: goto B6461;
      6462: goto B6462;
      6467: goto B6467;
      6472: goto B6472;
      6478: goto B6478;
      6483: goto B6483;
      6489: goto B6489;
      6504: goto B6504;
      6510: goto B6510;
    else D.Trap('invalid continuation') end;
  B6166:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Global(50)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(6191); goto B6191 end else begin D.Step(6188); goto B6188 end;
  B6188:
    D.Trap('TRAP 72');
    Exit;
  B6191:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.ExternalWord(D.Target(5),5);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6201); goto B6201 end else begin D.Step(6200); goto B6200 end;
  B6200:
    D.ReturnFrame();
    Exit;
  B6201:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 6207;
    D.Invoke(D.Target(12),8);
    Exit;
  B6207:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(46)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6217;
    D.Enter(20,D.Frame^);
    Exit;
  B6217:
    v1 := D.ExternalWord(D.Target(17),5);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := -(5);
    D.ResultWord(v2);
    PC := 6226;
    D.Invoke(D.Target(17),3);
    Exit;
  B6226:
    PC := 6227;
    D.Enter(5,D.Frame^);
    Exit;
  B6227:
    PC := 6228;
    D.Enter(14,D.Frame^);
    Exit;
  B6228:
    PC := 6231;
    D.Invoke(D.Target(17),2);
    Exit;
  B6231:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := v2 and (5);
    if v3=0 then begin D.Step(6228); goto B6228 end else begin D.Step(6239); goto B6239 end;
  B6239:
    v1 := D.ExternalWord(D.Target(17),6);
    v2 := D.ExternalWord(D.Target(17),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6248;
    D.Invoke(D.Target(13),19);
    Exit;
  B6248:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(6258); goto B6258 end else begin D.Step(6254); goto B6254 end;
  B6254:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(6279); goto B6279 end;
  B6258:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6228); goto B6228 end else begin D.Step(6263); goto B6263 end;
  B6263:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6265;
    D.Enter(3,D.Frame^);
    Exit;
  B6265:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6228); goto B6228 end else begin D.Step(6267); goto B6267 end;
  B6267:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+18)];
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(6228); goto B6228 end else begin D.Step(6279); goto B6279 end;
  B6279:
    PC := 6280;
    D.Enter(4,D.Frame^);
    Exit;
  B6280:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6284;
    D.Invoke(D.Target(17),3);
    Exit;
  B6284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+408;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6294;
    D.Enter(20,D.Frame^);
    Exit;
  B6294:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(6303); goto B6303 end else begin D.Step(6302); goto B6302 end;
  B6302:
    D.ReturnFrame();
    Exit;
  B6303:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+0)] := 2;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.ExternalWord(D.Target(13),6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := v6 xor (v8);
    D.Words[D.Check(Int64(v5)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+20)];
    v12 := D.ExternalWord(D.Target(17),6);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := LongInt(Int64(v12) - (v14));
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(Int64(v16)+8)];
    v18 := LongInt(Int64(v15) - (v17));
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Words[D.Check(Int64(v19)+22)];
    v21 := LongInt(Int64(v18) * (v20));
    v22 := LongInt(Int64(v11) + (v21));
    D.Words[D.Check(D.Frame^+10)] := v22;
    D.Words[D.Check(D.Frame^+12)] := v22;
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Words[D.Check(Int64(v23)+21)];
    v25 := D.ExternalWord(D.Target(17),7);
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Check(Int64(v26)+1)];
    v28 := LongInt(Int64(v25) - (v27));
    v29 := D.Words[D.Check(D.Frame^+9)];
    v30 := D.Words[D.Check(Int64(v29)+9)];
    v31 := LongInt(Int64(v28) - (v30));
    v32 := D.Words[D.Check(D.Frame^+7)];
    v33 := D.Words[D.Check(Int64(v32)+22)];
    v34 := LongInt(Int64(v31) * (v33));
    v35 := LongInt(Int64(v24) + (v34));
    D.Words[D.Check(D.Frame^+11)] := v35;
    D.Words[D.Check(D.Frame^+13)] := v35;
    v36 := D.Words[D.Check(D.Frame^+4)];
    v37 := D.Words[D.Global(47)];
    v38 := -(1);
    D.ResultWord(v36);
    D.ResultWord(v37);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v38);
    PC := 6370;
    D.Enter(20,D.Frame^);
    Exit;
  B6370:
    PC := 6371;
    D.Enter(14,D.Frame^);
    Exit;
  B6371:
    PC := 6374;
    D.Invoke(D.Target(6),2);
    Exit;
  B6374:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6391); goto B6391 end else begin D.Step(6377); goto B6377 end;
  B6377:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 6382;
    D.Invoke(D.Target(13),27);
    Exit;
  B6382:
    PC := 6384;
    D.Enter(41,D.Frame^);
    Exit;
  B6384:
    PC := 6387;
    D.Invoke(D.Target(17),2);
    Exit;
  B6387:
    PC := 6389;
    D.Enter(41,D.Frame^);
    Exit;
  B6389:
    begin D.Step(6394); goto B6394 end;
  B6391:
    PC := 6394;
    D.Invoke(D.Target(17),2);
    Exit;
  B6394:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 6399;
    D.Enter(32,D.Frame^);
    Exit;
  B6399:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.ExternalWord(D.Target(17),6);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+22)];
    v12 := LongInt(Int64(v9) * (v11));
    v13 := LongInt(Int64(v2) + (v12));
    D.Words[D.Check(D.Frame^+12)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+21)];
    v16 := D.ExternalWord(D.Target(17),7);
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v16) - (v18));
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(Int64(v20)+9)];
    v22 := LongInt(Int64(v19) - (v21));
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := D.Words[D.Check(Int64(v23)+22)];
    v25 := LongInt(Int64(v22) * (v24));
    v26 := LongInt(Int64(v15) + (v25));
    D.Words[D.Check(D.Frame^+13)] := v26;
    v27 := D.ExternalWord(D.Target(6),4);
    v28 := D.Words[D.Check(Int64(v27)+7)];
    v29 := v28 and (5);
    if v29=0 then begin D.Step(6371); goto B6371 end else begin D.Step(6443); goto B6443 end;
  B6443:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+409;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6453;
    D.Enter(20,D.Frame^);
    Exit;
  B6453:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(6462); goto B6462 end else begin D.Step(6461); goto B6461 end;
  B6461:
    D.ReturnFrame();
    Exit;
  B6462:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 6467;
    D.Invoke(D.Target(13),27);
    Exit;
  B6467:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(6478); goto B6478 end else begin D.Step(6472); goto B6472 end;
  B6472:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(6478); goto B6478 end;
  B6478:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(6489); goto B6489 end else begin D.Step(6483); goto B6483 end;
  B6483:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(6489); goto B6489 end;
  B6489:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 6504;
    D.Enter(39,D.Frame^);
    Exit;
  B6504:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 6510;
    D.Invoke(D.Target(12),8);
    Exit;
  B6510:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B6511, B6535, B6538, B6539, B6553, B6562, B6571, B6580, B6589, B6594, B6622, B6624, B6628, B6638, B6648, B6672, B6705, B6714, B6735, B6746, B6748, B6780;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      6511: goto B6511;
      6535: goto B6535;
      6538: goto B6538;
      6539: goto B6539;
      6553: goto B6553;
      6562: goto B6562;
      6571: goto B6571;
      6580: goto B6580;
      6589: goto B6589;
      6594: goto B6594;
      6622: goto B6622;
      6624: goto B6624;
      6628: goto B6628;
      6638: goto B6638;
      6648: goto B6648;
      6672: goto B6672;
      6705: goto B6705;
      6714: goto B6714;
      6735: goto B6735;
      6746: goto B6746;
      6748: goto B6748;
      6780: goto B6780;
    else D.Trap('invalid continuation') end;
  B6511:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    PC := 6535;
    D.Enter(3,D.Frame^);
    Exit;
  B6535:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6539); goto B6539 end else begin D.Step(6538); goto B6538 end;
  B6538:
    D.ReturnFrame();
    Exit;
  B6539:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+26);
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(v5);
    D.ResultWord(127);
    PC := 6553;
    D.Invoke(D.Target(8),3);
    Exit;
  B6553:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 6562;
    D.Invoke(D.Target(7),55);
    Exit;
  B6562:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 6571;
    D.Invoke(D.Target(8),3);
    Exit;
  B6571:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.ExternalWord(D.Target(5),5);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(6624); goto B6624 end else begin D.Step(6580); goto B6580 end;
  B6580:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(63);
    PC := 6589;
    D.Invoke(D.Target(5),6);
    Exit;
  B6589:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(6624); goto B6624 end else begin D.Step(6594); goto B6594 end;
  B6594:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+410;
    D.ResultWord(v4);
    D.ResultWord(7);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 6622;
    D.Invoke(D.Target(8),4);
    Exit;
  B6622:
    D.Release(4);
    begin D.Step(6624); goto B6624 end;
  B6624:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(6638); goto B6638 end else begin D.Step(6628); goto B6628 end;
  B6628:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (15));
    D.ForwardWords(v2,v4,10);
    begin D.Step(6648); goto B6648 end;
  B6638:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(Int64(v4)+25);
    D.ForwardWords(v3,v5,10);
    begin D.Step(6648); goto B6648 end;
  B6648:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(12),16);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 6672;
    D.Invoke(D.Target(13),38);
    Exit;
  B6672:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(12),16);
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (6));
    Dec(D.Words[D.Check(v5)],2);
    v6 := D.Words[D.Global(59)];
    v7 := D.Pool()+412;
    v8 := D.Reserve(1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v8);
    v9 := D.Take();
    v10 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 6705;
    D.Invoke(D.Target(13),52);
    Exit;
  B6705:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(6746); goto B6746 end else begin D.Step(6714); goto B6714 end;
  B6714:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(59)];
    v4 := D.Pool()+413;
    v5 := D.Reserve(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 6735;
    D.Invoke(D.Target(13),52);
    Exit;
  B6735:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := SarLongInt(v4,1 and 31);
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+8)] := v6;
    begin D.Step(6748); goto B6748 end;
  B6746:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(6748); goto B6748 end;
  B6748:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(4);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+2)] := v5;
    D.Words[D.Check(Int64(v2)+3)] := 1;
    v6 := D.Words[D.Global(59)];
    v7 := D.Pool()+414;
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(2);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 6780;
    D.Invoke(D.Target(13),47);
    Exit;
  B6780:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B6783, B6798, B6803, B6809, B6811, B6813, B6825, B6832, B6840, B6853, B6859, B6865, B6869, B6871, B6877, B6902, B6907, B6909, B6913, B6916;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6783: goto B6783;
      6798: goto B6798;
      6803: goto B6803;
      6809: goto B6809;
      6811: goto B6811;
      6813: goto B6813;
      6825: goto B6825;
      6832: goto B6832;
      6840: goto B6840;
      6853: goto B6853;
      6859: goto B6859;
      6865: goto B6865;
      6869: goto B6869;
      6871: goto B6871;
      6877: goto B6877;
      6902: goto B6902;
      6907: goto B6907;
      6909: goto B6909;
      6913: goto B6913;
      6916: goto B6916;
    else D.Trap('invalid continuation') end;
  B6783:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := D.ExternalWord(D.Target(13),7);
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(6798); goto B6798 end;
  B6798:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6916); goto B6916 end else begin D.Step(6803); goto B6803 end;
  B6803:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(6909); goto B6909 end else begin D.Step(6809); goto B6809 end;
  B6809:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 6811;
    D.Enter(3,D.Frame^);
    Exit;
  B6811:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6909); goto B6909 end else begin D.Step(6813); goto B6813 end;
  B6813:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.ExternalWord(D.Target(5),5);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(6909); goto B6909 end else begin D.Step(6825); goto B6825 end;
  B6825:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(6909); goto B6909 end else begin D.Step(6832); goto B6832 end;
  B6832:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+26);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(6909); goto B6909 end else begin D.Step(6840); goto B6840 end;
  B6840:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(63);
    PC := 6853;
    D.Invoke(D.Target(5),6);
    Exit;
  B6853:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6865); goto B6865 end else begin D.Step(6859); goto B6859 end;
  B6859:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+415;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(6865); goto B6865 end;
  B6865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6871); goto B6871 end else begin D.Step(6869); goto B6869 end;
  B6869:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6871:
    D.ResultWord(10000);
    PC := 6877;
    D.Invoke(D.Target(16),3);
    Exit;
  B6877:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Global(53)];
    D.Store(v2);
    v3 := D.Words[D.Global(54)];
    v4 := D.Words[D.Global(33)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(63);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 6902;
    D.Invoke(D.Target(16),13);
    Exit;
  B6902:
    D.Release(3);
    PC := 6907;
    D.Invoke(D.Target(16),4);
    Exit;
  B6907:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6909:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 6913;
    D.Invoke(D.Target(13),21);
    Exit;
  B6913:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(6798); goto B6798 end;
  B6916:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B6923, B6945, B6950, B6957, B6963, B6967, B6971, B6978, B6984, B6988, B6992, B6995, B7001, B7005, B7014, B7021, B7047;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6923: goto B6923;
      6945: goto B6945;
      6950: goto B6950;
      6957: goto B6957;
      6963: goto B6963;
      6967: goto B6967;
      6971: goto B6971;
      6978: goto B6978;
      6984: goto B6984;
      6988: goto B6988;
      6992: goto B6992;
      6995: goto B6995;
      7001: goto B7001;
      7005: goto B7005;
      7014: goto B7014;
      7021: goto B7021;
      7047: goto B7047;
    else D.Trap('invalid continuation') end;
  B6923:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+19)];
    v8 := D.Check(D.Frame^+9);
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 6945;
    D.Enter(43,D.Frame^);
    Exit;
  B6945:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6971); goto B6971 end else begin D.Step(6950); goto B6950 end;
  B6950:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6957;
    D.Invoke(D.Target(5),13);
    Exit;
  B6957:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6971); goto B6971 end else begin D.Step(6963); goto B6963 end;
  B6963:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 6967;
    D.Enter(10,D.Frame^);
    Exit;
  B6967:
    D.Words[D.Global(48)] := 0;
    D.ReturnFrame();
    Exit;
  B6971:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+19)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6978;
    D.Invoke(D.Target(5),10);
    Exit;
  B6978:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7005); goto B7005 end else begin D.Step(6984); goto B6984 end;
  B6984:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 6988;
    D.Enter(10,D.Frame^);
    Exit;
  B6988:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 6992;
    D.Invoke(D.Target(5),11);
    Exit;
  B6992:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7005); goto B7005 end else begin D.Step(6995); goto B6995 end;
  B6995:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+19)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 7001;
    D.Enter(11,D.Frame^);
    Exit;
  B7001:
    D.Words[D.Global(48)] := 0;
    D.ReturnFrame();
    Exit;
  B7005:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.ExternalWord(D.Target(5),5);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(7021); goto B7021 end else begin D.Step(7014); goto B7014 end;
  B7014:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+18);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7021;
    D.Enter(11,D.Frame^);
    Exit;
  B7021:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(Int64(v1)+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+14)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+17)] := 0;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+18)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Check(Int64(v7)+26);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ResultWord(127);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 7047;
    D.Invoke(D.Target(8),3);
    Exit;
  B7047:
    D.Words[D.Global(48)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B7051, B7059, B7065, B7071, B7077, B7082, B7095, B7106, B7110, B7111, B7126;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7051: goto B7051;
      7059: goto B7059;
      7065: goto B7065;
      7071: goto B7071;
      7077: goto B7077;
      7082: goto B7082;
      7095: goto B7095;
      7106: goto B7106;
      7110: goto B7110;
      7111: goto B7111;
      7126: goto B7126;
    else D.Trap('invalid continuation') end;
  B7051:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 7059;
    D.Invoke(D.Target(8),1);
    Exit;
  B7059:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7065;
    D.Invoke(D.Target(8),1);
    Exit;
  B7065:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(7111); goto B7111 end else begin D.Step(7071); goto B7071 end;
  B7071:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(7077); goto B7077 end;
  B7077:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(7106); goto B7106 end else begin D.Step(7082); goto B7082 end;
  B7082:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    v9 := Ord(v4 = v8);
    if v9=0 then begin D.Step(7106); goto B7106 end else begin D.Step(7095); goto B7095 end;
  B7095:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(7077); goto B7077 end;
  B7106:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7111); goto B7111 end else begin D.Step(7110); goto B7110 end;
  B7110:
    D.ReturnFrame();
    Exit;
  B7111:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 7126;
    D.Invoke(D.Target(8),5);
    Exit;
  B7126:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B7129, B7148, B7163, B7169, B7172, B7179, B7186, B7189, B7193, B7203, B7213, B7225, B7230, B7236, B7242, B7244, B7249, B7256, B7263, B7274, B7279, B7283, B7295, B7300, B7312, B7319, B7322, B7329, B7336, B7347, B7352, B7356, B7366, B7372, B7376;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7129: goto B7129;
      7148: goto B7148;
      7163: goto B7163;
      7169: goto B7169;
      7172: goto B7172;
      7179: goto B7179;
      7186: goto B7186;
      7189: goto B7189;
      7193: goto B7193;
      7203: goto B7203;
      7213: goto B7213;
      7225: goto B7225;
      7230: goto B7230;
      7236: goto B7236;
      7242: goto B7242;
      7244: goto B7244;
      7249: goto B7249;
      7256: goto B7256;
      7263: goto B7263;
      7274: goto B7274;
      7279: goto B7279;
      7283: goto B7283;
      7295: goto B7295;
      7300: goto B7300;
      7312: goto B7312;
      7319: goto B7319;
      7322: goto B7322;
      7329: goto B7329;
      7336: goto B7336;
      7347: goto B7347;
      7352: goto B7352;
      7356: goto B7356;
      7366: goto B7366;
      7372: goto B7372;
      7376: goto B7376;
    else D.Trap('invalid continuation') end;
  B7129:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+18)];
    v6 := D.ExternalWord(D.Target(5),5);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(7169); goto B7169 end else begin D.Step(7148); goto B7148 end;
  B7148:
    v1 := D.Words[D.Global(53)];
    D.Store(v1);
    v2 := D.Words[D.Global(54)];
    v3 := D.Words[D.Global(37)];
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7163;
    D.Invoke(D.Target(16),13);
    Exit;
  B7163:
    D.Release(1);
    D.Words[D.Global(48)] := 0;
    D.ReturnFrame();
    Exit;
  B7169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(7300); goto B7300 end else begin D.Step(7172); goto B7172 end;
  B7172:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+25)];
    D.ResultWord(v3);
    PC := 7179;
    D.Invoke(D.Target(16),57);
    Exit;
  B7179:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+25)];
    D.ResultWord(v3);
    PC := 7186;
    D.Invoke(D.Target(16),58);
    Exit;
  B7186:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7193); goto B7193 end else begin D.Step(7189); goto B7189 end;
  B7189:
    D.Words[D.Global(48)] := 0;
    D.ReturnFrame();
    Exit;
  B7193:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+25)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(127);
    PC := 7203;
    D.Invoke(D.Target(16),60);
    Exit;
  B7203:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+416;
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 7213;
    D.Enter(46,v3);
    Exit;
  B7213:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Pool()+418;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 7225;
    D.Invoke(D.Target(7),1);
    Exit;
  B7225:
    v1 := D.ExternalWord(D.Target(7),8);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(7242); goto B7242 end end else begin D.Step(7230); goto B7230 end;
  B7230:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7283); goto B7283 end else begin D.Step(7236); goto B7236 end;
  B7236:
    v1 := D.ExternalWord(D.Target(7),9);
    v2 := Ord(v1 = 137);
    D.ResultWord(v2);
    begin D.Step(7242); goto B7242 end;
  B7242:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7283); goto B7283 end else begin D.Step(7244); goto B7244 end;
  B7244:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 7249;
    D.Invoke(D.Target(7),3);
    Exit;
  B7249:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+25)];
    D.ResultWord(v3);
    PC := 7256;
    D.Invoke(D.Target(16),55);
    Exit;
  B7256:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+24)];
    D.ResultWord(v3);
    PC := 7263;
    D.Invoke(D.Target(16),46);
    Exit;
  B7263:
    v1 := D.Words[D.Global(45)];
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7274;
    D.Enter(16,D.Frame^);
    Exit;
  B7274:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7283); goto B7283 end else begin D.Step(7279); goto B7279 end;
  B7279:
    D.Words[D.Global(48)] := 0;
    D.ReturnFrame();
    Exit;
  B7283:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(Int64(v2)+26);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(127);
    D.ResultWord(v4);
    D.ResultWord(127);
    PC := 7295;
    D.Invoke(D.Target(8),3);
    Exit;
  B7295:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+11)] := 1;
    begin D.Step(7356); goto B7356 end;
  B7300:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(Int64(v3)+26);
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v4);
    D.ResultWord(127);
    PC := 7312;
    D.Invoke(D.Target(8),3);
    Exit;
  B7312:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.ResultWord(v3);
    PC := 7319;
    D.Invoke(D.Target(5),4);
    Exit;
  B7319:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7356); goto B7356 end else begin D.Step(7322); goto B7322 end;
  B7322:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+25)];
    D.ResultWord(v3);
    PC := 7329;
    D.Invoke(D.Target(16),55);
    Exit;
  B7329:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+24)];
    D.ResultWord(v3);
    PC := 7336;
    D.Invoke(D.Target(16),46);
    Exit;
  B7336:
    v1 := D.Words[D.Global(44)];
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7347;
    D.Enter(16,D.Frame^);
    Exit;
  B7347:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7356); goto B7356 end else begin D.Step(7352); goto B7352 end;
  B7352:
    D.Words[D.Global(48)] := 0;
    D.ReturnFrame();
    Exit;
  B7356:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(127);
    PC := 7366;
    D.Invoke(D.Target(5),14);
    Exit;
  B7366:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7376); goto B7376 end else begin D.Step(7372); goto B7372 end;
  B7372:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 7376;
    D.Enter(10,D.Frame^);
    Exit;
  B7376:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B7377, B7394, B7396, B7413, B7421, B7424, B7426, B7427, B7431, B7435, B7440, B7441, B7448, B7455, B7458, B7462, B7475, B7481, B7485, B7490, B7500, B7508, B7515, B7520, B7521;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      7377: goto B7377;
      7394: goto B7394;
      7396: goto B7396;
      7413: goto B7413;
      7421: goto B7421;
      7424: goto B7424;
      7426: goto B7426;
      7427: goto B7427;
      7431: goto B7431;
      7435: goto B7435;
      7440: goto B7440;
      7441: goto B7441;
      7448: goto B7448;
      7455: goto B7455;
      7458: goto B7458;
      7462: goto B7462;
      7475: goto B7475;
      7481: goto B7481;
      7485: goto B7485;
      7490: goto B7490;
      7500: goto B7500;
      7508: goto B7508;
      7515: goto B7515;
      7520: goto B7520;
      7521: goto B7521;
    else D.Trap('invalid continuation') end;
  B7377:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    D.ResultWord(v4);
    PC := 7394;
    D.Invoke(D.Target(5),4);
    Exit;
  B7394:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7441); goto B7441 end else begin D.Step(7396); goto B7396 end;
  B7396:
    v1 := D.Words[D.Global(38)];
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(39)];
    D.Store(v3);
    v4 := D.Words[D.Global(40)];
    D.Store(v4);
    v5 := D.Words[D.Global(41)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 7413;
    D.Enter(15,D.Frame^);
    Exit;
  B7413:
    D.Release(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7424); goto B7424 end end else begin D.Step(7421); goto B7421 end;
  B7421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    D.ResultWord(v2);
    begin D.Step(7424); goto B7424 end;
  B7424:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7427); goto B7427 end else begin D.Step(7426); goto B7426 end;
  B7426:
    D.ReturnFrame();
    Exit;
  B7427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7441); goto B7441 end else begin D.Step(7431); goto B7431 end;
  B7431:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 7435;
    D.Enter(47,v1);
    Exit;
  B7435:
    v1 := D.Words[D.Global(48)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7441); goto B7441 end else begin D.Step(7440); goto B7440 end;
  B7440:
    D.ReturnFrame();
    Exit;
  B7441:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+25)];
    D.ResultWord(v3);
    PC := 7448;
    D.Invoke(D.Target(16),57);
    Exit;
  B7448:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+25)];
    D.ResultWord(v3);
    PC := 7455;
    D.Invoke(D.Target(16),58);
    Exit;
  B7455:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7462); goto B7462 end else begin D.Step(7458); goto B7458 end;
  B7458:
    D.Words[D.Global(48)] := 0;
    D.ReturnFrame();
    Exit;
  B7462:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+25)];
    v4 := D.Check(D.Frame^+5);
    v5 := D.Pool()+419;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 7475;
    D.Invoke(D.Target(16),61);
    Exit;
  B7475:
    v1 := D.ExternalWord(D.Target(16),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7485); goto B7485 end else begin D.Step(7481); goto B7481 end;
  B7481:
    D.Words[D.Global(48)] := 0;
    D.ReturnFrame();
    Exit;
  B7485:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 7490;
    D.Invoke(D.Target(7),3);
    Exit;
  B7490:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+25)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(127);
    PC := 7500;
    D.Invoke(D.Target(16),60);
    Exit;
  B7500:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(127);
    D.ResultWord(1);
    PC := 7508;
    D.Enter(44,D.Frame^);
    Exit;
  B7508:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+25)];
    D.ResultWord(v3);
    PC := 7515;
    D.Invoke(D.Target(16),55);
    Exit;
  B7515:
    v1 := D.Words[D.Global(48)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7521); goto B7521 end else begin D.Step(7520); goto B7520 end;
  B7520:
    D.ReturnFrame();
    Exit;
  B7521:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+11)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B7528, B7547, B7562, B7568, B7578, B7584, B7589, B7593, B7626, B7638, B7644, B7649, B7653;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      7528: goto B7528;
      7547: goto B7547;
      7562: goto B7562;
      7568: goto B7568;
      7578: goto B7578;
      7584: goto B7584;
      7589: goto B7589;
      7593: goto B7593;
      7626: goto B7626;
      7638: goto B7638;
      7644: goto B7644;
      7649: goto B7649;
      7653: goto B7653;
    else D.Trap('invalid continuation') end;
  B7528:
    D.Reserve(1);
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(48)] := 1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := D.ExternalWord(D.Target(5),5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(7568); goto B7568 end else begin D.Step(7547); goto B7547 end;
  B7547:
    v1 := D.Words[D.Global(53)];
    D.Store(v1);
    v2 := D.Words[D.Global(54)];
    v3 := D.Words[D.Global(37)];
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7562;
    D.Invoke(D.Target(16),13);
    Exit;
  B7562:
    D.Release(1);
    D.Words[D.Global(48)] := 0;
    D.ReturnFrame();
    Exit;
  B7568:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(127);
    PC := 7578;
    D.Invoke(D.Target(5),6);
    Exit;
  B7578:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7593); goto B7593 end else begin D.Step(7584); goto B7584 end;
  B7584:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 7589;
    D.Enter(10,D.Frame^);
    Exit;
  B7589:
    D.Words[D.Global(48)] := 0;
    D.ReturnFrame();
    Exit;
  B7593:
    v1 := D.Reserve(5);
    v2 := D.Words[D.Global(53)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(54)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.ExternalWord(D.Target(13),4);
    v5 := SarLongInt(v4,1 and 31);
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v6;
    D.Words[D.Check(Int64(v1)+3)] := 127;
    v7 := D.Words[D.Global(34)];
    v8 := -(1);
    D.ResultWord(v7);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v8);
    PC := 7626;
    D.Invoke(D.Target(16),22);
    Exit;
  B7626:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(127);
    PC := 7638;
    D.Invoke(D.Target(5),5);
    Exit;
  B7638:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7653); goto B7653 end else begin D.Step(7644); goto B7644 end;
  B7644:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 7649;
    D.Enter(10,D.Frame^);
    Exit;
  B7649:
    D.Words[D.Global(48)] := 0;
    D.ReturnFrame();
    Exit;
  B7653:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+11)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B7657, B7676, B7677, B7687, B7694, B7696, B7703, B7710, B7721, B7726, B7730, B7739;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      7657: goto B7657;
      7676: goto B7676;
      7677: goto B7677;
      7687: goto B7687;
      7694: goto B7694;
      7696: goto B7696;
      7703: goto B7703;
      7710: goto B7710;
      7721: goto B7721;
      7726: goto B7726;
      7730: goto B7730;
      7739: goto B7739;
    else D.Trap('invalid continuation') end;
  B7657:
    D.Reserve(1);
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(48)] := 1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := D.ExternalWord(D.Target(5),5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(7677); goto B7677 end else begin D.Step(7676); goto B7676 end;
  B7676:
    D.ReturnFrame();
    Exit;
  B7677:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(127);
    PC := 7687;
    D.Invoke(D.Target(5),6);
    Exit;
  B7687:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.ResultWord(v3);
    PC := 7694;
    D.Invoke(D.Target(5),4);
    Exit;
  B7694:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7730); goto B7730 end else begin D.Step(7696); goto B7696 end;
  B7696:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+25)];
    D.ResultWord(v3);
    PC := 7703;
    D.Invoke(D.Target(16),55);
    Exit;
  B7703:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+24)];
    D.ResultWord(v3);
    PC := 7710;
    D.Invoke(D.Target(16),46);
    Exit;
  B7710:
    v1 := D.Words[D.Global(42)];
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 7721;
    D.Enter(16,D.Frame^);
    Exit;
  B7721:
    D.Release(1);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7730); goto B7730 end else begin D.Step(7726); goto B7726 end;
  B7726:
    D.Words[D.Global(48)] := 0;
    D.ReturnFrame();
    Exit;
  B7730:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(Int64(v2)+18);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+19)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 7739;
    D.Enter(11,D.Frame^);
    Exit;
  B7739:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(Int64(v2)+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(Int64(v5)+14)] := 0;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(Int64(v7)+17)] := 0;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v9)+18)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    D.Words[D.Check(Int64(v12)+22)] := 0;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    v15 := D.Check(Int64(v14)+26);
    v16 := D.Pool()+420;
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.Words[D.Check(Int64(v15)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v18)+9)] := 1;
    v19 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v19)+11)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B7782, B7785, B7790, B7791;
  var v1, v2: LongInt;
  begin
    case PC of
      7782: goto B7782;
      7785: goto B7785;
      7790: goto B7790;
      7791: goto B7791;
    else D.Trap('invalid continuation') end;
  B7782:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7785;
    D.Enter(50,v1);
    Exit;
  B7785:
    v1 := D.Words[D.Global(48)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7791); goto B7791 end else begin D.Step(7790); goto B7790 end;
  B7790:
    D.ReturnFrame();
    Exit;
  B7791:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B7796, B7799, B7804, B7805, B7815, B7821, B7825, B7834, B7847, B7852;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7796: goto B7796;
      7799: goto B7799;
      7804: goto B7804;
      7805: goto B7805;
      7815: goto B7815;
      7821: goto B7821;
      7825: goto B7825;
      7834: goto B7834;
      7847: goto B7847;
      7852: goto B7852;
    else D.Trap('invalid continuation') end;
  B7796:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7799;
    D.Enter(50,v1);
    Exit;
  B7799:
    v1 := D.Words[D.Global(48)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7805); goto B7805 end else begin D.Step(7804); goto B7804 end;
  B7804:
    D.ReturnFrame();
    Exit;
  B7805:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(Int64(v2)+18);
    v4 := D.Words[D.Global(29)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 7815;
    D.Invoke(D.Target(5),1);
    Exit;
  B7815:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7834); goto B7834 end else begin D.Step(7821); goto B7821 end;
  B7821:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 7825;
    D.Enter(10,D.Frame^);
    Exit;
  B7825:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.ExternalWord(D.Target(5),5);
    D.Words[D.Check(Int64(v2)+18)] := v3;
    begin D.Step(7852); goto B7852 end;
  B7834:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(Int64(v2)+26);
    v4 := D.Words[D.Global(30)];
    D.ResultWord(v3);
    D.ResultWord(127);
    D.ResultWord(v4);
    D.ResultWord(31);
    PC := 7847;
    D.Invoke(D.Target(8),3);
    Exit;
  B7847:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(Int64(v2)+22)] := 1;
    begin D.Step(7852); goto B7852 end;
  B7852:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+11)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B7856, B7862, B7872, B7879, B7882, B7883, B7884, B7891, B7896, B7899, B7902, B7904, B7908, B7910, B7914, B7916, B7919, B7921, B7924, B7926, B7929, B7931, B7934, B7936, B7937, B7944, B7948;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      7856: goto B7856;
      7862: goto B7862;
      7872: goto B7872;
      7879: goto B7879;
      7882: goto B7882;
      7883: goto B7883;
      7884: goto B7884;
      7891: goto B7891;
      7896: goto B7896;
      7899: goto B7899;
      7902: goto B7902;
      7904: goto B7904;
      7908: goto B7908;
      7910: goto B7910;
      7914: goto B7914;
      7916: goto B7916;
      7919: goto B7919;
      7921: goto B7921;
      7924: goto B7924;
      7926: goto B7926;
      7929: goto B7929;
      7931: goto B7931;
      7934: goto B7934;
      7936: goto B7936;
      7937: goto B7937;
      7944: goto B7944;
      7948: goto B7948;
    else D.Trap('invalid continuation') end;
  B7856:
    D.Reserve(1);
    v1 := D.Pool()+421;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(7862); goto B7862 end;
  B7862:
    D.Words[D.Global(48)] := 1;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+24)];
    D.ResultWord(v3);
    PC := 7872;
    D.Invoke(D.Target(16),47);
    Exit;
  B7872:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+24)];
    D.ResultWord(v3);
    PC := 7879;
    D.Invoke(D.Target(16),48);
    Exit;
  B7879:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7883); goto B7883 end else begin D.Step(7882); goto B7882 end;
  B7882:
    D.ReturnFrame();
    Exit;
  B7883:
    PC := 7884;
    D.Enter(4,D.Frame^);
    Exit;
  B7884:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+24)];
    D.ResultWord(v3);
    PC := 7891;
    D.Invoke(D.Target(16),50);
    Exit;
  B7891:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(7936); goto B7936 end else begin D.Step(7896); goto B7896 end;
  B7896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7899:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7902;
    D.Enter(48,v1);
    Exit;
  B7902:
    begin D.Step(7937); goto B7937 end;
  B7904:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 7908;
    D.Enter(47,v1);
    Exit;
  B7908:
    begin D.Step(7937); goto B7937 end;
  B7910:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(1);
    PC := 7914;
    D.Enter(47,v1);
    Exit;
  B7914:
    begin D.Step(7937); goto B7937 end;
  B7916:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7919;
    D.Enter(49,v1);
    Exit;
  B7919:
    begin D.Step(7937); goto B7937 end;
  B7921:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7924;
    D.Enter(52,v1);
    Exit;
  B7924:
    begin D.Step(7937); goto B7937 end;
  B7926:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7929;
    D.Enter(50,v1);
    Exit;
  B7929:
    begin D.Step(7937); goto B7937 end;
  B7931:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 7934;
    D.Enter(51,v1);
    Exit;
  B7934:
    begin D.Step(7937); goto B7937 end;
  B7936:
    v1 := D.Argument();
    begin D.Step(7937); goto B7937 end;
  B7937:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+25)];
    D.ResultWord(v3);
    PC := 7944;
    D.Invoke(D.Target(16),55);
    Exit;
  B7944:
    v1 := D.Words[D.Global(48)];
    if v1=0 then begin D.Step(7862); goto B7862 end else begin D.Step(7948); goto B7948 end;
  B7948:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B7949, B7965, B7968, B7996, B8002, B8004, B8005, B8011, B8017, B8020, B8023, B8026, B8029, B8032, B8038;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      7949: goto B7949;
      7965: goto B7965;
      7968: goto B7968;
      7996: goto B7996;
      8002: goto B8002;
      8004: goto B8004;
      8005: goto B8005;
      8011: goto B8011;
      8017: goto B8017;
      8020: goto B8020;
      8023: goto B8023;
      8026: goto B8026;
      8029: goto B8029;
      8032: goto B8032;
      8038: goto B8038;
    else D.Trap('invalid continuation') end;
  B7949:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Global(50)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(7968); goto B7968 end else begin D.Step(7965); goto B7965 end;
  B7965:
    D.Trap('TRAP 72');
    Exit;
  B7968:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := SarLongInt(v4,1 and 31);
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := SarLongInt(v10,1 and 31);
    v12 := LongInt(Int64(v8) + (v11));
    D.Words[D.Check(D.Frame^+8)] := v12;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v13);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 7996;
    D.Invoke(D.Target(12),8);
    Exit;
  B7996:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    D.ResultWord(v2);
    PC := 8002;
    D.Invoke(D.Target(16),45);
    Exit;
  B8002:
    PC := 8004;
    D.Enter(53,D.Frame^);
    Exit;
  B8004:
    PC := 8005;
    D.Enter(4,D.Frame^);
    Exit;
  B8005:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    D.ResultWord(v2);
    PC := 8011;
    D.Invoke(D.Target(16),46);
    Exit;
  B8011:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 8017;
    D.Invoke(D.Target(12),8);
    Exit;
  B8017:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(8023); goto B8023 end else begin D.Step(8020); goto B8020 end;
  B8020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8023;
    D.Enter(42,D.Frame^);
    Exit;
  B8023:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(8029); goto B8029 end else begin D.Step(8026); goto B8026 end;
  B8026:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 8029;
    D.Enter(35,D.Frame^);
    Exit;
  B8029:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(8038); goto B8038 end else begin D.Step(8032); goto B8032 end;
  B8032:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 8038;
    D.Enter(30,D.Frame^);
    Exit;
  B8038:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B8039, B8071, B8098, B8140, B8159, B8164, B8165, B8178, B8203, B8226, B8229, B8254;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      8039: goto B8039;
      8071: goto B8071;
      8098: goto B8098;
      8140: goto B8140;
      8159: goto B8159;
      8164: goto B8164;
      8165: goto B8165;
      8178: goto B8178;
      8203: goto B8203;
      8226: goto B8226;
      8229: goto B8229;
      8254: goto B8254;
    else D.Trap('invalid continuation') end;
  B8039:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    D.Words[D.Check(Int64(v3)+0)] := 15;
    v6 := D.Pool()+428;
    D.ResultWord(v6);
    D.ResultWord(4);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 8071;
    D.Invoke(D.Target(8),4);
    Exit;
  B8071:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+430;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 8098;
    D.Invoke(D.Target(8),4);
    Exit;
  B8098:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(5);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(Int64(v2)+1)] := v6;
    v7 := D.Words[D.Global(59)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) * (3));
    D.Words[D.Check(Int64(v2)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    D.Words[D.Check(Int64(v2)+4)] := v11;
    D.Words[D.Check(Int64(v2)+3)] := 15;
    v12 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v12);
    D.ResultWord(31);
    D.SaveValues();
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v13)+0)] := v15;
    D.RestoreValues(v13);
    D.ResultWord(0);
    PC := 8140;
    D.Invoke(D.Target(16),21);
    Exit;
  B8140:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Check(D.Frame^+9);
    v7 := D.Global(48);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(15);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 8159;
    D.Invoke(D.Target(8),15);
    Exit;
  B8159:
    v1 := D.Words[D.Global(48)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8165); goto B8165 end else begin D.Step(8164); goto B8164 end;
  B8164:
    D.ReturnFrame();
    Exit;
  B8165:
    D.Words[D.Global(48)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(16777214) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(8229); goto B8229 end else begin D.Step(8178); goto B8178 end;
  B8178:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+432;
    D.ResultWord(v4);
    D.ResultWord(10);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 8203;
    D.Invoke(D.Target(8),4);
    Exit;
  B8203:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(31);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 8226;
    D.Invoke(D.Target(16),13);
    Exit;
  B8226:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B8229:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+23)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 8254;
    D.Invoke(D.Target(16),42);
    Exit;
  B8254:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B8257, B8263, B8273, B8280, B8283, B8284, B8285, B8292, B8297, B8300, B8310, B8312, B8322, B8324, B8334, B8336, B8346, B8348, B8359, B8368, B8370, B8379, B8402, B8406, B8417, B8426, B8428, B8437, B8461, B8465, B8467, B8472, B8473, B8477;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      8257: goto B8257;
      8263: goto B8263;
      8273: goto B8273;
      8280: goto B8280;
      8283: goto B8283;
      8284: goto B8284;
      8285: goto B8285;
      8292: goto B8292;
      8297: goto B8297;
      8300: goto B8300;
      8310: goto B8310;
      8312: goto B8312;
      8322: goto B8322;
      8324: goto B8324;
      8334: goto B8334;
      8336: goto B8336;
      8346: goto B8346;
      8348: goto B8348;
      8359: goto B8359;
      8368: goto B8368;
      8370: goto B8370;
      8379: goto B8379;
      8402: goto B8402;
      8406: goto B8406;
      8417: goto B8417;
      8426: goto B8426;
      8428: goto B8428;
      8437: goto B8437;
      8461: goto B8461;
      8465: goto B8465;
      8467: goto B8467;
      8472: goto B8472;
      8473: goto B8473;
      8477: goto B8477;
    else D.Trap('invalid continuation') end;
  B8257:
    D.Reserve(2);
    v1 := D.Pool()+436;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(8263); goto B8263 end;
  B8263:
    D.Words[D.Global(48)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+23)];
    D.ResultWord(v3);
    PC := 8273;
    D.Invoke(D.Target(16),47);
    Exit;
  B8273:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+23)];
    D.ResultWord(v3);
    PC := 8280;
    D.Invoke(D.Target(16),48);
    Exit;
  B8280:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8284); goto B8284 end else begin D.Step(8283); goto B8283 end;
  B8283:
    D.ReturnFrame();
    Exit;
  B8284:
    PC := 8285;
    D.Enter(4,D.Frame^);
    Exit;
  B8285:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+23)];
    D.ResultWord(v3);
    PC := 8292;
    D.Invoke(D.Target(16),50);
    Exit;
  B8292:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(8472); goto B8472 end else begin D.Step(8297); goto B8297 end;
  B8297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8300:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(Int64(v2)+64);
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 8310;
    D.Enter(56,v5);
    Exit;
  B8310:
    begin D.Step(8473); goto B8473 end;
  B8312:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(Int64(v2)+65);
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 8322;
    D.Enter(56,v5);
    Exit;
  B8322:
    begin D.Step(8473); goto B8473 end;
  B8324:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(Int64(v2)+66);
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 8334;
    D.Enter(56,v5);
    Exit;
  B8334:
    begin D.Step(8473); goto B8473 end;
  B8336:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(Int64(v2)+67);
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 8346;
    D.Enter(56,v5);
    Exit;
  B8346:
    begin D.Step(8473); goto B8473 end;
  B8348:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v3=0);
    D.Words[D.Check(Int64(v2)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    if v7=0 then begin D.Step(8370); goto B8370 end else begin D.Step(8359); goto B8359 end;
  B8359:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Global(19)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 8368;
    D.Invoke(D.Target(8),3);
    Exit;
  B8368:
    begin D.Step(8379); goto B8379 end;
  B8370:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Global(20)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 8379;
    D.Invoke(D.Target(8),3);
    Exit;
  B8379:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+23)];
    D.Store(v4);
    v5 := D.Words[D.Global(18)];
    D.ResultWord(4);
    D.ResultWord(v5);
    D.ResultWord(15);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 8402;
    D.Invoke(D.Target(16),42);
    Exit;
  B8402:
    D.Release(2);
    begin D.Step(8473); goto B8473 end;
  B8406:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3=0);
    D.Words[D.Check(Int64(v2)+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    if v7=0 then begin D.Step(8428); goto B8428 end else begin D.Step(8417); goto B8417 end;
  B8417:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Global(17)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 8426;
    D.Invoke(D.Target(8),3);
    Exit;
  B8426:
    begin D.Step(8437); goto B8437 end;
  B8428:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Global(16)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 8437;
    D.Invoke(D.Target(8),3);
    Exit;
  B8437:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+23)];
    D.Store(v4);
    v5 := D.Pool()+435;
    D.ResultWord(5);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 8461;
    D.Invoke(D.Target(16),42);
    Exit;
  B8461:
    D.Release(2);
    begin D.Step(8473); goto B8473 end;
  B8465:
    PC := 8467;
    D.Enter(54,D.Frame^);
    Exit;
  B8467:
    D.Words[D.Global(48)] := 1;
    begin D.Step(8473); goto B8473 end;
  B8472:
    v1 := D.Argument();
    begin D.Step(8473); goto B8473 end;
  B8473:
    v1 := D.Words[D.Global(48)];
    if v1=0 then begin D.Step(8263); goto B8263 end else begin D.Step(8477); goto B8477 end;
  B8477:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B8478, B8496, B8499, B8521, B8527, B8529, B8530, B8536, B8542;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      8478: goto B8478;
      8496: goto B8496;
      8499: goto B8499;
      8521: goto B8521;
      8527: goto B8527;
      8529: goto B8529;
      8530: goto B8530;
      8536: goto B8536;
      8542: goto B8542;
    else D.Trap('invalid continuation') end;
  B8478:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Global(50)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(8499); goto B8499 end else begin D.Step(8496); goto B8496 end;
  B8496:
    D.Trap('TRAP 72');
    Exit;
  B8499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := SarLongInt(v4,1 and 31);
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := SarLongInt(v10,1 and 31);
    v12 := LongInt(Int64(v8) + (v11));
    D.Words[D.Check(D.Frame^+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v13);
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 8521;
    D.Invoke(D.Target(12),8);
    Exit;
  B8521:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    D.ResultWord(v2);
    PC := 8527;
    D.Invoke(D.Target(16),45);
    Exit;
  B8527:
    PC := 8529;
    D.Enter(57,D.Frame^);
    Exit;
  B8529:
    PC := 8530;
    D.Enter(4,D.Frame^);
    Exit;
  B8530:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    D.ResultWord(v2);
    PC := 8536;
    D.Invoke(D.Target(16),46);
    Exit;
  B8536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 8542;
    D.Invoke(D.Target(12),8);
    Exit;
  B8542:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B8543, B8567, B8596, B8624;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      8543: goto B8543;
      8567: goto B8567;
      8596: goto B8596;
      8624: goto B8624;
    else D.Trap('invalid continuation') end;
  B8543:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Global(59)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Reserve(1);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(7);
    D.SaveValues();
    D.Store(v8);
    v9 := D.Take();
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 8567;
    D.Invoke(D.Target(13),52);
    Exit;
  B8567:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+9)] := v3;
    v5 := D.Reserve(2);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+10)];
    v13 := -(v12);
    v14 := LongInt(Int64(v13) - (1));
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+9)];
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+10)];
    D.ResultWord(0);
    D.ResultWord(v10);
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(v18);
    PC := 8596;
    D.Invoke(D.Target(12),6);
    Exit;
  B8596:
    D.Release(2);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Global(59)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(7);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 8624;
    D.Invoke(D.Target(12),10);
    Exit;
  B8624:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v4) + (2));
    Inc(D.Words[D.Check(v2)],v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B8635, B8662, B8692;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      8635: goto B8635;
      8662: goto B8662;
      8692: goto B8692;
    else D.Trap('invalid continuation') end;
  B8635:
    D.SaveValues();
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.ExternalWord(D.Target(12),4);
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) + (2));
    v10 := D.ExternalWord(D.Target(12),4);
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Int64(v11) + (2));
    D.ResultWord(2);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 8662;
    D.Invoke(D.Target(12),6);
    Exit;
  B8662:
    D.Release(2);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.ExternalWord(D.Target(12),4);
    v7 := D.Pool()+443;
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(2);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 8692;
    D.Invoke(D.Target(12),10);
    Exit;
  B8692:
    D.Release(3);
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := LongInt(Int64(v3) + (2));
    Dec(D.Words[D.Check(v1)],v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B8702, B8719;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8702: goto B8702;
      8719: goto B8719;
    else D.Trap('invalid continuation') end;
  B8702:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 8719;
    D.Invoke(D.Target(12),6);
    Exit;
  B8719:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B8722, B8732, B8735, B8736, B8740, B8744, B8747, B8750, B8753, B8756, B8759, B8762, B8763, B8771, B8779, B8785, B8806, B8822, B8842, B8848, B8853, B8858, B8883, B8896, B8918;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      8722: goto B8722;
      8732: goto B8732;
      8735: goto B8735;
      8736: goto B8736;
      8740: goto B8740;
      8744: goto B8744;
      8747: goto B8747;
      8750: goto B8750;
      8753: goto B8753;
      8756: goto B8756;
      8759: goto B8759;
      8762: goto B8762;
      8763: goto B8763;
      8771: goto B8771;
      8779: goto B8779;
      8785: goto B8785;
      8806: goto B8806;
      8822: goto B8822;
      8842: goto B8842;
      8848: goto B8848;
      8853: goto B8853;
      8858: goto B8858;
      8883: goto B8883;
      8896: goto B8896;
      8918: goto B8918;
    else D.Trap('invalid continuation') end;
  B8722:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 8732;
    D.Enter(3,D.Frame^);
    Exit;
  B8732:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8736); goto B8736 end else begin D.Step(8735); goto B8735 end;
  B8735:
    D.ReturnFrame();
    Exit;
  B8736:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 8740;
    D.Enter(4,D.Frame^);
    Exit;
  B8740:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(8763); goto B8763 end else begin D.Step(8744); goto B8744 end;
  B8744:
    D.ResultWord(12);
    PC := 8747;
    D.Enter(61,D.Frame^);
    Exit;
  B8747:
    D.ResultWord(11);
    PC := 8750;
    D.Enter(61,D.Frame^);
    Exit;
  B8750:
    D.ResultWord(1);
    PC := 8753;
    D.Enter(61,D.Frame^);
    Exit;
  B8753:
    D.ResultWord(0);
    PC := 8756;
    D.Enter(61,D.Frame^);
    Exit;
  B8756:
    D.ResultWord(4);
    PC := 8759;
    D.Enter(61,D.Frame^);
    Exit;
  B8759:
    D.ResultWord(2);
    PC := 8762;
    D.Enter(61,D.Frame^);
    Exit;
  B8762:
    D.ReturnFrame();
    Exit;
  B8763:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Global(55)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(8779); goto B8779 end else begin D.Step(8771); goto B8771 end;
  B8771:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+444;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(8785); goto B8785 end;
  B8779:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+445;
    D.ForwardWords(v1,v2,2);
    begin D.Step(8785); goto B8785 end;
  B8785:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := -(v5);
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := -(v8);
    v10 := LongInt(Int64(v9) - (1));
    D.ResultWord(11);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(9);
    PC := 8806;
    D.Enter(60,D.Frame^);
    Exit;
  B8806:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) + (v2));
    v4 := -(v3);
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := -(v6);
    v8 := LongInt(Int64(v7) - (1));
    D.ResultWord(12);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(8);
    PC := 8822;
    D.Enter(60,D.Frame^);
    Exit;
  B8822:
    v1 := D.Words[D.Global(59)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.ExternalWord(D.Target(12),4);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Pool()+447;
    D.ResultWord(1);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 8842;
    D.Enter(59,D.Frame^);
    Exit;
  B8842:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 8848;
    D.Enter(59,D.Frame^);
    Exit;
  B8848:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 8853;
    D.Enter(59,D.Frame^);
    Exit;
  B8853:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 8858;
    D.Enter(59,D.Frame^);
    Exit;
  B8858:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+59)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v7) + (2));
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v6) - (v9));
    v11 := LongInt(Int64(v10) - (1));
    D.Words[D.Check(Int64(v4)+60)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Global(57)];
    v14 := Ord(v12 = v13);
    if v14=0 then begin D.Step(8896); goto B8896 end else begin D.Step(8883); goto B8883 end;
  B8883:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(60)];
    v3 := D.ExternalWord(D.Target(12),15);
    v4 := D.ExternalWord(D.Target(12),16);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8896;
    D.Invoke(D.Target(12),9);
    Exit;
  B8896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+31)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+32)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := LongInt(Int64(v11) - (v12));
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v13);
    PC := 8918;
    D.Invoke(D.Target(13),15);
    Exit;
  B8918:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B8919, B8952, B8982;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      8919: goto B8919;
      8952: goto B8952;
      8982: goto B8982;
    else D.Trap('invalid continuation') end;
  B8919:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := D.ExternalWord(D.Target(12),4);
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := LongInt(Int64(v14) + (2));
    v16 := D.ExternalWord(D.Target(12),4);
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := LongInt(Int64(v17) + (2));
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v15);
    D.ResultWord(v18);
    PC := 8952;
    D.Invoke(D.Target(12),6);
    Exit;
  B8952:
    D.Release(2);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.ExternalWord(D.Target(12),4);
    v7 := D.Pool()+448;
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(2);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 8982;
    D.Invoke(D.Target(12),10);
    Exit;
  B8982:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v4) + (2));
    Dec(D.Words[D.Check(v2)],v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B8993, B9010;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      8993: goto B8993;
      9010: goto B9010;
    else D.Trap('invalid continuation') end;
  B8993:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 9010;
    D.Invoke(D.Target(12),6);
    Exit;
  B9010:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B9013, B9020, B9023, B9024, B9031, B9032, B9043, B9046, B9049, B9052, B9055, B9058, B9061, B9064, B9067, B9071, B9075, B9076, B9077, B9093, B9097, B9117, B9121, B9125, B9129, B9133, B9138, B9143, B9149;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      9013: goto B9013;
      9020: goto B9020;
      9023: goto B9023;
      9024: goto B9024;
      9031: goto B9031;
      9032: goto B9032;
      9043: goto B9043;
      9046: goto B9046;
      9049: goto B9049;
      9052: goto B9052;
      9055: goto B9055;
      9058: goto B9058;
      9061: goto B9061;
      9064: goto B9064;
      9067: goto B9067;
      9071: goto B9071;
      9075: goto B9075;
      9076: goto B9076;
      9077: goto B9077;
      9093: goto B9093;
      9097: goto B9097;
      9117: goto B9117;
      9121: goto B9121;
      9125: goto B9125;
      9129: goto B9129;
      9133: goto B9133;
      9138: goto B9138;
      9143: goto B9143;
      9149: goto B9149;
    else D.Trap('invalid continuation') end;
  B9013:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 9020;
    D.Enter(3,D.Frame^);
    Exit;
  B9020:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9024); goto B9024 end else begin D.Step(9023); goto B9023 end;
  B9023:
    D.ReturnFrame();
    Exit;
  B9024:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=0 then begin D.Step(9032); goto B9032 end else begin D.Step(9031); goto B9031 end;
  B9031:
    D.ReturnFrame();
    Exit;
  B9032:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if v5=0 then begin D.Step(9076); goto B9076 end else begin D.Step(9043); goto B9043 end;
  B9043:
    D.ResultWord(13);
    PC := 9046;
    D.Enter(64,D.Frame^);
    Exit;
  B9046:
    D.ResultWord(14);
    PC := 9049;
    D.Enter(64,D.Frame^);
    Exit;
  B9049:
    D.ResultWord(8);
    PC := 9052;
    D.Enter(64,D.Frame^);
    Exit;
  B9052:
    D.ResultWord(9);
    PC := 9055;
    D.Enter(64,D.Frame^);
    Exit;
  B9055:
    D.ResultWord(7);
    PC := 9058;
    D.Enter(64,D.Frame^);
    Exit;
  B9058:
    D.ResultWord(5);
    PC := 9061;
    D.Enter(64,D.Frame^);
    Exit;
  B9061:
    D.ResultWord(3);
    PC := 9064;
    D.Enter(64,D.Frame^);
    Exit;
  B9064:
    D.ResultWord(6);
    PC := 9067;
    D.Enter(64,D.Frame^);
    Exit;
  B9067:
    D.ResultWord(16);
    PC := 9071;
    D.Enter(64,D.Frame^);
    Exit;
  B9071:
    D.ResultWord(17);
    PC := 9075;
    D.Enter(64,D.Frame^);
    Exit;
  B9075:
    D.ReturnFrame();
    Exit;
  B9076:
    PC := 9077;
    D.Enter(4,D.Frame^);
    Exit;
  B9077:
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    D.ResultWord(13);
    D.ResultWord(10);
    PC := 9093;
    D.Enter(63,D.Frame^);
    Exit;
  B9093:
    D.ResultWord(14);
    D.ResultWord(11);
    PC := 9097;
    D.Enter(63,D.Frame^);
    Exit;
  B9097:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Global(59)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := -(v2);
    v4 := LongInt(Int64(v3) - (4));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.ResultWord(8);
    D.ResultWord(17);
    PC := 9117;
    D.Enter(63,D.Frame^);
    Exit;
  B9117:
    D.ResultWord(9);
    D.ResultWord(13);
    PC := 9121;
    D.Enter(63,D.Frame^);
    Exit;
  B9121:
    D.ResultWord(7);
    D.ResultWord(12);
    PC := 9125;
    D.Enter(63,D.Frame^);
    Exit;
  B9125:
    D.ResultWord(5);
    D.ResultWord(6);
    PC := 9129;
    D.Enter(63,D.Frame^);
    Exit;
  B9129:
    D.ResultWord(6);
    D.ResultWord(7);
    PC := 9133;
    D.Enter(63,D.Frame^);
    Exit;
  B9133:
    D.ResultWord(3);
    D.ResultWord(19);
    PC := 9138;
    D.Enter(63,D.Frame^);
    Exit;
  B9138:
    D.ResultWord(16);
    D.ResultWord(15);
    PC := 9143;
    D.Enter(63,D.Frame^);
    Exit;
  B9143:
    D.ResultWord(17);
    D.ResultWord(18);
    PC := 9149;
    D.Enter(63,D.Frame^);
    Exit;
  B9149:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B9150, B9157, B9160, B9161, B9168, B9169, B9170, B9177, B9186, B9195, B9216, B9218, B9226, B9234, B9237, B9252, B9260, B9263, B9271, B9279, B9289, B9313, B9327, B9348;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      9150: goto B9150;
      9157: goto B9157;
      9160: goto B9160;
      9161: goto B9161;
      9168: goto B9168;
      9169: goto B9169;
      9170: goto B9170;
      9177: goto B9177;
      9186: goto B9186;
      9195: goto B9195;
      9216: goto B9216;
      9218: goto B9218;
      9226: goto B9226;
      9234: goto B9234;
      9237: goto B9237;
      9252: goto B9252;
      9260: goto B9260;
      9263: goto B9263;
      9271: goto B9271;
      9279: goto B9279;
      9289: goto B9289;
      9313: goto B9313;
      9327: goto B9327;
      9348: goto B9348;
    else D.Trap('invalid continuation') end;
  B9150:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 9157;
    D.Enter(3,D.Frame^);
    Exit;
  B9157:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9161); goto B9161 end else begin D.Step(9160); goto B9160 end;
  B9160:
    D.ReturnFrame();
    Exit;
  B9161:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=0 then begin D.Step(9169); goto B9169 end else begin D.Step(9168); goto B9168 end;
  B9168:
    D.ReturnFrame();
    Exit;
  B9169:
    PC := 9170;
    D.Enter(4,D.Frame^);
    Exit;
  B9170:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9177;
    D.Invoke(D.Target(13),12);
    Exit;
  B9177:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+58)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 9186;
    D.Invoke(D.Target(13),12);
    Exit;
  B9186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+61)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 9195;
    D.Invoke(D.Target(13),12);
    Exit;
  B9195:
    v1 := D.Words[D.Global(59)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+60)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+59)];
    v8 := LongInt(Int64(v5) - (v7));
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := Ord(v9 <= 0);
    if v10=0 then begin D.Step(9218); goto B9218 end else begin D.Step(9216); goto B9216 end;
  B9216:
    D.Words[D.Check(D.Frame^+6)] := 8;
    begin D.Step(9218); goto B9218 end;
  B9218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(9237); goto B9237 end else begin D.Step(9226); goto B9226 end;
  B9226:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9234;
    D.Invoke(D.Target(13),6);
    Exit;
  B9234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9237;
    D.Enter(42,D.Frame^);
    Exit;
  B9237:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+61)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(9263); goto B9263 end else begin D.Step(9252); goto B9252 end;
  B9252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9260;
    D.Invoke(D.Target(13),6);
    Exit;
  B9260:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9263;
    D.Enter(19,D.Frame^);
    Exit;
  B9263:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(9289); goto B9289 end else begin D.Step(9271); goto B9271 end;
  B9271:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9279;
    D.Invoke(D.Target(13),6);
    Exit;
  B9279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+449;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 9289;
    D.Enter(20,D.Frame^);
    Exit;
  B9289:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+59)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+58)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := LongInt(Int64(v12) - (v15));
    v17 := LongInt(Int64(v16) - (1));
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(v17);
    PC := 9313;
    D.Invoke(D.Target(13),5);
    Exit;
  B9313:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 9327;
    D.Invoke(D.Target(13),5);
    Exit;
  B9327:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+61)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v5) + (v8));
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v12) + (1));
    D.ResultWord(v2);
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 9348;
    D.Invoke(D.Target(13),5);
    Exit;
  B9348:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B9349, B9353, B9358, B9362;
  var v1, v2: LongInt;
  begin
    case PC of
      9349: goto B9349;
      9353: goto B9353;
      9358: goto B9358;
      9362: goto B9362;
    else D.Trap('invalid continuation') end;
  B9349:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 9353;
    D.Enter(17,D.Frame^);
    Exit;
  B9353:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 9358;
    D.Invoke(D.Target(12),2);
    Exit;
  B9358:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 9362;
    D.Enter(12,D.Frame^);
    Exit;
  B9362:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B9363, B9381, B9386, B9387, B9391, B9397, B9402, B9403, B9408, B9417, B9423, B9429, B9434, B9435, B9441, B9447, B9452, B9453, B9458, B9476, B9482, B9489, B9495, B9500, B9501, B9539, B9545, B9550, B9551, B9556, B9570, B9579, B9582, B9588, B9598, B9608, B9622, B9626, B9633, B9639, B9644, B9645, B9651, B9669, B9676, B9682, B9689, B9695, B9702, B9710, B9714, B9717, B9721, B9728, B9735, B9736, B9741, B9747, B9753, B9759, B9762;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      9363: goto B9363;
      9381: goto B9381;
      9386: goto B9386;
      9387: goto B9387;
      9391: goto B9391;
      9397: goto B9397;
      9402: goto B9402;
      9403: goto B9403;
      9408: goto B9408;
      9417: goto B9417;
      9423: goto B9423;
      9429: goto B9429;
      9434: goto B9434;
      9435: goto B9435;
      9441: goto B9441;
      9447: goto B9447;
      9452: goto B9452;
      9453: goto B9453;
      9458: goto B9458;
      9476: goto B9476;
      9482: goto B9482;
      9489: goto B9489;
      9495: goto B9495;
      9500: goto B9500;
      9501: goto B9501;
      9539: goto B9539;
      9545: goto B9545;
      9550: goto B9550;
      9551: goto B9551;
      9556: goto B9556;
      9570: goto B9570;
      9579: goto B9579;
      9582: goto B9582;
      9588: goto B9588;
      9598: goto B9598;
      9608: goto B9608;
      9622: goto B9622;
      9626: goto B9626;
      9633: goto B9633;
      9639: goto B9639;
      9644: goto B9644;
      9645: goto B9645;
      9651: goto B9651;
      9669: goto B9669;
      9676: goto B9676;
      9682: goto B9682;
      9689: goto B9689;
      9695: goto B9695;
      9702: goto B9702;
      9710: goto B9710;
      9714: goto B9714;
      9717: goto B9717;
      9721: goto B9721;
      9728: goto B9728;
      9735: goto B9735;
      9736: goto B9736;
      9741: goto B9741;
      9747: goto B9747;
      9753: goto B9753;
      9759: goto B9759;
      9762: goto B9762;
    else D.Trap('invalid continuation') end;
  B9363:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+450;
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Check(D.Frame^+6);
    D.ResultWord(v5);
    PC := 9381;
    D.Enter(9,D.Frame^);
    Exit;
  B9381:
    v1 := D.Words[D.Global(48)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9387); goto B9387 end else begin D.Step(9386); goto B9386 end;
  B9386:
    D.ReturnFrame();
    Exit;
  B9387:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9391;
    D.Invoke(D.Target(12),1);
    Exit;
  B9391:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9403); goto B9403 end else begin D.Step(9397); goto B9397 end;
  B9397:
    v1 := D.ExternalWord(D.Target(12),3);
    D.ResultWord(v1);
    PC := 9402;
    D.Enter(66,D.Frame^);
    Exit;
  B9402:
    D.ReturnFrame();
    Exit;
  B9403:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 9408;
    D.Invoke(D.Target(12),4);
    Exit;
  B9408:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(13),6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 9417;
    D.Invoke(D.Target(13),7);
    Exit;
  B9417:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 9423;
    D.Invoke(D.Target(13),22);
    Exit;
  B9423:
    v1 := D.ExternalWord(D.Target(13),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9435); goto B9435 end else begin D.Step(9429); goto B9429 end;
  B9429:
    v1 := D.ExternalWord(D.Target(13),3);
    D.ResultWord(v1);
    PC := 9434;
    D.Enter(66,D.Frame^);
    Exit;
  B9434:
    D.ReturnFrame();
    Exit;
  B9435:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 9441;
    D.Invoke(D.Target(13),27);
    Exit;
  B9441:
    v1 := D.ExternalWord(D.Target(13),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9453); goto B9453 end else begin D.Step(9447); goto B9447 end;
  B9447:
    v1 := D.ExternalWord(D.Target(13),3);
    D.ResultWord(v1);
    PC := 9452;
    D.Enter(66,D.Frame^);
    Exit;
  B9452:
    D.ReturnFrame();
    Exit;
  B9453:
    v1 := D.Words[D.Global(51)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9476); goto B9476 end else begin D.Step(9458); goto B9458 end;
  B9458:
    v1 := D.ExternalWord(D.Target(13),4);
    v2 := LongInt(Int64(v1) * (3));
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.ExternalWord(D.Target(13),5);
    v5 := LongInt(Int64(v4) * (3));
    v6 := SarLongInt(v5,2 and 31);
    D.Words[D.Check(D.Frame^+10)] := v6;
    begin D.Step(9482); goto B9482 end;
  B9476:
    v1 := D.Words[D.Global(55)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(56)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(9482); goto B9482 end;
  B9482:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9489;
    D.Invoke(D.Target(13),6);
    Exit;
  B9489:
    v1 := D.ExternalWord(D.Target(13),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9501); goto B9501 end else begin D.Step(9495); goto B9495 end;
  B9495:
    v1 := D.ExternalWord(D.Target(13),3);
    D.ResultWord(v1);
    PC := 9500;
    D.Enter(66,D.Frame^);
    Exit;
  B9500:
    D.ReturnFrame();
    Exit;
  B9501:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Global(59)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(4) + (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := LongInt(Int64(v14) - (4));
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := D.Words[D.Global(59)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := LongInt(Int64(v20) + (v20));
    v22 := LongInt(Int64(v21) + (4));
    v23 := LongInt(Int64(v22) + (4));
    v24 := LongInt(Int64(v18) - (v23));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v15);
    D.ResultWord(v24);
    PC := 9539;
    D.Invoke(D.Target(13),8);
    Exit;
  B9539:
    v1 := D.ExternalWord(D.Target(13),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9551); goto B9551 end else begin D.Step(9545); goto B9545 end;
  B9545:
    v1 := D.ExternalWord(D.Target(13),3);
    D.ResultWord(v1);
    PC := 9550;
    D.Enter(66,D.Frame^);
    Exit;
  B9550:
    D.ReturnFrame();
    Exit;
  B9551:
    v1 := D.Words[D.Global(51)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9570); goto B9570 end else begin D.Step(9556); goto B9556 end;
  B9556:
    v1 := D.ExternalWord(D.Target(13),4);
    v2 := SarLongInt(v1,3 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.ExternalWord(D.Target(13),5);
    v4 := SarLongInt(v3,3 and 31);
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(9626); goto B9626 end;
  B9570:
    v1 := D.Words[D.Global(51)];
    v2 := v1 and (3);
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(9622); goto B9622 end else begin D.Step(9579); goto B9579 end;
  B9579:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9582:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(9626); goto B9626 end;
  B9588:
    v1 := D.ExternalWord(D.Target(13),4);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(9626); goto B9626 end;
  B9598:
    v1 := D.ExternalWord(D.Target(13),5);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(9626); goto B9626 end;
  B9608:
    v1 := D.ExternalWord(D.Target(13),5);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.ExternalWord(D.Target(13),4);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(9626); goto B9626 end;
  B9622:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B9626:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9633;
    D.Invoke(D.Target(13),5);
    Exit;
  B9633:
    v1 := D.ExternalWord(D.Target(13),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9645); goto B9645 end else begin D.Step(9639); goto B9639 end;
  B9639:
    v1 := D.ExternalWord(D.Target(13),3);
    D.ResultWord(v1);
    PC := 9644;
    D.Enter(66,D.Frame^);
    Exit;
  B9644:
    D.ReturnFrame();
    Exit;
  B9645:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9651;
    D.Invoke(D.Target(13),25);
    Exit;
  B9651:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v7)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Check(Int64(v9)+58);
    D.ResultWord(v10);
    PC := 9669;
    D.Invoke(D.Target(13),1);
    Exit;
  B9669:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 9676;
    D.Invoke(D.Target(13),22);
    Exit;
  B9676:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+61);
    D.ResultWord(v2);
    PC := 9682;
    D.Invoke(D.Target(13),1);
    Exit;
  B9682:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 9689;
    D.Invoke(D.Target(13),22);
    Exit;
  B9689:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+62);
    D.ResultWord(v2);
    PC := 9695;
    D.Invoke(D.Target(13),1);
    Exit;
  B9695:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 9702;
    D.Invoke(D.Target(13),22);
    Exit;
  B9702:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+63)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 9710;
    D.Enter(62,D.Frame^);
    Exit;
  B9710:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 9714;
    D.Enter(58,D.Frame^);
    Exit;
  B9714:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 9717;
    D.Enter(6,D.Frame^);
    Exit;
  B9717:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 9721;
    D.Enter(21,D.Frame^);
    Exit;
  B9721:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(58)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9728;
    D.Invoke(D.Target(13),13);
    Exit;
  B9728:
    v1 := D.Global(51);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9736); goto B9736 end else begin D.Step(9735); goto B9735 end;
  B9735:
    D.ReturnFrame();
    Exit;
  B9736:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 9741;
    D.Invoke(D.Target(13),3);
    Exit;
  B9741:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    D.ResultWord(v2);
    PC := 9747;
    D.Invoke(D.Target(13),3);
    Exit;
  B9747:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    D.ResultWord(v2);
    PC := 9753;
    D.Invoke(D.Target(13),3);
    Exit;
  B9753:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    D.ResultWord(v2);
    PC := 9759;
    D.Invoke(D.Target(13),3);
    Exit;
  B9759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 9762;
    D.Enter(7,D.Frame^);
    Exit;
  B9762:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine67;
  label B9763, B9773, B9774, B9776, B9778, B9787, B9793, B9799, B9802, B9812, B9815, B9816, B9820;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9763: goto B9763;
      9773: goto B9773;
      9774: goto B9774;
      9776: goto B9776;
      9778: goto B9778;
      9787: goto B9787;
      9793: goto B9793;
      9799: goto B9799;
      9802: goto B9802;
      9812: goto B9812;
      9815: goto B9815;
      9816: goto B9816;
      9820: goto B9820;
    else D.Trap('invalid continuation') end;
  B9763:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(9774); goto B9774 end else begin D.Step(9773); goto B9773 end;
  B9773:
    D.ReturnFrame();
    Exit;
  B9774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9776;
    D.Enter(3,D.Frame^);
    Exit;
  B9776:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9802); goto B9802 end else begin D.Step(9778); goto B9778 end;
  B9778:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(Int64(v2)+58);
    D.ResultWord(v3);
    PC := 9787;
    D.Invoke(D.Target(13),2);
    Exit;
  B9787:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+61);
    D.ResultWord(v2);
    PC := 9793;
    D.Invoke(D.Target(13),2);
    Exit;
  B9793:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+62);
    D.ResultWord(v2);
    PC := 9799;
    D.Invoke(D.Target(13),2);
    Exit;
  B9799:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 9802;
    D.Enter(12,D.Frame^);
    Exit;
  B9802:
    v1 := D.Words[D.Global(57)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v4);
    PC := 9812;
    D.Invoke(D.Target(12),2);
    Exit;
  B9812:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(9816); goto B9816 end else begin D.Step(9815); goto B9815 end;
  B9815:
    D.ReturnFrame();
    Exit;
  B9816:
    D.Words[D.Global(57)] := 2147483520;
    PC := 9820;
    D.Enter(8,D.Frame^);
    Exit;
  B9820:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B9821, B9831, B9836, B9840, B9842, B9844, B9851, B9856, B9858, B9864, B9870, B9876, B9880, B9883, B9889, B9890;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      9821: goto B9821;
      9831: goto B9831;
      9836: goto B9836;
      9840: goto B9840;
      9842: goto B9842;
      9844: goto B9844;
      9851: goto B9851;
      9856: goto B9856;
      9858: goto B9858;
      9864: goto B9864;
      9870: goto B9870;
      9876: goto B9876;
      9880: goto B9880;
      9883: goto B9883;
      9889: goto B9889;
      9890: goto B9890;
    else D.Trap('invalid continuation') end;
  B9821:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.ExternalWord(D.Target(13),7);
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(9831); goto B9831 end;
  B9831:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(9883); goto B9883 end else begin D.Step(9836); goto B9836 end;
  B9836:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(9876); goto B9876 end else begin D.Step(9840); goto B9840 end;
  B9840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9842;
    D.Enter(3,D.Frame^);
    Exit;
  B9842:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9876); goto B9876 end else begin D.Step(9844); goto B9844 end;
  B9844:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 9851;
    D.Invoke(D.Target(13),3);
    Exit;
  B9851:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(9876); goto B9876 end else begin D.Step(9856); goto B9856 end;
  B9856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9858;
    D.Enter(6,D.Frame^);
    Exit;
  B9858:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    D.ResultWord(v2);
    PC := 9864;
    D.Invoke(D.Target(13),3);
    Exit;
  B9864:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    D.ResultWord(v2);
    PC := 9870;
    D.Invoke(D.Target(13),3);
    Exit;
  B9870:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    D.ResultWord(v2);
    PC := 9876;
    D.Invoke(D.Target(13),3);
    Exit;
  B9876:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9880;
    D.Invoke(D.Target(13),21);
    Exit;
  B9880:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(9831); goto B9831 end;
  B9883:
    v1 := D.Words[D.Global(57)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(9890); goto B9890 end else begin D.Step(9889); goto B9889 end;
  B9889:
    PC := 9890;
    D.Enter(8,D.Frame^);
    Exit;
  B9890:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B9891, B9910;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      9891: goto B9891;
      9910: goto B9910;
    else D.Trap('invalid continuation') end;
  B9891:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Pool()+454;
    v5 := D.Reserve(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 9910;
    D.Invoke(D.Target(7),40);
    Exit;
  B9910:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B9913, B9923, B9940, B9950, B9973, B9978, B9983, B9988, B9993, B9995, B9997, B10009, B10020, B10024, B10028, B10032, B10036, B10040, B10044, B10048, B10052, B10056, B10061, B10066, B10071, B10076, B10081, B10086, B10091, B10096, B10101, B10106, B10111, B10116, B10121, B10126, B10145, B10147, B10151, B10154, B10159;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      9913: goto B9913;
      9923: goto B9923;
      9940: goto B9940;
      9950: goto B9950;
      9973: goto B9973;
      9978: goto B9978;
      9983: goto B9983;
      9988: goto B9988;
      9993: goto B9993;
      9995: goto B9995;
      9997: goto B9997;
      10009: goto B10009;
      10020: goto B10020;
      10024: goto B10024;
      10028: goto B10028;
      10032: goto B10032;
      10036: goto B10036;
      10040: goto B10040;
      10044: goto B10044;
      10048: goto B10048;
      10052: goto B10052;
      10056: goto B10056;
      10061: goto B10061;
      10066: goto B10066;
      10071: goto B10071;
      10076: goto B10076;
      10081: goto B10081;
      10086: goto B10086;
      10091: goto B10091;
      10096: goto B10096;
      10101: goto B10101;
      10106: goto B10106;
      10111: goto B10111;
      10116: goto B10116;
      10121: goto B10121;
      10126: goto B10126;
      10145: goto B10145;
      10147: goto B10147;
      10151: goto B10151;
      10154: goto B10154;
      10159: goto B10159;
    else D.Trap('invalid continuation') end;
  B9913:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    PC := 9923;
    D.Enter(68,D.Frame^);
    Exit;
  B9923:
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+456;
    v3 := D.Pool()+459;
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(4096);
    PC := 9940;
    D.Invoke(D.Target(7),2);
    Exit;
  B9940:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 9950;
    D.Invoke(D.Target(7),28);
    Exit;
  B9950:
    v1 := D.ExternalWord(D.Target(13),8);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+460;
    v4 := D.Reserve(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.Pool()+1;
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 9973;
    D.Invoke(D.Target(7),40);
    Exit;
  B9973:
    D.Release(1);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 9978;
    D.Enter(69,D.Frame^);
    Exit;
  B9978:
    v1 := D.Words[D.Global(58)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 9983;
    D.Enter(69,D.Frame^);
    Exit;
  B9983:
    v1 := D.Words[D.Global(58)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 9988;
    D.Enter(69,D.Frame^);
    Exit;
  B9988:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(10154); goto B10154 end else begin D.Step(9993); goto B9993 end;
  B9993:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 9995;
    D.Enter(3,D.Frame^);
    Exit;
  B9995:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10147); goto B10147 end else begin D.Step(9997); goto B9997 end;
  B9997:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.ExternalWord(D.Target(5),5);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(10147); goto B10147 end else begin D.Step(10009); goto B10009 end;
  B10009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+462;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 10020;
    D.Invoke(D.Target(7),40);
    Exit;
  B10020:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 10024;
    D.Enter(69,D.Frame^);
    Exit;
  B10024:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 10028;
    D.Enter(69,D.Frame^);
    Exit;
  B10028:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 10032;
    D.Enter(69,D.Frame^);
    Exit;
  B10032:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 10036;
    D.Enter(69,D.Frame^);
    Exit;
  B10036:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 10040;
    D.Enter(69,D.Frame^);
    Exit;
  B10040:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 10044;
    D.Enter(69,D.Frame^);
    Exit;
  B10044:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 10048;
    D.Enter(69,D.Frame^);
    Exit;
  B10048:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 10052;
    D.Enter(69,D.Frame^);
    Exit;
  B10052:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.ResultWord(v2);
    PC := 10056;
    D.Enter(69,D.Frame^);
    Exit;
  B10056:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    D.ResultWord(v2);
    PC := 10061;
    D.Enter(69,D.Frame^);
    Exit;
  B10061:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.ResultWord(v2);
    PC := 10066;
    D.Enter(69,D.Frame^);
    Exit;
  B10066:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.ResultWord(v2);
    PC := 10071;
    D.Enter(69,D.Frame^);
    Exit;
  B10071:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    D.ResultWord(v2);
    PC := 10076;
    D.Enter(69,D.Frame^);
    Exit;
  B10076:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+64)];
    D.ResultWord(v2);
    PC := 10081;
    D.Enter(69,D.Frame^);
    Exit;
  B10081:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+65)];
    D.ResultWord(v2);
    PC := 10086;
    D.Enter(69,D.Frame^);
    Exit;
  B10086:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+67)];
    D.ResultWord(v2);
    PC := 10091;
    D.Enter(69,D.Frame^);
    Exit;
  B10091:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+66)];
    D.ResultWord(v2);
    PC := 10096;
    D.Enter(69,D.Frame^);
    Exit;
  B10096:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+68)];
    D.ResultWord(v2);
    PC := 10101;
    D.Enter(69,D.Frame^);
    Exit;
  B10101:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+69)];
    D.ResultWord(v2);
    PC := 10106;
    D.Enter(69,D.Frame^);
    Exit;
  B10106:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+70)];
    D.ResultWord(v2);
    PC := 10111;
    D.Enter(69,D.Frame^);
    Exit;
  B10111:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+71)];
    D.ResultWord(v2);
    PC := 10116;
    D.Enter(69,D.Frame^);
    Exit;
  B10116:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    D.ResultWord(v2);
    PC := 10121;
    D.Enter(69,D.Frame^);
    Exit;
  B10121:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+73)];
    D.ResultWord(v2);
    PC := 10126;
    D.Enter(69,D.Frame^);
    Exit;
  B10126:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+465;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(Int64(v5)+26);
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 10145;
    D.Invoke(D.Target(7),40);
    Exit;
  B10145:
    D.Release(1);
    begin D.Step(10147); goto B10147 end;
  B10147:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 10151;
    D.Invoke(D.Target(13),20);
    Exit;
  B10151:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(9988); goto B9988 end;
  B10154:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 10159;
    D.Invoke(D.Target(7),3);
    Exit;
  B10159:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B10160, B10173, B10178, B10182, B10197, B10202, B10205;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      10160: goto B10160;
      10173: goto B10173;
      10178: goto B10178;
      10182: goto B10182;
      10197: goto B10197;
      10202: goto B10202;
      10205: goto B10205;
    else D.Trap('invalid continuation') end;
  B10160:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(127);
    D.ResultWord(0);
    PC := 10173;
    D.Invoke(D.Target(7),38);
    Exit;
  B10173:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10182); goto B10182 end end else begin D.Step(10178); goto B10178 end;
  B10178:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(10182); goto B10182 end;
  B10182:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+7)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Check(D.Frame^+5);
    v7 := D.Global(48);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(127);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 10197;
    D.Invoke(D.Target(8),15);
    Exit;
  B10197:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(10205); goto B10205 end end else begin D.Step(10202); goto B10202 end;
  B10202:
    v1 := D.Words[D.Global(48)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(10205); goto B10205 end;
  B10205:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+7)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B10207, B10220, B10225, B10229, B10239, B10246, B10248, B10252, B10259, B10268, B10270, B10274, B10284, B10291, B10293, B10297, B10304, B10313, B10315, B10319, B10346, B10357, B10395, B10399, B10403, B10410, B10417, B10420, B10423, B10428, B10429, B10432, B10438, B10439, B10440, B10445, B10452, B10456, B10463, B10467, B10474, B10485, B10489;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      10207: goto B10207;
      10220: goto B10220;
      10225: goto B10225;
      10229: goto B10229;
      10239: goto B10239;
      10246: goto B10246;
      10248: goto B10248;
      10252: goto B10252;
      10259: goto B10259;
      10268: goto B10268;
      10270: goto B10270;
      10274: goto B10274;
      10284: goto B10284;
      10291: goto B10291;
      10293: goto B10293;
      10297: goto B10297;
      10304: goto B10304;
      10313: goto B10313;
      10315: goto B10315;
      10319: goto B10319;
      10346: goto B10346;
      10357: goto B10357;
      10395: goto B10395;
      10399: goto B10399;
      10403: goto B10403;
      10410: goto B10410;
      10417: goto B10417;
      10420: goto B10420;
      10423: goto B10423;
      10428: goto B10428;
      10429: goto B10429;
      10432: goto B10432;
      10438: goto B10438;
      10439: goto B10439;
      10440: goto B10440;
      10445: goto B10445;
      10452: goto B10452;
      10456: goto B10456;
      10463: goto B10463;
      10467: goto B10467;
      10474: goto B10474;
      10485: goto B10485;
      10489: goto B10489;
    else D.Trap('invalid continuation') end;
  B10207:
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Check(Int64(v4)+26);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(127);
    D.ResultWord(0);
    PC := 10220;
    D.Enter(44,D.Frame^);
    Exit;
  B10220:
    v1 := D.Words[D.Global(48)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10229); goto B10229 end else begin D.Step(10225); goto B10225 end;
  B10225:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    D.ReturnFrame();
    Exit;
  B10229:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.ExternalWord(D.Target(13),4);
    v5 := -(v4);
    v6 := Ord(v3 < v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(10246); goto B10246 end end else begin D.Step(10239); goto B10239 end;
  B10239:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.ExternalWord(D.Target(13),4);
    v5 := Ord(v3 > v4);
    D.ResultWord(v5);
    begin D.Step(10246); goto B10246 end;
  B10246:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10252); goto B10252 end else begin D.Step(10248); goto B10248 end;
  B10248:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    D.ReturnFrame();
    Exit;
  B10252:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(10268); goto B10268 end end else begin D.Step(10259); goto B10259 end;
  B10259:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.ExternalWord(D.Target(13),4);
    v5 := LongInt(Int64(v4) + (v4));
    v6 := Ord(v3 > v5);
    D.ResultWord(v6);
    begin D.Step(10268); goto B10268 end;
  B10268:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10274); goto B10274 end else begin D.Step(10270); goto B10270 end;
  B10270:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    D.ReturnFrame();
    Exit;
  B10274:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.ExternalWord(D.Target(13),5);
    v5 := -(v4);
    v6 := Ord(v3 < v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(10291); goto B10291 end end else begin D.Step(10284); goto B10284 end;
  B10284:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.ExternalWord(D.Target(13),5);
    v5 := Ord(v3 > v4);
    D.ResultWord(v5);
    begin D.Step(10291); goto B10291 end;
  B10291:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10297); goto B10297 end else begin D.Step(10293); goto B10293 end;
  B10293:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    D.ReturnFrame();
    Exit;
  B10297:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(10313); goto B10313 end end else begin D.Step(10304); goto B10304 end;
  B10304:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.ExternalWord(D.Target(13),5);
    v5 := LongInt(Int64(v4) + (v4));
    v6 := Ord(v3 > v5);
    D.ResultWord(v6);
    begin D.Step(10313); goto B10313 end;
  B10313:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10319); goto B10319 end else begin D.Step(10315); goto B10315 end;
  B10315:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    D.ReturnFrame();
    Exit;
  B10319:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v5)+6)] := 0;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Check(Int64(v10)+7)] := 0;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+5)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    D.ResultWord(v12);
    D.ResultWord(v15);
    D.ResultWord(v18);
    PC := 10346;
    D.Invoke(D.Target(13),5);
    Exit;
  B10346:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 10357;
    D.Invoke(D.Target(13),6);
    Exit;
  B10357:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(59)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(4) + (v8));
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := LongInt(Int64(v14) - (4));
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := D.Words[D.Global(59)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := LongInt(Int64(v20) + (v20));
    v22 := LongInt(Int64(v21) + (4));
    v23 := LongInt(Int64(v22) + (4));
    v24 := LongInt(Int64(v18) - (v23));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v15);
    D.ResultWord(v24);
    PC := 10395;
    D.Invoke(D.Target(13),8);
    Exit;
  B10395:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 10399;
    D.Enter(58,D.Frame^);
    Exit;
  B10399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10410); goto B10410 end else begin D.Step(10403); goto B10403 end;
  B10403:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(Int64(v2)+19);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10410;
    D.Enter(30,D.Frame^);
    Exit;
  B10410:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(58)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10417;
    D.Invoke(D.Target(13),13);
    Exit;
  B10417:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 10420;
    D.Enter(6,D.Frame^);
    Exit;
  B10420:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(10429); goto B10429 end else begin D.Step(10423); goto B10423 end;
  B10423:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 10428;
    D.Enter(70,D.Frame^);
    Exit;
  B10428:
    D.ReturnFrame();
    Exit;
  B10429:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(10439); goto B10439 end else begin D.Step(10432); goto B10432 end;
  B10432:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 10438;
    D.Enter(71,D.Frame^);
    Exit;
  B10438:
    D.ReturnFrame();
    Exit;
  B10439:
    PC := 10440;
    D.Enter(4,D.Frame^);
    Exit;
  B10440:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 10445;
    D.Invoke(D.Target(13),3);
    Exit;
  B10445:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+58)];
    D.ResultWord(v3);
    PC := 10452;
    D.Invoke(D.Target(13),3);
    Exit;
  B10452:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 10456;
    D.Enter(42,D.Frame^);
    Exit;
  B10456:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+61)];
    D.ResultWord(v3);
    PC := 10463;
    D.Invoke(D.Target(13),3);
    Exit;
  B10463:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 10467;
    D.Enter(19,D.Frame^);
    Exit;
  B10467:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+62)];
    D.ResultWord(v3);
    PC := 10474;
    D.Invoke(D.Target(13),3);
    Exit;
  B10474:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+467;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 10485;
    D.Enter(20,D.Frame^);
    Exit;
  B10485:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 10489;
    D.Enter(21,D.Frame^);
    Exit;
  B10489:
    D.Words[D.Global(48)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B10493, B10497, B10503, B10518, B10523, B10529, B10536;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      10493: goto B10493;
      10497: goto B10497;
      10503: goto B10503;
      10518: goto B10518;
      10523: goto B10523;
      10529: goto B10529;
      10536: goto B10536;
    else D.Trap('invalid continuation') end;
  B10493:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 10497;
    D.Enter(67,D.Frame^);
    Exit;
  B10497:
    D.ResultWord(10000);
    PC := 10503;
    D.Invoke(D.Target(16),3);
    Exit;
  B10503:
    v1 := D.Words[D.Global(53)];
    D.Store(v1);
    v2 := D.Words[D.Global(54)];
    v3 := D.Words[D.Global(31)];
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 10518;
    D.Invoke(D.Target(16),13);
    Exit;
  B10518:
    D.Release(1);
    PC := 10523;
    D.Invoke(D.Target(16),4);
    Exit;
  B10523:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 10529;
    D.Invoke(D.Target(7),3);
    Exit;
  B10529:
    v1 := D.Pool()+468;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 10536;
    D.Invoke(D.Target(7),7);
    Exit;
  B10536:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B10537, B10566, B10572, B10573, B10581, B10589, B10595, B10601, B10603, B10605, B10606, B10612, B10615, B10620, B10623, B10625, B10627, B10628, B10632, B10636, B10643, B10644, B10646, B10650, B10655, B10660, B10667, B10672, B10673, B10678, B10683, B10694, B10700, B10706, B10708, B10710, B10711, B10718, B10723, B10728, B10733, B10738, B10743, B10748, B10753, B10758, B10763, B10768, B10773, B10778, B10783, B10788, B10793, B10798, B10803, B10808, B10813, B10818, B10823, B10828, B10838, B10841, B10845, B10849, B10851, B10853, B10855, B10858, B10860, B10865, B10867, B10872;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      10537: goto B10537;
      10566: goto B10566;
      10572: goto B10572;
      10573: goto B10573;
      10581: goto B10581;
      10589: goto B10589;
      10595: goto B10595;
      10601: goto B10601;
      10603: goto B10603;
      10605: goto B10605;
      10606: goto B10606;
      10612: goto B10612;
      10615: goto B10615;
      10620: goto B10620;
      10623: goto B10623;
      10625: goto B10625;
      10627: goto B10627;
      10628: goto B10628;
      10632: goto B10632;
      10636: goto B10636;
      10643: goto B10643;
      10644: goto B10644;
      10646: goto B10646;
      10650: goto B10650;
      10655: goto B10655;
      10660: goto B10660;
      10667: goto B10667;
      10672: goto B10672;
      10673: goto B10673;
      10678: goto B10678;
      10683: goto B10683;
      10694: goto B10694;
      10700: goto B10700;
      10706: goto B10706;
      10708: goto B10708;
      10710: goto B10710;
      10711: goto B10711;
      10718: goto B10718;
      10723: goto B10723;
      10728: goto B10728;
      10733: goto B10733;
      10738: goto B10738;
      10743: goto B10743;
      10748: goto B10748;
      10753: goto B10753;
      10758: goto B10758;
      10763: goto B10763;
      10768: goto B10768;
      10773: goto B10773;
      10778: goto B10778;
      10783: goto B10783;
      10788: goto B10788;
      10793: goto B10793;
      10798: goto B10798;
      10803: goto B10803;
      10808: goto B10808;
      10813: goto B10813;
      10818: goto B10818;
      10823: goto B10823;
      10828: goto B10828;
      10838: goto B10838;
      10841: goto B10841;
      10845: goto B10845;
      10849: goto B10849;
      10851: goto B10851;
      10853: goto B10853;
      10855: goto B10855;
      10858: goto B10858;
      10860: goto B10860;
      10865: goto B10865;
      10867: goto B10867;
      10872: goto B10872;
    else D.Trap('invalid continuation') end;
  B10537:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+4);
    v3 := D.Pool()+471;
    v4 := D.Pool()+474;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 10566;
    D.Invoke(D.Target(7),1);
    Exit;
  B10566:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10573); goto B10573 end else begin D.Step(10572); goto B10572 end;
  B10572:
    D.ReturnFrame();
    Exit;
  B10573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 10581;
    D.Invoke(D.Target(7),28);
    Exit;
  B10581:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(0);
    PC := 10589;
    D.Invoke(D.Target(7),38);
    Exit;
  B10589:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10601); goto B10601 end end else begin D.Step(10595); goto B10595 end;
  B10595:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+1;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(10601); goto B10601 end;
  B10601:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10606); goto B10606 end else begin D.Step(10603); goto B10603 end;
  B10603:
    PC := 10605;
    D.Enter(76,D.Frame^);
    Exit;
  B10605:
    D.ReturnFrame();
    Exit;
  B10606:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Global(3);
    D.ResultWord(v1);
    PC := 10612;
    D.Enter(74,D.Frame^);
    Exit;
  B10612:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(10623); goto B10623 end end else begin D.Step(10615); goto B10615 end;
  B10615:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10623); goto B10623 end end else begin D.Step(10620); goto B10620 end;
  B10620:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 >= 2);
    D.ResultWord(v2);
    begin D.Step(10623); goto B10623 end;
  B10623:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10628); goto B10628 end else begin D.Step(10625); goto B10625 end;
  B10625:
    PC := 10627;
    D.Enter(76,D.Frame^);
    Exit;
  B10627:
    D.ReturnFrame();
    Exit;
  B10628:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 10632;
    D.Enter(74,D.Frame^);
    Exit;
  B10632:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 10636;
    D.Enter(74,D.Frame^);
    Exit;
  B10636:
    v1 := D.Words[D.Global(58)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10643;
    D.Invoke(D.Target(13),5);
    Exit;
  B10643:
    PC := 10644;
    D.Enter(1,D.Frame^);
    Exit;
  B10644:
    PC := 10646;
    D.Enter(72,D.Frame^);
    Exit;
  B10646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 10650;
    D.Invoke(D.Target(7),17);
    Exit;
  B10650:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 10655;
    D.Invoke(D.Target(7),18);
    Exit;
  B10655:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 >= v2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(10860); goto B10860 end else begin D.Step(10660); goto B10660 end;
  B10660:
    v1 := D.Words[D.Global(53)];
    v2 := D.Words[D.Global(54)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 10667;
    D.Invoke(D.Target(17),4);
    Exit;
  B10667:
    v1 := -(3);
    D.ResultWord(v1);
    PC := 10672;
    D.Invoke(D.Target(17),3);
    Exit;
  B10672:
    PC := 10673;
    D.Enter(5,D.Frame^);
    Exit;
  B10673:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 10678;
    D.Enter(65,D.Frame^);
    Exit;
  B10678:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(10646); goto B10646 end else begin D.Step(10683); goto B10683 end;
  B10683:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(127);
    D.ResultWord(0);
    PC := 10694;
    D.Invoke(D.Target(7),38);
    Exit;
  B10694:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(10706); goto B10706 end end else begin D.Step(10700); goto B10700 end;
  B10700:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+475;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(10706); goto B10706 end;
  B10706:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10711); goto B10711 end else begin D.Step(10708); goto B10708 end;
  B10708:
    PC := 10710;
    D.Enter(76,D.Frame^);
    Exit;
  B10710:
    D.ReturnFrame();
    Exit;
  B10711:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 10718;
    D.Enter(74,D.Frame^);
    Exit;
  B10718:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 10723;
    D.Enter(74,D.Frame^);
    Exit;
  B10723:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 10728;
    D.Enter(74,D.Frame^);
    Exit;
  B10728:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 10733;
    D.Enter(74,D.Frame^);
    Exit;
  B10733:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 10738;
    D.Enter(74,D.Frame^);
    Exit;
  B10738:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    PC := 10743;
    D.Enter(74,D.Frame^);
    Exit;
  B10743:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 10748;
    D.Enter(74,D.Frame^);
    Exit;
  B10748:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 10753;
    D.Enter(74,D.Frame^);
    Exit;
  B10753:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (10));
    D.ResultWord(v2);
    PC := 10758;
    D.Enter(74,D.Frame^);
    Exit;
  B10758:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+19);
    D.ResultWord(v2);
    PC := 10763;
    D.Enter(74,D.Frame^);
    Exit;
  B10763:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+20);
    D.ResultWord(v2);
    PC := 10768;
    D.Enter(74,D.Frame^);
    Exit;
  B10768:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+21);
    D.ResultWord(v2);
    PC := 10773;
    D.Enter(74,D.Frame^);
    Exit;
  B10773:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 10778;
    D.Enter(74,D.Frame^);
    Exit;
  B10778:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+64);
    D.ResultWord(v2);
    PC := 10783;
    D.Enter(74,D.Frame^);
    Exit;
  B10783:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+65);
    D.ResultWord(v2);
    PC := 10788;
    D.Enter(74,D.Frame^);
    Exit;
  B10788:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+67);
    D.ResultWord(v2);
    PC := 10793;
    D.Enter(74,D.Frame^);
    Exit;
  B10793:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+66);
    D.ResultWord(v2);
    PC := 10798;
    D.Enter(74,D.Frame^);
    Exit;
  B10798:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+68);
    D.ResultWord(v2);
    PC := 10803;
    D.Enter(74,D.Frame^);
    Exit;
  B10803:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+69);
    D.ResultWord(v2);
    PC := 10808;
    D.Enter(74,D.Frame^);
    Exit;
  B10808:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+70);
    D.ResultWord(v2);
    PC := 10813;
    D.Enter(74,D.Frame^);
    Exit;
  B10813:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+71);
    D.ResultWord(v2);
    PC := 10818;
    D.Enter(74,D.Frame^);
    Exit;
  B10818:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+72);
    D.ResultWord(v2);
    PC := 10823;
    D.Enter(74,D.Frame^);
    Exit;
  B10823:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+73);
    D.ResultWord(v2);
    PC := 10828;
    D.Enter(74,D.Frame^);
    Exit;
  B10828:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v2)+26);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(127);
    D.ResultWord(0);
    PC := 10838;
    D.Invoke(D.Target(7),38);
    Exit;
  B10838:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(10845); goto B10845 end end else begin D.Step(10841); goto B10841 end;
  B10841:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(10845); goto B10845 end;
  B10845:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(10853); goto B10853 end else begin D.Step(10849); goto B10849 end;
  B10849:
    PC := 10851;
    D.Enter(76,D.Frame^);
    Exit;
  B10851:
    begin D.Step(10860); goto B10860 end;
  B10853:
    PC := 10855;
    D.Enter(75,D.Frame^);
    Exit;
  B10855:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(10646); goto B10646 end else begin D.Step(10858); goto B10858 end;
  B10858:
    PC := 10860;
    D.Enter(76,D.Frame^);
    Exit;
  B10860:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(10867); goto B10867 end else begin D.Step(10865); goto B10865 end;
  B10865:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 10867;
    D.Enter(7,D.Frame^);
    Exit;
  B10867:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 10872;
    D.Invoke(D.Target(7),3);
    Exit;
  B10872:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B10873, B10891, B10896, B10901, B10903, B10905, B10914, B10920, B10926, B10943, B10948, B10950, B10956, B10962, B10968, B10971, B10987, B10991, B10994;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      10873: goto B10873;
      10891: goto B10891;
      10896: goto B10896;
      10901: goto B10901;
      10903: goto B10903;
      10905: goto B10905;
      10914: goto B10914;
      10920: goto B10920;
      10926: goto B10926;
      10943: goto B10943;
      10948: goto B10948;
      10950: goto B10950;
      10956: goto B10956;
      10962: goto B10962;
      10968: goto B10968;
      10971: goto B10971;
      10987: goto B10987;
      10991: goto B10991;
      10994: goto B10994;
    else D.Trap('invalid continuation') end;
  B10873:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.ExternalWord(D.Target(13),8);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.ExternalWord(D.Target(13),5);
    v3 := LongInt(Int64(v2) - (8));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(10891); goto B10891 end;
  B10891:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(10994); goto B10994 end else begin D.Step(10896); goto B10896 end;
  B10896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(10987); goto B10987 end else begin D.Step(10901); goto B10901 end;
  B10901:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 10903;
    D.Enter(3,D.Frame^);
    Exit;
  B10903:
    v1 := D.Argument();
    if v1=0 then begin D.Step(10987); goto B10987 end else begin D.Step(10905); goto B10905 end;
  B10905:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+58)];
    D.ResultWord(v3);
    PC := 10914;
    D.Invoke(D.Target(13),4);
    Exit;
  B10914:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    D.ResultWord(v2);
    PC := 10920;
    D.Invoke(D.Target(13),4);
    Exit;
  B10920:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    D.ResultWord(v2);
    PC := 10926;
    D.Invoke(D.Target(13),4);
    Exit;
  B10926:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) - (v6));
    D.Words[D.Check(Int64(v3)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 10943;
    D.Invoke(D.Target(13),5);
    Exit;
  B10943:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(10971); goto B10971 end else begin D.Step(10948); goto B10948 end;
  B10948:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 10950;
    D.Enter(6,D.Frame^);
    Exit;
  B10950:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    D.ResultWord(v2);
    PC := 10956;
    D.Invoke(D.Target(13),3);
    Exit;
  B10956:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    D.ResultWord(v2);
    PC := 10962;
    D.Invoke(D.Target(13),3);
    Exit;
  B10962:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    D.ResultWord(v2);
    PC := 10968;
    D.Invoke(D.Target(13),3);
    Exit;
  B10968:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 10971;
    D.Enter(21,D.Frame^);
    Exit;
  B10971:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Global(59)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (4));
    Dec(D.Words[D.Check(v1)],v4);
    v5 := D.Check(D.Frame^+5);
    v6 := D.Words[D.Global(59)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (4));
    Inc(D.Words[D.Check(v5)],v8);
    begin D.Step(10987); goto B10987 end;
  B10987:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 10991;
    D.Invoke(D.Target(13),20);
    Exit;
  B10991:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(10891); goto B10891 end;
  B10994:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B10995, B11000, B11007, B11009, B11013, B11018, B11020, B11022, B11025, B11027, B11030, B11034, B11037;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      10995: goto B10995;
      11000: goto B11000;
      11007: goto B11007;
      11009: goto B11009;
      11013: goto B11013;
      11018: goto B11018;
      11020: goto B11020;
      11022: goto B11022;
      11025: goto B11025;
      11027: goto B11027;
      11030: goto B11030;
      11034: goto B11034;
      11037: goto B11037;
    else D.Trap('invalid continuation') end;
  B10995:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 11000;
    D.Enter(13,D.Frame^);
    Exit;
  B11000:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (1);
    D.Words[D.Global(3)] := v3;
    PC := 11007;
    D.Enter(1,D.Frame^);
    Exit;
  B11007:
    PC := 11009;
    D.Enter(72,D.Frame^);
    Exit;
  B11009:
    v1 := D.ExternalWord(D.Target(13),7);
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(11013); goto B11013 end;
  B11013:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(11037); goto B11037 end else begin D.Step(11018); goto B11018 end;
  B11018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 11020;
    D.Enter(3,D.Frame^);
    Exit;
  B11020:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11030); goto B11030 end else begin D.Step(11022); goto B11022 end;
  B11022:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 11025;
    D.Enter(58,D.Frame^);
    Exit;
  B11025:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 11027;
    D.Enter(6,D.Frame^);
    Exit;
  B11027:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 11030;
    D.Enter(21,D.Frame^);
    Exit;
  B11030:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 11034;
    D.Invoke(D.Target(13),21);
    Exit;
  B11034:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(11013); goto B11013 end;
  B11037:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B11038, B11044, B11045, B11046, B11080, B11098, B11118;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      11038: goto B11038;
      11044: goto B11044;
      11045: goto B11045;
      11046: goto B11046;
      11080: goto B11080;
      11098: goto B11098;
      11118: goto B11118;
    else D.Trap('invalid continuation') end;
  B11038:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(11045); goto B11045 end else begin D.Step(11044); goto B11044 end;
  B11044:
    D.ReturnFrame();
    Exit;
  B11045:
    PC := 11046;
    D.Enter(4,D.Frame^);
    Exit;
  B11046:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+20)];
    v7 := LongInt(Int64(v3) - (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(Int64(v9)+22)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v7,v10,kdDiv);
    D.Words[D.Check(Int64(v1)+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+8)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    v17 := D.Words[D.Check(Int64(v16)+21)];
    v18 := LongInt(Int64(v14) - (v17));
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+5)];
    v21 := D.Words[D.Check(Int64(v20)+22)];
    if v21=0 then D.Trap('division by zero');
    v22 := KronosDivide(v18,v21,kdDiv);
    D.Words[D.Check(Int64(v12)+10)] := v22;
    v23 := D.Words[D.Check(D.Frame^)];
    v24 := D.Words[D.Check(Int64(v23)+4)];
    D.ResultWord(v24);
    D.ResultWord(5);
    PC := 11080;
    D.Invoke(D.Target(13),27);
    Exit;
  B11080:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := LongInt(Int64(v11) - (1));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(v12);
    PC := 11098;
    D.Invoke(D.Target(13),34);
    Exit;
  B11098:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+10)];
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 11118;
    D.Invoke(D.Target(13),34);
    Exit;
  B11118:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B11121;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      11121: goto B11121;
    else D.Trap('invalid continuation') end;
  B11121:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+70)];
    D.Words[D.Check(Int64(v1)+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(Int64(v7)+71)];
    D.Words[D.Check(Int64(v5)+8)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B11134, B11144, B11147, B11148, B11160, B11161, B11166, B11168, B11207, B11225, B11226, B11231, B11232, B11239, B11244, B11246, B11249, B11253, B11259, B11262, B11264, B11266, B11269, B11271, B11318, B11321, B11325, B11330, B11339, B11345, B11353;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      11134: goto B11134;
      11144: goto B11144;
      11147: goto B11147;
      11148: goto B11148;
      11160: goto B11160;
      11161: goto B11161;
      11166: goto B11166;
      11168: goto B11168;
      11207: goto B11207;
      11225: goto B11225;
      11226: goto B11226;
      11231: goto B11231;
      11232: goto B11232;
      11239: goto B11239;
      11244: goto B11244;
      11246: goto B11246;
      11249: goto B11249;
      11253: goto B11253;
      11259: goto B11259;
      11262: goto B11262;
      11264: goto B11264;
      11266: goto B11266;
      11269: goto B11269;
      11271: goto B11271;
      11318: goto B11318;
      11321: goto B11321;
      11325: goto B11325;
      11330: goto B11330;
      11339: goto B11339;
      11345: goto B11345;
      11353: goto B11353;
    else D.Trap('invalid continuation') end;
  B11134:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 11144;
    D.Enter(3,D.Frame^);
    Exit;
  B11144:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11148); goto B11148 end else begin D.Step(11147); goto B11147 end;
  B11147:
    D.ReturnFrame();
    Exit;
  B11148:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.ExternalWord(D.Target(5),5);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(11161); goto B11161 end else begin D.Step(11160); goto B11160 end;
  B11160:
    D.ReturnFrame();
    Exit;
  B11161:
    v1 := -(5);
    D.ResultWord(v1);
    PC := 11166;
    D.Invoke(D.Target(17),3);
    Exit;
  B11166:
    PC := 11168;
    D.Enter(81,D.Frame^);
    Exit;
  B11168:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+20)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+22)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v4,v6,kdDiv);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+23)];
    v13 := LongInt(Int64(v10) + (v12));
    D.Words[D.Check(D.Frame^+9)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+21)];
    v17 := LongInt(Int64(v14) - (v16));
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+22)];
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v17,v19,kdDiv);
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(Int64(v24)+24)];
    v26 := LongInt(Int64(v23) + (v25));
    D.Words[D.Check(D.Frame^+10)] := v26;
    v27 := D.Words[D.Check(D.Frame^+9)];
    v28 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v27);
    D.ResultWord(v28);
    PC := 11207;
    D.Invoke(D.Target(17),4);
    Exit;
  B11207:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+0)] := 2;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.ExternalWord(D.Target(13),6);
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    if v8=0 then begin D.Step(11226); goto B11226 end else begin D.Step(11225); goto B11225 end;
  B11225:
    PC := 11226;
    D.Enter(4,D.Frame^);
    Exit;
  B11226:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(11232); goto B11232 end else begin D.Step(11231); goto B11231 end;
  B11231:
    PC := 11232;
    D.Enter(5,D.Frame^);
    Exit;
  B11232:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+70)];
    v4 := Ord(v1 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(11244); goto B11244 end end else begin D.Step(11239); goto B11239 end;
  B11239:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+71)];
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(11244); goto B11244 end;
  B11244:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11264); goto B11264 end else begin D.Step(11246); goto B11246 end;
  B11246:
    PC := 11249;
    D.Invoke(D.Target(6),2);
    Exit;
  B11249:
    D.SaveValues();
    PC := 11253;
    D.Invoke(D.Target(9),5);
    Exit;
  B11253:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(11264); goto B11264 end else begin D.Step(11259); goto B11259 end;
  B11259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 11262;
    D.Enter(19,D.Frame^);
    Exit;
  B11262:
    PC := 11264;
    D.Enter(81,D.Frame^);
    Exit;
  B11264:
    PC := 11266;
    D.Enter(80,D.Frame^);
    Exit;
  B11266:
    PC := 11269;
    D.Invoke(D.Target(17),2);
    Exit;
  B11269:
    PC := 11271;
    D.Enter(80,D.Frame^);
    Exit;
  B11271:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(17),6);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+23)];
    v8 := LongInt(Int64(v5) - (v7));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+22)];
    v11 := LongInt(Int64(v8) * (v10));
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+20)];
    v14 := LongInt(Int64(v11) + (v13));
    D.Words[D.Check(Int64(v1)+70)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.ExternalWord(D.Target(17),7);
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v16) - (v18));
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(Int64(v20)+24)];
    v22 := LongInt(Int64(v19) - (v21));
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(Int64(v23)+22)];
    v25 := LongInt(Int64(v22) * (v24));
    v26 := D.Words[D.Check(D.Frame^+5)];
    v27 := D.Words[D.Check(Int64(v26)+21)];
    v28 := LongInt(Int64(v25) + (v27));
    D.Words[D.Check(Int64(v15)+71)] := v28;
    v29 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v29);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 11318;
    D.Enter(32,D.Frame^);
    Exit;
  B11318:
    PC := 11321;
    D.Invoke(D.Target(9),5);
    Exit;
  B11321:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(11345); goto B11345 end else begin D.Step(11325); goto B11325 end;
  B11325:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 11330;
    D.Invoke(D.Target(9),1);
    Exit;
  B11330:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 82);
    if v3=0 then begin D.Step(11345); goto B11345 end else begin D.Step(11339); goto B11339 end;
  B11339:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 11345;
    D.Enter(30,D.Frame^);
    Exit;
  B11345:
    v1 := D.ExternalWord(D.Target(6),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(11226); goto B11226 end else begin D.Step(11353); goto B11353 end;
  B11353:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B11354, B11374, B11392, B11403, B11406, B11412, B11423, B11426, B11432, B11438, B11444, B11448, B11454, B11458;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      11354: goto B11354;
      11374: goto B11374;
      11392: goto B11392;
      11403: goto B11403;
      11406: goto B11406;
      11412: goto B11412;
      11423: goto B11423;
      11426: goto B11426;
      11432: goto B11432;
      11438: goto B11438;
      11444: goto B11444;
      11448: goto B11448;
      11454: goto B11454;
      11458: goto B11458;
    else D.Trap('invalid continuation') end;
  B11354:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 11374;
    D.Invoke(D.Target(13),6);
    Exit;
  B11374:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+19);
    D.ForwardWords(v1,v3,4);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Check(Int64(v5)+19);
    D.ForwardWords(v4,v6,4);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := Ord(v7 < v9);
    if v10=0 then begin D.Step(11403); goto B11403 end else begin D.Step(11392); goto B11392 end;
  B11392:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(Int64(v3)+2)] := v6;
    begin D.Step(11406); goto B11406 end;
  B11403:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(11406); goto B11406 end;
  B11406:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(11423); goto B11423 end else begin D.Step(11412); goto B11412 end;
  B11412:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(Int64(v3)+3)] := v6;
    begin D.Step(11426); goto B11426 end;
  B11423:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(11426); goto B11426 end;
  B11426:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(11438); goto B11438 end else begin D.Step(11432); goto B11432 end;
  B11432:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    Dec(D.Words[D.Check(v2)],v4);
    begin D.Step(11438); goto B11438 end;
  B11438:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(11448); goto B11448 end else begin D.Step(11444); goto B11444 end;
  B11444:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 11448;
    D.Enter(30,D.Frame^);
    Exit;
  B11448:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(11458); goto B11458 end else begin D.Step(11454); goto B11454 end;
  B11454:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 11458;
    D.Enter(30,D.Frame^);
    Exit;
  B11458:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B11459, B11468, B11471, B11472, B11478, B11486, B11494, B11499, B11504, B11505, B11509, B11515, B11521, B11527, B11534, B11540, B11543, B11550, B11554, B11557, B11565, B11570, B11576, B11578, B11584, B11599, B11612, B11614, B11621, B11634, B11642, B11656, B11659, B11661, B11665, B11671, B11677, B11683, B11686;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      11459: goto B11459;
      11468: goto B11468;
      11471: goto B11471;
      11472: goto B11472;
      11478: goto B11478;
      11486: goto B11486;
      11494: goto B11494;
      11499: goto B11499;
      11504: goto B11504;
      11505: goto B11505;
      11509: goto B11509;
      11515: goto B11515;
      11521: goto B11521;
      11527: goto B11527;
      11534: goto B11534;
      11540: goto B11540;
      11543: goto B11543;
      11550: goto B11550;
      11554: goto B11554;
      11557: goto B11557;
      11565: goto B11565;
      11570: goto B11570;
      11576: goto B11576;
      11578: goto B11578;
      11584: goto B11584;
      11599: goto B11599;
      11612: goto B11612;
      11614: goto B11614;
      11621: goto B11621;
      11634: goto B11634;
      11642: goto B11642;
      11656: goto B11656;
      11659: goto B11659;
      11661: goto B11661;
      11665: goto B11665;
      11671: goto B11671;
      11677: goto B11677;
      11683: goto B11683;
      11686: goto B11686;
    else D.Trap('invalid continuation') end;
  B11459:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 11468;
    D.Enter(3,D.Frame^);
    Exit;
  B11468:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11472); goto B11472 end else begin D.Step(11471); goto B11471 end;
  B11471:
    D.ReturnFrame();
    Exit;
  B11472:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(11505); goto B11505 end else begin D.Step(11478); goto B11478 end;
  B11478:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.ExternalWord(D.Target(13),4);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(11505); goto B11505 end else begin D.Step(11486); goto B11486 end;
  B11486:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.ExternalWord(D.Target(13),5);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(11505); goto B11505 end else begin D.Step(11494); goto B11494 end;
  B11494:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(11505); goto B11505 end else begin D.Step(11499); goto B11499 end;
  B11499:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(11505); goto B11505 end else begin D.Step(11504); goto B11504 end;
  B11504:
    D.ReturnFrame();
    Exit;
  B11505:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 11509;
    D.Invoke(D.Target(13),4);
    Exit;
  B11509:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    D.ResultWord(v2);
    PC := 11515;
    D.Invoke(D.Target(13),4);
    Exit;
  B11515:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    D.ResultWord(v2);
    PC := 11521;
    D.Invoke(D.Target(13),4);
    Exit;
  B11521:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    D.ResultWord(v2);
    PC := 11527;
    D.Invoke(D.Target(13),4);
    Exit;
  B11527:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if v4=0 then begin D.Step(11614); goto B11614 end else begin D.Step(11534); goto B11534 end;
  B11534:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 11540;
    D.Invoke(D.Target(13),20);
    Exit;
  B11540:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+63)] := v2;
    begin D.Step(11543); goto B11543 end;
  B11543:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+63)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(11570); goto B11570 end else begin D.Step(11550); goto B11550 end;
  B11550:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+63)];
    D.ResultWord(v2);
    PC := 11554;
    D.Enter(3,D.Frame^);
    Exit;
  B11554:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11570); goto B11570 end else begin D.Step(11557); goto B11557 end;
  B11557:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+63)];
    D.ResultWord(v3);
    PC := 11565;
    D.Invoke(D.Target(13),20);
    Exit;
  B11565:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+63)] := v2;
    begin D.Step(11543); goto B11543 end;
  B11570:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(58)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 11576;
    D.Invoke(D.Target(13),13);
    Exit;
  B11576:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 11578;
    D.Enter(7,D.Frame^);
    Exit;
  B11578:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 11584;
    D.Invoke(D.Target(13),5);
    Exit;
  B11584:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    v5 := D.ExternalWord(D.Target(13),4);
    v6 := D.ExternalWord(D.Target(13),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 11599;
    D.Enter(82,D.Frame^);
    Exit;
  B11599:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(60)];
    v3 := D.ExternalWord(D.Target(12),15);
    v4 := D.ExternalWord(D.Target(12),16);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11612;
    D.Invoke(D.Target(12),9);
    Exit;
  B11612:
    begin D.Step(11656); goto B11656 end;
  B11614:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+63)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 11621;
    D.Invoke(D.Target(13),13);
    Exit;
  B11621:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(13),4);
    v3 := D.ExternalWord(D.Target(13),5);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 11634;
    D.Enter(82,D.Frame^);
    Exit;
  B11634:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 11642;
    D.Invoke(D.Target(13),5);
    Exit;
  B11642:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(12),14);
    v3 := D.ExternalWord(D.Target(12),15);
    v4 := D.ExternalWord(D.Target(12),16);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11656;
    D.Invoke(D.Target(12),9);
    Exit;
  B11656:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 11659;
    D.Enter(58,D.Frame^);
    Exit;
  B11659:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 11661;
    D.Enter(6,D.Frame^);
    Exit;
  B11661:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 11665;
    D.Invoke(D.Target(13),3);
    Exit;
  B11665:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    D.ResultWord(v2);
    PC := 11671;
    D.Invoke(D.Target(13),3);
    Exit;
  B11671:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    D.ResultWord(v2);
    PC := 11677;
    D.Invoke(D.Target(13),3);
    Exit;
  B11677:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    D.ResultWord(v2);
    PC := 11683;
    D.Invoke(D.Target(13),3);
    Exit;
  B11683:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 11686;
    D.Enter(21,D.Frame^);
    Exit;
  B11686:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B11687, B11694, B11697, B11698, B11712;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      11687: goto B11687;
      11694: goto B11694;
      11697: goto B11697;
      11698: goto B11698;
      11712: goto B11712;
    else D.Trap('invalid continuation') end;
  B11687:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 11694;
    D.Enter(3,D.Frame^);
    Exit;
  B11694:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11698); goto B11698 end else begin D.Step(11697); goto B11697 end;
  B11697:
    D.ReturnFrame();
    Exit;
  B11698:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    D.Words[D.Check(Int64(v2)+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 11712;
    D.Enter(71,D.Frame^);
    Exit;
  B11712:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B11713, B11721, B11724, B11725, B11734, B11735, B11741, B11747, B11753, B11759, B11763, B11766, B11784, B11813, B11827, B11830, B11833, B11864, B11890, B11895, B11901, B11902, B11908, B11914, B11920, B11924, B11929, B11937, B11945, B11980, B11983, B11986, B11988, B11992, B11998, B12004, B12010, B12016, B12019, B12020, B12028, B12063, B12069, B12072, B12077;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      11713: goto B11713;
      11721: goto B11721;
      11724: goto B11724;
      11725: goto B11725;
      11734: goto B11734;
      11735: goto B11735;
      11741: goto B11741;
      11747: goto B11747;
      11753: goto B11753;
      11759: goto B11759;
      11763: goto B11763;
      11766: goto B11766;
      11784: goto B11784;
      11813: goto B11813;
      11827: goto B11827;
      11830: goto B11830;
      11833: goto B11833;
      11864: goto B11864;
      11890: goto B11890;
      11895: goto B11895;
      11901: goto B11901;
      11902: goto B11902;
      11908: goto B11908;
      11914: goto B11914;
      11920: goto B11920;
      11924: goto B11924;
      11929: goto B11929;
      11937: goto B11937;
      11945: goto B11945;
      11980: goto B11980;
      11983: goto B11983;
      11986: goto B11986;
      11988: goto B11988;
      11992: goto B11992;
      11998: goto B11998;
      12004: goto B12004;
      12010: goto B12010;
      12016: goto B12016;
      12019: goto B12019;
      12020: goto B12020;
      12028: goto B12028;
      12063: goto B12063;
      12069: goto B12069;
      12072: goto B12072;
      12077: goto B12077;
    else D.Trap('invalid continuation') end;
  B11713:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 11721;
    D.Enter(3,D.Frame^);
    Exit;
  B11721:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11725); goto B11725 end else begin D.Step(11724); goto B11724 end;
  B11724:
    D.ReturnFrame();
    Exit;
  B11725:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(11735); goto B11735 end else begin D.Step(11734); goto B11734 end;
  B11734:
    D.ReturnFrame();
    Exit;
  B11735:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(11902); goto B11902 end else begin D.Step(11741); goto B11741 end;
  B11741:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    D.ResultWord(v2);
    PC := 11747;
    D.Invoke(D.Target(13),4);
    Exit;
  B11747:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    D.ResultWord(v2);
    PC := 11753;
    D.Invoke(D.Target(13),4);
    Exit;
  B11753:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    D.ResultWord(v2);
    PC := 11759;
    D.Invoke(D.Target(13),4);
    Exit;
  B11759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 11763;
    D.Invoke(D.Target(13),4);
    Exit;
  B11763:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 11766;
    D.Enter(58,D.Frame^);
    Exit;
  B11766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.ExternalWord(D.Target(12),4);
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) + (4));
    v11 := LongInt(Int64(v7) - (v10));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v11);
    PC := 11784;
    D.Invoke(D.Target(13),5);
    Exit;
  B11784:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v4) + (4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+58)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v7) + (v10));
    v12 := LongInt(Int64(v11) + (4));
    v13 := D.ExternalWord(D.Target(12),4);
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v14) + (4));
    D.ResultWord(v6);
    D.ResultWord(v12);
    D.ResultWord(v15);
    PC := 11813;
    D.Invoke(D.Target(13),6);
    Exit;
  B11813:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+58)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.ExternalWord(D.Target(12),4);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 11827;
    D.Invoke(D.Target(13),8);
    Exit;
  B11827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 11830;
    D.Enter(42,D.Frame^);
    Exit;
  B11830:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 11833;
    D.Enter(62,D.Frame^);
    Exit;
  B11833:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 17;
    v3 := D.ExternalWord(D.Target(12),4);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (5));
    v6 := D.ExternalWord(D.Target(12),4);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.ExternalWord(D.Target(12),4);
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (2));
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 11864;
    D.Invoke(D.Target(12),6);
    Exit;
  B11864:
    D.Release(2);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 17;
    v4 := D.ExternalWord(D.Target(12),4);
    v5 := D.Pool()+477;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+0)] := 18;
    D.ResultWord(v6);
    begin D.Step(11890); goto B11890 end;
  B11890:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(0);
    PC := 11895;
    D.Invoke(D.Target(12),10);
    Exit;
  B11895:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 11901;
    D.Invoke(D.Target(13),3);
    Exit;
  B11901:
    D.ReturnFrame();
    Exit;
  B11902:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    D.ResultWord(v2);
    PC := 11908;
    D.Invoke(D.Target(13),4);
    Exit;
  B11908:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    D.ResultWord(v2);
    PC := 11914;
    D.Invoke(D.Target(13),4);
    Exit;
  B11914:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    D.ResultWord(v2);
    PC := 11920;
    D.Invoke(D.Target(13),4);
    Exit;
  B11920:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 11924;
    D.Invoke(D.Target(13),4);
    Exit;
  B11924:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(12020); goto B12020 end else begin D.Step(11929); goto B11929 end;
  B11929:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 11937;
    D.Invoke(D.Target(13),6);
    Exit;
  B11937:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 11945;
    D.Invoke(D.Target(13),5);
    Exit;
  B11945:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(59)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(4) + (v7));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := LongInt(Int64(v12) - (4));
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := D.Words[D.Global(59)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := LongInt(Int64(v17) + (v17));
    v19 := LongInt(Int64(v18) + (4));
    v20 := LongInt(Int64(v19) + (4));
    v21 := LongInt(Int64(v15) - (v20));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v13);
    D.ResultWord(v21);
    PC := 11980;
    D.Invoke(D.Target(13),8);
    Exit;
  B11980:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 11983;
    D.Enter(58,D.Frame^);
    Exit;
  B11983:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 11986;
    D.Enter(62,D.Frame^);
    Exit;
  B11986:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 11988;
    D.Enter(6,D.Frame^);
    Exit;
  B11988:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 11992;
    D.Invoke(D.Target(13),3);
    Exit;
  B11992:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    D.ResultWord(v2);
    PC := 11998;
    D.Invoke(D.Target(13),3);
    Exit;
  B11998:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    D.ResultWord(v2);
    PC := 12004;
    D.Invoke(D.Target(13),3);
    Exit;
  B12004:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    D.ResultWord(v2);
    PC := 12010;
    D.Invoke(D.Target(13),3);
    Exit;
  B12010:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 12016;
    D.Enter(30,D.Frame^);
    Exit;
  B12016:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 12019;
    D.Enter(21,D.Frame^);
    Exit;
  B12019:
    D.ReturnFrame();
    Exit;
  B12020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(55)];
    v3 := D.Words[D.Global(56)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12028;
    D.Invoke(D.Target(13),6);
    Exit;
  B12028:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(59)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(4) + (v7));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := LongInt(Int64(v12) - (4));
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := D.Words[D.Global(59)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := LongInt(Int64(v17) + (v17));
    v19 := LongInt(Int64(v18) + (4));
    v20 := LongInt(Int64(v19) + (4));
    v21 := LongInt(Int64(v15) - (v20));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v13);
    D.ResultWord(v21);
    PC := 12063;
    D.Invoke(D.Target(13),8);
    Exit;
  B12063:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 12069;
    D.Enter(30,D.Frame^);
    Exit;
  B12069:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 12072;
    D.Enter(62,D.Frame^);
    Exit;
  B12072:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 12077;
    D.Enter(71,D.Frame^);
    Exit;
  B12077:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B12078, B12085, B12088, B12089, B12098;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      12078: goto B12078;
      12085: goto B12085;
      12088: goto B12088;
      12089: goto B12089;
      12098: goto B12098;
    else D.Trap('invalid continuation') end;
  B12078:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 12085;
    D.Enter(3,D.Frame^);
    Exit;
  B12085:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12089); goto B12089 end else begin D.Step(12088); goto B12088 end;
  B12088:
    D.ReturnFrame();
    Exit;
  B12089:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v5=0);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 12098;
    D.Enter(70,D.Frame^);
    Exit;
  B12098:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B12099, B12110, B12111, B12119, B12120, B12121, B12129, B12137, B12141, B12142, B12146, B12150, B12151, B12155, B12158, B12159, B12179, B12183, B12195, B12199, B12205, B12211, B12217, B12226, B12229, B12231, B12237, B12243, B12249, B12252;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      12099: goto B12099;
      12110: goto B12110;
      12111: goto B12111;
      12119: goto B12119;
      12120: goto B12120;
      12121: goto B12121;
      12129: goto B12129;
      12137: goto B12137;
      12141: goto B12141;
      12142: goto B12142;
      12146: goto B12146;
      12150: goto B12150;
      12151: goto B12151;
      12155: goto B12155;
      12158: goto B12158;
      12159: goto B12159;
      12179: goto B12179;
      12183: goto B12183;
      12195: goto B12195;
      12199: goto B12199;
      12205: goto B12205;
      12211: goto B12211;
      12217: goto B12217;
      12226: goto B12226;
      12229: goto B12229;
      12231: goto B12231;
      12237: goto B12237;
      12243: goto B12243;
      12249: goto B12249;
      12252: goto B12252;
    else D.Trap('invalid continuation') end;
  B12099:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(58)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(12111); goto B12111 end else begin D.Step(12110); goto B12110 end;
  B12110:
    D.ReturnFrame();
    Exit;
  B12111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(12120); goto B12120 end else begin D.Step(12119); goto B12119 end;
  B12119:
    D.ReturnFrame();
    Exit;
  B12120:
    PC := 12121;
    D.Enter(4,D.Frame^);
    Exit;
  B12121:
    v1 := D.ExternalWord(D.Target(12),12);
    v2 := Ord(v1 < 32);
    if v2=0 then begin D.Step(12142); goto B12142 end else begin D.Step(12129); goto B12129 end;
  B12129:
    v1 := D.ExternalWord(D.Target(12),13);
    v2 := Ord(v1 < 32);
    if v2=0 then begin D.Step(12142); goto B12142 end else begin D.Step(12137); goto B12137 end;
  B12137:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 12141;
    D.Enter(70,D.Frame^);
    Exit;
  B12141:
    D.ReturnFrame();
    Exit;
  B12142:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(12151); goto B12151 end else begin D.Step(12146); goto B12146 end;
  B12146:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 12150;
    D.Enter(70,D.Frame^);
    Exit;
  B12150:
    D.ReturnFrame();
    Exit;
  B12151:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(12159); goto B12159 end else begin D.Step(12155); goto B12155 end;
  B12155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12158;
    D.Enter(83,D.Frame^);
    Exit;
  B12158:
    D.ReturnFrame();
    Exit;
  B12159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.ExternalWord(D.Target(12),12);
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Global(55)];
    v10 := Ord(v8 < v9);
    if v10=0 then begin D.Step(12183); goto B12183 end else begin D.Step(12179); goto B12179 end;
  B12179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(55)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(12183); goto B12183 end;
  B12183:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(12),13);
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Global(56)];
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(12199); goto B12199 end else begin D.Step(12195); goto B12195 end;
  B12195:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(56)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    begin D.Step(12199); goto B12199 end;
  B12199:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    D.ResultWord(v2);
    PC := 12205;
    D.Invoke(D.Target(13),4);
    Exit;
  B12205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    D.ResultWord(v2);
    PC := 12211;
    D.Invoke(D.Target(13),4);
    Exit;
  B12211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    D.ResultWord(v2);
    PC := 12217;
    D.Invoke(D.Target(13),4);
    Exit;
  B12217:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 12226;
    D.Enter(82,D.Frame^);
    Exit;
  B12226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12229;
    D.Enter(58,D.Frame^);
    Exit;
  B12229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12231;
    D.Enter(6,D.Frame^);
    Exit;
  B12231:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    D.ResultWord(v2);
    PC := 12237;
    D.Invoke(D.Target(13),3);
    Exit;
  B12237:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    D.ResultWord(v2);
    PC := 12243;
    D.Invoke(D.Target(13),3);
    Exit;
  B12243:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    D.ResultWord(v2);
    PC := 12249;
    D.Invoke(D.Target(13),3);
    Exit;
  B12249:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12252;
    D.Enter(21,D.Frame^);
    Exit;
  B12252:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B12253, B12266, B12276, B12277, B12278, B12291, B12297, B12301, B12302, B12308, B12314, B12318, B12319, B12321, B12327, B12330;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      12253: goto B12253;
      12266: goto B12266;
      12276: goto B12276;
      12277: goto B12277;
      12278: goto B12278;
      12291: goto B12291;
      12297: goto B12297;
      12301: goto B12301;
      12302: goto B12302;
      12308: goto B12308;
      12314: goto B12314;
      12318: goto B12318;
      12319: goto B12319;
      12321: goto B12321;
      12327: goto B12327;
      12330: goto B12330;
    else D.Trap('invalid continuation') end;
  B12253:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(12277); goto B12277 end else begin D.Step(12266); goto B12266 end;
  B12266:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(12),9);
    v3 := D.ExternalWord(D.Target(12),10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12276;
    D.Invoke(D.Target(13),5);
    Exit;
  B12276:
    D.ReturnFrame();
    Exit;
  B12277:
    PC := 12278;
    D.Enter(4,D.Frame^);
    Exit;
  B12278:
    v1 := D.ExternalWord(D.Target(12),9);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(12),10);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(12297); goto B12297 end else begin D.Step(12291); goto B12291 end;
  B12291:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(12297); goto B12297 end;
  B12297:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(12302); goto B12302 end else begin D.Step(12301); goto B12301 end;
  B12301:
    D.ReturnFrame();
    Exit;
  B12302:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    D.ResultWord(v2);
    PC := 12308;
    D.Invoke(D.Target(13),4);
    Exit;
  B12308:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12314;
    D.Invoke(D.Target(13),5);
    Exit;
  B12314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(12319); goto B12319 end else begin D.Step(12318); goto B12318 end;
  B12318:
    D.ReturnFrame();
    Exit;
  B12319:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12321;
    D.Enter(6,D.Frame^);
    Exit;
  B12321:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+58)];
    D.ResultWord(v2);
    PC := 12327;
    D.Invoke(D.Target(13),3);
    Exit;
  B12327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12330;
    D.Enter(21,D.Frame^);
    Exit;
  B12330:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B12331, B12342, B12343, B12347, B12350, B12351, B12352, B12363, B12369, B12375, B12381, B12389, B12391, B12392, B12397, B12398, B12404, B12419, B12424;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      12331: goto B12331;
      12342: goto B12342;
      12343: goto B12343;
      12347: goto B12347;
      12350: goto B12350;
      12351: goto B12351;
      12352: goto B12352;
      12363: goto B12363;
      12369: goto B12369;
      12375: goto B12375;
      12381: goto B12381;
      12389: goto B12389;
      12391: goto B12391;
      12392: goto B12392;
      12397: goto B12397;
      12398: goto B12398;
      12404: goto B12404;
      12419: goto B12419;
      12424: goto B12424;
    else D.Trap('invalid continuation') end;
  B12331:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(58)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(12343); goto B12343 end else begin D.Step(12342); goto B12342 end;
  B12342:
    D.ReturnFrame();
    Exit;
  B12343:
    v1 := D.ExternalWord(D.Target(12),5);
    D.ResultWord(v1);
    PC := 12347;
    D.Enter(3,D.Frame^);
    Exit;
  B12347:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12351); goto B12351 end else begin D.Step(12350); goto B12350 end;
  B12350:
    D.ReturnFrame();
    Exit;
  B12351:
    PC := 12352;
    D.Enter(4,D.Frame^);
    Exit;
  B12352:
    v1 := D.ExternalWord(D.Target(12),5);
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+58)];
    D.ResultWord(v3);
    PC := 12363;
    D.Invoke(D.Target(13),4);
    Exit;
  B12363:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+61)];
    D.ResultWord(v2);
    PC := 12369;
    D.Invoke(D.Target(13),4);
    Exit;
  B12369:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+62)];
    D.ResultWord(v2);
    PC := 12375;
    D.Invoke(D.Target(13),4);
    Exit;
  B12375:
    v1 := D.ExternalWord(D.Target(12),5);
    D.ResultWord(v1);
    PC := 12381;
    D.Invoke(D.Target(13),4);
    Exit;
  B12381:
    v1 := D.ExternalWord(D.Target(12),5);
    v2 := D.Words[D.Global(57)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(12392); goto B12392 end else begin D.Step(12389); goto B12389 end;
  B12389:
    D.ResultWord(2147483520);
    PC := 12391;
    D.Enter(7,D.Frame^);
    Exit;
  B12391:
    PC := 12392;
    D.Enter(8,D.Frame^);
    Exit;
  B12392:
    v1 := D.Words[D.Global(61)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12398); goto B12398 end else begin D.Step(12397); goto B12397 end;
  B12397:
    D.ReturnFrame();
    Exit;
  B12398:
    D.ResultWord(5000);
    PC := 12404;
    D.Invoke(D.Target(16),3);
    Exit;
  B12404:
    v1 := D.Words[D.Global(53)];
    D.Store(v1);
    v2 := D.Words[D.Global(54)];
    v3 := D.Words[D.Global(36)];
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 12419;
    D.Invoke(D.Target(16),13);
    Exit;
  B12419:
    D.Release(1);
    PC := 12424;
    D.Invoke(D.Target(16),4);
    Exit;
  B12424:
    D.Words[D.Global(61)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B12428, B12435, B12438, B12439, B12453;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      12428: goto B12428;
      12435: goto B12435;
      12438: goto B12438;
      12439: goto B12439;
      12453: goto B12453;
    else D.Trap('invalid continuation') end;
  B12428:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 12435;
    D.Enter(3,D.Frame^);
    Exit;
  B12435:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12439); goto B12439 end else begin D.Step(12438); goto B12438 end;
  B12438:
    D.ReturnFrame();
    Exit;
  B12439:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3=0);
    D.Words[D.Check(Int64(v2)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(Int64(v5)+19);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 12453;
    D.Enter(30,D.Frame^);
    Exit;
  B12453:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B12454, B12463, B12466, B12474, B12475, B12477, B12480;
  var v1, v2: LongInt;
  begin
    case PC of
      12454: goto B12454;
      12463: goto B12463;
      12466: goto B12466;
      12474: goto B12474;
      12475: goto B12475;
      12477: goto B12477;
      12480: goto B12480;
    else D.Trap('invalid continuation') end;
  B12454:
    v1 := D.Words[D.Global(43)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 12463;
    D.Enter(16,D.Frame^);
    Exit;
  B12463:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12475); goto B12475 end else begin D.Step(12466); goto B12466 end;
  B12466:
    v1 := D.Words[D.Global(58)];
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(0);
    PC := 12474;
    D.Invoke(D.Target(12),8);
    Exit;
  B12474:
    D.ReturnFrame();
    Exit;
  B12475:
    PC := 12477;
    D.Enter(54,D.Frame^);
    Exit;
  B12477:
    D.Finished^ := True;
    Exit;
  B12480:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B12481;
  begin
    case PC of
      12481: goto B12481;
    else D.Trap('invalid continuation') end;
  B12481:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B12482, B12509, B12534, B12538, B12544, B12550, B12559, B12562, B12567, B12569, B12601, B12603, B12611, B12621, B12631, B12634, B12641, B12643, B12646, B12654, B12663, B12670, B12672, B12674, B12687, B12690, B12692, B12697, B12706, B12709, B12711, B12733, B12735;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      12482: goto B12482;
      12509: goto B12509;
      12534: goto B12534;
      12538: goto B12538;
      12544: goto B12544;
      12550: goto B12550;
      12559: goto B12559;
      12562: goto B12562;
      12567: goto B12567;
      12569: goto B12569;
      12601: goto B12601;
      12603: goto B12603;
      12611: goto B12611;
      12621: goto B12621;
      12631: goto B12631;
      12634: goto B12634;
      12641: goto B12641;
      12643: goto B12643;
      12646: goto B12646;
      12654: goto B12654;
      12663: goto B12663;
      12670: goto B12670;
      12672: goto B12672;
      12674: goto B12674;
      12687: goto B12687;
      12690: goto B12690;
      12692: goto B12692;
      12697: goto B12697;
      12706: goto B12706;
      12709: goto B12709;
      12711: goto B12711;
      12733: goto B12733;
      12735: goto B12735;
    else D.Trap('invalid continuation') end;
  B12482:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(Int64(v7)+22)];
    D.Words[D.Check(Int64(v5)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+14)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+13)];
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 12509;
    D.Invoke(D.Target(5),57);
    Exit;
  B12509:
    v1 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := -(2);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    v8 := D.Check(D.Frame^+6);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := D.Words[D.Check(Int64(v11)+18)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 12534;
    D.Invoke(D.Target(5),63);
    Exit;
  B12534:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(12634); goto B12634 end else begin D.Step(12538); goto B12538 end;
  B12538:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12544;
    D.Invoke(D.Target(5),58);
    Exit;
  B12544:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(12621); goto B12621 end else begin D.Step(12550); goto B12550 end;
  B12550:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+17)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v5) shr (v3 and 31)));
    if v6=0 then begin D.Step(12621); goto B12621 end else begin D.Step(12559); goto B12559 end;
  B12559:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(12567); goto B12567 end end else begin D.Step(12562); goto B12562 end;
  B12562:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v1 = v4);
    D.ResultWord(v5);
    begin D.Step(12567); goto B12567 end;
  B12567:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12621); goto B12621 end else begin D.Step(12569); goto B12569 end;
  B12569:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v11) * (v11));
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v13) * (v13));
    v15 := LongInt(Int64(v12) + (v14));
    D.Words[D.Check(D.Frame^+11)] := v15;
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+6)];
    v21 := D.Words[D.Check(Int64(v20)+22)];
    v22 := LongInt(Int64(v18) + (v21));
    D.Words[D.Check(Int64(v16)+11)] := v22;
    v23 := D.Words[D.Check(D.Frame^+11)];
    v24 := D.Words[D.Check(D.Frame^+12)];
    v25 := Ord(v23 < v24);
    D.ResultWord(v25);
    begin D.Step(12601); goto B12601 end;
  B12601:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12621); goto B12621 end else begin D.Step(12603); goto B12603 end;
  B12603:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Int64(v3) * (v3));
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(12621); goto B12621 end else begin D.Step(12611); goto B12611 end;
  B12611:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(12621); goto B12621 end;
  B12621:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := D.Check(D.Frame^+6);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 12631;
    D.Invoke(D.Target(5),64);
    Exit;
  B12631:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12538); goto B12538 end else begin D.Step(12634); goto B12634 end;
  B12634:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(12643); goto B12643 end else begin D.Step(12641); goto B12641 end;
  B12641:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B12643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(12735); goto B12735 end else begin D.Step(12646); goto B12646 end;
  B12646:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(127);
    PC := 12654;
    D.Invoke(D.Target(5),28);
    Exit;
  B12654:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Pool()+478;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(12670); goto B12670 end end else begin D.Step(12663); goto B12663 end;
  B12663:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Pool()+481;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    D.ResultWord(v6);
    begin D.Step(12670); goto B12670 end;
  B12670:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12674); goto B12674 end else begin D.Step(12672); goto B12672 end;
  B12672:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B12674:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v3) + (12));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(Int64(v6)+18)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 12687;
    D.Invoke(D.Target(5),41);
    Exit;
  B12687:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12692); goto B12692 end else begin D.Step(12690); goto B12690 end;
  B12690:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B12692:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(12711); goto B12711 end else begin D.Step(12697); goto B12697 end;
  B12697:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v3) + (12));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 12706;
    D.Invoke(D.Target(5),42);
    Exit;
  B12706:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12692); goto B12692 end else begin D.Step(12709); goto B12709 end;
  B12709:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B12711:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+11)] := v3;
    v4 := D.Pool()+482;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+12)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+14)];
    D.Store(v9);
    D.ResultWord(v4);
    D.ResultWord(18);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 12733;
    D.Invoke(D.Target(2),5);
    Exit;
  B12733:
    D.Release(3);
    begin D.Step(12735); goto B12735 end;
  B12735:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v3)+8)] := v4;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B12743, B12778, B12782, B12787, B12789, B12790, B12796, B12806, B12813, B12815, B12826, B12827, B12838, B12844, B12848, B12849, B12867, B12883, B12886, B12892, B12905, B12906, B12912, B12923, B12929, B12935, B12937, B12943, B12951, B12960, B12961, B12963, B12967, B12979, B12980, B12982, B12997, B12998, B13001, B13009, B13017, B13025, B13027, B13035, B13041, B13045, B13047, B13068, B13071, B13119, B13124, B13129, B13134, B13137, B13139, B13149, B13150, B13180, B13193, B13200, B13207, B13209, B13214, B13226, B13231, B13239, B13253, B13261, B13266, B13272, B13277, B13278, B13284, B13300, B13315, B13318, B13325, B13328, B13344, B13347, B13353, B13359, B13362, B13373, B13374, B13377, B13379, B13385, B13389, B13395, B13402, B13403, B13424, B13430, B13435, B13436;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      12743: goto B12743;
      12778: goto B12778;
      12782: goto B12782;
      12787: goto B12787;
      12789: goto B12789;
      12790: goto B12790;
      12796: goto B12796;
      12806: goto B12806;
      12813: goto B12813;
      12815: goto B12815;
      12826: goto B12826;
      12827: goto B12827;
      12838: goto B12838;
      12844: goto B12844;
      12848: goto B12848;
      12849: goto B12849;
      12867: goto B12867;
      12883: goto B12883;
      12886: goto B12886;
      12892: goto B12892;
      12905: goto B12905;
      12906: goto B12906;
      12912: goto B12912;
      12923: goto B12923;
      12929: goto B12929;
      12935: goto B12935;
      12937: goto B12937;
      12943: goto B12943;
      12951: goto B12951;
      12960: goto B12960;
      12961: goto B12961;
      12963: goto B12963;
      12967: goto B12967;
      12979: goto B12979;
      12980: goto B12980;
      12982: goto B12982;
      12997: goto B12997;
      12998: goto B12998;
      13001: goto B13001;
      13009: goto B13009;
      13017: goto B13017;
      13025: goto B13025;
      13027: goto B13027;
      13035: goto B13035;
      13041: goto B13041;
      13045: goto B13045;
      13047: goto B13047;
      13068: goto B13068;
      13071: goto B13071;
      13119: goto B13119;
      13124: goto B13124;
      13129: goto B13129;
      13134: goto B13134;
      13137: goto B13137;
      13139: goto B13139;
      13149: goto B13149;
      13150: goto B13150;
      13180: goto B13180;
      13193: goto B13193;
      13200: goto B13200;
      13207: goto B13207;
      13209: goto B13209;
      13214: goto B13214;
      13226: goto B13226;
      13231: goto B13231;
      13239: goto B13239;
      13253: goto B13253;
      13261: goto B13261;
      13266: goto B13266;
      13272: goto B13272;
      13277: goto B13277;
      13278: goto B13278;
      13284: goto B13284;
      13300: goto B13300;
      13315: goto B13315;
      13318: goto B13318;
      13325: goto B13325;
      13328: goto B13328;
      13344: goto B13344;
      13347: goto B13347;
      13353: goto B13353;
      13359: goto B13359;
      13362: goto B13362;
      13373: goto B13373;
      13374: goto B13374;
      13377: goto B13377;
      13379: goto B13379;
      13385: goto B13385;
      13389: goto B13389;
      13395: goto B13395;
      13402: goto B13402;
      13403: goto B13403;
      13424: goto B13424;
      13430: goto B13430;
      13435: goto B13435;
      13436: goto B13436;
    else D.Trap('invalid continuation') end;
  B12743:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+15)] := v6;
    v7 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+16)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(Int64(v9)+18)];
    v11 := D.ExternalWord(D.Target(5),5);
    v12 := Ord(v10 = v11);
    if v12<>0 then begin D.ResultWord(1); begin D.Step(12787); goto B12787 end end else begin D.Step(12778); goto B12778 end;
  B12778:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(12787); goto B12787 end end else begin D.Step(12782); goto B12782 end;
  B12782:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(12787); goto B12787 end;
  B12787:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12790); goto B12790 end else begin D.Step(12789); goto B12789 end;
  B12789:
    D.ReturnFrame();
    Exit;
  B12790:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 87);
    if v2=0 then begin D.Step(12886); goto B12886 end else begin D.Step(12796); goto B12796 end;
  B12796:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+26);
    v3 := D.Pool()+487;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(12813); goto B12813 end end else begin D.Step(12806); goto B12806 end;
  B12806:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+26);
    v3 := D.Words[D.Global(30)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    D.ResultWord(v6);
    begin D.Step(12813); goto B12813 end;
  B12813:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12827); goto B12827 end else begin D.Step(12815); goto B12815 end;
  B12815:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+488;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 12826;
    D.Enter(20,D.Frame^);
    Exit;
  B12826:
    D.ReturnFrame();
    Exit;
  B12827:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(Int64(v3)+26);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(127);
    PC := 12838;
    D.Invoke(D.Target(5),14);
    Exit;
  B12838:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12849); goto B12849 end else begin D.Step(12844); goto B12844 end;
  B12844:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 12848;
    D.Enter(10,D.Frame^);
    Exit;
  B12848:
    D.ReturnFrame();
    Exit;
  B12849:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+493;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(Int64(v5)+26);
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 12867;
    D.Enter(20,D.Frame^);
    Exit;
  B12867:
    D.Release(1);
    v1 := D.Pool()+496;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(Int64(v3)+26);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 12883;
    D.Invoke(D.Target(2),5);
    Exit;
  B12883:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B12886:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 67);
    if v2=0 then begin D.Step(12906); goto B12906 end else begin D.Step(12892); goto B12892 end;
  B12892:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+14)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+500;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 12905;
    D.Enter(20,D.Frame^);
    Exit;
  B12905:
    D.ReturnFrame();
    Exit;
  B12906:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 76);
    if v2=0 then begin D.Step(12923); goto B12923 end else begin D.Step(12912); goto B12912 end;
  B12912:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+17)];
    v4 := LongInt(Int64(1) - (v3));
    D.Words[D.Check(Int64(v1)+17)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+14)] := 0;
    begin D.Step(12923); goto B12923 end;
  B12923:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 78);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(12935); goto B12935 end end else begin D.Step(12929); goto B12929 end;
  B12929:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.ExternalWord(D.Target(5),4);
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(12935); goto B12935 end;
  B12935:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13027); goto B13027 end else begin D.Step(12937); goto B12937 end;
  B12937:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+14)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 0;
    begin D.Step(12943); goto B12943 end;
  B12943:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.ExternalWord(D.Target(5),4);
    v4 := Ord(v2 = v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(12961); goto B12961 end end else begin D.Step(12951); goto B12951 end;
  B12951:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (12));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 12960;
    D.Invoke(D.Target(5),42);
    Exit;
  B12960:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(12961); goto B12961 end;
  B12961:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13001); goto B13001 end else begin D.Step(12963); goto B12963 end;
  B12963:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(12980); goto B12980 end end else begin D.Step(12967); goto B12967 end;
  B12967:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (12));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 12979;
    D.Invoke(D.Target(5),41);
    Exit;
  B12979:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(12980); goto B12980 end;
  B12980:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12998); goto B12998 end else begin D.Step(12982); goto B12982 end;
  B12982:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(Int64(v1)+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+502;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 12997;
    D.Enter(20,D.Frame^);
    Exit;
  B12997:
    D.ReturnFrame();
    Exit;
  B12998:
    D.Words[D.Check(D.Frame^+18)] := 1;
    begin D.Step(13001); goto B13001 end;
  B13001:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(127);
    PC := 13009;
    D.Invoke(D.Target(5),28);
    Exit;
  B13009:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+506;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(12943); goto B12943 end else begin D.Step(13017); goto B13017 end;
  B13017:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+509;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(12943); goto B12943 end else begin D.Step(13025); goto B13025 end;
  B13025:
    begin D.Step(13035); goto B13035 end;
  B13027:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(127);
    PC := 13035;
    D.Invoke(D.Target(5),28);
    Exit;
  B13035:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 78);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(13045); goto B13045 end end else begin D.Step(13041); goto B13041 end;
  B13041:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 76);
    D.ResultWord(v2);
    begin D.Step(13045); goto B13045 end;
  B13045:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13071); goto B13071 end else begin D.Step(13047); goto B13047 end;
  B13047:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+510;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 13068;
    D.Enter(20,D.Frame^);
    Exit;
  B13068:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B13071:
    v1 := D.ExternalWord(D.Target(17),6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+23)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+22)];
    v10 := LongInt(Int64(v7) * (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+20)];
    v13 := LongInt(Int64(v10) + (v12));
    D.Words[D.Check(D.Frame^+7)] := v13;
    v14 := D.ExternalWord(D.Target(17),7);
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v14) - (v16));
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+24)];
    v20 := LongInt(Int64(v17) - (v19));
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.Words[D.Check(Int64(v21)+22)];
    v23 := LongInt(Int64(v20) * (v22));
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := D.Words[D.Check(Int64(v24)+21)];
    v26 := LongInt(Int64(v23) + (v25));
    D.Words[D.Check(D.Frame^+8)] := v26;
    v27 := D.Words[D.Check(D.Frame^+6)];
    v28 := D.Words[D.Check(Int64(v27)+18)];
    v29 := D.Check(D.Frame^+9);
    v30 := D.Check(D.Frame^+10);
    D.ResultWord(v28);
    D.ResultWord(v29);
    D.ResultWord(v30);
    PC := 13119;
    D.Invoke(D.Target(5),8);
    Exit;
  B13119:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(13137); goto B13137 end end else begin D.Step(13124); goto B13124 end;
  B13124:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(13137); goto B13137 end end else begin D.Step(13129); goto B13129 end;
  B13129:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(13137); goto B13137 end end else begin D.Step(13134); goto B13134 end;
  B13134:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(13137); goto B13137 end;
  B13137:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13150); goto B13150 end else begin D.Step(13139); goto B13139 end;
  B13139:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+512;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 13149;
    D.Enter(20,D.Frame^);
    Exit;
  B13149:
    D.ReturnFrame();
    Exit;
  B13150:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+17)];
    if Cardinal(v11)>31 then D.Trap('set element');
    v12 := LongInt(Cardinal(1) shl v11);
    D.Words[D.Check(Int64(v9)+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v13)+5)] := 0;
    v14 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v14)+7)] := 0;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := Ord(v15 = 68);
    if v16=0 then begin D.Step(13347); goto B13347 end else begin D.Step(13180); goto B13180 end;
  B13180:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+14)] := 0;
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 13193;
    D.Invoke(D.Target(5),57);
    Exit;
  B13193:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 13200;
    D.Invoke(D.Target(5),51);
    Exit;
  B13200:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 13207;
    D.Invoke(D.Target(5),55);
    Exit;
  B13207:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13328); goto B13328 end else begin D.Step(13209); goto B13209 end;
  B13209:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 13214;
    D.Invoke(D.Target(5),58);
    Exit;
  B13214:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(13318); goto B13318 end else begin D.Step(13226); goto B13226 end;
  B13226:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(13318); goto B13318 end else begin D.Step(13231); goto B13231 end;
  B13231:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v4) shr (v2 and 31)));
    if v5=0 then begin D.Step(13318); goto B13318 end else begin D.Step(13239); goto B13239 end;
  B13239:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 13253;
    D.Invoke(D.Target(5),50);
    Exit;
  B13253:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) * (v1));
    v3 := D.Argument();
    v4 := Ord(v3 <= v2);
    if v4=0 then begin D.Step(13318); goto B13318 end else begin D.Step(13261); goto B13261 end;
  B13261:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 13266;
    D.Invoke(D.Target(5),62);
    Exit;
  B13266:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13278); goto B13278 end else begin D.Step(13272); goto B13272 end;
  B13272:
    v1 := D.Pool()+516;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 13277;
    D.Enter(10,D.Frame^);
    Exit;
  B13277:
    D.ReturnFrame();
    Exit;
  B13278:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 13284;
    D.Enter(30,D.Frame^);
    Exit;
  B13284:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+518;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 13300;
    D.Enter(20,D.Frame^);
    Exit;
  B13300:
    D.Release(1);
    v1 := D.Pool()+521;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 13315;
    D.Invoke(D.Target(2),5);
    Exit;
  B13315:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B13318:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 13325;
    D.Invoke(D.Target(5),56);
    Exit;
  B13325:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13209); goto B13209 end else begin D.Step(13328); goto B13328 end;
  B13328:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+526;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 13344;
    D.Enter(20,D.Frame^);
    Exit;
  B13344:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B13347:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 65);
    if v2=0 then begin D.Step(13374); goto B13374 end else begin D.Step(13353); goto B13353 end;
  B13353:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+14)] := 0;
    D.ResultWord(1);
    PC := 13359;
    D.Enter(92,D.Frame^);
    Exit;
  B13359:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13385); goto B13385 end else begin D.Step(13362); goto B13362 end;
  B13362:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+530;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 13373;
    D.Enter(20,D.Frame^);
    Exit;
  B13373:
    D.ReturnFrame();
    Exit;
  B13374:
    D.ResultWord(0);
    PC := 13377;
    D.Enter(92,D.Frame^);
    Exit;
  B13377:
    v1 := D.Argument();
    if v1=0 then begin D.Step(13385); goto B13385 end else begin D.Step(13379); goto B13379 end;
  B13379:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    begin D.Step(13385); goto B13385 end;
  B13385:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=0 then begin PC := 13497; Exit end else begin D.Step(13389); goto B13389 end;
  B13389:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(13403); goto B13403 end else begin D.Step(13395); goto B13395 end;
  B13395:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(13403); goto B13403 end else begin D.Step(13402); goto B13402 end;
  B13402:
    D.ReturnFrame();
    Exit;
  B13403:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+16)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v7)+4)] := 8;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+11)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Check(D.Frame^+17);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(1);
    D.ResultWord(v11);
    PC := 13424;
    D.Invoke(D.Target(5),65);
    Exit;
  B13424:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13436); goto B13436 end else begin D.Step(13430); goto B13430 end;
  B13430:
    v1 := D.Pool()+535;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 13435;
    D.Enter(10,D.Frame^);
    Exit;
  B13435:
    D.ReturnFrame();
    Exit;
  B13436:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin PC := 13461; Exit end else begin PC := 13440; Exit end;
  end;
  procedure Routine91_1;
  label B13440, B13450, B13460, B13461, B13467, B13495, B13497, B13534;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      13440: goto B13440;
      13450: goto B13450;
      13460: goto B13460;
      13461: goto B13461;
      13467: goto B13467;
      13495: goto B13495;
      13497: goto B13497;
      13534: goto B13534;
    else D.Trap('invalid continuation') end;
  B13440:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+537;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 13450;
    D.Enter(20,D.Frame^);
    Exit;
  B13450:
    v1 := D.Pool()+541;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 13460;
    D.Invoke(D.Target(2),5);
    Exit;
  B13460:
    D.ReturnFrame();
    Exit;
  B13461:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 13467;
    D.Enter(30,D.Frame^);
    Exit;
  B13467:
    v1 := D.Pool()+544;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+17)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+15)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+16)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v11);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 13495;
    D.Invoke(D.Target(2),5);
    Exit;
  B13495:
    D.Release(6);
    begin D.Step(13497); goto B13497 end;
  B13497:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+14)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+16)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Pool()+552;
    v8 := D.Reserve(4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(12);
    D.SaveValues();
    D.Store(v8);
    v9 := D.Take();
    v10 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+17)];
    D.Words[D.Check(Int64(v9)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v9)+3)] := v14;
    D.RestoreValues(v9);
    D.ResultWord(3);
    PC := 13534;
    D.Enter(20,D.Frame^);
    Exit;
  B13534:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B13537, B13574, B13579, B13598, B13602, B13605, B13608, B13631, B13635, B13659, B13688, B13692, B13694, B13700, B13708, B13713, B13714, B13719, B13727, B13728, B13733, B13740, B13741, B13744, B13747, B13751, B13756, B13758, B13760, B13769, B13779, B13782, B13783, B13785, B13787, B13788, B13790, B13792, B13793, B13795, B13797, B13798, B13800, B13802, B13803, B13808, B13810, B13811, B13817, B13824, B13834, B13837, B13838, B13840, B13842, B13843, B13846, B13848, B13849, B13851, B13853, B13854, B13859, B13861, B13862, B13864, B13866, B13867, B13869, B13871, B13872, B13875, B13877, B13879, B13883, B13892, B13895, B13896, B13902, B13905, B13907, B13908, B13911, B13913, B13914, B13917, B13919, B13920, B13923, B13925, B13926, B13932, B13934, B13935, B13938, B13940;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      13537: goto B13537;
      13574: goto B13574;
      13579: goto B13579;
      13598: goto B13598;
      13602: goto B13602;
      13605: goto B13605;
      13608: goto B13608;
      13631: goto B13631;
      13635: goto B13635;
      13659: goto B13659;
      13688: goto B13688;
      13692: goto B13692;
      13694: goto B13694;
      13700: goto B13700;
      13708: goto B13708;
      13713: goto B13713;
      13714: goto B13714;
      13719: goto B13719;
      13727: goto B13727;
      13728: goto B13728;
      13733: goto B13733;
      13740: goto B13740;
      13741: goto B13741;
      13744: goto B13744;
      13747: goto B13747;
      13751: goto B13751;
      13756: goto B13756;
      13758: goto B13758;
      13760: goto B13760;
      13769: goto B13769;
      13779: goto B13779;
      13782: goto B13782;
      13783: goto B13783;
      13785: goto B13785;
      13787: goto B13787;
      13788: goto B13788;
      13790: goto B13790;
      13792: goto B13792;
      13793: goto B13793;
      13795: goto B13795;
      13797: goto B13797;
      13798: goto B13798;
      13800: goto B13800;
      13802: goto B13802;
      13803: goto B13803;
      13808: goto B13808;
      13810: goto B13810;
      13811: goto B13811;
      13817: goto B13817;
      13824: goto B13824;
      13834: goto B13834;
      13837: goto B13837;
      13838: goto B13838;
      13840: goto B13840;
      13842: goto B13842;
      13843: goto B13843;
      13846: goto B13846;
      13848: goto B13848;
      13849: goto B13849;
      13851: goto B13851;
      13853: goto B13853;
      13854: goto B13854;
      13859: goto B13859;
      13861: goto B13861;
      13862: goto B13862;
      13864: goto B13864;
      13866: goto B13866;
      13867: goto B13867;
      13869: goto B13869;
      13871: goto B13871;
      13872: goto B13872;
      13875: goto B13875;
      13877: goto B13877;
      13879: goto B13879;
      13883: goto B13883;
      13892: goto B13892;
      13895: goto B13895;
      13896: goto B13896;
      13902: goto B13902;
      13905: goto B13905;
      13907: goto B13907;
      13908: goto B13908;
      13911: goto B13911;
      13913: goto B13913;
      13914: goto B13914;
      13917: goto B13917;
      13919: goto B13919;
      13920: goto B13920;
      13923: goto B13923;
      13925: goto B13925;
      13926: goto B13926;
      13932: goto B13932;
      13934: goto B13934;
      13935: goto B13935;
      13938: goto B13938;
      13940: goto B13940;
    else D.Trap('invalid continuation') end;
  B13537:
    D.Reserve(10);
    v1 := D.Pool()+570;
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Pool()+578;
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Pool()+595;
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Pool()+609;
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Pool()+693;
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Pool()+706;
    D.Words[D.Check(D.Frame^+8)] := v6;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v7 := D.ExternalWord(D.Target(1),3);
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(13692); goto B13692 end else begin D.Step(13574); goto B13574 end;
  B13574:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 13579;
    D.Enter(65,D.Frame^);
    Exit;
  B13579:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),2);
    v3 := D.ExternalWord(D.Target(1),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 13598;
    D.Enter(44,D.Frame^);
    Exit;
  B13598:
    v1 := D.Words[D.Global(48)];
    if v1=0 then begin D.Step(13635); goto B13635 end else begin D.Step(13602); goto B13602 end;
  B13602:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 13605;
    D.Enter(42,D.Frame^);
    Exit;
  B13605:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 13608;
    D.Enter(35,D.Frame^);
    Exit;
  B13608:
    v1 := D.Pool()+556;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(1),2);
    v4 := D.ExternalWord(D.Target(1),3);
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 13631;
    D.Invoke(D.Target(2),5);
    Exit;
  B13631:
    D.Release(1);
    begin D.Step(13694); goto B13694 end;
  B13635:
    v1 := D.Pool()+560;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(1),2);
    v4 := D.ExternalWord(D.Target(1),3);
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 13659;
    D.Invoke(D.Target(2),5);
    Exit;
  B13659:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+566;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.ExternalWord(D.Target(1),2);
    v6 := D.ExternalWord(D.Target(1),3);
    if (0<0) or (0>v6) then D.Trap('range');
    v7 := LongInt(Int64(0) + (0));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v9;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 13688;
    D.Enter(20,D.Frame^);
    Exit;
  B13688:
    D.Release(1);
    begin D.Step(13694); goto B13694 end;
  B13692:
    PC := 13694;
    D.Enter(73,D.Frame^);
    Exit;
  B13694:
    v1 := D.Words[D.Global(52)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(13708); goto B13708 end else begin D.Step(13700); goto B13700 end;
  B13700:
    D.Words[D.Global(51)] := 0;
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 13708;
    D.Enter(65,D.Frame^);
    Exit;
  B13708:
    v1 := D.Words[D.Global(58)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(13719); goto B13719 end else begin D.Step(13713); goto B13713 end;
  B13713:
    PC := 13714;
    D.Enter(4,D.Frame^);
    Exit;
  B13714:
    v1 := D.Words[D.Global(58)];
    D.ResultWord(v1);
    PC := 13719;
    D.Invoke(D.Target(13),3);
    Exit;
  B13719:
    v1 := D.Words[D.Global(58)];
    v2 := D.ExternalWord(D.Target(13),7);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(13733); goto B13733 end else begin D.Step(13727); goto B13727 end;
  B13727:
    PC := 13728;
    D.Enter(4,D.Frame^);
    Exit;
  B13728:
    v1 := D.Words[D.Global(58)];
    D.ResultWord(v1);
    PC := 13733;
    D.Invoke(D.Target(13),10);
    Exit;
  B13733:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := -(1);
    D.ResultWord(v1);
    PC := 13740;
    D.Invoke(D.Target(17),3);
    Exit;
  B13740:
    PC := 13741;
    D.Enter(5,D.Frame^);
    Exit;
  B13741:
    PC := 13744;
    D.Invoke(D.Target(12),5);
    Exit;
  B13744:
    PC := 13747;
    D.Invoke(D.Target(9),5);
    Exit;
  B13747:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(13758); goto B13758 end else begin D.Step(13751); goto B13751 end;
  B13751:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 13756;
    D.Invoke(D.Target(9),1);
    Exit;
  B13756:
    begin D.Step(13760); goto B13760 end;
  B13758:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(13760); goto B13760 end;
  B13760:
    v1 := D.ExternalWord(D.Target(17),6);
    v2 := D.ExternalWord(D.Target(17),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 13769;
    D.Invoke(D.Target(13),19);
    Exit;
  B13769:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=150));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(13810); goto B13810 end else begin D.Step(13779); goto B13779 end;
  B13779:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B13782:
    PC := 13783;
    D.Enter(4,D.Frame^);
    Exit;
  B13783:
    PC := 13785;
    D.Enter(89,D.Frame^);
    Exit;
  B13785:
    begin D.Step(13811); goto B13811 end;
  B13787:
    PC := 13788;
    D.Enter(4,D.Frame^);
    Exit;
  B13788:
    PC := 13790;
    D.Enter(90,D.Frame^);
    Exit;
  B13790:
    begin D.Step(13811); goto B13811 end;
  B13792:
    PC := 13793;
    D.Enter(4,D.Frame^);
    Exit;
  B13793:
    PC := 13795;
    D.Enter(77,D.Frame^);
    Exit;
  B13795:
    begin D.Step(13811); goto B13811 end;
  B13797:
    PC := 13798;
    D.Enter(4,D.Frame^);
    Exit;
  B13798:
    PC := 13800;
    D.Enter(68,D.Frame^);
    Exit;
  B13800:
    begin D.Step(13811); goto B13811 end;
  B13802:
    PC := 13803;
    D.Enter(4,D.Frame^);
    Exit;
  B13803:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 13808;
    D.Enter(65,D.Frame^);
    Exit;
  B13808:
    begin D.Step(13811); goto B13811 end;
  B13810:
    v1 := D.Argument();
    begin D.Step(13811); goto B13811 end;
  B13811:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(58)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(13872); goto B13872 end else begin D.Step(13817); goto B13817 end;
  B13817:
    v1 := D.ExternalWord(D.Target(12),6);
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(13872); goto B13872 end else begin D.Step(13824); goto B13824 end;
  B13824:
    v1 := D.ExternalWord(D.Target(12),6);
    v2 := LongInt(Int64(v1) - (10));
    v3 := Ord((v2>=0) and (v2<=12));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(13871); goto B13871 end else begin D.Step(13834); goto B13834 end;
  B13834:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B13837:
    PC := 13838;
    D.Enter(4,D.Frame^);
    Exit;
  B13838:
    PC := 13840;
    D.Enter(77,D.Frame^);
    Exit;
  B13840:
    begin D.Step(13872); goto B13872 end;
  B13842:
    PC := 13843;
    D.Enter(4,D.Frame^);
    Exit;
  B13843:
    PC := 13846;
    D.Invoke(D.Target(16),64);
    Exit;
  B13846:
    begin D.Step(13872); goto B13872 end;
  B13848:
    PC := 13849;
    D.Enter(4,D.Frame^);
    Exit;
  B13849:
    PC := 13851;
    D.Enter(68,D.Frame^);
    Exit;
  B13851:
    begin D.Step(13872); goto B13872 end;
  B13853:
    PC := 13854;
    D.Enter(4,D.Frame^);
    Exit;
  B13854:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 13859;
    D.Enter(65,D.Frame^);
    Exit;
  B13859:
    begin D.Step(13872); goto B13872 end;
  B13861:
    PC := 13862;
    D.Enter(4,D.Frame^);
    Exit;
  B13862:
    PC := 13864;
    D.Enter(89,D.Frame^);
    Exit;
  B13864:
    begin D.Step(13872); goto B13872 end;
  B13866:
    PC := 13867;
    D.Enter(4,D.Frame^);
    Exit;
  B13867:
    PC := 13869;
    D.Enter(78,D.Frame^);
    Exit;
  B13869:
    begin D.Step(13872); goto B13872 end;
  B13871:
    v1 := D.Argument();
    begin D.Step(13872); goto B13872 end;
  B13872:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin PC := 14009; Exit end else begin D.Step(13875); goto B13875 end;
  B13875:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 13877;
    D.Enter(3,D.Frame^);
    Exit;
  B13877:
    v1 := D.Argument();
    if v1=0 then begin PC := 14009; Exit end else begin D.Step(13879); goto B13879 end;
  B13879:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 13883;
    D.Invoke(D.Target(3),3);
    Exit;
  B13883:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (65));
    v3 := Ord((v2>=0) and (v2<=83));
    D.ResultWord(v2);
    if v3=0 then begin PC := 14008; Exit end else begin D.Step(13892); goto B13892 end;
  B13892:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B13895:
    PC := 13896;
    D.Enter(4,D.Frame^);
    Exit;
  B13896:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 13902;
    D.Invoke(D.Target(3),3);
    Exit;
  B13902:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 13905;
    D.Enter(91,D.Frame^);
    Exit;
  B13905:
    begin PC := 14009; Exit end;
  B13907:
    PC := 13908;
    D.Enter(4,D.Frame^);
    Exit;
  B13908:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 13911;
    D.Enter(37,D.Frame^);
    Exit;
  B13911:
    begin PC := 14009; Exit end;
  B13913:
    PC := 13914;
    D.Enter(4,D.Frame^);
    Exit;
  B13914:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 13917;
    D.Enter(38,D.Frame^);
    Exit;
  B13917:
    begin PC := 14009; Exit end;
  B13919:
    PC := 13920;
    D.Enter(4,D.Frame^);
    Exit;
  B13920:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 13923;
    D.Enter(35,D.Frame^);
    Exit;
  B13923:
    begin PC := 14009; Exit end;
  B13925:
    PC := 13926;
    D.Enter(4,D.Frame^);
    Exit;
  B13926:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 13932;
    D.Enter(30,D.Frame^);
    Exit;
  B13932:
    begin PC := 14009; Exit end;
  B13934:
    PC := 13935;
    D.Enter(4,D.Frame^);
    Exit;
  B13935:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 13938;
    D.Enter(88,D.Frame^);
    Exit;
  B13938:
    begin PC := 14009; Exit end;
  B13940:
    PC := 13941;
    D.Enter(4,D.Frame^);
    Exit;
  end;
  procedure Routine93_1;
  label B13941, B13944, B13946, B13947, B13950, B13952, B13953, B13956, B13958, B13959, B13968, B13970, B13971, B13981, B13983, B13984, B13993, B13995, B13996, B14006, B14008, B14009, B14012, B14018, B14022, B14030, B14033, B14034, B14040, B14042, B14043, B14047, B14049, B14050, B14054, B14056, B14057, B14059, B14061, B14068, B14072, B14079, B14090, B14093, B14094, B14097, B14099, B14100, B14103, B14105, B14106, B14109, B14111, B14112, B14121, B14123, B14124, B14134, B14136, B14137, B14146, B14148, B14149, B14159, B14161, B14162, B14164, B14166, B14167, B14170, B14172, B14173, B14176, B14178, B14179, B14182, B14184, B14185, B14188, B14190, B14198, B14202, B14209, B14217, B14220, B14221, B14227, B14229, B14230, B14234, B14236, B14237, B14241, B14243, B14244, B14248;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      13941: goto B13941;
      13944: goto B13944;
      13946: goto B13946;
      13947: goto B13947;
      13950: goto B13950;
      13952: goto B13952;
      13953: goto B13953;
      13956: goto B13956;
      13958: goto B13958;
      13959: goto B13959;
      13968: goto B13968;
      13970: goto B13970;
      13971: goto B13971;
      13981: goto B13981;
      13983: goto B13983;
      13984: goto B13984;
      13993: goto B13993;
      13995: goto B13995;
      13996: goto B13996;
      14006: goto B14006;
      14008: goto B14008;
      14009: goto B14009;
      14012: goto B14012;
      14018: goto B14018;
      14022: goto B14022;
      14030: goto B14030;
      14033: goto B14033;
      14034: goto B14034;
      14040: goto B14040;
      14042: goto B14042;
      14043: goto B14043;
      14047: goto B14047;
      14049: goto B14049;
      14050: goto B14050;
      14054: goto B14054;
      14056: goto B14056;
      14057: goto B14057;
      14059: goto B14059;
      14061: goto B14061;
      14068: goto B14068;
      14072: goto B14072;
      14079: goto B14079;
      14090: goto B14090;
      14093: goto B14093;
      14094: goto B14094;
      14097: goto B14097;
      14099: goto B14099;
      14100: goto B14100;
      14103: goto B14103;
      14105: goto B14105;
      14106: goto B14106;
      14109: goto B14109;
      14111: goto B14111;
      14112: goto B14112;
      14121: goto B14121;
      14123: goto B14123;
      14124: goto B14124;
      14134: goto B14134;
      14136: goto B14136;
      14137: goto B14137;
      14146: goto B14146;
      14148: goto B14148;
      14149: goto B14149;
      14159: goto B14159;
      14161: goto B14161;
      14162: goto B14162;
      14164: goto B14164;
      14166: goto B14166;
      14167: goto B14167;
      14170: goto B14170;
      14172: goto B14172;
      14173: goto B14173;
      14176: goto B14176;
      14178: goto B14178;
      14179: goto B14179;
      14182: goto B14182;
      14184: goto B14184;
      14185: goto B14185;
      14188: goto B14188;
      14190: goto B14190;
      14198: goto B14198;
      14202: goto B14202;
      14209: goto B14209;
      14217: goto B14217;
      14220: goto B14220;
      14221: goto B14221;
      14227: goto B14227;
      14229: goto B14229;
      14230: goto B14230;
      14234: goto B14234;
      14236: goto B14236;
      14237: goto B14237;
      14241: goto B14241;
      14243: goto B14243;
      14244: goto B14244;
      14248: goto B14248;
    else D.Trap('invalid continuation') end;
  B13941:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 13944;
    D.Enter(84,D.Frame^);
    Exit;
  B13944:
    begin D.Step(14009); goto B14009 end;
  B13946:
    PC := 13947;
    D.Enter(4,D.Frame^);
    Exit;
  B13947:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 13950;
    D.Enter(87,D.Frame^);
    Exit;
  B13950:
    begin D.Step(14009); goto B14009 end;
  B13952:
    PC := 13953;
    D.Enter(4,D.Frame^);
    Exit;
  B13953:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 13956;
    D.Enter(83,D.Frame^);
    Exit;
  B13956:
    begin D.Step(14009); goto B14009 end;
  B13958:
    PC := 13959;
    D.Enter(4,D.Frame^);
    Exit;
  B13959:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := SarLongInt(v2,3 and 31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 13968;
    D.Enter(32,D.Frame^);
    Exit;
  B13968:
    begin D.Step(14009); goto B14009 end;
  B13970:
    PC := 13971;
    D.Enter(4,D.Frame^);
    Exit;
  B13971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := SarLongInt(v2,3 and 31);
    v4 := -(v3);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 13981;
    D.Enter(32,D.Frame^);
    Exit;
  B13981:
    begin D.Step(14009); goto B14009 end;
  B13983:
    PC := 13984;
    D.Enter(4,D.Frame^);
    Exit;
  B13984:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := SarLongInt(v3,3 and 31);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 13993;
    D.Enter(32,D.Frame^);
    Exit;
  B13993:
    begin D.Step(14009); goto B14009 end;
  B13995:
    PC := 13996;
    D.Enter(4,D.Frame^);
    Exit;
  B13996:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := SarLongInt(v3,3 and 31);
    v5 := -(v4);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 14006;
    D.Enter(32,D.Frame^);
    Exit;
  B14006:
    begin D.Step(14009); goto B14009 end;
  B14008:
    v1 := D.Argument();
    begin D.Step(14009); goto B14009 end;
  B14009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(14057); goto B14057 end else begin D.Step(14012); goto B14012 end;
  B14012:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(57)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(14057); goto B14057 end else begin D.Step(14018); goto B14018 end;
  B14018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 14022;
    D.Invoke(D.Target(3),3);
    Exit;
  B14022:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (70));
    v3 := Ord((v2>=0) and (v2<=13));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(14056); goto B14056 end else begin D.Step(14030); goto B14030 end;
  B14030:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B14033:
    PC := 14034;
    D.Enter(4,D.Frame^);
    Exit;
  B14034:
    v1 := D.Words[D.Global(57)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 14040;
    D.Enter(45,D.Frame^);
    Exit;
  B14040:
    begin D.Step(14057); goto B14057 end;
  B14042:
    PC := 14043;
    D.Enter(4,D.Frame^);
    Exit;
  B14043:
    v1 := D.Words[D.Global(57)];
    D.ResultWord(v1);
    PC := 14047;
    D.Enter(55,D.Frame^);
    Exit;
  B14047:
    begin D.Step(14057); goto B14057 end;
  B14049:
    PC := 14050;
    D.Enter(4,D.Frame^);
    Exit;
  B14050:
    v1 := D.Words[D.Global(57)];
    D.ResultWord(v1);
    PC := 14054;
    D.Enter(40,D.Frame^);
    Exit;
  B14054:
    begin D.Step(14057); goto B14057 end;
  B14056:
    v1 := D.Argument();
    begin D.Step(14057); goto B14057 end;
  B14057:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 14059;
    D.Enter(3,D.Frame^);
    Exit;
  B14059:
    v1 := D.Argument();
    if v1=0 then begin D.Step(14185); goto B14185 end else begin D.Step(14061); goto B14061 end;
  B14061:
    v1 := D.ExternalWord(D.Target(12),5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(14185); goto B14185 end else begin D.Step(14068); goto B14068 end;
  B14068:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14185); goto B14185 end else begin D.Step(14072); goto B14072 end;
  B14072:
    v1 := D.ExternalWord(D.Target(12),6);
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(14185); goto B14185 end else begin D.Step(14079); goto B14079 end;
  B14079:
    v1 := D.ExternalWord(D.Target(12),6);
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=16));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(14184); goto B14184 end else begin D.Step(14090); goto B14090 end;
  B14090:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B14093:
    PC := 14094;
    D.Enter(4,D.Frame^);
    Exit;
  B14094:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 14097;
    D.Enter(37,D.Frame^);
    Exit;
  B14097:
    begin D.Step(14185); goto B14185 end;
  B14099:
    PC := 14100;
    D.Enter(4,D.Frame^);
    Exit;
  B14100:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 14103;
    D.Enter(38,D.Frame^);
    Exit;
  B14103:
    begin D.Step(14185); goto B14185 end;
  B14105:
    PC := 14106;
    D.Enter(4,D.Frame^);
    Exit;
  B14106:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 14109;
    D.Enter(35,D.Frame^);
    Exit;
  B14109:
    begin D.Step(14185); goto B14185 end;
  B14111:
    PC := 14112;
    D.Enter(4,D.Frame^);
    Exit;
  B14112:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := SarLongInt(v2,3 and 31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 14121;
    D.Enter(32,D.Frame^);
    Exit;
  B14121:
    begin D.Step(14185); goto B14185 end;
  B14123:
    PC := 14124;
    D.Enter(4,D.Frame^);
    Exit;
  B14124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := SarLongInt(v2,3 and 31);
    v4 := -(v3);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 14134;
    D.Enter(32,D.Frame^);
    Exit;
  B14134:
    begin D.Step(14185); goto B14185 end;
  B14136:
    PC := 14137;
    D.Enter(4,D.Frame^);
    Exit;
  B14137:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := SarLongInt(v3,3 and 31);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 14146;
    D.Enter(32,D.Frame^);
    Exit;
  B14146:
    begin D.Step(14185); goto B14185 end;
  B14148:
    PC := 14149;
    D.Enter(4,D.Frame^);
    Exit;
  B14149:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := SarLongInt(v3,3 and 31);
    v5 := -(v4);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 14159;
    D.Enter(32,D.Frame^);
    Exit;
  B14159:
    begin D.Step(14185); goto B14185 end;
  B14161:
    PC := 14162;
    D.Enter(4,D.Frame^);
    Exit;
  B14162:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 14164;
    D.Enter(7,D.Frame^);
    Exit;
  B14164:
    begin D.Step(14185); goto B14185 end;
  B14166:
    PC := 14167;
    D.Enter(4,D.Frame^);
    Exit;
  B14167:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 14170;
    D.Enter(84,D.Frame^);
    Exit;
  B14170:
    begin D.Step(14185); goto B14185 end;
  B14172:
    PC := 14173;
    D.Enter(4,D.Frame^);
    Exit;
  B14173:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 14176;
    D.Enter(88,D.Frame^);
    Exit;
  B14176:
    begin D.Step(14185); goto B14185 end;
  B14178:
    PC := 14179;
    D.Enter(4,D.Frame^);
    Exit;
  B14179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 14182;
    D.Enter(83,D.Frame^);
    Exit;
  B14182:
    begin D.Step(14185); goto B14185 end;
  B14184:
    v1 := D.Argument();
    begin D.Step(14185); goto B14185 end;
  B14185:
    v1 := D.Words[D.Global(57)];
    D.ResultWord(v1);
    PC := 14188;
    D.Enter(3,D.Frame^);
    Exit;
  B14188:
    v1 := D.Argument();
    if v1=0 then begin PC := 14251; Exit end else begin D.Step(14190); goto B14190 end;
  B14190:
    v1 := D.ExternalWord(D.Target(12),5);
    v2 := D.Words[D.Global(57)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin PC := 14251; Exit end else begin D.Step(14198); goto B14198 end;
  B14198:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin PC := 14251; Exit end else begin D.Step(14202); goto B14202 end;
  B14202:
    v1 := D.ExternalWord(D.Target(12),6);
    v2 := Ord(v1 >= 0);
    if v2=0 then begin PC := 14251; Exit end else begin D.Step(14209); goto B14209 end;
  B14209:
    v1 := D.ExternalWord(D.Target(12),6);
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin PC := 14250; Exit end else begin D.Step(14217); goto B14217 end;
  B14217:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B14220:
    PC := 14221;
    D.Enter(4,D.Frame^);
    Exit;
  B14221:
    v1 := D.Words[D.Global(57)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 14227;
    D.Enter(45,D.Frame^);
    Exit;
  B14227:
    begin PC := 14251; Exit end;
  B14229:
    PC := 14230;
    D.Enter(4,D.Frame^);
    Exit;
  B14230:
    v1 := D.Words[D.Global(57)];
    D.ResultWord(v1);
    PC := 14234;
    D.Enter(55,D.Frame^);
    Exit;
  B14234:
    begin PC := 14251; Exit end;
  B14236:
    PC := 14237;
    D.Enter(4,D.Frame^);
    Exit;
  B14237:
    v1 := D.Words[D.Global(57)];
    D.ResultWord(v1);
    PC := 14241;
    D.Enter(40,D.Frame^);
    Exit;
  B14241:
    begin PC := 14251; Exit end;
  B14243:
    PC := 14244;
    D.Enter(4,D.Frame^);
    Exit;
  B14244:
    v1 := D.Words[D.Global(57)];
    D.ResultWord(v1);
    PC := 14248;
    D.Enter(79,D.Frame^);
    Exit;
  B14248:
    begin PC := 14251; Exit end;
  end;
  procedure Routine93_2;
  label B14250, B14251, B14252, B14255, B14259, B14261, B14266, B14271, B14273, B14278, B14283, B14285, B14290, B14295, B14297, B14304, B14308, B14309, B14310;
  var v1, v2: LongInt;
  begin
    case PC of
      14250: goto B14250;
      14251: goto B14251;
      14252: goto B14252;
      14255: goto B14255;
      14259: goto B14259;
      14261: goto B14261;
      14266: goto B14266;
      14271: goto B14271;
      14273: goto B14273;
      14278: goto B14278;
      14283: goto B14283;
      14285: goto B14285;
      14290: goto B14290;
      14295: goto B14295;
      14297: goto B14297;
      14304: goto B14304;
      14308: goto B14308;
      14309: goto B14309;
      14310: goto B14310;
    else D.Trap('invalid continuation') end;
  B14250:
    v1 := D.Argument();
    begin D.Step(14251); goto B14251 end;
  B14251:
    PC := 14252;
    D.Enter(13,D.Frame^);
    Exit;
  B14252:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(14261); goto B14261 end else begin D.Step(14255); goto B14255 end;
  B14255:
    v1 := D.Words[D.Global(57)];
    D.ResultWord(v1);
    PC := 14259;
    D.Enter(67,D.Frame^);
    Exit;
  B14259:
    begin D.Step(14308); goto B14308 end;
  B14261:
    v1 := D.ExternalWord(D.Target(12),7);
    if v1=0 then begin D.Step(14273); goto B14273 end else begin D.Step(14266); goto B14266 end;
  B14266:
    v1 := D.ExternalWord(D.Target(12),5);
    D.ResultWord(v1);
    PC := 14271;
    D.Enter(87,D.Frame^);
    Exit;
  B14271:
    begin D.Step(14308); goto B14308 end;
  B14273:
    v1 := D.ExternalWord(D.Target(12),11);
    if v1=0 then begin D.Step(14285); goto B14285 end else begin D.Step(14278); goto B14278 end;
  B14278:
    v1 := D.ExternalWord(D.Target(12),5);
    D.ResultWord(v1);
    PC := 14283;
    D.Enter(85,D.Frame^);
    Exit;
  B14283:
    begin D.Step(14308); goto B14308 end;
  B14285:
    v1 := D.ExternalWord(D.Target(12),8);
    if v1=0 then begin D.Step(14297); goto B14297 end else begin D.Step(14290); goto B14290 end;
  B14290:
    v1 := D.ExternalWord(D.Target(12),5);
    D.ResultWord(v1);
    PC := 14295;
    D.Enter(86,D.Frame^);
    Exit;
  B14295:
    begin D.Step(14308); goto B14308 end;
  B14297:
    v1 := D.ExternalWord(D.Target(12),5);
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(14308); goto B14308 end else begin D.Step(14304); goto B14304 end;
  B14304:
    v1 := D.ExternalWord(D.Target(12),5);
    D.ResultWord(v1);
    PC := 14308;
    D.Enter(6,D.Frame^);
    Exit;
  B14308:
    PC := 14309;
    D.Enter(5,D.Frame^);
    Exit;
  B14309:
    PC := 14310;
    D.Enter(14,D.Frame^);
    Exit;
  B14310:
    begin PC := 13708; Exit end;
  end;
  procedure Routine94;
  label B14313, B14325, B14356, B14375;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      14313: goto B14313;
      14325: goto B14325;
      14356: goto B14356;
      14375: goto B14375;
    else D.Trap('invalid continuation') end;
  B14313:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 14325;
    D.Invoke(D.Target(13),52);
    Exit;
  B14325:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+6)] := v3;
    v5 := D.Reserve(2);
    v6 := D.Words[D.Global(58)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.ExternalWord(D.Target(12),4);
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := -(v11);
    v13 := LongInt(Int64(v12) - (2));
    v14 := LongInt(Int64(v13) - (1));
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    D.ResultWord(0);
    D.ResultWord(v9);
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(v18);
    PC := 14356;
    D.Invoke(D.Target(12),6);
    Exit;
  B14356:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(58)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 14375;
    D.Invoke(D.Target(12),10);
    Exit;
  B14375:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) + (2));
    Inc(D.Words[D.Check(v2)],v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B14386, B14409, B14428;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      14386: goto B14386;
      14409: goto B14409;
      14428: goto B14428;
    else D.Trap('invalid continuation') end;
  B14386:
    D.SaveValues();
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(58)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := LongInt(Int64(v9) - (2));
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 14409;
    D.Invoke(D.Target(12),6);
    Exit;
  B14409:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(58)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 14428;
    D.Invoke(D.Target(12),10);
    Exit;
  B14428:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Global(59)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (4));
    Inc(D.Words[D.Check(v2)],v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B14440, B14459, B14465, B14470, B14471, B14476, B14482, B14491, B14496, B14522, B14531, B14546, B14562, B14572, B14584, B14592, B14600, B14608, B14613, B14622, B14627, B14632;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      14440: goto B14440;
      14459: goto B14459;
      14465: goto B14465;
      14470: goto B14470;
      14471: goto B14471;
      14476: goto B14476;
      14482: goto B14482;
      14491: goto B14491;
      14496: goto B14496;
      14522: goto B14522;
      14531: goto B14531;
      14546: goto B14546;
      14562: goto B14562;
      14572: goto B14572;
      14584: goto B14584;
      14592: goto B14592;
      14600: goto B14600;
      14608: goto B14608;
      14613: goto B14613;
      14622: goto B14622;
      14627: goto B14627;
      14632: goto B14632;
    else D.Trap('invalid continuation') end;
  B14440:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Global(58)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.ExternalWord(D.Target(12),4);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (2));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Global(58);
    D.ResultWord(v5);
    PC := 14459;
    D.Invoke(D.Target(12),1);
    Exit;
  B14459:
    v1 := D.ExternalWord(D.Target(12),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14471); goto B14471 end else begin D.Step(14465); goto B14465 end;
  B14465:
    v1 := D.ExternalWord(D.Target(12),3);
    D.ResultWord(v1);
    PC := 14470;
    D.Enter(17,D.Frame^);
    Exit;
  B14470:
    D.ReturnFrame();
    Exit;
  B14471:
    v1 := D.Words[D.Global(58)];
    D.ResultWord(v1);
    PC := 14476;
    D.Invoke(D.Target(12),4);
    Exit;
  B14476:
    v1 := D.Words[D.Global(58)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 14482;
    D.Invoke(D.Target(13),22);
    Exit;
  B14482:
    v1 := D.Words[D.Global(58)];
    v2 := D.ExternalWord(D.Target(13),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 14491;
    D.Invoke(D.Target(13),7);
    Exit;
  B14491:
    v1 := D.Words[D.Global(58)];
    D.ResultWord(v1);
    PC := 14496;
    D.Invoke(D.Target(13),10);
    Exit;
  B14496:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) * (3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Global(58)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.Words[D.Global(59)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (4));
    v12 := LongInt(Cardinal(v11) shl (2 and 31));
    v13 := LongInt(Int64(v8) + (v12));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v13);
    PC := 14522;
    D.Invoke(D.Target(13),6);
    Exit;
  B14522:
    v1 := D.Words[D.Global(58)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 14531;
    D.Invoke(D.Target(13),8);
    Exit;
  B14531:
    v1 := D.Words[D.Global(58)];
    v2 := D.ExternalWord(D.Target(13),4);
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) - (2));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 14546;
    D.Invoke(D.Target(13),5);
    Exit;
  B14546:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(1) + (v1));
    v3 := LongInt(Int64(v2) + (2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.ExternalWord(D.Target(12),4);
    v5 := D.Pool()+857;
    D.ResultWord(15);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 14562;
    D.Enter(94,D.Frame^);
    Exit;
  B14562:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Pool()+858;
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 14572;
    D.Enter(94,D.Frame^);
    Exit;
  B14572:
    D.Words[D.Check(D.Frame^+4)] := 1;
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Global(59)];
    v2 := D.Words[D.Global(10)];
    D.ResultWord(22);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 14584;
    D.Enter(95,D.Frame^);
    Exit;
  B14584:
    v1 := D.Words[D.Global(59)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(21);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 14592;
    D.Enter(95,D.Frame^);
    Exit;
  B14592:
    v1 := D.Words[D.Global(59)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 14600;
    D.Enter(95,D.Frame^);
    Exit;
  B14600:
    v1 := D.Words[D.Global(59)];
    v2 := D.Words[D.Global(9)];
    D.ResultWord(19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 14608;
    D.Enter(95,D.Frame^);
    Exit;
  B14608:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(14627); goto B14627 end else begin D.Step(14613); goto B14613 end;
  B14613:
    v1 := D.Words[D.Global(58)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 14622;
    D.Invoke(D.Target(13),5);
    Exit;
  B14622:
    v1 := D.Words[D.Global(58)];
    D.ResultWord(v1);
    PC := 14627;
    D.Invoke(D.Target(13),3);
    Exit;
  B14627:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 14632;
    D.Invoke(D.Target(12),2);
    Exit;
  B14632:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B14633, B14647, B14669;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      14633: goto B14633;
      14647: goto B14647;
      14669: goto B14669;
    else D.Trap('invalid continuation') end;
  B14633:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(14669); goto B14669 end else begin D.Step(14647); goto B14647 end;
  B14647:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) + (2));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(14647); goto B14647 end else begin D.Step(14669); goto B14669 end;
  B14669:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B14676;
  begin
    case PC of
      14676: goto B14676;
    else D.Trap('invalid continuation') end;
  B14676:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B14677, B14708, B14741, B14774, B14807, B14838;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      14677: goto B14677;
      14708: goto B14708;
      14741: goto B14741;
      14774: goto B14774;
      14807: goto B14807;
      14838: goto B14838;
    else D.Trap('invalid continuation') end;
  B14677:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.Words[D.Check(Int64(v1)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Check(Int64(v9)+44);
    D.Words[D.Check(Int64(v1)+3)] := v10;
    v11 := D.Words[D.Global(59)];
    v12 := D.Words[D.Global(63)];
    v13 := -(1);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v13);
    PC := 14708;
    D.Invoke(D.Target(13),47);
    Exit;
  B14708:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.Words[D.Check(Int64(v1)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Check(Int64(v9)+33);
    D.Words[D.Check(Int64(v1)+3)] := v10;
    v11 := D.Words[D.Global(59)];
    v12 := D.Words[D.Global(64)];
    v13 := -(1);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v13);
    PC := 14741;
    D.Invoke(D.Target(13),47);
    Exit;
  B14741:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.Words[D.Check(Int64(v1)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Check(Int64(v9)+22);
    D.Words[D.Check(Int64(v1)+3)] := v10;
    v11 := D.Words[D.Global(59)];
    v12 := D.Words[D.Global(65)];
    v13 := -(1);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v13);
    PC := 14774;
    D.Invoke(D.Target(13),47);
    Exit;
  B14774:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.Words[D.Check(Int64(v1)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := LongInt(Int64(v9) + (11));
    D.Words[D.Check(Int64(v1)+3)] := v10;
    v11 := D.Words[D.Global(59)];
    v12 := D.Words[D.Global(66)];
    v13 := -(1);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v13);
    PC := 14807;
    D.Invoke(D.Target(13),47);
    Exit;
  B14807:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.Words[D.Check(Int64(v1)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.Words[D.Global(59)];
    v11 := D.Words[D.Global(67)];
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 14838;
    D.Invoke(D.Target(13),47);
    Exit;
  B14838:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine98;
  label B14841, B14926;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      14841: goto B14841;
      14926: goto B14926;
    else D.Trap('invalid continuation') end;
  B14841:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(Int64(v4)+25);
    D.ForwardWords(v3,v5,10);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v7) + (4));
    D.ForwardWords(v6,v8,4);
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v9)+0)] := 0;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+6)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.ExternalWord(D.Target(12),15);
    D.Words[D.Check(Int64(v14)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v16)+5)] := v17;
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v18)+7)] := v19;
    v20 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v20;
    v21 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v21);
    v22 := D.Words[D.Check(D.Frame^+10)];
    v23 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(32);
    D.SaveValues();
    v24 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v24)+0)] := -286331154;
    D.Words[D.Check(Int64(v24)+1)] := 1431655765;
    D.Words[D.Check(Int64(v24)+2)] := -1145324613;
    D.Words[D.Check(Int64(v24)+3)] := 1431655765;
    D.RestoreValues(v24);
    D.ResultWord(3);
    PC := 14926;
    D.Invoke(D.Target(13),29);
    Exit;
  B14926:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B14929, B14944, B14967, B15044, B15053, B15059, B15061, B15070, B15072;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      14929: goto B14929;
      14944: goto B14944;
      14967: goto B14967;
      15044: goto B15044;
      15053: goto B15053;
      15059: goto B15059;
      15061: goto B15061;
      15070: goto B15070;
      15072: goto B15072;
    else D.Trap('invalid continuation') end;
  B14929:
    D.Words[D.Global(52)] := 2147483520;
    D.Words[D.Global(57)] := 2147483520;
    D.Words[D.Global(58)] := 2147483520;
    D.Words[D.Global(59)] := 2147483520;
    PC := 14944;
    D.Invoke(D.Target(11),1);
    Exit;
  B14944:
    v1 := D.Argument();
    D.Words[D.Global(62)] := v1;
    D.Words[D.Global(51)] := 0;
    D.Words[D.Global(50)] := 1246712400;
    v2 := D.ExternalWord(D.Target(16),18);
    D.Words[D.Global(59)] := v2;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(60)] := 9;
    PC := 14967;
    D.Enter(1,D.Frame^);
    Exit;
  B14967:
    D.Words[D.Global(52)] := 2147483520;
    D.Words[D.Global(57)] := 2147483520;
    v1 := D.ExternalWord(D.Target(13),4);
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Global(53)] := v2;
    v3 := D.ExternalWord(D.Target(13),5);
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Global(54)] := v4;
    v5 := D.Words[D.Global(59)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) + (4));
    v8 := LongInt(Cardinal(v7) shl (2 and 31));
    v9 := D.ExternalWord(D.Target(12),4);
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (4));
    v12 := LongInt(Int64(v11) * (3));
    v13 := LongInt(Int64(v8) + (v12));
    v14 := LongInt(Int64(v13) + (v13));
    D.Words[D.Global(55)] := v14;
    v15 := D.Words[D.Global(59)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v16) + (4));
    v18 := LongInt(Int64(v17) + (v17));
    v19 := D.ExternalWord(D.Target(12),4);
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := LongInt(Int64(v20) + (4));
    v22 := LongInt(Int64(v21) * (10));
    v23 := LongInt(Int64(v18) + (v22));
    D.Words[D.Global(56)] := v23;
    D.Words[D.Global(58)] := 2147483520;
    v24 := D.Words[D.Global(63)];
    v25 := D.Pool()+860;
    v26 := D.Words[D.Check(Int64(v25)+0)];
    D.Words[D.Check(Int64(v24)+0)] := v26;
    v27 := D.ExternalWord(D.Target(13),9);
    v28 := D.Token(0,98);
    D.ResultWord(v27);
    D.ResultWord(v28);
    PC := 15044;
    D.Invoke(D.Target(13),24);
    Exit;
  B15044:
    v1 := D.ExternalWord(D.Target(13),9);
    v2 := D.Token(0,98);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 15053;
    D.Invoke(D.Target(13),23);
    Exit;
  B15053:
    v1 := D.ExternalWord(D.Target(13),9);
    D.ResultWord(v1);
    PC := 15059;
    D.Invoke(D.Target(13),16);
    Exit;
  B15059:
    PC := 15061;
    D.Enter(72,D.Frame^);
    Exit;
  B15061:
    D.Words[D.Global(61)] := 1;
    D.ResultWord(60000);
    PC := 15070;
    D.Invoke(D.Target(16),3);
    Exit;
  B15070:
    PC := 15072;
    D.Enter(93,D.Frame^);
    Exit;
  B15072:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    400..432: Routine2;
    433..1298: Routine1;
    1301..1319: Routine3;
    1328..1332: Routine4;
    1333..1337: Routine5;
    1338..1399: Routine7;
    1400..1432: Routine8;
    1433..1478: Routine9;
    1657..1697: Routine10;
    1700..1741: Routine11;
    1747..1857: Routine12;
    1858..1901: Routine13;
    1902..1913: Routine14;
    1914..2368: Routine15;
    2370..2403: Routine16;
    2407..2434: Routine17;
    2437..2437: Routine18;
    2447..2753: Routine19;
    2754..2883: Routine20;
    2886..3755: Routine21;
    3760..3861: Routine22;
    3862..3963: Routine23;
    3964..4067: Routine24;
    4072..4112: Routine26;
    4114..4524: Routine25;
    4527..4643: Routine27;
    4646..4715: Routine28;
    4716..4863: Routine29;
    4864..4895: Routine31;
    4896..5101: Routine30;
    5102..5187: Routine33;
    5188..5364: Routine34;
    5365..5594: Routine32;
    5595..5777: Routine35;
    5778..5837: Routine36;
    5838..5885: Routine37;
    5886..5940: Routine38;
    5941..6076: Routine39;
    6077..6163: Routine41;
    6166..6510: Routine40;
    6511..6780: Routine42;
    6783..6916: Routine43;
    6923..7047: Routine44;
    7051..7126: Routine46;
    7129..7376: Routine47;
    7377..7521: Routine48;
    7528..7653: Routine49;
    7657..7739: Routine50;
    7782..7791: Routine51;
    7796..7852: Routine52;
    7856..7948: Routine53;
    7949..8038: Routine45;
    8039..8254: Routine56;
    8257..8477: Routine57;
    8478..8542: Routine55;
    8543..8624: Routine59;
    8635..8692: Routine60;
    8702..8719: Routine61;
    8722..8918: Routine58;
    8919..8982: Routine63;
    8993..9010: Routine64;
    9013..9149: Routine62;
    9150..9348: Routine6;
    9349..9362: Routine66;
    9363..9762: Routine65;
    9763..9820: Routine67;
    9821..9890: Routine68;
    9891..9910: Routine69;
    9913..10159: Routine54;
    10160..10205: Routine74;
    10207..10489: Routine75;
    10493..10536: Routine76;
    10537..10872: Routine73;
    10873..10994: Routine77;
    10995..11037: Routine78;
    11038..11118: Routine80;
    11121..11121: Routine81;
    11134..11353: Routine79;
    11354..11458: Routine82;
    11459..11686: Routine71;
    11687..11712: Routine83;
    11713..12077: Routine70;
    12078..12098: Routine84;
    12099..12252: Routine85;
    12253..12330: Routine86;
    12331..12424: Routine87;
    12428..12453: Routine88;
    12454..12480: Routine89;
    12481..12481: Routine90;
    12482..12735: Routine92;
    12743..13436: Routine91;
    13440..13534: Routine91_1;
    13537..13940: Routine93;
    13941..14248: Routine93_1;
    14250..14310: Routine93_2;
    14313..14375: Routine94;
    14386..14428: Routine95;
    14440..14632: Routine72;
    14633..14669: Routine97;
    14676..14676: Routine96;
    14677..14838: Routine99;
    14841..14926: Routine98;
    14929..15072: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot175_ptp;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/ptp.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init175(var Image: TCodeModule);
procedure Run175(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init175(var Image: TCodeModule);
  const DataBytes: array[0..3851] of Byte = (
    112,116,112,0,32,32,65,98,111,114,116,63,0,0,0,0,92,114,0,0,76,105,110,101,32,37,100,32,45,45,32,37,
    115,58,32,37,37,115,92,110,0,0,0,0,76,105,110,101,32,35,32,37,100,32,0,0,79,112,101,114,97,116,105,111,
    110,32,105,115,32,99,111,109,112,108,101,116,101,100,32,110,111,114,109,97,108,108,121,46,0,0,0,0,83,97,118,101,
    32,102,111,110,116,32,115,116,97,99,107,32,105,115,32,101,109,112,116,121,46,0,0,0,83,97,118,101,32,102,111,110,
    116,32,115,116,97,99,107,32,105,115,32,102,117,108,108,46,0,0,0,0,73,110,118,97,108,105,100,32,104,101,97,100,
    101,114,32,110,117,109,98,101,114,46,0,0,73,110,118,97,108,105,100,32,116,97,105,108,101,114,32,110,117,109,98,101,
    114,46,0,0,73,110,118,97,108,105,100,32,104,101,97,100,101,114,32,111,114,32,116,97,105,108,101,114,46,0,0,0,
    84,111,111,32,108,111,110,103,32,111,114,32,117,110,108,105,109,105,116,101,100,32,104,101,97,100,101,114,32,111,114,32,
    116,97,105,108,101,114,46,0,67,111,109,109,97,110,100,32,34,64,110,110,110,46,34,32,105,115,32,110,111,116,32,105,
    109,112,108,101,109,101,110,116,101,100,46,0,67,111,109,109,97,110,100,32,34,64,94,34,32,105,115,32,110,111,116,32,
    105,109,112,108,101,109,101,110,116,101,100,46,0,0,0,0,67,111,109,109,97,110,100,32,34,64,95,34,32,105,115,32,
    110,111,116,32,105,109,112,108,101,109,101,110,116,101,100,46,0,0,0,0,73,110,118,97,108,105,100,32,100,111,116,32,
    103,114,97,112,104,105,99,32,100,101,110,115,105,116,121,46,0,0,0,0,73,110,118,97,108,105,100,32,108,101,102,116,
    32,109,97,114,103,105,110,32,102,111,114,32,103,114,97,112,104,105,99,46,0,0,0,0,73,110,118,97,108,105,100,32,
    98,105,116,109,97,112,32,102,105,108,101,32,110,97,109,101,46,0,0,0,67,97,110,39,116,32,100,114,97,119,32,112,
    105,99,116,117,114,101,46,0,73,110,115,117,102,102,105,99,105,101,110,116,32,109,101,109,111,114,121,32,102,111,114,32,
    112,105,99,116,117,114,101,32,98,117,102,102,101,114,46,0,73,108,108,101,103,97,108,32,98,97,114,32,110,111,46,0,
    92,110,85,110,107,110,111,119,110,32,101,114,114,111,114,32,37,100,46,0,8,3,0,0,21,3,0,0,34,3,0,0,
    47,3,0,0,60,3,0,0,73,3,0,0,86,3,0,0,99,3,0,0,112,3,0,0,125,3,0,0,216,3,0,0,
    216,3,0,0,216,3,0,0,138,3,0,0,151,3,0,0,164,3,0,0,177,3,0,0,190,3,0,0,203,3,0,0,
    115,101,116,32,102,111,110,116,0,0,0,0,115,101,116,32,115,111,109,101,116,104,116,105,110,103,0,0,115,101,116,32,
    114,101,118,101,114,115,101,0,115,101,116,32,117,110,100,101,114,108,105,110,101,0,0,0,115,101,116,32,100,111,117,98,
    108,101,32,119,105,100,116,104,0,0,0,0,115,101,116,32,100,111,117,98,108,101,32,104,101,105,103,104,116,0,0,0,
    115,101,116,32,103,114,111,117,110,100,0,0,76,105,110,101,32,35,32,37,100,32,45,45,32,37,115,58,32,37,37,115,
    0,0,0,0,11,4,0,0,19,4,0,0,27,4,0,0,35,4,0,0,43,4,0,0,51,4,0,0,59,4,0,0,
    24,7,0,0,60,7,0,0,60,7,0,0,60,7,0,0,60,7,0,0,60,7,0,0,60,7,0,0,60,7,0,0,
    60,7,0,0,60,7,0,0,50,7,0,0,239,6,0,0,60,7,0,0,60,7,0,0,60,7,0,0,60,7,0,0,
    60,7,0,0,60,7,0,0,60,7,0,0,60,7,0,0,60,7,0,0,60,7,0,0,60,7,0,0,60,7,0,0,
    60,7,0,0,95,6,0,0,11,7,0,0,60,7,0,0,60,7,0,0,60,7,0,0,123,6,0,0,60,7,0,0,
    60,7,0,0,60,7,0,0,255,6,0,0,60,7,0,0,60,7,0,0,117,6,0,0,60,7,0,0,60,7,0,0,
    60,7,0,0,165,6,0,0,228,6,0,0,60,7,0,0,60,7,0,0,224,6,0,0,60,7,0,0,105,6,0,0,
    60,7,0,0,60,7,0,0,99,6,0,0,60,7,0,0,111,6,0,0,60,7,0,0,60,7,0,0,60,7,0,0,
    60,7,0,0,60,7,0,0,60,7,0,0,174,6,0,0,196,6,0,0,60,7,0,0,153,6,0,0,60,7,0,0,
    60,7,0,0,60,7,0,0,5,7,0,0,218,6,0,0,159,6,0,0,147,6,0,0,60,7,0,0,60,7,0,0,
    60,7,0,0,236,6,0,0,232,6,0,0,60,7,0,0,60,7,0,0,60,7,0,0,60,7,0,0,135,6,0,0,
    8,7,0,0,60,7,0,0,129,6,0,0,60,7,0,0,141,6,0,0,60,7,0,0,60,7,0,0,60,7,0,0,
    60,7,0,0,55,7,0,0,0,0,0,0,46,80,65,71,69,0,0,0,46,72,69,65,68,0,0,0,46,84,65,73,
    76,0,0,0,0,0,0,0,0,0,0,0,40,99,41,32,75,82,79,78,79,83,0,0,37,36,50,100,45,37,36,50,
    100,45,37,100,0,0,0,0,37,36,50,100,58,37,36,50,100,46,37,36,50,100,0,0,27,10,0,0,152,10,0,0,
    152,10,0,0,152,10,0,0,152,10,0,0,152,10,0,0,152,10,0,0,17,10,0,0,152,10,0,0,152,10,0,0,
    152,10,0,0,152,10,0,0,152,10,0,0,152,10,0,0,152,10,0,0,152,10,0,0,89,10,0,0,152,10,0,0,
    152,10,0,0,152,10,0,0,152,10,0,0,152,10,0,0,152,10,0,0,152,10,0,0,152,10,0,0,152,10,0,0,
    152,10,0,0,152,10,0,0,152,10,0,0,152,10,0,0,182,9,0,0,152,10,0,0,182,9,0,0,152,10,0,0,
    152,10,0,0,152,10,0,0,182,9,0,0,182,9,0,0,152,10,0,0,152,10,0,0,152,10,0,0,152,10,0,0,
    152,10,0,0,182,9,0,0,152,10,0,0,152,10,0,0,152,10,0,0,210,9,0,0,152,10,0,0,152,10,0,0,
    152,10,0,0,152,10,0,0,237,9,0,0,0,0,0,0,0,0,0,0,0,0,0,0,92,114,80,114,105,110,116,32,
    112,114,101,118,105,111,117,115,32,115,104,101,101,116,63,0,92,114,0,0,92,114,0,0,92,114,77,97,121,32,73,32,
    112,114,105,110,116,32,112,97,103,101,32,37,100,32,63,0,92,114,0,0,89,13,0,0,205,13,0,0,205,13,0,0,
    205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,
    205,13,0,0,205,13,0,0,177,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,
    205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,
    205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,
    205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,
    205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,150,13,0,0,
    205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,164,13,0,0,205,13,0,0,205,13,0,0,
    205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,109,13,0,0,205,13,0,0,
    205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,
    205,13,0,0,205,13,0,0,205,13,0,0,140,13,0,0,205,13,0,0,205,13,0,0,145,13,0,0,205,13,0,0,
    205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,135,13,0,0,205,13,0,0,
    205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,
    205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,
    205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,
    205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,
    205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,205,13,0,0,164,13,0,0,150,13,0,0,119,105,100,116,
    104,0,0,0,108,105,110,101,115,0,0,0,105,110,116,0,103,97,112,0,112,97,103,101,0,0,0,0,102,114,111,109,
    0,0,0,0,109,97,0,0,109,111,0,0,102,111,110,116,0,0,0,0,100,101,108,0,117,112,109,97,0,0,0,0,
    64,115,64,117,64,114,64,119,64,104,64,48,103,64,65,37,37,68,37,37,37,100,115,64,101,0,0,0,64,115,64,117,
    64,114,64,119,64,104,64,48,103,64,65,37,37,75,37,37,37,100,100,64,101,0,0,0,64,115,64,117,64,114,64,119,
    64,104,64,48,103,64,65,37,37,45,37,100,115,37,37,68,64,101,0,0,64,115,64,117,64,114,64,119,64,104,64,48,
    103,64,65,37,37,45,37,100,100,37,37,75,64,101,0,0,80,114,105,110,116,105,110,103,32,34,37,115,34,92,110,0,
    37,100,92,114,0,0,0,0,69,114,114,111,114,32,105,110,32,112,97,116,116,101,114,110,58,92,110,0,37,115,92,110,
    0,0,0,0,37,42,99,92,110,92,110,0,99,111,100,0,114,101,102,0,115,121,109,0,114,0,0,0,70,105,108,101,
    32,115,101,97,114,99,104,0,70,105,108,101,32,115,101,97,114,99,104,0,112,116,112,32,118,48,46,50,46,49,32,32,
    47,48,54,45,77,97,114,45,57,48,47,32,40,99,41,32,75,82,79,78,79,83,32,92,110,0,0,0,32,32,32,80,
    114,111,100,117,99,101,32,84,111,105,108,101,116,32,80,97,112,101,114,58,92,110,0,0,112,116,112,32,123,60,208,213,
    212,216,62,47,60,207,194,210,193,218,197,195,62,125,32,91,45,104,116,113,93,32,91,43,105,114,111,116,121,93,32,91,
    108,105,110,101,115,61,110,93,32,91,119,105,100,116,104,61,110,93,32,91,105,110,116,61,110,93,92,110,0,0,0,0,
    32,32,32,32,91,112,97,103,101,61,110,93,32,91,102,114,111,109,61,110,93,32,91,103,97,112,61,110,93,32,91,109,
    97,61,110,93,32,91,109,111,61,110,93,32,91,102,111,110,116,61,110,93,32,91,100,101,108,61,110,93,92,110,0,0,
    242,193,211,208,197,222,193,212,217,215,193,197,212,32,198,193,202,204,217,44,32,211,207,208,207,211,212,193,215,201,215,219,
    201,197,211,209,32,211,32,207,194,210,193,218,195,207,205,92,110,0,0,0,235,204,192,222,201,58,92,110,0,0,0,0,
    32,32,43,122,32,32,32,32,243,203,215,207,218,206,193,209,32,206,213,205,197,210,193,195,201,209,32,211,212,210,193,206,
    201,195,32,40,196,204,209,32,205,206,207,214,197,211,212,215,193,32,198,193,202,204,207,215,41,92,110,0,32,32,43,111,
    32,32,32,32,240,197,222,193,212,216,32,211,32,207,196,206,207,202,32,211,212,207,210,207,206,217,32,204,201,211,212,193,
    92,110,0,0,32,32,43,114,32,32,32,32,40,82,111,108,108,41,32,240,197,222,193,212,216,32,206,193,32,210,213,204,
    207,206,206,207,202,32,194,213,205,193,199,197,92,110,0,0,32,32,45,104,40,116,41,32,238,197,32,208,197,222,193,212,
    193,212,216,32,215,197,210,200,206,192,192,40,206,201,214,206,192,192,41,32,196,197,203,207,210,193,212,201,215,206,217,197,
    32,211,212,210,207,203,201,92,110,0,0,0,32,32,45,113,32,32,32,32,238,197,32,218,193,208,210,193,219,201,215,193,
    212,216,32,208,207,196,212,215,197,210,214,196,197,206,201,209,32,206,193,32,208,197,222,193,212,216,92,110,0,0,0,0,
    32,32,43,116,32,32,32,32,247,217,215,207,196,32,215,205,197,211,212,207,32,208,210,201,206,212,197,210,193,32,206,193,
    32,212,197,210,205,201,206,193,204,92,110,0,32,32,43,105,32,32,32,32,242,193,211,211,205,193,212,210,201,215,193,212,
    216,32,64,45,208,207,211,204,197,196,207,215,193,212,197,204,216,206,207,211,212,201,32,215,32,212,197,203,211,212,197,44,
    32,203,193,203,32,203,207,205,193,206,196,217,92,110,0,0,254,201,211,204,207,215,217,197,32,203,204,192,222,201,32,40,
    215,32,211,203,207,194,203,193,200,32,34,91,93,34,32,45,45,32,212,197,203,213,221,201,197,32,218,206,193,222,197,206,
    201,209,32,208,193,210,193,205,197,212,210,207,215,41,92,110,0,0,0,0,32,103,97,112,32,32,32,32,91,37,51,100,
    93,32,240,210,207,205,197,214,213,212,207,203,32,205,197,214,196,213,32,211,212,210,193,206,201,195,193,205,201,32,215,32,
    211,212,210,207,203,193,200,32,40,211,32,203,204,192,222,207,205,32,34,43,114,34,41,92,110,0,0,0,32,108,105,110,
    101,115,32,32,91,37,51,100,93,32,242,193,218,205,197,210,32,211,212,210,193,206,201,195,217,32,215,32,211,212,210,207,
    203,193,200,92,110,0,0,0,32,109,97,32,32,32,32,32,91,37,51,100,93,32,236,197,215,217,202,32,207,212,211,212,
    213,208,32,196,204,209,32,206,197,222,197,212,206,217,200,32,211,212,210,193,206,201,195,92,110,0,0,0,32,109,111,32,
    32,32,32,32,91,37,51,100,93,32,236,197,215,217,202,32,207,212,211,212,213,208,32,196,204,209,32,215,211,197,200,32,
    211,212,210,193,206,201,195,92,110,0,0,0,32,112,97,103,101,32,32,32,91,37,51,100,93,32,238,193,222,193,212,216,
    32,206,213,205,197,210,193,195,201,192,32,211,212,210,193,206,201,195,32,211,32,206,207,205,197,210,193,32,45,110,45,92,
    110,0,0,0,32,102,114,111,109,32,32,32,91,37,51,100,93,32,238,193,222,193,212,216,32,208,197,222,193,212,216,32,
    211,207,32,211,212,210,193,206,201,195,217,32,206,207,205,197,210,32,45,110,45,92,110,0,32,102,111,110,116,32,32,32,
    91,37,51,100,93,32,245,211,212,193,206,207,215,201,212,216,32,212,197,203,213,221,201,202,32,219,210,201,198,212,32,211,
    32,206,207,205,197,210,207,205,32,45,110,45,92,110,0,0,32,105,110,116,32,32,32,32,91,37,51,100,93,32,233,206,
    212,197,210,215,193,204,32,205,197,214,196,213,32,211,212,210,207,203,32,45,110,45,92,110,0,0,0,0,32,117,112,109,
    97,32,32,32,91,37,51,100,93,32,247,197,210,200,206,201,202,32,207,212,211,212,213,208,32,45,110,45,32,211,212,210,
    207,203,92,110,0,0,0,0,78,111,32,108,105,110,101,32,112,114,105,110,116,101,114,32,100,114,105,118,101,114,32,110,
    97,109,101,32,105,110,32,101,110,118,105,114,111,110,109,101,110,116,92,110,92,110,0,0,76,80,32,34,37,115,34,32,
    101,114,114,111,114,58,32,37,37,115,92,110,0,0,0,0,217,18,0,0,220,0,0,0,235,0,0,0,255,0,0,0,
    13,1,0,0,27,1,0,0,41,1,0,0,63,1,0,0,93,1,0,0,123,1,0,0,153,1,0,0,175,1,0,0,
    197,1,0,0,232,1,0,0,246,1,0,0,4,2,0,0,20,2,0,0,36,2,0,0,52,2,0,0,66,2,0,0,
    80,2,0,0,96,2,0,0,120,2,0,0,196,2,0,0,228,2,0,0,234,3,0,0,100,4,0,0,214,4,0,0,
    4,5,0,0,78,5,0,0,99,5,0,0,122,5,0,0,144,5,0,0,171,5,0,0,253,5,0,0,103,7,0,0,
    68,7,0,0,189,7,0,0,25,8,0,0,238,8,0,0,72,9,0,0,103,9,0,0,134,9,0,0,160,10,0,0,
    185,11,0,0,231,11,0,0,247,11,0,0,49,12,0,0,194,12,0,0,51,13,0,0,226,13,0,0,250,13,0,0,
    147,15,0,0,129,16,0,0,149,17,0,0,29,0,0,0,0,4,0,0,26,0,0,0,12,1,0,0,25,0,0,0,
    7,0,0,0,8,0,0,0,224,0,0,0,7,0,0,0,65,0,0,0,4,0,0,0,3,0,0,0,3,0,0,0,
    130,0,0,0,2,0,0,0,130,0,0,0);

  begin with Image do begin
    Name := 'ptp'; Path := Name+'.pas';
    Pool := 892; Procs := 55; Code := Procs;
    Multi := 8; Extra := 1851;
    Globals := 53; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 35;
    Imports[1].Target := 46;
    Imports[2].Target := 76;
    Imports[3].Target := 32;
    Imports[4].Target := 136;
    Imports[5].Target := 34;
    Imports[6].Target := 43;
    Imports[7].Target := 6;
    Imports[8].Target := 7;
    Imports[9].Target := 45;
    Imports[10].Target := 36;
    Imports[11].Target := 41;
  end end;

procedure Run175(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B220, B227, B230, B231, B234;
  var v1, v2: LongInt;
  begin
    case PC of
      220: goto B220;
      227: goto B227;
      230: goto B230;
      231: goto B231;
      234: goto B234;
    else D.Trap('invalid continuation') end;
  B220:
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    if v2=0 then begin D.Step(231); goto B231 end else begin D.Step(227); goto B227 end;
  B227:
    PC := 230;
    D.Invoke(D.Target(4),3);
    Exit;
  B230:
    D.ReturnFrame();
    Exit;
  B231:
    PC := 234;
    D.Invoke(D.Target(8),3);
    Exit;
  B234:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B235, B243, B246, B247, B248, B251, B254;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      235: goto B235;
      243: goto B243;
      246: goto B246;
      247: goto B247;
      248: goto B248;
      251: goto B251;
      254: goto B254;
    else D.Trap('invalid continuation') end;
  B235:
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(247); goto B247 end else begin D.Step(243); goto B243 end;
  B243:
    PC := 246;
    D.Invoke(D.Target(8),21);
    Exit;
  B246:
    D.ReturnFrame();
    Exit;
  B247:
    PC := 248;
    D.Enter(1,D.Frame^);
    Exit;
  B248:
    PC := 251;
    D.Invoke(D.Target(4),3);
    Exit;
  B251:
    PC := 254;
    D.Invoke(D.Target(4),3);
    Exit;
  B254:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B255, B264, B268;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      255: goto B255;
      264: goto B264;
      268: goto B268;
    else D.Trap('invalid continuation') end;
  B255:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(27)];
    v3 := 32 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(268); goto B268 end else begin D.Step(264); goto B264 end;
  B264:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 268;
    D.Invoke(D.Target(8),14);
    Exit;
  B268:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B269, B278, B282;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      269: goto B269;
      278: goto B278;
      282: goto B282;
    else D.Trap('invalid continuation') end;
  B269:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(27)];
    v3 := 32 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(282); goto B282 end else begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 282;
    D.Invoke(D.Target(8),16);
    Exit;
  B282:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B283, B292, B296;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      283: goto B283;
      292: goto B292;
      296: goto B296;
    else D.Trap('invalid continuation') end;
  B283:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(27)];
    v3 := 32 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(296); goto B296 end else begin D.Step(292); goto B292 end;
  B292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 296;
    D.Invoke(D.Target(8),19);
    Exit;
  B296:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B297, B305, B306, B314, B318;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      297: goto B297;
      305: goto B305;
      306: goto B306;
      314: goto B314;
      318: goto B318;
    else D.Trap('invalid continuation') end;
  B297:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(27)];
    v3 := 32 and (v2);
    if v3=0 then begin D.Step(306); goto B306 end else begin D.Step(305); goto B305 end;
  B305:
    D.ReturnFrame();
    Exit;
  B306:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(318); goto B318 end else begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 318;
    D.Invoke(D.Target(8),6);
    Exit;
  B318:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B319, B327, B331, B336, B344, B348;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      319: goto B319;
      327: goto B327;
      331: goto B331;
      336: goto B336;
      344: goto B344;
      348: goto B348;
    else D.Trap('invalid continuation') end;
  B319:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(27)];
    v3 := 32 and (v2);
    if v3=0 then begin D.Step(336); goto B336 end else begin D.Step(327); goto B327 end;
  B327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 331;
    D.Invoke(D.Target(4),29);
    Exit;
  B331:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    D.ReturnFrame();
    Exit;
  B336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(348); goto B348 end else begin D.Step(344); goto B344 end;
  B344:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 348;
    D.Invoke(D.Target(8),9);
    Exit;
  B348:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B349, B357, B361, B366, B374, B378;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      349: goto B349;
      357: goto B357;
      361: goto B361;
      366: goto B366;
      374: goto B374;
      378: goto B378;
    else D.Trap('invalid continuation') end;
  B349:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(27)];
    v3 := 32 and (v2);
    if v3=0 then begin D.Step(366); goto B366 end else begin D.Step(357); goto B357 end;
  B357:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 361;
    D.Invoke(D.Target(4),31);
    Exit;
  B361:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  B366:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(378); goto B378 end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 378;
    D.Invoke(D.Target(8),7);
    Exit;
  B378:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B379, B387, B391, B396, B404, B408;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      379: goto B379;
      387: goto B387;
      391: goto B391;
      396: goto B396;
      404: goto B404;
      408: goto B408;
    else D.Trap('invalid continuation') end;
  B379:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(27)];
    v3 := 32 and (v2);
    if v3=0 then begin D.Step(396); goto B396 end else begin D.Step(387); goto B387 end;
  B387:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 391;
    D.Invoke(D.Target(4),28);
    Exit;
  B391:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B396:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(408); goto B408 end else begin D.Step(404); goto B404 end;
  B404:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 408;
    D.Invoke(D.Target(8),8);
    Exit;
  B408:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B409, B417, B418, B426, B430;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      409: goto B409;
      417: goto B417;
      418: goto B418;
      426: goto B426;
      430: goto B430;
    else D.Trap('invalid continuation') end;
  B409:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(27)];
    v3 := 32 and (v2);
    if v3=0 then begin D.Step(418); goto B418 end else begin D.Step(417); goto B417 end;
  B417:
    D.ReturnFrame();
    Exit;
  B418:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(430); goto B430 end else begin D.Step(426); goto B426 end;
  B426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 430;
    D.Invoke(D.Target(8),10);
    Exit;
  B430:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B431, B439, B440, B448, B452;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      431: goto B431;
      439: goto B439;
      440: goto B440;
      448: goto B448;
      452: goto B452;
    else D.Trap('invalid continuation') end;
  B431:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(27)];
    v3 := 32 and (v2);
    if v3=0 then begin D.Step(440); goto B440 end else begin D.Step(439); goto B439 end;
  B439:
    D.ReturnFrame();
    Exit;
  B440:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(452); goto B452 end else begin D.Step(448); goto B448 end;
  B448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 452;
    D.Invoke(D.Target(8),11);
    Exit;
  B452:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B453, B461, B470, B475, B483, B487;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      453: goto B453;
      461: goto B461;
      470: goto B470;
      475: goto B475;
      483: goto B483;
      487: goto B487;
    else D.Trap('invalid continuation') end;
  B453:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(27)];
    v3 := 32 and (v2);
    if v3=0 then begin D.Step(475); goto B475 end else begin D.Step(461); goto B461 end;
  B461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),5);
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) - (v3));
    D.ResultWord(v4);
    PC := 470;
    D.Invoke(D.Target(4),38);
    Exit;
  B470:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    D.ReturnFrame();
    Exit;
  B475:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(487); goto B487 end else begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 487;
    D.Invoke(D.Target(8),12);
    Exit;
  B487:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B488, B495, B497;
  var v1, v2: LongInt;
  begin
    case PC of
      488: goto B488;
      495: goto B495;
      497: goto B497;
    else D.Trap('invalid continuation') end;
  B488:
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    if v2=0 then begin D.Step(497); goto B497 end else begin D.Step(495); goto B495 end;
  B495:
    D.ResultWord(10);
    D.ReturnFrame();
    Exit;
  B497:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B502, B509, B511;
  var v1, v2: LongInt;
  begin
    case PC of
      502: goto B502;
      509: goto B509;
      511: goto B511;
    else D.Trap('invalid continuation') end;
  B502:
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    if v2=0 then begin D.Step(511); goto B511 end else begin D.Step(509); goto B509 end;
  B509:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B511:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B516, B523, B527;
  var v1, v2: LongInt;
  begin
    case PC of
      516: goto B516;
      523: goto B523;
      527: goto B527;
    else D.Trap('invalid continuation') end;
  B516:
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    if v2=0 then begin D.Step(527); goto B527 end else begin D.Step(523); goto B523 end;
  B523:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B527:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B532, B539, B543;
  var v1, v2: LongInt;
  begin
    case PC of
      532: goto B532;
      539: goto B539;
      543: goto B543;
    else D.Trap('invalid continuation') end;
  B532:
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    if v2=0 then begin D.Step(543); goto B543 end else begin D.Step(539); goto B539 end;
  B539:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B543:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B548, B555, B559;
  var v1, v2: LongInt;
  begin
    case PC of
      548: goto B548;
      555: goto B555;
      559: goto B559;
    else D.Trap('invalid continuation') end;
  B548:
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    if v2=0 then begin D.Step(559); goto B559 end else begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B559:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B564, B571, B573;
  var v1, v2: LongInt;
  begin
    case PC of
      564: goto B564;
      571: goto B571;
      573: goto B573;
    else D.Trap('invalid continuation') end;
  B564:
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    if v2=0 then begin D.Step(573); goto B573 end else begin D.Step(571); goto B571 end;
  B571:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B573:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B578, B585, B587;
  var v1, v2: LongInt;
  begin
    case PC of
      578: goto B578;
      585: goto B585;
      587: goto B587;
    else D.Trap('invalid continuation') end;
  B578:
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    if v2=0 then begin D.Step(587); goto B587 end else begin D.Step(585); goto B585 end;
  B585:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B587:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B592, B599, B603;
  var v1, v2: LongInt;
  begin
    case PC of
      592: goto B592;
      599: goto B599;
      603: goto B603;
    else D.Trap('invalid continuation') end;
  B592:
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    if v2=0 then begin D.Step(603); goto B603 end else begin D.Step(599); goto B599 end;
  B599:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B603:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B608, B615, B624, B631;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      608: goto B608;
      615: goto B615;
      624: goto B624;
      631: goto B631;
    else D.Trap('invalid continuation') end;
  B608:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 192);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(631); goto B631 end end else begin D.Step(615); goto B615 end;
  B615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    v3 := Ord(65 <= v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(631); goto B631 end end else begin D.Step(624); goto B624 end;
  B624:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    v3 := Ord(v2 <= 90);
    D.ResultWord(v3);
    begin D.Step(631); goto B631 end;
  B631:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B632, B644, B649, B655, B661, B667, B671, B674, B678, B680, B690, B694, B703, B707;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      632: goto B632;
      644: goto B644;
      649: goto B649;
      655: goto B655;
      661: goto B661;
      667: goto B667;
      671: goto B671;
      674: goto B674;
      678: goto B678;
      680: goto B680;
      690: goto B690;
      694: goto B694;
      703: goto B703;
      707: goto B707;
    else D.Trap('invalid continuation') end;
  B632:
    D.Reserve(1);
    v1 := D.Pool()+1;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 644;
    D.Invoke(D.Target(4),5);
    Exit;
  B644:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 649;
    D.Invoke(D.Target(5),1);
    Exit;
  B649:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 121);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(671); goto B671 end end else begin D.Step(655); goto B655 end;
  B655:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 89);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(671); goto B671 end end else begin D.Step(661); goto B661 end;
  B661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 78);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(671); goto B671 end end else begin D.Step(667); goto B667 end;
  B667:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 110);
    D.ResultWord(v2);
    begin D.Step(671); goto B671 end;
  B671:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(680); goto B680 end else begin D.Step(674); goto B674 end;
  B674:
    D.ResultWord(1);
    PC := 678;
    D.Invoke(D.Target(5),7);
    Exit;
  B678:
    begin D.Step(644); goto B644 end;
  B680:
    v1 := D.Pool()+4;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 690;
    D.Invoke(D.Target(4),5);
    Exit;
  B690:
    D.ResultWord(0);
    PC := 694;
    D.Invoke(D.Target(4),13);
    Exit;
  B694:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 89);
    if v3=0 then begin D.Step(707); goto B707 end else begin D.Step(703); goto B703 end;
  B703:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B707:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B708, B735, B739;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      708: goto B708;
      735: goto B735;
      739: goto B739;
    else D.Trap('invalid continuation') end;
  B708:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+5;
    v6 := D.Reserve(2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(20);
    D.SaveValues();
    D.Store(v6);
    v7 := D.Take();
    v8 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    D.RestoreValues(v7);
    D.ResultWord(1);
    PC := 735;
    D.Invoke(D.Target(4),7);
    Exit;
  B735:
    D.Release(2);
    PC := 739;
    D.Enter(22,D.Frame^);
    Exit;
  B739:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B740, B751, B764, B773, B776, B787, B789, B800, B802, B813, B815, B826, B828, B839, B841, B852, B854, B865, B867, B878, B880, B891, B893, B904, B906, B917, B919, B930, B932, B943, B945, B956, B958, B969, B971, B981, B983, B984, B997, B999, B1001;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      740: goto B740;
      751: goto B751;
      764: goto B764;
      773: goto B773;
      776: goto B776;
      787: goto B787;
      789: goto B789;
      800: goto B800;
      802: goto B802;
      813: goto B813;
      815: goto B815;
      826: goto B826;
      828: goto B828;
      839: goto B839;
      841: goto B841;
      852: goto B852;
      854: goto B854;
      865: goto B865;
      867: goto B867;
      878: goto B878;
      880: goto B880;
      891: goto B891;
      893: goto B893;
      904: goto B904;
      906: goto B906;
      917: goto B917;
      919: goto B919;
      930: goto B930;
      932: goto B932;
      943: goto B943;
      945: goto B945;
      956: goto B956;
      958: goto B958;
      969: goto B969;
      971: goto B971;
      981: goto B981;
      983: goto B983;
      984: goto B984;
      997: goto B997;
      999: goto B999;
      1001: goto B1001;
    else D.Trap('invalid continuation') end;
  B740:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+141;
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(1);
    PC := 751;
    D.Invoke(D.Target(5),7);
    Exit;
  B751:
    v1 := D.Pool()+11;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(22)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 764;
    D.Invoke(D.Target(4),5);
    Exit;
  B764:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=18));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(983); goto B983 end else begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B776:
    v1 := D.Pool()+14;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 787;
    D.Invoke(D.Target(4),5);
    Exit;
  B787:
    begin D.Step(999); goto B999 end;
  B789:
    v1 := D.Pool()+23;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 800;
    D.Invoke(D.Target(4),5);
    Exit;
  B800:
    begin D.Step(999); goto B999 end;
  B802:
    v1 := D.Pool()+30;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 813;
    D.Invoke(D.Target(4),5);
    Exit;
  B813:
    begin D.Step(999); goto B999 end;
  B815:
    v1 := D.Pool()+37;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 826;
    D.Invoke(D.Target(4),5);
    Exit;
  B826:
    begin D.Step(999); goto B999 end;
  B828:
    v1 := D.Pool()+43;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 839;
    D.Invoke(D.Target(4),5);
    Exit;
  B839:
    begin D.Step(999); goto B999 end;
  B841:
    v1 := D.Pool()+49;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 852;
    D.Invoke(D.Target(4),5);
    Exit;
  B852:
    begin D.Step(999); goto B999 end;
  B854:
    v1 := D.Pool()+56;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(39);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 865;
    D.Invoke(D.Target(4),5);
    Exit;
  B865:
    begin D.Step(999); goto B999 end;
  B867:
    v1 := D.Pool()+66;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 878;
    D.Invoke(D.Target(4),5);
    Exit;
  B878:
    begin D.Step(999); goto B999 end;
  B880:
    v1 := D.Pool()+75;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 891;
    D.Invoke(D.Target(4),5);
    Exit;
  B891:
    begin D.Step(999); goto B999 end;
  B893:
    v1 := D.Pool()+84;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 904;
    D.Invoke(D.Target(4),5);
    Exit;
  B904:
    begin D.Step(999); goto B999 end;
  B906:
    v1 := D.Pool()+93;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 917;
    D.Invoke(D.Target(4),5);
    Exit;
  B917:
    begin D.Step(999); goto B999 end;
  B919:
    v1 := D.Pool()+101;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 930;
    D.Invoke(D.Target(4),5);
    Exit;
  B930:
    begin D.Step(999); goto B999 end;
  B932:
    v1 := D.Pool()+110;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 943;
    D.Invoke(D.Target(4),5);
    Exit;
  B943:
    begin D.Step(999); goto B999 end;
  B945:
    v1 := D.Pool()+117;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 956;
    D.Invoke(D.Target(4),5);
    Exit;
  B956:
    begin D.Step(999); goto B999 end;
  B958:
    v1 := D.Pool()+122;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(39);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 969;
    D.Invoke(D.Target(4),5);
    Exit;
  B969:
    begin D.Step(999); goto B999 end;
  B971:
    v1 := D.Pool()+132;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 981;
    D.Invoke(D.Target(4),5);
    Exit;
  B981:
    begin D.Step(999); goto B999 end;
  B983:
    v1 := D.Argument();
    begin D.Step(984); goto B984 end;
  B984:
    v1 := D.Pool()+136;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 997;
    D.Invoke(D.Target(4),5);
    Exit;
  B997:
    D.Release(1);
    begin D.Step(999); goto B999 end;
  B999:
    PC := 1001;
    D.Enter(22,D.Frame^);
    Exit;
  B1001:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1002, B1019, B1020, B1026, B1032, B1035, B1043, B1051, B1059, B1067, B1075, B1083, B1091, B1095, B1119, B1123;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1002: goto B1002;
      1019: goto B1019;
      1020: goto B1020;
      1026: goto B1026;
      1032: goto B1032;
      1035: goto B1035;
      1043: goto B1043;
      1051: goto B1051;
      1059: goto B1059;
      1067: goto B1067;
      1075: goto B1075;
      1083: goto B1083;
      1091: goto B1091;
      1095: goto B1095;
      1119: goto B1119;
      1123: goto B1123;
    else D.Trap('invalid continuation') end;
  B1002:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+193;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(27)];
    v5 := 32 and (v4);
    if v5=0 then begin D.Step(1020); goto B1020 end else begin D.Step(1019); goto B1019 end;
  B1019:
    D.ReturnFrame();
    Exit;
  B1020:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1123); goto B1123 end else begin D.Step(1026); goto B1026 end;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1091); goto B1091 end else begin D.Step(1032); goto B1032 end;
  B1032:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1035:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+160;
    D.ForwardWords(v1,v2,3);
    begin D.Step(1095); goto B1095 end;
  B1043:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+163;
    D.ForwardWords(v1,v2,4);
    begin D.Step(1095); goto B1095 end;
  B1051:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+167;
    D.ForwardWords(v1,v2,3);
    begin D.Step(1095); goto B1095 end;
  B1059:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+170;
    D.ForwardWords(v1,v2,4);
    begin D.Step(1095); goto B1095 end;
  B1067:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+174;
    D.ForwardWords(v1,v2,5);
    begin D.Step(1095); goto B1095 end;
  B1075:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+179;
    D.ForwardWords(v1,v2,5);
    begin D.Step(1095); goto B1095 end;
  B1083:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+184;
    D.ForwardWords(v1,v2,3);
    begin D.Step(1095); goto B1095 end;
  B1091:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1095:
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := D.Pool()+187;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 1119;
    D.Invoke(D.Target(4),7);
    Exit;
  B1119:
    D.Release(2);
    PC := 1123;
    D.Enter(22,D.Frame^);
    Exit;
  B1123:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1124, B1133, B1141, B1143, B1147, B1156, B1159, B1168, B1170, B1177, B1181, B1183, B1188, B1193, B1198, B1200, B1204, B1215, B1218, B1227, B1231;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1124: goto B1124;
      1133: goto B1133;
      1141: goto B1141;
      1143: goto B1143;
      1147: goto B1147;
      1156: goto B1156;
      1159: goto B1159;
      1168: goto B1168;
      1170: goto B1170;
      1177: goto B1177;
      1181: goto B1181;
      1183: goto B1183;
      1188: goto B1188;
      1193: goto B1193;
      1198: goto B1198;
      1200: goto B1200;
      1204: goto B1204;
      1215: goto B1215;
      1218: goto B1218;
      1227: goto B1227;
      1231: goto B1231;
    else D.Trap('invalid continuation') end;
  B1124:
    D.Reserve(3);
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    if v2=0 then begin D.Step(1170); goto B1170 end else begin D.Step(1133); goto B1133 end;
  B1133:
    v1 := D.Words[D.Global(11)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1143); goto B1143 end else begin D.Step(1141); goto B1141 end;
  B1141:
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(1143); goto B1143 end;
  B1143:
    v1 := D.Words[D.Global(24)];
    if v1=0 then begin D.Step(1227); goto B1227 end else begin D.Step(1147); goto B1147 end;
  B1147:
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(1227); goto B1227 end else begin D.Step(1156); goto B1156 end;
  B1156:
    PC := 1159;
    D.Invoke(D.Target(4),3);
    Exit;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1156); goto B1156 end else begin D.Step(1168); goto B1168 end;
  B1168:
    begin D.Step(1227); goto B1227 end;
  B1170:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1200); goto B1200 end else begin D.Step(1177); goto B1177 end;
  B1177:
    v1 := D.Words[D.Global(24)];
    if v1=0 then begin D.Step(1200); goto B1200 end else begin D.Step(1181); goto B1181 end;
  B1181:
    D.ResultWord(1);
    PC := 1183;
    D.Enter(3,D.Frame^);
    Exit;
  B1183:
    v1 := D.ExternalWord(D.Target(8),2);
    if v1=0 then begin D.Step(1193); goto B1193 end else begin D.Step(1188); goto B1188 end;
  B1188:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1200); goto B1200 end;
  B1193:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(1200); goto B1200 end else begin D.Step(1198); goto B1198 end;
  B1198:
    D.Words[D.Check(D.Frame^+5)] := 2;
    begin D.Step(1200); goto B1200 end;
  B1200:
    v1 := D.Words[D.Global(24)];
    if v1=0 then begin D.Step(1227); goto B1227 end else begin D.Step(1204); goto B1204 end;
  B1204:
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1227); goto B1227 end else begin D.Step(1215); goto B1215 end;
  B1215:
    PC := 1218;
    D.Invoke(D.Target(8),3);
    Exit;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1215); goto B1215 end else begin D.Step(1227); goto B1227 end;
  B1227:
    v1 := D.Global(13);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1231;
    D.Enter(13,D.Frame^);
    Exit;
  B1231:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Global(11)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) * (v2));
    v5 := SarLongInt(v4,1 and 31);
    v6 := D.Argument();
    Inc(D.Words[D.Check(v6)],v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1238, B1246, B1252, B1258, B1263, B1269, B1275, B1281;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1238: goto B1238;
      1246: goto B1246;
      1252: goto B1252;
      1258: goto B1258;
      1263: goto B1263;
      1269: goto B1269;
      1275: goto B1275;
      1281: goto B1281;
    else D.Trap('invalid continuation') end;
  B1238:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1246;
    D.Enter(14,D.Frame^);
    Exit;
  B1246:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 1252;
    D.Enter(19,D.Frame^);
    Exit;
  B1252:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 1258;
    D.Enter(18,D.Frame^);
    Exit;
  B1258:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 1263;
    D.Enter(15,D.Frame^);
    Exit;
  B1263:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 1269;
    D.Enter(16,D.Frame^);
    Exit;
  B1269:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 1275;
    D.Enter(17,D.Frame^);
    Exit;
  B1275:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 1281;
    D.Enter(20,D.Frame^);
    Exit;
  B1281:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+6)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1284, B1290, B1295, B1298, B1299, B1304, B1307, B1309, B1314, B1317, B1319, B1324, B1327, B1329, B1334, B1337, B1339, B1344, B1347, B1349, B1354, B1357;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1284: goto B1284;
      1290: goto B1290;
      1295: goto B1295;
      1298: goto B1298;
      1299: goto B1299;
      1304: goto B1304;
      1307: goto B1307;
      1309: goto B1309;
      1314: goto B1314;
      1317: goto B1317;
      1319: goto B1319;
      1324: goto B1324;
      1327: goto B1327;
      1329: goto B1329;
      1334: goto B1334;
      1337: goto B1337;
      1339: goto B1339;
      1344: goto B1344;
      1347: goto B1347;
      1349: goto B1349;
      1354: goto B1354;
      1357: goto B1357;
    else D.Trap('invalid continuation') end;
  B1284:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 1290;
    D.Enter(14,D.Frame^);
    Exit;
  B1290:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(1298); goto B1298 end else begin D.Step(1295); goto B1295 end;
  B1295:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1298;
    D.Enter(6,D.Frame^);
    Exit;
  B1298:
    PC := 1299;
    D.Enter(15,D.Frame^);
    Exit;
  B1299:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(1307); goto B1307 end else begin D.Step(1304); goto B1304 end;
  B1304:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1307;
    D.Enter(8,D.Frame^);
    Exit;
  B1307:
    PC := 1309;
    D.Enter(16,D.Frame^);
    Exit;
  B1309:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(1317); goto B1317 end else begin D.Step(1314); goto B1314 end;
  B1314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 1317;
    D.Enter(9,D.Frame^);
    Exit;
  B1317:
    PC := 1319;
    D.Enter(17,D.Frame^);
    Exit;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(1327); goto B1327 end else begin D.Step(1324); goto B1324 end;
  B1324:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 1327;
    D.Enter(7,D.Frame^);
    Exit;
  B1327:
    PC := 1329;
    D.Enter(18,D.Frame^);
    Exit;
  B1329:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(1337); goto B1337 end else begin D.Step(1334); goto B1334 end;
  B1334:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1337;
    D.Enter(10,D.Frame^);
    Exit;
  B1337:
    PC := 1339;
    D.Enter(19,D.Frame^);
    Exit;
  B1339:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(1347); goto B1347 end else begin D.Step(1344); goto B1344 end;
  B1344:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 1347;
    D.Enter(11,D.Frame^);
    Exit;
  B1347:
    PC := 1349;
    D.Enter(20,D.Frame^);
    Exit;
  B1349:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(1357); goto B1357 end else begin D.Step(1354); goto B1354 end;
  B1354:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1357;
    D.Enter(12,D.Frame^);
    Exit;
  B1357:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1358, B1362, B1365, B1366, B1378;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1358: goto B1358;
      1362: goto B1362;
      1365: goto B1365;
      1366: goto B1366;
      1378: goto B1378;
    else D.Trap('invalid continuation') end;
  B1358:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1366); goto B1366 end else begin D.Step(1362); goto B1362 end;
  B1362:
    D.ResultWord(1);
    PC := 1365;
    D.Enter(24,D.Frame^);
    Exit;
  B1365:
    D.ReturnFrame();
    Exit;
  B1366:
    v1 := D.Global(9);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Global(9)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*7);
    D.ResultWord(v4);
    PC := 1378;
    D.Enter(28,D.Frame^);
    Exit;
  B1378:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1379, B1385, B1388, B1389, B1398;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1379: goto B1379;
      1385: goto B1385;
      1388: goto B1388;
      1389: goto B1389;
      1398: goto B1398;
    else D.Trap('invalid continuation') end;
  B1379:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 > 31);
    if v2=0 then begin D.Step(1389); goto B1389 end else begin D.Step(1385); goto B1385 end;
  B1385:
    D.ResultWord(2);
    PC := 1388;
    D.Enter(24,D.Frame^);
    Exit;
  B1388:
    D.ReturnFrame();
    Exit;
  B1389:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*7);
    D.ResultWord(v3);
    PC := 1398;
    D.Enter(27,D.Frame^);
    Exit;
  B1398:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1402, B1407, B1414, B1418, B1419, B1423;
  var v1, v2: LongInt;
  begin
    case PC of
      1402: goto B1402;
      1407: goto B1407;
      1414: goto B1414;
      1418: goto B1418;
      1419: goto B1419;
      1423: goto B1423;
    else D.Trap('invalid continuation') end;
  B1402:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(24)];
    if v2=0 then begin D.Step(1423); goto B1423 end else begin D.Step(1407); goto B1407 end;
  B1407:
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    if v2=0 then begin D.Step(1419); goto B1419 end else begin D.Step(1414); goto B1414 end;
  B1414:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1418;
    D.Invoke(D.Target(4),1);
    Exit;
  B1418:
    D.ReturnFrame();
    Exit;
  B1419:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1423;
    D.Invoke(D.Target(8),1);
    Exit;
  B1423:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B1424, B1432, B1439, B1444, B1445, B1450;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1424: goto B1424;
      1432: goto B1432;
      1439: goto B1439;
      1444: goto B1444;
      1445: goto B1445;
      1450: goto B1450;
    else D.Trap('invalid continuation') end;
  B1424:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(24)];
    if v3=0 then begin D.Step(1450); goto B1450 end else begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    if v2=0 then begin D.Step(1445); goto B1445 end else begin D.Step(1439); goto B1439 end;
  B1439:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1444;
    D.Invoke(D.Target(4),11);
    Exit;
  B1444:
    D.ReturnFrame();
    Exit;
  B1445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1450;
    D.Invoke(D.Target(8),5);
    Exit;
  B1450:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B1451, B1457, B1467, B1471, B1473, B1478, B1482, B1483, B1485, B1486, B1488, B1490, B1491, B1493, B1495, B1497, B1499, B1501, B1503, B1505, B1507, B1509, B1511, B1513, B1515, B1517, B1519, B1521, B1523, B1525, B1530, B1532;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1451: goto B1451;
      1457: goto B1457;
      1467: goto B1467;
      1471: goto B1471;
      1473: goto B1473;
      1478: goto B1478;
      1482: goto B1482;
      1483: goto B1483;
      1485: goto B1485;
      1486: goto B1486;
      1488: goto B1488;
      1490: goto B1490;
      1491: goto B1491;
      1493: goto B1493;
      1495: goto B1495;
      1497: goto B1497;
      1499: goto B1499;
      1501: goto B1501;
      1503: goto B1503;
      1505: goto B1505;
      1507: goto B1507;
      1509: goto B1509;
      1511: goto B1511;
      1513: goto B1513;
      1515: goto B1515;
      1517: goto B1517;
      1519: goto B1519;
      1521: goto B1521;
      1523: goto B1523;
      1525: goto B1525;
      1530: goto B1530;
      1532: goto B1532;
    else D.Trap('invalid continuation') end;
  B1451:
    D.Reserve(1);
    v1 := D.Words[D.Global(24)];
    if v1=0 then begin D.Step(1532); goto B1532 end else begin D.Step(1457); goto B1457 end;
  B1457:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(27)];
    v3 := 16 and (v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1471); goto B1471 end end else begin D.Step(1467); goto B1467 end;
  B1467:
    v1 := D.Words[D.Global(18)];
    v2 := v1 and (1);
    D.ResultWord(v2);
    begin D.Step(1471); goto B1471 end;
  B1471:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1478); goto B1478 end else begin D.Step(1473); goto B1473 end;
  B1473:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Global(16)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(1478); goto B1478 end;
  B1478:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1483); goto B1483 end else begin D.Step(1482); goto B1482 end;
  B1482:
    D.ReturnFrame();
    Exit;
  B1483:
    PC := 1485;
    D.Enter(30,D.Frame^);
    Exit;
  B1485:
    PC := 1486;
    D.Enter(14,D.Frame^);
    Exit;
  B1486:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1490); goto B1490 end else begin D.Step(1488); goto B1488 end;
  B1488:
    D.ResultWord(0);
    PC := 1490;
    D.Enter(6,D.Frame^);
    Exit;
  B1490:
    PC := 1491;
    D.Enter(15,D.Frame^);
    Exit;
  B1491:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1495); goto B1495 end else begin D.Step(1493); goto B1493 end;
  B1493:
    D.ResultWord(0);
    PC := 1495;
    D.Enter(8,D.Frame^);
    Exit;
  B1495:
    PC := 1497;
    D.Enter(16,D.Frame^);
    Exit;
  B1497:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1501); goto B1501 end else begin D.Step(1499); goto B1499 end;
  B1499:
    D.ResultWord(0);
    PC := 1501;
    D.Enter(9,D.Frame^);
    Exit;
  B1501:
    PC := 1503;
    D.Enter(17,D.Frame^);
    Exit;
  B1503:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1507); goto B1507 end else begin D.Step(1505); goto B1505 end;
  B1505:
    D.ResultWord(0);
    PC := 1507;
    D.Enter(7,D.Frame^);
    Exit;
  B1507:
    PC := 1509;
    D.Enter(18,D.Frame^);
    Exit;
  B1509:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1513); goto B1513 end else begin D.Step(1511); goto B1511 end;
  B1511:
    D.ResultWord(0);
    PC := 1513;
    D.Enter(10,D.Frame^);
    Exit;
  B1513:
    PC := 1515;
    D.Enter(19,D.Frame^);
    Exit;
  B1515:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1519); goto B1519 end else begin D.Step(1517); goto B1517 end;
  B1517:
    D.ResultWord(0);
    PC := 1519;
    D.Enter(11,D.Frame^);
    Exit;
  B1519:
    PC := 1521;
    D.Enter(20,D.Frame^);
    Exit;
  B1521:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1525); goto B1525 end else begin D.Step(1523); goto B1523 end;
  B1523:
    D.ResultWord(0);
    PC := 1525;
    D.Enter(12,D.Frame^);
    Exit;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(32);
    D.ResultWord(v1);
    PC := 1530;
    D.Enter(32,D.Frame^);
    Exit;
  B1530:
    PC := 1532;
    D.Enter(29,D.Frame^);
    Exit;
  B1532:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B1533, B1555, B1559, B1560, B1567, B1573, B1584, B1595, B1613, B1628, B1631, B1634, B1635, B1637, B1640, B1641, B1643, B1646, B1647, B1649, B1652, B1653, B1655, B1658, B1659, B1661, B1664, B1665, B1667, B1670, B1671, B1673, B1676, B1677, B1679, B1682, B1683, B1685, B1688, B1689, B1691, B1694, B1695, B1697, B1700, B1701, B1710, B1714, B1716, B1722, B1725, B1729, B1732, B1736, B1738, B1744, B1747, B1751, B1754, B1756, B1759, B1760, B1764, B1768, B1772, B1775, B1779, B1781, B1787, B1790, B1791, B1793, B1797, B1799, B1800, B1802, B1803, B1816, B1821, B1825, B1826, B1841, B1842, B1846, B1847, B1850, B1851, B1852, B1856, B1859;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1533: goto B1533;
      1555: goto B1555;
      1559: goto B1559;
      1560: goto B1560;
      1567: goto B1567;
      1573: goto B1573;
      1584: goto B1584;
      1595: goto B1595;
      1613: goto B1613;
      1628: goto B1628;
      1631: goto B1631;
      1634: goto B1634;
      1635: goto B1635;
      1637: goto B1637;
      1640: goto B1640;
      1641: goto B1641;
      1643: goto B1643;
      1646: goto B1646;
      1647: goto B1647;
      1649: goto B1649;
      1652: goto B1652;
      1653: goto B1653;
      1655: goto B1655;
      1658: goto B1658;
      1659: goto B1659;
      1661: goto B1661;
      1664: goto B1664;
      1665: goto B1665;
      1667: goto B1667;
      1670: goto B1670;
      1671: goto B1671;
      1673: goto B1673;
      1676: goto B1676;
      1677: goto B1677;
      1679: goto B1679;
      1682: goto B1682;
      1683: goto B1683;
      1685: goto B1685;
      1688: goto B1688;
      1689: goto B1689;
      1691: goto B1691;
      1694: goto B1694;
      1695: goto B1695;
      1697: goto B1697;
      1700: goto B1700;
      1701: goto B1701;
      1710: goto B1710;
      1714: goto B1714;
      1716: goto B1716;
      1722: goto B1722;
      1725: goto B1725;
      1729: goto B1729;
      1732: goto B1732;
      1736: goto B1736;
      1738: goto B1738;
      1744: goto B1744;
      1747: goto B1747;
      1751: goto B1751;
      1754: goto B1754;
      1756: goto B1756;
      1759: goto B1759;
      1760: goto B1760;
      1764: goto B1764;
      1768: goto B1768;
      1772: goto B1772;
      1775: goto B1775;
      1779: goto B1779;
      1781: goto B1781;
      1787: goto B1787;
      1790: goto B1790;
      1791: goto B1791;
      1793: goto B1793;
      1797: goto B1797;
      1799: goto B1799;
      1800: goto B1800;
      1802: goto B1802;
      1803: goto B1803;
      1816: goto B1816;
      1821: goto B1821;
      1825: goto B1825;
      1826: goto B1826;
      1841: goto B1841;
      1842: goto B1842;
      1846: goto B1846;
      1847: goto B1847;
      1850: goto B1850;
      1851: goto B1851;
      1852: goto B1852;
      1856: goto B1856;
      1859: goto B1859;
    else D.Trap('invalid continuation') end;
  B1533:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+200;
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v6,v8)];
    v11 := D.Words[D.Global(23)];
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(1560); goto B1560 end else begin D.Step(1555); goto B1555 end;
  B1555:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 1559;
    D.Enter(31,D.Frame^);
    Exit;
  B1559:
    D.ReturnFrame();
    Exit;
  B1560:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(1567); goto B1567 end;
  B1567:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1613); goto B1613 end else begin D.Step(1573); goto B1573 end;
  B1573:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(48 <= v5);
    if v6=0 then begin D.Step(1613); goto B1613 end else begin D.Step(1584); goto B1584 end;
  B1584:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <= 57);
    if v6=0 then begin D.Step(1613); goto B1613 end else begin D.Step(1595); goto B1595 end;
  B1595:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v3,v5)];
    v8 := LongInt(Int64(v2) + (v7));
    v9 := LongInt(Int64(v8) - (48));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(1567); goto B1567 end;
  B1613:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := LongInt(Int64(v5) - (35));
    v7 := Ord((v6>=0) and (v6<=89));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(1851); goto B1851 end else begin D.Step(1628); goto B1628 end;
  B1628:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1631:
    D.ResultWord(13);
    PC := 1634;
    D.Enter(31,D.Frame^);
    Exit;
  B1634:
    D.ReturnFrame();
    Exit;
  B1635:
    D.ResultWord(1);
    PC := 1637;
    D.Enter(7,D.Frame^);
    Exit;
  B1637:
    D.ResultWord(3);
    PC := 1640;
    D.Enter(25,D.Frame^);
    Exit;
  B1640:
    D.ReturnFrame();
    Exit;
  B1641:
    D.ResultWord(1);
    PC := 1643;
    D.Enter(9,D.Frame^);
    Exit;
  B1643:
    D.ResultWord(2);
    PC := 1646;
    D.Enter(25,D.Frame^);
    Exit;
  B1646:
    D.ReturnFrame();
    Exit;
  B1647:
    D.ResultWord(1);
    PC := 1649;
    D.Enter(10,D.Frame^);
    Exit;
  B1649:
    D.ResultWord(4);
    PC := 1652;
    D.Enter(25,D.Frame^);
    Exit;
  B1652:
    D.ReturnFrame();
    Exit;
  B1653:
    D.ResultWord(1);
    PC := 1655;
    D.Enter(11,D.Frame^);
    Exit;
  B1655:
    D.ResultWord(5);
    PC := 1658;
    D.Enter(25,D.Frame^);
    Exit;
  B1658:
    D.ReturnFrame();
    Exit;
  B1659:
    D.ResultWord(1);
    PC := 1661;
    D.Enter(8,D.Frame^);
    Exit;
  B1661:
    D.ResultWord(1);
    PC := 1664;
    D.Enter(25,D.Frame^);
    Exit;
  B1664:
    D.ReturnFrame();
    Exit;
  B1665:
    D.ResultWord(0);
    PC := 1667;
    D.Enter(7,D.Frame^);
    Exit;
  B1667:
    D.ResultWord(3);
    PC := 1670;
    D.Enter(25,D.Frame^);
    Exit;
  B1670:
    D.ReturnFrame();
    Exit;
  B1671:
    D.ResultWord(0);
    PC := 1673;
    D.Enter(9,D.Frame^);
    Exit;
  B1673:
    D.ResultWord(2);
    PC := 1676;
    D.Enter(25,D.Frame^);
    Exit;
  B1676:
    D.ReturnFrame();
    Exit;
  B1677:
    D.ResultWord(0);
    PC := 1679;
    D.Enter(10,D.Frame^);
    Exit;
  B1679:
    D.ResultWord(4);
    PC := 1682;
    D.Enter(25,D.Frame^);
    Exit;
  B1682:
    D.ReturnFrame();
    Exit;
  B1683:
    D.ResultWord(0);
    PC := 1685;
    D.Enter(11,D.Frame^);
    Exit;
  B1685:
    D.ResultWord(5);
    PC := 1688;
    D.Enter(25,D.Frame^);
    Exit;
  B1688:
    D.ReturnFrame();
    Exit;
  B1689:
    D.ResultWord(0);
    PC := 1691;
    D.Enter(8,D.Frame^);
    Exit;
  B1691:
    D.ResultWord(1);
    PC := 1694;
    D.Enter(25,D.Frame^);
    Exit;
  B1694:
    D.ReturnFrame();
    Exit;
  B1695:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1697;
    D.Enter(12,D.Frame^);
    Exit;
  B1697:
    D.ResultWord(6);
    PC := 1700;
    D.Enter(25,D.Frame^);
    Exit;
  B1700:
    D.ReturnFrame();
    Exit;
  B1701:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(10)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) * (v4));
    D.Words[D.Global(12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(10)] := v6;
    D.ReturnFrame();
    Exit;
  B1710:
    v1 := D.Words[D.Global(24)];
    if v1=0 then begin D.Step(1725); goto B1725 end else begin D.Step(1714); goto B1714 end;
  B1714:
    D.ResultWord(1);
    PC := 1716;
    D.Enter(4,D.Frame^);
    Exit;
  B1716:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1725); goto B1725 end else begin D.Step(1722); goto B1722 end;
  B1722:
    D.ResultWord(8);
    PC := 1725;
    D.Enter(24,D.Frame^);
    Exit;
  B1725:
    v1 := D.Global(13);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1729;
    D.Enter(13,D.Frame^);
    Exit;
  B1729:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Inc(D.Words[D.Check(v3)],v2);
    D.ReturnFrame();
    Exit;
  B1732:
    v1 := D.Words[D.Global(24)];
    if v1=0 then begin D.Step(1747); goto B1747 end else begin D.Step(1736); goto B1736 end;
  B1736:
    D.ResultWord(2);
    PC := 1738;
    D.Enter(3,D.Frame^);
    Exit;
  B1738:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1747); goto B1747 end else begin D.Step(1744); goto B1744 end;
  B1744:
    D.ResultWord(9);
    PC := 1747;
    D.Enter(24,D.Frame^);
    Exit;
  B1747:
    v1 := D.Global(13);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1751;
    D.Enter(13,D.Frame^);
    Exit;
  B1751:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Dec(D.Words[D.Check(v3)],v2);
    D.ReturnFrame();
    Exit;
  B1754:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1756;
    D.Enter(6,D.Frame^);
    Exit;
  B1756:
    D.ResultWord(0);
    PC := 1759;
    D.Enter(25,D.Frame^);
    Exit;
  B1759:
    D.ReturnFrame();
    Exit;
  B1760:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(18)] := v1;
    D.ReturnFrame();
    Exit;
  B1764:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(16)] := v1;
    D.ReturnFrame();
    Exit;
  B1768:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(17)] := v1;
    D.ReturnFrame();
    Exit;
  B1772:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(11)] := v1;
    D.ReturnFrame();
    Exit;
  B1775:
    v1 := D.Words[D.Global(24)];
    if v1=0 then begin D.Step(1859); goto B1859 end else begin D.Step(1779); goto B1779 end;
  B1779:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1781;
    D.Enter(5,D.Frame^);
    Exit;
  B1781:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1859); goto B1859 end else begin D.Step(1787); goto B1787 end;
  B1787:
    D.ResultWord(7);
    PC := 1790;
    D.Enter(24,D.Frame^);
    Exit;
  B1790:
    D.ReturnFrame();
    Exit;
  B1791:
    PC := 1793;
    D.Enter(29,D.Frame^);
    Exit;
  B1793:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1797:
    PC := 1799;
    D.Enter(29,D.Frame^);
    Exit;
  B1799:
    D.ReturnFrame();
    Exit;
  B1800:
    PC := 1802;
    D.Enter(30,D.Frame^);
    Exit;
  B1802:
    D.ReturnFrame();
    Exit;
  B1803:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v4)];
    D.Words[D.Global(23)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  B1816:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(1826); goto B1826 end else begin D.Step(1821); goto B1821 end;
  B1821:
    D.ResultWord(18);
    PC := 1825;
    D.Enter(24,D.Frame^);
    Exit;
  B1825:
    D.ReturnFrame();
    Exit;
  B1826:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := KronosDivide(v2,3,kdDiv);
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := KronosDivide(v5,3,kdMod);
    if (v6<0) or (v6>2) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    D.ResultWord(v7);
    PC := 1841;
    D.Enter(31,D.Frame^);
    Exit;
  B1841:
    D.ReturnFrame();
    Exit;
  B1842:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1846;
    D.Enter(32,D.Frame^);
    Exit;
  B1846:
    D.ReturnFrame();
    Exit;
  B1847:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 1850;
    D.Enter(31,D.Frame^);
    Exit;
  B1850:
    D.ReturnFrame();
    Exit;
  B1851:
    v1 := D.Argument();
    begin D.Step(1852); goto B1852 end;
  B1852:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 1856;
    D.Enter(31,D.Frame^);
    Exit;
  B1856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1859); goto B1859 end;
  B1859:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B1860, B1868, B1875, B1884, B1885, B1894;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1860: goto B1860;
      1868: goto B1868;
      1875: goto B1875;
      1884: goto B1884;
      1885: goto B1885;
      1894: goto B1894;
    else D.Trap('invalid continuation') end;
  B1860:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(24)];
    if v3=0 then begin D.Step(1894); goto B1894 end else begin D.Step(1868); goto B1868 end;
  B1868:
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    if v2=0 then begin D.Step(1885); goto B1885 end else begin D.Step(1875); goto B1875 end;
  B1875:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1884;
    D.Invoke(D.Target(4),6);
    Exit;
  B1884:
    D.ReturnFrame();
    Exit;
  B1885:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1894;
    D.Invoke(D.Target(8),4);
    Exit;
  B1894:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B1895, B1904, B1906, B1907, B1909, B1920, B1925, B1935, B1940, B1946, B1952, B1956, B1961, B1966, B1972, B1974, B1978, B1980;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1895: goto B1895;
      1904: goto B1904;
      1906: goto B1906;
      1907: goto B1907;
      1909: goto B1909;
      1920: goto B1920;
      1925: goto B1925;
      1935: goto B1935;
      1940: goto B1940;
      1946: goto B1946;
      1952: goto B1952;
      1956: goto B1956;
      1961: goto B1961;
      1966: goto B1966;
      1972: goto B1972;
      1974: goto B1974;
      1978: goto B1978;
      1980: goto B1980;
    else D.Trap('invalid continuation') end;
  B1895:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1907); goto B1907 end else begin D.Step(1904); goto B1904 end;
  B1904:
    PC := 1906;
    D.Enter(26,D.Frame^);
    Exit;
  B1906:
    D.ReturnFrame();
    Exit;
  B1907:
    PC := 1909;
    D.Enter(33,D.Frame^);
    Exit;
  B1909:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(27)];
    v2 := 64 and (v1);
    if v2=0 then begin D.Step(1974); goto B1974 end else begin D.Step(1920); goto B1920 end;
  B1920:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1961); goto B1961 end else begin D.Step(1925); goto B1925 end;
  B1925:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Global(23)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1956); goto B1956 end else begin D.Step(1935); goto B1935 end;
  B1935:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1946); goto B1946 end else begin D.Step(1940); goto B1940 end;
  B1940:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) - (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1946;
    D.Enter(36,D.Frame^);
    Exit;
  B1946:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1952;
    D.Enter(34,D.Frame^);
    Exit;
  B1952:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1956); goto B1956 end;
  B1956:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1920); goto B1920 end;
  B1961:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1978); goto B1978 end else begin D.Step(1966); goto B1966 end;
  B1966:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) - (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1972;
    D.Enter(36,D.Frame^);
    Exit;
  B1972:
    begin D.Step(1978); goto B1978 end;
  B1974:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 1978;
    D.Enter(36,D.Frame^);
    Exit;
  B1978:
    PC := 1980;
    D.Enter(26,D.Frame^);
    Exit;
  B1980:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B1981, B1994, B1999, B2009, B2014, B2016, B2021, B2026, B2036, B2054, B2059, B2065, B2072;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1981: goto B1981;
      1994: goto B1994;
      1999: goto B1999;
      2009: goto B2009;
      2014: goto B2014;
      2016: goto B2016;
      2021: goto B2021;
      2026: goto B2026;
      2036: goto B2036;
      2054: goto B2054;
      2059: goto B2059;
      2065: goto B2065;
      2072: goto B2072;
    else D.Trap('invalid continuation') end;
  B1981:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+13)] := v3;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1994); goto B1994 end;
  B1994:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2014); goto B2014 end else begin D.Step(1999); goto B1999 end;
  B1999:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(2014); goto B2014 end else begin D.Step(2009); goto B2009 end;
  B2009:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1994); goto B1994 end;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(2016); goto B2016 end;
  B2016:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2054); goto B2054 end else begin D.Step(2021); goto B2021 end;
  B2021:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2054); goto B2054 end else begin D.Step(2026); goto B2026 end;
  B2026:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    if v5=0 then begin D.Step(2054); goto B2054 end else begin D.Step(2036); goto B2036 end;
  B2036:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(2016); goto B2016 end;
  B2054:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2065); goto B2065 end else begin D.Step(2059); goto B2059 end;
  B2059:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(2065); goto B2065 end;
  B2065:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2072;
    D.Invoke(D.Target(7),7);
    Exit;
  B2072:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B2073, B2093, B2101, B2105, B2113, B2117, B2122, B2125, B2126, B2129, B2130, B2148, B2153, B2163, B2173, B2178, B2183, B2186, B2187, B2196, B2201, B2206, B2215, B2235, B2240, B2248, B2253, B2256, B2257, B2262, B2274;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2073: goto B2073;
      2093: goto B2093;
      2101: goto B2101;
      2105: goto B2105;
      2113: goto B2113;
      2117: goto B2117;
      2122: goto B2122;
      2125: goto B2125;
      2126: goto B2126;
      2129: goto B2129;
      2130: goto B2130;
      2148: goto B2148;
      2153: goto B2153;
      2163: goto B2163;
      2173: goto B2173;
      2178: goto B2178;
      2183: goto B2183;
      2186: goto B2186;
      2187: goto B2187;
      2196: goto B2196;
      2201: goto B2201;
      2206: goto B2206;
      2215: goto B2215;
      2235: goto B2235;
      2240: goto B2240;
      2248: goto B2248;
      2253: goto B2253;
      2256: goto B2256;
      2257: goto B2257;
      2262: goto B2262;
      2274: goto B2274;
    else D.Trap('invalid continuation') end;
  B2073:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Reserve(65);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(65);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(256);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2093;
    D.Enter(37,D.Frame^);
    Exit;
  B2093:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 48);
    if v3=0 then begin D.Step(2105); goto B2105 end else begin D.Step(2101); goto B2101 end;
  B2101:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(2130); goto B2130 end;
  B2105:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 49);
    if v3=0 then begin D.Step(2117); goto B2117 end else begin D.Step(2113); goto B2113 end;
  B2113:
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(2130); goto B2130 end;
  B2117:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2126); goto B2126 end else begin D.Step(2122); goto B2122 end;
  B2122:
    D.ResultWord(3);
    PC := 2125;
    D.Enter(24,D.Frame^);
    Exit;
  B2125:
    D.ReturnFrame();
    Exit;
  B2126:
    D.ResultWord(4);
    PC := 2129;
    D.Enter(24,D.Frame^);
    Exit;
  B2129:
    D.ReturnFrame();
    Exit;
  B2130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 256;
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Pool()+290;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    begin D.Step(2148); goto B2148 end;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2178); goto B2178 end else begin D.Step(2153); goto B2153 end;
  B2153:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 39);
    if v5=0 then begin D.Step(2178); goto B2178 end else begin D.Step(2163); goto B2163 end;
  B2163:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 34);
    if v5=0 then begin D.Step(2178); goto B2178 end else begin D.Step(2173); goto B2173 end;
  B2173:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2148); goto B2148 end;
  B2178:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2187); goto B2187 end else begin D.Step(2183); goto B2183 end;
  B2183:
    D.ResultWord(5);
    PC := 2186;
    D.Enter(24,D.Frame^);
    Exit;
  B2186:
    D.ReturnFrame();
    Exit;
  B2187:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+15)] := v4;
    v5 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(2196); goto B2196 end;
  B2196:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2235); goto B2235 end else begin D.Step(2201); goto B2201 end;
  B2201:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2235); goto B2235 end else begin D.Step(2206); goto B2206 end;
  B2206:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(2235); goto B2235 end else begin D.Step(2215); goto B2215 end;
  B2215:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>256) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(2196); goto B2196 end;
  B2235:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2248); goto B2248 end else begin D.Step(2240); goto B2240 end;
  B2240:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>256) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(2248); goto B2248 end;
  B2248:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2257); goto B2257 end else begin D.Step(2253); goto B2253 end;
  B2253:
    D.ResultWord(6);
    PC := 2256;
    D.Enter(24,D.Frame^);
    Exit;
  B2256:
    D.ReturnFrame();
    Exit;
  B2257:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2274); goto B2274 end else begin D.Step(2262); goto B2262 end;
  B2262:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>1) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*65);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v3,v4,65);
    D.ReturnFrame();
    Exit;
  B2274:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>1) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*65);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v3,v4,65);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B2286, B2309, B2311, B2320, B2328, B2331, B2336, B2338, B2340, B2342, B2350, B2356, B2358, B2366, B2372, B2374;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2286: goto B2286;
      2309: goto B2309;
      2311: goto B2311;
      2320: goto B2320;
      2328: goto B2328;
      2331: goto B2331;
      2336: goto B2336;
      2338: goto B2338;
      2340: goto B2340;
      2342: goto B2342;
      2350: goto B2350;
      2356: goto B2356;
      2358: goto B2358;
      2366: goto B2366;
      2372: goto B2372;
      2374: goto B2374;
    else D.Trap('invalid continuation') end;
  B2286:
    D.Reserve(4);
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
    v8 := D.Reserve(65);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if (0<0) or (0>v10) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v9,0)];
    v12 := Ord(v11 <> 46);
    if v12=0 then begin D.Step(2311); goto B2311 end else begin D.Step(2309); goto B2309 end;
  B2309:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2311:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2320;
    D.Enter(37,D.Frame^);
    Exit;
  B2320:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+291;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2342); goto B2342 end else begin D.Step(2328); goto B2328 end;
  B2328:
    v1 := D.Words[D.Global(13)];
    if v1=0 then begin D.Step(2340); goto B2340 end else begin D.Step(2331); goto B2331 end;
  B2331:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2340); goto B2340 end else begin D.Step(2336); goto B2336 end;
  B2336:
    PC := 2338;
    D.Enter(26,D.Frame^);
    Exit;
  B2338:
    begin D.Step(2331); goto B2331 end;
  B2340:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2342:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+293;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2358); goto B2358 end else begin D.Step(2350); goto B2350 end;
  B2350:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 2356;
    D.Enter(38,D.Frame^);
    Exit;
  B2356:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2358:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+295;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2374); goto B2374 end else begin D.Step(2366); goto B2366 end;
  B2366:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 2372;
    D.Enter(38,D.Frame^);
    Exit;
  B2372:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2374:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B2376, B2388, B2391, B2395, B2397, B2406;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2376: goto B2376;
      2388: goto B2388;
      2391: goto B2391;
      2395: goto B2395;
      2397: goto B2397;
      2406: goto B2406;
    else D.Trap('invalid continuation') end;
  B2376:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2388;
    D.Invoke(D.Target(7),1);
    Exit;
  B2388:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2391;
    D.Enter(35,D.Frame^);
    Exit;
  B2391:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(2395); goto B2395 end;
  B2395:
    PC := 2397;
    D.Enter(26,D.Frame^);
    Exit;
  B2397:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2395); goto B2395 end else begin D.Step(2406); goto B2406 end;
  B2406:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B2407, B2415, B2417, B2426, B2434, B2437;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2407: goto B2407;
      2415: goto B2415;
      2417: goto B2417;
      2426: goto B2426;
      2434: goto B2434;
      2437: goto B2437;
    else D.Trap('invalid continuation') end;
  B2407:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(2415); goto B2415 end;
  B2415:
    PC := 2417;
    D.Enter(26,D.Frame^);
    Exit;
  B2417:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2415); goto B2415 end else begin D.Step(2426); goto B2426 end;
  B2426:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2434;
    D.Invoke(D.Target(7),1);
    Exit;
  B2434:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2437;
    D.Enter(35,D.Frame^);
    Exit;
  B2437:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B2438, B2465, B2482, B2486, B2511, B2514, B2538, B2541, B2574, B2577, B2586, B2587, B2594, B2612, B2646, B2649, B2656, B2674, B2708, B2711, B2712, B2719;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2438: goto B2438;
      2465: goto B2465;
      2482: goto B2482;
      2486: goto B2486;
      2511: goto B2511;
      2514: goto B2514;
      2538: goto B2538;
      2541: goto B2541;
      2574: goto B2574;
      2577: goto B2577;
      2586: goto B2586;
      2587: goto B2587;
      2594: goto B2594;
      2612: goto B2612;
      2646: goto B2646;
      2649: goto B2649;
      2656: goto B2656;
      2674: goto B2674;
      2708: goto B2708;
      2711: goto B2711;
      2712: goto B2712;
      2719: goto B2719;
    else D.Trap('invalid continuation') end;
  B2438:
    D.SaveValues();
    D.Reserve(9);
    v1 := D.Pool()+310;
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 div 4+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v2,v4);
    v6 := D.Reserve(65);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Pool()+297;
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2465;
    D.Invoke(D.Target(7),1);
    Exit;
  B2465:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    v7 := LongInt(Int64(v6) - (68));
    v8 := Ord((v7>=0) and (v7<=52));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(2711); goto B2711 end else begin D.Step(2482); goto B2482 end;
  B2482:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2486:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2511;
    D.Invoke(D.Target(7),5);
    Exit;
  B2511:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B2514:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2538;
    D.Invoke(D.Target(7),5);
    Exit;
  B2538:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B2541:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(115);
    v4 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := D.Reserve(2);
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+17)];
    v11 := D.Pool()+298;
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 2574;
    D.Invoke(D.Target(7),5);
    Exit;
  B2574:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B2577:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Pool()+299;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(10);
    PC := 2586;
    D.Invoke(D.Target(7),2);
    Exit;
  B2586:
    D.ReturnFrame();
    Exit;
  B2587:
    v1 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2594;
    D.Invoke(D.Target(6),1);
    Exit;
  B2594:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Check(D.Frame^+9);
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+1)] := v4;
    v6 := D.Check(D.Frame^+10);
    v7 := D.Check(D.Frame^+11);
    v8 := D.Check(D.Frame^+12);
    v9 := D.Check(D.Frame^+13);
    v10 := D.Check(D.Frame^+14);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2612;
    D.Invoke(D.Target(6),9);
    Exit;
  B2612:
    D.Release(2);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+302;
    D.ResultWord(v5);
    D.ResultWord(12);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+2)] := v9;
    D.RestoreValues(v6);
    D.ResultWord(2);
    PC := 2646;
    D.Invoke(D.Target(7),5);
    Exit;
  B2646:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  B2649:
    v1 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2656;
    D.Invoke(D.Target(6),1);
    Exit;
  B2656:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Check(D.Frame^+9);
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+1)] := v4;
    v6 := D.Check(D.Frame^+10);
    v7 := D.Check(D.Frame^+11);
    v8 := D.Check(D.Frame^+12);
    v9 := D.Check(D.Frame^+13);
    v10 := D.Check(D.Frame^+14);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2674;
    D.Invoke(D.Target(6),9);
    Exit;
  B2674:
    D.Release(2);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+306;
    D.ResultWord(v5);
    D.ResultWord(14);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v6)+2)] := v9;
    D.RestoreValues(v6);
    D.ResultWord(2);
    PC := 2708;
    D.Invoke(D.Target(7),5);
    Exit;
  B2708:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  B2711:
    v1 := D.Argument();
    begin D.Step(2712); goto B2712 end;
  B2712:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2719;
    D.Invoke(D.Target(7),2);
    Exit;
  B2719:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B2720, B2743, B2748, B2750, B2752, B2757, B2770, B2781, B2790, B2797, B2805, B2810, B2822, B2844, B2863, B2869, B2880, B2907, B2916, B2918, B2939, B2944, B2961, B2966, B2972, B2974, B2980, B2982, B2985, B2993;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2720: goto B2720;
      2743: goto B2743;
      2748: goto B2748;
      2750: goto B2750;
      2752: goto B2752;
      2757: goto B2757;
      2770: goto B2770;
      2781: goto B2781;
      2790: goto B2790;
      2797: goto B2797;
      2805: goto B2805;
      2810: goto B2810;
      2822: goto B2822;
      2844: goto B2844;
      2863: goto B2863;
      2869: goto B2869;
      2880: goto B2880;
      2907: goto B2907;
      2916: goto B2916;
      2918: goto B2918;
      2939: goto B2939;
      2944: goto B2944;
      2961: goto B2961;
      2966: goto B2966;
      2972: goto B2972;
      2974: goto B2974;
      2980: goto B2980;
      2982: goto B2982;
      2985: goto B2985;
      2993: goto B2993;
    else D.Trap('invalid continuation') end;
  B2720:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(65);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(65);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(65);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v5 := D.Words[D.Global(18)];
    v6 := v5 and (1);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2748); goto B2748 end end else begin D.Step(2743); goto B2743 end;
  B2743:
    v1 := D.Words[D.Global(27)];
    v2 := 16 and (v1);
    D.ResultWord(v2);
    begin D.Step(2748); goto B2748 end;
  B2748:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2752); goto B2752 end else begin D.Step(2750); goto B2750 end;
  B2750:
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(2752); goto B2752 end;
  B2752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2770); goto B2770 end else begin D.Step(2757); goto B2757 end;
  B2757:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*65);
    D.ForwardWords(v1,v4,65);
    begin D.Step(2781); goto B2781 end;
  B2770:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*65);
    D.ForwardWords(v1,v4,65);
    begin D.Step(2781); goto B2781 end;
  B2781:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 2790;
    D.Invoke(D.Target(7),1);
    Exit;
  B2790:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+363;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(2797); goto B2797 end;
  B2797:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+364;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(2805); goto B2805 end;
  B2805:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2844); goto B2844 end else begin D.Step(2810); goto B2810 end;
  B2810:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>256) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 37);
    if v4=0 then begin D.Step(2844); goto B2844 end else begin D.Step(2822); goto B2822 end;
  B2822:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>256) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>256) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(2805); goto B2805 end;
  B2844:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>256) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(256);
    D.ResultWord(v4);
    D.ResultWord(256);
    PC := 2863;
    D.Invoke(D.Target(7),2);
    Exit;
  B2863:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2944); goto B2944 end else begin D.Step(2869); goto B2869 end;
  B2869:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+365;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v4 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v4)],1);
    begin D.Step(2880); goto B2880 end;
  B2880:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>256) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>256) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v6);
    v7 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := Ord(v8 >= v10);
    if v11<>0 then begin D.ResultWord(1); begin D.Step(2916); goto B2916 end end else begin D.Step(2907); goto B2907 end;
  B2907:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>256) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 2916;
    D.Enter(21,D.Frame^);
    Exit;
  B2916:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2880); goto B2880 end else begin D.Step(2918); goto B2918 end;
  B2918:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>256) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(256);
    D.ResultWord(v5);
    D.ResultWord(256);
    PC := 2939;
    D.Enter(42,D.Frame^);
    Exit;
  B2939:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2797); goto B2797 end else begin D.Step(2944); goto B2944 end;
  B2944:
    v1 := D.Words[D.Global(27)];
    v2 := 64 and (v1);
    v3 := Ord(v2 <> 0);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Global(27)];
    v5 := v4 or (64);
    D.Words[D.Global(27)] := v5;
    PC := 2961;
    D.Enter(30,D.Frame^);
    Exit;
  B2961:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2974); goto B2974 end else begin D.Step(2966); goto B2966 end;
  B2966:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 2972;
    D.Enter(40,D.Frame^);
    Exit;
  B2972:
    begin D.Step(2980); goto B2980 end;
  B2974:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 2980;
    D.Enter(41,D.Frame^);
    Exit;
  B2980:
    PC := 2982;
    D.Enter(29,D.Frame^);
    Exit;
  B2982:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2993); goto B2993 end else begin D.Step(2985); goto B2985 end;
  B2985:
    v1 := D.Words[D.Global(27)];
    v2 := v1 or (64);
    D.Words[D.Global(27)] := v2;
    D.ReturnFrame();
    Exit;
  B2993:
    v1 := D.Words[D.Global(27)];
    v2 := v1 and not (64);
    D.Words[D.Global(27)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B3001, B3016, B3020, B3031, B3037, B3046;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3001: goto B3001;
      3016: goto B3016;
      3020: goto B3020;
      3031: goto B3031;
      3037: goto B3037;
      3046: goto B3046;
    else D.Trap('invalid continuation') end;
  B3001:
    D.Reserve(1);
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Global(30)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := Ord(v3 > 4096);
    if v4=0 then begin D.Step(3020); goto B3020 end else begin D.Step(3016); goto B3016 end;
  B3016:
    D.Words[D.Check(D.Frame^+4)] := 4096;
    begin D.Step(3020); goto B3020 end;
  B3020:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Global(29)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1023);
    D.ResultWord(v3);
    PC := 3031;
    D.Invoke(D.Target(2),34);
    Exit;
  B3031:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3046); goto B3046 end else begin D.Step(3037); goto B3037 end;
  B3037:
    v1 := D.ExternalWord(D.Target(2),9);
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(256);
    PC := 3046;
    D.Enter(23,D.Frame^);
    Exit;
  B3046:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B3047, B3058, B3062;
  var v1: LongInt;
  begin
    case PC of
      3047: goto B3047;
      3058: goto B3058;
      3062: goto B3062;
    else D.Trap('invalid continuation') end;
  B3047:
    D.Words[D.Global(31)] := 0;
    D.Words[D.Global(30)] := 0;
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    PC := 3058;
    D.Invoke(D.Target(2),18);
    Exit;
  B3058:
    v1 := D.Argument();
    D.Words[D.Global(32)] := v1;
    PC := 3062;
    D.Enter(44,D.Frame^);
    Exit;
  B3062:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B3063, B3080, B3093, B3099, B3108, B3110;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3063: goto B3063;
      3080: goto B3080;
      3093: goto B3093;
      3099: goto B3099;
      3108: goto B3108;
      3110: goto B3110;
    else D.Trap('invalid continuation') end;
  B3063:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := SarLongInt(v2,12 and 31);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(30)];
    v5 := SarLongInt(v4,12 and 31);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(3110); goto B3110 end else begin D.Step(3080); goto B3080 end;
  B3080:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    D.Words[D.Global(30)] := v2;
    v3 := D.Words[D.Global(28)];
    v4 := D.Words[D.Global(30)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 3093;
    D.Invoke(D.Target(2),16);
    Exit;
  B3093:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3108); goto B3108 end else begin D.Step(3099); goto B3099 end;
  B3099:
    v1 := D.ExternalWord(D.Target(2),9);
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(256);
    PC := 3108;
    D.Enter(23,D.Frame^);
    Exit;
  B3108:
    PC := 3110;
    D.Enter(44,D.Frame^);
    Exit;
  B3110:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(30)] := v1;
    v2 := v1 and (4095);
    D.Words[D.Global(31)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B3121, B3136, B3144, B3151, B3175, B3177, B3180, B3186, B3191, B3193, B3196, B3201, B3209, B3222, B3236, B3238, B3243, B3254;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3121: goto B3121;
      3136: goto B3136;
      3144: goto B3144;
      3151: goto B3151;
      3175: goto B3175;
      3177: goto B3177;
      3180: goto B3180;
      3186: goto B3186;
      3191: goto B3191;
      3193: goto B3193;
      3196: goto B3196;
      3201: goto B3201;
      3209: goto B3209;
      3222: goto B3222;
      3236: goto B3236;
      3238: goto B3238;
      3243: goto B3243;
      3254: goto B3254;
    else D.Trap('invalid continuation') end;
  B3121:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Global(30)];
    v6 := D.Words[D.Global(32)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(3144); goto B3144 end else begin D.Step(3136); goto B3136 end;
  B3136:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3144:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 >= v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3254); goto B3254 end else begin D.Step(3151); goto B3151 end;
  B3151:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Global(31)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Global(31);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Global(30);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(31)];
    v7 := Ord(v6 > 4095);
    if v7=0 then begin D.Step(3180); goto B3180 end else begin D.Step(3175); goto B3175 end;
  B3175:
    PC := 3177;
    D.Enter(44,D.Frame^);
    Exit;
  B3177:
    D.Words[D.Global(31)] := 0;
    begin D.Step(3180); goto B3180 end;
  B3180:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 30);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3193); goto B3193 end end else begin D.Step(3186); goto B3186 end;
  B3186:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 10);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3193); goto B3193 end end else begin D.Step(3191); goto B3191 end;
  B3191:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(3193); goto B3193 end;
  B3193:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3254); goto B3254 end else begin D.Step(3196); goto B3196 end;
  B3196:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(3243); goto B3243 end else begin D.Step(3201); goto B3201 end;
  B3201:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(32)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3254); goto B3254 end else begin D.Step(3209); goto B3209 end;
  B3209:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Global(31)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(3254); goto B3254 end else begin D.Step(3222); goto B3222 end;
  B3222:
    v1 := D.Global(31);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(30);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v3 > 4095);
    if v4=0 then begin D.Step(3254); goto B3254 end else begin D.Step(3236); goto B3236 end;
  B3236:
    PC := 3238;
    D.Enter(44,D.Frame^);
    Exit;
  B3238:
    D.Words[D.Global(31)] := 0;
    begin D.Step(3254); goto B3254 end;
  B3243:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(3144); goto B3144 end;
  B3254:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    v5 := D.Global(22);
    Inc(D.Words[D.Check(v5)],1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B3266, B3279, B3283, B3288, B3299, B3313, B3321, B3345, B3349, B3351, B3357, B3367, B3371, B3373, B3377;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3266: goto B3266;
      3279: goto B3279;
      3283: goto B3283;
      3288: goto B3288;
      3299: goto B3299;
      3313: goto B3313;
      3321: goto B3321;
      3345: goto B3345;
      3349: goto B3349;
      3351: goto B3351;
      3357: goto B3357;
      3367: goto B3367;
      3371: goto B3371;
      3373: goto B3373;
      3377: goto B3377;
    else D.Trap('invalid continuation') end;
  B3266:
    D.Reserve(1);
    v1 := D.Pool()+366;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3279;
    D.Invoke(D.Target(4),5);
    Exit;
  B3279:
    D.ResultWord(0);
    PC := 3283;
    D.Invoke(D.Target(4),13);
    Exit;
  B3283:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 3288;
    D.Invoke(D.Target(5),1);
    Exit;
  B3288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2 = 89);
    if v3=0 then begin D.Step(3351); goto B3351 end else begin D.Step(3299); goto B3299 end;
  B3299:
    v1 := D.Global(18);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(19);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(26)];
    v4 := D.Words[D.Check(Int64(v3)+(260))];
    D.ResultWord(v4);
    PC := 3313;
    D.Enter(46,D.Frame^);
    Exit;
  B3313:
    v1 := D.Words[D.Global(26)];
    v2 := LongInt(Int64(v1) + (261));
    D.ResultWord(v2);
    PC := 3321;
    D.Enter(28,D.Frame^);
    Exit;
  B3321:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(26)];
    D.ForwardWords(v1,v2,130);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(26)];
    v5 := D.Check(Int64(v4)+130);
    D.ForwardWords(v3,v5,130);
    v6 := D.Pool()+372;
    v7 := -(1);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 3345;
    D.Invoke(D.Target(4),5);
    Exit;
  B3345:
    D.ResultWord(0);
    PC := 3349;
    D.Invoke(D.Target(4),13);
    Exit;
  B3349:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3351:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 78);
    if v2=0 then begin D.Step(3373); goto B3373 end else begin D.Step(3357); goto B3357 end;
  B3357:
    v1 := D.Pool()+373;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3367;
    D.Invoke(D.Target(4),5);
    Exit;
  B3367:
    D.ResultWord(0);
    PC := 3371;
    D.Invoke(D.Target(4),13);
    Exit;
  B3371:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3373:
    D.ResultWord(1);
    PC := 3377;
    D.Invoke(D.Target(5),7);
    Exit;
  B3377:
    begin D.Step(3283); goto B3283 end;
  end;
  procedure Routine49;
  label B3379, B3394, B3400, B3401, B3415, B3417, B3422, B3432, B3435, B3437, B3440, B3442, B3444, B3445, B3459, B3463, B3468, B3473, B3476, B3478, B3486, B3490, B3492, B3500, B3503, B3505, B3513, B3518, B3521, B3530, B3532, B3533, B3537, B3539, B3549, B3553;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3379: goto B3379;
      3394: goto B3394;
      3400: goto B3400;
      3401: goto B3401;
      3415: goto B3415;
      3417: goto B3417;
      3422: goto B3422;
      3432: goto B3432;
      3435: goto B3435;
      3437: goto B3437;
      3440: goto B3440;
      3442: goto B3442;
      3444: goto B3444;
      3445: goto B3445;
      3459: goto B3459;
      3463: goto B3463;
      3468: goto B3468;
      3473: goto B3473;
      3476: goto B3476;
      3478: goto B3478;
      3486: goto B3486;
      3490: goto B3490;
      3492: goto B3492;
      3500: goto B3500;
      3503: goto B3503;
      3505: goto B3505;
      3513: goto B3513;
      3518: goto B3518;
      3521: goto B3521;
      3530: goto B3530;
      3532: goto B3532;
      3533: goto B3533;
      3537: goto B3537;
      3539: goto B3539;
      3549: goto B3549;
      3553: goto B3553;
    else D.Trap('invalid continuation') end;
  B3379:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+381;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(27)];
    v4 := 128 and (v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3401); goto B3401 end else begin D.Step(3394); goto B3394 end;
  B3394:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3400;
    D.Invoke(D.Target(6),7);
    Exit;
  B3400:
    D.ReturnFrame();
    Exit;
  B3401:
    v1 := D.Pool()+374;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(18)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3415;
    D.Invoke(D.Target(4),5);
    Exit;
  B3415:
    D.Release(1);
    begin D.Step(3417); goto B3417 end;
  B3417:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 3422;
    D.Invoke(D.Target(5),1);
    Exit;
  B3422:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and not (32);
    v3 := Ord((v2>=0) and (v2<=129));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(3532); goto B3532 end else begin D.Step(3432); goto B3432 end;
  B3432:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3435:
    begin D.Step(3417); goto B3417 end;
  B3437:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3417); goto B3417 end else begin D.Step(3440); goto B3440 end;
  B3440:
    PC := 3442;
    D.Enter(48,D.Frame^);
    Exit;
  B3442:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3445); goto B3445 end else begin D.Step(3444); goto B3444 end;
  B3444:
    D.ReturnFrame();
    Exit;
  B3445:
    v1 := D.Pool()+374;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(18)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3459;
    D.Invoke(D.Target(4),5);
    Exit;
  B3459:
    D.Release(1);
    begin D.Step(3417); goto B3417 end;
  B3463:
    D.Words[D.Global(24)] := 1;
    begin D.Step(3539); goto B3539 end;
  B3468:
    D.Words[D.Global(24)] := 0;
    begin D.Step(3539); goto B3539 end;
  B3473:
    D.Finished^ := True;
    Exit;
  B3476:
    begin D.Step(3417); goto B3417 end;
  B3478:
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3417); goto B3417 end else begin D.Step(3486); goto B3486 end;
  B3486:
    D.ResultWord(1);
    PC := 3490;
    D.Invoke(D.Target(8),15);
    Exit;
  B3490:
    begin D.Step(3417); goto B3417 end;
  B3492:
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3417); goto B3417 end else begin D.Step(3500); goto B3500 end;
  B3500:
    PC := 3503;
    D.Invoke(D.Target(8),3);
    Exit;
  B3503:
    begin D.Step(3417); goto B3417 end;
  B3505:
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3417); goto B3417 end else begin D.Step(3513); goto B3513 end;
  B3513:
    D.Words[D.Check(D.Frame^+5)] := 1;
    D.Words[D.Check(D.Frame^+8)] := 18;
    begin D.Step(3518); goto B3518 end;
  B3518:
    PC := 3521;
    D.Invoke(D.Target(8),3);
    Exit;
  B3521:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3518); goto B3518 end else begin D.Step(3530); goto B3530 end;
  B3530:
    begin D.Step(3417); goto B3417 end;
  B3532:
    v1 := D.Argument();
    begin D.Step(3533); goto B3533 end;
  B3533:
    D.ResultWord(1);
    PC := 3537;
    D.Invoke(D.Target(5),7);
    Exit;
  B3537:
    begin D.Step(3417); goto B3417 end;
  B3539:
    v1 := D.Pool()+380;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3549;
    D.Invoke(D.Target(4),5);
    Exit;
  B3549:
    D.ResultWord(0);
    PC := 3553;
    D.Invoke(D.Target(4),13);
    Exit;
  B3553:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B3554, B3561, B3564, B3568, B3574, B3577;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3554: goto B3554;
      3561: goto B3561;
      3564: goto B3564;
      3568: goto B3568;
      3574: goto B3574;
      3577: goto B3577;
    else D.Trap('invalid continuation') end;
  B3554:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3561;
    D.Invoke(D.Target(3),5);
    Exit;
  B3561:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3568); goto B3568 end else begin D.Step(3564); goto B3564 end;
  B3564:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B3568:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(3577); goto B3577 end else begin D.Step(3574); goto B3574 end;
  B3574:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(3577); goto B3577 end;
  B3577:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B3578, B3597, B3608, B3618, B3628, B3638, B3648, B3665, B3675, B3685, B3695, B3705, B3716, B3718, B3724, B3731, B3733, B3739, B3746, B3748, B3755, B3762, B3764, B3773, B3780, B3782, B3789, B3796, B3798, B3805, B3812, B3814, B3820, B3827, B3829, B3836, B3838, B3869, B3902, B3933, B3964, B3972, B3976, B3979;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3578: goto B3578;
      3597: goto B3597;
      3608: goto B3608;
      3618: goto B3618;
      3628: goto B3628;
      3638: goto B3638;
      3648: goto B3648;
      3665: goto B3665;
      3675: goto B3675;
      3685: goto B3685;
      3695: goto B3695;
      3705: goto B3705;
      3716: goto B3716;
      3718: goto B3718;
      3724: goto B3724;
      3731: goto B3731;
      3733: goto B3733;
      3739: goto B3739;
      3746: goto B3746;
      3748: goto B3748;
      3755: goto B3755;
      3762: goto B3762;
      3764: goto B3764;
      3773: goto B3773;
      3780: goto B3780;
      3782: goto B3782;
      3789: goto B3789;
      3796: goto B3796;
      3798: goto B3798;
      3805: goto B3805;
      3812: goto B3812;
      3814: goto B3814;
      3820: goto B3820;
      3827: goto B3827;
      3829: goto B3829;
      3836: goto B3836;
      3838: goto B3838;
      3869: goto B3869;
      3902: goto B3902;
      3933: goto B3933;
      3964: goto B3964;
      3972: goto B3972;
      3976: goto B3976;
      3979: goto B3979;
    else D.Trap('invalid continuation') end;
  B3578:
    D.Reserve(2);
    D.Words[D.Global(23)] := 64;
    D.Words[D.Global(9)] := 0;
    v1 := D.Pool()+511;
    v2 := D.Global(15);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(64);
    D.ResultWord(1);
    PC := 3597;
    D.Enter(50,D.Frame^);
    Exit;
  B3597:
    v1 := D.Pool()+513;
    v2 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(59);
    D.ResultWord(1);
    PC := 3608;
    D.Enter(50,D.Frame^);
    Exit;
  B3608:
    v1 := D.Pool()+515;
    v2 := D.Global(11);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 3618;
    D.Enter(50,D.Frame^);
    Exit;
  B3618:
    v1 := D.Pool()+516;
    v2 := D.Global(14);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 3628;
    D.Enter(50,D.Frame^);
    Exit;
  B3628:
    v1 := D.Pool()+517;
    v2 := D.Global(18);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 3638;
    D.Enter(50,D.Frame^);
    Exit;
  B3638:
    v1 := D.Pool()+519;
    v2 := D.Global(19);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 3648;
    D.Enter(50,D.Frame^);
    Exit;
  B3648:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(18)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Global(19)] := v3;
    v4 := D.Pool()+521;
    v5 := D.Global(16);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(v5);
    D.ResultWord(5);
    D.ResultWord(1);
    PC := 3665;
    D.Enter(50,D.Frame^);
    Exit;
  B3665:
    v1 := D.Pool()+522;
    v2 := D.Global(17);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(1);
    PC := 3675;
    D.Enter(50,D.Frame^);
    Exit;
  B3675:
    v1 := D.Pool()+523;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3685;
    D.Enter(50,D.Frame^);
    Exit;
  B3685:
    v1 := D.Pool()+525;
    v2 := D.Global(20);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3695;
    D.Enter(50,D.Frame^);
    Exit;
  B3695:
    v1 := D.Pool()+526;
    v2 := D.Global(21);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3705;
    D.Enter(50,D.Frame^);
    Exit;
  B3705:
    D.Words[D.Global(27)] := 131;
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 3716;
    D.Invoke(D.Target(3),3);
    Exit;
  B3716:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3724); goto B3724 end else begin D.Step(3718); goto B3718 end;
  B3718:
    v1 := D.Words[D.Global(27)];
    v2 := v1 and not (1);
    D.Words[D.Global(27)] := v2;
    begin D.Step(3724); goto B3724 end;
  B3724:
    D.ResultWord(45);
    D.ResultWord(116);
    PC := 3731;
    D.Invoke(D.Target(3),3);
    Exit;
  B3731:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3739); goto B3739 end else begin D.Step(3733); goto B3733 end;
  B3733:
    v1 := D.Words[D.Global(27)];
    v2 := v1 and not (2);
    D.Words[D.Global(27)] := v2;
    begin D.Step(3739); goto B3739 end;
  B3739:
    D.ResultWord(43);
    D.ResultWord(105);
    PC := 3746;
    D.Invoke(D.Target(3),3);
    Exit;
  B3746:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3755); goto B3755 end else begin D.Step(3748); goto B3748 end;
  B3748:
    v1 := D.Words[D.Global(27)];
    v2 := v1 or (64);
    D.Words[D.Global(27)] := v2;
    begin D.Step(3755); goto B3755 end;
  B3755:
    D.ResultWord(43);
    D.ResultWord(114);
    PC := 3762;
    D.Invoke(D.Target(3),3);
    Exit;
  B3762:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3773); goto B3773 end else begin D.Step(3764); goto B3764 end;
  B3764:
    v1 := D.Words[D.Global(27)];
    v2 := v1 or (4);
    v3 := v2 or (16);
    D.Words[D.Global(27)] := v3;
    begin D.Step(3773); goto B3773 end;
  B3773:
    D.ResultWord(45);
    D.ResultWord(113);
    PC := 3780;
    D.Invoke(D.Target(3),3);
    Exit;
  B3780:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3789); goto B3789 end else begin D.Step(3782); goto B3782 end;
  B3782:
    v1 := D.Words[D.Global(27)];
    v2 := v1 and not (128);
    D.Words[D.Global(27)] := v2;
    begin D.Step(3789); goto B3789 end;
  B3789:
    D.ResultWord(43);
    D.ResultWord(111);
    PC := 3796;
    D.Invoke(D.Target(3),3);
    Exit;
  B3796:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3805); goto B3805 end else begin D.Step(3798); goto B3798 end;
  B3798:
    v1 := D.Words[D.Global(27)];
    v2 := v1 or (16);
    D.Words[D.Global(27)] := v2;
    begin D.Step(3805); goto B3805 end;
  B3805:
    D.ResultWord(43);
    D.ResultWord(122);
    PC := 3812;
    D.Invoke(D.Target(3),3);
    Exit;
  B3812:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3820); goto B3820 end else begin D.Step(3814); goto B3814 end;
  B3814:
    v1 := D.Words[D.Global(27)];
    v2 := v1 or (8);
    D.Words[D.Global(27)] := v2;
    begin D.Step(3820); goto B3820 end;
  B3820:
    D.ResultWord(43);
    D.ResultWord(116);
    PC := 3827;
    D.Invoke(D.Target(3),3);
    Exit;
  B3827:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3836); goto B3836 end else begin D.Step(3829); goto B3829 end;
  B3829:
    v1 := D.Words[D.Global(27)];
    v2 := v1 or (32);
    D.Words[D.Global(27)] := v2;
    begin D.Step(3836); goto B3836 end;
  B3836:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3838;
    D.Enter(6,D.Frame^);
    Exit;
  B3838:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(2)];
    v4 := D.Check(Int64(v3)+65);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 256;
    v5 := D.Pool()+528;
    D.ResultWord(v5);
    D.ResultWord(25);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(15)];
    v8 := LongInt(Int64(v7) - (11));
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 3869;
    D.Invoke(D.Target(7),4);
    Exit;
  B3869:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    v4 := D.Check(Int64(v3)+65);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 256;
    v5 := D.Pool()+535;
    D.ResultWord(v5);
    D.ResultWord(25);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(15)];
    v8 := LongInt(Int64(v7) - (10));
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 3902;
    D.Invoke(D.Target(7),4);
    Exit;
  B3902:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 256;
    v4 := D.Pool()+542;
    D.ResultWord(v4);
    D.ResultWord(26);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(15)];
    v7 := LongInt(Int64(v6) - (11));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3933;
    D.Invoke(D.Target(7),4);
    Exit;
  B3933:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 256;
    v4 := D.Pool()+549;
    D.ResultWord(v4);
    D.ResultWord(26);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(15)];
    v7 := LongInt(Int64(v6) - (10));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3964;
    D.Invoke(D.Target(7),4);
    Exit;
  B3964:
    D.Release(3);
    v1 := D.Words[D.Global(27)];
    v2 := 2 and (v1);
    if v2=0 then begin D.Step(3976); goto B3976 end else begin D.Step(3972); goto B3972 end;
  B3972:
    v1 := D.Global(10);
    Dec(D.Words[D.Check(v1)],3);
    begin D.Step(3976); goto B3976 end;
  B3976:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 3979;
    D.Enter(13,D.Frame^);
    Exit;
  B3979:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) * (v2));
    v5 := D.Words[D.Global(11)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := SarLongInt(v6,1 and 31);
    D.Words[D.Global(12)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B3987, B4005, B4012, B4021, B4027, B4035, B4060, B4068, B4072, B4079, B4082, B4092, B4094, B4103, B4109, B4112, B4119, B4122, B4129, B4135, B4143, B4147, B4153, B4156, B4160, B4166, B4175, B4177, B4186, B4188, B4189, B4191, B4204, B4206, B4215, B4222, B4224;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3987: goto B3987;
      4005: goto B4005;
      4012: goto B4012;
      4021: goto B4021;
      4027: goto B4027;
      4035: goto B4035;
      4060: goto B4060;
      4068: goto B4068;
      4072: goto B4072;
      4079: goto B4079;
      4082: goto B4082;
      4092: goto B4092;
      4094: goto B4094;
      4103: goto B4103;
      4109: goto B4109;
      4112: goto B4112;
      4119: goto B4119;
      4122: goto B4122;
      4129: goto B4129;
      4135: goto B4135;
      4143: goto B4143;
      4147: goto B4147;
      4153: goto B4153;
      4156: goto B4156;
      4160: goto B4160;
      4166: goto B4166;
      4175: goto B4175;
      4177: goto B4177;
      4186: goto B4186;
      4188: goto B4188;
      4189: goto B4189;
      4191: goto B4191;
      4204: goto B4204;
      4206: goto B4206;
      4215: goto B4215;
      4222: goto B4222;
      4224: goto B4224;
    else D.Trap('invalid continuation') end;
  B3987:
    D.Reserve(6);
    v1 := D.Reserve(65);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Pool()+556;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Global(7)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 4005;
    D.Invoke(D.Target(4),5);
    Exit;
  B4005:
    D.Release(1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Global(22)] := 0;
    begin D.Step(4012); goto B4012 end;
  B4012:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1 < 1);
    D.Words[D.Global(24)] := v2;
    if v2=0 then begin D.Step(4027); goto B4027 end else begin D.Step(4021); goto B4021 end;
  B4021:
    v1 := D.Words[D.Global(22)];
    v2 := Ord(v1 <> 0);
    D.ResultWord(v2);
    PC := 4027;
    D.Enter(49,D.Frame^);
    Exit;
  B4027:
    v1 := D.Words[D.Global(26)];
    v2 := LongInt(Int64(v1) + (261));
    D.ResultWord(v2);
    PC := 4035;
    D.Enter(27,D.Frame^);
    Exit;
  B4035:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(2)];
    D.ForwardWords(v1,v2,130);
    v3 := D.Words[D.Global(26)];
    v4 := D.Check(Int64(v3)+130);
    v5 := D.Words[D.Global(3)];
    D.ForwardWords(v4,v5,130);
    v6 := D.Words[D.Global(26)];
    v7 := LongInt(Int64(v6) + (260));
    v8 := D.Words[D.Global(30)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Global(13)] := 0;
    begin D.Step(4060); goto B4060 end;
  B4060:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 4068;
    D.Enter(47,D.Frame^);
    Exit;
  B4068:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4215); goto B4215 end else begin D.Step(4072); goto B4072 end;
  B4072:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 4079;
    D.Enter(39,D.Frame^);
    Exit;
  B4079:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4060); goto B4060 end else begin D.Step(4082); goto B4082 end;
  B4082:
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(4103); goto B4103 end else begin D.Step(4092); goto B4092 end;
  B4092:
    PC := 4094;
    D.Enter(26,D.Frame^);
    Exit;
  B4094:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4092); goto B4092 end else begin D.Step(4103); goto B4103 end;
  B4103:
    v1 := D.Words[D.Global(27)];
    v2 := 1 and (v1);
    if v2=0 then begin D.Step(4112); goto B4112 end else begin D.Step(4109); goto B4109 end;
  B4109:
    D.ResultWord(1);
    PC := 4112;
    D.Enter(43,D.Frame^);
    Exit;
  B4112:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 4119;
    D.Enter(39,D.Frame^);
    Exit;
  B4119:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4129); goto B4129 end else begin D.Step(4122); goto B4122 end;
  B4122:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 4129;
    D.Enter(35,D.Frame^);
    Exit;
  B4129:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 >= v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4147); goto B4147 end else begin D.Step(4135); goto B4135 end;
  B4135:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(256);
    D.ResultWord(v2);
    PC := 4143;
    D.Enter(47,D.Frame^);
    Exit;
  B4143:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(4112); goto B4112 end;
  B4147:
    v1 := D.Words[D.Global(27)];
    v2 := 2 and (v1);
    if v2=0 then begin D.Step(4156); goto B4156 end else begin D.Step(4153); goto B4153 end;
  B4153:
    D.ResultWord(2);
    PC := 4156;
    D.Enter(43,D.Frame^);
    Exit;
  B4156:
    v1 := D.Words[D.Global(24)];
    if v1=0 then begin D.Step(4191); goto B4191 end else begin D.Step(4160); goto B4160 end;
  B4160:
    v1 := D.Words[D.Global(27)];
    v2 := 4 and (v1);
    if v2=0 then begin D.Step(4188); goto B4188 end else begin D.Step(4166); goto B4166 end;
  B4166:
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(4206); goto B4206 end else begin D.Step(4175); goto B4175 end;
  B4175:
    PC := 4177;
    D.Enter(26,D.Frame^);
    Exit;
  B4177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4175); goto B4175 end else begin D.Step(4186); goto B4186 end;
  B4186:
    begin D.Step(4206); goto B4206 end;
  B4188:
    PC := 4189;
    D.Enter(2,D.Frame^);
    Exit;
  B4189:
    begin D.Step(4206); goto B4206 end;
  B4191:
    v1 := D.Pool()+560;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(18)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4204;
    D.Invoke(D.Target(4),5);
    Exit;
  B4204:
    D.Release(1);
    begin D.Step(4206); goto B4206 end;
  B4206:
    v1 := D.Global(18);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(19);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=0 then begin D.Step(4012); goto B4012 end else begin D.Step(4215); goto B4215 end;
  B4215:
    v1 := D.Words[D.Global(27)];
    v2 := 8 and (v1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4224); goto B4224 end else begin D.Step(4222); goto B4222 end;
  B4222:
    PC := 4224;
    D.Enter(51,D.Frame^);
    Exit;
  B4224:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B4225, B4244, B4250, B4261, B4273, B4292, B4297, B4301, B4303, B4307, B4315, B4325, B4327, B4334, B4339, B4344, B4356, B4361, B4384, B4394, B4402, B4410, B4425, B4433, B4442, B4444, B4446, B4451, B4457, B4466, B4468, B4474, B4483, B4485, B4491, B4500;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4225: goto B4225;
      4244: goto B4244;
      4250: goto B4250;
      4261: goto B4261;
      4273: goto B4273;
      4292: goto B4292;
      4297: goto B4297;
      4301: goto B4301;
      4303: goto B4303;
      4307: goto B4307;
      4315: goto B4315;
      4325: goto B4325;
      4327: goto B4327;
      4334: goto B4334;
      4339: goto B4339;
      4344: goto B4344;
      4356: goto B4356;
      4361: goto B4361;
      4384: goto B4384;
      4394: goto B4394;
      4402: goto B4402;
      4410: goto B4410;
      4425: goto B4425;
      4433: goto B4433;
      4442: goto B4442;
      4444: goto B4444;
      4446: goto B4446;
      4451: goto B4451;
      4457: goto B4457;
      4466: goto B4466;
      4468: goto B4468;
      4474: goto B4474;
      4483: goto B4483;
      4485: goto B4485;
      4491: goto B4491;
      4500: goto B4500;
    else D.Trap('invalid continuation') end;
  B4225:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Check(D.Frame^+6);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 4244;
    D.Invoke(D.Target(10),1);
    Exit;
  B4244:
    v1 := D.ExternalWord(D.Target(10),4);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4297); goto B4297 end else begin D.Step(4250); goto B4250 end;
  B4250:
    v1 := D.Pool()+562;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4261;
    D.Invoke(D.Target(4),5);
    Exit;
  B4261:
    v1 := D.Pool()+567;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4273;
    D.Invoke(D.Target(4),5);
    Exit;
  B4273:
    D.Release(1);
    v1 := D.Pool()+569;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(10),3);
    D.Store(v3);
    D.Store(94);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4292;
    D.Invoke(D.Target(4),5);
    Exit;
  B4292:
    D.Release(2);
    D.Finished^ := True;
    Exit;
  B4297:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4301;
    D.Invoke(D.Target(10),5);
    Exit;
  B4301:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4485); goto B4485 end else begin D.Step(4303); goto B4303 end;
  B4303:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4307;
    D.Invoke(D.Target(10),6);
    Exit;
  B4307:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(4297); goto B4297 end else begin D.Step(4315); goto B4315 end;
  B4315:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(256);
    D.ResultWord(v3);
    PC := 4325;
    D.Invoke(D.Target(10),9);
    Exit;
  B4325:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4468); goto B4468 end else begin D.Step(4327); goto B4327 end;
  B4327:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 4334;
    D.Invoke(D.Target(7),1);
    Exit;
  B4334:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(4339); goto B4339 end;
  B4339:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4361); goto B4361 end else begin D.Step(4344); goto B4344 end;
  B4344:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>256) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 46);
    if v4=0 then begin D.Step(4361); goto B4361 end else begin D.Step(4356); goto B4356 end;
  B4356:
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(4339); goto B4339 end;
  B4361:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v8) - (1));
    D.ResultWord(v3);
    D.ResultWord(256);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 4384;
    D.Invoke(D.Target(7),9);
    Exit;
  B4384:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+571;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(4315); goto B4315 end else begin D.Step(4394); goto B4394 end;
  B4394:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+572;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(4315); goto B4315 end else begin D.Step(4402); goto B4402 end;
  B4402:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+573;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(4315); goto B4315 end else begin D.Step(4410); goto B4410 end;
  B4410:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Global(28);
    v3 := D.Words[D.Global(7)];
    v4 := D.Pool()+574;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(256);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 4425;
    D.Invoke(D.Target(2),46);
    Exit;
  B4425:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4442); goto B4442 end else begin D.Step(4433); goto B4433 end;
  B4433:
    v1 := D.ExternalWord(D.Target(2),9);
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(256);
    PC := 4442;
    D.Enter(23,D.Frame^);
    Exit;
  B4442:
    PC := 4444;
    D.Enter(45,D.Frame^);
    Exit;
  B4444:
    PC := 4446;
    D.Enter(52,D.Frame^);
    Exit;
  B4446:
    v1 := D.Global(28);
    D.ResultWord(v1);
    PC := 4451;
    D.Invoke(D.Target(2),3);
    Exit;
  B4451:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4315); goto B4315 end else begin D.Step(4457); goto B4457 end;
  B4457:
    v1 := D.ExternalWord(D.Target(2),9);
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(256);
    PC := 4466;
    D.Enter(23,D.Frame^);
    Exit;
  B4466:
    begin D.Step(4315); goto B4315 end;
  B4468:
    v1 := D.ExternalWord(D.Target(10),4);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4297); goto B4297 end else begin D.Step(4474); goto B4474 end;
  B4474:
    v1 := D.ExternalWord(D.Target(10),5);
    v2 := D.Pool()+575;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 4483;
    D.Enter(23,D.Frame^);
    Exit;
  B4483:
    begin D.Step(4297); goto B4297 end;
  B4485:
    v1 := D.ExternalWord(D.Target(10),4);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4500); goto B4500 end else begin D.Step(4491); goto B4491 end;
  B4491:
    v1 := D.ExternalWord(D.Target(10),5);
    v2 := D.Pool()+578;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 4500;
    D.Enter(23,D.Frame^);
    Exit;
  B4500:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B4501, B4504, B4508, B4519, B4530, B4541, B4552, B4563, B4573, B4584, B4595, B4606, B4617, B4628, B4639, B4650, B4661, B4674, B4707, B4723, B4739, B4755, B4771, B4782, B4788, B4803, B4819, B4824;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4501: goto B4501;
      4504: goto B4504;
      4508: goto B4508;
      4519: goto B4519;
      4530: goto B4530;
      4541: goto B4541;
      4552: goto B4552;
      4563: goto B4563;
      4573: goto B4573;
      4584: goto B4584;
      4595: goto B4595;
      4606: goto B4606;
      4617: goto B4617;
      4628: goto B4628;
      4639: goto B4639;
      4650: goto B4650;
      4661: goto B4661;
      4674: goto B4674;
      4707: goto B4707;
      4723: goto B4723;
      4739: goto B4739;
      4755: goto B4755;
      4771: goto B4771;
      4782: goto B4782;
      4788: goto B4788;
      4803: goto B4803;
      4819: goto B4819;
      4824: goto B4824;
    else D.Trap('invalid continuation') end;
  B4501:
    PC := 4504;
    D.Invoke(D.Target(4),9);
    Exit;
  B4504:
    D.ResultWord(0);
    PC := 4508;
    D.Invoke(D.Target(4),12);
    Exit;
  B4508:
    v1 := D.Pool()+581;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4519;
    D.Invoke(D.Target(4),5);
    Exit;
  B4519:
    v1 := D.Pool()+591;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4530;
    D.Invoke(D.Target(4),5);
    Exit;
  B4530:
    v1 := D.Pool()+598;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(68);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4541;
    D.Invoke(D.Target(4),5);
    Exit;
  B4541:
    v1 := D.Pool()+616;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(62);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4552;
    D.Invoke(D.Target(4),5);
    Exit;
  B4552:
    v1 := D.Pool()+632;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(49);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4563;
    D.Invoke(D.Target(4),5);
    Exit;
  B4563:
    v1 := D.Pool()+645;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4573;
    D.Invoke(D.Target(4),5);
    Exit;
  B4573:
    v1 := D.Pool()+648;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(59);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4584;
    D.Invoke(D.Target(4),5);
    Exit;
  B4584:
    v1 := D.Pool()+663;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4595;
    D.Invoke(D.Target(4),5);
    Exit;
  B4595:
    v1 := D.Pool()+673;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4606;
    D.Invoke(D.Target(4),5);
    Exit;
  B4606:
    v1 := D.Pool()+684;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(57);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4617;
    D.Invoke(D.Target(4),5);
    Exit;
  B4617:
    v1 := D.Pool()+699;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4628;
    D.Invoke(D.Target(4),5);
    Exit;
  B4628:
    v1 := D.Pool()+712;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4639;
    D.Invoke(D.Target(4),5);
    Exit;
  B4639:
    v1 := D.Pool()+723;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(66);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4650;
    D.Invoke(D.Target(4),5);
    Exit;
  B4650:
    v1 := D.Pool()+740;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(64);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4661;
    D.Invoke(D.Target(4),5);
    Exit;
  B4661:
    v1 := D.Pool()+757;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(14)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(69);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4674;
    D.Invoke(D.Target(4),5);
    Exit;
  B4674:
    D.Release(1);
    v1 := D.Pool()+775;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Global(27)];
    v5 := 2 and (v4);
    v6 := Ord(v5 <> 0);
    v7 := LongInt(Int64(v6) * (3));
    v8 := LongInt(Int64(v3) + (v7));
    v9 := D.Words[D.Global(27)];
    v10 := 1 and (v9);
    v11 := Ord(v10 <> 0);
    v12 := LongInt(Int64(v11) + (v11));
    v13 := LongInt(Int64(v8) + (v12));
    D.Store(v13);
    D.ResultWord(v1);
    D.ResultWord(41);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4707;
    D.Invoke(D.Target(4),5);
    Exit;
  B4707:
    D.Release(1);
    v1 := D.Pool()+786;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(16)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(49);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4723;
    D.Invoke(D.Target(4),5);
    Exit;
  B4723:
    D.Release(1);
    v1 := D.Pool()+799;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(17)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4739;
    D.Invoke(D.Target(4),5);
    Exit;
  B4739:
    D.Release(1);
    v1 := D.Pool()+811;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(18)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(53);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4755;
    D.Invoke(D.Target(4),5);
    Exit;
  B4755:
    D.Release(1);
    v1 := D.Pool()+825;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(19)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(51);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4771;
    D.Invoke(D.Target(4),5);
    Exit;
  B4771:
    D.Release(1);
    v1 := D.Pool()+838;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(54);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 4782;
    D.Enter(14,D.Frame^);
    Exit;
  B4782:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 4788;
    D.Invoke(D.Target(4),5);
    Exit;
  B4788:
    D.Release(1);
    v1 := D.Pool()+852;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(11)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(40);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4803;
    D.Invoke(D.Target(4),5);
    Exit;
  B4803:
    D.Release(1);
    v1 := D.Pool()+863;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(21)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(40);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4819;
    D.Invoke(D.Target(4),5);
    Exit;
  B4819:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B4824:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4825, B4853, B4855, B4862, B4870, B4875, B4886, B4889, B4900, B4903, B4906, B4912, B4933, B4938, B4944, B4950, B4988, B5000, B5012, B5018, B5024, B5030, B5068, B5080, B5090, B5092, B5096, B5098, B5111, B5129, B5141;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      4825: goto B4825;
      4853: goto B4853;
      4855: goto B4855;
      4862: goto B4862;
      4870: goto B4870;
      4875: goto B4875;
      4886: goto B4886;
      4889: goto B4889;
      4900: goto B4900;
      4903: goto B4903;
      4906: goto B4906;
      4912: goto B4912;
      4933: goto B4933;
      4938: goto B4938;
      4944: goto B4944;
      4950: goto B4950;
      4988: goto B4988;
      5000: goto B5000;
      5012: goto B5012;
      5018: goto B5018;
      5024: goto B5024;
      5030: goto B5030;
      5068: goto B5068;
      5080: goto B5080;
      5090: goto B5090;
      5092: goto B5092;
      5096: goto B5096;
      5098: goto B5098;
      5111: goto B5111;
      5129: goto B5129;
      5141: goto B5141;
    else D.Trap('invalid continuation') end;
  B4825:
    D.Words[D.Global(28)] := 2147483520;
    D.Words[D.Global(33)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(34)] := v1;
    v2 := D.ExternalWord(D.Target(3),3);
    v3 := Ord(v2 < 0);
    D.Words[D.Global(37)] := v3;
    D.Words[D.Global(27)] := 131;
    D.ResultWord(43);
    D.ResultWord(116);
    PC := 4853;
    D.Invoke(D.Target(3),3);
    Exit;
  B4853:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4862); goto B4862 end else begin D.Step(4855); goto B4855 end;
  B4855:
    v1 := D.Words[D.Global(27)];
    v2 := v1 or (32);
    D.Words[D.Global(27)] := v2;
    begin D.Step(4862); goto B4862 end;
  B4862:
    v1 := D.Words[D.Global(27)];
    v2 := 32 and (v1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5012); goto B5012 end else begin D.Step(4870); goto B4870 end;
  B4870:
    v1 := D.Words[D.Global(37)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5012); goto B5012 end else begin D.Step(4875); goto B4875 end;
  B4875:
    v1 := D.ExternalWord(D.Target(11),1);
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Global(33);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 4886;
    D.Invoke(D.Target(3),4);
    Exit;
  B4886:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4903); goto B4903 end else begin D.Step(4889); goto B4889 end;
  B4889:
    v1 := D.Pool()+874;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(46);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4900;
    D.Invoke(D.Target(4),5);
    Exit;
  B4900:
    D.Finished^ := True;
    Exit;
  B4903:
    PC := 4906;
    D.Invoke(D.Target(8),31);
    Exit;
  B4906:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4938); goto B4938 end else begin D.Step(4912); goto B4912 end;
  B4912:
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := D.Pool()+886;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(33)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4933;
    D.Invoke(D.Target(4),7);
    Exit;
  B4933:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B4938:
    D.Words[D.Global(35)] := 0;
    D.Words[D.Global(38)] := 2;
    begin D.Step(4944); goto B4944 end;
  B4944:
    D.Words[D.Global(36)] := 0;
    D.Words[D.Global(39)] := 2;
    begin D.Step(4950); goto B4950 end;
  B4950:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(35)];
    if (v2<0) or (v2>2) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(36)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(8),4);
    v6 := D.Check(Int64(v5)+16);
    v7 := D.Words[D.Global(35)];
    if (v7<0) or (v7>2) then D.Trap('range');
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Global(36)];
    if (v9<0) or (v9>2) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v8,v9)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v10);
    v11 := D.Words[D.Global(36)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Global(36)] := v12;
    v13 := D.Words[D.Global(39)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(4950); goto B4950 end else begin D.Step(4988); goto B4988 end;
  B4988:
    v1 := D.Words[D.Global(35)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(35)] := v2;
    v3 := D.Words[D.Global(38)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4944); goto B4944 end else begin D.Step(5000); goto B5000 end;
  B5000:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.Words[D.Global(6)] := v2;
    v3 := D.ExternalWord(D.Target(8),4);
    v4 := D.Words[D.Check(Int64(v3)+15)];
    D.Words[D.Global(5)] := v4;
    begin D.Step(5090); goto B5090 end;
  B5012:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 5018;
    D.Invoke(D.Target(12),5);
    Exit;
  B5018:
    D.Words[D.Global(35)] := 0;
    D.Words[D.Global(38)] := 2;
    begin D.Step(5024); goto B5024 end;
  B5024:
    D.Words[D.Global(36)] := 0;
    D.Words[D.Global(39)] := 2;
    begin D.Step(5030); goto B5030 end;
  B5030:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(35)];
    if (v2<0) or (v2>2) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(36)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(4),5);
    v6 := LongInt(Int64(v5) + (5));
    v7 := D.Words[D.Global(35)];
    if (v7<0) or (v7>2) then D.Trap('range');
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Global(36)];
    if (v9<0) or (v9>2) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v8,v9)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v10);
    v11 := D.Words[D.Global(36)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Global(36)] := v12;
    v13 := D.Words[D.Global(39)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(5030); goto B5030 end else begin D.Step(5068); goto B5068 end;
  B5068:
    v1 := D.Words[D.Global(35)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(35)] := v2;
    v3 := D.Words[D.Global(38)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5024); goto B5024 end else begin D.Step(5080); goto B5080 end;
  B5080:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(6)] := v2;
    v3 := D.ExternalWord(D.Target(4),5);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Global(5)] := v4;
    begin D.Step(5090); goto B5090 end;
  B5090:
    PC := 5092;
    D.Enter(51,D.Frame^);
    Exit;
  B5092:
    v1 := D.Words[D.Global(37)];
    if v1=0 then begin D.Step(5098); goto B5098 end else begin D.Step(5096); goto B5096 end;
  B5096:
    PC := 5098;
    D.Enter(54,D.Frame^);
    Exit;
  B5098:
    D.Words[D.Global(35)] := 0;
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Global(38)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(5141); goto B5141 end else begin D.Step(5111); goto B5111 end;
  B5111:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Global(35)];
    v3 := D.ExternalWord(D.Target(3),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5129;
    D.Enter(53,D.Frame^);
    Exit;
  B5129:
    v1 := D.Words[D.Global(35)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(35)] := v2;
    v3 := D.Words[D.Global(38)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5111); goto B5111 end else begin D.Step(5141); goto B5141 end;
  B5141:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    220..234: Routine1;
    235..254: Routine2;
    255..268: Routine3;
    269..282: Routine4;
    283..296: Routine5;
    297..318: Routine6;
    319..348: Routine7;
    349..378: Routine8;
    379..408: Routine9;
    409..430: Routine10;
    431..452: Routine11;
    453..487: Routine12;
    488..497: Routine13;
    502..511: Routine14;
    516..527: Routine15;
    532..543: Routine16;
    548..559: Routine17;
    564..573: Routine18;
    578..587: Routine19;
    592..603: Routine20;
    608..631: Routine21;
    632..707: Routine22;
    708..739: Routine23;
    740..1001: Routine24;
    1002..1123: Routine25;
    1124..1231: Routine26;
    1238..1281: Routine27;
    1284..1357: Routine28;
    1358..1378: Routine29;
    1379..1398: Routine30;
    1402..1423: Routine31;
    1424..1450: Routine32;
    1451..1532: Routine33;
    1533..1859: Routine34;
    1860..1894: Routine36;
    1895..1980: Routine35;
    1981..2072: Routine37;
    2073..2274: Routine38;
    2286..2374: Routine39;
    2376..2406: Routine40;
    2407..2437: Routine41;
    2438..2719: Routine42;
    2720..2993: Routine43;
    3001..3046: Routine44;
    3047..3062: Routine45;
    3063..3110: Routine46;
    3121..3254: Routine47;
    3266..3377: Routine48;
    3379..3553: Routine49;
    3554..3577: Routine50;
    3578..3979: Routine51;
    3987..4224: Routine52;
    4225..4500: Routine53;
    4501..4824: Routine54;
    4825..5141: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

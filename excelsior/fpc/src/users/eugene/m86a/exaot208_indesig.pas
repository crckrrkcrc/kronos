unit ExAot208_inDesig;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/inDesig.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init208(var Image: TCodeModule);
procedure Run208(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init208(var Image: TCodeModule);
  const DataBytes: array[0..3543] of Byte = (
    105,110,68,101,115,105,103,0,112,97,110,105,99,58,32,101,114,114,111,114,32,105,110,32,99,111,109,112,105,108,101,114,
    0,0,0,0,114,97,110,103,101,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,65,68,82,58,32,105,108,108,
    101,103,97,108,32,112,97,114,97,109,101,116,101,114,0,0,117,110,114,101,97,108,105,122,101,100,32,115,116,97,116,101,
    109,101,110,116,0,0,0,0,77,73,78,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,0,112,1,0,0,
    226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,198,1,0,0,142,1,0,0,217,1,0,0,160,1,0,0,
    179,1,0,0,150,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,
    226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,
    226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,
    226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,
    226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,
    226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,
    226,1,0,0,226,1,0,0,118,1,0,0,124,1,0,0,226,1,0,0,226,1,0,0,226,1,0,0,130,1,0,0,
    136,1,0,0,77,65,88,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,0,20,2,0,0,142,2,0,0,
    142,2,0,0,142,2,0,0,142,2,0,0,69,2,0,0,50,2,0,0,132,2,0,0,90,2,0,0,111,2,0,0,
    58,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,
    142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,
    142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,
    142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,
    142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,
    142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,
    142,2,0,0,26,2,0,0,32,2,0,0,142,2,0,0,142,2,0,0,142,2,0,0,38,2,0,0,44,2,0,0,
    76,79,87,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,0,10,3,0,0,236,2,0,0,17,3,0,0,
    17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,
    17,3,0,0,17,3,0,0,17,3,0,0,192,2,0,0,204,2,0,0,17,3,0,0,220,2,0,0,17,3,0,0,
    198,2,0,0,212,2,0,0,228,2,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,
    17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,
    17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,
    17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,
    17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,
    17,3,0,0,242,2,0,0,248,2,0,0,17,3,0,0,17,3,0,0,17,3,0,0,254,2,0,0,4,3,0,0,
    68,3,0,0,49,3,0,0,61,3,0,0,75,3,0,0,82,3,0,0,89,3,0,0,96,3,0,0,106,3,0,0,
    116,3,0,0,123,3,0,0,130,3,0,0,137,3,0,0,144,3,0,0,151,3,0,0,72,73,71,72,58,32,105,108,
    108,101,103,97,108,32,116,121,112,101,0,0,12,4,0,0,250,3,0,0,19,4,0,0,19,4,0,0,19,4,0,0,
    19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,
    19,4,0,0,238,3,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,244,3,0,0,19,4,0,0,
    19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,
    19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,
    19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,
    19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,
    19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,253,3,0,0,
    0,4,0,0,19,4,0,0,19,4,0,0,19,4,0,0,3,4,0,0,6,4,0,0,114,97,110,103,101,32,109,117,
    115,116,32,98,101,32,99,111,110,115,116,97,110,116,0,0,76,69,78,58,32,105,110,116,101,103,101,114,32,111,118,101,
    114,102,108,111,119,0,0,0,76,69,78,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,0,59,5,0,0,
    41,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,20,5,0,0,246,4,0,0,254,4,0,0,
    23,5,0,0,26,5,0,0,8,5,0,0,66,5,0,0,66,5,0,0,29,5,0,0,66,5,0,0,66,5,0,0,
    66,5,0,0,66,5,0,0,35,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,
    66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,
    66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,
    66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,
    66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,
    66,5,0,0,66,5,0,0,66,5,0,0,44,5,0,0,47,5,0,0,66,5,0,0,66,5,0,0,66,5,0,0,
    50,5,0,0,53,5,0,0,114,101,99,111,114,100,32,102,105,101,108,100,32,115,105,122,101,32,109,117,115,116,32,98,
    101,32,99,111,110,115,116,97,110,116,0,0,126,7,0,0,190,7,0,0,114,7,0,0,190,7,0,0,190,7,0,0,
    190,7,0,0,190,7,0,0,219,6,0,0,26,7,0,0,34,7,0,0,240,6,0,0,5,7,0,0,42,7,0,0,
    58,7,0,0,152,7,0,0,142,7,0,0,74,7,0,0,90,7,0,0,98,7,0,0,132,7,0,0,147,7,0,0,
    82,7,0,0,106,7,0,0,137,7,0,0,50,7,0,0,66,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,
    190,7,0,0,190,7,0,0,190,7,0,0,175,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,
    190,7,0,0,181,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,
    190,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,
    190,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,
    163,7,0,0,157,7,0,0,190,7,0,0,190,7,0,0,190,7,0,0,169,7,0,0,120,7,0,0,221,7,0,0,
    24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,
    24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,
    24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,
    24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,
    24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,
    24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,
    24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,24,8,0,0,
    24,8,0,0,24,8,0,0,221,7,0,0,221,7,0,0,24,8,0,0,24,8,0,0,24,8,0,0,221,7,0,0,
    72,8,0,0,52,8,0,0,64,8,0,0,80,8,0,0,88,8,0,0,96,8,0,0,128,8,0,0,136,8,0,0,
    144,8,0,0,165,8,0,0,104,8,0,0,112,8,0,0,120,8,0,0,186,8,0,0,234,8,0,0,4,9,0,0,
    4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,
    4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,
    4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,
    4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,
    4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,
    4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,
    4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,
    4,9,0,0,234,8,0,0,234,8,0,0,4,9,0,0,4,9,0,0,4,9,0,0,234,8,0,0,105,109,117,108,
    52,0,0,0,210,11,0,0,226,11,0,0,17,12,0,0,242,11,0,0,79,13,0,0,153,13,0,0,153,13,0,0,
    46,13,0,0,153,13,0,0,86,13,0,0,97,13,0,0,108,13,0,0,57,13,0,0,68,13,0,0,153,13,0,0,
    153,13,0,0,119,13,0,0,130,13,0,0,141,13,0,0,109,117,115,116,32,98,101,32,100,121,110,97,114,114,0,0,
    109,117,115,116,32,98,101,32,100,121,110,97,114,114,0,0,115,101,116,114,110,103,0,0,97,103,103,114,101,103,97,116,
    101,32,115,105,122,101,32,109,117,115,116,32,98,101,32,99,111,110,115,116,97,110,116,0,105,108,108,101,103,97,108,32,
    116,121,112,101,32,99,111,110,118,101,114,115,105,111,110,0,105,108,108,101,103,97,108,32,116,121,112,101,32,99,111,110,
    118,101,114,115,105,111,110,0,109,117,115,116,32,98,101,32,100,101,115,105,103,110,97,116,111,114,0,0,132,18,0,0,
    137,18,0,0,194,18,0,0,194,18,0,0,160,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,
    194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,
    194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,
    194,18,0,0,194,18,0,0,194,18,0,0,188,18,0,0,194,18,0,0,194,18,0,0,183,18,0,0,194,18,0,0,
    194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,178,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,
    194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,
    194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,
    194,18,0,0,194,18,0,0,194,18,0,0,147,18,0,0,156,18,0,0,194,18,0,0,194,18,0,0,194,18,0,0,
    151,18,0,0,142,18,0,0,109,117,115,116,32,98,101,32,100,101,115,105,103,110,97,116,111,114,0,0,133,19,0,0,
    207,19,0,0,207,19,0,0,100,19,0,0,207,19,0,0,140,19,0,0,151,19,0,0,162,19,0,0,111,19,0,0,
    122,19,0,0,207,19,0,0,207,19,0,0,173,19,0,0,184,19,0,0,195,19,0,0,250,18,0,0,255,18,0,0,
    63,19,0,0,63,19,0,0,27,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,
    63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,
    63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,
    63,19,0,0,63,19,0,0,56,19,0,0,63,19,0,0,63,19,0,0,51,19,0,0,63,19,0,0,63,19,0,0,
    63,19,0,0,63,19,0,0,63,19,0,0,46,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,
    63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,
    63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,
    63,19,0,0,63,19,0,0,11,19,0,0,22,19,0,0,63,19,0,0,63,19,0,0,63,19,0,0,16,19,0,0,
    5,19,0,0,236,19,0,0,29,3,0,0,186,14,0,0,240,0,0,0,26,1,0,0,74,1,0,0,238,1,0,0,
    154,2,0,0,200,3,0,0,208,4,0,0,181,6,0,0,196,7,0,0,28,8,0,0,212,8,0,0,167,10,0,0,
    163,12,0,0,8,9,0,0,11,15,0,0,92,18,0,0,206,18,0,0,172,0,0,0,215,0,0,0,163,3,0,0,
    31,4,0,0,59,4,0,0,116,4,0,0,255,5,0,0,78,5,0,0,168,5,0,0,125,5,0,0,19,6,0,0,
    109,6,0,0,234,9,0,0,4,13,0,0,165,13,0,0,229,13,0,0,5,14,0,0,40,14,0,0,86,14,0,0,
    192,15,0,0,103,17,0,0,15,18,0,0,219,19,0,0,3,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'inDesig'; Path := Name+'.pas';
    Pool := 841; Procs := 43; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 17; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 209;
    Imports[1].Target := 216;
    Imports[2].Target := 206;
    Imports[3].Target := 234;
    Imports[4].Target := 231;
    Imports[5].Target := 226;
    Imports[6].Target := 232;
    Imports[7].Target := 212;
    Imports[8].Target := 227;
    Imports[9].Target := 233;
  end end;

procedure Run208(var PC: Integer; const D: TDirectContext);
  procedure Routine20;
  label B172, B182, B189, B196, B200, B212;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      172: goto B172;
      182: goto B182;
      189: goto B189;
      196: goto B196;
      200: goto B200;
      212: goto B212;
    else D.Trap('invalid continuation') end;
  B172:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(200); goto B200 end else begin D.Step(182); goto B182 end;
  B182:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(200); goto B200 end else begin D.Step(189); goto B189 end;
  B189:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(200); goto B200 end else begin D.Step(196); goto B196 end;
  B196:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(4)] := v2;
    begin D.Step(200); goto B200 end;
  B200:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(2),10);
    D.Store(v6);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 212;
    D.IndirectCall();
    Exit;
  B212:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B215, B227, B228, B239;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      215: goto B215;
      227: goto B227;
      228: goto B228;
      239: goto B239;
    else D.Trap('invalid continuation') end;
  B215:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(776) shr (v4 and 31)));
    if v5=0 then begin D.Step(228); goto B228 end else begin D.Step(227); goto B227 end;
  B227:
    D.ReturnFrame();
    Exit;
  B228:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 239;
    D.Enter(20,D.Frame^);
    Exit;
  B239:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B240;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      240: goto B240;
    else D.Trap('invalid continuation') end;
  B240:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(9),8);
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.ExternalWord(D.Target(9),21);
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.ExternalWord(D.Target(9),22);
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.ExternalWord(D.Target(9),23);
    D.Words[D.Check(Int64(v10)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.ExternalWord(D.Target(9),24);
    D.Words[D.Check(Int64(v12)+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.ExternalWord(D.Target(9),5);
    D.Words[D.Check(Int64(v14)+6)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v16)+7)] := v17;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B282, B326, B329;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      282: goto B282;
      326: goto B326;
      329: goto B329;
    else D.Trap('invalid continuation') end;
  B282:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.ExternalAddress(D.Target(4),4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.ExternalAddress(D.Target(9),8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.ExternalAddress(D.Target(9),21)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.Words[D.ExternalAddress(D.Target(9),22)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.Words[D.ExternalAddress(D.Target(9),23)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.Words[D.ExternalAddress(D.Target(9),24)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    D.Words[D.ExternalAddress(D.Target(9),5)] := v15;
    v16 := D.ExternalWord(D.Target(3),2);
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    v19 := Ord(v16 <> v18);
    if v19=0 then begin D.Step(329); goto B329 end else begin D.Step(326); goto B326 end;
  B326:
    D.Trap('TRAP 72');
    Exit;
  B329:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B330, B343, B354, B365, B368, B373, B374, B379, B380, B385, B386, B391, B392, B397, B398, B406, B416, B435, B454, B473, B481, B482, B493;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      330: goto B330;
      343: goto B343;
      354: goto B354;
      365: goto B365;
      368: goto B368;
      373: goto B373;
      374: goto B374;
      379: goto B379;
      380: goto B380;
      385: goto B385;
      386: goto B386;
      391: goto B391;
      392: goto B392;
      397: goto B397;
      398: goto B398;
      406: goto B406;
      416: goto B416;
      435: goto B435;
      454: goto B454;
      473: goto B473;
      481: goto B481;
      482: goto B482;
      493: goto B493;
    else D.Trap('invalid continuation') end;
  B330:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+31;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(354); goto B354 end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 354;
    D.Enter(20,D.Frame^);
    Exit;
  B354:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(481); goto B481 end else begin D.Step(365); goto B365 end;
  B365:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 373;
    D.Enter(5,D.Frame^);
    Exit;
  B373:
    D.ReturnFrame();
    Exit;
  B374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 379;
    D.Enter(5,D.Frame^);
    Exit;
  B379:
    D.ReturnFrame();
    Exit;
  B380:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 385;
    D.Enter(5,D.Frame^);
    Exit;
  B385:
    D.ReturnFrame();
    Exit;
  B386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 391;
    D.Enter(5,D.Frame^);
    Exit;
  B391:
    D.ReturnFrame();
    Exit;
  B392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 397;
    D.Enter(5,D.Frame^);
    Exit;
  B397:
    D.ReturnFrame();
    Exit;
  B398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B406:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.ReturnFrame();
    Exit;
  B416:
    v1 := D.ExternalWord(D.Target(9),19);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(9),20);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v6,v7,4);
    D.ReturnFrame();
    Exit;
  B435:
    v1 := D.ExternalWord(D.Target(9),19);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(9),20);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v6,v7,4);
    D.ReturnFrame();
    Exit;
  B454:
    v1 := D.ExternalWord(D.Target(9),19);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(9),20);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v6,v7,4);
    D.ReturnFrame();
    Exit;
  B473:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B481:
    v1 := D.Argument();
    begin D.Step(482); goto B482 end;
  B482:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+26;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 493;
    D.Enter(20,D.Frame^);
    Exit;
  B493:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B494, B507, B518, B529, B532, B537, B538, B543, B544, B549, B550, B555, B556, B561, B562, B570, B581, B602, B623, B644, B653, B654, B665;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      494: goto B494;
      507: goto B507;
      518: goto B518;
      529: goto B529;
      532: goto B532;
      537: goto B537;
      538: goto B538;
      543: goto B543;
      544: goto B544;
      549: goto B549;
      550: goto B550;
      555: goto B555;
      556: goto B556;
      561: goto B561;
      562: goto B562;
      570: goto B570;
      581: goto B581;
      602: goto B602;
      623: goto B623;
      644: goto B644;
      653: goto B653;
      654: goto B654;
      665: goto B665;
    else D.Trap('invalid continuation') end;
  B494:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+102;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(518); goto B518 end else begin D.Step(507); goto B507 end;
  B507:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 518;
    D.Enter(20,D.Frame^);
    Exit;
  B518:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(653); goto B653 end else begin D.Step(529); goto B529 end;
  B529:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 537;
    D.Enter(6,D.Frame^);
    Exit;
  B537:
    D.ReturnFrame();
    Exit;
  B538:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 543;
    D.Enter(6,D.Frame^);
    Exit;
  B543:
    D.ReturnFrame();
    Exit;
  B544:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 549;
    D.Enter(6,D.Frame^);
    Exit;
  B549:
    D.ReturnFrame();
    Exit;
  B550:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 555;
    D.Enter(6,D.Frame^);
    Exit;
  B555:
    D.ReturnFrame();
    Exit;
  B556:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 561;
    D.Enter(6,D.Frame^);
    Exit;
  B561:
    D.ReturnFrame();
    Exit;
  B562:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 1;
    D.ReturnFrame();
    Exit;
  B570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := -(2);
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(Int64(v3)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B581:
    v1 := D.ExternalWord(D.Target(9),19);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(9),20);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (4));
    D.ForwardWords(v6,v8,4);
    D.ReturnFrame();
    Exit;
  B602:
    v1 := D.ExternalWord(D.Target(9),19);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(9),20);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (4));
    D.ForwardWords(v6,v8,4);
    D.ReturnFrame();
    Exit;
  B623:
    v1 := D.ExternalWord(D.Target(9),19);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(9),20);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (4));
    D.ForwardWords(v6,v8,4);
    D.ReturnFrame();
    Exit;
  B644:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 255;
    D.ReturnFrame();
    Exit;
  B653:
    v1 := D.Argument();
    begin D.Step(654); goto B654 end;
  B654:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+97;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 665;
    D.Enter(20,D.Frame^);
    Exit;
  B665:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B666, B679, B690, B701, B704, B709, B710, B715, B716, B724, B732, B740, B748, B753, B754, B759, B760, B765, B766, B771, B772, B777, B778, B783, B784, B785, B796;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      666: goto B666;
      679: goto B679;
      690: goto B690;
      701: goto B701;
      704: goto B704;
      709: goto B709;
      710: goto B710;
      715: goto B715;
      716: goto B716;
      724: goto B724;
      732: goto B732;
      740: goto B740;
      748: goto B748;
      753: goto B753;
      754: goto B754;
      759: goto B759;
      760: goto B760;
      765: goto B765;
      766: goto B766;
      771: goto B771;
      772: goto B772;
      777: goto B777;
      778: goto B778;
      783: goto B783;
      784: goto B784;
      785: goto B785;
      796: goto B796;
    else D.Trap('invalid continuation') end;
  B666:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+173;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(690); goto B690 end else begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 690;
    D.Enter(20,D.Frame^);
    Exit;
  B690:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(784); goto B784 end else begin D.Step(701); goto B701 end;
  B701:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B704:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 709;
    D.Enter(5,D.Frame^);
    Exit;
  B709:
    D.ReturnFrame();
    Exit;
  B710:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 715;
    D.Enter(5,D.Frame^);
    Exit;
  B715:
    D.ReturnFrame();
    Exit;
  B716:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B724:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B732:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B740:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B748:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 753;
    D.Enter(7,D.Frame^);
    Exit;
  B753:
    D.ReturnFrame();
    Exit;
  B754:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 759;
    D.Enter(7,D.Frame^);
    Exit;
  B759:
    D.ReturnFrame();
    Exit;
  B760:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 765;
    D.Enter(7,D.Frame^);
    Exit;
  B765:
    D.ReturnFrame();
    Exit;
  B766:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 771;
    D.Enter(7,D.Frame^);
    Exit;
  B771:
    D.ReturnFrame();
    Exit;
  B772:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 777;
    D.Enter(7,D.Frame^);
    Exit;
  B777:
    D.ReturnFrame();
    Exit;
  B778:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 783;
    D.Enter(7,D.Frame^);
    Exit;
  B783:
    D.ReturnFrame();
    Exit;
  B784:
    v1 := D.Argument();
    begin D.Step(785); goto B785 end;
  B785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+168;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 796;
    D.Enter(20,D.Frame^);
    Exit;
  B796:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B797, B814, B817, B828, B829, B836, B843, B850, B857, B864, B874, B884, B891, B898, B905, B912, B919, B926, B930;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      797: goto B797;
      814: goto B814;
      817: goto B817;
      828: goto B828;
      829: goto B829;
      836: goto B836;
      843: goto B843;
      850: goto B850;
      857: goto B857;
      864: goto B864;
      874: goto B874;
      884: goto B884;
      891: goto B891;
      898: goto B898;
      905: goto B905;
      912: goto B912;
      919: goto B919;
      926: goto B926;
      930: goto B930;
    else D.Trap('invalid continuation') end;
  B797:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+240;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) - (2));
    v7 := Ord((v6>=0) and (v6<=13));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(926); goto B926 end else begin D.Step(814); goto B814 end;
  B814:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B817:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 828;
    D.Enter(20,D.Frame^);
    Exit;
  B828:
    D.ReturnFrame();
    Exit;
  B829:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B836:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B843:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B850:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B857:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B864:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 5;
    D.ReturnFrame();
    Exit;
  B874:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 7;
    D.ReturnFrame();
    Exit;
  B884:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B891:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B898:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B905:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B912:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B919:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B926:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B930:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B931, B938, B940, B947, B949, B955, B959, B960, B967;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      931: goto B931;
      938: goto B938;
      940: goto B940;
      947: goto B947;
      949: goto B949;
      955: goto B955;
      959: goto B959;
      960: goto B960;
      967: goto B967;
    else D.Trap('invalid continuation') end;
  B931:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 938;
    D.Invoke(D.Target(9),8);
    Exit;
  B938:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(947); goto B947 end end else begin D.Step(940); goto B940 end;
  B940:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 947;
    D.Invoke(D.Target(9),11);
    Exit;
  B947:
    v1 := D.Argument();
    if v1=0 then begin D.Step(960); goto B960 end else begin D.Step(949); goto B949 end;
  B949:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 955;
    D.Enter(18,D.Frame^);
    Exit;
  B955:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 959;
    D.Enter(1,D.Frame^);
    Exit;
  B959:
    D.ReturnFrame();
    Exit;
  B960:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 967;
    D.Enter(8,D.Frame^);
    Exit;
  B967:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B968, B981, B992, B1003, B1006, B1011, B1012, B1017, B1018, B1020, B1021, B1023, B1024, B1026, B1027, B1029, B1030, B1035, B1036, B1041, B1042, B1043, B1054;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      968: goto B968;
      981: goto B981;
      992: goto B992;
      1003: goto B1003;
      1006: goto B1006;
      1011: goto B1011;
      1012: goto B1012;
      1017: goto B1017;
      1018: goto B1018;
      1020: goto B1020;
      1021: goto B1021;
      1023: goto B1023;
      1024: goto B1024;
      1026: goto B1026;
      1027: goto B1027;
      1029: goto B1029;
      1030: goto B1030;
      1035: goto B1035;
      1036: goto B1036;
      1041: goto B1041;
      1042: goto B1042;
      1043: goto B1043;
      1054: goto B1054;
    else D.Trap('invalid continuation') end;
  B968:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+259;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(992); goto B992 end else begin D.Step(981); goto B981 end;
  B981:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 992;
    D.Enter(20,D.Frame^);
    Exit;
  B992:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1042); goto B1042 end else begin D.Step(1003); goto B1003 end;
  B1003:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1011;
    D.Enter(6,D.Frame^);
    Exit;
  B1011:
    D.ReturnFrame();
    Exit;
  B1012:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1017;
    D.Enter(6,D.Frame^);
    Exit;
  B1017:
    D.ReturnFrame();
    Exit;
  B1018:
    PC := 1020;
    D.Enter(22,D.Frame^);
    Exit;
  B1020:
    D.ReturnFrame();
    Exit;
  B1021:
    PC := 1023;
    D.Enter(22,D.Frame^);
    Exit;
  B1023:
    D.ReturnFrame();
    Exit;
  B1024:
    PC := 1026;
    D.Enter(22,D.Frame^);
    Exit;
  B1026:
    D.ReturnFrame();
    Exit;
  B1027:
    PC := 1029;
    D.Enter(22,D.Frame^);
    Exit;
  B1029:
    D.ReturnFrame();
    Exit;
  B1030:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1035;
    D.Enter(8,D.Frame^);
    Exit;
  B1035:
    D.ReturnFrame();
    Exit;
  B1036:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1041;
    D.Enter(8,D.Frame^);
    Exit;
  B1041:
    D.ReturnFrame();
    Exit;
  B1042:
    v1 := D.Argument();
    begin D.Step(1043); goto B1043 end;
  B1043:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+254;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1054;
    D.Enter(20,D.Frame^);
    Exit;
  B1054:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1055, B1068, B1069, B1074, B1082;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1055: goto B1055;
      1068: goto B1068;
      1069: goto B1069;
      1074: goto B1074;
      1082: goto B1082;
    else D.Trap('invalid continuation') end;
  B1055:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord((Cardinal(v5)<32) and Odd(Cardinal(776) shr (v5 and 31)));
    if v6=0 then begin D.Step(1069); goto B1069 end else begin D.Step(1068); goto B1068 end;
  B1068:
    D.ReturnFrame();
    Exit;
  B1069:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1074;
    D.Invoke(D.Target(8),18);
    Exit;
  B1074:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 1082;
    D.Invoke(D.Target(8),17);
    Exit;
  B1082:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1083, B1095, B1097, B1104, B1106, B1111, B1114, B1119, B1127, B1132, B1139;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1083: goto B1083;
      1095: goto B1095;
      1097: goto B1097;
      1104: goto B1104;
      1106: goto B1106;
      1111: goto B1111;
      1114: goto B1114;
      1119: goto B1119;
      1127: goto B1127;
      1132: goto B1132;
      1139: goto B1139;
    else D.Trap('invalid continuation') end;
  B1083:
    D.Reserve(1);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 1095;
    D.Invoke(D.Target(9),8);
    Exit;
  B1095:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1104); goto B1104 end end else begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1104;
    D.Invoke(D.Target(9),11);
    Exit;
  B1104:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1132); goto B1132 end else begin D.Step(1106); goto B1106 end;
  B1106:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1111;
    D.Enter(18,D.Frame^);
    Exit;
  B1111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1114;
    D.Enter(1,D.Frame^);
    Exit;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1119;
    D.Invoke(D.Target(8),18);
    Exit;
  B1119:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(3)];
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 1127;
    D.Invoke(D.Target(8),6);
    Exit;
  B1127:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1132:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1139;
    D.Enter(9,D.Frame^);
    Exit;
  B1139:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1140, B1180, B1187, B1195, B1203, B1219, B1231;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1140: goto B1140;
      1180: goto B1180;
      1187: goto B1187;
      1195: goto B1195;
      1203: goto B1203;
      1219: goto B1219;
      1231: goto B1231;
    else D.Trap('invalid continuation') end;
  B1140:
    D.Reserve(3);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(9),19);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(9),20);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v3)+Int64(v6)*10);
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v9,v10,4);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(v12) + (4));
    D.ForwardWords(v11,v13,4);
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+9)];
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(v18);
    PC := 1180;
    D.Enter(23,D.Frame^);
    Exit;
  B1180:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1187;
    D.Enter(23,D.Frame^);
    Exit;
  B1187:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(1219); goto B1219 end else begin D.Step(1195); goto B1195 end;
  B1195:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(1219); goto B1219 end else begin D.Step(1203); goto B1203 end;
  B1203:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(3)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(Int64(v5)+1)] := v11;
    D.ReturnFrame();
    Exit;
  B1219:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+326;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1231;
    D.Enter(20,D.Frame^);
    Exit;
  B1231:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1232, B1245, B1256, B1267, B1270, B1278, B1288, B1299, B1300, B1302, B1303, B1305, B1306, B1308, B1309, B1314, B1315, B1320, B1321, B1323, B1324, B1326, B1327, B1329, B1330, B1332, B1333, B1338, B1339, B1344, B1345, B1346, B1357;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1232: goto B1232;
      1245: goto B1245;
      1256: goto B1256;
      1267: goto B1267;
      1270: goto B1270;
      1278: goto B1278;
      1288: goto B1288;
      1299: goto B1299;
      1300: goto B1300;
      1302: goto B1302;
      1303: goto B1303;
      1305: goto B1305;
      1306: goto B1306;
      1308: goto B1308;
      1309: goto B1309;
      1314: goto B1314;
      1315: goto B1315;
      1320: goto B1320;
      1321: goto B1321;
      1323: goto B1323;
      1324: goto B1324;
      1326: goto B1326;
      1327: goto B1327;
      1329: goto B1329;
      1330: goto B1330;
      1332: goto B1332;
      1333: goto B1333;
      1338: goto B1338;
      1339: goto B1339;
      1344: goto B1344;
      1345: goto B1345;
      1346: goto B1346;
      1357: goto B1357;
    else D.Trap('invalid continuation') end;
  B1232:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+343;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1256); goto B1256 end else begin D.Step(1245); goto B1245 end;
  B1245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1256;
    D.Enter(20,D.Frame^);
    Exit;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1345); goto B1345 end else begin D.Step(1267); goto B1267 end;
  B1267:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1270:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 2;
    D.ReturnFrame();
    Exit;
  B1278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 256;
    D.ReturnFrame();
    Exit;
  B1288:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+332;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1299;
    D.Enter(20,D.Frame^);
    Exit;
  B1299:
    D.ReturnFrame();
    Exit;
  B1300:
    PC := 1302;
    D.Enter(25,D.Frame^);
    Exit;
  B1302:
    D.ReturnFrame();
    Exit;
  B1303:
    PC := 1305;
    D.Enter(25,D.Frame^);
    Exit;
  B1305:
    D.ReturnFrame();
    Exit;
  B1306:
    PC := 1308;
    D.Enter(25,D.Frame^);
    Exit;
  B1308:
    D.ReturnFrame();
    Exit;
  B1309:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1314;
    D.Enter(9,D.Frame^);
    Exit;
  B1314:
    D.ReturnFrame();
    Exit;
  B1315:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1320;
    D.Enter(9,D.Frame^);
    Exit;
  B1320:
    D.ReturnFrame();
    Exit;
  B1321:
    PC := 1323;
    D.Enter(24,D.Frame^);
    Exit;
  B1323:
    D.ReturnFrame();
    Exit;
  B1324:
    PC := 1326;
    D.Enter(24,D.Frame^);
    Exit;
  B1326:
    D.ReturnFrame();
    Exit;
  B1327:
    PC := 1329;
    D.Enter(24,D.Frame^);
    Exit;
  B1329:
    D.ReturnFrame();
    Exit;
  B1330:
    PC := 1332;
    D.Enter(24,D.Frame^);
    Exit;
  B1332:
    D.ReturnFrame();
    Exit;
  B1333:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1338;
    D.Enter(9,D.Frame^);
    Exit;
  B1338:
    D.ReturnFrame();
    Exit;
  B1339:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1344;
    D.Enter(9,D.Frame^);
    Exit;
  B1344:
    D.ReturnFrame();
    Exit;
  B1345:
    v1 := D.Argument();
    begin D.Step(1346); goto B1346 end;
  B1346:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+338;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1357;
    D.Enter(20,D.Frame^);
    Exit;
  B1357:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1358, B1372, B1375, B1380, B1389, B1400;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1358: goto B1358;
      1372: goto B1372;
      1375: goto B1375;
      1380: goto B1380;
      1389: goto B1389;
      1400: goto B1400;
    else D.Trap('invalid continuation') end;
  B1358:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 6);
    if v6=0 then begin D.Step(1375); goto B1375 end else begin D.Step(1372); goto B1372 end;
  B1372:
    D.Trap('TRAP 72');
    Exit;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1380;
    D.Enter(10,D.Frame^);
    Exit;
  B1380:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1400); goto B1400 end else begin D.Step(1389); goto B1389 end;
  B1389:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+410;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1400;
    D.Enter(20,D.Frame^);
    Exit;
  B1400:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    Inc(D.Words[D.Check(v1)],v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1405, B1409, B1414, B1421, B1426, B1428, B1436, B1441, B1447;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1405: goto B1405;
      1409: goto B1409;
      1414: goto B1414;
      1421: goto B1421;
      1426: goto B1426;
      1428: goto B1428;
      1436: goto B1436;
      1441: goto B1441;
      1447: goto B1447;
    else D.Trap('invalid continuation') end;
  B1405:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1409); goto B1409 end;
  B1409:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1447); goto B1447 end else begin D.Step(1414); goto B1414 end;
  B1414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1428); goto B1428 end else begin D.Step(1421); goto B1421 end;
  B1421:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1426;
    D.Enter(27,v3);
    Exit;
  B1426:
    begin D.Step(1441); goto B1441 end;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 77);
    if v3=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1436); goto B1436 end;
  B1436:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1441;
    D.Enter(28,v3);
    Exit;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1409); goto B1409 end;
  B1447:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1448, B1463, B1470, B1480, B1485, B1493, B1500, B1506, B1509, B1518, B1525, B1531, B1534;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1448: goto B1448;
      1463: goto B1463;
      1470: goto B1470;
      1480: goto B1480;
      1485: goto B1485;
      1493: goto B1493;
      1500: goto B1500;
      1506: goto B1506;
      1509: goto B1509;
      1518: goto B1518;
      1525: goto B1525;
      1531: goto B1531;
      1534: goto B1534;
    else D.Trap('invalid continuation') end;
  B1448:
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
    if v5=0 then begin D.Step(1470); goto B1470 end else begin D.Step(1463); goto B1463 end;
  B1463:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1470;
    D.Enter(27,v4);
    Exit;
  B1470:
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
    begin D.Step(1480); goto B1480 end;
  B1480:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1518); goto B1518 end else begin D.Step(1485); goto B1485 end;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 75);
    if v3=0 then begin D.Step(1500); goto B1500 end else begin D.Step(1493); goto B1493 end;
  B1493:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1500;
    D.Enter(29,v4);
    Exit;
  B1500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1509); goto B1509 end else begin D.Step(1506); goto B1506 end;
  B1506:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1509); goto B1509 end;
  B1509:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1480); goto B1480 end;
  B1518:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1525;
    D.Enter(29,v4);
    Exit;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1534); goto B1534 end else begin D.Step(1531); goto B1531 end;
  B1531:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1534); goto B1534 end;
  B1534:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1535, B1554;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1535: goto B1535;
      1554: goto B1554;
    else D.Trap('invalid continuation') end;
  B1535:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(3)];
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 1554;
    D.Enter(29,D.Frame^);
    Exit;
  B1554:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1555, B1567, B1572, B1578, B1584, B1592, B1597, B1604, B1608, B1619, B1620, B1625, B1632, B1633, B1644;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1555: goto B1555;
      1567: goto B1567;
      1572: goto B1572;
      1578: goto B1578;
      1584: goto B1584;
      1592: goto B1592;
      1597: goto B1597;
      1604: goto B1604;
      1608: goto B1608;
      1619: goto B1619;
      1620: goto B1620;
      1625: goto B1625;
      1632: goto B1632;
      1633: goto B1633;
      1644: goto B1644;
    else D.Trap('invalid continuation') end;
  B1555:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1567;
    D.Enter(9,D.Frame^);
    Exit;
  B1567:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1572;
    D.Enter(10,D.Frame^);
    Exit;
  B1572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1620); goto B1620 end else begin D.Step(1578); goto B1578 end;
  B1578:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1592); goto B1592 end else begin D.Step(1584); goto B1584 end;
  B1584:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) * (v4));
    D.Words[D.Check(Int64(v1)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B1592:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1608); goto B1608 end else begin D.Step(1597); goto B1597 end;
  B1597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1604;
    D.Invoke(D.Target(8),25);
    Exit;
  B1604:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1608:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1619;
    D.Enter(20,D.Frame^);
    Exit;
  B1619:
    D.ReturnFrame();
    Exit;
  B1620:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1633); goto B1633 end else begin D.Step(1625); goto B1625 end;
  B1625:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1632;
    D.Invoke(D.Target(8),25);
    Exit;
  B1632:
    D.ReturnFrame();
    Exit;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1644;
    D.Enter(20,D.Frame^);
    Exit;
  B1644:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1645, B1657, B1663, B1677, B1681, B1686, B1694, B1704, B1705, B1716;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1645: goto B1645;
      1657: goto B1657;
      1663: goto B1663;
      1677: goto B1677;
      1681: goto B1681;
      1686: goto B1686;
      1694: goto B1694;
      1704: goto B1704;
      1705: goto B1705;
      1716: goto B1716;
    else D.Trap('invalid continuation') end;
  B1645:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1657;
    D.Enter(9,D.Frame^);
    Exit;
  B1657:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1681); goto B1681 end else begin D.Step(1663); goto B1663 end;
  B1663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (7));
    v4 := SarLongInt(v3,3 and 31);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 = 3);
    if v7=0 then begin D.Step(1716); goto B1716 end else begin D.Step(1677); goto B1677 end;
  B1677:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 4;
    D.ReturnFrame();
    Exit;
  B1681:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1705); goto B1705 end else begin D.Step(1686); goto B1686 end;
  B1686:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 7;
    v2 := D.Words[D.Global(3)];
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 1694;
    D.Invoke(D.Target(8),6);
    Exit;
  B1694:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 8;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Global(3)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1704;
    D.Invoke(D.Target(8),26);
    Exit;
  B1704:
    D.ReturnFrame();
    Exit;
  B1705:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1716;
    D.Enter(20,D.Frame^);
    Exit;
  B1716:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1717, B1730, B1741, B1752, B1755, B1776, B1797, B1818, B1826, B1834, B1842, B1850, B1858, B1866, B1874, B1882, B1890, B1898, B1906, B1911, B1912, B1917, B1918, B1923, B1924, B1928, B1929, B1933, B1934, B1938, B1939, B1943, B1944, B1948, B1949, B1954, B1955, B1960, B1961, B1966, B1967, B1972, B1973, B1981, B1982, B1987;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1717: goto B1717;
      1730: goto B1730;
      1741: goto B1741;
      1752: goto B1752;
      1755: goto B1755;
      1776: goto B1776;
      1797: goto B1797;
      1818: goto B1818;
      1826: goto B1826;
      1834: goto B1834;
      1842: goto B1842;
      1850: goto B1850;
      1858: goto B1858;
      1866: goto B1866;
      1874: goto B1874;
      1882: goto B1882;
      1890: goto B1890;
      1898: goto B1898;
      1906: goto B1906;
      1911: goto B1911;
      1912: goto B1912;
      1917: goto B1917;
      1918: goto B1918;
      1923: goto B1923;
      1924: goto B1924;
      1928: goto B1928;
      1929: goto B1929;
      1933: goto B1933;
      1934: goto B1934;
      1938: goto B1938;
      1939: goto B1939;
      1943: goto B1943;
      1944: goto B1944;
      1948: goto B1948;
      1949: goto B1949;
      1954: goto B1954;
      1955: goto B1955;
      1960: goto B1960;
      1961: goto B1961;
      1966: goto B1966;
      1967: goto B1967;
      1972: goto B1972;
      1973: goto B1973;
      1981: goto B1981;
      1982: goto B1982;
      1987: goto B1987;
    else D.Trap('invalid continuation') end;
  B1717:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+419;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1741); goto B1741 end else begin D.Step(1730); goto B1730 end;
  B1730:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1741;
    D.Enter(20,D.Frame^);
    Exit;
  B1741:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=67));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1981); goto B1981 end else begin D.Step(1752); goto B1752 end;
  B1752:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(9),19);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(9),20);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*10);
    v9 := D.Words[D.Check(Int64(v8)+9)];
    D.Words[D.Check(Int64(v3)+1)] := v9;
    D.ReturnFrame();
    Exit;
  B1776:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(9),19);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(9),20);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*10);
    v9 := D.Words[D.Check(Int64(v8)+9)];
    D.Words[D.Check(Int64(v3)+1)] := v9;
    D.ReturnFrame();
    Exit;
  B1797:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(9),19);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(9),20);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*10);
    v9 := D.Words[D.Check(Int64(v8)+9)];
    D.Words[D.Check(Int64(v3)+1)] := v9;
    D.ReturnFrame();
    Exit;
  B1818:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 1;
    D.ReturnFrame();
    Exit;
  B1826:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 1;
    D.ReturnFrame();
    Exit;
  B1834:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 4;
    D.ReturnFrame();
    Exit;
  B1842:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 4;
    D.ReturnFrame();
    Exit;
  B1850:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 4;
    D.ReturnFrame();
    Exit;
  B1858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 4;
    D.ReturnFrame();
    Exit;
  B1866:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 8;
    D.ReturnFrame();
    Exit;
  B1874:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 8;
    D.ReturnFrame();
    Exit;
  B1882:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 8;
    D.ReturnFrame();
    Exit;
  B1890:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 8;
    D.ReturnFrame();
    Exit;
  B1898:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 8;
    D.ReturnFrame();
    Exit;
  B1906:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1911;
    D.Enter(10,D.Frame^);
    Exit;
  B1911:
    D.ReturnFrame();
    Exit;
  B1912:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1917;
    D.Enter(10,D.Frame^);
    Exit;
  B1917:
    D.ReturnFrame();
    Exit;
  B1918:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1923;
    D.Enter(10,D.Frame^);
    Exit;
  B1923:
    D.ReturnFrame();
    Exit;
  B1924:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1928;
    D.Enter(26,D.Frame^);
    Exit;
  B1928:
    D.ReturnFrame();
    Exit;
  B1929:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1933;
    D.Enter(26,D.Frame^);
    Exit;
  B1933:
    D.ReturnFrame();
    Exit;
  B1934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1938;
    D.Enter(30,D.Frame^);
    Exit;
  B1938:
    D.ReturnFrame();
    Exit;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1943;
    D.Enter(30,D.Frame^);
    Exit;
  B1943:
    D.ReturnFrame();
    Exit;
  B1944:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1948;
    D.Enter(31,D.Frame^);
    Exit;
  B1948:
    D.ReturnFrame();
    Exit;
  B1949:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1954;
    D.Enter(10,D.Frame^);
    Exit;
  B1954:
    D.ReturnFrame();
    Exit;
  B1955:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1960;
    D.Enter(10,D.Frame^);
    Exit;
  B1960:
    D.ReturnFrame();
    Exit;
  B1961:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1966;
    D.Enter(10,D.Frame^);
    Exit;
  B1966:
    D.ReturnFrame();
    Exit;
  B1967:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1972;
    D.Enter(10,D.Frame^);
    Exit;
  B1972:
    D.ReturnFrame();
    Exit;
  B1973:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 4;
    D.ReturnFrame();
    Exit;
  B1981:
    v1 := D.Argument();
    begin D.Step(1982); goto B1982 end;
  B1982:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1987;
    D.Enter(10,D.Frame^);
    Exit;
  B1987:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1988, B2010, B2013, B2019, B2021, B2027, B2029, B2033, B2036, B2041, B2049, B2056, B2063, B2067, B2070, B2071, B2072, B2075;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1988: goto B1988;
      2010: goto B2010;
      2013: goto B2013;
      2019: goto B2019;
      2021: goto B2021;
      2027: goto B2027;
      2029: goto B2029;
      2033: goto B2033;
      2036: goto B2036;
      2041: goto B2041;
      2049: goto B2049;
      2056: goto B2056;
      2063: goto B2063;
      2067: goto B2067;
      2070: goto B2070;
      2071: goto B2071;
      2072: goto B2072;
      2075: goto B2075;
    else D.Trap('invalid continuation') end;
  B1988:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+487;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := Ord((v7>=0) and (v7<=64));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(2071); goto B2071 end else begin D.Step(2010); goto B2010 end;
  B2010:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2013:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2019;
    D.Invoke(D.Target(9),8);
    Exit;
  B2019:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2027); goto B2027 end end else begin D.Step(2021); goto B2021 end;
  B2021:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2027;
    D.Invoke(D.Target(9),11);
    Exit;
  B2027:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2067); goto B2067 end else begin D.Step(2029); goto B2029 end;
  B2029:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2033;
    D.Enter(18,D.Frame^);
    Exit;
  B2033:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2036;
    D.Enter(1,D.Frame^);
    Exit;
  B2036:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2041;
    D.Invoke(D.Target(8),18);
    Exit;
  B2041:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(3)];
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 2049;
    D.Invoke(D.Target(8),6);
    Exit;
  B2049:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2056;
    D.Enter(10,D.Frame^);
    Exit;
  B2056:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2063;
    D.Invoke(D.Target(8),25);
    Exit;
  B2063:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2067:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2070;
    D.Enter(10,D.Frame^);
    Exit;
  B2070:
    D.ReturnFrame();
    Exit;
  B2071:
    v1 := D.Argument();
    begin D.Step(2072); goto B2072 end;
  B2072:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2075;
    D.Enter(10,D.Frame^);
    Exit;
  B2075:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2076, B2088, B2097, B2100, B2111, B2112, B2120, B2124, B2128, B2132, B2136, B2140, B2144, B2148, B2152, B2156, B2160, B2164, B2168, B2172, B2176, B2180, B2184, B2188, B2192, B2197, B2205, B2209, B2213, B2218, B2226, B2230, B2234, B2239, B2247, B2251, B2255, B2259;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2076: goto B2076;
      2088: goto B2088;
      2097: goto B2097;
      2100: goto B2100;
      2111: goto B2111;
      2112: goto B2112;
      2120: goto B2120;
      2124: goto B2124;
      2128: goto B2128;
      2132: goto B2132;
      2136: goto B2136;
      2140: goto B2140;
      2144: goto B2144;
      2148: goto B2148;
      2152: goto B2152;
      2156: goto B2156;
      2160: goto B2160;
      2164: goto B2164;
      2168: goto B2168;
      2172: goto B2172;
      2176: goto B2176;
      2180: goto B2180;
      2184: goto B2184;
      2188: goto B2188;
      2192: goto B2192;
      2197: goto B2197;
      2205: goto B2205;
      2209: goto B2209;
      2213: goto B2213;
      2218: goto B2218;
      2226: goto B2226;
      2230: goto B2230;
      2234: goto B2234;
      2239: goto B2239;
      2247: goto B2247;
      2251: goto B2251;
      2255: goto B2255;
      2259: goto B2259;
    else D.Trap('invalid continuation') end;
  B2076:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+552;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2088;
    D.Enter(18,D.Frame^);
    Exit;
  B2088:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=13));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2255); goto B2255 end else begin D.Step(2097); goto B2097 end;
  B2097:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2100:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2111;
    D.Enter(20,D.Frame^);
    Exit;
  B2111:
    D.ReturnFrame();
    Exit;
  B2112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B2120:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2124;
    D.Invoke(D.Target(8),21);
    Exit;
  B2124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2132;
    D.Invoke(D.Target(8),21);
    Exit;
  B2132:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2140;
    D.Invoke(D.Target(8),21);
    Exit;
  B2140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2144:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2148;
    D.Invoke(D.Target(8),21);
    Exit;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2152:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2156;
    D.Invoke(D.Target(8),21);
    Exit;
  B2156:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2160:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2164;
    D.Invoke(D.Target(8),21);
    Exit;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2168:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2172;
    D.Invoke(D.Target(8),21);
    Exit;
  B2172:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2180;
    D.Invoke(D.Target(8),21);
    Exit;
  B2180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2184:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2188;
    D.Invoke(D.Target(8),21);
    Exit;
  B2188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2205); goto B2205 end else begin D.Step(2197); goto B2197 end;
  B2197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    D.ReturnFrame();
    Exit;
  B2205:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2209;
    D.Invoke(D.Target(8),21);
    Exit;
  B2209:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2213:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2226); goto B2226 end else begin D.Step(2218); goto B2218 end;
  B2218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    D.ReturnFrame();
    Exit;
  B2226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2230;
    D.Invoke(D.Target(8),21);
    Exit;
  B2230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2247); goto B2247 end else begin D.Step(2239); goto B2239 end;
  B2239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    D.ReturnFrame();
    Exit;
  B2247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2251;
    D.Invoke(D.Target(8),21);
    Exit;
  B2251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2255:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2259:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2260, B2279, B2282, B2288, B2290, B2296, B2298, B2302, B2303, B2306, B2307, B2308, B2311;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2260: goto B2260;
      2279: goto B2279;
      2282: goto B2282;
      2288: goto B2288;
      2290: goto B2290;
      2296: goto B2296;
      2298: goto B2298;
      2302: goto B2302;
      2303: goto B2303;
      2306: goto B2306;
      2307: goto B2307;
      2308: goto B2308;
      2311: goto B2311;
    else D.Trap('invalid continuation') end;
  B2260:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+566;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := Ord((v6>=0) and (v6<=64));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(2307); goto B2307 end else begin D.Step(2279); goto B2279 end;
  B2279:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2282:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2288;
    D.Invoke(D.Target(9),8);
    Exit;
  B2288:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2296); goto B2296 end end else begin D.Step(2290); goto B2290 end;
  B2290:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2296;
    D.Invoke(D.Target(9),11);
    Exit;
  B2296:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2303); goto B2303 end else begin D.Step(2298); goto B2298 end;
  B2298:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2302;
    D.Enter(18,D.Frame^);
    Exit;
  B2302:
    D.ReturnFrame();
    Exit;
  B2303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2306;
    D.Enter(12,D.Frame^);
    Exit;
  B2306:
    D.ReturnFrame();
    Exit;
  B2307:
    v1 := D.Argument();
    begin D.Step(2308); goto B2308 end;
  B2308:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2311;
    D.Enter(12,D.Frame^);
    Exit;
  B2311:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2312, B2333, B2339, B2344, B2348, B2353, B2355, B2360, B2368, B2374, B2387, B2392, B2400, B2425, B2430, B2434, B2453, B2459, B2471, B2476, B2479, B2484, B2488, B2490, B2502, B2507, B2511, B2533, B2537;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2312: goto B2312;
      2333: goto B2333;
      2339: goto B2339;
      2344: goto B2344;
      2348: goto B2348;
      2353: goto B2353;
      2355: goto B2355;
      2360: goto B2360;
      2368: goto B2368;
      2374: goto B2374;
      2387: goto B2387;
      2392: goto B2392;
      2400: goto B2400;
      2425: goto B2425;
      2430: goto B2430;
      2434: goto B2434;
      2453: goto B2453;
      2459: goto B2459;
      2471: goto B2471;
      2476: goto B2476;
      2479: goto B2479;
      2484: goto B2484;
      2488: goto B2488;
      2490: goto B2490;
      2502: goto B2502;
      2507: goto B2507;
      2511: goto B2511;
      2533: goto B2533;
      2537: goto B2537;
    else D.Trap('invalid continuation') end;
  B2312:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(9),19);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(9),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2333;
    D.Enter(21,D.Frame^);
    Exit;
  B2333:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2339;
    D.Enter(21,D.Frame^);
    Exit;
  B2339:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2344;
    D.Invoke(D.Target(8),6);
    Exit;
  B2344:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(2355); goto B2355 end else begin D.Step(2348); goto B2348 end;
  B2348:
    D.ResultWord(124);
    PC := 2353;
    D.Invoke(D.Target(4),1);
    Exit;
  B2353:
    begin D.Step(2360); goto B2360 end;
  B2355:
    D.ResultWord(114);
    PC := 2360;
    D.Invoke(D.Target(4),1);
    Exit;
  B2360:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(0);
    PC := 2368;
    D.Invoke(D.Target(4),1);
    Exit;
  B2368:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2453); goto B2453 end else begin D.Step(2374); goto B2374 end;
  B2374:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := Ord(v5 < 65536);
    if v6=0 then begin D.Step(2453); goto B2453 end else begin D.Step(2387); goto B2387 end;
  B2387:
    D.ResultWord(117);
    PC := 2392;
    D.Invoke(D.Target(4),1);
    Exit;
  B2392:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(0);
    PC := 2400;
    D.Invoke(D.Target(4),1);
    Exit;
  B2400:
    v1 := D.ExternalWord(D.Target(8),6);
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 2;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(Int64(v4)+1)] := v9;
    v10 := D.Words[D.Global(3)];
    D.ResultWord(6);
    D.ResultWord(v10);
    PC := 2425;
    D.Invoke(D.Target(8),6);
    Exit;
  B2425:
    D.ResultWord(118);
    PC := 2430;
    D.Invoke(D.Target(4),1);
    Exit;
  B2430:
    D.ResultWord(2);
    PC := 2434;
    D.Invoke(D.Target(4),1);
    Exit;
  B2434:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(4),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.ExternalWord(D.Target(4),4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    begin D.Step(2511); goto B2511 end;
  B2453:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2490); goto B2490 end else begin D.Step(2459); goto B2459 end;
  B2459:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v7;
    PC := 2471;
    D.Invoke(D.Target(8),12);
    Exit;
  B2471:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2476;
    D.Invoke(D.Target(8),6);
    Exit;
  B2476:
    PC := 2479;
    D.Invoke(D.Target(8),11);
    Exit;
  B2479:
    D.ResultWord(114);
    PC := 2484;
    D.Invoke(D.Target(4),1);
    Exit;
  B2484:
    D.ResultWord(2);
    PC := 2488;
    D.Invoke(D.Target(4),1);
    Exit;
  B2488:
    begin D.Step(2511); goto B2511 end;
  B2490:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+1)] := v6;
    v7 := D.Words[D.Global(3)];
    D.ResultWord(6);
    D.ResultWord(v7);
    PC := 2502;
    D.Invoke(D.Target(8),6);
    Exit;
  B2502:
    D.ResultWord(118);
    PC := 2507;
    D.Invoke(D.Target(4),1);
    Exit;
  B2507:
    D.ResultWord(2);
    PC := 2511;
    D.Invoke(D.Target(4),1);
    Exit;
  B2511:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(4),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.ExternalWord(D.Target(4),4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    D.ResultWord(205);
    PC := 2533;
    D.Invoke(D.Target(4),1);
    Exit;
  B2533:
    D.ResultWord(4);
    PC := 2537;
    D.Invoke(D.Target(4),1);
    Exit;
  B2537:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2538, B2558, B2561, B2567, B2570, B2574, B2590, B2594, B2601, B2606, B2611, B2627, B2631, B2633, B2638, B2649, B2654, B2658, B2665, B2670, B2673, B2680, B2683, B2688, B2692, B2714, B2718, B2723, B2726;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2538: goto B2538;
      2558: goto B2558;
      2561: goto B2561;
      2567: goto B2567;
      2570: goto B2570;
      2574: goto B2574;
      2590: goto B2590;
      2594: goto B2594;
      2601: goto B2601;
      2606: goto B2606;
      2611: goto B2611;
      2627: goto B2627;
      2631: goto B2631;
      2633: goto B2633;
      2638: goto B2638;
      2649: goto B2649;
      2654: goto B2654;
      2658: goto B2658;
      2665: goto B2665;
      2670: goto B2670;
      2673: goto B2673;
      2680: goto B2680;
      2683: goto B2683;
      2688: goto B2688;
      2692: goto B2692;
      2714: goto B2714;
      2718: goto B2718;
      2723: goto B2723;
      2726: goto B2726;
    else D.Trap('invalid continuation') end;
  B2538:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v8 = 0);
    if v9=0 then begin D.Step(2561); goto B2561 end else begin D.Step(2558); goto B2558 end;
  B2558:
    D.Trap('TRAP 72');
    Exit;
  B2561:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2590); goto B2590 end else begin D.Step(2567); goto B2567 end;
  B2567:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2570;
    D.Enter(2,D.Frame^);
    Exit;
  B2570:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2574;
    D.Invoke(D.Target(8),19);
    Exit;
  B2574:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+0)] := 10;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    begin D.Step(2594); goto B2594 end;
  B2590:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(2594); goto B2594 end;
  B2594:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2601;
    D.Enter(1,D.Frame^);
    Exit;
  B2601:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2606;
    D.IndirectCall();
    Exit;
  B2606:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2611;
    D.Invoke(D.Target(8),18);
    Exit;
  B2611:
    v1 := D.ExternalWord(D.Target(8),5);
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(2631); goto B2631 end else begin D.Step(2627); goto B2627 end;
  B2627:
    D.Words[D.Check(D.Frame^+11)] := 2;
    begin D.Step(2633); goto B2633 end;
  B2631:
    D.Words[D.Check(D.Frame^+11)] := 3;
    begin D.Step(2633); goto B2633 end;
  B2633:
    D.ResultWord(35);
    PC := 2638;
    D.Invoke(D.Target(4),1);
    Exit;
  B2638:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 2649;
    D.Invoke(D.Target(4),1);
    Exit;
  B2649:
    D.ResultWord(124);
    PC := 2654;
    D.Invoke(D.Target(4),1);
    Exit;
  B2654:
    D.ResultWord(0);
    PC := 2658;
    D.Invoke(D.Target(4),1);
    Exit;
  B2658:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+10)] := v1;
    PC := 2665;
    D.Invoke(D.Target(8),12);
    Exit;
  B2665:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2670;
    D.Invoke(D.Target(8),18);
    Exit;
  B2670:
    PC := 2673;
    D.Invoke(D.Target(8),10);
    Exit;
  B2673:
    v1 := D.ExternalWord(D.Target(8),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2680;
    D.Invoke(D.Target(8),6);
    Exit;
  B2680:
    PC := 2683;
    D.Invoke(D.Target(8),11);
    Exit;
  B2683:
    D.ResultWord(125);
    PC := 2688;
    D.Invoke(D.Target(4),1);
    Exit;
  B2688:
    D.ResultWord(2);
    PC := 2692;
    D.Invoke(D.Target(4),1);
    Exit;
  B2692:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.ExternalWord(D.Target(4),3);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(4),4);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    D.ResultWord(205);
    PC := 2714;
    D.Invoke(D.Target(4),1);
    Exit;
  B2714:
    D.ResultWord(4);
    PC := 2718;
    D.Invoke(D.Target(4),1);
    Exit;
  B2718:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2723;
    D.Invoke(D.Target(8),18);
    Exit;
  B2723:
    PC := 2726;
    D.Invoke(D.Target(8),10);
    Exit;
  B2726:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2727, B2746, B2749, B2760, B2764, B2777, B2785, B2791, B2793, B2800, B2802, B2810, B2816, B2818, B2825, B2827, B2836, B2860, B2861, B2888, B2891, B2900, B2906, B2909, B2911, B2918, B2924, B2928, B2933, B2939, B2950, B2954, B2957, B2970, B2974, B2976, B2983, B2988, B3004, B3010, B3014, B3022, B3026, B3031, B3040, B3042, B3047, B3056, B3058, B3063, B3072, B3077, B3086, B3088, B3089, B3092, B3101, B3103, B3108, B3113, B3121, B3124, B3134, B3153, B3161, B3165, B3170, B3175, B3180, B3182, B3187, B3192, B3209, B3222, B3228;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2727: goto B2727;
      2746: goto B2746;
      2749: goto B2749;
      2760: goto B2760;
      2764: goto B2764;
      2777: goto B2777;
      2785: goto B2785;
      2791: goto B2791;
      2793: goto B2793;
      2800: goto B2800;
      2802: goto B2802;
      2810: goto B2810;
      2816: goto B2816;
      2818: goto B2818;
      2825: goto B2825;
      2827: goto B2827;
      2836: goto B2836;
      2860: goto B2860;
      2861: goto B2861;
      2888: goto B2888;
      2891: goto B2891;
      2900: goto B2900;
      2906: goto B2906;
      2909: goto B2909;
      2911: goto B2911;
      2918: goto B2918;
      2924: goto B2924;
      2928: goto B2928;
      2933: goto B2933;
      2939: goto B2939;
      2950: goto B2950;
      2954: goto B2954;
      2957: goto B2957;
      2970: goto B2970;
      2974: goto B2974;
      2976: goto B2976;
      2983: goto B2983;
      2988: goto B2988;
      3004: goto B3004;
      3010: goto B3010;
      3014: goto B3014;
      3022: goto B3022;
      3026: goto B3026;
      3031: goto B3031;
      3040: goto B3040;
      3042: goto B3042;
      3047: goto B3047;
      3056: goto B3056;
      3058: goto B3058;
      3063: goto B3063;
      3072: goto B3072;
      3077: goto B3077;
      3086: goto B3086;
      3088: goto B3088;
      3089: goto B3089;
      3092: goto B3092;
      3101: goto B3101;
      3103: goto B3103;
      3108: goto B3108;
      3113: goto B3113;
      3121: goto B3121;
      3124: goto B3124;
      3134: goto B3134;
      3153: goto B3153;
      3161: goto B3161;
      3165: goto B3165;
      3170: goto B3170;
      3175: goto B3175;
      3180: goto B3180;
      3182: goto B3182;
      3187: goto B3187;
      3192: goto B3192;
      3209: goto B3209;
      3222: goto B3222;
      3228: goto B3228;
    else D.Trap('invalid continuation') end;
  B2727:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+633;
    D.Words[D.Check(D.Frame^+16)] := v3;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 62);
    if v6=0 then begin D.Step(2749); goto B2749 end else begin D.Step(2746); goto B2746 end;
  B2746:
    D.Trap('TRAP 72');
    Exit;
  B2749:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+13)] := v3;
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2760;
    D.Enter(10,D.Frame^);
    Exit;
  B2760:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2764;
    D.Enter(21,D.Frame^);
    Exit;
  B2764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 4;
    D.Words[D.Check(D.Frame^+7)] := 4;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2777;
    D.Enter(18,D.Frame^);
    Exit;
  B2777:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 19);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2791); goto B2791 end end else begin D.Step(2785); goto B2785 end;
  B2785:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    D.ResultWord(v3);
    begin D.Step(2791); goto B2791 end;
  B2791:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2802); goto B2802 end else begin D.Step(2793); goto B2793 end;
  B2793:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2800;
    D.Enter(32,D.Frame^);
    Exit;
  B2800:
    begin D.Step(2976); goto B2976 end;
  B2802:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 17);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2816); goto B2816 end end else begin D.Step(2810); goto B2810 end;
  B2810:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 22);
    D.ResultWord(v3);
    begin D.Step(2816); goto B2816 end;
  B2816:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2827); goto B2827 end else begin D.Step(2818); goto B2818 end;
  B2818:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2825;
    D.Enter(32,D.Frame^);
    Exit;
  B2825:
    begin D.Step(2976); goto B2976 end;
  B2827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(2861); goto B2861 end else begin D.Step(2836); goto B2836 end;
  B2836:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(9),19);
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+13)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.ExternalWord(D.Target(9),20);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Check(Int64(v5)+Int64(v7)*10);
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v4) - (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := LongInt(Int64(v11) * (v12));
    D.ResultWord(v1);
    D.ResultWord(v13);
    PC := 2860;
    D.Enter(1,D.Frame^);
    Exit;
  B2860:
    D.ReturnFrame();
    Exit;
  B2861:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 31);
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.ExternalWord(D.Target(9),19);
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+13)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.ExternalWord(D.Target(9),20);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Check(Int64(v5)+Int64(v7)*10);
    D.Words[D.Check(D.Frame^+15)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    PC := 2888;
    D.Invoke(D.Target(8),21);
    Exit;
  B2888:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(2911); goto B2911 end else begin D.Step(2891); goto B2891 end;
  B2891:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2900;
    D.IndirectCall();
    Exit;
  B2900:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2906;
    D.Invoke(D.Target(8),18);
    Exit;
  B2906:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2909;
    D.Enter(16,D.Frame^);
    Exit;
  B2909:
    begin D.Step(2933); goto B2933 end;
  B2911:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2918;
    D.IndirectCall();
    Exit;
  B2918:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2924;
    D.Invoke(D.Target(8),18);
    Exit;
  B2924:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(2933); goto B2933 end else begin D.Step(2928); goto B2928 end;
  B2928:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2933;
    D.Invoke(D.Target(8),6);
    Exit;
  B2933:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2954); goto B2954 end else begin D.Step(2939); goto B2939 end;
  B2939:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := Ord(v5 <= 65535);
    if v6=0 then begin D.Step(2954); goto B2954 end else begin D.Step(2950); goto B2950 end;
  B2950:
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(2957); goto B2957 end;
  B2954:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2957); goto B2957 end;
  B2957:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := Ord(v7 <= 65535);
    if v8=0 then begin D.Step(2974); goto B2974 end else begin D.Step(2970); goto B2970 end;
  B2970:
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(2976); goto B2976 end;
  B2974:
    D.Words[D.Check(D.Frame^+7)] := 4;
    begin D.Step(2976); goto B2976 end;
  B2976:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(276) shr (v1 and 31)));
    if v2=0 then begin D.Step(3103); goto B3103 end else begin D.Step(2983); goto B2983 end;
  B2983:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2988;
    D.Invoke(D.Target(8),17);
    Exit;
  B2988:
    v1 := D.ExternalWord(D.Target(8),5);
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3010); goto B3010 end else begin D.Step(3004); goto B3004 end;
  B3004:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 2;
    begin D.Step(3014); goto B3014 end;
  B3010:
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.Words[D.Check(D.Frame^+10)] := 3;
    begin D.Step(3014); goto B3014 end;
  B3014:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(3088); goto B3088 end else begin D.Step(3022); goto B3022 end;
  B3022:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3026:
    D.ResultWord(208);
    PC := 3031;
    D.Invoke(D.Target(4),1);
    Exit;
  B3031:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 3040;
    D.Invoke(D.Target(4),1);
    Exit;
  B3040:
    begin D.Step(3092); goto B3092 end;
  B3042:
    D.ResultWord(209);
    PC := 3047;
    D.Invoke(D.Target(4),1);
    Exit;
  B3047:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 3056;
    D.Invoke(D.Target(4),1);
    Exit;
  B3056:
    begin D.Step(3092); goto B3092 end;
  B3058:
    D.ResultWord(209);
    PC := 3063;
    D.Invoke(D.Target(4),1);
    Exit;
  B3063:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 3072;
    D.Invoke(D.Target(4),1);
    Exit;
  B3072:
    D.ResultWord(209);
    PC := 3077;
    D.Invoke(D.Target(4),1);
    Exit;
  B3077:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 3086;
    D.Invoke(D.Target(4),1);
    Exit;
  B3086:
    begin D.Step(3092); goto B3092 end;
  B3088:
    v1 := D.Argument();
    begin D.Step(3089); goto B3089 end;
  B3089:
    D.Trap('TRAP 69');
    Exit;
  B3092:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3014); goto B3014 end else begin D.Step(3101); goto B3101 end;
  B3101:
    begin D.Step(3222); goto B3222 end;
  B3103:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(3222); goto B3222 end else begin D.Step(3108); goto B3108 end;
  B3108:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(3153); goto B3153 end else begin D.Step(3113); goto B3113 end;
  B3113:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(3)];
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 3121;
    D.Invoke(D.Target(8),18);
    Exit;
  B3121:
    PC := 3124;
    D.Invoke(D.Target(8),13);
    Exit;
  B3124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Pool()+631;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(5);
    PC := 3134;
    D.Invoke(D.Target(10),1);
    Exit;
  B3134:
    v1 := D.ExternalAddress(D.Target(8),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(8),5);
    v3 := D.ExternalWord(D.Target(8),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    begin D.Step(3209); goto B3209 end;
  B3153:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3161;
    D.Invoke(D.Target(8),18);
    Exit;
  B3161:
    D.ResultWord(2);
    PC := 3165;
    D.Invoke(D.Target(8),1);
    Exit;
  B3165:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(3182); goto B3182 end else begin D.Step(3170); goto B3170 end;
  B3170:
    D.ResultWord(247);
    PC := 3175;
    D.Invoke(D.Target(4),1);
    Exit;
  B3175:
    D.ResultWord(225);
    PC := 3180;
    D.Invoke(D.Target(4),1);
    Exit;
  B3180:
    begin D.Step(3192); goto B3192 end;
  B3182:
    D.ResultWord(246);
    PC := 3187;
    D.Invoke(D.Target(4),1);
    Exit;
  B3187:
    D.ResultWord(225);
    PC := 3192;
    D.Invoke(D.Target(4),1);
    Exit;
  B3192:
    v1 := D.ExternalAddress(D.Target(8),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(8),5);
    v3 := D.ExternalWord(D.Target(8),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    begin D.Step(3209); goto B3209 end;
  B3209:
    v1 := D.ExternalWord(D.Target(8),6);
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    begin D.Step(3222); goto B3222 end;
  B3222:
    v1 := D.ExternalWord(D.Target(8),2);
    D.ResultWord(v1);
    PC := 3228;
    D.Invoke(D.Target(8),22);
    Exit;
  B3228:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B3235, B3247, B3258, B3265, B3272, B3274, B3285, B3291, B3314, B3327, B3331;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3235: goto B3235;
      3247: goto B3247;
      3258: goto B3258;
      3265: goto B3265;
      3272: goto B3272;
      3274: goto B3274;
      3285: goto B3285;
      3291: goto B3291;
      3314: goto B3314;
      3327: goto B3327;
      3331: goto B3331;
    else D.Trap('invalid continuation') end;
  B3235:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 63);
    if v5=0 then begin D.Step(3258); goto B3258 end else begin D.Step(3247); goto B3247 end;
  B3247:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3258;
    D.Enter(20,D.Frame^);
    Exit;
  B3258:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3272); goto B3272 end end else begin D.Step(3265); goto B3265 end;
  B3265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 6);
    D.ResultWord(v4);
    begin D.Step(3272); goto B3272 end;
  B3272:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3285); goto B3285 end else begin D.Step(3274); goto B3274 end;
  B3274:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3285;
    D.Enter(20,D.Frame^);
    Exit;
  B3285:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3291;
    D.Enter(18,D.Frame^);
    Exit;
  B3291:
    v1 := D.ExternalWord(D.Target(9),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(9),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v8 <> 4);
    if v9=0 then begin D.Step(3327); goto B3327 end else begin D.Step(3314); goto B3314 end;
  B3314:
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
    PC := 3327;
    D.Enter(20,D.Frame^);
    Exit;
  B3327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3331;
    D.Enter(1,D.Frame^);
    Exit;
  B3331:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3332, B3348, B3350, B3356, B3357, B3364, B3371, B3374, B3385, B3396, B3407, B3414, B3425, B3436, B3447, B3458, B3469, B3480, B3481, B3486;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3332: goto B3332;
      3348: goto B3348;
      3350: goto B3350;
      3356: goto B3356;
      3357: goto B3357;
      3364: goto B3364;
      3371: goto B3371;
      3374: goto B3374;
      3385: goto B3385;
      3396: goto B3396;
      3407: goto B3407;
      3414: goto B3414;
      3425: goto B3425;
      3436: goto B3436;
      3447: goto B3447;
      3458: goto B3458;
      3469: goto B3469;
      3480: goto B3480;
      3481: goto B3481;
      3486: goto B3486;
    else D.Trap('invalid continuation') end;
  B3332:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+637;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 3348;
    D.Invoke(D.Target(9),8);
    Exit;
  B3348:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3357); goto B3357 end else begin D.Step(3350); goto B3350 end;
  B3350:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3356;
    D.Enter(18,D.Frame^);
    Exit;
  B3356:
    D.ReturnFrame();
    Exit;
  B3357:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3364;
    D.IndirectCall();
    Exit;
  B3364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=14));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(3480); goto B3480 end else begin D.Step(3371); goto B3371 end;
  B3371:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B3385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B3396:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B3407:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3414:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 11;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3447:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3458:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3480:
    v1 := D.Argument();
    begin D.Step(3481); goto B3481 end;
  B3481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3486;
    D.Invoke(D.Target(8),18);
    Exit;
  B3486:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B3493, B3509, B3524, B3531, B3556;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3493: goto B3493;
      3509: goto B3509;
      3524: goto B3524;
      3531: goto B3531;
      3556: goto B3556;
    else D.Trap('invalid continuation') end;
  B3493:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.ResultWord(v5);
    PC := 3509;
    D.Invoke(D.Target(9),4);
    Exit;
  B3509:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 6;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    begin D.Step(3524); goto B3524 end;
  B3524:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3556); goto B3556 end else begin D.Step(3531); goto B3531 end;
  B3531:
    v1 := D.ExternalWord(D.Target(9),6);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(9),7);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (7));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Bytes[D.ByteIndex(v8,v6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v9);
    v10 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v11)],1);
    begin D.Step(3524); goto B3524 end;
  B3556:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B3557, B3569, B3572, B3582, B3588;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3557: goto B3557;
      3569: goto B3569;
      3572: goto B3572;
      3582: goto B3582;
      3588: goto B3588;
    else D.Trap('invalid continuation') end;
  B3557:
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
    PC := 3569;
    D.Invoke(D.Target(9),8);
    Exit;
  B3569:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3582); goto B3582 end else begin D.Step(3572); goto B3572 end;
  B3572:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+652;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3582;
    D.Enter(20,D.Frame^);
    Exit;
  B3582:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3588;
    D.Enter(18,D.Frame^);
    Exit;
  B3588:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B3589, B3601, B3604, B3614, B3620, B3623;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3589: goto B3589;
      3601: goto B3601;
      3604: goto B3604;
      3614: goto B3614;
      3620: goto B3620;
      3623: goto B3623;
    else D.Trap('invalid continuation') end;
  B3589:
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
    PC := 3601;
    D.Invoke(D.Target(9),8);
    Exit;
  B3601:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3614); goto B3614 end else begin D.Step(3604); goto B3604 end;
  B3604:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+656;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3614;
    D.Enter(20,D.Frame^);
    Exit;
  B3614:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3620;
    D.Enter(18,D.Frame^);
    Exit;
  B3620:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3623;
    D.Enter(1,D.Frame^);
    Exit;
  B3623:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3624, B3648, B3659;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3624: goto B3624;
      3648: goto B3648;
      3659: goto B3659;
    else D.Trap('invalid continuation') end;
  B3624:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(9),11);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(9),12);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Check(Int64(v3)+Int64(v5)*7);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(3659); goto B3659 end else begin D.Step(3648); goto B3648 end;
  B3648:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3659;
    D.Enter(20,D.Frame^);
    Exit;
  B3659:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3670, B3685, B3696, B3703, B3721, B3728, B3746, B3753, B3757, B3758, B3769;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3670: goto B3670;
      3685: goto B3685;
      3696: goto B3696;
      3703: goto B3703;
      3721: goto B3721;
      3728: goto B3728;
      3746: goto B3746;
      3753: goto B3753;
      3757: goto B3757;
      3758: goto B3758;
      3769: goto B3769;
    else D.Trap('invalid continuation') end;
  B3670:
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
    if v5=0 then begin D.Step(3696); goto B3696 end else begin D.Step(3685); goto B3685 end;
  B3685:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3696;
    D.Enter(20,D.Frame^);
    Exit;
  B3696:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(3721); goto B3721 end else begin D.Step(3703); goto B3703 end;
  B3703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(9),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(9),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.ForwardWords(v1,v7,4);
    D.ReturnFrame();
    Exit;
  B3721:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(3746); goto B3746 end else begin D.Step(3728); goto B3728 end;
  B3728:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(9),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(9),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.ForwardWords(v1,v7,4);
    D.ReturnFrame();
    Exit;
  B3746:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(3758); goto B3758 end else begin D.Step(3753); goto B3753 end;
  B3753:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3757;
    D.Enter(37,D.Frame^);
    Exit;
  B3757:
    D.ReturnFrame();
    Exit;
  B3758:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3769;
    D.Enter(20,D.Frame^);
    Exit;
  B3769:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B3770, B3779, B3782, B3803, B3812, B3818;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3770: goto B3770;
      3779: goto B3779;
      3782: goto B3782;
      3803: goto B3803;
      3812: goto B3812;
      3818: goto B3818;
    else D.Trap('invalid continuation') end;
  B3770:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(3782); goto B3782 end else begin D.Step(3779); goto B3779 end;
  B3779:
    D.Trap('TRAP 72');
    Exit;
  B3782:
    v1 := D.ExternalWord(D.Target(9),11);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(8),3);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(9),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(3818); goto B3818 end else begin D.Step(3803); goto B3803 end;
  B3803:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 3812;
    D.Invoke(D.Target(9),4);
    Exit;
  B3812:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    D.ReturnFrame();
    Exit;
  B3818:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 7;
    v4 := D.ExternalWord(D.Target(9),11);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.ExternalWord(D.Target(8),3);
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(9),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*7);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := LongInt(Int64(v8) + (4));
    v10 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v9)],v10);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    v14 := -(v13);
    D.Words[D.Check(Int64(v11)+2)] := v14;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B3851, B3861, B3864, B3881, B3885, B3901, B3916, B3921, B3926, B3930, B3935, B3940, B3945, B3947, B3952, B3957, B3961, B3966, B3970, B3975, B3979, B3984, B3989, B3994, B3999, B4004, B4009, B4014;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3851: goto B3851;
      3861: goto B3861;
      3864: goto B3864;
      3881: goto B3881;
      3885: goto B3885;
      3901: goto B3901;
      3916: goto B3916;
      3921: goto B3921;
      3926: goto B3926;
      3930: goto B3930;
      3935: goto B3935;
      3940: goto B3940;
      3945: goto B3945;
      3947: goto B3947;
      3952: goto B3952;
      3957: goto B3957;
      3961: goto B3961;
      3966: goto B3966;
      3970: goto B3970;
      3975: goto B3975;
      3979: goto B3979;
      3984: goto B3984;
      3989: goto B3989;
      3994: goto B3994;
      3999: goto B3999;
      4004: goto B4004;
      4009: goto B4009;
      4014: goto B4014;
    else D.Trap('invalid continuation') end;
  B3851:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3864); goto B3864 end else begin D.Step(3861); goto B3861 end;
  B3861:
    D.Trap('TRAP 72');
    Exit;
  B3864:
    v1 := D.ExternalWord(D.Target(8),6);
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 3881;
    D.Invoke(D.Target(8),2);
    Exit;
  B3881:
    D.ResultWord(2);
    PC := 3885;
    D.Invoke(D.Target(8),1);
    Exit;
  B3885:
    v1 := D.ExternalWord(D.Target(8),5);
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(3916); goto B3916 end else begin D.Step(3901); goto B3901 end;
  B3901:
    v1 := D.ExternalWord(D.Target(8),5);
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 1;
    begin D.Step(3921); goto B3921 end;
  B3916:
    D.ResultWord(145);
    PC := 3921;
    D.Invoke(D.Target(4),1);
    Exit;
  B3921:
    D.ResultWord(184);
    PC := 3926;
    D.Invoke(D.Target(4),1);
    Exit;
  B3926:
    D.ResultWord(1);
    PC := 3930;
    D.Invoke(D.Target(4),2);
    Exit;
  B3930:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 4);
    if v2=0 then begin D.Step(3947); goto B3947 end else begin D.Step(3935); goto B3935 end;
  B3935:
    D.ResultWord(211);
    PC := 3940;
    D.Invoke(D.Target(4),1);
    Exit;
  B3940:
    D.ResultWord(224);
    PC := 3945;
    D.Invoke(D.Target(4),1);
    Exit;
  B3945:
    begin D.Step(4014); goto B4014 end;
  B3947:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3961); goto B3961 end else begin D.Step(3952); goto B3952 end;
  B3952:
    D.ResultWord(181);
    PC := 3957;
    D.Invoke(D.Target(4),1);
    Exit;
  B3957:
    D.ResultWord(0);
    PC := 3961;
    D.Invoke(D.Target(4),1);
    Exit;
  B3961:
    D.ResultWord(186);
    PC := 3966;
    D.Invoke(D.Target(4),1);
    Exit;
  B3966:
    D.ResultWord(0);
    PC := 3970;
    D.Invoke(D.Target(4),2);
    Exit;
  B3970:
    D.ResultWord(227);
    PC := 3975;
    D.Invoke(D.Target(4),1);
    Exit;
  B3975:
    D.ResultWord(7);
    PC := 3979;
    D.Invoke(D.Target(4),1);
    Exit;
  B3979:
    D.ResultWord(209);
    PC := 3984;
    D.Invoke(D.Target(4),1);
    Exit;
  B3984:
    D.ResultWord(224);
    PC := 3989;
    D.Invoke(D.Target(4),1);
    Exit;
  B3989:
    D.ResultWord(209);
    PC := 3994;
    D.Invoke(D.Target(4),1);
    Exit;
  B3994:
    D.ResultWord(210);
    PC := 3999;
    D.Invoke(D.Target(4),1);
    Exit;
  B3999:
    D.ResultWord(73);
    PC := 4004;
    D.Invoke(D.Target(4),1);
    Exit;
  B4004:
    D.ResultWord(117);
    PC := 4009;
    D.Invoke(D.Target(4),1);
    Exit;
  B4009:
    v1 := -(7);
    D.ResultWord(v1);
    PC := 4014;
    D.Invoke(D.Target(4),1);
    Exit;
  B4014:
    v1 := D.ExternalWord(D.Target(8),6);
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    v5 := D.ExternalAddress(D.Target(8),4);
    Dec(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B4032, B4050, B4061, B4068, B4076, B4086, B4094, B4104, B4112, B4125, B4131, B4138, B4147, B4156, B4173, B4176, B4178, B4189, B4191, B4196, B4199, B4201, B4212, B4214, B4219, B4254, B4261, B4266, B4271, B4278, B4283, B4288, B4291, B4301, B4336, B4343, B4345, B4350, B4355, B4363, B4369, B4373, B4375, B4386, B4388, B4399, B4404, B4409, B4412, B4417, B4424, B4426, B4429, B4436, B4441, B4445, B4454;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      4032: goto B4032;
      4050: goto B4050;
      4061: goto B4061;
      4068: goto B4068;
      4076: goto B4076;
      4086: goto B4086;
      4094: goto B4094;
      4104: goto B4104;
      4112: goto B4112;
      4125: goto B4125;
      4131: goto B4131;
      4138: goto B4138;
      4147: goto B4147;
      4156: goto B4156;
      4173: goto B4173;
      4176: goto B4176;
      4178: goto B4178;
      4189: goto B4189;
      4191: goto B4191;
      4196: goto B4196;
      4199: goto B4199;
      4201: goto B4201;
      4212: goto B4212;
      4214: goto B4214;
      4219: goto B4219;
      4254: goto B4254;
      4261: goto B4261;
      4266: goto B4266;
      4271: goto B4271;
      4278: goto B4278;
      4283: goto B4283;
      4288: goto B4288;
      4291: goto B4291;
      4301: goto B4301;
      4336: goto B4336;
      4343: goto B4343;
      4345: goto B4345;
      4350: goto B4350;
      4355: goto B4355;
      4363: goto B4363;
      4369: goto B4369;
      4373: goto B4373;
      4375: goto B4375;
      4386: goto B4386;
      4388: goto B4388;
      4399: goto B4399;
      4404: goto B4404;
      4409: goto B4409;
      4412: goto B4412;
      4417: goto B4417;
      4424: goto B4424;
      4426: goto B4426;
      4429: goto B4429;
      4436: goto B4436;
      4441: goto B4441;
      4445: goto B4445;
      4454: goto B4454;
    else D.Trap('invalid continuation') end;
  B4032:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6 > 4);
    if v7=0 then begin D.Step(4061); goto B4061 end else begin D.Step(4050); goto B4050 end;
  B4050:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4061;
    D.Enter(20,D.Frame^);
    Exit;
  B4061:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4068;
    D.Enter(5,D.Frame^);
    Exit;
  B4068:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4076;
    D.Enter(21,D.Frame^);
    Exit;
  B4076:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4086;
    D.Enter(6,D.Frame^);
    Exit;
  B4086:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4094;
    D.Enter(21,D.Frame^);
    Exit;
  B4094:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4104;
    D.Enter(10,D.Frame^);
    Exit;
  B4104:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4112;
    D.Enter(21,D.Frame^);
    Exit;
  B4112:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(D.Frame^+12)] := v6;
    begin D.Step(4125); goto B4125 end;
  B4125:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4436); goto B4436 end else begin D.Step(4131); goto B4131 end;
  B4131:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(4350); goto B4350 end else begin D.Step(4138); goto B4138 end;
  B4138:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(4254); goto B4254 end else begin D.Step(4147); goto B4147 end;
  B4147:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(4254); goto B4254 end else begin D.Step(4156); goto B4156 end;
  B4156:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v7 < v8);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(4176); goto B4176 end end else begin D.Step(4173); goto B4173 end;
  B4173:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(4176); goto B4176 end;
  B4176:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4191); goto B4191 end else begin D.Step(4178); goto B4178 end;
  B4178:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+9;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4189;
    D.Enter(20,D.Frame^);
    Exit;
  B4189:
    begin D.Step(4429); goto B4429 end;
  B4191:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4199); goto B4199 end end else begin D.Step(4196); goto B4196 end;
  B4196:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(4199); goto B4199 end;
  B4199:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4214); goto B4214 end else begin D.Step(4201); goto B4201 end;
  B4201:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+9;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4212;
    D.Enter(20,D.Frame^);
    Exit;
  B4212:
    begin D.Step(4429); goto B4429 end;
  B4214:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4429); goto B4429 end else begin D.Step(4219); goto B4219 end;
  B4219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) - (v7));
    if (v8<0) or (v8>31) then D.Trap('range');
    D.Store(v8);
    if (v5<0) or (v5>31) then D.Trap('range');
    v9 := LongInt(Int64(v8) - (v5));
    v10 := Ord(v9 >= 0);
    v11 := LongInt(RorDWord(Cardinal(v10),1 and 31));
    v12 := SarLongInt(v11,v9 and 31);
    v13 := D.Take();
    v14 := LongInt(Int64(31) - (v13));
    v15 := LongInt(RorDWord(Cardinal(v12),v14 and 31));
    v16 := v2 or (v15);
    D.Words[D.Check(Int64(v1)+1)] := v16;
    begin D.Step(4429); goto B4429 end;
  B4254:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4261;
    D.IndirectCall();
    Exit;
  B4261:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4266;
    D.Invoke(D.Target(8),18);
    Exit;
  B4266:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 4271;
    D.Enter(16,D.Frame^);
    Exit;
  B4271:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4278;
    D.IndirectCall();
    Exit;
  B4278:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4283;
    D.Invoke(D.Target(8),18);
    Exit;
  B4283:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 4288;
    D.Enter(16,D.Frame^);
    Exit;
  B4288:
    PC := 4291;
    D.Invoke(D.Target(8),13);
    Exit;
  B4291:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Pool()+660;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 4301;
    D.Invoke(D.Target(10),1);
    Exit;
  B4301:
    v1 := D.ExternalAddress(D.Target(8),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(8),5);
    v3 := D.ExternalWord(D.Target(8),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    v5 := D.ExternalWord(D.Target(8),6);
    v6 := D.ExternalWord(D.Target(8),4);
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+(v7))] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(4345); goto B4345 end else begin D.Step(4336); goto B4336 end;
  B4336:
    v1 := D.ExternalWord(D.Target(8),2);
    D.ResultWord(3);
    D.ResultWord(v1);
    PC := 4343;
    D.Invoke(D.Target(8),6);
    Exit;
  B4343:
    begin D.Step(4429); goto B4429 end;
  B4345:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(4429); goto B4429 end;
  B4350:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4355;
    D.IndirectCall();
    Exit;
  B4355:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(4399); goto B4399 end else begin D.Step(4363); goto B4363 end;
  B4363:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4373); goto B4373 end end else begin D.Step(4369); goto B4369 end;
  B4369:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v4);
    begin D.Step(4373); goto B4373 end;
  B4373:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4388); goto B4388 end else begin D.Step(4375); goto B4375 end;
  B4375:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+9;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4386;
    D.Enter(20,D.Frame^);
    Exit;
  B4386:
    begin D.Step(4429); goto B4429 end;
  B4388:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    if Cardinal(v5)>31 then D.Trap('set element');
    v6 := LongInt(Cardinal(1) shl v5);
    v7 := v2 or (v6);
    D.Words[D.Check(Int64(v1)+1)] := v7;
    begin D.Step(4429); goto B4429 end;
  B4399:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4404;
    D.Invoke(D.Target(8),18);
    Exit;
  B4404:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 4409;
    D.Enter(16,D.Frame^);
    Exit;
  B4409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4412;
    D.Enter(17,D.Frame^);
    Exit;
  B4412:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4426); goto B4426 end else begin D.Step(4417); goto B4417 end;
  B4417:
    v1 := D.ExternalWord(D.Target(8),2);
    D.ResultWord(3);
    D.ResultWord(v1);
    PC := 4424;
    D.Invoke(D.Target(8),6);
    Exit;
  B4424:
    begin D.Step(4429); goto B4429 end;
  B4426:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(4429); goto B4429 end;
  B4429:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(4125); goto B4125 end;
  B4436:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4454); goto B4454 end else begin D.Step(4441); goto B4441 end;
  B4441:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(4454); goto B4454 end else begin D.Step(4445); goto B4445 end;
  B4445:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Global(3)];
    D.ResultWord(3);
    D.ResultWord(v4);
    PC := 4454;
    D.Invoke(D.Target(8),6);
    Exit;
  B4454:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B4455, B4486, B4495, B4506, B4512, B4519, B4525, B4534, B4540, B4541, B4545, B4559, B4567, B4569, B4576, B4580, B4584, B4589, B4594, B4601, B4609, B4611, B4622;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4455: goto B4455;
      4486: goto B4486;
      4495: goto B4495;
      4506: goto B4506;
      4512: goto B4512;
      4519: goto B4519;
      4525: goto B4525;
      4534: goto B4534;
      4540: goto B4540;
      4541: goto B4541;
      4545: goto B4545;
      4559: goto B4559;
      4567: goto B4567;
      4569: goto B4569;
      4576: goto B4576;
      4580: goto B4580;
      4584: goto B4584;
      4589: goto B4589;
      4594: goto B4594;
      4601: goto B4601;
      4609: goto B4609;
      4611: goto B4611;
      4622: goto B4622;
    else D.Trap('invalid continuation') end;
  B4455:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+14)] := v7;
    v8 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+15)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 4486;
    D.Enter(10,D.Frame^);
    Exit;
  B4486:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4506); goto B4506 end else begin D.Step(4495); goto B4495 end;
  B4495:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+662;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4506;
    D.Enter(20,D.Frame^);
    Exit;
  B4506:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(4519); goto B4519 end else begin D.Step(4512); goto B4512 end;
  B4512:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4519:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 4);
    if v3=0 then begin D.Step(4541); goto B4541 end else begin D.Step(4525); goto B4525 end;
  B4525:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(4541); goto B4541 end else begin D.Step(4534); goto B4534 end;
  B4534:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4540;
    D.Enter(39,D.Frame^);
    Exit;
  B4540:
    D.ReturnFrame();
    Exit;
  B4541:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4545;
    D.Enter(2,D.Frame^);
    Exit;
  B4545:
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
    if v6<>0 then begin D.ResultWord(1); begin D.Step(4567); goto B4567 end end else begin D.Step(4559); goto B4559 end;
  B4559:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 21);
    D.ResultWord(v4);
    begin D.Step(4567); goto B4567 end;
  B4567:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4611); goto B4611 end else begin D.Step(4569); goto B4569 end;
  B4569:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4576;
    D.Enter(10,D.Frame^);
    Exit;
  B4576:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4580;
    D.Enter(21,D.Frame^);
    Exit;
  B4580:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(4584); goto B4584 end;
  B4584:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4622); goto B4622 end else begin D.Step(4589); goto B4589 end;
  B4589:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4594;
    D.IndirectCall();
    Exit;
  B4594:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4601;
    D.Invoke(D.Target(8),20);
    Exit;
  B4601:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4609;
    D.Enter(1,D.Frame^);
    Exit;
  B4609:
    begin D.Step(4584); goto B4584 end;
  B4611:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+20;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4622;
    D.Enter(20,D.Frame^);
    Exit;
  B4622:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4623, B4640, B4647, B4652, B4660, B4666, B4669, B4680, B4681, B4688, B4699;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4623: goto B4623;
      4640: goto B4640;
      4647: goto B4647;
      4652: goto B4652;
      4660: goto B4660;
      4666: goto B4666;
      4669: goto B4669;
      4680: goto B4680;
      4681: goto B4681;
      4688: goto B4688;
      4699: goto B4699;
    else D.Trap('invalid continuation') end;
  B4623:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(2)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4640;
    D.IndirectCall();
    Exit;
  B4640:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4647;
    D.Enter(11,D.Frame^);
    Exit;
  B4647:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4652;
    D.Enter(11,D.Frame^);
    Exit;
  B4652:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.ResultWord(0); begin D.Step(4666); goto B4666 end end else begin D.Step(4660); goto B4660 end;
  B4660:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    D.ResultWord(v3);
    begin D.Step(4666); goto B4666 end;
  B4666:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4681); goto B4681 end else begin D.Step(4669); goto B4669 end;
  B4669:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+670;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4680;
    D.Enter(20,D.Frame^);
    Exit;
  B4680:
    D.ReturnFrame();
    Exit;
  B4681:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(4699); goto B4699 end else begin D.Step(4688); goto B4688 end;
  B4688:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+676;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4699;
    D.Enter(20,D.Frame^);
    Exit;
  B4699:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B4700, B4715, B4722, B4726, B4737, B4740, B4744, B4745, B4749, B4750, B4754, B4755, B4758, B4759, B4763, B4764, B4767, B4768, B4786, B4790, B4791, B4795, B4796, B4800, B4801, B4802, B4813;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4700: goto B4700;
      4715: goto B4715;
      4722: goto B4722;
      4726: goto B4726;
      4737: goto B4737;
      4740: goto B4740;
      4744: goto B4744;
      4745: goto B4745;
      4749: goto B4749;
      4750: goto B4750;
      4754: goto B4754;
      4755: goto B4755;
      4758: goto B4758;
      4759: goto B4759;
      4763: goto B4763;
      4764: goto B4764;
      4767: goto B4767;
      4768: goto B4768;
      4786: goto B4786;
      4790: goto B4790;
      4791: goto B4791;
      4795: goto B4795;
      4796: goto B4796;
      4800: goto B4800;
      4801: goto B4801;
      4802: goto B4802;
      4813: goto B4813;
    else D.Trap('invalid continuation') end;
  B4700:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+687;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 1);
    if v6=0 then begin D.Step(4726); goto B4726 end else begin D.Step(4715); goto B4715 end;
  B4715:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(4726); goto B4726 end else begin D.Step(4722); goto B4722 end;
  B4722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(4)] := v2;
    begin D.Step(4726); goto B4726 end;
  B4726:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(4801); goto B4801 end else begin D.Step(4737); goto B4737 end;
  B4737:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4740:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4744;
    D.Enter(34,D.Frame^);
    Exit;
  B4744:
    D.ReturnFrame();
    Exit;
  B4745:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4749;
    D.Enter(38,D.Frame^);
    Exit;
  B4749:
    D.ReturnFrame();
    Exit;
  B4750:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4754;
    D.Enter(40,D.Frame^);
    Exit;
  B4754:
    D.ReturnFrame();
    Exit;
  B4755:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4758;
    D.Enter(14,D.Frame^);
    Exit;
  B4758:
    D.ReturnFrame();
    Exit;
  B4759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4763;
    D.Enter(33,D.Frame^);
    Exit;
  B4763:
    D.ReturnFrame();
    Exit;
  B4764:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4767;
    D.Enter(15,D.Frame^);
    Exit;
  B4767:
    D.ReturnFrame();
    Exit;
  B4768:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(9),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(9),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.ForwardWords(v1,v7,4);
    D.ReturnFrame();
    Exit;
  B4786:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4790;
    D.Enter(35,D.Frame^);
    Exit;
  B4790:
    D.ReturnFrame();
    Exit;
  B4791:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4795;
    D.Enter(36,D.Frame^);
    Exit;
  B4795:
    D.ReturnFrame();
    Exit;
  B4796:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4800;
    D.Enter(41,D.Frame^);
    Exit;
  B4800:
    D.ReturnFrame();
    Exit;
  B4801:
    v1 := D.Argument();
    begin D.Step(4802); goto B4802 end;
  B4802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+682;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4813;
    D.Enter(20,D.Frame^);
    Exit;
  B4813:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B4814, B4833, B4840, B4844, B4855, B4858, B4862, B4863, B4867, B4869, B4873, B4875, B4878, B4880, B4884, B4886, B4889, B4891, B4910, B4914, B4915, B4919, B4920, B4924, B4926, B4927, B4938, B4944, B4946, B4952, B4954, B4961, B4964, B4975, B4986, B4997, B5004, B5015, B5026, B5037, B5048, B5059, B5070, B5071, B5076, B5082;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4814: goto B4814;
      4833: goto B4833;
      4840: goto B4840;
      4844: goto B4844;
      4855: goto B4855;
      4858: goto B4858;
      4862: goto B4862;
      4863: goto B4863;
      4867: goto B4867;
      4869: goto B4869;
      4873: goto B4873;
      4875: goto B4875;
      4878: goto B4878;
      4880: goto B4880;
      4884: goto B4884;
      4886: goto B4886;
      4889: goto B4889;
      4891: goto B4891;
      4910: goto B4910;
      4914: goto B4914;
      4915: goto B4915;
      4919: goto B4919;
      4920: goto B4920;
      4924: goto B4924;
      4926: goto B4926;
      4927: goto B4927;
      4938: goto B4938;
      4944: goto B4944;
      4946: goto B4946;
      4952: goto B4952;
      4954: goto B4954;
      4961: goto B4961;
      4964: goto B4964;
      4975: goto B4975;
      4986: goto B4986;
      4997: goto B4997;
      5004: goto B5004;
      5015: goto B5015;
      5026: goto B5026;
      5037: goto B5037;
      5048: goto B5048;
      5059: goto B5059;
      5070: goto B5070;
      5071: goto B5071;
      5076: goto B5076;
      5082: goto B5082;
    else D.Trap('invalid continuation') end;
  B4814:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+759;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Pool()+774;
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 <> 1);
    if v7=0 then begin D.Step(4844); goto B4844 end else begin D.Step(4833); goto B4833 end;
  B4833:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(4844); goto B4844 end else begin D.Step(4840); goto B4840 end;
  B4840:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(4)] := v2;
    begin D.Step(4844); goto B4844 end;
  B4844:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(4926); goto B4926 end else begin D.Step(4855); goto B4855 end;
  B4855:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4858:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4862;
    D.Enter(34,D.Frame^);
    Exit;
  B4862:
    D.ReturnFrame();
    Exit;
  B4863:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4867;
    D.Enter(38,D.Frame^);
    Exit;
  B4867:
    begin D.Step(4938); goto B4938 end;
  B4869:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4873;
    D.Enter(40,D.Frame^);
    Exit;
  B4873:
    begin D.Step(4938); goto B4938 end;
  B4875:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4878;
    D.Enter(14,D.Frame^);
    Exit;
  B4878:
    begin D.Step(4938); goto B4938 end;
  B4880:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4884;
    D.Enter(33,D.Frame^);
    Exit;
  B4884:
    begin D.Step(4938); goto B4938 end;
  B4886:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4889;
    D.Enter(15,D.Frame^);
    Exit;
  B4889:
    begin D.Step(4938); goto B4938 end;
  B4891:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(9),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(9),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.ForwardWords(v1,v7,4);
    begin D.Step(4938); goto B4938 end;
  B4910:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4914;
    D.Enter(35,D.Frame^);
    Exit;
  B4914:
    D.ReturnFrame();
    Exit;
  B4915:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4919;
    D.Enter(36,D.Frame^);
    Exit;
  B4919:
    D.ReturnFrame();
    Exit;
  B4920:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4924;
    D.Enter(41,D.Frame^);
    Exit;
  B4924:
    begin D.Step(4938); goto B4938 end;
  B4926:
    v1 := D.Argument();
    begin D.Step(4927); goto B4927 end;
  B4927:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+754;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4938;
    D.Enter(20,D.Frame^);
    Exit;
  B4938:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4944;
    D.Invoke(D.Target(9),8);
    Exit;
  B4944:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4952); goto B4952 end end else begin D.Step(4946); goto B4946 end;
  B4946:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4952;
    D.Invoke(D.Target(9),11);
    Exit;
  B4952:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5082); goto B5082 end else begin D.Step(4954); goto B4954 end;
  B4954:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=14));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5070); goto B5070 end else begin D.Step(4961); goto B4961 end;
  B4961:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4964:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B4975:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B4986:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B4997:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B5004:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B5015:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B5026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 11;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B5037:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B5048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B5059:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B5070:
    v1 := D.Argument();
    begin D.Step(5071); goto B5071 end;
  B5071:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 5076;
    D.Invoke(D.Target(8),18);
    Exit;
  B5076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    begin D.Step(5082); goto B5082 end;
  B5082:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B5083, B5099;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5083: goto B5083;
      5099: goto B5099;
    else D.Trap('invalid continuation') end;
  B5083:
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
    PC := 5099;
    D.Enter(20,D.Frame^);
    Exit;
  B5099:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B5100;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5100: goto B5100;
    else D.Trap('invalid continuation') end;
  B5100:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Global(5)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Token(0,18);
    D.Words[D.Global(2)] := v4;
    D.Words[D.Global(4)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    172..212: Routine20;
    215..239: Routine21;
    240..240: Routine3;
    282..329: Routine4;
    330..493: Routine5;
    494..665: Routine6;
    666..796: Routine7;
    797..930: Routine1;
    931..967: Routine22;
    968..1054: Routine8;
    1055..1082: Routine23;
    1083..1139: Routine24;
    1140..1231: Routine25;
    1232..1357: Routine9;
    1358..1400: Routine27;
    1405..1447: Routine29;
    1448..1534: Routine28;
    1535..1554: Routine26;
    1555..1644: Routine30;
    1645..1716: Routine31;
    1717..1987: Routine10;
    1988..2075: Routine11;
    2076..2259: Routine12;
    2260..2311: Routine13;
    2312..2537: Routine16;
    2538..2726: Routine32;
    2727..3228: Routine14;
    3235..3331: Routine15;
    3332..3486: Routine33;
    3493..3556: Routine34;
    3557..3588: Routine35;
    3589..3623: Routine36;
    3624..3659: Routine37;
    3670..3769: Routine38;
    3770..3818: Routine2;
    3851..4014: Routine17;
    4032..4454: Routine39;
    4455..4622: Routine40;
    4623..4699: Routine41;
    4700..4813: Routine18;
    4814..5082: Routine19;
    5083..5099: Routine42;
    5100..5100: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot583_inDesig;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86/inDesig.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init583(var Image: TCodeModule);
procedure Run583(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init583(var Image: TCodeModule);
  const DataBytes: array[0..3487] of Byte = (
    105,110,68,101,115,105,103,0,112,97,110,105,99,58,32,101,114,114,111,114,32,105,110,32,99,111,109,112,105,108,101,114,
    0,0,0,0,114,97,110,103,101,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,65,68,82,58,32,105,108,108,
    101,103,97,108,32,112,97,114,97,109,101,116,101,114,0,0,117,110,114,101,97,108,105,122,101,100,32,115,116,97,116,101,
    109,101,110,116,0,0,0,0,77,73,78,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,0,137,1,0,0,
    251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,223,1,0,0,167,1,0,0,242,1,0,0,185,1,0,0,
    204,1,0,0,175,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,
    251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,
    251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,
    251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,
    251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,
    251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,
    251,1,0,0,251,1,0,0,143,1,0,0,149,1,0,0,251,1,0,0,251,1,0,0,251,1,0,0,155,1,0,0,
    161,1,0,0,77,65,88,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,0,45,2,0,0,167,2,0,0,
    167,2,0,0,167,2,0,0,167,2,0,0,94,2,0,0,75,2,0,0,157,2,0,0,115,2,0,0,136,2,0,0,
    83,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,
    167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,
    167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,
    167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,
    167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,
    167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,
    167,2,0,0,51,2,0,0,57,2,0,0,167,2,0,0,167,2,0,0,167,2,0,0,63,2,0,0,69,2,0,0,
    76,79,87,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,0,35,3,0,0,5,3,0,0,42,3,0,0,
    42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,
    42,3,0,0,42,3,0,0,42,3,0,0,217,2,0,0,229,2,0,0,42,3,0,0,245,2,0,0,42,3,0,0,
    223,2,0,0,237,2,0,0,253,2,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,
    42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,
    42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,
    42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,
    42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,
    42,3,0,0,11,3,0,0,17,3,0,0,42,3,0,0,42,3,0,0,42,3,0,0,23,3,0,0,29,3,0,0,
    93,3,0,0,74,3,0,0,86,3,0,0,100,3,0,0,107,3,0,0,114,3,0,0,121,3,0,0,131,3,0,0,
    141,3,0,0,148,3,0,0,155,3,0,0,162,3,0,0,169,3,0,0,176,3,0,0,72,73,71,72,58,32,105,108,
    108,101,103,97,108,32,116,121,112,101,0,0,37,4,0,0,19,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,
    44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,
    44,4,0,0,7,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,13,4,0,0,44,4,0,0,
    44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,
    44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,
    44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,
    44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,
    44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,22,4,0,0,
    25,4,0,0,44,4,0,0,44,4,0,0,44,4,0,0,28,4,0,0,31,4,0,0,114,97,110,103,101,32,109,117,
    115,116,32,98,101,32,99,111,110,115,116,97,110,116,0,0,76,69,78,58,32,105,110,116,101,103,101,114,32,111,118,101,
    114,102,108,111,119,0,0,0,76,69,78,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,0,84,5,0,0,
    66,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,45,5,0,0,15,5,0,0,23,5,0,0,
    48,5,0,0,51,5,0,0,33,5,0,0,91,5,0,0,91,5,0,0,54,5,0,0,91,5,0,0,91,5,0,0,
    91,5,0,0,91,5,0,0,60,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,
    91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,
    91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,
    91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,
    91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,
    91,5,0,0,91,5,0,0,91,5,0,0,69,5,0,0,72,5,0,0,91,5,0,0,91,5,0,0,91,5,0,0,
    75,5,0,0,78,5,0,0,114,101,99,111,114,100,32,102,105,101,108,100,32,115,105,122,101,32,109,117,115,116,32,98,
    101,32,99,111,110,115,116,97,110,116,0,0,142,7,0,0,206,7,0,0,130,7,0,0,206,7,0,0,206,7,0,0,
    206,7,0,0,206,7,0,0,235,6,0,0,42,7,0,0,50,7,0,0,0,7,0,0,21,7,0,0,58,7,0,0,
    74,7,0,0,168,7,0,0,158,7,0,0,90,7,0,0,106,7,0,0,114,7,0,0,148,7,0,0,163,7,0,0,
    98,7,0,0,122,7,0,0,153,7,0,0,66,7,0,0,82,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,
    206,7,0,0,206,7,0,0,206,7,0,0,191,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,
    206,7,0,0,197,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,
    206,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,
    206,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,
    179,7,0,0,173,7,0,0,206,7,0,0,206,7,0,0,206,7,0,0,185,7,0,0,136,7,0,0,237,7,0,0,
    37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,
    37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,
    37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,
    37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,
    37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,
    37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,
    37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,37,8,0,0,
    37,8,0,0,37,8,0,0,237,7,0,0,237,7,0,0,37,8,0,0,37,8,0,0,37,8,0,0,237,7,0,0,
    85,8,0,0,65,8,0,0,77,8,0,0,93,8,0,0,101,8,0,0,109,8,0,0,141,8,0,0,149,8,0,0,
    157,8,0,0,178,8,0,0,117,8,0,0,125,8,0,0,133,8,0,0,199,8,0,0,247,8,0,0,17,9,0,0,
    17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,
    17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,
    17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,
    17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,
    17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,
    17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,
    17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,17,9,0,0,
    17,9,0,0,247,8,0,0,247,8,0,0,17,9,0,0,17,9,0,0,17,9,0,0,247,8,0,0,105,109,117,108,
    52,0,0,0,54,11,0,0,70,11,0,0,117,11,0,0,86,11,0,0,176,12,0,0,250,12,0,0,250,12,0,0,
    143,12,0,0,250,12,0,0,183,12,0,0,194,12,0,0,205,12,0,0,154,12,0,0,165,12,0,0,250,12,0,0,
    250,12,0,0,216,12,0,0,227,12,0,0,238,12,0,0,109,117,115,116,32,98,101,32,100,121,110,97,114,114,0,0,
    109,117,115,116,32,98,101,32,100,121,110,97,114,114,0,0,115,101,116,114,110,103,0,0,97,103,103,114,101,103,97,116,
    101,32,115,105,122,101,32,109,117,115,116,32,98,101,32,99,111,110,115,116,97,110,116,0,109,117,115,116,32,98,101,32,
    100,101,115,105,103,110,97,116,111,114,0,0,151,17,0,0,156,17,0,0,208,17,0,0,208,17,0,0,179,17,0,0,
    208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,
    208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,
    208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,
    208,17,0,0,208,17,0,0,202,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,
    197,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,
    208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,
    208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,166,17,0,0,
    175,17,0,0,208,17,0,0,208,17,0,0,208,17,0,0,170,17,0,0,161,17,0,0,109,117,115,116,32,98,101,32,
    100,101,115,105,103,110,97,116,111,114,0,0,141,18,0,0,215,18,0,0,215,18,0,0,108,18,0,0,215,18,0,0,
    148,18,0,0,159,18,0,0,170,18,0,0,119,18,0,0,130,18,0,0,215,18,0,0,215,18,0,0,181,18,0,0,
    192,18,0,0,203,18,0,0,8,18,0,0,13,18,0,0,71,18,0,0,71,18,0,0,41,18,0,0,71,18,0,0,
    71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,
    71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,
    71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,
    71,18,0,0,65,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,60,18,0,0,
    71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,
    71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,
    71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,71,18,0,0,25,18,0,0,36,18,0,0,
    71,18,0,0,71,18,0,0,71,18,0,0,30,18,0,0,19,18,0,0,244,18,0,0,54,3,0,0,27,14,0,0,
    9,1,0,0,51,1,0,0,99,1,0,0,7,2,0,0,179,2,0,0,225,3,0,0,233,4,0,0,197,6,0,0,
    212,7,0,0,41,8,0,0,225,8,0,0,247,9,0,0,4,12,0,0,21,9,0,0,110,14,0,0,111,17,0,0,
    220,17,0,0,164,0,0,0,240,0,0,0,188,3,0,0,56,4,0,0,84,4,0,0,141,4,0,0,24,6,0,0,
    103,5,0,0,193,5,0,0,150,5,0,0,44,6,0,0,128,6,0,0,101,12,0,0,6,13,0,0,70,13,0,0,
    102,13,0,0,137,13,0,0,183,13,0,0,35,15,0,0,199,16,0,0,227,18,0,0,3,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'inDesig'; Path := Name+'.pas';
    Pool := 829; Procs := 41; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 17; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 584;
    Imports[1].Target := 591;
    Imports[2].Target := 581;
    Imports[3].Target := 234;
    Imports[4].Target := 231;
    Imports[5].Target := 226;
    Imports[6].Target := 232;
    Imports[7].Target := 587;
    Imports[8].Target := 227;
    Imports[9].Target := 862;
  end end;

procedure Run583(var PC: Integer; const D: TDirectContext);
  procedure Routine20;
  label B164, B174, B181, B186, B188, B206, B210, B232, B234, B239;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      164: goto B164;
      174: goto B174;
      181: goto B181;
      186: goto B186;
      188: goto B188;
      206: goto B206;
      210: goto B210;
      232: goto B232;
      234: goto B234;
      239: goto B239;
    else D.Trap('invalid continuation') end;
  B164:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(186); goto B186 end end else begin D.Step(174); goto B174 end;
  B174:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(186); goto B186 end end else begin D.Step(181); goto B181 end;
  B181:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(186); goto B186 end;
  B186:
    v1 := D.Argument();
    if v1=0 then begin D.Step(210); goto B210 end else begin D.Step(188); goto B188 end;
  B188:
    v1 := D.Words[D.Global(4)];
    v2 := SarLongInt(v1,12 and 31);
    D.Store(v2);
    v3 := D.Words[D.Global(4)];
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
    PC := 206;
    D.IndirectCall();
    Exit;
  B206:
    D.Release(1);
    begin D.Step(234); goto B234 end;
  B210:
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
    PC := 232;
    D.IndirectCall();
    Exit;
  B232:
    D.Release(1);
    begin D.Step(234); goto B234 end;
  B234:
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B239:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B240, B252, B253, B264;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      240: goto B240;
      252: goto B252;
      253: goto B253;
      264: goto B264;
    else D.Trap('invalid continuation') end;
  B240:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(776) shr (v4 and 31)));
    if v5=0 then begin D.Step(253); goto B253 end else begin D.Step(252); goto B252 end;
  B252:
    D.ReturnFrame();
    Exit;
  B253:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 264;
    D.Enter(20,D.Frame^);
    Exit;
  B264:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B265;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      265: goto B265;
    else D.Trap('invalid continuation') end;
  B265:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(9),8);
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.ExternalWord(D.Target(9),19);
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.ExternalWord(D.Target(9),20);
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.ExternalWord(D.Target(9),21);
    D.Words[D.Check(Int64(v10)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.ExternalWord(D.Target(9),22);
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
  label B307, B351, B354;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      307: goto B307;
      351: goto B351;
      354: goto B354;
    else D.Trap('invalid continuation') end;
  B307:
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
    D.Words[D.ExternalAddress(D.Target(9),19)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.Words[D.ExternalAddress(D.Target(9),20)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.Words[D.ExternalAddress(D.Target(9),21)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.Words[D.ExternalAddress(D.Target(9),22)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    D.Words[D.ExternalAddress(D.Target(9),5)] := v15;
    v16 := D.ExternalWord(D.Target(3),2);
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    v19 := Ord(v16 <> v18);
    if v19=0 then begin D.Step(354); goto B354 end else begin D.Step(351); goto B351 end;
  B351:
    D.Trap('TRAP 72');
    Exit;
  B354:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B355, B368, B379, B390, B393, B398, B399, B404, B405, B410, B411, B416, B417, B422, B423, B431, B441, B460, B479, B498, B506, B507, B518;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      355: goto B355;
      368: goto B368;
      379: goto B379;
      390: goto B390;
      393: goto B393;
      398: goto B398;
      399: goto B399;
      404: goto B404;
      405: goto B405;
      410: goto B410;
      411: goto B411;
      416: goto B416;
      417: goto B417;
      422: goto B422;
      423: goto B423;
      431: goto B431;
      441: goto B441;
      460: goto B460;
      479: goto B479;
      498: goto B498;
      506: goto B506;
      507: goto B507;
      518: goto B518;
    else D.Trap('invalid continuation') end;
  B355:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+31;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(379); goto B379 end else begin D.Step(368); goto B368 end;
  B368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 379;
    D.Enter(20,D.Frame^);
    Exit;
  B379:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(506); goto B506 end else begin D.Step(390); goto B390 end;
  B390:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B393:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 398;
    D.Enter(5,D.Frame^);
    Exit;
  B398:
    D.ReturnFrame();
    Exit;
  B399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 404;
    D.Enter(5,D.Frame^);
    Exit;
  B404:
    D.ReturnFrame();
    Exit;
  B405:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 410;
    D.Enter(5,D.Frame^);
    Exit;
  B410:
    D.ReturnFrame();
    Exit;
  B411:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 416;
    D.Enter(5,D.Frame^);
    Exit;
  B416:
    D.ReturnFrame();
    Exit;
  B417:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 422;
    D.Enter(5,D.Frame^);
    Exit;
  B422:
    D.ReturnFrame();
    Exit;
  B423:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B431:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.ReturnFrame();
    Exit;
  B441:
    v1 := D.ExternalWord(D.Target(9),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(9),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v6,v7,4);
    D.ReturnFrame();
    Exit;
  B460:
    v1 := D.ExternalWord(D.Target(9),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(9),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v6,v7,4);
    D.ReturnFrame();
    Exit;
  B479:
    v1 := D.ExternalWord(D.Target(9),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(9),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v6,v7,4);
    D.ReturnFrame();
    Exit;
  B498:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B506:
    v1 := D.Argument();
    begin D.Step(507); goto B507 end;
  B507:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+26;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 518;
    D.Enter(20,D.Frame^);
    Exit;
  B518:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B519, B532, B543, B554, B557, B562, B563, B568, B569, B574, B575, B580, B581, B586, B587, B595, B606, B627, B648, B669, B678, B679, B690;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      519: goto B519;
      532: goto B532;
      543: goto B543;
      554: goto B554;
      557: goto B557;
      562: goto B562;
      563: goto B563;
      568: goto B568;
      569: goto B569;
      574: goto B574;
      575: goto B575;
      580: goto B580;
      581: goto B581;
      586: goto B586;
      587: goto B587;
      595: goto B595;
      606: goto B606;
      627: goto B627;
      648: goto B648;
      669: goto B669;
      678: goto B678;
      679: goto B679;
      690: goto B690;
    else D.Trap('invalid continuation') end;
  B519:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+102;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(543); goto B543 end else begin D.Step(532); goto B532 end;
  B532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 543;
    D.Enter(20,D.Frame^);
    Exit;
  B543:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(678); goto B678 end else begin D.Step(554); goto B554 end;
  B554:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B557:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 562;
    D.Enter(6,D.Frame^);
    Exit;
  B562:
    D.ReturnFrame();
    Exit;
  B563:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 568;
    D.Enter(6,D.Frame^);
    Exit;
  B568:
    D.ReturnFrame();
    Exit;
  B569:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 574;
    D.Enter(6,D.Frame^);
    Exit;
  B574:
    D.ReturnFrame();
    Exit;
  B575:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 580;
    D.Enter(6,D.Frame^);
    Exit;
  B580:
    D.ReturnFrame();
    Exit;
  B581:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 586;
    D.Enter(6,D.Frame^);
    Exit;
  B586:
    D.ReturnFrame();
    Exit;
  B587:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 1;
    D.ReturnFrame();
    Exit;
  B595:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := -(2);
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(Int64(v3)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B606:
    v1 := D.ExternalWord(D.Target(9),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(9),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (4));
    D.ForwardWords(v6,v8,4);
    D.ReturnFrame();
    Exit;
  B627:
    v1 := D.ExternalWord(D.Target(9),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(9),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (4));
    D.ForwardWords(v6,v8,4);
    D.ReturnFrame();
    Exit;
  B648:
    v1 := D.ExternalWord(D.Target(9),17);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(9),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (4));
    D.ForwardWords(v6,v8,4);
    D.ReturnFrame();
    Exit;
  B669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 255;
    D.ReturnFrame();
    Exit;
  B678:
    v1 := D.Argument();
    begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+97;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 690;
    D.Enter(20,D.Frame^);
    Exit;
  B690:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B691, B704, B715, B726, B729, B734, B735, B740, B741, B749, B757, B765, B773, B778, B779, B784, B785, B790, B791, B796, B797, B802, B803, B808, B809, B810, B821;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      691: goto B691;
      704: goto B704;
      715: goto B715;
      726: goto B726;
      729: goto B729;
      734: goto B734;
      735: goto B735;
      740: goto B740;
      741: goto B741;
      749: goto B749;
      757: goto B757;
      765: goto B765;
      773: goto B773;
      778: goto B778;
      779: goto B779;
      784: goto B784;
      785: goto B785;
      790: goto B790;
      791: goto B791;
      796: goto B796;
      797: goto B797;
      802: goto B802;
      803: goto B803;
      808: goto B808;
      809: goto B809;
      810: goto B810;
      821: goto B821;
    else D.Trap('invalid continuation') end;
  B691:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+173;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(715); goto B715 end else begin D.Step(704); goto B704 end;
  B704:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 715;
    D.Enter(20,D.Frame^);
    Exit;
  B715:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(809); goto B809 end else begin D.Step(726); goto B726 end;
  B726:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B729:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 734;
    D.Enter(5,D.Frame^);
    Exit;
  B734:
    D.ReturnFrame();
    Exit;
  B735:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 740;
    D.Enter(5,D.Frame^);
    Exit;
  B740:
    D.ReturnFrame();
    Exit;
  B741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B757:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B773:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 778;
    D.Enter(7,D.Frame^);
    Exit;
  B778:
    D.ReturnFrame();
    Exit;
  B779:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 784;
    D.Enter(7,D.Frame^);
    Exit;
  B784:
    D.ReturnFrame();
    Exit;
  B785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 790;
    D.Enter(7,D.Frame^);
    Exit;
  B790:
    D.ReturnFrame();
    Exit;
  B791:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 796;
    D.Enter(7,D.Frame^);
    Exit;
  B796:
    D.ReturnFrame();
    Exit;
  B797:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 802;
    D.Enter(7,D.Frame^);
    Exit;
  B802:
    D.ReturnFrame();
    Exit;
  B803:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 808;
    D.Enter(7,D.Frame^);
    Exit;
  B808:
    D.ReturnFrame();
    Exit;
  B809:
    v1 := D.Argument();
    begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+168;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 821;
    D.Enter(20,D.Frame^);
    Exit;
  B821:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B822, B839, B842, B853, B854, B861, B868, B875, B882, B889, B899, B909, B916, B923, B930, B937, B944, B951, B955;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      822: goto B822;
      839: goto B839;
      842: goto B842;
      853: goto B853;
      854: goto B854;
      861: goto B861;
      868: goto B868;
      875: goto B875;
      882: goto B882;
      889: goto B889;
      899: goto B899;
      909: goto B909;
      916: goto B916;
      923: goto B923;
      930: goto B930;
      937: goto B937;
      944: goto B944;
      951: goto B951;
      955: goto B955;
    else D.Trap('invalid continuation') end;
  B822:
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
    if v7=0 then begin D.Step(951); goto B951 end else begin D.Step(839); goto B839 end;
  B839:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B842:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 853;
    D.Enter(20,D.Frame^);
    Exit;
  B853:
    D.ReturnFrame();
    Exit;
  B854:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B861:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B868:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B875:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B882:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B889:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 5;
    D.ReturnFrame();
    Exit;
  B899:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 7;
    D.ReturnFrame();
    Exit;
  B909:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B916:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B923:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B930:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B937:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B944:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B951:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B955:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B956, B963, B965, B972, B974, B980, B984, B985, B992;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      956: goto B956;
      963: goto B963;
      965: goto B965;
      972: goto B972;
      974: goto B974;
      980: goto B980;
      984: goto B984;
      985: goto B985;
      992: goto B992;
    else D.Trap('invalid continuation') end;
  B956:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 963;
    D.Invoke(D.Target(9),7);
    Exit;
  B963:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(972); goto B972 end end else begin D.Step(965); goto B965 end;
  B965:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 972;
    D.Invoke(D.Target(9),10);
    Exit;
  B972:
    v1 := D.Argument();
    if v1=0 then begin D.Step(985); goto B985 end else begin D.Step(974); goto B974 end;
  B974:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 980;
    D.Enter(18,D.Frame^);
    Exit;
  B980:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 984;
    D.Enter(1,D.Frame^);
    Exit;
  B984:
    D.ReturnFrame();
    Exit;
  B985:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 992;
    D.Enter(8,D.Frame^);
    Exit;
  B992:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B993, B1006, B1017, B1028, B1031, B1036, B1037, B1042, B1043, B1045, B1046, B1048, B1049, B1051, B1052, B1054, B1055, B1060, B1061, B1066, B1067, B1068, B1079;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      993: goto B993;
      1006: goto B1006;
      1017: goto B1017;
      1028: goto B1028;
      1031: goto B1031;
      1036: goto B1036;
      1037: goto B1037;
      1042: goto B1042;
      1043: goto B1043;
      1045: goto B1045;
      1046: goto B1046;
      1048: goto B1048;
      1049: goto B1049;
      1051: goto B1051;
      1052: goto B1052;
      1054: goto B1054;
      1055: goto B1055;
      1060: goto B1060;
      1061: goto B1061;
      1066: goto B1066;
      1067: goto B1067;
      1068: goto B1068;
      1079: goto B1079;
    else D.Trap('invalid continuation') end;
  B993:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+259;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1017); goto B1017 end else begin D.Step(1006); goto B1006 end;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1017;
    D.Enter(20,D.Frame^);
    Exit;
  B1017:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1067); goto B1067 end else begin D.Step(1028); goto B1028 end;
  B1028:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1036;
    D.Enter(6,D.Frame^);
    Exit;
  B1036:
    D.ReturnFrame();
    Exit;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1042;
    D.Enter(6,D.Frame^);
    Exit;
  B1042:
    D.ReturnFrame();
    Exit;
  B1043:
    PC := 1045;
    D.Enter(22,D.Frame^);
    Exit;
  B1045:
    D.ReturnFrame();
    Exit;
  B1046:
    PC := 1048;
    D.Enter(22,D.Frame^);
    Exit;
  B1048:
    D.ReturnFrame();
    Exit;
  B1049:
    PC := 1051;
    D.Enter(22,D.Frame^);
    Exit;
  B1051:
    D.ReturnFrame();
    Exit;
  B1052:
    PC := 1054;
    D.Enter(22,D.Frame^);
    Exit;
  B1054:
    D.ReturnFrame();
    Exit;
  B1055:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1060;
    D.Enter(8,D.Frame^);
    Exit;
  B1060:
    D.ReturnFrame();
    Exit;
  B1061:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1066;
    D.Enter(8,D.Frame^);
    Exit;
  B1066:
    D.ReturnFrame();
    Exit;
  B1067:
    v1 := D.Argument();
    begin D.Step(1068); goto B1068 end;
  B1068:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+254;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1079;
    D.Enter(20,D.Frame^);
    Exit;
  B1079:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1080, B1093, B1094, B1099, B1107;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1080: goto B1080;
      1093: goto B1093;
      1094: goto B1094;
      1099: goto B1099;
      1107: goto B1107;
    else D.Trap('invalid continuation') end;
  B1080:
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
    if v6=0 then begin D.Step(1094); goto B1094 end else begin D.Step(1093); goto B1093 end;
  B1093:
    D.ReturnFrame();
    Exit;
  B1094:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1099;
    D.Invoke(D.Target(8),18);
    Exit;
  B1099:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 1107;
    D.Invoke(D.Target(8),17);
    Exit;
  B1107:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1108, B1120, B1122, B1129, B1131, B1136, B1139, B1144, B1152, B1157, B1164;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1108: goto B1108;
      1120: goto B1120;
      1122: goto B1122;
      1129: goto B1129;
      1131: goto B1131;
      1136: goto B1136;
      1139: goto B1139;
      1144: goto B1144;
      1152: goto B1152;
      1157: goto B1157;
      1164: goto B1164;
    else D.Trap('invalid continuation') end;
  B1108:
    D.Reserve(1);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 1120;
    D.Invoke(D.Target(9),7);
    Exit;
  B1120:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1129); goto B1129 end end else begin D.Step(1122); goto B1122 end;
  B1122:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1129;
    D.Invoke(D.Target(9),10);
    Exit;
  B1129:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1157); goto B1157 end else begin D.Step(1131); goto B1131 end;
  B1131:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1136;
    D.Enter(18,D.Frame^);
    Exit;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1139;
    D.Enter(1,D.Frame^);
    Exit;
  B1139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1144;
    D.Invoke(D.Target(8),18);
    Exit;
  B1144:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(3)];
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 1152;
    D.Invoke(D.Target(8),6);
    Exit;
  B1152:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1157:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1164;
    D.Enter(9,D.Frame^);
    Exit;
  B1164:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1165, B1205, B1212, B1220, B1228, B1244, B1256;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1165: goto B1165;
      1205: goto B1205;
      1212: goto B1212;
      1220: goto B1220;
      1228: goto B1228;
      1244: goto B1244;
      1256: goto B1256;
    else D.Trap('invalid continuation') end;
  B1165:
    D.Reserve(3);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(9),17);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(9),18);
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
    PC := 1205;
    D.Enter(23,D.Frame^);
    Exit;
  B1205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1212;
    D.Enter(23,D.Frame^);
    Exit;
  B1212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(1244); goto B1244 end else begin D.Step(1220); goto B1220 end;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(1244); goto B1244 end else begin D.Step(1228); goto B1228 end;
  B1228:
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
  B1244:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+326;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1256;
    D.Enter(20,D.Frame^);
    Exit;
  B1256:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1257, B1270, B1281, B1292, B1295, B1303, B1313, B1324, B1325, B1327, B1328, B1330, B1331, B1333, B1334, B1339, B1340, B1345, B1346, B1348, B1349, B1351, B1352, B1354, B1355, B1357, B1358, B1363, B1364, B1369, B1370, B1371, B1382;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1257: goto B1257;
      1270: goto B1270;
      1281: goto B1281;
      1292: goto B1292;
      1295: goto B1295;
      1303: goto B1303;
      1313: goto B1313;
      1324: goto B1324;
      1325: goto B1325;
      1327: goto B1327;
      1328: goto B1328;
      1330: goto B1330;
      1331: goto B1331;
      1333: goto B1333;
      1334: goto B1334;
      1339: goto B1339;
      1340: goto B1340;
      1345: goto B1345;
      1346: goto B1346;
      1348: goto B1348;
      1349: goto B1349;
      1351: goto B1351;
      1352: goto B1352;
      1354: goto B1354;
      1355: goto B1355;
      1357: goto B1357;
      1358: goto B1358;
      1363: goto B1363;
      1364: goto B1364;
      1369: goto B1369;
      1370: goto B1370;
      1371: goto B1371;
      1382: goto B1382;
    else D.Trap('invalid continuation') end;
  B1257:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+343;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1281); goto B1281 end else begin D.Step(1270); goto B1270 end;
  B1270:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1281;
    D.Enter(20,D.Frame^);
    Exit;
  B1281:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1370); goto B1370 end else begin D.Step(1292); goto B1292 end;
  B1292:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1295:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 2;
    D.ReturnFrame();
    Exit;
  B1303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 256;
    D.ReturnFrame();
    Exit;
  B1313:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+332;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1324;
    D.Enter(20,D.Frame^);
    Exit;
  B1324:
    D.ReturnFrame();
    Exit;
  B1325:
    PC := 1327;
    D.Enter(25,D.Frame^);
    Exit;
  B1327:
    D.ReturnFrame();
    Exit;
  B1328:
    PC := 1330;
    D.Enter(25,D.Frame^);
    Exit;
  B1330:
    D.ReturnFrame();
    Exit;
  B1331:
    PC := 1333;
    D.Enter(25,D.Frame^);
    Exit;
  B1333:
    D.ReturnFrame();
    Exit;
  B1334:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1339;
    D.Enter(9,D.Frame^);
    Exit;
  B1339:
    D.ReturnFrame();
    Exit;
  B1340:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1345;
    D.Enter(9,D.Frame^);
    Exit;
  B1345:
    D.ReturnFrame();
    Exit;
  B1346:
    PC := 1348;
    D.Enter(24,D.Frame^);
    Exit;
  B1348:
    D.ReturnFrame();
    Exit;
  B1349:
    PC := 1351;
    D.Enter(24,D.Frame^);
    Exit;
  B1351:
    D.ReturnFrame();
    Exit;
  B1352:
    PC := 1354;
    D.Enter(24,D.Frame^);
    Exit;
  B1354:
    D.ReturnFrame();
    Exit;
  B1355:
    PC := 1357;
    D.Enter(24,D.Frame^);
    Exit;
  B1357:
    D.ReturnFrame();
    Exit;
  B1358:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1363;
    D.Enter(9,D.Frame^);
    Exit;
  B1363:
    D.ReturnFrame();
    Exit;
  B1364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1369;
    D.Enter(9,D.Frame^);
    Exit;
  B1369:
    D.ReturnFrame();
    Exit;
  B1370:
    v1 := D.Argument();
    begin D.Step(1371); goto B1371 end;
  B1371:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+338;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1382;
    D.Enter(20,D.Frame^);
    Exit;
  B1382:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1383, B1397, B1400, B1405, B1414, B1425;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1383: goto B1383;
      1397: goto B1397;
      1400: goto B1400;
      1405: goto B1405;
      1414: goto B1414;
      1425: goto B1425;
    else D.Trap('invalid continuation') end;
  B1383:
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
    if v6=0 then begin D.Step(1400); goto B1400 end else begin D.Step(1397); goto B1397 end;
  B1397:
    D.Trap('TRAP 72');
    Exit;
  B1400:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1405;
    D.Enter(10,D.Frame^);
    Exit;
  B1405:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1425); goto B1425 end else begin D.Step(1414); goto B1414 end;
  B1414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+410;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1425;
    D.Enter(20,D.Frame^);
    Exit;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    Inc(D.Words[D.Check(v1)],v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1430, B1434, B1439, B1446, B1451, B1453, B1461, B1466, B1472;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1430: goto B1430;
      1434: goto B1434;
      1439: goto B1439;
      1446: goto B1446;
      1451: goto B1451;
      1453: goto B1453;
      1461: goto B1461;
      1466: goto B1466;
      1472: goto B1472;
    else D.Trap('invalid continuation') end;
  B1430:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1434); goto B1434 end;
  B1434:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1472); goto B1472 end else begin D.Step(1439); goto B1439 end;
  B1439:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1453); goto B1453 end else begin D.Step(1446); goto B1446 end;
  B1446:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1451;
    D.Enter(27,v3);
    Exit;
  B1451:
    begin D.Step(1466); goto B1466 end;
  B1453:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 77);
    if v3=0 then begin D.Step(1466); goto B1466 end else begin D.Step(1461); goto B1461 end;
  B1461:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1466;
    D.Enter(28,v3);
    Exit;
  B1466:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1434); goto B1434 end;
  B1472:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1473, B1488, B1495, B1505, B1510, B1518, B1525, B1531, B1534, B1543, B1550, B1556, B1559;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1473: goto B1473;
      1488: goto B1488;
      1495: goto B1495;
      1505: goto B1505;
      1510: goto B1510;
      1518: goto B1518;
      1525: goto B1525;
      1531: goto B1531;
      1534: goto B1534;
      1543: goto B1543;
      1550: goto B1550;
      1556: goto B1556;
      1559: goto B1559;
    else D.Trap('invalid continuation') end;
  B1473:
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
    if v5=0 then begin D.Step(1495); goto B1495 end else begin D.Step(1488); goto B1488 end;
  B1488:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1495;
    D.Enter(27,v4);
    Exit;
  B1495:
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
    begin D.Step(1505); goto B1505 end;
  B1505:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1543); goto B1543 end else begin D.Step(1510); goto B1510 end;
  B1510:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 75);
    if v3=0 then begin D.Step(1525); goto B1525 end else begin D.Step(1518); goto B1518 end;
  B1518:
    v1 := D.Words[D.Check(D.Frame^+8)];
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
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1534); goto B1534 end else begin D.Step(1531); goto B1531 end;
  B1531:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1534); goto B1534 end;
  B1534:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1505); goto B1505 end;
  B1543:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1550;
    D.Enter(29,v4);
    Exit;
  B1550:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1559); goto B1559 end else begin D.Step(1556); goto B1556 end;
  B1556:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1559); goto B1559 end;
  B1559:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1560, B1579;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1560: goto B1560;
      1579: goto B1579;
    else D.Trap('invalid continuation') end;
  B1560:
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
    PC := 1579;
    D.Enter(29,D.Frame^);
    Exit;
  B1579:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1580, B1592, B1597, B1603, B1609, B1617, B1622, B1626, B1630, B1641, B1642, B1647, B1651, B1652, B1663;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1580: goto B1580;
      1592: goto B1592;
      1597: goto B1597;
      1603: goto B1603;
      1609: goto B1609;
      1617: goto B1617;
      1622: goto B1622;
      1626: goto B1626;
      1630: goto B1630;
      1641: goto B1641;
      1642: goto B1642;
      1647: goto B1647;
      1651: goto B1651;
      1652: goto B1652;
      1663: goto B1663;
    else D.Trap('invalid continuation') end;
  B1580:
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
    PC := 1592;
    D.Enter(9,D.Frame^);
    Exit;
  B1592:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1597;
    D.Enter(10,D.Frame^);
    Exit;
  B1597:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1642); goto B1642 end else begin D.Step(1603); goto B1603 end;
  B1603:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1617); goto B1617 end else begin D.Step(1609); goto B1609 end;
  B1609:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) * (v4));
    D.Words[D.Check(Int64(v1)+1)] := v5;
    D.ReturnFrame();
    Exit;
  B1617:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1630); goto B1630 end else begin D.Step(1622); goto B1622 end;
  B1622:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1626;
    D.Invoke(D.Target(8),25);
    Exit;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1630:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1641;
    D.Enter(20,D.Frame^);
    Exit;
  B1641:
    D.ReturnFrame();
    Exit;
  B1642:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1652); goto B1652 end else begin D.Step(1647); goto B1647 end;
  B1647:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1651;
    D.Invoke(D.Target(8),25);
    Exit;
  B1651:
    D.ReturnFrame();
    Exit;
  B1652:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1663;
    D.Enter(20,D.Frame^);
    Exit;
  B1663:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1664, B1676, B1682, B1696, B1700, B1705, B1713, B1720, B1721, B1732;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1664: goto B1664;
      1676: goto B1676;
      1682: goto B1682;
      1696: goto B1696;
      1700: goto B1700;
      1705: goto B1705;
      1713: goto B1713;
      1720: goto B1720;
      1721: goto B1721;
      1732: goto B1732;
    else D.Trap('invalid continuation') end;
  B1664:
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
    PC := 1676;
    D.Enter(9,D.Frame^);
    Exit;
  B1676:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1700); goto B1700 end else begin D.Step(1682); goto B1682 end;
  B1682:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (7));
    v4 := SarLongInt(v3,3 and 31);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 = 3);
    if v7=0 then begin D.Step(1732); goto B1732 end else begin D.Step(1696); goto B1696 end;
  B1696:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 4;
    D.ReturnFrame();
    Exit;
  B1700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1721); goto B1721 end else begin D.Step(1705); goto B1705 end;
  B1705:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 7;
    v2 := D.Words[D.Global(3)];
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 1713;
    D.Invoke(D.Target(8),6);
    Exit;
  B1713:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 8;
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    PC := 1720;
    D.Invoke(D.Target(8),26);
    Exit;
  B1720:
    D.ReturnFrame();
    Exit;
  B1721:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1732;
    D.Enter(20,D.Frame^);
    Exit;
  B1732:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1733, B1746, B1757, B1768, B1771, B1792, B1813, B1834, B1842, B1850, B1858, B1866, B1874, B1882, B1890, B1898, B1906, B1914, B1922, B1927, B1928, B1933, B1934, B1939, B1940, B1944, B1945, B1949, B1950, B1954, B1955, B1959, B1960, B1964, B1965, B1970, B1971, B1976, B1977, B1982, B1983, B1988, B1989, B1997, B1998, B2003;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1733: goto B1733;
      1746: goto B1746;
      1757: goto B1757;
      1768: goto B1768;
      1771: goto B1771;
      1792: goto B1792;
      1813: goto B1813;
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
      1914: goto B1914;
      1922: goto B1922;
      1927: goto B1927;
      1928: goto B1928;
      1933: goto B1933;
      1934: goto B1934;
      1939: goto B1939;
      1940: goto B1940;
      1944: goto B1944;
      1945: goto B1945;
      1949: goto B1949;
      1950: goto B1950;
      1954: goto B1954;
      1955: goto B1955;
      1959: goto B1959;
      1960: goto B1960;
      1964: goto B1964;
      1965: goto B1965;
      1970: goto B1970;
      1971: goto B1971;
      1976: goto B1976;
      1977: goto B1977;
      1982: goto B1982;
      1983: goto B1983;
      1988: goto B1988;
      1989: goto B1989;
      1997: goto B1997;
      1998: goto B1998;
      2003: goto B2003;
    else D.Trap('invalid continuation') end;
  B1733:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+419;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1757); goto B1757 end else begin D.Step(1746); goto B1746 end;
  B1746:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1757;
    D.Enter(20,D.Frame^);
    Exit;
  B1757:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=67));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1997); goto B1997 end else begin D.Step(1768); goto B1768 end;
  B1768:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1771:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(9),17);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(9),18);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*10);
    v9 := D.Words[D.Check(Int64(v8)+9)];
    D.Words[D.Check(Int64(v3)+1)] := v9;
    D.ReturnFrame();
    Exit;
  B1792:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(9),17);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(9),18);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*10);
    v9 := D.Words[D.Check(Int64(v8)+9)];
    D.Words[D.Check(Int64(v3)+1)] := v9;
    D.ReturnFrame();
    Exit;
  B1813:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(9),17);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(9),18);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*10);
    v9 := D.Words[D.Check(Int64(v8)+9)];
    D.Words[D.Check(Int64(v3)+1)] := v9;
    D.ReturnFrame();
    Exit;
  B1834:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 1;
    D.ReturnFrame();
    Exit;
  B1842:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 1;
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
    D.Words[D.Check(Int64(v3)+1)] := 4;
    D.ReturnFrame();
    Exit;
  B1874:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 4;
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
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 8;
    D.ReturnFrame();
    Exit;
  B1914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 8;
    D.ReturnFrame();
    Exit;
  B1922:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1927;
    D.Enter(10,D.Frame^);
    Exit;
  B1927:
    D.ReturnFrame();
    Exit;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1933;
    D.Enter(10,D.Frame^);
    Exit;
  B1933:
    D.ReturnFrame();
    Exit;
  B1934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1939;
    D.Enter(10,D.Frame^);
    Exit;
  B1939:
    D.ReturnFrame();
    Exit;
  B1940:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1944;
    D.Enter(26,D.Frame^);
    Exit;
  B1944:
    D.ReturnFrame();
    Exit;
  B1945:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1949;
    D.Enter(26,D.Frame^);
    Exit;
  B1949:
    D.ReturnFrame();
    Exit;
  B1950:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1954;
    D.Enter(30,D.Frame^);
    Exit;
  B1954:
    D.ReturnFrame();
    Exit;
  B1955:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1959;
    D.Enter(30,D.Frame^);
    Exit;
  B1959:
    D.ReturnFrame();
    Exit;
  B1960:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1964;
    D.Enter(31,D.Frame^);
    Exit;
  B1964:
    D.ReturnFrame();
    Exit;
  B1965:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1970;
    D.Enter(10,D.Frame^);
    Exit;
  B1970:
    D.ReturnFrame();
    Exit;
  B1971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1976;
    D.Enter(10,D.Frame^);
    Exit;
  B1976:
    D.ReturnFrame();
    Exit;
  B1977:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1982;
    D.Enter(10,D.Frame^);
    Exit;
  B1982:
    D.ReturnFrame();
    Exit;
  B1983:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1988;
    D.Enter(10,D.Frame^);
    Exit;
  B1988:
    D.ReturnFrame();
    Exit;
  B1989:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 4;
    D.ReturnFrame();
    Exit;
  B1997:
    v1 := D.Argument();
    begin D.Step(1998); goto B1998 end;
  B1998:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2003;
    D.Enter(10,D.Frame^);
    Exit;
  B2003:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B2004, B2026, B2029, B2035, B2037, B2043, B2045, B2049, B2052, B2057, B2065, B2072, B2076, B2080, B2083, B2084, B2085, B2088;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2004: goto B2004;
      2026: goto B2026;
      2029: goto B2029;
      2035: goto B2035;
      2037: goto B2037;
      2043: goto B2043;
      2045: goto B2045;
      2049: goto B2049;
      2052: goto B2052;
      2057: goto B2057;
      2065: goto B2065;
      2072: goto B2072;
      2076: goto B2076;
      2080: goto B2080;
      2083: goto B2083;
      2084: goto B2084;
      2085: goto B2085;
      2088: goto B2088;
    else D.Trap('invalid continuation') end;
  B2004:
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
    if v8=0 then begin D.Step(2084); goto B2084 end else begin D.Step(2026); goto B2026 end;
  B2026:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2029:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2035;
    D.Invoke(D.Target(9),7);
    Exit;
  B2035:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2043); goto B2043 end end else begin D.Step(2037); goto B2037 end;
  B2037:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2043;
    D.Invoke(D.Target(9),10);
    Exit;
  B2043:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2080); goto B2080 end else begin D.Step(2045); goto B2045 end;
  B2045:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2049;
    D.Enter(18,D.Frame^);
    Exit;
  B2049:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2052;
    D.Enter(1,D.Frame^);
    Exit;
  B2052:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2057;
    D.Invoke(D.Target(8),18);
    Exit;
  B2057:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(3)];
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 2065;
    D.Invoke(D.Target(8),6);
    Exit;
  B2065:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2072;
    D.Enter(10,D.Frame^);
    Exit;
  B2072:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2076;
    D.Invoke(D.Target(8),25);
    Exit;
  B2076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2080:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2083;
    D.Enter(10,D.Frame^);
    Exit;
  B2083:
    D.ReturnFrame();
    Exit;
  B2084:
    v1 := D.Argument();
    begin D.Step(2085); goto B2085 end;
  B2085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2088;
    D.Enter(10,D.Frame^);
    Exit;
  B2088:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2089, B2101, B2110, B2113, B2124, B2125, B2133, B2137, B2141, B2145, B2149, B2153, B2157, B2161, B2165, B2169, B2173, B2177, B2181, B2185, B2189, B2193, B2197, B2201, B2205, B2210, B2218, B2222, B2226, B2231, B2239, B2243, B2247, B2252, B2260, B2264, B2268, B2272;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2089: goto B2089;
      2101: goto B2101;
      2110: goto B2110;
      2113: goto B2113;
      2124: goto B2124;
      2125: goto B2125;
      2133: goto B2133;
      2137: goto B2137;
      2141: goto B2141;
      2145: goto B2145;
      2149: goto B2149;
      2153: goto B2153;
      2157: goto B2157;
      2161: goto B2161;
      2165: goto B2165;
      2169: goto B2169;
      2173: goto B2173;
      2177: goto B2177;
      2181: goto B2181;
      2185: goto B2185;
      2189: goto B2189;
      2193: goto B2193;
      2197: goto B2197;
      2201: goto B2201;
      2205: goto B2205;
      2210: goto B2210;
      2218: goto B2218;
      2222: goto B2222;
      2226: goto B2226;
      2231: goto B2231;
      2239: goto B2239;
      2243: goto B2243;
      2247: goto B2247;
      2252: goto B2252;
      2260: goto B2260;
      2264: goto B2264;
      2268: goto B2268;
      2272: goto B2272;
    else D.Trap('invalid continuation') end;
  B2089:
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
    PC := 2101;
    D.Enter(18,D.Frame^);
    Exit;
  B2101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=13));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2268); goto B2268 end else begin D.Step(2110); goto B2110 end;
  B2110:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2113:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2124;
    D.Enter(20,D.Frame^);
    Exit;
  B2124:
    D.ReturnFrame();
    Exit;
  B2125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B2133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2137;
    D.Invoke(D.Target(8),21);
    Exit;
  B2137:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2145;
    D.Invoke(D.Target(8),21);
    Exit;
  B2145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2149:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2153;
    D.Invoke(D.Target(8),21);
    Exit;
  B2153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2161;
    D.Invoke(D.Target(8),21);
    Exit;
  B2161:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2165:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2169;
    D.Invoke(D.Target(8),21);
    Exit;
  B2169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2173:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2177;
    D.Invoke(D.Target(8),21);
    Exit;
  B2177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2185;
    D.Invoke(D.Target(8),21);
    Exit;
  B2185:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2189:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2193;
    D.Invoke(D.Target(8),21);
    Exit;
  B2193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2201;
    D.Invoke(D.Target(8),21);
    Exit;
  B2201:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2205:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2218); goto B2218 end else begin D.Step(2210); goto B2210 end;
  B2210:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    D.ReturnFrame();
    Exit;
  B2218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2222;
    D.Invoke(D.Target(8),21);
    Exit;
  B2222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2239); goto B2239 end else begin D.Step(2231); goto B2231 end;
  B2231:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    D.ReturnFrame();
    Exit;
  B2239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2243;
    D.Invoke(D.Target(8),21);
    Exit;
  B2243:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2260); goto B2260 end else begin D.Step(2252); goto B2252 end;
  B2252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    D.ReturnFrame();
    Exit;
  B2260:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2264;
    D.Invoke(D.Target(8),21);
    Exit;
  B2264:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2268:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2272:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2273, B2292, B2295, B2301, B2303, B2309, B2311, B2315, B2316, B2319, B2320, B2321, B2324;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2273: goto B2273;
      2292: goto B2292;
      2295: goto B2295;
      2301: goto B2301;
      2303: goto B2303;
      2309: goto B2309;
      2311: goto B2311;
      2315: goto B2315;
      2316: goto B2316;
      2319: goto B2319;
      2320: goto B2320;
      2321: goto B2321;
      2324: goto B2324;
    else D.Trap('invalid continuation') end;
  B2273:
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
    if v7=0 then begin D.Step(2320); goto B2320 end else begin D.Step(2292); goto B2292 end;
  B2292:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2295:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2301;
    D.Invoke(D.Target(9),7);
    Exit;
  B2301:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2309); goto B2309 end end else begin D.Step(2303); goto B2303 end;
  B2303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2309;
    D.Invoke(D.Target(9),10);
    Exit;
  B2309:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2316); goto B2316 end else begin D.Step(2311); goto B2311 end;
  B2311:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2315;
    D.Enter(18,D.Frame^);
    Exit;
  B2315:
    D.ReturnFrame();
    Exit;
  B2316:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2319;
    D.Enter(12,D.Frame^);
    Exit;
  B2319:
    D.ReturnFrame();
    Exit;
  B2320:
    v1 := D.Argument();
    begin D.Step(2321); goto B2321 end;
  B2321:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2324;
    D.Enter(12,D.Frame^);
    Exit;
  B2324:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2325, B2346, B2352, B2357, B2361, B2366, B2368, B2373, B2381, B2387, B2400, B2405, B2413, B2438, B2443, B2447, B2466, B2472, B2484, B2489, B2492, B2497, B2501, B2503, B2515, B2520, B2524, B2546, B2550;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2325: goto B2325;
      2346: goto B2346;
      2352: goto B2352;
      2357: goto B2357;
      2361: goto B2361;
      2366: goto B2366;
      2368: goto B2368;
      2373: goto B2373;
      2381: goto B2381;
      2387: goto B2387;
      2400: goto B2400;
      2405: goto B2405;
      2413: goto B2413;
      2438: goto B2438;
      2443: goto B2443;
      2447: goto B2447;
      2466: goto B2466;
      2472: goto B2472;
      2484: goto B2484;
      2489: goto B2489;
      2492: goto B2492;
      2497: goto B2497;
      2501: goto B2501;
      2503: goto B2503;
      2515: goto B2515;
      2520: goto B2520;
      2524: goto B2524;
      2546: goto B2546;
      2550: goto B2550;
    else D.Trap('invalid continuation') end;
  B2325:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(9),17);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(9),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2346;
    D.Enter(21,D.Frame^);
    Exit;
  B2346:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2352;
    D.Enter(21,D.Frame^);
    Exit;
  B2352:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2357;
    D.Invoke(D.Target(8),6);
    Exit;
  B2357:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(2368); goto B2368 end else begin D.Step(2361); goto B2361 end;
  B2361:
    D.ResultWord(124);
    PC := 2366;
    D.Invoke(D.Target(4),1);
    Exit;
  B2366:
    begin D.Step(2373); goto B2373 end;
  B2368:
    D.ResultWord(114);
    PC := 2373;
    D.Invoke(D.Target(4),1);
    Exit;
  B2373:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(0);
    PC := 2381;
    D.Invoke(D.Target(4),1);
    Exit;
  B2381:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2466); goto B2466 end else begin D.Step(2387); goto B2387 end;
  B2387:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := Ord(v5 < 65536);
    if v6=0 then begin D.Step(2466); goto B2466 end else begin D.Step(2400); goto B2400 end;
  B2400:
    D.ResultWord(117);
    PC := 2405;
    D.Invoke(D.Target(4),1);
    Exit;
  B2405:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(0);
    PC := 2413;
    D.Invoke(D.Target(4),1);
    Exit;
  B2413:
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
    PC := 2438;
    D.Invoke(D.Target(8),6);
    Exit;
  B2438:
    D.ResultWord(118);
    PC := 2443;
    D.Invoke(D.Target(4),1);
    Exit;
  B2443:
    D.ResultWord(2);
    PC := 2447;
    D.Invoke(D.Target(4),1);
    Exit;
  B2447:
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
    begin D.Step(2524); goto B2524 end;
  B2466:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2503); goto B2503 end else begin D.Step(2472); goto B2472 end;
  B2472:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v7;
    PC := 2484;
    D.Invoke(D.Target(8),12);
    Exit;
  B2484:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2489;
    D.Invoke(D.Target(8),6);
    Exit;
  B2489:
    PC := 2492;
    D.Invoke(D.Target(8),11);
    Exit;
  B2492:
    D.ResultWord(114);
    PC := 2497;
    D.Invoke(D.Target(4),1);
    Exit;
  B2497:
    D.ResultWord(2);
    PC := 2501;
    D.Invoke(D.Target(4),1);
    Exit;
  B2501:
    begin D.Step(2524); goto B2524 end;
  B2503:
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
    PC := 2515;
    D.Invoke(D.Target(8),6);
    Exit;
  B2515:
    D.ResultWord(118);
    PC := 2520;
    D.Invoke(D.Target(4),1);
    Exit;
  B2520:
    D.ResultWord(2);
    PC := 2524;
    D.Invoke(D.Target(4),1);
    Exit;
  B2524:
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
    PC := 2546;
    D.Invoke(D.Target(4),1);
    Exit;
  B2546:
    D.ResultWord(4);
    PC := 2550;
    D.Invoke(D.Target(4),1);
    Exit;
  B2550:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2551, B2570, B2573, B2584, B2588, B2601, B2609, B2615, B2617, B2622, B2629, B2634, B2636, B2644, B2650, B2652, B2657, B2664, B2669, B2671, B2680, B2704, B2705, B2732, B2735, B2744, B2750, B2753, B2755, B2762, B2768, B2772, B2777, B2783, B2794, B2798, B2801, B2814, B2818, B2820, B2827, B2832, B2848, B2854, B2858, B2866, B2870, B2875, B2884, B2886, B2891, B2900, B2902, B2907, B2916, B2921, B2930, B2932, B2933, B2936, B2945, B2947, B2952, B2957, B2965, B2968, B2975, B2994, B3002, B3006, B3011, B3016, B3021, B3023, B3028, B3033, B3050, B3063, B3069;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2551: goto B2551;
      2570: goto B2570;
      2573: goto B2573;
      2584: goto B2584;
      2588: goto B2588;
      2601: goto B2601;
      2609: goto B2609;
      2615: goto B2615;
      2617: goto B2617;
      2622: goto B2622;
      2629: goto B2629;
      2634: goto B2634;
      2636: goto B2636;
      2644: goto B2644;
      2650: goto B2650;
      2652: goto B2652;
      2657: goto B2657;
      2664: goto B2664;
      2669: goto B2669;
      2671: goto B2671;
      2680: goto B2680;
      2704: goto B2704;
      2705: goto B2705;
      2732: goto B2732;
      2735: goto B2735;
      2744: goto B2744;
      2750: goto B2750;
      2753: goto B2753;
      2755: goto B2755;
      2762: goto B2762;
      2768: goto B2768;
      2772: goto B2772;
      2777: goto B2777;
      2783: goto B2783;
      2794: goto B2794;
      2798: goto B2798;
      2801: goto B2801;
      2814: goto B2814;
      2818: goto B2818;
      2820: goto B2820;
      2827: goto B2827;
      2832: goto B2832;
      2848: goto B2848;
      2854: goto B2854;
      2858: goto B2858;
      2866: goto B2866;
      2870: goto B2870;
      2875: goto B2875;
      2884: goto B2884;
      2886: goto B2886;
      2891: goto B2891;
      2900: goto B2900;
      2902: goto B2902;
      2907: goto B2907;
      2916: goto B2916;
      2921: goto B2921;
      2930: goto B2930;
      2932: goto B2932;
      2933: goto B2933;
      2936: goto B2936;
      2945: goto B2945;
      2947: goto B2947;
      2952: goto B2952;
      2957: goto B2957;
      2965: goto B2965;
      2968: goto B2968;
      2975: goto B2975;
      2994: goto B2994;
      3002: goto B3002;
      3006: goto B3006;
      3011: goto B3011;
      3016: goto B3016;
      3021: goto B3021;
      3023: goto B3023;
      3028: goto B3028;
      3033: goto B3033;
      3050: goto B3050;
      3063: goto B3063;
      3069: goto B3069;
    else D.Trap('invalid continuation') end;
  B2551:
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
    if v6=0 then begin D.Step(2573); goto B2573 end else begin D.Step(2570); goto B2570 end;
  B2570:
    D.Trap('TRAP 72');
    Exit;
  B2573:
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
    PC := 2584;
    D.Enter(10,D.Frame^);
    Exit;
  B2584:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2588;
    D.Enter(21,D.Frame^);
    Exit;
  B2588:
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
    PC := 2601;
    D.Enter(18,D.Frame^);
    Exit;
  B2601:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 19);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2615); goto B2615 end end else begin D.Step(2609); goto B2609 end;
  B2609:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    D.ResultWord(v3);
    begin D.Step(2615); goto B2615 end;
  B2615:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2636); goto B2636 end else begin D.Step(2617); goto B2617 end;
  B2617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2622;
    D.Invoke(D.Target(8),18);
    Exit;
  B2622:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2629;
    D.IndirectCall();
    Exit;
  B2629:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2634;
    D.Invoke(D.Target(8),18);
    Exit;
  B2634:
    begin D.Step(2820); goto B2820 end;
  B2636:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 17);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2650); goto B2650 end end else begin D.Step(2644); goto B2644 end;
  B2644:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 22);
    D.ResultWord(v3);
    begin D.Step(2650); goto B2650 end;
  B2650:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2671); goto B2671 end else begin D.Step(2652); goto B2652 end;
  B2652:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2657;
    D.Invoke(D.Target(8),18);
    Exit;
  B2657:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2664;
    D.IndirectCall();
    Exit;
  B2664:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2669;
    D.Invoke(D.Target(8),18);
    Exit;
  B2669:
    begin D.Step(2820); goto B2820 end;
  B2671:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(2705); goto B2705 end else begin D.Step(2680); goto B2680 end;
  B2680:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(9),17);
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+13)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.ExternalWord(D.Target(9),18);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Check(Int64(v5)+Int64(v7)*10);
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v4) - (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := LongInt(Int64(v11) * (v12));
    D.ResultWord(v1);
    D.ResultWord(v13);
    PC := 2704;
    D.Enter(1,D.Frame^);
    Exit;
  B2704:
    D.ReturnFrame();
    Exit;
  B2705:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 31);
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.ExternalWord(D.Target(9),17);
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+13)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.ExternalWord(D.Target(9),18);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Check(Int64(v5)+Int64(v7)*10);
    D.Words[D.Check(D.Frame^+15)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    PC := 2732;
    D.Invoke(D.Target(8),21);
    Exit;
  B2732:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(2755); goto B2755 end else begin D.Step(2735); goto B2735 end;
  B2735:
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
    PC := 2744;
    D.IndirectCall();
    Exit;
  B2744:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2750;
    D.Invoke(D.Target(8),18);
    Exit;
  B2750:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2753;
    D.Enter(16,D.Frame^);
    Exit;
  B2753:
    begin D.Step(2777); goto B2777 end;
  B2755:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2762;
    D.IndirectCall();
    Exit;
  B2762:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2768;
    D.Invoke(D.Target(8),18);
    Exit;
  B2768:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(2777); goto B2777 end else begin D.Step(2772); goto B2772 end;
  B2772:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2777;
    D.Invoke(D.Target(8),6);
    Exit;
  B2777:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2798); goto B2798 end else begin D.Step(2783); goto B2783 end;
  B2783:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := Ord(v5 <= 65535);
    if v6=0 then begin D.Step(2798); goto B2798 end else begin D.Step(2794); goto B2794 end;
  B2794:
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(2801); goto B2801 end;
  B2798:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2801); goto B2801 end;
  B2801:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := Ord(v7 <= 65535);
    if v8=0 then begin D.Step(2818); goto B2818 end else begin D.Step(2814); goto B2814 end;
  B2814:
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(2820); goto B2820 end;
  B2818:
    D.Words[D.Check(D.Frame^+7)] := 4;
    begin D.Step(2820); goto B2820 end;
  B2820:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(276) shr (v1 and 31)));
    if v2=0 then begin D.Step(2947); goto B2947 end else begin D.Step(2827); goto B2827 end;
  B2827:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2832;
    D.Invoke(D.Target(8),17);
    Exit;
  B2832:
    v1 := D.ExternalWord(D.Target(8),5);
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(2854); goto B2854 end else begin D.Step(2848); goto B2848 end;
  B2848:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 2;
    begin D.Step(2858); goto B2858 end;
  B2854:
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.Words[D.Check(D.Frame^+10)] := 3;
    begin D.Step(2858); goto B2858 end;
  B2858:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2932); goto B2932 end else begin D.Step(2866); goto B2866 end;
  B2866:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2870:
    D.ResultWord(208);
    PC := 2875;
    D.Invoke(D.Target(4),1);
    Exit;
  B2875:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 2884;
    D.Invoke(D.Target(4),1);
    Exit;
  B2884:
    begin D.Step(2936); goto B2936 end;
  B2886:
    D.ResultWord(209);
    PC := 2891;
    D.Invoke(D.Target(4),1);
    Exit;
  B2891:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 2900;
    D.Invoke(D.Target(4),1);
    Exit;
  B2900:
    begin D.Step(2936); goto B2936 end;
  B2902:
    D.ResultWord(209);
    PC := 2907;
    D.Invoke(D.Target(4),1);
    Exit;
  B2907:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 2916;
    D.Invoke(D.Target(4),1);
    Exit;
  B2916:
    D.ResultWord(209);
    PC := 2921;
    D.Invoke(D.Target(4),1);
    Exit;
  B2921:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 2930;
    D.Invoke(D.Target(4),1);
    Exit;
  B2930:
    begin D.Step(2936); goto B2936 end;
  B2932:
    v1 := D.Argument();
    begin D.Step(2933); goto B2933 end;
  B2933:
    D.Trap('TRAP 69');
    Exit;
  B2936:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2858); goto B2858 end else begin D.Step(2945); goto B2945 end;
  B2945:
    begin D.Step(3063); goto B3063 end;
  B2947:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(3063); goto B3063 end else begin D.Step(2952); goto B2952 end;
  B2952:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2994); goto B2994 end else begin D.Step(2957); goto B2957 end;
  B2957:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(3)];
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2965;
    D.Invoke(D.Target(8),18);
    Exit;
  B2965:
    PC := 2968;
    D.Invoke(D.Target(8),13);
    Exit;
  B2968:
    v1 := D.Pool()+631;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2975;
    D.Invoke(D.Target(10),1);
    Exit;
  B2975:
    v1 := D.ExternalAddress(D.Target(8),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(8),5);
    v3 := D.ExternalWord(D.Target(8),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    begin D.Step(3050); goto B3050 end;
  B2994:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3002;
    D.Invoke(D.Target(8),18);
    Exit;
  B3002:
    D.ResultWord(2);
    PC := 3006;
    D.Invoke(D.Target(8),1);
    Exit;
  B3006:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(3023); goto B3023 end else begin D.Step(3011); goto B3011 end;
  B3011:
    D.ResultWord(247);
    PC := 3016;
    D.Invoke(D.Target(4),1);
    Exit;
  B3016:
    D.ResultWord(225);
    PC := 3021;
    D.Invoke(D.Target(4),1);
    Exit;
  B3021:
    begin D.Step(3033); goto B3033 end;
  B3023:
    D.ResultWord(246);
    PC := 3028;
    D.Invoke(D.Target(4),1);
    Exit;
  B3028:
    D.ResultWord(225);
    PC := 3033;
    D.Invoke(D.Target(4),1);
    Exit;
  B3033:
    v1 := D.ExternalAddress(D.Target(8),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(8),5);
    v3 := D.ExternalWord(D.Target(8),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    begin D.Step(3050); goto B3050 end;
  B3050:
    v1 := D.ExternalWord(D.Target(8),6);
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    begin D.Step(3063); goto B3063 end;
  B3063:
    v1 := D.ExternalWord(D.Target(8),2);
    D.ResultWord(v1);
    PC := 3069;
    D.Invoke(D.Target(8),22);
    Exit;
  B3069:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B3076, B3088, B3099, B3106, B3113, B3115, B3126, B3132, B3155, B3168, B3172;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3076: goto B3076;
      3088: goto B3088;
      3099: goto B3099;
      3106: goto B3106;
      3113: goto B3113;
      3115: goto B3115;
      3126: goto B3126;
      3132: goto B3132;
      3155: goto B3155;
      3168: goto B3168;
      3172: goto B3172;
    else D.Trap('invalid continuation') end;
  B3076:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 63);
    if v5=0 then begin D.Step(3099); goto B3099 end else begin D.Step(3088); goto B3088 end;
  B3088:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3099;
    D.Enter(20,D.Frame^);
    Exit;
  B3099:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3113); goto B3113 end end else begin D.Step(3106); goto B3106 end;
  B3106:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 6);
    D.ResultWord(v4);
    begin D.Step(3113); goto B3113 end;
  B3113:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3126); goto B3126 end else begin D.Step(3115); goto B3115 end;
  B3115:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3126;
    D.Enter(20,D.Frame^);
    Exit;
  B3126:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3132;
    D.Enter(18,D.Frame^);
    Exit;
  B3132:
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
    if v9=0 then begin D.Step(3168); goto B3168 end else begin D.Step(3155); goto B3155 end;
  B3155:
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
    PC := 3168;
    D.Enter(20,D.Frame^);
    Exit;
  B3168:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3172;
    D.Enter(1,D.Frame^);
    Exit;
  B3172:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3173, B3189, B3191, B3197, B3198, B3205, B3212, B3215, B3226, B3237, B3248, B3255, B3266, B3277, B3288, B3299, B3310, B3321, B3322, B3327;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3173: goto B3173;
      3189: goto B3189;
      3191: goto B3191;
      3197: goto B3197;
      3198: goto B3198;
      3205: goto B3205;
      3212: goto B3212;
      3215: goto B3215;
      3226: goto B3226;
      3237: goto B3237;
      3248: goto B3248;
      3255: goto B3255;
      3266: goto B3266;
      3277: goto B3277;
      3288: goto B3288;
      3299: goto B3299;
      3310: goto B3310;
      3321: goto B3321;
      3322: goto B3322;
      3327: goto B3327;
    else D.Trap('invalid continuation') end;
  B3173:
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
    PC := 3189;
    D.Invoke(D.Target(9),7);
    Exit;
  B3189:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3198); goto B3198 end else begin D.Step(3191); goto B3191 end;
  B3191:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3197;
    D.Enter(18,D.Frame^);
    Exit;
  B3197:
    D.ReturnFrame();
    Exit;
  B3198:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3205;
    D.IndirectCall();
    Exit;
  B3205:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=14));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(3321); goto B3321 end else begin D.Step(3212); goto B3212 end;
  B3212:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3215:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B3226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B3237:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B3248:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3255:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3266:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 11;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3310:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3321:
    v1 := D.Argument();
    begin D.Step(3322); goto B3322 end;
  B3322:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3327;
    D.Invoke(D.Target(8),18);
    Exit;
  B3327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3334, B3350, B3365, B3372, B3397;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3334: goto B3334;
      3350: goto B3350;
      3365: goto B3365;
      3372: goto B3372;
      3397: goto B3397;
    else D.Trap('invalid continuation') end;
  B3334:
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
    PC := 3350;
    D.Invoke(D.Target(9),4);
    Exit;
  B3350:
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
    begin D.Step(3365); goto B3365 end;
  B3365:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3397); goto B3397 end else begin D.Step(3372); goto B3372 end;
  B3372:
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
    begin D.Step(3365); goto B3365 end;
  B3397:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B3398, B3410, B3413, B3423, B3429;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3398: goto B3398;
      3410: goto B3410;
      3413: goto B3413;
      3423: goto B3423;
      3429: goto B3429;
    else D.Trap('invalid continuation') end;
  B3398:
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
    PC := 3410;
    D.Invoke(D.Target(9),7);
    Exit;
  B3410:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3423); goto B3423 end else begin D.Step(3413); goto B3413 end;
  B3413:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+652;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3423;
    D.Enter(20,D.Frame^);
    Exit;
  B3423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3429;
    D.Enter(18,D.Frame^);
    Exit;
  B3429:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B3430, B3442, B3445, B3455, B3461, B3464;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3430: goto B3430;
      3442: goto B3442;
      3445: goto B3445;
      3455: goto B3455;
      3461: goto B3461;
      3464: goto B3464;
    else D.Trap('invalid continuation') end;
  B3430:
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
    PC := 3442;
    D.Invoke(D.Target(9),7);
    Exit;
  B3442:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3455); goto B3455 end else begin D.Step(3445); goto B3445 end;
  B3445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+656;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3455;
    D.Enter(20,D.Frame^);
    Exit;
  B3455:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3461;
    D.Enter(18,D.Frame^);
    Exit;
  B3461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3464;
    D.Enter(1,D.Frame^);
    Exit;
  B3464:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B3465, B3489, B3500;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3465: goto B3465;
      3489: goto B3489;
      3500: goto B3500;
    else D.Trap('invalid continuation') end;
  B3465:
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
    v7 := LongInt(Cardinal(v5) shl (3 and 31));
    v8 := LongInt(Int64(v3) + (v7));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(3500); goto B3500 end else begin D.Step(3489); goto B3489 end;
  B3489:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3500;
    D.Enter(20,D.Frame^);
    Exit;
  B3500:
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
  procedure Routine37;
  label B3511, B3526, B3537, B3544, B3562, B3569, B3587, B3594, B3598, B3599, B3610;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3511: goto B3511;
      3526: goto B3526;
      3537: goto B3537;
      3544: goto B3544;
      3562: goto B3562;
      3569: goto B3569;
      3587: goto B3587;
      3594: goto B3594;
      3598: goto B3598;
      3599: goto B3599;
      3610: goto B3610;
    else D.Trap('invalid continuation') end;
  B3511:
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
    if v5=0 then begin D.Step(3537); goto B3537 end else begin D.Step(3526); goto B3526 end;
  B3526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3537;
    D.Enter(20,D.Frame^);
    Exit;
  B3537:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(3562); goto B3562 end else begin D.Step(3544); goto B3544 end;
  B3544:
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
  B3562:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(3587); goto B3587 end else begin D.Step(3569); goto B3569 end;
  B3569:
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
  B3587:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(3599); goto B3599 end else begin D.Step(3594); goto B3594 end;
  B3594:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3598;
    D.Enter(36,D.Frame^);
    Exit;
  B3598:
    D.ReturnFrame();
    Exit;
  B3599:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3610;
    D.Enter(20,D.Frame^);
    Exit;
  B3610:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B3611, B3620, B3623, B3645, B3654, B3660;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      3611: goto B3611;
      3620: goto B3620;
      3623: goto B3623;
      3645: goto B3645;
      3654: goto B3654;
      3660: goto B3660;
    else D.Trap('invalid continuation') end;
  B3611:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(3623); goto B3623 end else begin D.Step(3620); goto B3620 end;
  B3620:
    D.Trap('TRAP 72');
    Exit;
  B3623:
    v1 := D.ExternalWord(D.Target(9),11);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(8),3);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(9),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(3660); goto B3660 end else begin D.Step(3645); goto B3645 end;
  B3645:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 3654;
    D.Invoke(D.Target(9),4);
    Exit;
  B3654:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    D.ReturnFrame();
    Exit;
  B3660:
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
    v8 := LongInt(Cardinal(v6) shl (3 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := LongInt(Int64(v9) + (4));
    v11 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v10)],v11);
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    v15 := -(v14);
    D.Words[D.Check(Int64(v12)+2)] := v15;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B3694, B3704, B3707, B3724, B3728, B3744, B3759, B3764, B3769, B3773, B3778, B3783, B3788, B3790, B3795, B3800, B3804, B3809, B3813, B3818, B3822, B3827, B3832, B3837, B3842, B3847, B3852, B3857;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3694: goto B3694;
      3704: goto B3704;
      3707: goto B3707;
      3724: goto B3724;
      3728: goto B3728;
      3744: goto B3744;
      3759: goto B3759;
      3764: goto B3764;
      3769: goto B3769;
      3773: goto B3773;
      3778: goto B3778;
      3783: goto B3783;
      3788: goto B3788;
      3790: goto B3790;
      3795: goto B3795;
      3800: goto B3800;
      3804: goto B3804;
      3809: goto B3809;
      3813: goto B3813;
      3818: goto B3818;
      3822: goto B3822;
      3827: goto B3827;
      3832: goto B3832;
      3837: goto B3837;
      3842: goto B3842;
      3847: goto B3847;
      3852: goto B3852;
      3857: goto B3857;
    else D.Trap('invalid continuation') end;
  B3694:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3707); goto B3707 end else begin D.Step(3704); goto B3704 end;
  B3704:
    D.Trap('TRAP 72');
    Exit;
  B3707:
    v1 := D.ExternalWord(D.Target(8),6);
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 3724;
    D.Invoke(D.Target(8),2);
    Exit;
  B3724:
    D.ResultWord(2);
    PC := 3728;
    D.Invoke(D.Target(8),1);
    Exit;
  B3728:
    v1 := D.ExternalWord(D.Target(8),5);
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(3759); goto B3759 end else begin D.Step(3744); goto B3744 end;
  B3744:
    v1 := D.ExternalWord(D.Target(8),5);
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 1;
    begin D.Step(3764); goto B3764 end;
  B3759:
    D.ResultWord(145);
    PC := 3764;
    D.Invoke(D.Target(4),1);
    Exit;
  B3764:
    D.ResultWord(184);
    PC := 3769;
    D.Invoke(D.Target(4),1);
    Exit;
  B3769:
    D.ResultWord(1);
    PC := 3773;
    D.Invoke(D.Target(4),2);
    Exit;
  B3773:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 4);
    if v2=0 then begin D.Step(3790); goto B3790 end else begin D.Step(3778); goto B3778 end;
  B3778:
    D.ResultWord(211);
    PC := 3783;
    D.Invoke(D.Target(4),1);
    Exit;
  B3783:
    D.ResultWord(224);
    PC := 3788;
    D.Invoke(D.Target(4),1);
    Exit;
  B3788:
    begin D.Step(3857); goto B3857 end;
  B3790:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3804); goto B3804 end else begin D.Step(3795); goto B3795 end;
  B3795:
    D.ResultWord(181);
    PC := 3800;
    D.Invoke(D.Target(4),1);
    Exit;
  B3800:
    D.ResultWord(0);
    PC := 3804;
    D.Invoke(D.Target(4),1);
    Exit;
  B3804:
    D.ResultWord(186);
    PC := 3809;
    D.Invoke(D.Target(4),1);
    Exit;
  B3809:
    D.ResultWord(0);
    PC := 3813;
    D.Invoke(D.Target(4),2);
    Exit;
  B3813:
    D.ResultWord(227);
    PC := 3818;
    D.Invoke(D.Target(4),1);
    Exit;
  B3818:
    D.ResultWord(7);
    PC := 3822;
    D.Invoke(D.Target(4),1);
    Exit;
  B3822:
    D.ResultWord(209);
    PC := 3827;
    D.Invoke(D.Target(4),1);
    Exit;
  B3827:
    D.ResultWord(224);
    PC := 3832;
    D.Invoke(D.Target(4),1);
    Exit;
  B3832:
    D.ResultWord(209);
    PC := 3837;
    D.Invoke(D.Target(4),1);
    Exit;
  B3837:
    D.ResultWord(210);
    PC := 3842;
    D.Invoke(D.Target(4),1);
    Exit;
  B3842:
    D.ResultWord(73);
    PC := 3847;
    D.Invoke(D.Target(4),1);
    Exit;
  B3847:
    D.ResultWord(117);
    PC := 3852;
    D.Invoke(D.Target(4),1);
    Exit;
  B3852:
    v1 := -(7);
    D.ResultWord(v1);
    PC := 3857;
    D.Invoke(D.Target(4),1);
    Exit;
  B3857:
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
  procedure Routine38;
  label B3875, B3893, B3904, B3911, B3919, B3929, B3937, B3947, B3955, B3968, B3974, B3981, B3990, B3999, B4016, B4019, B4021, B4032, B4034, B4039, B4042, B4044, B4055, B4057, B4062, B4097, B4104, B4109, B4114, B4121, B4126, B4131, B4134, B4141, B4176, B4183, B4185, B4190, B4195, B4203, B4209, B4213, B4215, B4226, B4228, B4239, B4244, B4249, B4252, B4257, B4264, B4266, B4269, B4276, B4281, B4285, B4294;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      3875: goto B3875;
      3893: goto B3893;
      3904: goto B3904;
      3911: goto B3911;
      3919: goto B3919;
      3929: goto B3929;
      3937: goto B3937;
      3947: goto B3947;
      3955: goto B3955;
      3968: goto B3968;
      3974: goto B3974;
      3981: goto B3981;
      3990: goto B3990;
      3999: goto B3999;
      4016: goto B4016;
      4019: goto B4019;
      4021: goto B4021;
      4032: goto B4032;
      4034: goto B4034;
      4039: goto B4039;
      4042: goto B4042;
      4044: goto B4044;
      4055: goto B4055;
      4057: goto B4057;
      4062: goto B4062;
      4097: goto B4097;
      4104: goto B4104;
      4109: goto B4109;
      4114: goto B4114;
      4121: goto B4121;
      4126: goto B4126;
      4131: goto B4131;
      4134: goto B4134;
      4141: goto B4141;
      4176: goto B4176;
      4183: goto B4183;
      4185: goto B4185;
      4190: goto B4190;
      4195: goto B4195;
      4203: goto B4203;
      4209: goto B4209;
      4213: goto B4213;
      4215: goto B4215;
      4226: goto B4226;
      4228: goto B4228;
      4239: goto B4239;
      4244: goto B4244;
      4249: goto B4249;
      4252: goto B4252;
      4257: goto B4257;
      4264: goto B4264;
      4266: goto B4266;
      4269: goto B4269;
      4276: goto B4276;
      4281: goto B4281;
      4285: goto B4285;
      4294: goto B4294;
    else D.Trap('invalid continuation') end;
  B3875:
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
    if v7=0 then begin D.Step(3904); goto B3904 end else begin D.Step(3893); goto B3893 end;
  B3893:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3904;
    D.Enter(20,D.Frame^);
    Exit;
  B3904:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3911;
    D.Enter(5,D.Frame^);
    Exit;
  B3911:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3919;
    D.Enter(21,D.Frame^);
    Exit;
  B3919:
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
    PC := 3929;
    D.Enter(6,D.Frame^);
    Exit;
  B3929:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3937;
    D.Enter(21,D.Frame^);
    Exit;
  B3937:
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
    PC := 3947;
    D.Enter(10,D.Frame^);
    Exit;
  B3947:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3955;
    D.Enter(21,D.Frame^);
    Exit;
  B3955:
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
    begin D.Step(3968); goto B3968 end;
  B3968:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4276); goto B4276 end else begin D.Step(3974); goto B3974 end;
  B3974:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(4190); goto B4190 end else begin D.Step(3981); goto B3981 end;
  B3981:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(4097); goto B4097 end else begin D.Step(3990); goto B3990 end;
  B3990:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(4097); goto B4097 end else begin D.Step(3999); goto B3999 end;
  B3999:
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
    if v9<>0 then begin D.ResultWord(1); begin D.Step(4019); goto B4019 end end else begin D.Step(4016); goto B4016 end;
  B4016:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(4019); goto B4019 end;
  B4019:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4034); goto B4034 end else begin D.Step(4021); goto B4021 end;
  B4021:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+9;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4032;
    D.Enter(20,D.Frame^);
    Exit;
  B4032:
    begin D.Step(4269); goto B4269 end;
  B4034:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4042); goto B4042 end end else begin D.Step(4039); goto B4039 end;
  B4039:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(4042); goto B4042 end;
  B4042:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4057); goto B4057 end else begin D.Step(4044); goto B4044 end;
  B4044:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+9;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4055;
    D.Enter(20,D.Frame^);
    Exit;
  B4055:
    begin D.Step(4269); goto B4269 end;
  B4057:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4269); goto B4269 end else begin D.Step(4062); goto B4062 end;
  B4062:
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
    begin D.Step(4269); goto B4269 end;
  B4097:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4104;
    D.IndirectCall();
    Exit;
  B4104:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4109;
    D.Invoke(D.Target(8),18);
    Exit;
  B4109:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 4114;
    D.Enter(16,D.Frame^);
    Exit;
  B4114:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4121;
    D.IndirectCall();
    Exit;
  B4121:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4126;
    D.Invoke(D.Target(8),18);
    Exit;
  B4126:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 4131;
    D.Enter(16,D.Frame^);
    Exit;
  B4131:
    PC := 4134;
    D.Invoke(D.Target(8),13);
    Exit;
  B4134:
    v1 := D.Pool()+660;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 4141;
    D.Invoke(D.Target(10),1);
    Exit;
  B4141:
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
    if v11=0 then begin D.Step(4185); goto B4185 end else begin D.Step(4176); goto B4176 end;
  B4176:
    v1 := D.ExternalWord(D.Target(8),2);
    D.ResultWord(3);
    D.ResultWord(v1);
    PC := 4183;
    D.Invoke(D.Target(8),6);
    Exit;
  B4183:
    begin D.Step(4269); goto B4269 end;
  B4185:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(4269); goto B4269 end;
  B4190:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4195;
    D.IndirectCall();
    Exit;
  B4195:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(4239); goto B4239 end else begin D.Step(4203); goto B4203 end;
  B4203:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4213); goto B4213 end end else begin D.Step(4209); goto B4209 end;
  B4209:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v4);
    begin D.Step(4213); goto B4213 end;
  B4213:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4228); goto B4228 end else begin D.Step(4215); goto B4215 end;
  B4215:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+9;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4226;
    D.Enter(20,D.Frame^);
    Exit;
  B4226:
    begin D.Step(4269); goto B4269 end;
  B4228:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    if Cardinal(v5)>31 then D.Trap('set element');
    v6 := LongInt(Cardinal(1) shl v5);
    v7 := v2 or (v6);
    D.Words[D.Check(Int64(v1)+1)] := v7;
    begin D.Step(4269); goto B4269 end;
  B4239:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4244;
    D.Invoke(D.Target(8),18);
    Exit;
  B4244:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 4249;
    D.Enter(16,D.Frame^);
    Exit;
  B4249:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4252;
    D.Enter(17,D.Frame^);
    Exit;
  B4252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4266); goto B4266 end else begin D.Step(4257); goto B4257 end;
  B4257:
    v1 := D.ExternalWord(D.Target(8),2);
    D.ResultWord(3);
    D.ResultWord(v1);
    PC := 4264;
    D.Invoke(D.Target(8),6);
    Exit;
  B4264:
    begin D.Step(4269); goto B4269 end;
  B4266:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(4269); goto B4269 end;
  B4269:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(3968); goto B3968 end;
  B4276:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4294); goto B4294 end else begin D.Step(4281); goto B4281 end;
  B4281:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(4294); goto B4294 end else begin D.Step(4285); goto B4285 end;
  B4285:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Global(3)];
    D.ResultWord(3);
    D.ResultWord(v4);
    PC := 4294;
    D.Invoke(D.Target(8),6);
    Exit;
  B4294:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B4295, B4326, B4335, B4346, B4352, B4359, B4365, B4374, B4380, B4381, B4385, B4399, B4407, B4409, B4416, B4420, B4424, B4429, B4434, B4441, B4449, B4451, B4462;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      4295: goto B4295;
      4326: goto B4326;
      4335: goto B4335;
      4346: goto B4346;
      4352: goto B4352;
      4359: goto B4359;
      4365: goto B4365;
      4374: goto B4374;
      4380: goto B4380;
      4381: goto B4381;
      4385: goto B4385;
      4399: goto B4399;
      4407: goto B4407;
      4409: goto B4409;
      4416: goto B4416;
      4420: goto B4420;
      4424: goto B4424;
      4429: goto B4429;
      4434: goto B4434;
      4441: goto B4441;
      4449: goto B4449;
      4451: goto B4451;
      4462: goto B4462;
    else D.Trap('invalid continuation') end;
  B4295:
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
    PC := 4326;
    D.Enter(10,D.Frame^);
    Exit;
  B4326:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4346); goto B4346 end else begin D.Step(4335); goto B4335 end;
  B4335:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+662;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4346;
    D.Enter(20,D.Frame^);
    Exit;
  B4346:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(4359); goto B4359 end else begin D.Step(4352); goto B4352 end;
  B4352:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B4359:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 4);
    if v3=0 then begin D.Step(4381); goto B4381 end else begin D.Step(4365); goto B4365 end;
  B4365:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(4381); goto B4381 end else begin D.Step(4374); goto B4374 end;
  B4374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4380;
    D.Enter(38,D.Frame^);
    Exit;
  B4380:
    D.ReturnFrame();
    Exit;
  B4381:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4385;
    D.Enter(2,D.Frame^);
    Exit;
  B4385:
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
    if v6<>0 then begin D.ResultWord(1); begin D.Step(4407); goto B4407 end end else begin D.Step(4399); goto B4399 end;
  B4399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 21);
    D.ResultWord(v4);
    begin D.Step(4407); goto B4407 end;
  B4407:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4451); goto B4451 end else begin D.Step(4409); goto B4409 end;
  B4409:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4416;
    D.Enter(10,D.Frame^);
    Exit;
  B4416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4420;
    D.Enter(21,D.Frame^);
    Exit;
  B4420:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(4424); goto B4424 end;
  B4424:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4462); goto B4462 end else begin D.Step(4429); goto B4429 end;
  B4429:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4434;
    D.IndirectCall();
    Exit;
  B4434:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4441;
    D.Invoke(D.Target(8),20);
    Exit;
  B4441:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4449;
    D.Enter(1,D.Frame^);
    Exit;
  B4449:
    begin D.Step(4424); goto B4424 end;
  B4451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+20;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4462;
    D.Enter(20,D.Frame^);
    Exit;
  B4462:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B4463, B4478, B4485, B4489, B4500, B4503, B4507, B4508, B4512, B4513, B4517, B4518, B4521, B4522, B4526, B4527, B4530, B4531, B4549, B4553, B4554, B4558, B4559, B4560, B4571;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4463: goto B4463;
      4478: goto B4478;
      4485: goto B4485;
      4489: goto B4489;
      4500: goto B4500;
      4503: goto B4503;
      4507: goto B4507;
      4508: goto B4508;
      4512: goto B4512;
      4513: goto B4513;
      4517: goto B4517;
      4518: goto B4518;
      4521: goto B4521;
      4522: goto B4522;
      4526: goto B4526;
      4527: goto B4527;
      4530: goto B4530;
      4531: goto B4531;
      4549: goto B4549;
      4553: goto B4553;
      4554: goto B4554;
      4558: goto B4558;
      4559: goto B4559;
      4560: goto B4560;
      4571: goto B4571;
    else D.Trap('invalid continuation') end;
  B4463:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+675;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 1);
    if v6=0 then begin D.Step(4489); goto B4489 end else begin D.Step(4478); goto B4478 end;
  B4478:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(4489); goto B4489 end else begin D.Step(4485); goto B4485 end;
  B4485:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(4)] := v2;
    begin D.Step(4489); goto B4489 end;
  B4489:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(4559); goto B4559 end else begin D.Step(4500); goto B4500 end;
  B4500:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4503:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4507;
    D.Enter(33,D.Frame^);
    Exit;
  B4507:
    D.ReturnFrame();
    Exit;
  B4508:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4512;
    D.Enter(37,D.Frame^);
    Exit;
  B4512:
    D.ReturnFrame();
    Exit;
  B4513:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4517;
    D.Enter(39,D.Frame^);
    Exit;
  B4517:
    D.ReturnFrame();
    Exit;
  B4518:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4521;
    D.Enter(14,D.Frame^);
    Exit;
  B4521:
    D.ReturnFrame();
    Exit;
  B4522:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4526;
    D.Enter(32,D.Frame^);
    Exit;
  B4526:
    D.ReturnFrame();
    Exit;
  B4527:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4530;
    D.Enter(15,D.Frame^);
    Exit;
  B4530:
    D.ReturnFrame();
    Exit;
  B4531:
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
  B4549:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4553;
    D.Enter(34,D.Frame^);
    Exit;
  B4553:
    D.ReturnFrame();
    Exit;
  B4554:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4558;
    D.Enter(35,D.Frame^);
    Exit;
  B4558:
    D.ReturnFrame();
    Exit;
  B4559:
    v1 := D.Argument();
    begin D.Step(4560); goto B4560 end;
  B4560:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+670;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4571;
    D.Enter(20,D.Frame^);
    Exit;
  B4571:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B4572, B4591, B4598, B4602, B4613, B4616, B4620, B4621, B4625, B4627, B4631, B4633, B4636, B4638, B4642, B4644, B4647, B4649, B4668, B4672, B4673, B4677, B4678, B4679, B4690, B4696, B4698, B4704, B4706, B4713, B4716, B4727, B4738, B4749, B4756, B4767, B4778, B4789, B4800, B4811, B4822, B4823, B4828, B4834;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4572: goto B4572;
      4591: goto B4591;
      4598: goto B4598;
      4602: goto B4602;
      4613: goto B4613;
      4616: goto B4616;
      4620: goto B4620;
      4621: goto B4621;
      4625: goto B4625;
      4627: goto B4627;
      4631: goto B4631;
      4633: goto B4633;
      4636: goto B4636;
      4638: goto B4638;
      4642: goto B4642;
      4644: goto B4644;
      4647: goto B4647;
      4649: goto B4649;
      4668: goto B4668;
      4672: goto B4672;
      4673: goto B4673;
      4677: goto B4677;
      4678: goto B4678;
      4679: goto B4679;
      4690: goto B4690;
      4696: goto B4696;
      4698: goto B4698;
      4704: goto B4704;
      4706: goto B4706;
      4713: goto B4713;
      4716: goto B4716;
      4727: goto B4727;
      4738: goto B4738;
      4749: goto B4749;
      4756: goto B4756;
      4767: goto B4767;
      4778: goto B4778;
      4789: goto B4789;
      4800: goto B4800;
      4811: goto B4811;
      4822: goto B4822;
      4823: goto B4823;
      4828: goto B4828;
      4834: goto B4834;
    else D.Trap('invalid continuation') end;
  B4572:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+747;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Pool()+762;
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 <> 1);
    if v7=0 then begin D.Step(4602); goto B4602 end else begin D.Step(4591); goto B4591 end;
  B4591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(4602); goto B4602 end else begin D.Step(4598); goto B4598 end;
  B4598:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(4)] := v2;
    begin D.Step(4602); goto B4602 end;
  B4602:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(4678); goto B4678 end else begin D.Step(4613); goto B4613 end;
  B4613:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4616:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4620;
    D.Enter(33,D.Frame^);
    Exit;
  B4620:
    D.ReturnFrame();
    Exit;
  B4621:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4625;
    D.Enter(37,D.Frame^);
    Exit;
  B4625:
    begin D.Step(4690); goto B4690 end;
  B4627:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4631;
    D.Enter(39,D.Frame^);
    Exit;
  B4631:
    begin D.Step(4690); goto B4690 end;
  B4633:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4636;
    D.Enter(14,D.Frame^);
    Exit;
  B4636:
    begin D.Step(4690); goto B4690 end;
  B4638:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4642;
    D.Enter(32,D.Frame^);
    Exit;
  B4642:
    begin D.Step(4690); goto B4690 end;
  B4644:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4647;
    D.Enter(15,D.Frame^);
    Exit;
  B4647:
    begin D.Step(4690); goto B4690 end;
  B4649:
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
    begin D.Step(4690); goto B4690 end;
  B4668:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4672;
    D.Enter(34,D.Frame^);
    Exit;
  B4672:
    D.ReturnFrame();
    Exit;
  B4673:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4677;
    D.Enter(35,D.Frame^);
    Exit;
  B4677:
    D.ReturnFrame();
    Exit;
  B4678:
    v1 := D.Argument();
    begin D.Step(4679); goto B4679 end;
  B4679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+742;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4690;
    D.Enter(20,D.Frame^);
    Exit;
  B4690:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4696;
    D.Invoke(D.Target(9),7);
    Exit;
  B4696:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4704); goto B4704 end end else begin D.Step(4698); goto B4698 end;
  B4698:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4704;
    D.Invoke(D.Target(9),10);
    Exit;
  B4704:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4834); goto B4834 end else begin D.Step(4706); goto B4706 end;
  B4706:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=14));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(4822); goto B4822 end else begin D.Step(4713); goto B4713 end;
  B4713:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4716:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B4727:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B4738:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B4749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B4756:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B4767:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B4778:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 11;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B4789:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B4800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B4811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B4822:
    v1 := D.Argument();
    begin D.Step(4823); goto B4823 end;
  B4823:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4828;
    D.Invoke(D.Target(8),18);
    Exit;
  B4828:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    begin D.Step(4834); goto B4834 end;
  B4834:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B4835, B4851;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4835: goto B4835;
      4851: goto B4851;
    else D.Trap('invalid continuation') end;
  B4835:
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
    PC := 4851;
    D.Enter(20,D.Frame^);
    Exit;
  B4851:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4852;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4852: goto B4852;
    else D.Trap('invalid continuation') end;
  B4852:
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
    164..239: Routine20;
    240..264: Routine21;
    265..265: Routine3;
    307..354: Routine4;
    355..518: Routine5;
    519..690: Routine6;
    691..821: Routine7;
    822..955: Routine1;
    956..992: Routine22;
    993..1079: Routine8;
    1080..1107: Routine23;
    1108..1164: Routine24;
    1165..1256: Routine25;
    1257..1382: Routine9;
    1383..1425: Routine27;
    1430..1472: Routine29;
    1473..1559: Routine28;
    1560..1579: Routine26;
    1580..1663: Routine30;
    1664..1732: Routine31;
    1733..2003: Routine10;
    2004..2088: Routine11;
    2089..2272: Routine12;
    2273..2324: Routine13;
    2325..2550: Routine16;
    2551..3069: Routine14;
    3076..3172: Routine15;
    3173..3327: Routine32;
    3334..3397: Routine33;
    3398..3429: Routine34;
    3430..3464: Routine35;
    3465..3500: Routine36;
    3511..3610: Routine37;
    3611..3660: Routine2;
    3694..3857: Routine17;
    3875..4294: Routine38;
    4295..4462: Routine39;
    4463..4571: Routine18;
    4572..4834: Routine19;
    4835..4851: Routine40;
    4852..4852: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

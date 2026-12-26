unit ExAot293_dsu;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from #/dsu.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init293(var Image: TCodeModule);
procedure Run293(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init293(var Image: TCodeModule);
  const DataBytes: array[0..3647] of Byte = (
    100,115,117,0,92,110,67,65,83,72,32,37,100,75,66,92,110,0,0,0,119,114,105,116,101,58,32,37,54,100,32,115,
    101,99,116,111,114,115,92,110,0,0,0,0,114,101,97,100,32,102,114,111,109,58,92,110,0,0,0,0,100,105,115,107,
    32,58,32,37,54,100,32,115,101,99,116,111,114,115,32,40,37,50,100,37,37,41,92,110,0,0,0,0,99,97,115,104,
    32,58,32,37,54,100,32,115,101,99,116,111,114,115,32,40,37,50,100,37,37,41,0,0,37,115,40,34,37,115,34,41,
    32,37,37,115,92,110,0,0,92,110,68,73,83,75,32,32,32,32,32,32,32,32,32,32,99,121,108,115,32,104,100,32,
    109,105,110,32,109,97,120,32,32,115,115,32,32,114,115,32,32,32,115,101,99,115,32,114,116,32,112,114,101,99,92,110,
    0,0,0,0,92,110,83,69,82,73,65,76,32,32,32,32,32,32,32,32,98,97,117,100,32,120,111,110,32,32,120,111,
    102,102,32,32,111,110,32,111,102,102,32,32,112,97,114,32,115,116,111,112,115,32,32,32,32,32,92,110,0,0,0,0,
    92,110,83,80,69,67,73,65,76,92,110,0,92,110,85,78,68,69,70,92,110,0,0,0,37,45,49,50,115,92,110,0,
    103,101,116,95,115,112,101,99,0,0,0,0,37,45,49,50,115,32,37,53,100,32,37,50,100,32,37,50,100,32,32,37,
    50,100,32,37,52,100,32,37,51,100,32,37,54,100,32,37,50,100,32,37,52,100,0,0,32,32,123,0,32,110,114,100,
    121,0,0,0,32,104,114,100,0,0,0,0,32,102,108,112,0,0,0,0,32,119,112,114,111,0,0,0,32,102,109,116,
    84,0,0,0,32,102,109,116,83,0,0,0,32,102,109,116,85,0,0,0,32,125,92,110,0,0,0,0,37,45,49,50,
    115,32,37,53,100,32,37,48,51,98,99,32,37,48,51,98,99,32,37,51,100,32,37,51,100,0,0,0,32,32,110,111,
    32,32,0,0,32,32,111,100,100,32,0,0,32,101,118,101,110,32,0,0,32,32,32,63,32,32,0,0,32,32,49,32,
    32,0,0,0,32,32,50,32,32,0,0,0,32,49,46,53,32,0,0,0,32,32,63,32,32,0,0,0,32,32,32,32,
    32,123,0,0,32,114,97,119,0,0,0,0,32,115,121,110,99,0,0,0,32,125,0,0,92,110,0,0,47,100,101,118,
    47,37,115,0,88,0,0,0,88,0,0,0,111,112,101,110,0,0,0,0,0,0,0,0,42,111,112,101,110,0,0,0,
    37,45,56,115,92,110,0,0,47,100,101,118,0,0,0,0,114,120,0,0,47,100,101,118,0,0,0,0,111,112,101,110,
    0,0,0,0,0,0,0,0,103,101,116,95,115,112,101,99,0,0,0,0,115,101,116,95,115,112,101,99,0,0,0,0,
    97,114,101,32,121,111,117,32,115,117,114,101,63,0,0,0,37,99,0,0,92,110,0,0,115,101,101,107,40,48,41,0,
    114,101,97,100,95,115,101,99,116,111,114,48,0,0,0,0,115,101,101,107,40,48,41,0,114,101,97,100,95,115,101,99,
    116,111,114,48,0,0,0,0,34,37,115,34,32,115,101,99,116,111,114,58,32,37,100,32,32,118,101,114,105,102,121,32,
    101,114,114,111,114,58,32,37,37,115,92,110,0,0,0,0,34,37,115,34,32,116,37,48,52,100,32,104,37,100,32,115,
    37,48,50,100,32,118,101,114,105,102,121,32,101,114,114,111,114,58,32,37,37,115,92,110,0,0,0,0,32,69,82,82,
    79,82,115,32,0,0,0,0,32,118,101,114,105,102,121,105,110,103,32,34,37,115,34,32,0,0,0,0,92,110,0,0,
    115,101,101,107,0,0,0,0,32,32,37,50,100,37,37,32,32,37,104,104,92,114,0,0,118,101,114,105,102,121,105,110,
    103,32,99,111,109,112,108,101,116,101,100,92,110,0,0,0,32,119,105,116,104,32,37,100,32,101,114,114,111,114,115,0,
    32,37,100,32,115,101,99,116,111,114,115,32,114,101,97,100,32,97,102,116,101,114,32,114,101,116,114,121,0,0,0,0,
    34,37,115,34,32,116,37,48,52,100,46,104,37,48,50,100,32,37,124,54,115,32,101,114,114,111,114,58,32,37,37,115,
    92,110,0,0,102,111,114,109,97,116,116,105,110,103,32,99,111,109,112,108,101,116,101,100,0,0,0,0,32,119,105,116,
    104,32,37,100,32,101,114,114,111,114,115,0,92,110,0,0,34,37,115,34,32,112,114,101,112,97,114,101,32,101,114,114,
    111,114,58,32,37,37,115,92,110,0,0,0,83,97,118,101,32,102,111,114,109,97,116,32,105,109,112,111,115,115,105,98,
    108,101,33,87,104,111,108,101,32,100,105,115,107,32,119,105,108,108,32,98,101,32,102,111,114,109,97,116,105,110,103,33,
    92,110,0,0,102,111,114,109,97,116,0,0,115,101,101,107,0,0,0,0,114,101,97,100,0,0,0,0,115,101,101,107,
    0,0,0,0,119,114,105,116,101,0,0,0,92,110,0,0,83,79,70,84,32,0,0,0,70,79,82,77,65,84,32,34,
    37,115,34,59,32,0,0,0,102,111,114,109,97,116,116,105,110,103,32,34,37,115,34,92,110,0,0,0,99,121,108,32,
    37,100,92,114,0,0,0,0,102,111,114,109,97,116,0,0,120,0,0,0,100,101,118,105,99,101,32,34,37,115,34,32,
    112,111,119,101,114,101,100,32,111,102,102,92,110,0,0,0,34,37,115,34,32,37,115,32,112,111,119,101,114,32,111,102,
    102,58,32,37,37,115,92,110,0,0,0,0,100,111,110,39,116,0,0,0,120,0,0,0,92,110,80,65,82,75,32,65,
    76,76,32,0,92,114,0,0,37,56,100,0,37,53,100,0,37,56,100,0,37,56,100,92,110,0,0,0,37,56,100,92,
    110,0,0,0,37,56,100,92,110,0,0,0,37,56,100,92,110,0,0,0,37,56,100,92,110,0,0,0,37,56,100,92,
    110,0,0,0,37,56,100,92,110,0,0,0,37,56,100,92,110,0,0,0,37,56,100,92,110,0,0,0,37,56,100,0,
    40,18,0,0,186,17,0,0,190,17,0,0,203,17,0,0,216,17,0,0,227,17,0,0,238,17,0,0,249,17,0,0,
    4,18,0,0,15,18,0,0,26,18,0,0,92,114,32,37,48,51,98,99,0,0,0,0,32,37,48,51,98,99,0,0,
    37,53,100,92,110,0,0,0,32,37,48,51,98,99,92,110,0,0,0,0,32,37,48,51,98,99,92,110,0,0,0,0,
    37,53,100,92,110,0,0,0,37,53,100,92,110,0,0,0,32,32,32,110,111,92,110,0,32,32,111,100,100,92,110,0,
    32,101,118,101,110,92,110,0,32,32,32,63,92,110,0,0,32,32,32,32,48,0,0,0,32,32,32,32,49,0,0,0,
    32,32,32,32,50,0,0,0,32,32,49,46,53,0,0,0,32,32,32,63,0,0,0,0,32,32,32,110,111,0,0,0,
    32,32,111,100,100,0,0,0,32,101,118,101,110,0,0,0,141,20,0,0,161,20,0,0,181,20,0,0,32,32,32,32,
    48,0,0,0,32,32,32,32,49,0,0,0,32,32,49,46,53,0,0,0,32,32,32,32,50,0,0,0,33,21,0,0,
    54,21,0,0,75,21,0,0,96,21,0,0,2,22,0,0,192,21,0,0,203,21,0,0,214,21,0,0,225,21,0,0,
    236,21,0,0,247,21,0,0,251,21,0,0,68,22,0,0,91,22,0,0,111,22,0,0,131,22,0,0,151,22,0,0,
    171,22,0,0,85,110,99,110,111,119,110,32,100,101,118,105,115,101,33,0,116,0,0,0,115,0,0,0,104,0,0,0,
    118,0,0,0,102,115,0,0,108,115,0,0,115,115,0,0,114,115,0,0,114,97,116,101,0,0,0,0,112,114,101,99,
    0,0,0,0,105,108,108,101,103,97,108,32,115,101,99,116,111,114,115,32,115,112,101,99,105,102,105,99,97,116,105,111,
    110,92,110,0,32,32,34,100,115,117,34,32,32,100,101,118,105,99,101,32,115,101,116,117,112,32,117,116,105,108,105,116,
    121,32,112,114,111,103,114,97,109,32,40,99,41,32,75,82,79,78,79,83,92,110,92,110,32,32,115,101,116,117,112,32,
    100,101,118,105,99,101,32,97,116,116,114,105,98,117,116,101,115,32,97,116,32,34,46,34,32,38,32,34,47,100,101,118,
    34,32,100,105,114,101,99,116,111,114,105,101,115,92,110,0,117,115,97,103,101,58,92,110,32,32,32,100,115,117,32,91,
    110,97,109,101,93,32,91,45,104,108,116,118,112,102,70,115,93,32,123,99,104,97,110,103,101,95,115,112,101,99,95,101,
    113,117,97,116,105,111,110,125,92,110,87,65,82,78,73,78,71,58,32,66,101,32,115,117,114,101,44,32,116,104,97,116,
    32,110,111,32,111,116,104,101,114,32,116,97,115,107,115,32,97,114,101,32,111,112,101,114,97,116,105,110,103,32,111,110,
    32,100,101,118,105,99,101,32,110,111,119,33,92,110,0,0,92,110,32,32,45,108,32,32,32,100,101,118,105,99,101,32,
    32,32,108,105,115,116,32,32,32,32,32,45,102,32,32,32,102,111,114,109,97,116,32,97,110,100,32,109,97,114,107,92,
    110,32,32,45,118,32,32,32,118,101,114,105,102,121,32,32,32,100,105,115,107,32,32,32,32,32,45,115,102,32,32,115,
    97,118,101,32,32,32,32,32,102,111,114,109,97,116,92,110,32,32,45,116,32,32,32,102,115,32,115,116,97,116,105,115,
    116,105,99,115,32,32,32,32,32,45,70,32,32,32,102,111,114,109,97,116,32,32,32,32,32,100,105,115,107,92,110,32,
    32,45,112,32,32,32,112,111,119,101,114,32,32,32,32,32,111,102,102,32,32,32,32,32,45,109,32,32,32,109,97,114,
    107,32,32,32,32,32,32,32,100,105,115,107,92,110,0,0,32,32,115,61,115,101,99,116,111,114,115,32,32,32,32,32,
    34,115,101,99,116,111,114,115,32,112,101,114,32,116,114,97,99,107,34,92,110,32,32,102,115,61,115,101,99,116,111,114,
    95,110,111,32,32,34,110,117,109,98,101,114,32,111,102,32,102,105,114,115,116,32,115,101,99,116,111,114,34,92,110,32,
    32,108,115,61,115,101,99,116,111,114,95,110,111,32,32,34,110,117,109,98,101,114,32,111,102,32,108,97,115,116,32,32,
    115,101,99,116,111,114,34,92,110,32,32,116,61,116,114,97,99,107,115,32,32,32,32,32,32,34,116,114,97,99,107,115,
    32,32,111,110,32,32,100,105,115,107,34,92,110,32,32,104,61,104,101,97,100,115,32,32,32,32,32,32,32,34,104,101,
    97,100,115,34,92,110,32,32,118,61,118,111,108,115,105,122,101,32,32,32,32,32,34,110,117,109,98,101,114,32,111,102,
    32,115,101,99,116,111,114,115,32,111,110,32,118,111,108,117,109,101,34,92,110,0,0,0,32,32,115,115,61,115,101,99,
    115,105,122,101,32,32,32,32,34,115,101,99,116,111,114,32,32,115,105,122,101,32,40,98,121,116,101,115,41,34,92,110,
    32,32,114,115,61,114,101,115,115,101,99,115,32,32,32,32,34,110,117,109,98,101,114,32,111,102,32,114,101,115,101,114,
    118,101,100,32,115,101,99,116,111,114,115,34,92,110,32,32,114,97,116,101,61,114,97,116,101,32,32,32,32,32,34,104,
    101,97,100,115,32,115,116,101,112,112,105,110,103,32,114,97,116,101,34,92,110,32,32,112,114,101,99,61,116,114,97,99,
    107,95,110,111,32,34,116,114,97,99,107,32,116,111,32,115,116,97,114,116,32,112,114,101,99,111,109,112,101,110,115,97,
    116,105,111,110,34,92,110,0,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,76,101,111,112,111,108,100,44,32,68,101,99,32,48,55,32,57,48,92,110,0,
    91,120,93,32,115,32,97,32,118,32,101,32,32,38,32,32,101,32,88,32,105,32,116,0,91,112,93,32,115,101,99,116,
    111,114,115,32,80,101,114,32,116,114,97,99,107,0,0,0,91,102,93,32,110,117,109,98,101,114,32,111,102,32,70,105,
    114,115,116,32,115,101,99,116,111,114,0,0,91,108,93,32,110,117,109,98,101,114,32,111,102,32,76,97,115,116,32,32,
    115,101,99,116,111,114,0,0,91,100,93,32,116,114,97,99,107,115,32,32,111,110,32,32,68,105,115,107,0,0,0,0,
    91,104,93,32,72,101,97,100,115,32,32,32,32,32,32,32,32,32,32,32,0,0,0,0,91,118,93,32,110,117,109,98,
    101,114,32,111,102,32,115,101,99,116,111,114,115,32,111,110,32,86,111,108,117,109,101,0,91,115,93,32,115,101,99,116,
    111,114,32,32,83,105,122,101,32,40,98,121,116,101,115,41,0,0,0,0,91,114,93,32,110,117,109,98,101,114,32,111,
    102,32,82,101,115,101,114,118,101,100,32,115,101,99,116,111,114,115,0,0,91,101,93,32,104,69,97,100,115,32,115,116,
    101,112,112,105,110,103,32,114,97,116,101,0,91,116,93,32,84,114,97,99,107,32,116,111,32,115,116,97,114,116,32,112,
    114,101,99,111,109,112,101,110,115,97,116,105,111,110,0,0,115,97,86,101,0,0,0,0,66,97,117,100,0,0,0,0,
    120,111,110,0,120,111,102,102,0,0,0,0,111,110,0,0,111,102,102,0,80,97,114,0,83,116,111,112,115,0,0,0,
    78,111,0,0,79,100,100,0,69,118,101,110,0,0,0,0,32,32,48,0,32,32,49,0,49,46,53,0,32,32,50,0,
    0,0,0,0,37,115,0,0,76,97,98,116,97,109,32,45,32,51,48,48,48,32,102,111,114,109,97,116,32,53,46,50,
    53,34,0,0,87,111,114,107,83,116,97,116,105,111,110,32,87,83,50,46,54,32,40,56,48,32,116,114,97,99,107,115,
    41,0,0,0,87,111,114,107,83,116,97,116,105,111,110,32,87,83,50,46,54,32,40,52,48,32,116,114,97,99,107,115,
    41,0,0,0,73,66,77,45,80,67,32,51,54,48,32,75,66,0,0,0,73,66,77,45,80,67,32,55,50,48,32,75,
    66,0,0,0,79,116,104,101,114,0,0,0,32,72,101,108,112,0,0,0,32,70,111,114,109,0,0,0,32,115,84,97,
    116,0,0,0,32,83,97,118,101,0,0,0,32,76,105,115,116,0,0,0,32,80,111,119,101,114,0,0,32,86,101,114,
    105,102,0,0,32,77,97,114,107,0,0,0,32,115,112,69,99,0,0,0,32,32,68,101,118,0,0,0,32,79,78,0,
    32,79,70,70,0,0,0,0,0,0,0,0,206,31,0,0,209,31,0,0,4,32,0,0,8,32,0,0,12,32,0,0,
    15,32,0,0,19,32,0,0,22,32,0,0,26,32,0,0,30,32,0,0,34,32,0,0,38,32,0,0,47,100,101,118,
    0,0,0,0,114,120,0,0,47,100,101,118,0,0,0,0,111,112,101,110,0,0,0,0,48,32,0,0,224,0,0,0,
    6,1,0,0,192,1,0,0,238,1,0,0,27,2,0,0,247,1,0,0,82,2,0,0,157,4,0,0,162,5,0,0,
    40,5,0,0,126,5,0,0,66,6,0,0,92,6,0,0,113,6,0,0,154,6,0,0,228,6,0,0,30,7,0,0,
    168,8,0,0,245,7,0,0,115,12,0,0,67,10,0,0,135,10,0,0,33,11,0,0,153,11,0,0,6,12,0,0,
    186,14,0,0,18,14,0,0,138,14,0,0,197,15,0,0,129,15,0,0,125,17,0,0,88,16,0,0,122,16,0,0,
    128,21,0,0,53,18,0,0,242,18,0,0,70,20,0,0,212,20,0,0,15,22,0,0,194,22,0,0,44,23,0,0,
    22,23,0,0,120,24,0,0,241,24,0,0,244,24,0,0,145,25,0,0,197,26,0,0,163,27,0,0,246,27,0,0,
    98,28,0,0,14,29,0,0,168,29,0,0,69,31,0,0,152,31,0,0,217,31,0,0,16,0,0,0,0,2,0,0,
    12,0,0,0,20,0,0,0,6,0,0,0,14,0,0,0,5,0,0,0,16,0,0,0,3,0,0,0,16,0,0,0);

  begin with Image do begin
    Name := 'dsu'; Path := Name+'.pas';
    Pool := 846; Procs := 56; Code := Procs;
    Multi := 5; Extra := 578;
    Globals := 64; SetLength(Imports,18);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 32;
    Imports[1].Target := 9;
    Imports[2].Target := 38;
    Imports[3].Target := 10;
    Imports[4].Target := 40;
    Imports[5].Target := 58;
    Imports[6].Target := 56;
    Imports[7].Target := 6;
    Imports[8].Target := 7;
    Imports[9].Target := 34;
    Imports[10].Target := 45;
    Imports[11].Target := 46;
    Imports[12].Target := 43;
    Imports[13].Target := 36;
    Imports[14].Target := 35;
    Imports[15].Target := 55;
    Imports[16].Target := 54;
    Imports[17].Target := 37;
  end end;

procedure Run293(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B224, B237, B239, B244, B249, B259;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      224: goto B224;
      237: goto B237;
      239: goto B239;
      244: goto B244;
      249: goto B249;
      259: goto B259;
    else D.Trap('invalid continuation') end;
  B224:
    D.Reserve(2);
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
    v7 := D.Words[D.Global(21)];
    D.ResultWord(v7);
    PC := 237;
    D.Invoke(D.Target(15),5);
    Exit;
  B237:
    v1 := D.Argument();
    if v1=0 then begin D.Step(249); goto B249 end else begin D.Step(239); goto B239 end;
  B239:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    PC := 244;
    D.Invoke(D.Target(15),3);
    Exit;
  B244:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    PC := 249;
    D.Invoke(D.Target(15),9);
    Exit;
  B249:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 259;
    D.Invoke(D.Target(15),18);
    Exit;
  B259:
    D.Words[D.Global(15)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B262, B270, B275, B280, B287, B295, B315, B325, B344, B354, B362, B374, B405, B432, B437, B442, B447;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      262: goto B262;
      270: goto B270;
      275: goto B275;
      280: goto B280;
      287: goto B287;
      295: goto B295;
      315: goto B315;
      325: goto B325;
      344: goto B344;
      354: goto B354;
      362: goto B362;
      374: goto B374;
      405: goto B405;
      432: goto B432;
      437: goto B437;
      442: goto B442;
      447: goto B447;
    else D.Trap('invalid continuation') end;
  B262:
    D.Reserve(3);
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 270;
    D.Invoke(D.Target(15),25);
    Exit;
  B270:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 275;
    D.Invoke(D.Target(15),3);
    Exit;
  B275:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 280;
    D.Invoke(D.Target(15),9);
    Exit;
  B280:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 287;
    D.Invoke(D.Target(15),13);
    Exit;
  B287:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(769);
    D.ResultWord(v1);
    PC := 295;
    D.Invoke(D.Target(14),1);
    Exit;
  B295:
    v1 := D.Words[D.Global(20)];
    v2 := D.Pool()+1;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := SarLongInt(v5,8 and 31);
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 315;
    D.Invoke(D.Target(15),18);
    Exit;
  B315:
    D.Release(1);
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(770);
    D.ResultWord(v1);
    PC := 325;
    D.Invoke(D.Target(14),1);
    Exit;
  B325:
    v1 := D.Words[D.Global(20)];
    v2 := D.Pool()+5;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 344;
    D.Invoke(D.Target(15),18);
    Exit;
  B344:
    D.Release(1);
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(771);
    D.ResultWord(v1);
    PC := 354;
    D.Invoke(D.Target(14),1);
    Exit;
  B354:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(772);
    D.ResultWord(v1);
    PC := 362;
    D.Invoke(D.Target(14),1);
    Exit;
  B362:
    v1 := D.Words[D.Global(20)];
    v2 := D.Pool()+11;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 374;
    D.Invoke(D.Target(15),18);
    Exit;
  B374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) * (100));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v2,v5,kdDiv);
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Global(20)];
    v8 := D.Pool()+15;
    v9 := D.Reserve(2);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(28);
    D.SaveValues();
    D.Store(v9);
    v10 := D.Take();
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+1)] := v12;
    D.RestoreValues(v10);
    D.ResultWord(1);
    PC := 405;
    D.Invoke(D.Target(15),18);
    Exit;
  B405:
    D.Release(2);
    v1 := D.Words[D.Global(20)];
    v2 := D.Pool()+23;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(26);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(100) - (v6));
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 432;
    D.Invoke(D.Target(15),18);
    Exit;
  B432:
    D.Release(2);
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(447); goto B447 end else begin D.Step(437); goto B437 end;
  B437:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 442;
    D.Invoke(D.Target(11),1);
    Exit;
  B442:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 447;
    D.Invoke(D.Target(15),4);
    Exit;
  B447:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B448, B487, B493;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      448: goto B448;
      487: goto B487;
      493: goto B493;
    else D.Trap('invalid continuation') end;
  B448:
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
    v7 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Reserve(2);
    v9 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    D.Words[D.Check(Int64(v8)+0)] := 79;
    v10 := D.ExternalWord(D.Target(5),9);
    v11 := D.Pool()+30;
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(14);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+0)] := v13;
    v14 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v12)+1)] := v14;
    D.RestoreValues(v12);
    D.ResultWord(1);
    PC := 487;
    D.Invoke(D.Target(16),6);
    Exit;
  B487:
    D.Release(4);
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 493;
    D.Enter(1,D.Frame^);
    Exit;
  B493:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B494;
  begin
    case PC of
      494: goto B494;
    else D.Trap('invalid continuation') end;
  B494:
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(11)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B503, B512, B513, B522, B532, B538;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      503: goto B503;
      512: goto B512;
      513: goto B513;
      522: goto B522;
      532: goto B532;
      538: goto B538;
    else D.Trap('invalid continuation') end;
  B503:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(513); goto B513 end else begin D.Step(512); goto B512 end;
  B512:
    D.ReturnFrame();
    Exit;
  B513:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 522;
    D.Invoke(D.Target(15),33);
    Exit;
  B522:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 532;
    D.Invoke(D.Target(15),18);
    Exit;
  B532:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 538;
    D.Invoke(D.Target(15),33);
    Exit;
  B538:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B539, B545, B553, B554, B559, B567, B568, B574, B581, B582, B586, B593;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      539: goto B539;
      545: goto B545;
      553: goto B553;
      554: goto B554;
      559: goto B559;
      567: goto B567;
      568: goto B568;
      574: goto B574;
      581: goto B581;
      582: goto B582;
      586: goto B586;
      593: goto B593;
    else D.Trap('invalid continuation') end;
  B539:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(554); goto B554 end else begin D.Step(545); goto B545 end;
  B545:
    v1 := D.Global(10);
    v2 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(56);
    PC := 553;
    D.Enter(6,D.Frame^);
    Exit;
  B553:
    D.ReturnFrame();
    Exit;
  B554:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(568); goto B568 end else begin D.Step(559); goto B559 end;
  B559:
    v1 := D.Global(8);
    v2 := D.Pool()+49;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(56);
    PC := 567;
    D.Enter(6,D.Frame^);
    Exit;
  B567:
    D.ReturnFrame();
    Exit;
  B568:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (16);
    if v2=0 then begin D.Step(582); goto B582 end else begin D.Step(574); goto B574 end;
  B574:
    v1 := D.Global(9);
    v2 := D.Pool()+64;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 581;
    D.Enter(6,D.Frame^);
    Exit;
  B581:
    D.ReturnFrame();
    Exit;
  B582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(593); goto B593 end else begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Global(11);
    v2 := D.Pool()+67;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 593;
    D.Enter(6,D.Frame^);
    Exit;
  B593:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B594, B605, B608, B613, B619, B620, B624, B629, B647, B650, B655, B664, B670, B675, B676, B680, B684, B739, B753, B760, B772, B778, B790, B796, B808, B815, B827, B834, B846, B852, B864, B871, B883, B895, B896, B900, B905, B944, B952, B958, B970, B976, B988, B994, B1006, B1008, B1020, B1027, B1034, B1046, B1053, B1065, B1072, B1084, B1086, B1098, B1106, B1118, B1124, B1136, B1144, B1156, B1168, B1180;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      594: goto B594;
      605: goto B605;
      608: goto B608;
      613: goto B613;
      619: goto B619;
      620: goto B620;
      624: goto B624;
      629: goto B629;
      647: goto B647;
      650: goto B650;
      655: goto B655;
      664: goto B664;
      670: goto B670;
      675: goto B675;
      676: goto B676;
      680: goto B680;
      684: goto B684;
      739: goto B739;
      753: goto B753;
      760: goto B760;
      772: goto B772;
      778: goto B778;
      790: goto B790;
      796: goto B796;
      808: goto B808;
      815: goto B815;
      827: goto B827;
      834: goto B834;
      846: goto B846;
      852: goto B852;
      864: goto B864;
      871: goto B871;
      883: goto B883;
      895: goto B895;
      896: goto B896;
      900: goto B900;
      905: goto B905;
      944: goto B944;
      952: goto B952;
      958: goto B958;
      970: goto B970;
      976: goto B976;
      988: goto B988;
      994: goto B994;
      1006: goto B1006;
      1008: goto B1008;
      1020: goto B1020;
      1027: goto B1027;
      1034: goto B1034;
      1046: goto B1046;
      1053: goto B1053;
      1065: goto B1065;
      1072: goto B1072;
      1084: goto B1084;
      1086: goto B1086;
      1098: goto B1098;
      1106: goto B1106;
      1118: goto B1118;
      1124: goto B1124;
      1136: goto B1136;
      1144: goto B1144;
      1156: goto B1156;
      1168: goto B1168;
      1180: goto B1180;
    else D.Trap('invalid continuation') end;
  B594:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(17)];
    D.ResultWord(v3);
    PC := 605;
    D.Invoke(D.Target(15),11);
    Exit;
  B605:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(613); goto B613 end else begin D.Step(608); goto B608 end;
  B608:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 613;
    D.Invoke(D.Target(15),9);
    Exit;
  B613:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 619;
    D.Invoke(D.Target(5),22);
    Exit;
  B619:
    PC := 620;
    D.Enter(5,D.Frame^);
    Exit;
  B620:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 624;
    D.Invoke(D.Target(5),22);
    Exit;
  B624:
    v1 := D.Argument();
    v2 := v1 and (16);
    if v2=0 then begin D.Step(650); goto B650 end else begin D.Step(629); goto B629 end;
  B629:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+70;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 647;
    D.Invoke(D.Target(15),18);
    Exit;
  B647:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B650:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 655;
    D.Invoke(D.Target(4),5);
    Exit;
  B655:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 664;
    D.Invoke(D.Target(5),69);
    Exit;
  B664:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(676); goto B676 end else begin D.Step(670); goto B670 end;
  B670:
    v1 := D.Pool()+72;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 675;
    D.Enter(3,D.Frame^);
    Exit;
  B675:
    D.ReturnFrame();
    Exit;
  B676:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 680;
    D.Invoke(D.Target(5),22);
    Exit;
  B680:
    v1 := D.Argument();
    v2 := v1 and (4);
    if v2=0 then begin D.Step(896); goto B896 end else begin D.Step(684); goto B684 end;
  B684:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+75;
    v3 := D.Reserve(10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(42);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    D.Words[D.Check(Int64(v4)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    D.Words[D.Check(Int64(v4)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+10)];
    D.Words[D.Check(Int64(v4)+4)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    D.Words[D.Check(Int64(v4)+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+11)];
    D.Words[D.Check(Int64(v4)+6)] := v17;
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+4)];
    D.Words[D.Check(Int64(v4)+7)] := v19;
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+13)];
    D.Words[D.Check(Int64(v4)+8)] := v21;
    v22 := D.Words[D.Check(D.Frame^+6)];
    v23 := D.Words[D.Check(Int64(v22)+12)];
    D.Words[D.Check(Int64(v4)+9)] := v23;
    D.RestoreValues(v4);
    D.ResultWord(9);
    PC := 739;
    D.Invoke(D.Target(15),18);
    Exit;
  B739:
    D.Release(10);
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+86;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 753;
    D.Invoke(D.Target(15),18);
    Exit;
  B753:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(772); goto B772 end else begin D.Step(760); goto B760 end;
  B760:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+87;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 772;
    D.Invoke(D.Target(15),18);
    Exit;
  B772:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 4 and (v2);
    if v3=0 then begin D.Step(790); goto B790 end else begin D.Step(778); goto B778 end;
  B778:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+89;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 790;
    D.Invoke(D.Target(15),18);
    Exit;
  B790:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 2 and (v2);
    if v3=0 then begin D.Step(808); goto B808 end else begin D.Step(796); goto B796 end;
  B796:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+91;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 808;
    D.Invoke(D.Target(15),18);
    Exit;
  B808:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 64 and (v2);
    if v3=0 then begin D.Step(827); goto B827 end else begin D.Step(815); goto B815 end;
  B815:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+93;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 827;
    D.Invoke(D.Target(15),18);
    Exit;
  B827:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 16 and (v2);
    if v3=0 then begin D.Step(846); goto B846 end else begin D.Step(834); goto B834 end;
  B834:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+95;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 846;
    D.Invoke(D.Target(15),18);
    Exit;
  B846:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 8 and (v2);
    if v3=0 then begin D.Step(864); goto B864 end else begin D.Step(852); goto B852 end;
  B852:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+97;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 864;
    D.Invoke(D.Target(15),18);
    Exit;
  B864:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 32 and (v2);
    if v3=0 then begin D.Step(883); goto B883 end else begin D.Step(871); goto B871 end;
  B871:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+99;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 883;
    D.Invoke(D.Target(15),18);
    Exit;
  B883:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+101;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 895;
    D.Invoke(D.Target(15),18);
    Exit;
  B895:
    D.ReturnFrame();
    Exit;
  B896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 900;
    D.Invoke(D.Target(5),22);
    Exit;
  B900:
    v1 := D.Argument();
    v2 := v1 and (8);
    if v2=0 then begin D.Step(1180); goto B1180 end else begin D.Step(905); goto B905 end;
  B905:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+103;
    v3 := D.Reserve(6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(Int64(v4)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.Words[D.Check(Int64(v4)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    D.Words[D.Check(Int64(v4)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    D.Words[D.Check(Int64(v4)+4)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+8)];
    D.Words[D.Check(Int64(v4)+5)] := v15;
    D.RestoreValues(v4);
    D.ResultWord(5);
    PC := 944;
    D.Invoke(D.Target(15),18);
    Exit;
  B944:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 14 and (v2);
    if v3=0 then begin D.Step(1008); goto B1008 end else begin D.Step(952); goto B952 end;
  B952:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 2 and (v2);
    if v3=0 then begin D.Step(970); goto B970 end else begin D.Step(958); goto B958 end;
  B958:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+111;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 970;
    D.Invoke(D.Target(15),18);
    Exit;
  B970:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 4 and (v2);
    if v3=0 then begin D.Step(988); goto B988 end else begin D.Step(976); goto B976 end;
  B976:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+113;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 988;
    D.Invoke(D.Target(15),18);
    Exit;
  B988:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 8 and (v2);
    if v3=0 then begin D.Step(1020); goto B1020 end else begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+115;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1006;
    D.Invoke(D.Target(15),18);
    Exit;
  B1006:
    begin D.Step(1020); goto B1020 end;
  B1008:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+117;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1020;
    D.Invoke(D.Target(15),18);
    Exit;
  B1020:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 224 and (v2);
    if v3=0 then begin D.Step(1086); goto B1086 end else begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 32 and (v2);
    if v3=0 then begin D.Step(1046); goto B1046 end else begin D.Step(1034); goto B1034 end;
  B1034:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+119;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1046;
    D.Invoke(D.Target(15),18);
    Exit;
  B1046:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 128 and (v2);
    if v3=0 then begin D.Step(1065); goto B1065 end else begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+121;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1065;
    D.Invoke(D.Target(15),18);
    Exit;
  B1065:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 64 and (v2);
    if v3=0 then begin D.Step(1098); goto B1098 end else begin D.Step(1072); goto B1072 end;
  B1072:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+123;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1084;
    D.Invoke(D.Target(15),18);
    Exit;
  B1084:
    begin D.Step(1098); goto B1098 end;
  B1086:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+125;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1098;
    D.Invoke(D.Target(15),18);
    Exit;
  B1098:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 257 and (v2);
    if v3=0 then begin D.Step(1168); goto B1168 end else begin D.Step(1106); goto B1106 end;
  B1106:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+127;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1118;
    D.Invoke(D.Target(15),18);
    Exit;
  B1118:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 1 and (v2);
    if v3=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1124); goto B1124 end;
  B1124:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+129;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1136;
    D.Invoke(D.Target(15),18);
    Exit;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 256 and (v2);
    if v3=0 then begin D.Step(1156); goto B1156 end else begin D.Step(1144); goto B1144 end;
  B1144:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+131;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1156;
    D.Invoke(D.Target(15),18);
    Exit;
  B1156:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+133;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1168;
    D.Invoke(D.Target(15),18);
    Exit;
  B1168:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+134;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1180;
    D.Invoke(D.Target(15),18);
    Exit;
  B1180:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1181, B1191, B1198, B1206, B1231, B1245, B1250, B1254, B1259, B1260, B1265, B1270, B1284, B1292, B1297, B1302, B1308, B1314, B1319;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1181: goto B1181;
      1191: goto B1191;
      1198: goto B1198;
      1206: goto B1206;
      1231: goto B1231;
      1245: goto B1245;
      1250: goto B1250;
      1254: goto B1254;
      1259: goto B1259;
      1260: goto B1260;
      1265: goto B1265;
      1270: goto B1270;
      1284: goto B1284;
      1292: goto B1292;
      1297: goto B1297;
      1302: goto B1302;
      1308: goto B1308;
      1314: goto B1314;
      1319: goto B1319;
    else D.Trap('invalid continuation') end;
  B1181:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(17)];
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 1191;
    D.Invoke(D.Target(15),25);
    Exit;
  B1191:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 1198;
    D.Invoke(D.Target(15),13);
    Exit;
  B1198:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1206;
    D.Invoke(D.Target(9),3);
    Exit;
  B1206:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+135;
    D.ResultWord(v4);
    D.ResultWord(7);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1231;
    D.Invoke(D.Target(9),4);
    Exit;
  B1231:
    D.Release(3);
    v1 := D.Global(2);
    v2 := D.Words[D.Global(3)];
    v3 := D.Pool()+137;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1245;
    D.Invoke(D.Target(5),1);
    Exit;
  B1245:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(1260); goto B1260 end else begin D.Step(1250); goto B1250 end;
  B1250:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1254;
    D.Invoke(D.Target(5),22);
    Exit;
  B1254:
    v1 := D.Argument();
    v2 := v1 and (28);
    if v2=0 then begin D.Step(1260); goto B1260 end else begin D.Step(1259); goto B1259 end;
  B1259:
    D.ReturnFrame();
    Exit;
  B1260:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(1270); goto B1270 end else begin D.Step(1265); goto B1265 end;
  B1265:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1270;
    D.Invoke(D.Target(5),3);
    Exit;
  B1270:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Global(2);
    v3 := D.Words[D.Global(3)];
    v4 := D.Pool()+138;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1284;
    D.Invoke(D.Target(5),46);
    Exit;
  B1284:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1319); goto B1319 end else begin D.Step(1292); goto B1292 end;
  B1292:
    v1 := D.Pool()+139;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1297;
    D.Enter(3,D.Frame^);
    Exit;
  B1297:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 1302;
    D.Invoke(D.Target(11),1);
    Exit;
  B1302:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(1319); goto B1319 end else begin D.Step(1308); goto B1308 end;
  B1308:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1314;
    D.Invoke(D.Target(15),25);
    Exit;
  B1314:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 1319;
    D.Invoke(D.Target(15),4);
    Exit;
  B1319:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1320, B1339, B1347, B1355, B1360, B1361, B1365, B1367, B1385, B1388, B1394, B1398, B1400, B1405;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1320: goto B1320;
      1339: goto B1339;
      1347: goto B1347;
      1355: goto B1355;
      1360: goto B1360;
      1361: goto B1361;
      1365: goto B1365;
      1367: goto B1367;
      1385: goto B1385;
      1388: goto B1388;
      1394: goto B1394;
      1398: goto B1398;
      1400: goto B1400;
      1405: goto B1405;
    else D.Trap('invalid continuation') end;
  B1320:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(4)];
    D.Store(v2);
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Global(5)];
    v5 := D.Pool()+141;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(63);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 1339;
    D.Invoke(D.Target(5),46);
    Exit;
  B1339:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1347); goto B1347 end;
  B1347:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := Ord(v1 <> 143);
    if v2=0 then begin D.Step(1361); goto B1361 end else begin D.Step(1355); goto B1355 end;
  B1355:
    v1 := D.Pool()+142;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1360;
    D.Enter(3,D.Frame^);
    Exit;
  B1360:
    D.ReturnFrame();
    Exit;
  B1361:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1405); goto B1405 end else begin D.Step(1365); goto B1365 end;
  B1365:
    D.ResultWord(0);
    PC := 1367;
    D.Enter(5,D.Frame^);
    Exit;
  B1367:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+144;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 1385;
    D.Invoke(D.Target(15),18);
    Exit;
  B1385:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1388:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1394;
    D.Invoke(D.Target(5),22);
    Exit;
  B1394:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    if v4=0 then begin D.Step(1405); goto B1405 end else begin D.Step(1398); goto B1398 end;
  B1398:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1400;
    D.Enter(7,D.Frame^);
    Exit;
  B1400:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1405;
    D.Invoke(D.Target(5),3);
    Exit;
  B1405:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1406, B1415, B1424, B1426, B1431, B1435, B1437, B1441;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1406: goto B1406;
      1415: goto B1415;
      1424: goto B1424;
      1426: goto B1426;
      1431: goto B1431;
      1435: goto B1435;
      1437: goto B1437;
      1441: goto B1441;
    else D.Trap('invalid continuation') end;
  B1406:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1415;
    D.Invoke(D.Target(5),64);
    Exit;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(v3);
    PC := 1424;
    D.Invoke(D.Target(5),65);
    Exit;
  B1424:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1437); goto B1437 end else begin D.Step(1426); goto B1426 end;
  B1426:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(1415); goto B1415 end else begin D.Step(1431); goto B1431 end;
  B1431:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 1435;
    D.Enter(10,v2);
    Exit;
  B1435:
    begin D.Step(1415); goto B1415 end;
  B1437:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1441;
    D.Invoke(D.Target(5),67);
    Exit;
  B1441:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1442, B1454, B1459, B1464, B1471, B1489, B1495, B1506, B1507, B1508, B1513, B1520, B1523, B1529, B1536, B1540, B1545, B1552, B1555, B1560, B1567, B1570, B1573, B1578, B1584, B1589, B1597, B1601;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1442: goto B1442;
      1454: goto B1454;
      1459: goto B1459;
      1464: goto B1464;
      1471: goto B1471;
      1489: goto B1489;
      1495: goto B1495;
      1506: goto B1506;
      1507: goto B1507;
      1508: goto B1508;
      1513: goto B1513;
      1520: goto B1520;
      1523: goto B1523;
      1529: goto B1529;
      1536: goto B1536;
      1540: goto B1540;
      1545: goto B1545;
      1552: goto B1552;
      1555: goto B1555;
      1560: goto B1560;
      1567: goto B1567;
      1570: goto B1570;
      1573: goto B1573;
      1578: goto B1578;
      1584: goto B1584;
      1589: goto B1589;
      1597: goto B1597;
      1601: goto B1601;
    else D.Trap('invalid continuation') end;
  B1442:
    D.Reserve(1);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1454;
    D.Invoke(D.Target(15),25);
    Exit;
  B1454:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 1459;
    D.Invoke(D.Target(15),3);
    Exit;
  B1459:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 1464;
    D.Invoke(D.Target(15),9);
    Exit;
  B1464:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 1471;
    D.Invoke(D.Target(15),13);
    Exit;
  B1471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,16);
    v3 := D.Global(4);
    v4 := D.Pool()+146;
    v5 := D.Pool()+148;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 1489;
    D.Invoke(D.Target(5),1);
    Exit;
  B1489:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1507); goto B1507 end else begin D.Step(1495); goto B1495 end;
  B1495:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+149;
    D.ForwardWords(v1,v2,2);
    v3 := D.Pool()+151;
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 1506;
    D.Enter(3,D.Frame^);
    Exit;
  B1506:
    D.ReturnFrame();
    Exit;
  B1507:
    PC := 1508;
    D.Enter(4,D.Frame^);
    Exit;
  B1508:
    v1 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1513;
    D.Enter(11,D.Frame^);
    Exit;
  B1513:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1523); goto B1523 end else begin D.Step(1520); goto B1520 end;
  B1520:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1523;
    D.Enter(11,D.Frame^);
    Exit;
  B1523:
    v1 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 1529;
    D.Enter(11,D.Frame^);
    Exit;
  B1529:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1540); goto B1540 end else begin D.Step(1536); goto B1536 end;
  B1536:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 1540;
    D.Enter(11,D.Frame^);
    Exit;
  B1540:
    v1 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1545;
    D.Enter(11,D.Frame^);
    Exit;
  B1545:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1555); goto B1555 end else begin D.Step(1552); goto B1552 end;
  B1552:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1555;
    D.Enter(11,D.Frame^);
    Exit;
  B1555:
    v1 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1560;
    D.Enter(11,D.Frame^);
    Exit;
  B1560:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1570); goto B1570 end else begin D.Step(1567); goto B1567 end;
  B1567:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1570;
    D.Enter(11,D.Frame^);
    Exit;
  B1570:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(1601); goto B1601 end else begin D.Step(1573); goto B1573 end;
  B1573:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 1578;
    D.Invoke(D.Target(11),1);
    Exit;
  B1578:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(1589); goto B1589 end else begin D.Step(1584); goto B1584 end;
  B1584:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 1589;
    D.Invoke(D.Target(15),4);
    Exit;
  B1589:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+153;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1601); goto B1601 end else begin D.Step(1597); goto B1597 end;
  B1597:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 1601;
    D.Enter(8,D.Frame^);
    Exit;
  B1601:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1602, B1607, B1616, B1622, B1627;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1602: goto B1602;
      1607: goto B1607;
      1616: goto B1616;
      1622: goto B1622;
      1627: goto B1627;
    else D.Trap('invalid continuation') end;
  B1602:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1607;
    D.Invoke(D.Target(4),5);
    Exit;
  B1607:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 1616;
    D.Invoke(D.Target(5),69);
    Exit;
  B1616:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1627); goto B1627 end else begin D.Step(1622); goto B1622 end;
  B1622:
    v1 := D.Pool()+154;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1627;
    D.Enter(3,D.Frame^);
    Exit;
  B1627:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1628, B1633, B1638, B1647;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1628: goto B1628;
      1633: goto B1633;
      1638: goto B1638;
      1647: goto B1647;
    else D.Trap('invalid continuation') end;
  B1628:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1633); goto B1633 end;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(1647); goto B1647 end else begin D.Step(1638); goto B1638 end;
  B1638:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(1633); goto B1633 end;
  B1647:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1649, B1653, B1657, B1662, B1664, B1673, B1679, B1684, B1689;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1649: goto B1649;
      1653: goto B1653;
      1657: goto B1657;
      1662: goto B1662;
      1664: goto B1664;
      1673: goto B1673;
      1679: goto B1679;
      1684: goto B1684;
      1689: goto B1689;
    else D.Trap('invalid continuation') end;
  B1649:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1653;
    D.Invoke(D.Target(5),22);
    Exit;
  B1653:
    v1 := D.Argument();
    v2 := v1 and (4);
    if v2=0 then begin D.Step(1664); goto B1664 end else begin D.Step(1657); goto B1657 end;
  B1657:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 1662;
    D.Enter(13,D.Frame^);
    Exit;
  B1662:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    begin D.Step(1664); goto B1664 end;
  B1664:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 1673;
    D.Invoke(D.Target(5),69);
    Exit;
  B1673:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1689); goto B1689 end else begin D.Step(1679); goto B1679 end;
  B1679:
    v1 := D.Pool()+157;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1684;
    D.Enter(3,D.Frame^);
    Exit;
  B1684:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 1689;
    D.Invoke(D.Target(11),1);
    Exit;
  B1689:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1690, B1702, B1707, B1716, B1733, B1735, B1746, B1751, B1756;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1690: goto B1690;
      1702: goto B1702;
      1707: goto B1707;
      1716: goto B1716;
      1733: goto B1733;
      1735: goto B1735;
      1746: goto B1746;
      1751: goto B1751;
      1756: goto B1756;
    else D.Trap('invalid continuation') end;
  B1690:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+160;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1702;
    D.Invoke(D.Target(15),18);
    Exit;
  B1702:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 1707;
    D.Invoke(D.Target(11),1);
    Exit;
  B1707:
    v1 := D.Words[D.Global(13)];
    v2 := v1 and (127);
    v3 := Ord(v2 >= 32);
    if v3=0 then begin D.Step(1735); goto B1735 end else begin D.Step(1716); goto B1716 end;
  B1716:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+164;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 1733;
    D.Invoke(D.Target(15),18);
    Exit;
  B1733:
    D.Release(1);
    begin D.Step(1735); goto B1735 end;
  B1735:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+165;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1746;
    D.Invoke(D.Target(15),18);
    Exit;
  B1746:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(1756); goto B1756 end else begin D.Step(1751); goto B1751 end;
  B1751:
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1756:
    v1 := D.Words[D.Global(13)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 89);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1764, B1770, B1775, B1777, B1778, B1783, B1792, B1798, B1799, B1812, B1817, B1821;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1764: goto B1764;
      1770: goto B1770;
      1775: goto B1775;
      1777: goto B1777;
      1778: goto B1778;
      1783: goto B1783;
      1792: goto B1792;
      1798: goto B1798;
      1799: goto B1799;
      1812: goto B1812;
      1817: goto B1817;
      1821: goto B1821;
    else D.Trap('invalid continuation') end;
  B1764:
    v1 := D.Words[D.Global(44)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1775); goto B1775 end end else begin D.Step(1770); goto B1770 end;
  B1770:
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(1775); goto B1775 end;
  B1775:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1778); goto B1778 end else begin D.Step(1777); goto B1777 end;
  B1777:
    D.ReturnFrame();
    Exit;
  B1778:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1783;
    D.Invoke(D.Target(4),5);
    Exit;
  B1783:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 1792;
    D.Invoke(D.Target(5),69);
    Exit;
  B1792:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1799); goto B1799 end else begin D.Step(1798); goto B1798 end;
  B1798:
    D.ReturnFrame();
    Exit;
  B1799:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(44)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v3)+0)] := 9;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Global(6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(13);
    PC := 1812;
    D.Invoke(D.Target(5),69);
    Exit;
  B1812:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(1821); goto B1821 end else begin D.Step(1817); goto B1817 end;
  B1817:
    v1 := -(1);
    D.Words[D.Global(44)] := v1;
    begin D.Step(1821); goto B1821 end;
  B1821:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1822, B1837, B1838, B1842, B1850, B1856, B1861, B1863, B1869, B1875, B1880, B1881, B1891, B1897, B1902, B1903, B1974, B1984, B1990, B1996, B2001, B2007, B2017, B2023, B2028, B2034, B2036;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      1822: goto B1822;
      1837: goto B1837;
      1838: goto B1838;
      1842: goto B1842;
      1850: goto B1850;
      1856: goto B1856;
      1861: goto B1861;
      1863: goto B1863;
      1869: goto B1869;
      1875: goto B1875;
      1880: goto B1880;
      1881: goto B1881;
      1891: goto B1891;
      1897: goto B1897;
      1902: goto B1902;
      1903: goto B1903;
      1974: goto B1974;
      1984: goto B1984;
      1990: goto B1990;
      1996: goto B1996;
      2001: goto B2001;
      2007: goto B2007;
      2017: goto B2017;
      2023: goto B2023;
      2028: goto B2028;
      2034: goto B2034;
      2036: goto B2036;
    else D.Trap('invalid continuation') end;
  B1822:
    D.Reserve(5);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v3;
    PC := 1837;
    D.Enter(16,D.Frame^);
    Exit;
  B1837:
    PC := 1838;
    D.Enter(12,D.Frame^);
    Exit;
  B1838:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    if v2=0 then begin D.Step(1850); goto B1850 end else begin D.Step(1842); goto B1842 end;
  B1842:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Global(44)] := v2;
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v3)+11)] := 0;
    PC := 1850;
    D.Enter(14,D.Frame^);
    Exit;
  B1850:
    v1 := D.Words[D.Global(44)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1861); goto B1861 end else begin D.Step(1856); goto B1856 end;
  B1856:
    v1 := D.Words[D.Global(44)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1863); goto B1863 end;
  B1861:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1863); goto B1863 end;
  B1863:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1869;
    D.Invoke(D.Target(5),16);
    Exit;
  B1869:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1881); goto B1881 end else begin D.Step(1875); goto B1875 end;
  B1875:
    v1 := D.Pool()+166;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1880;
    D.Enter(3,D.Frame^);
    Exit;
  B1880:
    D.ReturnFrame();
    Exit;
  B1881:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1023);
    D.ResultWord(v4);
    PC := 1891;
    D.Invoke(D.Target(5),34);
    Exit;
  B1891:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1903); goto B1903 end else begin D.Step(1897); goto B1897 end;
  B1897:
    v1 := D.Pool()+168;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 1902;
    D.Enter(3,D.Frame^);
    Exit;
  B1902:
    D.ReturnFrame();
    Exit;
  B1903:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(88);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v2,1)] := Byte(68);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v3,2)] := Byte(48);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v4,3)] := Byte(0);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(6)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := v7 and (255);
    D.Bytes[D.ByteIndex(v5,4)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Global(6)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := SarLongInt(v11,8 and 31);
    D.Bytes[D.ByteIndex(v9,5)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Global(6)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    D.Bytes[D.ByteIndex(v13,6)] := Byte(v15);
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Global(6)];
    v18 := D.Words[D.Check(Int64(v17)+10)];
    D.Bytes[D.ByteIndex(v16,7)] := Byte(v18);
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Global(6)];
    v21 := D.Words[D.Check(Int64(v20)+8)];
    D.Bytes[D.ByteIndex(v19,8)] := Byte(v21);
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Global(6)];
    v24 := D.Words[D.Check(Int64(v23)+5)];
    D.Bytes[D.ByteIndex(v22,9)] := Byte(v24);
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v25,10)] := Byte(v26);
    v27 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v27,11)] := Byte(0);
    v28 := D.Words[D.Check(D.Frame^+8)];
    v29 := LongInt(Int64(v28) + (3));
    D.Words[D.Check(D.Frame^+6)] := v29;
    D.ResultWord(v29);
    D.SaveValues();
    PC := 1974;
    D.Invoke(D.Target(6),1);
    Exit;
  B1974:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 1984;
    D.Invoke(D.Target(4),1);
    Exit;
  B1984:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1990;
    D.Invoke(D.Target(5),16);
    Exit;
  B1990:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2007); goto B2007 end else begin D.Step(1996); goto B1996 end;
  B1996:
    v1 := D.Pool()+172;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2001;
    D.Enter(3,D.Frame^);
    Exit;
  B2001:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2007:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1023);
    D.ResultWord(v4);
    PC := 2017;
    D.Invoke(D.Target(5),35);
    Exit;
  B2017:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2034); goto B2034 end else begin D.Step(2023); goto B2023 end;
  B2023:
    v1 := D.Pool()+174;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 2028;
    D.Enter(3,D.Frame^);
    Exit;
  B2028:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2034:
    PC := 2036;
    D.Enter(16,D.Frame^);
    Exit;
  B2036:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2037, B2051, B2057, B2061, B2063, B2095, B2099, B2157, B2159, B2164, B2167, B2172, B2178, B2183, B2202, B2204, B2215;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      2037: goto B2037;
      2051: goto B2051;
      2057: goto B2057;
      2061: goto B2061;
      2063: goto B2063;
      2095: goto B2095;
      2099: goto B2099;
      2157: goto B2157;
      2159: goto B2159;
      2164: goto B2164;
      2167: goto B2167;
      2172: goto B2172;
      2178: goto B2178;
      2183: goto B2183;
      2202: goto B2202;
      2204: goto B2204;
      2215: goto B2215;
    else D.Trap('invalid continuation') end;
  B2037:
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(6)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := Ord(v7 <= 0);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(2061); goto B2061 end end else begin D.Step(2051); goto B2051 end;
  B2051:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <= 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2061); goto B2061 end end else begin D.Step(2057); goto B2057 end;
  B2057:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(2061); goto B2061 end;
  B2061:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2099); goto B2099 end else begin D.Step(2063); goto B2063 end;
  B2063:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.ExternalWord(D.Target(5),9);
    v5 := D.Pool()+178;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(36);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(1);
    PC := 2095;
    D.Invoke(D.Target(16),6);
    Exit;
  B2095:
    D.Release(4);
    begin D.Step(2159); goto B2159 end;
  B2099:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v1,v3,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v4,v6,kdMod);
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+11)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v8,v10,kdMod);
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Global(6)];
    v14 := D.Words[D.Check(Int64(v13)+8)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v12,v14,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v15;
    v16 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v16;
    v17 := D.Reserve(2);
    v18 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v17)+1)] := v18;
    D.Words[D.Check(Int64(v17)+0)] := 79;
    v19 := D.ExternalWord(D.Target(5),9);
    v20 := D.Pool()+188;
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(40);
    D.SaveValues();
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v21)+0)] := v22;
    v23 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v21)+1)] := v23;
    v24 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v21)+2)] := v24;
    v25 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v21)+3)] := v25;
    D.RestoreValues(v21);
    D.ResultWord(3);
    PC := 2157;
    D.Invoke(D.Target(16),6);
    Exit;
  B2157:
    D.Release(6);
    begin D.Step(2159); goto B2159 end;
  B2159:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    PC := 2164;
    D.Invoke(D.Target(15),11);
    Exit;
  B2164:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2172); goto B2172 end else begin D.Step(2167); goto B2167 end;
  B2167:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    PC := 2172;
    D.Invoke(D.Target(15),9);
    Exit;
  B2172:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2204); goto B2204 end else begin D.Step(2178); goto B2178 end;
  B2178:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    PC := 2183;
    D.Invoke(D.Target(15),3);
    Exit;
  B2183:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v3 := D.Pool()+199;
    v4 := -(1);
    D.ResultWord(10);
    D.ResultWord(v3);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2202;
    D.Invoke(D.Target(15),36);
    Exit;
  B2202:
    D.Release(2);
    begin D.Step(2204); goto B2204 end;
  B2204:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(12)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2215;
    D.Invoke(D.Target(15),18);
    Exit;
  B2215:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2216, B2227, B2233, B2238, B2245, B2250, B2279, B2293, B2318, B2323, B2332, B2337, B2339, B2343, B2356, B2362, B2377, B2393, B2400, B2410, B2415, B2417, B2424, B2428, B2434, B2440, B2446, B2451, B2474, B2489, B2495, B2500, B2507, B2513, B2515, B2518, B2525, B2529, B2534, B2540, B2553, B2558, B2576, B2580, B2585, B2604, B2606, B2608, B2611, B2616, B2621, B2626;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2216: goto B2216;
      2227: goto B2227;
      2233: goto B2233;
      2238: goto B2238;
      2245: goto B2245;
      2250: goto B2250;
      2279: goto B2279;
      2293: goto B2293;
      2318: goto B2318;
      2323: goto B2323;
      2332: goto B2332;
      2337: goto B2337;
      2339: goto B2339;
      2343: goto B2343;
      2356: goto B2356;
      2362: goto B2362;
      2377: goto B2377;
      2393: goto B2393;
      2400: goto B2400;
      2410: goto B2410;
      2415: goto B2415;
      2417: goto B2417;
      2424: goto B2424;
      2428: goto B2428;
      2434: goto B2434;
      2440: goto B2440;
      2446: goto B2446;
      2451: goto B2451;
      2474: goto B2474;
      2489: goto B2489;
      2495: goto B2495;
      2500: goto B2500;
      2507: goto B2507;
      2513: goto B2513;
      2515: goto B2515;
      2518: goto B2518;
      2525: goto B2525;
      2529: goto B2529;
      2534: goto B2534;
      2540: goto B2540;
      2553: goto B2553;
      2558: goto B2558;
      2576: goto B2576;
      2580: goto B2580;
      2585: goto B2585;
      2604: goto B2604;
      2606: goto B2606;
      2608: goto B2608;
      2611: goto B2611;
      2616: goto B2616;
      2621: goto B2621;
      2626: goto B2626;
    else D.Trap('invalid continuation') end;
  B2216:
    D.Reserve(13);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v2;
    PC := 2227;
    D.Enter(12,D.Frame^);
    Exit;
  B2227:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2233;
    D.Invoke(D.Target(15),25);
    Exit;
  B2233:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 2238;
    D.Invoke(D.Target(15),3);
    Exit;
  B2238:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2245;
    D.Invoke(D.Target(15),13);
    Exit;
  B2245:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 2250;
    D.Invoke(D.Target(15),9);
    Exit;
  B2250:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v4 := D.Pool()+202;
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(16);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 2279;
    D.Invoke(D.Target(15),36);
    Exit;
  B2279:
    D.Release(3);
    v1 := D.Words[D.Global(18)];
    v2 := D.Pool()+207;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2293;
    D.Invoke(D.Target(15),18);
    Exit;
  B2293:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(RolDWord(Cardinal(v6),v8 and 31));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Global(6)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := LongInt(RolDWord(Cardinal(v10),v12 and 31));
    v14 := Ord(v13 > 2097152);
    if v14=0 then begin D.Step(2323); goto B2323 end else begin D.Step(2318); goto B2318 end;
  B2318:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) * (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(2323); goto B2323 end;
  B2323:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 65536);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2337); goto B2337 end end else begin D.Step(2332); goto B2332 end;
  B2332:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 4096);
    D.ResultWord(v2);
    begin D.Step(2337); goto B2337 end;
  B2337:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2343); goto B2343 end else begin D.Step(2339); goto B2339 end;
  B2339:
    D.Words[D.Check(D.Frame^+9)] := 16384;
    begin D.Step(2343); goto B2343 end;
  B2343:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 2356;
    D.Invoke(D.Target(1),3);
    Exit;
  B2356:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 2362;
    D.Invoke(D.Target(5),18);
    Exit;
  B2362:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+12)] := -999999;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(2393); goto B2393 end else begin D.Step(2377); goto B2377 end;
  B2377:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Global(44)] := v2;
    v3 := D.Check(D.Frame^+10);
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := D.Words[D.Global(6)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v5) * (v7));
    Inc(D.Words[D.Check(v3)],v8);
    v9 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v9)+11)] := 0;
    PC := 2393;
    D.Enter(14,D.Frame^);
    Exit;
  B2393:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := KronosDivide(v1,100,kdDiv);
    D.Words[D.Check(D.Frame^+15)] := v2;
    begin D.Step(2400); goto B2400 end;
  B2400:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := Ord(v4 < v6);
    if v7=0 then begin D.Step(2415); goto B2415 end else begin D.Step(2410); goto B2410 end;
  B2410:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2417); goto B2417 end;
  B2415:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(2417); goto B2417 end;
  B2417:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2428); goto B2428 end else begin D.Step(2424); goto B2424 end;
  B2424:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(2428); goto B2428 end;
  B2428:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2540); goto B2540 end else begin D.Step(2434); goto B2434 end;
  B2434:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2440;
    D.Invoke(D.Target(5),16);
    Exit;
  B2440:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2451); goto B2451 end else begin D.Step(2446); goto B2446 end;
  B2446:
    v1 := D.Pool()+208;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2451;
    D.Enter(3,D.Frame^);
    Exit;
  B2451:
    v1 := D.Words[D.Global(18)];
    v2 := D.Pool()+210;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+15)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v5,v6,kdDiv);
    D.Words[D.Check(Int64(v4)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v8;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 2474;
    D.Invoke(D.Target(15),18);
    Exit;
  B2474:
    D.Release(2);
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2489;
    D.Invoke(D.Target(5),34);
    Exit;
  B2489:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2518); goto B2518 end else begin D.Step(2495); goto B2495 end;
  B2495:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2507); goto B2507 end else begin D.Step(2500); goto B2500 end;
  B2500:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v2 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(2507); goto B2507 end;
  B2507:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(2518); goto B2518 end else begin D.Step(2513); goto B2513 end;
  B2513:
    PC := 2515;
    D.Enter(19,D.Frame^);
    Exit;
  B2515:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2518); goto B2518 end;
  B2518:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    PC := 2525;
    D.Invoke(D.Target(11),5);
    Exit;
  B2525:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2400); goto B2400 end else begin D.Step(2529); goto B2529 end;
  B2529:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 2534;
    D.Invoke(D.Target(11),1);
    Exit;
  B2534:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(2400); goto B2400 end else begin D.Step(2540); goto B2540 end;
  B2540:
    v1 := D.Words[D.Global(18)];
    v2 := D.Pool()+214;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2553;
    D.Invoke(D.Target(15),18);
    Exit;
  B2553:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2580); goto B2580 end else begin D.Step(2558); goto B2558 end;
  B2558:
    v1 := D.Words[D.Global(18)];
    v2 := D.Pool()+220;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 2576;
    D.Invoke(D.Target(15),18);
    Exit;
  B2576:
    D.Release(1);
    begin D.Step(2606); goto B2606 end;
  B2580:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2606); goto B2606 end else begin D.Step(2585); goto B2585 end;
  B2585:
    v1 := D.Words[D.Global(18)];
    v2 := D.Pool()+224;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(28);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 2604;
    D.Invoke(D.Target(15),18);
    Exit;
  B2604:
    D.Release(1);
    begin D.Step(2606); goto B2606 end;
  B2606:
    PC := 2608;
    D.Enter(16,D.Frame^);
    Exit;
  B2608:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(2626); goto B2626 end else begin D.Step(2611); goto B2611 end;
  B2611:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 2616;
    D.Invoke(D.Target(11),1);
    Exit;
  B2616:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 2621;
    D.Invoke(D.Target(15),4);
    Exit;
  B2621:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    PC := 2626;
    D.Invoke(D.Target(15),4);
    Exit;
  B2626:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2627, B2640, B2646, B2665, B2667, B2679, B2686, B2688, B2690, B2692, B2694;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2627: goto B2627;
      2640: goto B2640;
      2646: goto B2646;
      2665: goto B2665;
      2667: goto B2667;
      2679: goto B2679;
      2686: goto B2686;
      2688: goto B2688;
      2690: goto B2690;
      2692: goto B2692;
      2694: goto B2694;
    else D.Trap('invalid continuation') end;
  B2627:
    v1 := D.Words[D.Global(19)];
    v2 := D.Pool()+241;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2640;
    D.Invoke(D.Target(15),18);
    Exit;
  B2640:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2667); goto B2667 end else begin D.Step(2646); goto B2646 end;
  B2646:
    v1 := D.Words[D.Global(19)];
    v2 := D.Pool()+247;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 2665;
    D.Invoke(D.Target(15),18);
    Exit;
  B2665:
    D.Release(1);
    begin D.Step(2667); goto B2667 end;
  B2667:
    v1 := D.Words[D.Global(19)];
    v2 := D.Pool()+251;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2679;
    D.Invoke(D.Target(15),18);
    Exit;
  B2679:
    D.ResultWord(45);
    D.ResultWord(102);
    PC := 2686;
    D.Invoke(D.Target(8),3);
    Exit;
  B2686:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2690); goto B2690 end else begin D.Step(2688); goto B2688 end;
  B2688:
    PC := 2690;
    D.Enter(17,D.Frame^);
    Exit;
  B2690:
    PC := 2692;
    D.Enter(16,D.Frame^);
    Exit;
  B2692:
    PC := 2694;
    D.Enter(18,D.Frame^);
    Exit;
  B2694:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2695, B2725, B2733, B2740, B2757, B2789, B2791, B2804, B2809, B2810, B2839, B2845;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      2695: goto B2695;
      2725: goto B2725;
      2733: goto B2733;
      2740: goto B2740;
      2757: goto B2757;
      2789: goto B2789;
      2791: goto B2791;
      2804: goto B2804;
      2809: goto B2809;
      2810: goto B2810;
      2839: goto B2839;
      2845: goto B2845;
    else D.Trap('invalid continuation') end;
  B2695:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v5)+6)] := 0;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(Int64(v7)+5)] := 0;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.Words[D.Check(Int64(v9)+4)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.Words[D.Check(Int64(v11)+0)] := 11;
    v12 := D.Words[D.Global(2)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(13);
    PC := 2725;
    D.Invoke(D.Target(5),69);
    Exit;
  B2725:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 129);
    if v4=0 then begin D.Step(2791); goto B2791 end else begin D.Step(2733); goto B2733 end;
  B2733:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(2791); goto B2791 end else begin D.Step(2740); goto B2740 end;
  B2740:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (7));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 2757;
    D.Invoke(D.Target(1),3);
    Exit;
  B2757:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v5)+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v10)+5)] := 0;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    D.Words[D.Check(Int64(v12)+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+4)];
    D.Words[D.Check(Int64(v16)+0)] := 11;
    v17 := D.Words[D.Global(2)];
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(Int64(v18)+4)];
    D.ResultWord(v17);
    D.ResultWord(v19);
    D.ResultWord(13);
    PC := 2789;
    D.Invoke(D.Target(5),69);
    Exit;
  B2789:
    begin D.Step(2804); goto B2804 end;
  B2791:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (7));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    begin D.Step(2804); goto B2804 end;
  B2804:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(2810); goto B2810 end else begin D.Step(2809); goto B2809 end;
  B2809:
    D.ReturnFrame();
    Exit;
  B2810:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.ExternalWord(D.Target(5),9);
    v5 := D.Pool()+252;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(25);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 2839;
    D.Invoke(D.Target(16),6);
    Exit;
  B2839:
    D.Release(3);
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2845;
    D.Enter(1,D.Frame^);
    Exit;
  B2845:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+12)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2849, B2854, B2867, B2870, B2873, B2874, B2905, B2911, B2955, B2961, B2965, B2968;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2849: goto B2849;
      2854: goto B2854;
      2867: goto B2867;
      2870: goto B2870;
      2873: goto B2873;
      2874: goto B2874;
      2905: goto B2905;
      2911: goto B2911;
      2955: goto B2955;
      2961: goto B2961;
      2965: goto B2965;
      2968: goto B2968;
    else D.Trap('invalid continuation') end;
  B2849:
    D.Reserve(1);
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(2874); goto B2874 end else begin D.Step(2854); goto B2854 end;
  B2854:
    v1 := D.Words[D.Global(21)];
    v2 := D.Pool()+259;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(54);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2867;
    D.Invoke(D.Target(15),18);
    Exit;
  B2867:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    PC := 2870;
    D.Enter(15,D.Frame^);
    Exit;
  B2870:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2874); goto B2874 end else begin D.Step(2873); goto B2873 end;
  B2873:
    D.ReturnFrame();
    Exit;
  B2874:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+3)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v4)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.Words[D.Check(Int64(v9)+5)] := 0;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    D.Words[D.Check(Int64(v11)+4)] := v13;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+4)];
    D.Words[D.Check(Int64(v15)+0)] := 11;
    v16 := D.Words[D.Global(2)];
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    D.ResultWord(v16);
    D.ResultWord(v18);
    D.ResultWord(13);
    PC := 2905;
    D.Invoke(D.Target(5),69);
    Exit;
  B2905:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2965); goto B2965 end else begin D.Step(2911); goto B2911 end;
  B2911:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 79;
    v6 := D.ExternalWord(D.Target(5),9);
    v7 := D.Pool()+232;
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(34);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v8)+1)] := 0;
    D.Words[D.Check(Int64(v8)+2)] := 0;
    v10 := D.Pool()+273;
    D.Words[D.Check(Int64(v8)+3)] := v10;
    D.RestoreValues(v8);
    D.ResultWord(3);
    PC := 2955;
    D.Invoke(D.Target(16),6);
    Exit;
  B2955:
    D.Release(6);
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2961;
    D.Enter(1,D.Frame^);
    Exit;
  B2961:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+12)] := 0;
    D.ReturnFrame();
    Exit;
  B2965:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2968;
    D.Enter(21,v1);
    Exit;
  B2968:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2969, B2984, B2990, B2995, B2999, B3017, B3023, B3071, B3077;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2969: goto B2969;
      2984: goto B2984;
      2990: goto B2990;
      2995: goto B2995;
      2999: goto B2999;
      3017: goto B3017;
      3023: goto B3023;
      3071: goto B3071;
      3077: goto B3077;
    else D.Trap('invalid continuation') end;
  B2969:
    D.Reserve(1);
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) * (v8));
    D.ResultWord(v1);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 2984;
    D.Invoke(D.Target(5),16);
    Exit;
  B2984:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2999); goto B2999 end else begin D.Step(2990); goto B2990 end;
  B2990:
    v1 := D.Pool()+275;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2995;
    D.Enter(3,D.Frame^);
    Exit;
  B2995:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+12)] := 0;
    D.ReturnFrame();
    Exit;
  B2999:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 3017;
    D.Invoke(D.Target(5),34);
    Exit;
  B3017:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3077); goto B3077 end else begin D.Step(3023); goto B3023 end;
  B3023:
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.ExternalWord(D.Target(5),9);
    v5 := D.Pool()+232;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(34);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Global(6)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v9,v11,kdDiv);
    D.Words[D.Check(Int64(v6)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := D.Words[D.Global(6)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    if v16=0 then D.Trap('division by zero');
    v17 := KronosDivide(v14,v16,kdMod);
    D.Words[D.Check(Int64(v6)+2)] := v17;
    v18 := D.Pool()+277;
    D.Words[D.Check(Int64(v6)+3)] := v18;
    D.RestoreValues(v6);
    D.ResultWord(3);
    PC := 3071;
    D.Invoke(D.Target(16),6);
    Exit;
  B3071:
    D.Release(6);
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 3077;
    D.Enter(1,D.Frame^);
    Exit;
  B3077:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3078, B3093, B3099, B3104, B3108, B3126, B3132, B3180, B3186;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      3078: goto B3078;
      3093: goto B3093;
      3099: goto B3099;
      3104: goto B3104;
      3108: goto B3108;
      3126: goto B3126;
      3132: goto B3132;
      3180: goto B3180;
      3186: goto B3186;
    else D.Trap('invalid continuation') end;
  B3078:
    D.Reserve(1);
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) * (v8));
    D.ResultWord(v1);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 3093;
    D.Invoke(D.Target(5),16);
    Exit;
  B3093:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3108); goto B3108 end else begin D.Step(3099); goto B3099 end;
  B3099:
    v1 := D.Pool()+279;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 3104;
    D.Enter(3,D.Frame^);
    Exit;
  B3104:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+12)] := 0;
    D.ReturnFrame();
    Exit;
  B3108:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 3126;
    D.Invoke(D.Target(5),35);
    Exit;
  B3126:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3186); goto B3186 end else begin D.Step(3132); goto B3132 end;
  B3132:
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.ExternalWord(D.Target(5),9);
    v5 := D.Pool()+232;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(34);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Global(6)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v9,v11,kdDiv);
    D.Words[D.Check(Int64(v6)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := D.Words[D.Global(6)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    if v16=0 then D.Trap('division by zero');
    v17 := KronosDivide(v14,v16,kdMod);
    D.Words[D.Check(Int64(v6)+2)] := v17;
    v18 := D.Pool()+281;
    D.Words[D.Check(Int64(v6)+3)] := v18;
    D.RestoreValues(v6);
    D.ResultWord(3);
    PC := 3180;
    D.Invoke(D.Target(16),6);
    Exit;
  B3180:
    D.Release(6);
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 3186;
    D.Enter(1,D.Frame^);
    Exit;
  B3186:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B3187, B3203, B3211, B3218, B3219, B3221, B3224, B3229, B3235, B3236, B3242, B3247, B3252, B3259, B3263, B3275, B3278, B3290, B3308, B3314, B3317, B3320, B3325, B3326, B3353, B3357, B3361, B3366, B3371, B3372, B3378, B3386, B3393, B3395, B3396, B3399, B3415, B3421, B3425, B3434, B3441, B3462, B3464, B3467, B3469, B3473, B3478, B3483, B3484, B3509, B3515, B3564, B3570, B3573, B3575, B3580, B3582, B3585, B3590, B3596, B3601;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      3187: goto B3187;
      3203: goto B3203;
      3211: goto B3211;
      3218: goto B3218;
      3219: goto B3219;
      3221: goto B3221;
      3224: goto B3224;
      3229: goto B3229;
      3235: goto B3235;
      3236: goto B3236;
      3242: goto B3242;
      3247: goto B3247;
      3252: goto B3252;
      3259: goto B3259;
      3263: goto B3263;
      3275: goto B3275;
      3278: goto B3278;
      3290: goto B3290;
      3308: goto B3308;
      3314: goto B3314;
      3317: goto B3317;
      3320: goto B3320;
      3325: goto B3325;
      3326: goto B3326;
      3353: goto B3353;
      3357: goto B3357;
      3361: goto B3361;
      3366: goto B3366;
      3371: goto B3371;
      3372: goto B3372;
      3378: goto B3378;
      3386: goto B3386;
      3393: goto B3393;
      3395: goto B3395;
      3396: goto B3396;
      3399: goto B3399;
      3415: goto B3415;
      3421: goto B3421;
      3425: goto B3425;
      3434: goto B3434;
      3441: goto B3441;
      3462: goto B3462;
      3464: goto B3464;
      3467: goto B3467;
      3469: goto B3469;
      3473: goto B3473;
      3478: goto B3478;
      3483: goto B3483;
      3484: goto B3484;
      3509: goto B3509;
      3515: goto B3515;
      3564: goto B3564;
      3570: goto B3570;
      3573: goto B3573;
      3575: goto B3575;
      3580: goto B3580;
      3582: goto B3582;
      3585: goto B3585;
      3590: goto B3590;
      3596: goto B3596;
      3601: goto B3601;
    else D.Trap('invalid continuation') end;
  B3187:
    D.Reserve(11);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v3;
    PC := 3203;
    D.Enter(4,D.Frame^);
    Exit;
  B3203:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 3211;
    D.Invoke(D.Target(15),25);
    Exit;
  B3211:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3218;
    D.Invoke(D.Target(15),13);
    Exit;
  B3218:
    PC := 3219;
    D.Enter(12,D.Frame^);
    Exit;
  B3219:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3221;
    D.Enter(7,D.Frame^);
    Exit;
  B3221:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(3236); goto B3236 end else begin D.Step(3224); goto B3224 end;
  B3224:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 3229;
    D.Invoke(D.Target(11),1);
    Exit;
  B3229:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(3236); goto B3236 end else begin D.Step(3235); goto B3235 end;
  B3235:
    D.ReturnFrame();
    Exit;
  B3236:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 3242;
    D.Invoke(D.Target(15),25);
    Exit;
  B3242:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    PC := 3247;
    D.Invoke(D.Target(15),3);
    Exit;
  B3247:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    PC := 3252;
    D.Invoke(D.Target(15),9);
    Exit;
  B3252:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3259;
    D.Invoke(D.Target(15),13);
    Exit;
  B3259:
    D.ResultWord(1);
    PC := 3263;
    D.Invoke(D.Target(10),37);
    Exit;
  B3263:
    v1 := D.Words[D.Global(19)];
    v2 := D.Pool()+283;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3275;
    D.Invoke(D.Target(15),18);
    Exit;
  B3275:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(3290); goto B3290 end else begin D.Step(3278); goto B3278 end;
  B3278:
    v1 := D.Words[D.Global(19)];
    v2 := D.Pool()+284;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3290;
    D.Invoke(D.Target(15),18);
    Exit;
  B3290:
    v1 := D.Words[D.Global(19)];
    v2 := D.Pool()+286;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3308;
    D.Invoke(D.Target(15),18);
    Exit;
  B3308:
    D.Release(1);
    D.ResultWord(0);
    PC := 3314;
    D.Invoke(D.Target(10),37);
    Exit;
  B3314:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    PC := 3317;
    D.Enter(15,D.Frame^);
    Exit;
  B3317:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3326); goto B3326 end else begin D.Step(3320); goto B3320 end;
  B3320:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    PC := 3325;
    D.Invoke(D.Target(15),4);
    Exit;
  B3325:
    D.ReturnFrame();
    Exit;
  B3326:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Global(19)];
    v8 := D.Pool()+290;
    v9 := D.Reserve(1);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(17);
    D.SaveValues();
    D.Store(v9);
    v10 := D.Take();
    v11 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 3353;
    D.Invoke(D.Target(15),18);
    Exit;
  B3353:
    D.Release(1);
    PC := 3357;
    D.Enter(22,D.Frame^);
    Exit;
  B3357:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3372); goto B3372 end else begin D.Step(3361); goto B3361 end;
  B3361:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 3366;
    D.Invoke(D.Target(11),1);
    Exit;
  B3366:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    PC := 3371;
    D.Invoke(D.Target(15),4);
    Exit;
  B3371:
    D.ReturnFrame();
    Exit;
  B3372:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(3386); goto B3386 end else begin D.Step(3378); goto B3378 end;
  B3378:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Global(44)] := v2;
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v3)+11)] := 0;
    PC := 3386;
    D.Enter(14,D.Frame^);
    Exit;
  B3386:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (32);
    if v3=0 then begin D.Step(3396); goto B3396 end else begin D.Step(3393); goto B3393 end;
  B3393:
    PC := 3395;
    D.Enter(23,D.Frame^);
    Exit;
  B3395:
    D.ReturnFrame();
    Exit;
  B3396:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(3415); goto B3415 end else begin D.Step(3399); goto B3399 end;
  B3399:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) * (v6));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 3415;
    D.Invoke(D.Target(1),3);
    Exit;
  B3415:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3421;
    D.Invoke(D.Target(15),28);
    Exit;
  B3421:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3425); goto B3425 end;
  B3425:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := Ord(v1 < v6);
    if v7=0 then begin D.Step(3580); goto B3580 end else begin D.Step(3434); goto B3434 end;
  B3434:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v1,v3,kdMod);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3464); goto B3464 end else begin D.Step(3441); goto B3441 end;
  B3441:
    v1 := D.Words[D.Global(19)];
    v2 := D.Pool()+295;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdDiv);
    D.Words[D.Check(Int64(v4)+0)] := v8;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3462;
    D.Invoke(D.Target(15),18);
    Exit;
  B3462:
    D.Release(1);
    begin D.Step(3464); goto B3464 end;
  B3464:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(3484); goto B3484 end else begin D.Step(3467); goto B3467 end;
  B3467:
    PC := 3469;
    D.Enter(24,D.Frame^);
    Exit;
  B3469:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3484); goto B3484 end else begin D.Step(3473); goto B3473 end;
  B3473:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 3478;
    D.Invoke(D.Target(11),1);
    Exit;
  B3478:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    PC := 3483;
    D.Invoke(D.Target(15),4);
    Exit;
  B3483:
    D.ReturnFrame();
    Exit;
  B3484:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 11;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v3)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v7) * (v8));
    D.Words[D.Check(Int64(v6)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+4)] := v11;
    v12 := D.Words[D.Global(2)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(13);
    PC := 3509;
    D.Invoke(D.Target(5),69);
    Exit;
  B3509:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3570); goto B3570 end else begin D.Step(3515); goto B3515 end;
  B3515:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 79;
    v5 := D.ExternalWord(D.Target(5),9);
    v6 := D.Pool()+232;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(34);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v9,v11,kdDiv);
    D.Words[D.Check(Int64(v7)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+13)];
    v15 := D.Words[D.Check(Int64(v14)+8)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v13,v15,kdMod);
    D.Words[D.Check(Int64(v7)+2)] := v16;
    v17 := D.Pool()+298;
    D.Words[D.Check(Int64(v7)+3)] := v17;
    D.RestoreValues(v7);
    D.ResultWord(3);
    PC := 3564;
    D.Invoke(D.Target(16),6);
    Exit;
  B3564:
    D.Release(6);
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 3570;
    D.Enter(1,D.Frame^);
    Exit;
  B3570:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(3575); goto B3575 end else begin D.Step(3573); goto B3573 end;
  B3573:
    PC := 3575;
    D.Enter(25,D.Frame^);
    Exit;
  B3575:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3425); goto B3425 end;
  B3580:
    PC := 3582;
    D.Enter(21,D.Frame^);
    Exit;
  B3582:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(3601); goto B3601 end else begin D.Step(3585); goto B3585 end;
  B3585:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 3590;
    D.Invoke(D.Target(11),1);
    Exit;
  B3590:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(3601); goto B3601 end else begin D.Step(3596); goto B3596 end;
  B3596:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    PC := 3601;
    D.Invoke(D.Target(15),4);
    Exit;
  B3601:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3602, B3619, B3627, B3628, B3633, B3638, B3639, B3647, B3652, B3671, B3675, B3709, B3715, B3721;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3602: goto B3602;
      3619: goto B3619;
      3627: goto B3627;
      3628: goto B3628;
      3633: goto B3633;
      3638: goto B3638;
      3639: goto B3639;
      3647: goto B3647;
      3652: goto B3652;
      3671: goto B3671;
      3675: goto B3675;
      3709: goto B3709;
      3715: goto B3715;
      3721: goto B3721;
    else D.Trap('invalid continuation') end;
  B3602:
    D.Reserve(1);
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Words[D.Global(5)];
    v5 := D.Pool()+300;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(63);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 3619;
    D.Invoke(D.Target(5),46);
    Exit;
  B3619:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3628); goto B3628 end else begin D.Step(3627); goto B3627 end;
  B3627:
    D.ReturnFrame();
    Exit;
  B3628:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 3633;
    D.Invoke(D.Target(5),22);
    Exit;
  B3633:
    v1 := D.Argument();
    v2 := v1 and (4);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3639); goto B3639 end else begin D.Step(3638); goto B3638 end;
  B3638:
    D.ReturnFrame();
    Exit;
  B3639:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(13);
    PC := 3647;
    D.Invoke(D.Target(5),69);
    Exit;
  B3647:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(3675); goto B3675 end else begin D.Step(3652); goto B3652 end;
  B3652:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+301;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(25);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3671;
    D.Invoke(D.Target(15),18);
    Exit;
  B3671:
    D.Release(1);
    begin D.Step(3715); goto B3715 end;
  B3675:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Pool()+308;
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(24);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Pool()+315;
    D.Words[D.Check(Int64(v8)+1)] := v10;
    D.RestoreValues(v8);
    D.ResultWord(1);
    PC := 3709;
    D.Invoke(D.Target(16),6);
    Exit;
  B3709:
    D.Release(4);
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 3715;
    D.Enter(1,D.Frame^);
    Exit;
  B3715:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 3721;
    D.Invoke(D.Target(5),3);
    Exit;
  B3721:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3722, B3737, B3745, B3746, B3751, B3755, B3763, B3769;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3722: goto B3722;
      3737: goto B3737;
      3745: goto B3745;
      3746: goto B3746;
      3751: goto B3751;
      3755: goto B3755;
      3763: goto B3763;
      3769: goto B3769;
    else D.Trap('invalid continuation') end;
  B3722:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Words[D.Global(5)];
    v5 := D.Pool()+317;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(63);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 3737;
    D.Invoke(D.Target(5),46);
    Exit;
  B3737:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3746); goto B3746 end else begin D.Step(3745); goto B3745 end;
  B3745:
    D.ReturnFrame();
    Exit;
  B3746:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 3751;
    D.Invoke(D.Target(5),22);
    Exit;
  B3751:
    v1 := D.Argument();
    v2 := v1 and (4);
    if v2=0 then begin D.Step(3763); goto B3763 end else begin D.Step(3755); goto B3755 end;
  B3755:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(13);
    PC := 3763;
    D.Invoke(D.Target(5),69);
    Exit;
  B3763:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 3769;
    D.Invoke(D.Target(5),3);
    Exit;
  B3769:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3770, B3783, B3788, B3793, B3797, B3809, B3813, B3816, B3819, B3820, B3839, B3850, B3852, B3857, B3859, B3861, B3867, B3872, B3881, B3883, B3888, B3890, B3892, B3896, B3901, B3908, B3919, B3921, B3926, B3928, B3930, B3936, B3941, B3950, B3952, B3957, B3959, B3961, B3965, B3968;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3770: goto B3770;
      3783: goto B3783;
      3788: goto B3788;
      3793: goto B3793;
      3797: goto B3797;
      3809: goto B3809;
      3813: goto B3813;
      3816: goto B3816;
      3819: goto B3819;
      3820: goto B3820;
      3839: goto B3839;
      3850: goto B3850;
      3852: goto B3852;
      3857: goto B3857;
      3859: goto B3859;
      3861: goto B3861;
      3867: goto B3867;
      3872: goto B3872;
      3881: goto B3881;
      3883: goto B3883;
      3888: goto B3888;
      3890: goto B3890;
      3892: goto B3892;
      3896: goto B3896;
      3901: goto B3901;
      3908: goto B3908;
      3919: goto B3919;
      3921: goto B3921;
      3926: goto B3926;
      3928: goto B3928;
      3930: goto B3930;
      3936: goto B3936;
      3941: goto B3941;
      3950: goto B3950;
      3952: goto B3952;
      3957: goto B3957;
      3959: goto B3959;
      3961: goto B3961;
      3965: goto B3965;
      3968: goto B3968;
    else D.Trap('invalid continuation') end;
  B3770:
    D.Reserve(3);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 3783;
    D.Invoke(D.Target(15),25);
    Exit;
  B3783:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 3788;
    D.Invoke(D.Target(15),3);
    Exit;
  B3788:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 3793;
    D.Invoke(D.Target(15),9);
    Exit;
  B3793:
    D.ResultWord(1);
    PC := 3797;
    D.Invoke(D.Target(10),37);
    Exit;
  B3797:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+318;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3809;
    D.Invoke(D.Target(15),18);
    Exit;
  B3809:
    D.ResultWord(0);
    PC := 3813;
    D.Invoke(D.Target(10),37);
    Exit;
  B3813:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 3816;
    D.Enter(15,D.Frame^);
    Exit;
  B3816:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3820); goto B3820 end else begin D.Step(3819); goto B3819 end;
  B3819:
    D.ReturnFrame();
    Exit;
  B3820:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+4)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+6)] := 0;
    v5 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 3839;
    D.Invoke(D.Target(5),64);
    Exit;
  B3839:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := D.Words[D.Global(5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(v3);
    PC := 3850;
    D.Invoke(D.Target(5),65);
    Exit;
  B3850:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3861); goto B3861 end else begin D.Step(3852); goto B3852 end;
  B3852:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(3839); goto B3839 end else begin D.Step(3857); goto B3857 end;
  B3857:
    PC := 3859;
    D.Enter(27,D.Frame^);
    Exit;
  B3859:
    begin D.Step(3839); goto B3839 end;
  B3861:
    v1 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    PC := 3867;
    D.Invoke(D.Target(5),67);
    Exit;
  B3867:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3872;
    D.Invoke(D.Target(5),64);
    Exit;
  B3872:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(v3);
    PC := 3881;
    D.Invoke(D.Target(5),65);
    Exit;
  B3881:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3892); goto B3892 end else begin D.Step(3883); goto B3883 end;
  B3883:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(3872); goto B3872 end else begin D.Step(3888); goto B3888 end;
  B3888:
    PC := 3890;
    D.Enter(27,D.Frame^);
    Exit;
  B3890:
    begin D.Step(3872); goto B3872 end;
  B3892:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 3896;
    D.Invoke(D.Target(5),67);
    Exit;
  B3896:
    D.ResultWord(2);
    D.ResultWord(3);
    PC := 3901;
    D.Invoke(D.Target(6),7);
    Exit;
  B3901:
    v1 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3908;
    D.Invoke(D.Target(5),64);
    Exit;
  B3908:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := D.Words[D.Global(5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(v3);
    PC := 3919;
    D.Invoke(D.Target(5),65);
    Exit;
  B3919:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3930); goto B3930 end else begin D.Step(3921); goto B3921 end;
  B3921:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(3908); goto B3908 end else begin D.Step(3926); goto B3926 end;
  B3926:
    PC := 3928;
    D.Enter(28,D.Frame^);
    Exit;
  B3928:
    begin D.Step(3908); goto B3908 end;
  B3930:
    v1 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    PC := 3936;
    D.Invoke(D.Target(5),67);
    Exit;
  B3936:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3941;
    D.Invoke(D.Target(5),64);
    Exit;
  B3941:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(v3);
    PC := 3950;
    D.Invoke(D.Target(5),65);
    Exit;
  B3950:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3961); goto B3961 end else begin D.Step(3952); goto B3952 end;
  B3952:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(3941); goto B3941 end else begin D.Step(3957); goto B3957 end;
  B3957:
    PC := 3959;
    D.Enter(28,D.Frame^);
    Exit;
  B3959:
    begin D.Step(3941); goto B3941 end;
  B3961:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 3965;
    D.Invoke(D.Target(5),67);
    Exit;
  B3965:
    D.Mask^ := 0;
    PC := 3968;
    D.Idle();
    Exit;
  B3968:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3969, B3973, B3985, B3989, B3993, B4012, B4015, B4034;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3969: goto B3969;
      3973: goto B3973;
      3985: goto B3985;
      3989: goto B3989;
      3993: goto B3993;
      4012: goto B4012;
      4015: goto B4015;
      4034: goto B4034;
    else D.Trap('invalid continuation') end;
  B3969:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(3985); goto B3985 end else begin D.Step(3973); goto B3973 end;
  B3973:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+321;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3985;
    D.Invoke(D.Target(15),18);
    Exit;
  B3985:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3989;
    D.Invoke(D.Target(5),22);
    Exit;
  B3989:
    v1 := D.Argument();
    v2 := v1 and (4);
    if v2=0 then begin D.Step(4015); goto B4015 end else begin D.Step(3993); goto B3993 end;
  B3993:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+322;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4012;
    D.Invoke(D.Target(15),18);
    Exit;
  B4012:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4015:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+323;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4034;
    D.Invoke(D.Target(15),18);
    Exit;
  B4034:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B4037, B4057, B4064, B4070, B4076, B4081, B4095, B4101, B4106, B4110, B4112, B4118, B4124, B4129, B4131, B4148, B4152, B4154, B4161, B4167, B4173, B4176, B4182;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4037: goto B4037;
      4057: goto B4057;
      4064: goto B4064;
      4070: goto B4070;
      4076: goto B4076;
      4081: goto B4081;
      4095: goto B4095;
      4101: goto B4101;
      4106: goto B4106;
      4110: goto B4110;
      4112: goto B4112;
      4118: goto B4118;
      4124: goto B4124;
      4129: goto B4129;
      4131: goto B4131;
      4148: goto B4148;
      4152: goto B4152;
      4154: goto B4154;
      4161: goto B4161;
      4167: goto B4167;
      4173: goto B4173;
      4176: goto B4176;
      4182: goto B4182;
    else D.Trap('invalid continuation') end;
  B4037:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Global(13)] := 32;
    v4 := D.Words[D.Global(22)];
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 4057;
    D.Invoke(D.Target(15),28);
    Exit;
  B4057:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4064;
    D.Invoke(D.Target(15),13);
    Exit;
  B4064:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4070;
    D.Invoke(D.Target(15),26);
    Exit;
  B4070:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4076;
    D.Invoke(D.Target(15),20);
    Exit;
  B4076:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 4081;
    D.Invoke(D.Target(11),1);
    Exit;
  B4081:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Words[D.Global(13)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 = 7);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(4110); goto B4110 end end else begin D.Step(4095); goto B4095 end;
  B4095:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 27);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4110); goto B4110 end end else begin D.Step(4101); goto B4101 end;
  B4101:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 13);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4110); goto B4110 end end else begin D.Step(4106); goto B4106 end;
  B4106:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 32);
    D.ResultWord(v2);
    begin D.Step(4110); goto B4110 end;
  B4110:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4070); goto B4070 end else begin D.Step(4112); goto B4112 end;
  B4112:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4118;
    D.Invoke(D.Target(15),28);
    Exit;
  B4118:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(4131); goto B4131 end else begin D.Step(4124); goto B4124 end;
  B4124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.ResultWord(1);
    PC := 4129;
    D.Enter(30,D.Frame^);
    Exit;
  B4129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4131:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Check(D.Frame^+7);
    v6 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4148;
    D.Invoke(D.Target(9),15);
    Exit;
  B4148:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4154); goto B4154 end else begin D.Step(4152); goto B4152 end;
  B4152:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(4154); goto B4154 end;
  B4154:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4161;
    D.Invoke(D.Target(15),13);
    Exit;
  B4161:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4167;
    D.Invoke(D.Target(15),26);
    Exit;
  B4167:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4173;
    D.Invoke(D.Target(15),33);
    Exit;
  B4173:
    D.ResultWord(0);
    PC := 4176;
    D.Enter(30,D.Frame^);
    Exit;
  B4176:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4182;
    D.Invoke(D.Target(15),33);
    Exit;
  B4182:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B4184, B4191, B4215;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4184: goto B4184;
      4191: goto B4191;
      4215: goto B4215;
    else D.Trap('invalid continuation') end;
  B4184:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4191;
    D.Invoke(D.Target(15),13);
    Exit;
  B4191:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+324;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(Int64(v4)+0)] := v10;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4215;
    D.Invoke(D.Target(15),18);
    Exit;
  B4215:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B4218, B4223, B4230, B4236, B4249, B4254, B4261, B4285, B4306, B4327, B4348, B4369, B4390, B4411, B4432, B4453, B4474;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4218: goto B4218;
      4223: goto B4223;
      4230: goto B4230;
      4236: goto B4236;
      4249: goto B4249;
      4254: goto B4254;
      4261: goto B4261;
      4285: goto B4285;
      4306: goto B4306;
      4327: goto B4327;
      4348: goto B4348;
      4369: goto B4369;
      4390: goto B4390;
      4411: goto B4411;
      4432: goto B4432;
      4453: goto B4453;
      4474: goto B4474;
    else D.Trap('invalid continuation') end;
  B4218:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 4223;
    D.Invoke(D.Target(15),9);
    Exit;
  B4223:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(10);
    PC := 4230;
    D.Invoke(D.Target(15),8);
    Exit;
  B4230:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 4236;
    D.Invoke(D.Target(15),25);
    Exit;
  B4236:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Check(Int64(v6)+36);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 4249;
    D.Invoke(D.Target(15),7);
    Exit;
  B4249:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 4254;
    D.Invoke(D.Target(15),3);
    Exit;
  B4254:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4261;
    D.Invoke(D.Target(15),13);
    Exit;
  B4261:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+325;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(Int64(v4)+0)] := v10;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4285;
    D.Invoke(D.Target(15),18);
    Exit;
  B4285:
    D.Release(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+327;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4306;
    D.Invoke(D.Target(15),18);
    Exit;
  B4306:
    D.Release(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+329;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4327;
    D.Invoke(D.Target(15),18);
    Exit;
  B4327:
    D.Release(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+331;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4348;
    D.Invoke(D.Target(15),18);
    Exit;
  B4348:
    D.Release(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+333;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4369;
    D.Invoke(D.Target(15),18);
    Exit;
  B4369:
    D.Release(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+335;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4390;
    D.Invoke(D.Target(15),18);
    Exit;
  B4390:
    D.Release(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+337;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4411;
    D.Invoke(D.Target(15),18);
    Exit;
  B4411:
    D.Release(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+339;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4432;
    D.Invoke(D.Target(15),18);
    Exit;
  B4432:
    D.Release(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+341;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4453;
    D.Invoke(D.Target(15),18);
    Exit;
  B4453:
    D.Release(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+343;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4474;
    D.Invoke(D.Target(15),18);
    Exit;
  B4474:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B4477, B4492, B4499, B4501, B4506, B4512, B4517, B4522, B4523, B4528, B4533, B4536, B4538, B4540, B4542, B4549, B4553, B4555, B4562, B4566, B4568, B4575, B4579, B4586, B4590, B4597, B4601, B4608, B4612, B4619, B4623, B4630, B4634, B4641, B4645, B4648, B4653, B4658;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4477: goto B4477;
      4492: goto B4492;
      4499: goto B4499;
      4501: goto B4501;
      4506: goto B4506;
      4512: goto B4512;
      4517: goto B4517;
      4522: goto B4522;
      4523: goto B4523;
      4528: goto B4528;
      4533: goto B4533;
      4536: goto B4536;
      4538: goto B4538;
      4540: goto B4540;
      4542: goto B4542;
      4549: goto B4549;
      4553: goto B4553;
      4555: goto B4555;
      4562: goto B4562;
      4566: goto B4566;
      4568: goto B4568;
      4575: goto B4575;
      4579: goto B4579;
      4586: goto B4586;
      4590: goto B4590;
      4597: goto B4597;
      4601: goto B4601;
      4608: goto B4608;
      4612: goto B4612;
      4619: goto B4619;
      4623: goto B4623;
      4630: goto B4630;
      4634: goto B4634;
      4641: goto B4641;
      4645: goto B4645;
      4648: goto B4648;
      4653: goto B4653;
      4658: goto B4658;
    else D.Trap('invalid continuation') end;
  B4477:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+344;
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(15)] := 0;
    v4 := D.Words[D.Global(26)];
    D.ResultWord(v4);
    PC := 4492;
    D.Invoke(D.Target(17),12);
    Exit;
  B4492:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4499;
    D.Invoke(D.Target(17),9);
    Exit;
  B4499:
    PC := 4501;
    D.Enter(33,D.Frame^);
    Exit;
  B4501:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    PC := 4506;
    D.Invoke(D.Target(17),14);
    Exit;
  B4506:
    v1 := D.ExternalWord(D.Target(17),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4523); goto B4523 end else begin D.Step(4512); goto B4512 end;
  B4512:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    PC := 4517;
    D.Invoke(D.Target(17),10);
    Exit;
  B4517:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 4522;
    D.Invoke(D.Target(15),4);
    Exit;
  B4522:
    D.ReturnFrame();
    Exit;
  B4523:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    PC := 4528;
    D.Invoke(D.Target(17),17);
    Exit;
  B4528:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=10));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4645); goto B4645 end else begin D.Step(4533); goto B4533 end;
  B4533:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4536:
    begin D.Step(4648); goto B4648 end;
  B4538:
    PC := 4540;
    D.Enter(32,D.Frame^);
    Exit;
  B4540:
    begin D.Step(4501); goto B4501 end;
  B4542:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 4549;
    D.Enter(29,D.Frame^);
    Exit;
  B4549:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    PC := 4553;
    D.Enter(32,D.Frame^);
    Exit;
  B4553:
    begin D.Step(4501); goto B4501 end;
  B4555:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 4562;
    D.Enter(29,D.Frame^);
    Exit;
  B4562:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+10)] := v2;
    PC := 4566;
    D.Enter(32,D.Frame^);
    Exit;
  B4566:
    begin D.Step(4501); goto B4501 end;
  B4568:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 4575;
    D.Enter(29,D.Frame^);
    Exit;
  B4575:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    begin D.Step(4501); goto B4501 end;
  B4579:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 4586;
    D.Enter(29,D.Frame^);
    Exit;
  B4586:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    begin D.Step(4501); goto B4501 end;
  B4590:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(5);
    D.ResultWord(v3);
    PC := 4597;
    D.Enter(29,D.Frame^);
    Exit;
  B4597:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    begin D.Step(4501); goto B4501 end;
  B4601:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(6);
    D.ResultWord(v3);
    PC := 4608;
    D.Enter(29,D.Frame^);
    Exit;
  B4608:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+6)] := v2;
    begin D.Step(4501); goto B4501 end;
  B4612:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.ResultWord(7);
    D.ResultWord(v3);
    PC := 4619;
    D.Enter(29,D.Frame^);
    Exit;
  B4619:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+11)] := v2;
    begin D.Step(4501); goto B4501 end;
  B4623:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.ResultWord(8);
    D.ResultWord(v3);
    PC := 4630;
    D.Enter(29,D.Frame^);
    Exit;
  B4630:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+13)] := v2;
    begin D.Step(4501); goto B4501 end;
  B4634:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.ResultWord(9);
    D.ResultWord(v3);
    PC := 4641;
    D.Enter(29,D.Frame^);
    Exit;
  B4641:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+12)] := v2;
    begin D.Step(4501); goto B4501 end;
  B4645:
    v1 := D.Argument();
    begin D.Step(4501); goto B4501 end;
  B4648:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    PC := 4653;
    D.Invoke(D.Target(17),10);
    Exit;
  B4653:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 4658;
    D.Invoke(D.Target(15),4);
    Exit;
  B4658:
    D.Words[D.Global(15)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B4661, B4680, B4687, B4693, B4699, B4704, B4718, B4724, B4727, B4729, B4735, B4741, B4759, B4763, B4782, B4786, B4791, B4795, B4797, B4801, B4803, B4810, B4816, B4822, B4840, B4848;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4661: goto B4661;
      4680: goto B4680;
      4687: goto B4687;
      4693: goto B4693;
      4699: goto B4699;
      4704: goto B4704;
      4718: goto B4718;
      4724: goto B4724;
      4727: goto B4727;
      4729: goto B4729;
      4735: goto B4735;
      4741: goto B4741;
      4759: goto B4759;
      4763: goto B4763;
      4782: goto B4782;
      4786: goto B4786;
      4791: goto B4791;
      4795: goto B4795;
      4797: goto B4797;
      4801: goto B4801;
      4803: goto B4803;
      4810: goto B4810;
      4816: goto B4816;
      4822: goto B4822;
      4840: goto B4840;
      4848: goto B4848;
    else D.Trap('invalid continuation') end;
  B4661:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Global(13)] := 0;
    v4 := D.Words[D.Global(22)];
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 4680;
    D.Invoke(D.Target(15),28);
    Exit;
  B4680:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4687;
    D.Invoke(D.Target(15),13);
    Exit;
  B4687:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4693;
    D.Invoke(D.Target(15),26);
    Exit;
  B4693:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4699;
    D.Invoke(D.Target(15),20);
    Exit;
  B4699:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 4704;
    D.Invoke(D.Target(11),1);
    Exit;
  B4704:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Words[D.Global(13)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 = 5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(4727); goto B4727 end end else begin D.Step(4718); goto B4718 end;
  B4718:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 27);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4727); goto B4727 end end else begin D.Step(4724); goto B4724 end;
  B4724:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 13);
    D.ResultWord(v2);
    begin D.Step(4727); goto B4727 end;
  B4727:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4693); goto B4693 end else begin D.Step(4729); goto B4729 end;
  B4729:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4735;
    D.Invoke(D.Target(15),28);
    Exit;
  B4735:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(4763); goto B4763 end else begin D.Step(4741); goto B4741 end;
  B4741:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+355;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4759;
    D.Invoke(D.Target(15),18);
    Exit;
  B4759:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4763:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>5) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    v4 := D.Check(D.Frame^+9);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Check(D.Frame^+7);
    v7 := D.Check(D.Frame^+8);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4782;
    D.Invoke(D.Target(9),15);
    Exit;
  B4782:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4795); goto B4795 end end else begin D.Step(4786); goto B4786 end;
  B4786:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4795); goto B4795 end end else begin D.Step(4791); goto B4791 end;
  B4791:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 255);
    D.ResultWord(v2);
    begin D.Step(4795); goto B4795 end;
  B4795:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4801); goto B4801 end else begin D.Step(4797); goto B4797 end;
  B4797:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(13)] := v1;
    begin D.Step(4803); goto B4803 end;
  B4801:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(13)] := v1;
    begin D.Step(4803); goto B4803 end;
  B4803:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4810;
    D.Invoke(D.Target(15),13);
    Exit;
  B4810:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4816;
    D.Invoke(D.Target(15),26);
    Exit;
  B4816:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4822;
    D.Invoke(D.Target(15),33);
    Exit;
  B4822:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+358;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4840;
    D.Invoke(D.Target(15),18);
    Exit;
  B4840:
    D.Release(1);
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4848;
    D.Invoke(D.Target(15),33);
    Exit;
  B4848:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B4850, B4855, B4862, B4868, B4881, B4886, B4893, B4912, B4933, B4954, B4975, B4996, B5004, B5010, B5022, B5025, B5031, B5043, B5046, B5052, B5064, B5069, B5081, B5088, B5095, B5107, B5110, B5117, B5129, B5132, B5139, B5151, B5154, B5161, B5173, B5177, B5189;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4850: goto B4850;
      4855: goto B4855;
      4862: goto B4862;
      4868: goto B4868;
      4881: goto B4881;
      4886: goto B4886;
      4893: goto B4893;
      4912: goto B4912;
      4933: goto B4933;
      4954: goto B4954;
      4975: goto B4975;
      4996: goto B4996;
      5004: goto B5004;
      5010: goto B5010;
      5022: goto B5022;
      5025: goto B5025;
      5031: goto B5031;
      5043: goto B5043;
      5046: goto B5046;
      5052: goto B5052;
      5064: goto B5064;
      5069: goto B5069;
      5081: goto B5081;
      5088: goto B5088;
      5095: goto B5095;
      5107: goto B5107;
      5110: goto B5110;
      5117: goto B5117;
      5129: goto B5129;
      5132: goto B5132;
      5139: goto B5139;
      5151: goto B5151;
      5154: goto B5154;
      5161: goto B5161;
      5173: goto B5173;
      5177: goto B5177;
      5189: goto B5189;
    else D.Trap('invalid continuation') end;
  B4850:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 4855;
    D.Invoke(D.Target(15),9);
    Exit;
  B4855:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(8);
    PC := 4862;
    D.Invoke(D.Target(15),8);
    Exit;
  B4862:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 4868;
    D.Invoke(D.Target(15),25);
    Exit;
  B4868:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v6) + (8));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 4881;
    D.Invoke(D.Target(15),7);
    Exit;
  B4881:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 4886;
    D.Invoke(D.Target(15),3);
    Exit;
  B4886:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4893;
    D.Invoke(D.Target(15),13);
    Exit;
  B4893:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+360;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4912;
    D.Invoke(D.Target(15),18);
    Exit;
  B4912:
    D.Release(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+362;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4933;
    D.Invoke(D.Target(15),18);
    Exit;
  B4933:
    D.Release(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+365;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4954;
    D.Invoke(D.Target(15),18);
    Exit;
  B4954:
    D.Release(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+368;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4975;
    D.Invoke(D.Target(15),18);
    Exit;
  B4975:
    D.Release(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+370;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 4996;
    D.Invoke(D.Target(15),18);
    Exit;
  B4996:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 14 and (v2);
    if v3=0 then begin D.Step(5069); goto B5069 end else begin D.Step(5004); goto B5004 end;
  B5004:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 2 and (v2);
    if v3=0 then begin D.Step(5025); goto B5025 end else begin D.Step(5010); goto B5010 end;
  B5010:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+372;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5022;
    D.Invoke(D.Target(15),18);
    Exit;
  B5022:
    D.Words[D.Global(42)] := 0;
    begin D.Step(5025); goto B5025 end;
  B5025:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 4 and (v2);
    if v3=0 then begin D.Step(5046); goto B5046 end else begin D.Step(5031); goto B5031 end;
  B5031:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+374;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5043;
    D.Invoke(D.Target(15),18);
    Exit;
  B5043:
    D.Words[D.Global(42)] := 1;
    begin D.Step(5046); goto B5046 end;
  B5046:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 8 and (v2);
    if v3=0 then begin D.Step(5081); goto B5081 end else begin D.Step(5052); goto B5052 end;
  B5052:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+376;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5064;
    D.Invoke(D.Target(15),18);
    Exit;
  B5064:
    D.Words[D.Global(42)] := 2;
    begin D.Step(5081); goto B5081 end;
  B5069:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+378;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5081;
    D.Invoke(D.Target(15),18);
    Exit;
  B5081:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 224 and (v2);
    if v3=0 then begin D.Step(5177); goto B5177 end else begin D.Step(5088); goto B5088 end;
  B5088:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 16 and (v2);
    if v3=0 then begin D.Step(5110); goto B5110 end else begin D.Step(5095); goto B5095 end;
  B5095:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+380;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5107;
    D.Invoke(D.Target(15),18);
    Exit;
  B5107:
    D.Words[D.Global(43)] := 0;
    begin D.Step(5110); goto B5110 end;
  B5110:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 32 and (v2);
    if v3=0 then begin D.Step(5132); goto B5132 end else begin D.Step(5117); goto B5117 end;
  B5117:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+382;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5129;
    D.Invoke(D.Target(15),18);
    Exit;
  B5129:
    D.Words[D.Global(43)] := 1;
    begin D.Step(5132); goto B5132 end;
  B5132:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 128 and (v2);
    if v3=0 then begin D.Step(5154); goto B5154 end else begin D.Step(5139); goto B5139 end;
  B5139:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+384;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5151;
    D.Invoke(D.Target(15),18);
    Exit;
  B5151:
    D.Words[D.Global(43)] := 2;
    begin D.Step(5154); goto B5154 end;
  B5154:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 64 and (v2);
    if v3=0 then begin D.Step(5189); goto B5189 end else begin D.Step(5161); goto B5161 end;
  B5161:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+386;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5173;
    D.Invoke(D.Target(15),18);
    Exit;
  B5173:
    D.Words[D.Global(43)] := 3;
    D.ReturnFrame();
    Exit;
  B5177:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+388;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5189;
    D.Invoke(D.Target(15),18);
    Exit;
  B5189:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B5190, B5201, B5214, B5220, B5221, B5236, B5245, B5251, B5258, B5261, B5279, B5281, B5299, B5301, B5319, B5321, B5325, B5331;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5190: goto B5190;
      5201: goto B5201;
      5214: goto B5214;
      5220: goto B5220;
      5221: goto B5221;
      5236: goto B5236;
      5245: goto B5245;
      5251: goto B5251;
      5258: goto B5258;
      5261: goto B5261;
      5279: goto B5279;
      5281: goto B5281;
      5299: goto B5299;
      5301: goto B5301;
      5319: goto B5319;
      5321: goto B5321;
      5325: goto B5325;
      5331: goto B5331;
    else D.Trap('invalid continuation') end;
  B5190:
    D.Reserve(1);
    v1 := D.Pool()+396;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(29)];
    D.ResultWord(v2);
    PC := 5201;
    D.Invoke(D.Target(17),12);
    Exit;
  B5201:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v6) + (8));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 5214;
    D.Invoke(D.Target(17),16);
    Exit;
  B5214:
    v1 := D.ExternalWord(D.Target(17),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5221); goto B5221 end else begin D.Step(5220); goto B5220 end;
  B5220:
    D.ReturnFrame();
    Exit;
  B5221:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and not (2);
    v4 := v3 and not (4);
    v5 := v4 and not (8);
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Global(29)];
    D.ResultWord(v6);
    PC := 5236;
    D.Invoke(D.Target(17),17);
    Exit;
  B5236:
    v1 := D.Argument();
    D.Words[D.Global(42)] := v1;
    v2 := D.Words[D.Global(22)];
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(0);
    PC := 5245;
    D.Invoke(D.Target(15),13);
    Exit;
  B5245:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5251;
    D.Invoke(D.Target(15),33);
    Exit;
  B5251:
    v1 := D.Words[D.Global(42)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(5321); goto B5321 end else begin D.Step(5258); goto B5258 end;
  B5258:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5261:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 or (2);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Global(22)];
    v5 := D.Pool()+390;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 5279;
    D.Invoke(D.Target(15),18);
    Exit;
  B5279:
    begin D.Step(5325); goto B5325 end;
  B5281:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 or (4);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Global(22)];
    v5 := D.Pool()+392;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 5299;
    D.Invoke(D.Target(15),18);
    Exit;
  B5299:
    begin D.Step(5325); goto B5325 end;
  B5301:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 or (8);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Global(22)];
    v5 := D.Pool()+394;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 5319;
    D.Invoke(D.Target(15),18);
    Exit;
  B5319:
    begin D.Step(5325); goto B5325 end;
  B5321:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B5325:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5331;
    D.Invoke(D.Target(15),33);
    Exit;
  B5331:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B5332, B5343, B5356, B5362, B5363, B5384, B5393, B5399, B5406, B5409, B5428, B5430, B5449, B5451, B5470, B5472, B5491, B5493, B5497, B5503;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5332: goto B5332;
      5343: goto B5343;
      5356: goto B5356;
      5362: goto B5362;
      5363: goto B5363;
      5384: goto B5384;
      5393: goto B5393;
      5399: goto B5399;
      5406: goto B5406;
      5409: goto B5409;
      5428: goto B5428;
      5430: goto B5430;
      5449: goto B5449;
      5451: goto B5451;
      5470: goto B5470;
      5472: goto B5472;
      5491: goto B5491;
      5493: goto B5493;
      5497: goto B5497;
      5503: goto B5503;
    else D.Trap('invalid continuation') end;
  B5332:
    D.Reserve(1);
    v1 := D.Pool()+407;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(30)];
    D.ResultWord(v2);
    PC := 5343;
    D.Invoke(D.Target(17),12);
    Exit;
  B5343:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v6) + (8));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 5356;
    D.Invoke(D.Target(17),16);
    Exit;
  B5356:
    v1 := D.ExternalWord(D.Target(17),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5363); goto B5363 end else begin D.Step(5362); goto B5362 end;
  B5362:
    D.ReturnFrame();
    Exit;
  B5363:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and not (16);
    v4 := v3 and not (32);
    v5 := v4 and not (64);
    v6 := v5 and not (128);
    D.Words[D.Check(Int64(v1)+3)] := v6;
    v7 := D.Words[D.Global(30)];
    D.ResultWord(v7);
    PC := 5384;
    D.Invoke(D.Target(17),17);
    Exit;
  B5384:
    v1 := D.Argument();
    D.Words[D.Global(43)] := v1;
    v2 := D.Words[D.Global(22)];
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 5393;
    D.Invoke(D.Target(15),13);
    Exit;
  B5393:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5399;
    D.Invoke(D.Target(15),33);
    Exit;
  B5399:
    v1 := D.Words[D.Global(43)];
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(5493); goto B5493 end else begin D.Step(5406); goto B5406 end;
  B5406:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5409:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 or (16);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Global(22)];
    v5 := D.Pool()+399;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 5428;
    D.Invoke(D.Target(15),18);
    Exit;
  B5428:
    begin D.Step(5497); goto B5497 end;
  B5430:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 or (32);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Global(22)];
    v5 := D.Pool()+401;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 5449;
    D.Invoke(D.Target(15),18);
    Exit;
  B5449:
    begin D.Step(5497); goto B5497 end;
  B5451:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 or (64);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Global(22)];
    v5 := D.Pool()+403;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 5470;
    D.Invoke(D.Target(15),18);
    Exit;
  B5470:
    begin D.Step(5497); goto B5497 end;
  B5472:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 or (128);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Global(22)];
    v5 := D.Pool()+405;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 5491;
    D.Invoke(D.Target(15),18);
    Exit;
  B5491:
    begin D.Step(5497); goto B5497 end;
  B5493:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B5497:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5503;
    D.Invoke(D.Target(15),33);
    Exit;
  B5503:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B5504, B5522, B5529, B5531, B5536, B5542, B5547, B5552, B5553, B5558, B5563, B5566, B5568, B5575, B5579, B5586, B5590, B5597, B5601, B5608, B5612, B5619, B5623, B5625, B5627, B5629, B5631, B5634, B5639, B5644;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5504: goto B5504;
      5522: goto B5522;
      5529: goto B5529;
      5531: goto B5531;
      5536: goto B5536;
      5542: goto B5542;
      5547: goto B5547;
      5552: goto B5552;
      5553: goto B5553;
      5558: goto B5558;
      5563: goto B5563;
      5566: goto B5566;
      5568: goto B5568;
      5575: goto B5575;
      5579: goto B5579;
      5586: goto B5586;
      5590: goto B5590;
      5597: goto B5597;
      5601: goto B5601;
      5608: goto B5608;
      5612: goto B5612;
      5619: goto B5619;
      5623: goto B5623;
      5625: goto B5625;
      5627: goto B5627;
      5629: goto B5629;
      5631: goto B5631;
      5634: goto B5634;
      5639: goto B5639;
      5644: goto B5644;
    else D.Trap('invalid continuation') end;
  B5504:
    D.Reserve(3);
    v1 := D.Pool()+411;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Global(15)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 2;
    D.Words[D.Check(D.Frame^+5)] := 64;
    v2 := D.Words[D.Global(27)];
    D.ResultWord(v2);
    PC := 5522;
    D.Invoke(D.Target(17),12);
    Exit;
  B5522:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5529;
    D.Invoke(D.Target(17),9);
    Exit;
  B5529:
    PC := 5531;
    D.Enter(36,D.Frame^);
    Exit;
  B5531:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 5536;
    D.Invoke(D.Target(17),14);
    Exit;
  B5536:
    v1 := D.ExternalWord(D.Target(17),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5553); goto B5553 end else begin D.Step(5542); goto B5542 end;
  B5542:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 5547;
    D.Invoke(D.Target(17),10);
    Exit;
  B5547:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 5552;
    D.Invoke(D.Target(15),4);
    Exit;
  B5552:
    D.ReturnFrame();
    Exit;
  B5553:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 5558;
    D.Invoke(D.Target(17),17);
    Exit;
  B5558:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(5631); goto B5631 end else begin D.Step(5563); goto B5563 end;
  B5563:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5566:
    begin D.Step(5634); goto B5634 end;
  B5568:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 5575;
    D.Enter(29,D.Frame^);
    Exit;
  B5575:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    begin D.Step(5531); goto B5531 end;
  B5579:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 5586;
    D.Enter(35,D.Frame^);
    Exit;
  B5586:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    begin D.Step(5531); goto B5531 end;
  B5590:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 5597;
    D.Enter(35,D.Frame^);
    Exit;
  B5597:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+6)] := v2;
    begin D.Step(5531); goto B5531 end;
  B5601:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 5608;
    D.Enter(29,D.Frame^);
    Exit;
  B5608:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    begin D.Step(5531); goto B5531 end;
  B5612:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 5619;
    D.Enter(29,D.Frame^);
    Exit;
  B5619:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    begin D.Step(5531); goto B5531 end;
  B5623:
    PC := 5625;
    D.Enter(37,D.Frame^);
    Exit;
  B5625:
    begin D.Step(5531); goto B5531 end;
  B5627:
    PC := 5629;
    D.Enter(38,D.Frame^);
    Exit;
  B5629:
    begin D.Step(5531); goto B5531 end;
  B5631:
    v1 := D.Argument();
    begin D.Step(5531); goto B5531 end;
  B5634:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 5639;
    D.Invoke(D.Target(17),10);
    Exit;
  B5639:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 5644;
    D.Invoke(D.Target(15),4);
    Exit;
  B5644:
    D.Words[D.Global(15)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B5647, B5660, B5668, B5673, B5679, B5684, B5685, B5692, B5697, B5700, B5723, B5743, B5763, B5783, B5803, B5808, B5813, B5814, B5818, B5823;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5647: goto B5647;
      5660: goto B5660;
      5668: goto B5668;
      5673: goto B5673;
      5679: goto B5679;
      5684: goto B5684;
      5685: goto B5685;
      5692: goto B5692;
      5697: goto B5697;
      5700: goto B5700;
      5723: goto B5723;
      5743: goto B5743;
      5763: goto B5763;
      5783: goto B5783;
      5803: goto B5803;
      5808: goto B5808;
      5813: goto B5813;
      5814: goto B5814;
      5818: goto B5818;
      5823: goto B5823;
    else D.Trap('invalid continuation') end;
  B5647:
    D.Reserve(2);
    v1 := D.Pool()+419;
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Global(15)] := 0;
    v2 := D.Words[D.Global(28)];
    D.ResultWord(v2);
    PC := 5660;
    D.Invoke(D.Target(17),12);
    Exit;
  B5660:
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(40);
    PC := 5668;
    D.Invoke(D.Target(17),9);
    Exit;
  B5668:
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    PC := 5673;
    D.Invoke(D.Target(17),14);
    Exit;
  B5673:
    v1 := D.ExternalWord(D.Target(17),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5685); goto B5685 end else begin D.Step(5679); goto B5679 end;
  B5679:
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    PC := 5684;
    D.Invoke(D.Target(17),10);
    Exit;
  B5684:
    D.ReturnFrame();
    Exit;
  B5685:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(28)];
    D.ResultWord(v2);
    PC := 5692;
    D.Invoke(D.Target(17),17);
    Exit;
  B5692:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=5));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(5814); goto B5814 end else begin D.Step(5697); goto B5697 end;
  B5697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := 80;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+6)] := 1024;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+11)] := 10;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+8)] := 2;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := LongInt(Int64(v6) + (4));
    D.Words[D.Check(Int64(v5)+10)] := v7;
    begin D.Step(5818); goto B5818 end;
  B5723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := 80;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+6)] := 1024;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+11)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v5) + (4));
    D.Words[D.Check(Int64(v4)+10)] := v6;
    begin D.Step(5818); goto B5818 end;
  B5743:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := 40;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+6)] := 1024;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+11)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v5) + (4));
    D.Words[D.Check(Int64(v4)+10)] := v6;
    begin D.Step(5818); goto B5818 end;
  B5763:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := 40;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+6)] := 512;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+11)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v5) + (8));
    D.Words[D.Check(Int64(v4)+10)] := v6;
    begin D.Step(5818); goto B5818 end;
  B5783:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := 80;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+6)] := 512;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+11)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v5) + (8));
    D.Words[D.Check(Int64(v4)+10)] := v6;
    begin D.Step(5818); goto B5818 end;
  B5803:
    D.ResultWord(4);
    D.ResultWord(32);
    PC := 5808;
    D.Enter(31,D.Frame^);
    Exit;
  B5808:
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    PC := 5813;
    D.Invoke(D.Target(17),10);
    Exit;
  B5813:
    D.ReturnFrame();
    Exit;
  B5814:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B5818:
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    PC := 5823;
    D.Invoke(D.Target(17),10);
    Exit;
  B5823:
    D.Words[D.Global(15)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B5826, B5827, B5833, B5834, B5840, B5845, B5847, B5852, B5859, B5863, B5867, B5873, B5875, B5877, B5882, B5884, B5888, B5892, B5894, B5896, B5901, B5902, B5905, B5906, B5907, B5909;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5826: goto B5826;
      5827: goto B5827;
      5833: goto B5833;
      5834: goto B5834;
      5840: goto B5840;
      5845: goto B5845;
      5847: goto B5847;
      5852: goto B5852;
      5859: goto B5859;
      5863: goto B5863;
      5867: goto B5867;
      5873: goto B5873;
      5875: goto B5875;
      5877: goto B5877;
      5882: goto B5882;
      5884: goto B5884;
      5888: goto B5888;
      5892: goto B5892;
      5894: goto B5894;
      5896: goto B5896;
      5901: goto B5901;
      5902: goto B5902;
      5905: goto B5905;
      5906: goto B5906;
      5907: goto B5907;
      5909: goto B5909;
    else D.Trap('invalid continuation') end;
  B5826:
    PC := 5827;
    D.Enter(12,D.Frame^);
    Exit;
  B5827:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5834); goto B5834 end else begin D.Step(5833); goto B5833 end;
  B5833:
    D.ReturnFrame();
    Exit;
  B5834:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 5840;
    D.Invoke(D.Target(15),25);
    Exit;
  B5840:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 5845;
    D.Invoke(D.Target(15),5);
    Exit;
  B5845:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5852); goto B5852 end else begin D.Step(5847); goto B5847 end;
  B5847:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 5852;
    D.Invoke(D.Target(15),3);
    Exit;
  B5852:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 5859;
    D.Invoke(D.Target(15),13);
    Exit;
  B5859:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 5863;
    D.Invoke(D.Target(5),22);
    Exit;
  B5863:
    v1 := D.Argument();
    v2 := v1 and (4);
    if v2=0 then begin D.Step(5884); goto B5884 end else begin D.Step(5867); goto B5867 end;
  B5867:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 2 and (v2);
    if v3=0 then begin D.Step(5877); goto B5877 end else begin D.Step(5873); goto B5873 end;
  B5873:
    PC := 5875;
    D.Enter(39,D.Frame^);
    Exit;
  B5875:
    begin D.Step(5902); goto B5902 end;
  B5877:
    D.ResultWord(2);
    D.ResultWord(35);
    PC := 5882;
    D.Enter(31,D.Frame^);
    Exit;
  B5882:
    begin D.Step(5902); goto B5902 end;
  B5884:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 5888;
    D.Invoke(D.Target(5),22);
    Exit;
  B5888:
    v1 := D.Argument();
    v2 := v1 and (8);
    if v2=0 then begin D.Step(5896); goto B5896 end else begin D.Step(5892); goto B5892 end;
  B5892:
    PC := 5894;
    D.Enter(34,D.Frame^);
    Exit;
  B5894:
    begin D.Step(5902); goto B5902 end;
  B5896:
    v1 := D.Pool()+425;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 5901;
    D.Enter(1,D.Frame^);
    Exit;
  B5901:
    D.ReturnFrame();
    Exit;
  B5902:
    v1 := D.Words[D.Global(15)];
    if v1=0 then begin D.Step(5909); goto B5909 end else begin D.Step(5905); goto B5905 end;
  B5905:
    PC := 5906;
    D.Enter(14,D.Frame^);
    Exit;
  B5906:
    PC := 5907;
    D.Enter(4,D.Frame^);
    Exit;
  B5907:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 5909;
    D.Enter(7,D.Frame^);
    Exit;
  B5909:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B5910, B5921, B5923, B5927;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5910: goto B5910;
      5921: goto B5921;
      5923: goto B5923;
      5927: goto B5927;
    else D.Trap('invalid continuation') end;
  B5910:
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
    PC := 5921;
    D.Invoke(D.Target(8),5);
    Exit;
  B5921:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5927); goto B5927 end else begin D.Step(5923); goto B5923 end;
  B5923:
    D.Words[D.Global(41)] := 1;
    D.ReturnFrame();
    Exit;
  B5927:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B5932, B5943, B5951, B5959, B5967, B5975, B5983, B5991, B5999, B6007, B6015, B6019, B6025, B6031, B6037, B6047, B6049, B6054, B6056, B6069, B6071, B6072, B6073, B6075, B6081, B6085, B6091, B6095, B6101, B6105, B6111, B6120, B6126, B6130, B6136, B6140, B6146, B6150, B6156, B6160, B6166, B6170, B6176, B6180, B6181, B6183, B6190, B6192, B6199, B6201, B6203, B6210, B6212, B6214, B6221, B6223, B6225, B6229, B6236, B6238, B6245, B6247, B6254, B6256, B6263;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5932: goto B5932;
      5943: goto B5943;
      5951: goto B5951;
      5959: goto B5959;
      5967: goto B5967;
      5975: goto B5975;
      5983: goto B5983;
      5991: goto B5991;
      5999: goto B5999;
      6007: goto B6007;
      6015: goto B6015;
      6019: goto B6019;
      6025: goto B6025;
      6031: goto B6031;
      6037: goto B6037;
      6047: goto B6047;
      6049: goto B6049;
      6054: goto B6054;
      6056: goto B6056;
      6069: goto B6069;
      6071: goto B6071;
      6072: goto B6072;
      6073: goto B6073;
      6075: goto B6075;
      6081: goto B6081;
      6085: goto B6085;
      6091: goto B6091;
      6095: goto B6095;
      6101: goto B6101;
      6105: goto B6105;
      6111: goto B6111;
      6120: goto B6120;
      6126: goto B6126;
      6130: goto B6130;
      6136: goto B6136;
      6140: goto B6140;
      6146: goto B6146;
      6150: goto B6150;
      6156: goto B6156;
      6160: goto B6160;
      6166: goto B6166;
      6170: goto B6170;
      6176: goto B6176;
      6180: goto B6180;
      6181: goto B6181;
      6183: goto B6183;
      6190: goto B6190;
      6192: goto B6192;
      6199: goto B6199;
      6201: goto B6201;
      6203: goto B6203;
      6210: goto B6210;
      6212: goto B6212;
      6214: goto B6214;
      6221: goto B6221;
      6223: goto B6223;
      6225: goto B6225;
      6229: goto B6229;
      6236: goto B6236;
      6238: goto B6238;
      6245: goto B6245;
      6247: goto B6247;
      6254: goto B6254;
      6256: goto B6256;
      6263: goto B6263;
    else D.Trap('invalid continuation') end;
  B5932:
    D.Words[D.Global(41)] := 0;
    v1 := D.Pool()+429;
    v2 := D.Global(31);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 5943;
    D.Enter(42,D.Frame^);
    Exit;
  B5943:
    v1 := D.Pool()+430;
    v2 := D.Global(32);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 5951;
    D.Enter(42,D.Frame^);
    Exit;
  B5951:
    v1 := D.Pool()+431;
    v2 := D.Global(34);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 5959;
    D.Enter(42,D.Frame^);
    Exit;
  B5959:
    v1 := D.Pool()+432;
    v2 := D.Global(36);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 5967;
    D.Enter(42,D.Frame^);
    Exit;
  B5967:
    v1 := D.Pool()+433;
    v2 := D.Global(39);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 5975;
    D.Enter(42,D.Frame^);
    Exit;
  B5975:
    v1 := D.Pool()+434;
    v2 := D.Global(40);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 5983;
    D.Enter(42,D.Frame^);
    Exit;
  B5983:
    v1 := D.Pool()+435;
    v2 := D.Global(33);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 5991;
    D.Enter(42,D.Frame^);
    Exit;
  B5991:
    v1 := D.Pool()+436;
    v2 := D.Global(35);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 5999;
    D.Enter(42,D.Frame^);
    Exit;
  B5999:
    v1 := D.Pool()+437;
    v2 := D.Global(37);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 6007;
    D.Enter(42,D.Frame^);
    Exit;
  B6007:
    v1 := D.Pool()+439;
    v2 := D.Global(38);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 6015;
    D.Enter(42,D.Frame^);
    Exit;
  B6015:
    v1 := D.Words[D.Global(41)];
    if v1=0 then begin D.Step(6183); goto B6183 end else begin D.Step(6019); goto B6019 end;
  B6019:
    v1 := D.Words[D.Global(40)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6071); goto B6071 end else begin D.Step(6025); goto B6025 end;
  B6025:
    v1 := D.Words[D.Global(39)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6071); goto B6071 end else begin D.Step(6031); goto B6031 end;
  B6031:
    v1 := D.Words[D.Global(32)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(6047); goto B6047 end end else begin D.Step(6037); goto B6037 end;
  B6037:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Global(40)];
    v3 := D.Words[D.Global(39)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    v6 := Ord(v1 <> v5);
    D.ResultWord(v6);
    begin D.Step(6047); goto B6047 end;
  B6047:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6054); goto B6054 end end else begin D.Step(6049); goto B6049 end;
  B6049:
    v1 := D.Words[D.Global(40)];
    v2 := D.Words[D.Global(39)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(6054); goto B6054 end;
  B6054:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6071); goto B6071 end else begin D.Step(6056); goto B6056 end;
  B6056:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+441;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6069;
    D.Invoke(D.Target(15),18);
    Exit;
  B6069:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B6071:
    PC := 6072;
    D.Enter(12,D.Frame^);
    Exit;
  B6072:
    PC := 6073;
    D.Enter(4,D.Frame^);
    Exit;
  B6073:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 6075;
    D.Enter(7,D.Frame^);
    Exit;
  B6075:
    v1 := D.Words[D.Global(31)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6085); goto B6085 end else begin D.Step(6081); goto B6081 end;
  B6081:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(31)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    begin D.Step(6085); goto B6085 end;
  B6085:
    v1 := D.Words[D.Global(39)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6095); goto B6095 end else begin D.Step(6091); goto B6091 end;
  B6091:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(39)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(6095); goto B6095 end;
  B6095:
    v1 := D.Words[D.Global(40)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6105); goto B6105 end else begin D.Step(6101); goto B6101 end;
  B6101:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(40)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    begin D.Step(6105); goto B6105 end;
  B6105:
    v1 := D.Words[D.Global(32)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6120); goto B6120 end else begin D.Step(6111); goto B6111 end;
  B6111:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Global(32)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(Int64(v1)+10)] := v5;
    begin D.Step(6120); goto B6120 end;
  B6120:
    v1 := D.Words[D.Global(34)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6130); goto B6130 end else begin D.Step(6126); goto B6126 end;
  B6126:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(34)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    begin D.Step(6130); goto B6130 end;
  B6130:
    v1 := D.Words[D.Global(33)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6140); goto B6140 end else begin D.Step(6136); goto B6136 end;
  B6136:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(33)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(6140); goto B6140 end;
  B6140:
    v1 := D.Words[D.Global(35)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6150); goto B6150 end else begin D.Step(6146); goto B6146 end;
  B6146:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(35)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    begin D.Step(6150); goto B6150 end;
  B6150:
    v1 := D.Words[D.Global(36)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6160); goto B6160 end else begin D.Step(6156); goto B6156 end;
  B6156:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(36)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(6160); goto B6160 end;
  B6160:
    v1 := D.Words[D.Global(37)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6170); goto B6170 end else begin D.Step(6166); goto B6166 end;
  B6166:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(37)];
    D.Words[D.Check(Int64(v1)+13)] := v2;
    begin D.Step(6170); goto B6170 end;
  B6170:
    v1 := D.Words[D.Global(38)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6180); goto B6180 end else begin D.Step(6176); goto B6176 end;
  B6176:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(38)];
    D.Words[D.Check(Int64(v1)+12)] := v2;
    begin D.Step(6180); goto B6180 end;
  B6180:
    PC := 6181;
    D.Enter(14,D.Frame^);
    Exit;
  B6181:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 6183;
    D.Enter(7,D.Frame^);
    Exit;
  B6183:
    D.ResultWord(45);
    D.ResultWord(102);
    PC := 6190;
    D.Invoke(D.Target(8),3);
    Exit;
  B6190:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6199); goto B6199 end end else begin D.Step(6192); goto B6192 end;
  B6192:
    D.ResultWord(45);
    D.ResultWord(70);
    PC := 6199;
    D.Invoke(D.Target(8),3);
    Exit;
  B6199:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6203); goto B6203 end else begin D.Step(6201); goto B6201 end;
  B6201:
    PC := 6203;
    D.Enter(20,D.Frame^);
    Exit;
  B6203:
    D.ResultWord(45);
    D.ResultWord(109);
    PC := 6210;
    D.Invoke(D.Target(8),3);
    Exit;
  B6210:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6214); goto B6214 end else begin D.Step(6212); goto B6212 end;
  B6212:
    PC := 6214;
    D.Enter(17,D.Frame^);
    Exit;
  B6214:
    D.ResultWord(45);
    D.ResultWord(118);
    PC := 6221;
    D.Invoke(D.Target(8),3);
    Exit;
  B6221:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6225); goto B6225 end else begin D.Step(6223); goto B6223 end;
  B6223:
    PC := 6225;
    D.Enter(18,D.Frame^);
    Exit;
  B6225:
    v1 := D.Words[D.Global(41)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6263); goto B6263 end end else begin D.Step(6229); goto B6229 end;
  B6229:
    D.ResultWord(45);
    D.ResultWord(102);
    PC := 6236;
    D.Invoke(D.Target(8),3);
    Exit;
  B6236:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6263); goto B6263 end end else begin D.Step(6238); goto B6238 end;
  B6238:
    D.ResultWord(45);
    D.ResultWord(70);
    PC := 6245;
    D.Invoke(D.Target(8),3);
    Exit;
  B6245:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6263); goto B6263 end end else begin D.Step(6247); goto B6247 end;
  B6247:
    D.ResultWord(45);
    D.ResultWord(109);
    PC := 6254;
    D.Invoke(D.Target(8),3);
    Exit;
  B6254:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(6263); goto B6263 end end else begin D.Step(6256); goto B6256 end;
  B6256:
    D.ResultWord(45);
    D.ResultWord(118);
    PC := 6263;
    D.Invoke(D.Target(8),3);
    Exit;
  B6263:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B6264, B6270, B6275, B6280, B6287, B6300, B6313, B6326, B6339, B6352, B6365, B6368, B6373, B6379, B6384;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6264: goto B6264;
      6270: goto B6270;
      6275: goto B6275;
      6280: goto B6280;
      6287: goto B6287;
      6300: goto B6300;
      6313: goto B6313;
      6326: goto B6326;
      6339: goto B6339;
      6352: goto B6352;
      6365: goto B6365;
      6368: goto B6368;
      6373: goto B6373;
      6379: goto B6379;
      6384: goto B6384;
    else D.Trap('invalid continuation') end;
  B6264:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 6270;
    D.Invoke(D.Target(15),25);
    Exit;
  B6270:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 6275;
    D.Invoke(D.Target(15),3);
    Exit;
  B6275:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 6280;
    D.Invoke(D.Target(15),9);
    Exit;
  B6280:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 6287;
    D.Invoke(D.Target(15),13);
    Exit;
  B6287:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+449;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(107);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6300;
    D.Invoke(D.Target(15),18);
    Exit;
  B6300:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+476;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(126);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6313;
    D.Invoke(D.Target(15),18);
    Exit;
  B6313:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+508;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(190);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6326;
    D.Invoke(D.Target(15),18);
    Exit;
  B6326:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+556;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(229);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6339;
    D.Invoke(D.Target(15),18);
    Exit;
  B6339:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+614;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(175);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6352;
    D.Invoke(D.Target(15),18);
    Exit;
  B6352:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+658;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(55);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6365;
    D.Invoke(D.Target(15),18);
    Exit;
  B6365:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(6384); goto B6384 end else begin D.Step(6368); goto B6368 end;
  B6368:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 6373;
    D.Invoke(D.Target(11),1);
    Exit;
  B6373:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(6384); goto B6384 end else begin D.Step(6379); goto B6379 end;
  B6379:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 6384;
    D.Invoke(D.Target(15),4);
    Exit;
  B6384:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B6385, B6387;
  begin
    case PC of
      6385: goto B6385;
      6387: goto B6387;
    else D.Trap('invalid continuation') end;
  B6385:
    PC := 6387;
    D.Enter(16,D.Frame^);
    Exit;
  B6387:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B6388, B6397, B6402, B6408, B6414, B6419, B6426, B6434, B6440, B6446, B6451, B6459, B6467, B6473, B6479, B6484, B6492, B6500, B6506, B6512, B6517, B6524, B6532, B6538, B6544;
  var v1: LongInt;
  begin
    case PC of
      6388: goto B6388;
      6397: goto B6397;
      6402: goto B6402;
      6408: goto B6408;
      6414: goto B6414;
      6419: goto B6419;
      6426: goto B6426;
      6434: goto B6434;
      6440: goto B6440;
      6446: goto B6446;
      6451: goto B6451;
      6459: goto B6459;
      6467: goto B6467;
      6473: goto B6473;
      6479: goto B6479;
      6484: goto B6484;
      6492: goto B6492;
      6500: goto B6500;
      6506: goto B6506;
      6512: goto B6512;
      6517: goto B6517;
      6524: goto B6524;
      6532: goto B6532;
      6538: goto B6538;
      6544: goto B6544;
    else D.Trap('invalid continuation') end;
  B6388:
    v1 := D.ExternalWord(D.Target(15),7);
    D.Words[D.Global(17)] := v1;
    D.ResultWord(v1);
    PC := 6397;
    D.Invoke(D.Target(15),3);
    Exit;
  B6397:
    v1 := D.Global(22);
    D.ResultWord(v1);
    PC := 6402;
    D.Invoke(D.Target(15),1);
    Exit;
  B6402:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 6408;
    D.Invoke(D.Target(15),29);
    Exit;
  B6408:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 6414;
    D.Invoke(D.Target(15),28);
    Exit;
  B6414:
    v1 := D.Global(21);
    D.ResultWord(v1);
    PC := 6419;
    D.Invoke(D.Target(15),1);
    Exit;
  B6419:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(0);
    PC := 6426;
    D.Invoke(D.Target(15),7);
    Exit;
  B6426:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(75);
    D.ResultWord(13);
    PC := 6434;
    D.Invoke(D.Target(15),8);
    Exit;
  B6434:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 6440;
    D.Invoke(D.Target(15),29);
    Exit;
  B6440:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 6446;
    D.Invoke(D.Target(15),28);
    Exit;
  B6446:
    v1 := D.Global(18);
    D.ResultWord(v1);
    PC := 6451;
    D.Invoke(D.Target(15),1);
    Exit;
  B6451:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(30);
    PC := 6459;
    D.Invoke(D.Target(15),7);
    Exit;
  B6459:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(40);
    D.ResultWord(5);
    PC := 6467;
    D.Invoke(D.Target(15),8);
    Exit;
  B6467:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 6473;
    D.Invoke(D.Target(15),29);
    Exit;
  B6473:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 6479;
    D.Invoke(D.Target(15),28);
    Exit;
  B6479:
    v1 := D.Global(19);
    D.ResultWord(v1);
    PC := 6484;
    D.Invoke(D.Target(15),1);
    Exit;
  B6484:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(20);
    PC := 6492;
    D.Invoke(D.Target(15),7);
    Exit;
  B6492:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(5);
    PC := 6500;
    D.Invoke(D.Target(15),8);
    Exit;
  B6500:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 6506;
    D.Invoke(D.Target(15),29);
    Exit;
  B6506:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 6512;
    D.Invoke(D.Target(15),28);
    Exit;
  B6512:
    v1 := D.Global(20);
    D.ResultWord(v1);
    PC := 6517;
    D.Invoke(D.Target(15),1);
    Exit;
  B6517:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(10);
    PC := 6524;
    D.Invoke(D.Target(15),7);
    Exit;
  B6524:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(7);
    PC := 6532;
    D.Invoke(D.Target(15),8);
    Exit;
  B6532:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 6538;
    D.Invoke(D.Target(15),29);
    Exit;
  B6538:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 6544;
    D.Invoke(D.Target(15),28);
    Exit;
  B6544:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B6545, B6569, B6595, B6621, B6647, B6673, B6699, B6725, B6751, B6777, B6803, B6829, B6838, B6845, B6852;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6545: goto B6545;
      6569: goto B6569;
      6595: goto B6595;
      6621: goto B6621;
      6647: goto B6647;
      6673: goto B6673;
      6699: goto B6699;
      6725: goto B6725;
      6751: goto B6751;
      6777: goto B6777;
      6803: goto B6803;
      6829: goto B6829;
      6838: goto B6838;
      6845: goto B6845;
      6852: goto B6852;
    else D.Trap('invalid continuation') end;
  B6545:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.Words[D.Check(Int64(v1)+2)] := 120;
    v3 := D.Pool()+672;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6569;
    D.Invoke(D.Target(17),8);
    Exit;
  B6569:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 112;
    v3 := D.Pool()+678;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6595;
    D.Invoke(D.Target(17),8);
    Exit;
  B6595:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 2;
    D.Words[D.Check(Int64(v1)+2)] := 102;
    v3 := D.Pool()+684;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6621;
    D.Invoke(D.Target(17),8);
    Exit;
  B6621:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 3;
    D.Words[D.Check(Int64(v1)+2)] := 108;
    v3 := D.Pool()+691;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6647;
    D.Invoke(D.Target(17),8);
    Exit;
  B6647:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 4;
    D.Words[D.Check(Int64(v1)+2)] := 100;
    v3 := D.Pool()+698;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6673;
    D.Invoke(D.Target(17),8);
    Exit;
  B6673:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 5;
    D.Words[D.Check(Int64(v1)+2)] := 104;
    v3 := D.Pool()+704;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6699;
    D.Invoke(D.Target(17),8);
    Exit;
  B6699:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 6;
    D.Words[D.Check(Int64(v1)+2)] := 118;
    v3 := D.Pool()+710;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6725;
    D.Invoke(D.Target(17),8);
    Exit;
  B6725:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 7;
    D.Words[D.Check(Int64(v1)+2)] := 115;
    v3 := D.Pool()+718;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6751;
    D.Invoke(D.Target(17),8);
    Exit;
  B6751:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 8;
    D.Words[D.Check(Int64(v1)+2)] := 114;
    v3 := D.Pool()+725;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6777;
    D.Invoke(D.Target(17),8);
    Exit;
  B6777:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 9;
    D.Words[D.Check(Int64(v1)+2)] := 101;
    v3 := D.Pool()+733;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6803;
    D.Invoke(D.Target(17),8);
    Exit;
  B6803:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 10;
    D.Words[D.Check(Int64(v1)+2)] := 116;
    v3 := D.Pool()+739;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6829;
    D.Invoke(D.Target(17),8);
    Exit;
  B6829:
    D.Release(3);
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(131);
    PC := 6838;
    D.Invoke(D.Target(17),2);
    Exit;
  B6838:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(130);
    PC := 6845;
    D.Invoke(D.Target(17),2);
    Exit;
  B6845:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 6852;
    D.Invoke(D.Target(17),2);
    Exit;
  B6852:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B6853, B6876, B6901, B6926, B6951, B6976, B7001, B7026, B7051, B7060, B7067, B7074;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6853: goto B6853;
      6876: goto B6876;
      6901: goto B6901;
      6926: goto B6926;
      6951: goto B6951;
      6976: goto B6976;
      7001: goto B7001;
      7026: goto B7026;
      7051: goto B7051;
      7060: goto B7060;
      7067: goto B7067;
      7074: goto B7074;
    else D.Trap('invalid continuation') end;
  B6853:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(27)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.Words[D.Check(Int64(v1)+2)] := 118;
    v3 := D.Pool()+748;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6876;
    D.Invoke(D.Target(17),8);
    Exit;
  B6876:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(27)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 98;
    v3 := D.Pool()+750;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6901;
    D.Invoke(D.Target(17),8);
    Exit;
  B6901:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(27)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 2;
    D.Words[D.Check(Int64(v1)+2)] := 102;
    v3 := D.Pool()+752;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6926;
    D.Invoke(D.Target(17),8);
    Exit;
  B6926:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(27)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 3;
    D.Words[D.Check(Int64(v1)+2)] := 108;
    v3 := D.Pool()+753;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6951;
    D.Invoke(D.Target(17),8);
    Exit;
  B6951:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(27)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 4;
    D.Words[D.Check(Int64(v1)+2)] := 100;
    v3 := D.Pool()+755;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6976;
    D.Invoke(D.Target(17),8);
    Exit;
  B6976:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(27)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 5;
    D.Words[D.Check(Int64(v1)+2)] := 104;
    v3 := D.Pool()+756;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7001;
    D.Invoke(D.Target(17),8);
    Exit;
  B7001:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(27)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 6;
    D.Words[D.Check(Int64(v1)+2)] := 112;
    v3 := D.Pool()+757;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7026;
    D.Invoke(D.Target(17),8);
    Exit;
  B7026:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(27)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 7;
    D.Words[D.Check(Int64(v1)+2)] := 115;
    v3 := D.Pool()+758;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7051;
    D.Invoke(D.Target(17),8);
    Exit;
  B7051:
    D.Release(3);
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ResultWord(131);
    PC := 7060;
    D.Invoke(D.Target(17),2);
    Exit;
  B7060:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ResultWord(130);
    PC := 7067;
    D.Invoke(D.Target(17),2);
    Exit;
  B7067:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 7074;
    D.Invoke(D.Target(17),2);
    Exit;
  B7074:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B7075, B7098, B7123, B7148, B7157;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7075: goto B7075;
      7098: goto B7098;
      7123: goto B7123;
      7148: goto B7148;
      7157: goto B7157;
    else D.Trap('invalid continuation') end;
  B7075:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(29)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.Words[D.Check(Int64(v1)+2)] := 110;
    v3 := D.Pool()+760;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7098;
    D.Invoke(D.Target(17),8);
    Exit;
  B7098:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(29)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 111;
    v3 := D.Pool()+761;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7123;
    D.Invoke(D.Target(17),8);
    Exit;
  B7123:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(29)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 2;
    D.Words[D.Check(Int64(v1)+2)] := 101;
    v3 := D.Pool()+762;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7148;
    D.Invoke(D.Target(17),8);
    Exit;
  B7148:
    D.Release(3);
    v1 := D.Words[D.Global(29)];
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 7157;
    D.Invoke(D.Target(17),2);
    Exit;
  B7157:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B7158, B7181, B7206, B7231, B7256, B7265;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7158: goto B7158;
      7181: goto B7181;
      7206: goto B7206;
      7231: goto B7231;
      7256: goto B7256;
      7265: goto B7265;
    else D.Trap('invalid continuation') end;
  B7158:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(30)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.Words[D.Check(Int64(v1)+2)] := 48;
    v3 := D.Pool()+764;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7181;
    D.Invoke(D.Target(17),8);
    Exit;
  B7181:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(30)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 49;
    v3 := D.Pool()+765;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7206;
    D.Invoke(D.Target(17),8);
    Exit;
  B7206:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(30)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 2;
    D.Words[D.Check(Int64(v1)+2)] := 53;
    v3 := D.Pool()+766;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7231;
    D.Invoke(D.Target(17),8);
    Exit;
  B7231:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(30)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 3;
    D.Words[D.Check(Int64(v1)+2)] := 50;
    v3 := D.Pool()+767;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7256;
    D.Invoke(D.Target(17),8);
    Exit;
  B7256:
    D.Release(3);
    v1 := D.Words[D.Global(30)];
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 7265;
    D.Invoke(D.Target(17),2);
    Exit;
  B7265:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B7266, B7279, B7285, B7290, B7299, B7301, B7306, B7320, B7327, B7333, B7337, B7360, B7367, B7372, B7402, B7423, B7426, B7431, B7433, B7437;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      7266: goto B7266;
      7279: goto B7279;
      7285: goto B7285;
      7290: goto B7290;
      7299: goto B7299;
      7301: goto B7301;
      7306: goto B7306;
      7320: goto B7320;
      7327: goto B7327;
      7333: goto B7333;
      7337: goto B7337;
      7360: goto B7360;
      7367: goto B7367;
      7372: goto B7372;
      7402: goto B7402;
      7423: goto B7423;
      7426: goto B7426;
      7431: goto B7431;
      7433: goto B7433;
      7437: goto B7437;
    else D.Trap('invalid continuation') end;
  B7266:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Global(24);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 7279;
    D.Invoke(D.Target(17),20);
    Exit;
  B7279:
    v1 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 7285;
    D.Invoke(D.Target(17),4);
    Exit;
  B7285:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7290;
    D.Invoke(D.Target(5),64);
    Exit;
  B7290:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(v3);
    PC := 7299;
    D.Invoke(D.Target(5),65);
    Exit;
  B7299:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7433); goto B7433 end else begin D.Step(7301); goto B7301 end;
  B7301:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(7290); goto B7290 end else begin D.Step(7306); goto B7306 end;
  B7306:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+4);
    v3 := D.Words[D.Global(3)];
    v4 := D.Pool()+768;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 7320;
    D.Invoke(D.Target(5),46);
    Exit;
  B7320:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(7426); goto B7426 end else begin D.Step(7327); goto B7327 end;
  B7327:
    D.ResultWord(12);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 7333;
    D.Invoke(D.Target(5),22);
    Exit;
  B7333:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    if v4=0 then begin D.Step(7426); goto B7426 end else begin D.Step(7337); goto B7337 end;
  B7337:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) + (1));
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.SaveValues();
    v7 := D.Words[D.Global(3)];
    D.ResultWord(v7);
    D.ResultWord(63);
    PC := 7360;
    D.Invoke(D.Target(9),1);
    Exit;
  B7360:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 7367;
    D.Invoke(D.Target(1),3);
    Exit;
  B7367:
    v1 := D.ExternalWord(D.Target(1),2);
    if v1=0 then begin D.Step(7426); goto B7426 end else begin D.Step(7372); goto B7372 end;
  B7372:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(3);
    v3 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 32;
    v5 := D.Pool()+769;
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 7402;
    D.Invoke(D.Target(17),8);
    Exit;
  B7402:
    D.Release(4);
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    v7 := D.Words[D.Global(3)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(63);
    PC := 7423;
    D.Invoke(D.Target(9),3);
    Exit;
  B7423:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(7426); goto B7426 end;
  B7426:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 7431;
    D.Invoke(D.Target(5),3);
    Exit;
  B7431:
    begin D.Step(7290); goto B7290 end;
  B7433:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 7437;
    D.Invoke(D.Target(5),67);
    Exit;
  B7437:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B7438, B7462, B7488, B7514, B7539, B7564, B7589;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7438: goto B7438;
      7462: goto B7462;
      7488: goto B7488;
      7514: goto B7514;
      7539: goto B7539;
      7564: goto B7564;
      7589: goto B7589;
    else D.Trap('invalid continuation') end;
  B7438:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.Words[D.Check(Int64(v1)+2)] := 48;
    v3 := D.Pool()+770;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7462;
    D.Invoke(D.Target(17),8);
    Exit;
  B7462:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 48;
    v3 := D.Pool()+777;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7488;
    D.Invoke(D.Target(17),8);
    Exit;
  B7488:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 2;
    D.Words[D.Check(Int64(v1)+2)] := 48;
    v3 := D.Pool()+785;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7514;
    D.Invoke(D.Target(17),8);
    Exit;
  B7514:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 3;
    D.Words[D.Check(Int64(v1)+2)] := 48;
    v3 := D.Pool()+793;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7539;
    D.Invoke(D.Target(17),8);
    Exit;
  B7539:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 4;
    D.Words[D.Check(Int64(v1)+2)] := 48;
    v3 := D.Pool()+797;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7564;
    D.Invoke(D.Target(17),8);
    Exit;
  B7564:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 5;
    D.Words[D.Check(Int64(v1)+2)] := 79;
    v3 := D.Pool()+801;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7589;
    D.Invoke(D.Target(17),8);
    Exit;
  B7589:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B7592, B7599, B7605, B7628, B7653, B7678, B7703, B7728, B7753, B7778, B7803, B7828, B7853, B7862, B7864, B7871, B7877, B7900, B7925, B7935, B7941, B7943, B7950, B7956, B7958, B7965, B7971, B7973, B7980, B7986, B7988, B7996, B8002, B8004;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      7592: goto B7592;
      7599: goto B7599;
      7605: goto B7605;
      7628: goto B7628;
      7653: goto B7653;
      7678: goto B7678;
      7703: goto B7703;
      7728: goto B7728;
      7753: goto B7753;
      7778: goto B7778;
      7803: goto B7803;
      7828: goto B7828;
      7853: goto B7853;
      7862: goto B7862;
      7864: goto B7864;
      7871: goto B7871;
      7877: goto B7877;
      7900: goto B7900;
      7925: goto B7925;
      7935: goto B7935;
      7941: goto B7941;
      7943: goto B7943;
      7950: goto B7950;
      7956: goto B7956;
      7958: goto B7958;
      7965: goto B7965;
      7971: goto B7971;
      7973: goto B7973;
      7980: goto B7980;
      7986: goto B7986;
      7988: goto B7988;
      7996: goto B7996;
      8002: goto B8002;
      8004: goto B8004;
    else D.Trap('invalid continuation') end;
  B7592:
    v1 := D.Global(23);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(7);
    PC := 7599;
    D.Invoke(D.Target(17),20);
    Exit;
  B7599:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 7605;
    D.Invoke(D.Target(17),4);
    Exit;
  B7605:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.Words[D.Check(Int64(v1)+2)] := 104;
    v3 := D.Pool()+803;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7628;
    D.Invoke(D.Target(17),8);
    Exit;
  B7628:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 102;
    v3 := D.Pool()+805;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7653;
    D.Invoke(D.Target(17),8);
    Exit;
  B7653:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 2;
    D.Words[D.Check(Int64(v1)+2)] := 116;
    v3 := D.Pool()+807;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7678;
    D.Invoke(D.Target(17),8);
    Exit;
  B7678:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 3;
    D.Words[D.Check(Int64(v1)+2)] := 115;
    v3 := D.Pool()+809;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7703;
    D.Invoke(D.Target(17),8);
    Exit;
  B7703:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 4;
    D.Words[D.Check(Int64(v1)+2)] := 108;
    v3 := D.Pool()+811;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7728;
    D.Invoke(D.Target(17),8);
    Exit;
  B7728:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 5;
    D.Words[D.Check(Int64(v1)+2)] := 112;
    v3 := D.Pool()+813;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7753;
    D.Invoke(D.Target(17),8);
    Exit;
  B7753:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 6;
    D.Words[D.Check(Int64(v1)+2)] := 118;
    v3 := D.Pool()+815;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7778;
    D.Invoke(D.Target(17),8);
    Exit;
  B7778:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 7;
    D.Words[D.Check(Int64(v1)+2)] := 109;
    v3 := D.Pool()+817;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7803;
    D.Invoke(D.Target(17),8);
    Exit;
  B7803:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 8;
    D.Words[D.Check(Int64(v1)+2)] := 101;
    v3 := D.Pool()+819;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7828;
    D.Invoke(D.Target(17),8);
    Exit;
  B7828:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 9;
    D.Words[D.Check(Int64(v1)+2)] := 100;
    v3 := D.Pool()+821;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7853;
    D.Invoke(D.Target(17),8);
    Exit;
  B7853:
    D.Release(3);
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(129);
    PC := 7862;
    D.Invoke(D.Target(17),2);
    Exit;
  B7862:
    PC := 7864;
    D.Enter(50,D.Frame^);
    Exit;
  B7864:
    v1 := D.Global(25);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(5);
    PC := 7871;
    D.Invoke(D.Target(17),20);
    Exit;
  B7871:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 7877;
    D.Invoke(D.Target(17),4);
    Exit;
  B7877:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    D.Words[D.Check(Int64(v1)+2)] := 116;
    v3 := D.Pool()+823;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7900;
    D.Invoke(D.Target(17),8);
    Exit;
  B7900:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 102;
    v3 := D.Pool()+824;
    v4 := -(1);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 7925;
    D.Invoke(D.Target(17),8);
    Exit;
  B7925:
    D.Release(3);
    v1 := D.Global(26);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(34);
    PC := 7935;
    D.Invoke(D.Target(17),20);
    Exit;
  B7935:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 7941;
    D.Invoke(D.Target(17),4);
    Exit;
  B7941:
    PC := 7943;
    D.Enter(46,D.Frame^);
    Exit;
  B7943:
    v1 := D.Global(27);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(5);
    PC := 7950;
    D.Invoke(D.Target(17),20);
    Exit;
  B7950:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 7956;
    D.Invoke(D.Target(17),4);
    Exit;
  B7956:
    PC := 7958;
    D.Enter(47,D.Frame^);
    Exit;
  B7958:
    v1 := D.Global(29);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 7965;
    D.Invoke(D.Target(17),20);
    Exit;
  B7965:
    v1 := D.Words[D.Global(29)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 7971;
    D.Invoke(D.Target(17),4);
    Exit;
  B7971:
    PC := 7973;
    D.Enter(48,D.Frame^);
    Exit;
  B7973:
    v1 := D.Global(30);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 7980;
    D.Invoke(D.Target(17),20);
    Exit;
  B7980:
    v1 := D.Words[D.Global(30)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 7986;
    D.Invoke(D.Target(17),4);
    Exit;
  B7986:
    PC := 7988;
    D.Enter(49,D.Frame^);
    Exit;
  B7988:
    v1 := D.Global(28);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(30);
    PC := 7996;
    D.Invoke(D.Target(17),20);
    Exit;
  B7996:
    v1 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 8002;
    D.Invoke(D.Target(17),4);
    Exit;
  B8002:
    PC := 8004;
    D.Enter(51,D.Frame^);
    Exit;
  B8004:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B8005, B8010, B8018, B8023, B8031, B8043, B8049, B8056, B8061, B8062, B8064, B8069, B8075, B8080, B8081, B8087;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      8005: goto B8005;
      8010: goto B8010;
      8018: goto B8018;
      8023: goto B8023;
      8031: goto B8031;
      8043: goto B8043;
      8049: goto B8049;
      8056: goto B8056;
      8061: goto B8061;
      8062: goto B8062;
      8064: goto B8064;
      8069: goto B8069;
      8075: goto B8075;
      8080: goto B8080;
      8081: goto B8081;
      8087: goto B8087;
    else D.Trap('invalid continuation') end;
  B8005:
    v1 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    PC := 8010;
    D.Invoke(D.Target(17),12);
    Exit;
  B8010:
    v1 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(73);
    PC := 8018;
    D.Invoke(D.Target(17),16);
    Exit;
  B8018:
    v1 := D.ExternalWord(D.Target(17),2);
    if v1=0 then begin D.Step(8081); goto B8081 end else begin D.Step(8023); goto B8023 end;
  B8023:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(24)];
    D.ResultWord(v2);
    PC := 8031;
    D.Invoke(D.Target(17),17);
    Exit;
  B8031:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 8043;
    D.Enter(8,D.Frame^);
    Exit;
  B8043:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 8049;
    D.Invoke(D.Target(15),25);
    Exit;
  B8049:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 8056;
    D.Invoke(D.Target(15),13);
    Exit;
  B8056:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 8061;
    D.Invoke(D.Target(15),3);
    Exit;
  B8061:
    PC := 8062;
    D.Enter(4,D.Frame^);
    Exit;
  B8062:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 8064;
    D.Enter(7,D.Frame^);
    Exit;
  B8064:
    v1 := D.Global(13);
    D.ResultWord(v1);
    PC := 8069;
    D.Invoke(D.Target(11),1);
    Exit;
  B8069:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(8087); goto B8087 end else begin D.Step(8075); goto B8075 end;
  B8075:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 8080;
    D.Invoke(D.Target(15),4);
    Exit;
  B8080:
    D.ReturnFrame();
    Exit;
  B8081:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+826;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(8087); goto B8087 end;
  B8087:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B8088, B8097, B8103, B8105, B8111, B8116, B8124, B8129, B8134, B8139, B8142, B8145, B8148, B8152;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8088: goto B8088;
      8097: goto B8097;
      8103: goto B8103;
      8105: goto B8105;
      8111: goto B8111;
      8116: goto B8116;
      8124: goto B8124;
      8129: goto B8129;
      8134: goto B8134;
      8139: goto B8139;
      8142: goto B8142;
      8145: goto B8145;
      8148: goto B8148;
      8152: goto B8152;
    else D.Trap('invalid continuation') end;
  B8088:
    D.Reserve(1);
    v1 := D.Pool()+827;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(7)];
    if v2=0 then begin D.Step(8105); goto B8105 end else begin D.Step(8097); goto B8097 end;
  B8097:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 8103;
    D.Invoke(D.Target(17),15);
    Exit;
  B8103:
    begin D.Step(8111); goto B8111 end;
  B8105:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 8111;
    D.Invoke(D.Target(17),15);
    Exit;
  B8111:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 8116;
    D.Invoke(D.Target(17),12);
    Exit;
  B8116:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(20);
    PC := 8124;
    D.Invoke(D.Target(17),16);
    Exit;
  B8124:
    v1 := D.ExternalWord(D.Target(17),2);
    if v1=0 then begin D.Step(8152); goto B8152 end else begin D.Step(8129); goto B8129 end;
  B8129:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 8134;
    D.Invoke(D.Target(17),17);
    Exit;
  B8134:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(8148); goto B8148 end else begin D.Step(8139); goto B8139 end;
  B8139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8142:
    D.Words[D.Global(7)] := 1;
    D.ReturnFrame();
    Exit;
  B8145:
    D.Words[D.Global(7)] := 0;
    D.ReturnFrame();
    Exit;
  B8148:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B8152:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B8153, B8166, B8171, B8176, B8182, B8183, B8188, B8193, B8196, B8198, B8200, B8202, B8204, B8205, B8207, B8209, B8211, B8212, B8214, B8216, B8218, B8220, B8222, B8224, B8226, B8228, B8230, B8232, B8234, B8238;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      8153: goto B8153;
      8166: goto B8166;
      8171: goto B8171;
      8176: goto B8176;
      8182: goto B8182;
      8183: goto B8183;
      8188: goto B8188;
      8193: goto B8193;
      8196: goto B8196;
      8198: goto B8198;
      8200: goto B8200;
      8202: goto B8202;
      8204: goto B8204;
      8205: goto B8205;
      8207: goto B8207;
      8209: goto B8209;
      8211: goto B8211;
      8212: goto B8212;
      8214: goto B8214;
      8216: goto B8216;
      8218: goto B8218;
      8220: goto B8220;
      8222: goto B8222;
      8224: goto B8224;
      8226: goto B8226;
      8228: goto B8228;
      8230: goto B8230;
      8232: goto B8232;
      8234: goto B8234;
      8238: goto B8238;
    else D.Trap('invalid continuation') end;
  B8153:
    D.Reserve(1);
    v1 := D.Pool()+829;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(23)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 8166;
    D.Invoke(D.Target(17),9);
    Exit;
  B8166:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 8171;
    D.Invoke(D.Target(17),12);
    Exit;
  B8171:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 8176;
    D.Invoke(D.Target(17),14);
    Exit;
  B8176:
    v1 := D.ExternalWord(D.Target(17),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8183); goto B8183 end else begin D.Step(8182); goto B8182 end;
  B8182:
    D.ReturnFrame();
    Exit;
  B8183:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 8188;
    D.Invoke(D.Target(17),17);
    Exit;
  B8188:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=9));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(8234); goto B8234 end else begin D.Step(8193); goto B8193 end;
  B8193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8196:
    PC := 8198;
    D.Enter(43,D.Frame^);
    Exit;
  B8198:
    begin D.Step(8166); goto B8166 end;
  B8200:
    PC := 8202;
    D.Enter(20,D.Frame^);
    Exit;
  B8202:
    begin D.Step(8166); goto B8166 end;
  B8204:
    PC := 8205;
    D.Enter(2,D.Frame^);
    Exit;
  B8205:
    begin D.Step(8166); goto B8166 end;
  B8207:
    PC := 8209;
    D.Enter(54,D.Frame^);
    Exit;
  B8209:
    begin D.Step(8166); goto B8166 end;
  B8211:
    PC := 8212;
    D.Enter(9,D.Frame^);
    Exit;
  B8212:
    begin D.Step(8166); goto B8166 end;
  B8214:
    PC := 8216;
    D.Enter(26,D.Frame^);
    Exit;
  B8216:
    begin D.Step(8166); goto B8166 end;
  B8218:
    PC := 8220;
    D.Enter(18,D.Frame^);
    Exit;
  B8220:
    begin D.Step(8166); goto B8166 end;
  B8222:
    PC := 8224;
    D.Enter(17,D.Frame^);
    Exit;
  B8224:
    begin D.Step(8166); goto B8166 end;
  B8226:
    PC := 8228;
    D.Enter(40,D.Frame^);
    Exit;
  B8228:
    begin D.Step(8166); goto B8166 end;
  B8230:
    PC := 8232;
    D.Enter(53,D.Frame^);
    Exit;
  B8232:
    begin D.Step(8166); goto B8166 end;
  B8234:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B8238:
    begin D.Step(8166); goto B8166 end;
  end;
  procedure Routine0;
  label B8240, B8292, B8302, B8309, B8315, B8326, B8332, B8334, B8336, B8342, B8349, B8351, B8353, B8356, B8357, B8364, B8366, B8367, B8370, B8377, B8379, B8380, B8383, B8390, B8392, B8394, B8397, B8404, B8411, B8416, B8418, B8420, B8444, B8448, B8455, B8458, B8460, B8463, B8467;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      8240: goto B8240;
      8292: goto B8292;
      8302: goto B8302;
      8309: goto B8309;
      8315: goto B8315;
      8326: goto B8326;
      8332: goto B8332;
      8334: goto B8334;
      8336: goto B8336;
      8342: goto B8342;
      8349: goto B8349;
      8351: goto B8351;
      8353: goto B8353;
      8356: goto B8356;
      8357: goto B8357;
      8364: goto B8364;
      8366: goto B8366;
      8367: goto B8367;
      8370: goto B8370;
      8377: goto B8377;
      8379: goto B8379;
      8380: goto B8380;
      8383: goto B8383;
      8390: goto B8390;
      8392: goto B8392;
      8394: goto B8394;
      8397: goto B8397;
      8404: goto B8404;
      8411: goto B8411;
      8416: goto B8416;
      8418: goto B8418;
      8420: goto B8420;
      8444: goto B8444;
      8448: goto B8448;
      8455: goto B8455;
      8458: goto B8458;
      8460: goto B8460;
      8463: goto B8463;
      8467: goto B8467;
    else D.Trap('invalid continuation') end;
  B8240:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(19)] := 2147483520;
    D.Words[D.Global(20)] := 2147483520;
    D.Words[D.Global(21)] := 2147483520;
    D.Words[D.Global(22)] := 2147483520;
    D.Words[D.Global(23)] := 2147483520;
    D.Words[D.Global(24)] := 2147483520;
    D.Words[D.Global(25)] := 2147483520;
    D.Words[D.Global(26)] := 2147483520;
    D.Words[D.Global(27)] := 2147483520;
    D.Words[D.Global(28)] := 2147483520;
    D.Words[D.Global(29)] := 2147483520;
    D.Words[D.Global(30)] := 2147483520;
    D.Words[D.Global(14)] := 0;
    v1 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Global(2)] := v1;
    begin D.Step(8292); goto B8292 end;
  B8292:
    v1 := -(1);
    D.Words[D.Global(44)] := v1;
    v2 := D.Global(4);
    v3 := D.Pool()+839;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    begin D.Step(8302); goto B8302 end;
  B8302:
    v1 := D.Pool()+841;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 8309;
    D.Invoke(D.Target(5),1);
    Exit;
  B8309:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8332); goto B8332 end else begin D.Step(8315); goto B8315 end;
  B8315:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+842;
    D.ForwardWords(v1,v2,2);
    v3 := D.Pool()+844;
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 8326;
    D.Enter(3,D.Frame^);
    Exit;
  B8326:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B8332:
    PC := 8334;
    D.Enter(45,D.Frame^);
    Exit;
  B8334:
    PC := 8336;
    D.Enter(52,D.Frame^);
    Exit;
  B8336:
    v1 := D.Token(0,44);
    D.ResultWord(v1);
    PC := 8342;
    D.Invoke(D.Target(7),6);
    Exit;
  B8342:
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 8349;
    D.Invoke(D.Target(8),3);
    Exit;
  B8349:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8356); goto B8356 end else begin D.Step(8351); goto B8351 end;
  B8351:
    PC := 8353;
    D.Enter(43,D.Frame^);
    Exit;
  B8353:
    D.Finished^ := True;
    Exit;
  B8356:
    PC := 8357;
    D.Enter(4,D.Frame^);
    Exit;
  B8357:
    D.ResultWord(45);
    D.ResultWord(116);
    PC := 8364;
    D.Invoke(D.Target(8),3);
    Exit;
  B8364:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8370); goto B8370 end else begin D.Step(8366); goto B8366 end;
  B8366:
    PC := 8367;
    D.Enter(2,D.Frame^);
    Exit;
  B8367:
    D.Finished^ := True;
    Exit;
  B8370:
    D.ResultWord(45);
    D.ResultWord(108);
    PC := 8377;
    D.Invoke(D.Target(8),3);
    Exit;
  B8377:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8383); goto B8383 end else begin D.Step(8379); goto B8379 end;
  B8379:
    PC := 8380;
    D.Enter(9,D.Frame^);
    Exit;
  B8380:
    D.Finished^ := True;
    Exit;
  B8383:
    D.ResultWord(45);
    D.ResultWord(112);
    PC := 8390;
    D.Invoke(D.Target(8),3);
    Exit;
  B8390:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8397); goto B8397 end else begin D.Step(8392); goto B8392 end;
  B8392:
    PC := 8394;
    D.Enter(26,D.Frame^);
    Exit;
  B8394:
    D.Finished^ := True;
    Exit;
  B8397:
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(8420); goto B8420 end else begin D.Step(8404); goto B8404 end;
  B8404:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 8411;
    D.Invoke(D.Target(17),9);
    Exit;
  B8411:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 8416;
    D.Invoke(D.Target(17),12);
    Exit;
  B8416:
    PC := 8418;
    D.Enter(53,D.Frame^);
    Exit;
  B8418:
    begin D.Step(8444); goto B8444 end;
  B8420:
    v1 := D.Words[D.Global(3)];
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    if (v7<0) or (v7>63) then D.Trap('range');
    v8 := LongInt(Int64(v7) + (4));
    v9 := SarLongInt(v8,2 and 31);
    D.ForwardWords(v1,v6,v9);
    begin D.Step(8444); goto B8444 end;
  B8444:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 8448;
    D.Enter(8,D.Frame^);
    Exit;
  B8448:
    D.ResultWord(45);
    D.ResultWord(115);
    PC := 8455;
    D.Invoke(D.Target(8),3);
    Exit;
  B8455:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    PC := 8458;
    D.Enter(41,D.Frame^);
    Exit;
  B8458:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8463); goto B8463 end else begin D.Step(8460); goto B8460 end;
  B8460:
    D.Finished^ := True;
    Exit;
  B8463:
    D.Words[D.Global(14)] := 1;
    PC := 8467;
    D.Enter(55,D.Frame^);
    Exit;
  B8467:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    224..259: Routine1;
    262..447: Routine2;
    448..493: Routine3;
    494..494: Routine4;
    503..538: Routine6;
    539..593: Routine5;
    594..1180: Routine7;
    1181..1319: Routine8;
    1320..1405: Routine10;
    1406..1441: Routine11;
    1442..1601: Routine9;
    1602..1627: Routine12;
    1628..1647: Routine13;
    1649..1689: Routine14;
    1690..1756: Routine15;
    1764..1821: Routine16;
    1822..2036: Routine17;
    2037..2215: Routine19;
    2216..2626: Routine18;
    2627..2694: Routine21;
    2695..2845: Routine22;
    2849..2968: Routine23;
    2969..3077: Routine24;
    3078..3186: Routine25;
    3187..3601: Routine20;
    3602..3721: Routine27;
    3722..3769: Routine28;
    3770..3968: Routine26;
    3969..4034: Routine30;
    4037..4182: Routine29;
    4184..4215: Routine32;
    4218..4474: Routine33;
    4477..4658: Routine31;
    4661..4848: Routine35;
    4850..5189: Routine36;
    5190..5331: Routine37;
    5332..5503: Routine38;
    5504..5644: Routine34;
    5647..5823: Routine39;
    5826..5909: Routine40;
    5910..5927: Routine42;
    5932..6263: Routine41;
    6264..6384: Routine43;
    6385..6387: Routine44;
    6388..6544: Routine45;
    6545..6852: Routine46;
    6853..7074: Routine47;
    7075..7157: Routine48;
    7158..7265: Routine49;
    7266..7437: Routine50;
    7438..7589: Routine51;
    7592..8004: Routine52;
    8005..8087: Routine53;
    8088..8152: Routine54;
    8153..8238: Routine55;
    8240..8467: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

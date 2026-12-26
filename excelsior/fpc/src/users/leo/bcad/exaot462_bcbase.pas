unit ExAot462_bcBase;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from bcad/bcBase.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init462(var Image: TCodeModule);
procedure Run462(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init462(var Image: TCodeModule);
  const DataBytes: array[0..3663] of Byte = (
    98,99,66,97,115,101,0,0,78,111,32,109,101,109,111,114,121,0,0,0,206,197,212,32,208,193,205,209,212,201,0,0,
    116,111,111,32,98,105,103,32,99,111,111,114,100,105,110,97,116,101,32,37,102,62,37,102,0,0,0,0,211,204,201,219,
    203,207,205,32,194,207,204,216,219,193,209,32,203,207,207,210,196,201,206,193,212,193,32,37,102,62,37,102,0,0,0,0,
    32,37,46,50,102,32,32,37,46,50,102,32,32,32,0,0,32,37,99,0,37,115,32,60,37,102,62,0,184,24,0,0,
    197,24,0,0,219,24,0,0,232,24,0,0,117,25,0,0,125,25,0,0,141,25,0,0,133,25,0,0,169,25,0,0,
    179,25,0,0,190,25,0,0,190,25,0,0,190,25,0,0,190,25,0,0,190,25,0,0,190,25,0,0,190,25,0,0,
    190,25,0,0,190,25,0,0,190,25,0,0,190,25,0,0,190,25,0,0,149,25,0,0,159,25,0,0,37,99,0,0,
    37,99,37,99,0,0,0,0,127,29,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,
    155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,
    83,29,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,
    155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,
    155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,
    155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,
    155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,
    30,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,225,29,0,0,155,30,0,0,155,30,0,0,155,30,0,0,
    155,30,0,0,123,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,61,30,0,0,
    255,29,0,0,92,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,202,29,0,0,
    155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,
    30,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,225,29,0,0,155,30,0,0,155,30,0,0,155,30,0,0,
    155,30,0,0,123,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,61,30,0,0,
    255,29,0,0,92,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,202,29,0,0,
    155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,
    155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,
    155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,155,30,0,0,161,29,0,0,37,99,0,0,37,99,37,99,
    0,0,0,0,183,32,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,
    248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,251,32,0,0,
    248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,
    248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,
    248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,
    248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,
    248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,123,33,0,0,
    248,33,0,0,248,33,0,0,248,33,0,0,62,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,
    216,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,154,33,0,0,92,33,0,0,
    185,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,39,33,0,0,248,33,0,0,
    248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,123,33,0,0,
    248,33,0,0,248,33,0,0,248,33,0,0,62,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,
    216,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,154,33,0,0,92,33,0,0,
    185,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,39,33,0,0,248,33,0,0,
    248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,
    248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,
    248,33,0,0,248,33,0,0,248,33,0,0,248,33,0,0,210,32,0,0,86,101,114,116,101,120,32,97,110,103,108,101,
    58,0,0,0,70,105,114,115,116,32,108,105,110,101,58,0,83,101,99,111,110,100,32,108,105,110,101,58,0,0,0,0,
    197,210,219,201,206,193,32,213,199,204,193,58,0,0,0,0,197,210,215,217,202,32,204,213,222,58,0,0,212,207,210,207,
    202,32,204,213,222,0,0,0,37,99,0,0,37,99,0,0,2,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,
    191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,
    191,36,0,0,191,36,0,0,249,35,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,
    191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,
    191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,
    191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,
    191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,
    191,36,0,0,191,36,0,0,86,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,34,36,0,0,191,36,0,0,
    191,36,0,0,191,36,0,0,191,36,0,0,164,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,
    191,36,0,0,112,36,0,0,60,36,0,0,138,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,
    191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,
    191,36,0,0,191,36,0,0,86,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,34,36,0,0,191,36,0,0,
    191,36,0,0,191,36,0,0,191,36,0,0,164,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,191,36,0,0,
    191,36,0,0,112,36,0,0,60,36,0,0,138,36,0,0,67,37,0,0,74,37,0,0,91,37,0,0,82,37,0,0,
    73,116,97,108,105,99,32,99,104,97,114,32,40,100,101,103,46,41,58,0,193,203,204,207,206,32,211,201,205,215,207,204,
    193,32,40,199,210,193,196,41,58,0,0,0,65,110,103,108,101,32,115,116,114,105,110,103,32,40,100,101,103,41,58,0,
    193,203,204,207,206,32,211,212,207,210,203,201,32,40,199,210,193,196,41,58,0,0,0,0,83,105,122,101,32,99,104,97,
    114,32,60,119,32,104,62,58,0,0,0,0,193,218,205,197,210,32,194,213,203,215,32,60,119,44,104,62,58,0,0,0,
    46,112,108,102,0,0,0,0,46,0,0,0,42,46,112,108,102,0,0,0,98,97,100,32,110,97,109,101,32,37,115,0,
    206,197,208,210,193,215,201,204,216,206,207,197,32,201,205,209,32,32,37,115,0,0,0,0,101,114,114,111,114,32,105,110,
    32,102,105,108,101,32,37,115,0,0,0,0,207,219,201,194,203,193,32,208,210,201,32,222,212,197,206,201,201,32,219,210,
    201,198,212,193,32,37,115,0,32,84,101,120,116,0,0,0,83,105,122,101,32,32,0,0,73,116,97,108,105,99,0,0,
    65,110,103,108,101,32,0,0,70,111,110,116,32,32,0,0,32,197,203,211,212,0,0,0,193,218,205,197,210,32,32,32,
    32,32,32,0,206,193,203,204,207,206,32,213,203,215,32,0,206,193,203,204,207,206,32,212,210,207,203,0,210,201,198,212,
    32,32,32,32,32,32,32,0,215,47,0,0,232,47,0,0,249,47,0,0,10,48,0,0,236,49,0,0,41,50,0,0,
    41,50,0,0,41,50,0,0,41,50,0,0,240,49,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,
    41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,
    41,50,0,0,34,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,
    41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,
    41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,
    41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,
    41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,
    41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,
    41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,
    41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,
    41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,
    41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,
    41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,
    41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,
    41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,
    41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,
    41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,41,50,0,0,21,50,0,0,32,37,115,32,
    0,0,0,0,7,0,0,0,45,0,0,0,43,0,0,0,9,0,0,0,8,0,0,0,10,0,0,0,11,0,0,0,
    6,0,0,0,32,37,115,32,0,0,0,0,7,0,0,0,73,110,32,109,111,100,101,108,32,111,110,108,121,32,111,110,
    101,32,118,105,101,119,33,0,32,205,207,196,197,204,201,32,207,211,212,193,204,211,209,32,207,196,201,206,32,215,201,196,
    33,0,0,0,183,55,0,0,187,55,0,0,191,55,0,0,195,55,0,0,199,55,0,0,208,55,0,0,217,55,0,0,
    226,55,0,0,235,55,0,0,0,0,0,0,68,101,102,97,117,108,116,0,66,67,65,68,0,0,0,0,65,66,67,68,
    69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,0,0,0,0,32,32,98,97,
    115,101,32,67,111,109,112,117,116,101,114,32,65,105,100,101,100,32,68,101,115,105,103,110,32,32,68,114,97,102,116,32,
    69,100,105,116,111,114,32,32,86,101,114,115,105,111,110,32,49,46,48,50,32,37,99,32,49,57,57,49,32,87,46,77,
    97,108,117,107,104,0,0,0,45,49,54,48,48,48,46,48,48,32,45,49,54,48,48,48,46,48,48,0,98,99,97,100,
    46,98,100,102,0,0,0,0,98,99,68,101,115,107,49,46,102,110,116,0,98,99,68,101,115,107,50,46,102,110,116,0,
    98,99,77,97,105,110,46,112,108,102,0,0,1,65,0,0,167,6,0,0,218,6,0,0,29,7,0,0,96,7,0,0,
    163,7,0,0,245,7,0,0,58,8,0,0,133,8,0,0,161,8,0,0,113,9,0,0,160,9,0,0,195,2,0,0,
    29,3,0,0,47,4,0,0,168,4,0,0,61,5,0,0,123,5,0,0,78,5,0,0,92,5,0,0,114,5,0,0,
    158,5,0,0,206,5,0,0,211,5,0,0,133,23,0,0,172,23,0,0,31,23,0,0,170,31,0,0,98,28,0,0,
    172,34,0,0,53,49,0,0,159,39,0,0,18,24,0,0,235,18,0,0,29,10,0,0,253,10,0,0,3,12,0,0,
    117,13,0,0,194,12,0,0,232,13,0,0,96,14,0,0,153,14,0,0,58,17,0,0,183,10,0,0,205,11,0,0,
    63,13,0,0,140,12,0,0,178,13,0,0,43,14,0,0,148,14,0,0,130,16,0,0,249,17,0,0,60,50,0,0,
    54,19,0,0,233,19,0,0,255,22,0,0,4,22,0,0,156,20,0,0,191,20,0,0,137,58,0,0,157,59,0,0,
    108,56,0,0,97,58,0,0,77,56,0,0,123,58,0,0,32,55,0,0,9,56,0,0,68,2,0,0,76,2,0,0,
    85,2,0,0,93,2,0,0,101,2,0,0,122,2,0,0,142,2,0,0,73,3,0,0,124,3,0,0,148,3,0,0,
    253,3,0,0,200,9,0,0,241,9,0,0,56,10,0,0,124,10,0,0,155,10,0,0,237,10,0,0,49,11,0,0,
    153,11,0,0,55,12,0,0,246,12,0,0,169,13,0,0,28,14,0,0,158,14,0,0,202,15,0,0,192,20,0,0,
    248,20,0,0,48,21,0,0,104,21,0,0,160,21,0,0,214,21,0,0,0,25,0,0,142,24,0,0,91,25,0,0,
    171,26,0,0,146,27,0,0,147,27,0,0,205,27,0,0,224,27,0,0,250,27,0,0,20,28,0,0,46,28,0,0,
    72,28,0,0,77,31,0,0,96,35,0,0,6,37,0,0,95,37,0,0,79,38,0,0,165,37,0,0,92,40,0,0,
    121,40,0,0,247,40,0,0,109,41,0,0,93,42,0,0,94,43,0,0,87,44,0,0,87,45,0,0,42,45,0,0,
    148,46,0,0,27,48,0,0,109,48,0,0,255,48,0,0,141,50,0,0,247,51,0,0,194,52,0,0,98,53,0,0,
    121,53,0,0,171,53,0,0,206,53,0,0,228,53,0,0,9,54,0,0,120,54,0,0,77,60,0,0,250,60,0,0,
    57,62,0,0,160,63,0,0,214,63,0,0,216,63,0,0,38,0,0,0,3,0,0,0,37,0,0,0,3,0,0,0,
    30,0,0,0,10,0,0,0,22,0,0,0,6,0,0,0);

  begin with Image do begin
    Name := 'bcBase'; Path := Name+'.pas';
    Pool := 763; Procs := 145; Code := Procs;
    Multi := 4; Extra := 22;
    Globals := 73; SetLength(Imports,20);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 37;
    Imports[2].Target := 130;
    Imports[3].Target := 470;
    Imports[4].Target := 133;
    Imports[5].Target := 36;
    Imports[6].Target := 469;
    Imports[7].Target := 74;
    Imports[8].Target := 129;
    Imports[9].Target := 34;
    Imports[10].Target := 72;
    Imports[11].Target := 6;
    Imports[12].Target := 56;
    Imports[13].Target := 467;
    Imports[14].Target := 67;
    Imports[15].Target := 68;
    Imports[16].Target := 134;
    Imports[17].Target := 471;
    Imports[18].Target := 468;
    Imports[19].Target := 463;
  end end;

procedure Run462(var PC: Integer; const D: TDirectContext);
  procedure Routine67;
  label B580;
  begin
    case PC of
      580: goto B580;
    else D.Trap('invalid continuation') end;
  B580:
    D.Words[D.Global(21)] := 0;
    D.Words[D.Global(20)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine68;
  label B588;
  var v1: LongInt;
  begin
    case PC of
      588: goto B588;
    else D.Trap('invalid continuation') end;
  B588:
    D.Words[D.Global(21)] := 0;
    v1 := D.ExternalWord(D.Target(19),3);
    D.Words[D.Global(20)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine69;
  label B597;
  begin
    case PC of
      597: goto B597;
    else D.Trap('invalid continuation') end;
  B597:
    D.Words[D.Global(21)] := 0;
    D.Words[D.Global(20)] := 132;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine70;
  label B605;
  begin
    case PC of
      605: goto B605;
    else D.Trap('invalid continuation') end;
  B605:
    D.Words[D.Global(21)] := 0;
    D.Words[D.Global(20)] := 144;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine71;
  label B613, B622, B631, B633;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      613: goto B613;
      622: goto B622;
      631: goto B631;
      633: goto B633;
    else D.Trap('invalid continuation') end;
  B613:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 622;
    D.Invoke(D.Target(19),4);
    Exit;
  B622:
    v1 := D.ExternalWord(D.Target(19),2);
    D.Words[D.Global(21)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(633); goto B633 end else begin D.Step(631); goto B631 end;
  B631:
    PC := 633;
    D.Enter(68,D.Frame^);
    Exit;
  B633:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine72;
  label B634, B642, B651, B653;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      634: goto B634;
      642: goto B642;
      651: goto B651;
      653: goto B653;
    else D.Trap('invalid continuation') end;
  B634:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 642;
    D.Invoke(D.Target(19),6);
    Exit;
  B642:
    v1 := D.ExternalWord(D.Target(19),2);
    D.Words[D.Global(21)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(653); goto B653 end else begin D.Step(651); goto B651 end;
  B651:
    PC := 653;
    D.Enter(68,D.Frame^);
    Exit;
  B653:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine73;
  label B654, B663, B682, B685, B704;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      654: goto B654;
      663: goto B663;
      682: goto B682;
      685: goto B685;
      704: goto B704;
    else D.Trap('invalid continuation') end;
  B654:
    D.Words[D.Global(21)] := 1;
    D.Words[D.Global(20)] := 0;
    v1 := D.Words[D.Global(13)];
    if v1=0 then begin D.Step(685); goto B685 end else begin D.Step(663); goto B663 end;
  B663:
    v1 := D.Words[D.Global(17)];
    v2 := SarLongInt(v1,1 and 31);
    D.Store(v2);
    v3 := D.Words[D.Global(18)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := D.Pool()+2;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 682;
    D.Invoke(D.Target(14),15);
    Exit;
  B682:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B685:
    v1 := D.Words[D.Global(17)];
    v2 := SarLongInt(v1,1 and 31);
    D.Store(v2);
    v3 := D.Words[D.Global(18)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := D.Pool()+5;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 704;
    D.Invoke(D.Target(14),15);
    Exit;
  B704:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B707, B723, B731, B742, B755, B758, B775, B794;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      707: goto B707;
      723: goto B723;
      731: goto B731;
      742: goto B742;
      755: goto B755;
      758: goto B758;
      775: goto B775;
      794: goto B794;
    else D.Trap('invalid continuation') end;
  B707:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := 2+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+15)];
    if v6=0 then begin D.Step(758); goto B758 end else begin D.Step(723); goto B723 end;
  B723:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (6));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 731;
    D.Invoke(D.Target(7),20);
    Exit;
  B731:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v5);
    PC := 742;
    D.Invoke(D.Target(13),14);
    Exit;
  B742:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if (v7<0) or (v7>2) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    D.ResultWord(v8);
    PC := 755;
    D.Invoke(D.Target(13),14);
    Exit;
  B755:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B758:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := RealBits(RealValue(v5) - RealValue(v7));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := RealBits(RealValue(v8) * RealValue(v10));
    D.ResultWord(v11);
    PC := 775;
    D.Invoke(D.Target(13),14);
    Exit;
  B775:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if (v7<0) or (v7>2) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := RealBits(RealValue(v8) - RealValue(v10));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    v14 := RealBits(RealValue(v11) * RealValue(v13));
    D.ResultWord(v14);
    PC := 794;
    D.Invoke(D.Target(13),14);
    Exit;
  B794:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B797;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      797: goto B797;
    else D.Trap('invalid continuation') end;
  B797:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := RealBits(v5);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    if RealValue(v8)=0 then D.Trap('real division by zero');
    v9 := RealBits(RealValue(v6) / RealValue(v8));
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := RealBits(RealValue(v9) + RealValue(v11));
    D.Words[D.Check(Int64(v2)+(v4))] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    if (v15<0) or (v15>2) then D.Trap('range');
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := RealBits(v16);
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Words[D.Check(Int64(v18)+5)];
    if RealValue(v19)=0 then D.Trap('real division by zero');
    v20 := RealBits(RealValue(v17) / RealValue(v19));
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(Int64(v21)+4)];
    v23 := RealBits(RealValue(v20) + RealValue(v22));
    D.Words[D.Check(Int64(v13)+(v15))] := v23;
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := D.Words[D.Check(Int64(v25)+2)];
    if (v26<0) or (v26>2) then D.Trap('range');
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := D.Words[D.Check(Int64(v27)+17)];
    v29 := D.Words[D.Check(Int64(v28)+6)];
    D.Words[D.Check(Int64(v24)+(v26))] := v29;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine74;
  label B841, B847, B853, B858, B863, B866, B868, B870, B875, B879, B881, B887, B891;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      841: goto B841;
      847: goto B847;
      853: goto B853;
      858: goto B858;
      863: goto B863;
      866: goto B866;
      868: goto B868;
      870: goto B870;
      875: goto B875;
      879: goto B879;
      881: goto B881;
      887: goto B887;
      891: goto B891;
    else D.Trap('invalid continuation') end;
  B841:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 13);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(866); goto B866 end end else begin D.Step(847); goto B847 end;
  B847:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 27);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(866); goto B866 end end else begin D.Step(853); goto B853 end;
  B853:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(866); goto B866 end end else begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 14);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(866); goto B866 end end else begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 15);
    D.ResultWord(v2);
    begin D.Step(866); goto B866 end;
  B866:
    v1 := D.Argument();
    if v1=0 then begin D.Step(870); goto B870 end else begin D.Step(868); goto B868 end;
  B868:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B870:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(0 < v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(879); goto B879 end end else begin D.Step(875); goto B875 end;
  B875:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 127);
    D.ResultWord(v2);
    begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(891); goto B891 end end else begin D.Step(881); goto B881 end;
  B881:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 172);
    if v2=0 then begin D.ResultWord(0); begin D.Step(891); goto B891 end end else begin D.Step(887); goto B887 end;
  B887:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 255);
    D.ResultWord(v2);
    begin D.Step(891); goto B891 end;
  B891:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine75;
  label B892, B899, B905, B911, B915;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      892: goto B892;
      899: goto B899;
      905: goto B905;
      911: goto B911;
      915: goto B915;
    else D.Trap('invalid continuation') end;
  B892:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 45);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(915); goto B915 end end else begin D.Step(899); goto B899 end;
  B899:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 43);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(915); goto B915 end end else begin D.Step(905); goto B905 end;
  B905:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.ResultWord(0); begin D.Step(915); goto B915 end end else begin D.Step(911); goto B911 end;
  B911:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(915); goto B915 end;
  B915:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine76;
  label B916, B927, B939, B942, B972, B976, B1006, B1008, B1010, B1019;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      916: goto B916;
      927: goto B927;
      939: goto B939;
      942: goto B942;
      972: goto B972;
      976: goto B976;
      1006: goto B1006;
      1008: goto B1008;
      1010: goto B1010;
      1019: goto B1019;
    else D.Trap('invalid continuation') end;
  B916:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 2+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(927); goto B927 end;
  B927:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := RealBits(Abs(RealValue(v3)));
    v5 := D.Words[D.Global(19)];
    v6 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v5 and $7fffffff)<=$7f800000) and (RealValue(v4)>RealValue(v5)));
    v7 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v5 and $7fffffff)<=$7f800000) and (RealValue(v4)<RealValue(v5)));
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1010); goto B1010 end else begin D.Step(939); goto B939 end;
  B939:
    v1 := D.Words[D.Global(13)];
    if v1=0 then begin D.Step(976); goto B976 end else begin D.Step(942); goto B942 end;
  B942:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Store(240);
    v2 := D.Pool()+8;
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>2) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v3)+1)] := v7;
    D.RestoreValues(v3);
    D.ResultWord(1);
    PC := 972;
    D.Invoke(D.Target(14),15);
    Exit;
  B972:
    D.Release(3);
    begin D.Step(1008); goto B1008 end;
  B976:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Store(240);
    v2 := D.Pool()+15;
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(32);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>2) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v3)+1)] := v7;
    D.RestoreValues(v3);
    D.ResultWord(1);
    PC := 1006;
    D.Invoke(D.Target(14),15);
    Exit;
  B1006:
    D.Release(3);
    begin D.Step(1008); goto B1008 end;
  B1008:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1010:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(927); goto B927 end else begin D.Step(1019); goto B1019 end;
  B1019:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine77;
  label B1021, B1068;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      1021: goto B1021;
      1068: goto B1068;
    else D.Trap('invalid continuation') end;
  B1021:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(Int64(v3)+20);
    D.ForwardWords(v2,v4,10);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+1)] := 15;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (4));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+18)];
    D.Store(v12);
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+2)];
    v22 := LongInt(Int64(v19) + (v21));
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := D.Words[D.Check(D.Frame^+6)];
    v26 := D.Words[D.Check(Int64(v25)+3)];
    v27 := LongInt(Int64(v24) + (v26));
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(v17);
    D.ResultWord(v22);
    D.ResultWord(v27);
    PC := 1068;
    D.Invoke(D.Target(4),38);
    Exit;
  B1068:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1071, B1091, B1101, B1109, B1119, B1127, B1137, B1145, B1155, B1163, B1173, B1181, B1191;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1071: goto B1071;
      1091: goto B1091;
      1101: goto B1101;
      1109: goto B1109;
      1119: goto B1119;
      1127: goto B1127;
      1137: goto B1137;
      1145: goto B1145;
      1155: goto B1155;
      1163: goto B1163;
      1173: goto B1173;
      1181: goto B1181;
      1191: goto B1191;
    else D.Trap('invalid continuation') end;
  B1071:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 2+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(Int64(v6)+75);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := Ord(((v9 and $7fffffff)<=$7f800000) and ((v11 and $7fffffff)<=$7f800000) and (RealValue(v9)>RealValue(v11)));
    v13 := Ord(((v9 and $7fffffff)<=$7f800000) and ((v11 and $7fffffff)<=$7f800000) and (RealValue(v9)<RealValue(v11)));
    v14 := Ord(v12 < v13);
    if v14=0 then begin D.Step(1101); goto B1101 end else begin D.Step(1091); goto B1091 end;
  B1091:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := RealBits(RealValue(v3) - RealValue(1008981770));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(1101); goto B1101 end;
  B1101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v2)>RealValue(v4)));
    v6 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v2)<RealValue(v4)));
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1119); goto B1119 end else begin D.Step(1109); goto B1109 end;
  B1109:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := RealBits(RealValue(v3) + RealValue(1008981770));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    begin D.Step(1119); goto B1119 end;
  B1119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v2)>RealValue(v4)));
    v6 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v2)<RealValue(v4)));
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(1137); goto B1137 end else begin D.Step(1127); goto B1127 end;
  B1127:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := RealBits(RealValue(v3) - RealValue(1008981770));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    begin D.Step(1137); goto B1137 end;
  B1137:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v2)>RealValue(v4)));
    v6 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v2)<RealValue(v4)));
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1155); goto B1155 end else begin D.Step(1145); goto B1145 end;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := RealBits(RealValue(v3) + RealValue(1008981770));
    D.Words[D.Check(Int64(v1)+3)] := v4;
    begin D.Step(1155); goto B1155 end;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v2)>RealValue(v4)));
    v6 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v2)<RealValue(v4)));
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(1173); goto B1173 end else begin D.Step(1163); goto B1163 end;
  B1163:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := RealBits(RealValue(v3) - RealValue(1008981770));
    D.Words[D.Check(Int64(v1)+4)] := v4;
    begin D.Step(1173); goto B1173 end;
  B1173:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v2)>RealValue(v4)));
    v6 := Ord(((v2 and $7fffffff)<=$7f800000) and ((v4 and $7fffffff)<=$7f800000) and (RealValue(v2)<RealValue(v4)));
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1191); goto B1191 end else begin D.Step(1181); goto B1181 end;
  B1181:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := RealBits(RealValue(v3) + RealValue(1008981770));
    D.Words[D.Check(Int64(v1)+5)] := v4;
    begin D.Step(1191); goto B1191 end;
  B1191:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1192, B1218, B1230, B1240, B1252, B1262, B1274, B1284, B1296, B1306, B1318, B1328, B1340;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1192: goto B1192;
      1218: goto B1218;
      1230: goto B1230;
      1240: goto B1240;
      1252: goto B1252;
      1262: goto B1262;
      1274: goto B1274;
      1284: goto B1284;
      1296: goto B1296;
      1306: goto B1306;
      1318: goto B1318;
      1328: goto B1328;
      1340: goto B1340;
    else D.Trap('invalid continuation') end;
  B1192:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 2+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := RealBits(Abs(RealValue(v7)));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Check(Int64(v9)+75);
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := RealBits(RealValue(v12) - RealValue(v13));
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := Ord(((v14 and $7fffffff)<=$7f800000) and ((v16 and $7fffffff)<=$7f800000) and (RealValue(v14)>RealValue(v16)));
    v18 := Ord(((v14 and $7fffffff)<=$7f800000) and ((v16 and $7fffffff)<=$7f800000) and (RealValue(v14)<RealValue(v16)));
    v19 := Ord(v17 < v18);
    if v19=0 then begin D.Step(1230); goto B1230 end else begin D.Step(1218); goto B1218 end;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := RealBits(RealValue(v3) - RealValue(v4));
    v6 := RealBits(RealValue(v5) - RealValue(1008981770));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    begin D.Step(1230); goto B1230 end;
  B1230:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := RealBits(RealValue(v2) + RealValue(v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v6 and $7fffffff)<=$7f800000) and (RealValue(v4)>RealValue(v6)));
    v8 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v6 and $7fffffff)<=$7f800000) and (RealValue(v4)<RealValue(v6)));
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1252); goto B1252 end else begin D.Step(1240); goto B1240 end;
  B1240:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := RealBits(RealValue(v3) + RealValue(v4));
    v6 := RealBits(RealValue(v5) + RealValue(1008981770));
    D.Words[D.Check(Int64(v1)+1)] := v6;
    begin D.Step(1252); goto B1252 end;
  B1252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := RealBits(RealValue(v2) - RealValue(v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v6 and $7fffffff)<=$7f800000) and (RealValue(v4)>RealValue(v6)));
    v8 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v6 and $7fffffff)<=$7f800000) and (RealValue(v4)<RealValue(v6)));
    v9 := Ord(v7 < v8);
    if v9=0 then begin D.Step(1274); goto B1274 end else begin D.Step(1262); goto B1262 end;
  B1262:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := RealBits(RealValue(v3) - RealValue(v4));
    v6 := RealBits(RealValue(v5) - RealValue(1008981770));
    D.Words[D.Check(Int64(v1)+2)] := v6;
    begin D.Step(1274); goto B1274 end;
  B1274:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := RealBits(RealValue(v2) + RealValue(v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v6 and $7fffffff)<=$7f800000) and (RealValue(v4)>RealValue(v6)));
    v8 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v6 and $7fffffff)<=$7f800000) and (RealValue(v4)<RealValue(v6)));
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1296); goto B1296 end else begin D.Step(1284); goto B1284 end;
  B1284:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := RealBits(RealValue(v3) + RealValue(v4));
    v6 := RealBits(RealValue(v5) + RealValue(1008981770));
    D.Words[D.Check(Int64(v1)+3)] := v6;
    begin D.Step(1296); goto B1296 end;
  B1296:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := RealBits(RealValue(v2) - RealValue(v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v6 and $7fffffff)<=$7f800000) and (RealValue(v4)>RealValue(v6)));
    v8 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v6 and $7fffffff)<=$7f800000) and (RealValue(v4)<RealValue(v6)));
    v9 := Ord(v7 < v8);
    if v9=0 then begin D.Step(1318); goto B1318 end else begin D.Step(1306); goto B1306 end;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := RealBits(RealValue(v3) - RealValue(v4));
    v6 := RealBits(RealValue(v5) - RealValue(1008981770));
    D.Words[D.Check(Int64(v1)+4)] := v6;
    begin D.Step(1318); goto B1318 end;
  B1318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := RealBits(RealValue(v2) + RealValue(v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v6 and $7fffffff)<=$7f800000) and (RealValue(v4)>RealValue(v6)));
    v8 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v6 and $7fffffff)<=$7f800000) and (RealValue(v4)<RealValue(v6)));
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1340); goto B1340 end else begin D.Step(1328); goto B1328 end;
  B1328:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := RealBits(RealValue(v3) + RealValue(v4));
    v6 := RealBits(RealValue(v5) + RealValue(1008981770));
    D.Words[D.Check(Int64(v1)+5)] := v6;
    begin D.Step(1340); goto B1340 end;
  B1340:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1341, B1352, B1357;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1341: goto B1341;
      1352: goto B1352;
      1357: goto B1357;
    else D.Trap('invalid continuation') end;
  B1341:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 9+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1352;
    D.Enter(14,D.Frame^);
    Exit;
  B1352:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1357;
    D.Enter(14,D.Frame^);
    Exit;
  B1357:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1358, B1371;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1358: goto B1358;
      1371: goto B1371;
    else D.Trap('invalid continuation') end;
  B1358:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 7+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1371;
    D.Enter(15,D.Frame^);
    Exit;
  B1371:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1372, B1383, B1388, B1393;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1372: goto B1372;
      1383: goto B1383;
      1388: goto B1388;
      1393: goto B1393;
    else D.Trap('invalid continuation') end;
  B1372:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 12+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1383;
    D.Enter(14,D.Frame^);
    Exit;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1388;
    D.Enter(14,D.Frame^);
    Exit;
  B1388:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1393;
    D.Enter(14,D.Frame^);
    Exit;
  B1393:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1394;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1394: goto B1394;
    else D.Trap('invalid continuation') end;
  B1394:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 9+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1403, B1421, B1428, B1437;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1403: goto B1403;
      1421: goto B1421;
      1428: goto B1428;
      1437: goto B1437;
    else D.Trap('invalid continuation') end;
  B1403:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 6+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    D.Words[D.Check(D.Frame^+6)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(1437); goto B1437 end else begin D.Step(1421); goto B1421 end;
  B1421:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 1428;
    D.Enter(14,D.Frame^);
    Exit;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1421); goto B1421 end else begin D.Step(1437); goto B1437 end;
  B1437:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1438, B1456, B1465, B1476, B1485;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1438: goto B1438;
      1456: goto B1456;
      1465: goto B1465;
      1476: goto B1476;
      1485: goto B1485;
    else D.Trap('invalid continuation') end;
  B1438:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 11+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    D.Words[D.Check(D.Frame^+6)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(1485); goto B1485 end else begin D.Step(1456); goto B1456 end;
  B1456:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*6);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 1465;
    D.Enter(14,D.Frame^);
    Exit;
  B1465:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*6);
    v8 := LongInt(Int64(v7) + (3));
    D.ResultWord(v1);
    D.ResultWord(v8);
    PC := 1476;
    D.Enter(14,D.Frame^);
    Exit;
  B1476:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1456); goto B1456 end else begin D.Step(1485); goto B1485 end;
  B1485:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1486;
  var v1, v2: LongInt;
  begin
    case PC of
      1486: goto B1486;
    else D.Trap('invalid continuation') end;
  B1486:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1491, B1511, B1519, B1528, B1538, B1549, B1558, B1568, B1578, B1587, B1597, B1607, B1616, B1626, B1636, B1645, B1655, B1665, B1674, B1684, B1693, B1702;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1491: goto B1491;
      1511: goto B1511;
      1519: goto B1519;
      1528: goto B1528;
      1538: goto B1538;
      1549: goto B1549;
      1558: goto B1558;
      1568: goto B1568;
      1578: goto B1578;
      1587: goto B1587;
      1597: goto B1597;
      1607: goto B1607;
      1616: goto B1616;
      1626: goto B1626;
      1636: goto B1636;
      1645: goto B1645;
      1655: goto B1655;
      1665: goto B1665;
      1674: goto B1674;
      1684: goto B1684;
      1693: goto B1693;
      1702: goto B1702;
    else D.Trap('invalid continuation') end;
  B1491:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 13+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(1528); goto B1528 end else begin D.Step(1511); goto B1511 end;
  B1511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*10);
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 1519;
    D.Enter(16,D.Frame^);
    Exit;
  B1519:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1511); goto B1511 end else begin D.Step(1528); goto B1528 end;
  B1528:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1558); goto B1558 end else begin D.Step(1538); goto B1538 end;
  B1538:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Cardinal(v4) shl (3 and 31));
    v8 := LongInt(Int64(v6) + (v7));
    D.ResultWord(v1);
    D.ResultWord(v8);
    PC := 1549;
    D.Enter(18,D.Frame^);
    Exit;
  B1549:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1558); goto B1558 end;
  B1558:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1587); goto B1587 end else begin D.Step(1568); goto B1568 end;
  B1568:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 1578;
    D.Enter(19,D.Frame^);
    Exit;
  B1578:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1568); goto B1568 end else begin D.Step(1587); goto B1587 end;
  B1587:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1616); goto B1616 end else begin D.Step(1597); goto B1597 end;
  B1597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*10);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 1607;
    D.Enter(20,D.Frame^);
    Exit;
  B1607:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1597); goto B1597 end else begin D.Step(1616); goto B1616 end;
  B1616:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1645); goto B1645 end else begin D.Step(1626); goto B1626 end;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*7);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 1636;
    D.Enter(17,D.Frame^);
    Exit;
  B1636:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1626); goto B1626 end else begin D.Step(1645); goto B1645 end;
  B1645:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1674); goto B1674 end else begin D.Step(1655); goto B1655 end;
  B1655:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*12);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 1665;
    D.Enter(21,D.Frame^);
    Exit;
  B1665:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1655); goto B1655 end else begin D.Step(1674); goto B1674 end;
  B1674:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1702); goto B1702 end else begin D.Step(1684); goto B1684 end;
  B1684:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (12));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 1693;
    D.Enter(22,D.Frame^);
    Exit;
  B1693:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1684); goto B1684 end else begin D.Step(1702); goto B1702 end;
  B1702:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1703, B1730, B1751;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1703: goto B1703;
      1730: goto B1730;
      1751: goto B1751;
    else D.Trap('invalid continuation') end;
  B1703:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+24);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    D.Store(v6);
    v7 := D.Words[D.Global(14)];
    v8 := D.Check(Int64(v7)+20);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 1730;
    D.Invoke(D.Target(4),34);
    Exit;
  B1730:
    D.Release(1);
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) + (v12));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v13);
    PC := 1751;
    D.Invoke(D.Target(4),34);
    Exit;
  B1751:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1754, B1781, B1802, B1818;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1754: goto B1754;
      1781: goto B1781;
      1802: goto B1802;
      1818: goto B1818;
    else D.Trap('invalid continuation') end;
  B1754:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+24);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    D.Store(v6);
    v7 := D.Words[D.Global(14)];
    v8 := D.Check(Int64(v7)+20);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 1781;
    D.Invoke(D.Target(4),34);
    Exit;
  B1781:
    D.Release(1);
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) + (v12));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v13);
    PC := 1802;
    D.Invoke(D.Target(4),34);
    Exit;
  B1802:
    D.Release(1);
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1818;
    D.Invoke(D.Target(4),34);
    Exit;
  B1818:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1821, B1848, B1869, B1885;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1821: goto B1821;
      1848: goto B1848;
      1869: goto B1869;
      1885: goto B1885;
    else D.Trap('invalid continuation') end;
  B1821:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+24);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    D.Store(v6);
    v7 := D.Words[D.Global(14)];
    v8 := D.Check(Int64(v7)+20);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 1848;
    D.Invoke(D.Target(4),34);
    Exit;
  B1848:
    D.Release(1);
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) + (v12));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v13);
    PC := 1869;
    D.Invoke(D.Target(4),34);
    Exit;
  B1869:
    D.Release(1);
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Global(7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1885;
    D.Invoke(D.Target(4),34);
    Exit;
  B1885:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1888, B1915, B1936, B1952;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1888: goto B1888;
      1915: goto B1915;
      1936: goto B1936;
      1952: goto B1952;
    else D.Trap('invalid continuation') end;
  B1888:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+24);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    D.Store(v6);
    v7 := D.Words[D.Global(14)];
    v8 := D.Check(Int64(v7)+20);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 1915;
    D.Invoke(D.Target(4),34);
    Exit;
  B1915:
    D.Release(1);
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) + (v12));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v13);
    PC := 1936;
    D.Invoke(D.Target(4),34);
    Exit;
  B1936:
    D.Release(1);
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1952;
    D.Invoke(D.Target(4),34);
    Exit;
  B1952:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1955, B1977, B2001, B2022, B2036;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1955: goto B1955;
      1977: goto B1977;
      2001: goto B2001;
      2022: goto B2022;
      2036: goto B2036;
    else D.Trap('invalid continuation') end;
  B1955:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) * (v9));
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v11) * (v11));
    v13 := LongInt(Int64(v10) + (v12));
    D.ResultWord(v13);
    PC := 1977;
    D.Invoke(D.Target(7),18);
    Exit;
  B1977:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(14)];
    v3 := D.Check(Int64(v2)+24);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(Int64(v4)+18)];
    D.Store(v5);
    v6 := D.Words[D.Global(14)];
    v7 := D.Check(Int64(v6)+20);
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 2001;
    D.Invoke(D.Target(4),34);
    Exit;
  B2001:
    D.Release(1);
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) + (v12));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v13);
    PC := 2022;
    D.Invoke(D.Target(4),34);
    Exit;
  B2022:
    D.Release(1);
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2036;
    D.Invoke(D.Target(4),45);
    Exit;
  B2036:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2037, B2055, B2071, B2087, B2103;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2037: goto B2037;
      2055: goto B2055;
      2071: goto B2071;
      2087: goto B2087;
      2103: goto B2103;
    else D.Trap('invalid continuation') end;
  B2037:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    D.Store(v4);
    v5 := D.Words[D.Global(14)];
    v6 := D.Check(Int64(v5)+20);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Global(7)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2055;
    D.Invoke(D.Target(4),34);
    Exit;
  B2055:
    D.Release(1);
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2071;
    D.Invoke(D.Target(4),34);
    Exit;
  B2071:
    D.Release(1);
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Global(7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2087;
    D.Invoke(D.Target(4),34);
    Exit;
  B2087:
    D.Release(1);
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2103;
    D.Invoke(D.Target(4),34);
    Exit;
  B2103:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B2106, B2133, B2154, B2178;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2106: goto B2106;
      2133: goto B2133;
      2154: goto B2154;
      2178: goto B2178;
    else D.Trap('invalid continuation') end;
  B2106:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+24);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    D.Store(v6);
    v7 := D.Words[D.Global(14)];
    v8 := D.Check(Int64(v7)+20);
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 2133;
    D.Invoke(D.Target(4),34);
    Exit;
  B2133:
    D.Release(1);
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) + (v12));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v13);
    PC := 2154;
    D.Invoke(D.Target(4),34);
    Exit;
  B2154:
    D.Release(1);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(14)];
    v5 := D.Check(Int64(v4)+20);
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Global(8)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Global(5)];
    v11 := D.Words[D.Global(6)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 2178;
    D.Invoke(D.Target(4),43);
    Exit;
  B2178:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B2181, B2197, B2208;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2181: goto B2181;
      2197: goto B2197;
      2208: goto B2208;
    else D.Trap('invalid continuation') end;
  B2181:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := D.Words[D.Global(14)];
    v6 := D.Check(Int64(v5)+20);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(3);
    PC := 2197;
    D.Invoke(D.Target(4),45);
    Exit;
  B2197:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(14)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2208;
    D.Invoke(D.Target(4),33);
    Exit;
  B2208:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B2209, B2227, B2238, B2245, B2254, B2265, B2272, B2327, B2342, B2344, B2345, B2365, B2381, B2412, B2416;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      2209: goto B2209;
      2227: goto B2227;
      2238: goto B2238;
      2245: goto B2245;
      2254: goto B2254;
      2265: goto B2265;
      2272: goto B2272;
      2327: goto B2327;
      2342: goto B2342;
      2344: goto B2344;
      2345: goto B2345;
      2365: goto B2365;
      2381: goto B2381;
      2412: goto B2412;
      2416: goto B2416;
    else D.Trap('invalid continuation') end;
  B2209:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 2+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Global(11)];
    v7 := D.Words[D.Global(9)];
    v8 := RealBits(RealValue(v6) - RealValue(v7));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := RealBits(RealValue(v8) * RealValue(v10));
    D.ResultWord(v11);
    PC := 2227;
    D.Invoke(D.Target(13),14);
    Exit;
  B2227:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(2) * (v4));
    v6 := Ord(v1 > v5);
    if v6=0 then begin D.Step(2245); goto B2245 end else begin D.Step(2238); goto B2238 end;
  B2238:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(2) * (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(2245); goto B2245 end;
  B2245:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(10)];
    v3 := RealBits(RealValue(v1) - RealValue(v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := RealBits(RealValue(v3) * RealValue(v5));
    D.ResultWord(v6);
    PC := 2254;
    D.Invoke(D.Target(13),14);
    Exit;
  B2254:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(2) * (v4));
    v6 := Ord(v1 > v5);
    if v6=0 then begin D.Step(2272); goto B2272 end else begin D.Step(2265); goto B2265 end;
  B2265:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(2) * (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(2272); goto B2272 end;
  B2272:
    v1 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    D.Words[D.Check(Int64(v1)+16)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Check(Int64(v5)+17)];
    D.Words[D.Check(Int64(v4)+17)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Global(14)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.Words[D.Check(Int64(v7)+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Global(14)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Global(14)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.Words[D.Check(Int64(v13)+1)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Global(14)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    D.Words[D.Check(Int64(v16)+2)] := v18;
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Words[D.Global(14)];
    v21 := D.Words[D.Check(Int64(v20)+15)];
    D.Words[D.Check(Int64(v19)+15)] := v21;
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := LongInt(Int64(v22) + (6));
    v24 := D.Words[D.Global(14)];
    v25 := LongInt(Int64(v24) + (6));
    D.ForwardWords(v23,v25,9);
    v26 := D.Words[D.Check(D.Frame^+7)];
    v27 := D.Words[D.Check(Int64(v26)+18)];
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := LongInt(Int64(v28) + (1));
    v30 := D.Words[D.Check(D.Frame^+6)];
    v31 := LongInt(Int64(v30) + (1));
    D.ResultWord(v27);
    D.ResultWord(v29);
    D.ResultWord(v31);
    PC := 2327;
    D.Invoke(D.Target(4),6);
    Exit;
  B2327:
    v1 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Global(21)] := v1;
    v2 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Global(20)] := v2;
    v3 := D.Words[D.Global(21)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2345); goto B2345 end else begin D.Step(2342); goto B2342 end;
  B2342:
    PC := 2344;
    D.Enter(73,D.Frame^);
    Exit;
  B2344:
    D.ReturnFrame();
    Exit;
  B2345:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if (v7<0) or (v7>2) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := D.Words[D.Global(9)];
    v10 := RealBits(RealValue(v8) - RealValue(v9));
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := RealBits(RealValue(v10) * RealValue(v12));
    D.ResultWord(v13);
    PC := 2365;
    D.Invoke(D.Target(13),14);
    Exit;
  B2365:
    v1 := D.Argument();
    D.Words[D.Global(28)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := D.Words[D.Global(10)];
    v7 := RealBits(RealValue(v5) - RealValue(v6));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := RealBits(RealValue(v7) * RealValue(v9));
    D.ResultWord(v10);
    PC := 2381;
    D.Invoke(D.Target(13),14);
    Exit;
  B2381:
    v1 := D.Argument();
    D.Words[D.Global(29)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(Int64(v2)+20);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+18)];
    v6 := LongInt(Int64(v5) + (15));
    D.ForwardWords(v3,v6,10);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Check(Int64(v7)+20);
    D.Words[D.Check(D.Frame^+8)] := v8;
    D.Words[D.Check(Int64(v8)+0)] := 0;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v9)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v11)+1)] := 8;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+18)];
    D.ResultWord(v13);
    PC := 2412;
    D.Invoke(D.Target(4),28);
    Exit;
  B2412:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    PC := 2416;
    D.Enter(51,D.Frame^);
    Exit;
  B2416:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B2417, B2427, B2461;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2417: goto B2417;
      2427: goto B2427;
      2461: goto B2461;
    else D.Trap('invalid continuation') end;
  B2417:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2427;
    D.Enter(1,D.Frame^);
    Exit;
  B2427:
    v1 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Global(14)];
    v6 := D.Check(Int64(v5)+20);
    D.Words[D.Check(Int64(v2)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(28)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Global(29)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+18)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Check(Int64(v15)+20);
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Check(Int64(v17)+24);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(v18);
    PC := 2461;
    D.Invoke(D.Target(4),30);
    Exit;
  B2461:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B2464, B2478, B2493, B2495, B2502, B2503;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2464: goto B2464;
      2478: goto B2478;
      2493: goto B2493;
      2495: goto B2495;
      2502: goto B2502;
      2503: goto B2503;
    else D.Trap('invalid continuation') end;
  B2464:
    v1 := D.Words[D.Global(26)];
    D.Words[D.Check(Int64(v1)+16)] := 2147483520;
    v2 := D.Words[D.Global(26)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 2478;
    D.Invoke(D.Target(4),6);
    Exit;
  B2478:
    v1 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Global(21)] := v1;
    v2 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Global(20)] := v2;
    v3 := D.Words[D.Global(21)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2503); goto B2503 end else begin D.Step(2493); goto B2493 end;
  B2493:
    PC := 2495;
    D.Enter(73,D.Frame^);
    Exit;
  B2495:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    PC := 2502;
    D.Invoke(D.Target(4),28);
    Exit;
  B2502:
    D.ReturnFrame();
    Exit;
  B2503:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine78;
  label B2504, B2525, B2532, B2539, B2544;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2504: goto B2504;
      2525: goto B2525;
      2532: goto B2532;
      2539: goto B2539;
      2544: goto B2544;
    else D.Trap('invalid continuation') end;
  B2504:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := 3+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+4)] := v8;
    D.CopyWords(v8,v6,v7);
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := Ord(v10 > v12);
    if v13<>0 then begin D.ResultWord(1); begin D.Step(2544); goto B2544 end end else begin D.Step(2525); goto B2525 end;
  B2525:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2544); goto B2544 end end else begin D.Step(2532); goto B2532 end;
  B2532:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2544); goto B2544 end end else begin D.Step(2539); goto B2539 end;
  B2539:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    D.ResultWord(v5);
    begin D.Step(2544); goto B2544 end;
  B2544:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine79;
  label B2545, B2565, B2572, B2586;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2545: goto B2545;
      2565: goto B2565;
      2572: goto B2572;
      2586: goto B2586;
    else D.Trap('invalid continuation') end;
  B2545:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 2+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := 2+1;
    v9 := D.Reserve(v8);
    D.Words[D.Check(D.Frame^+4)] := v9;
    D.CopyWords(v9,v7,v8);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Check(D.Frame^+7);
    v13 := D.Check(D.Frame^+8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 2565;
    D.Enter(12,D.Frame^);
    Exit;
  B2565:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2572;
    D.Enter(12,D.Frame^);
    Exit;
  B2572:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2586;
    D.Invoke(D.Target(4),34);
    Exit;
  B2586:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2589, B2615;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2589: goto B2589;
      2615: goto B2615;
    else D.Trap('invalid continuation') end;
  B2589:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := 2+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 2+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+22)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+20)] := 0;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+21)] := 15;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 2615;
    D.Enter(79,D.Frame^);
    Exit;
  B2615:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine80;
  label B2616, B2634, B2645, B2658, B2672, B2683;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2616: goto B2616;
      2634: goto B2634;
      2645: goto B2645;
      2658: goto B2658;
      2672: goto B2672;
      2683: goto B2683;
    else D.Trap('invalid continuation') end;
  B2616:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 1+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    D.Words[D.Check(D.Frame^+10)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(2683); goto B2683 end else begin D.Step(2634); goto B2634 end;
  B2634:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*6);
    v7 := D.Check(D.Frame^+6);
    v8 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2645;
    D.Enter(12,D.Frame^);
    Exit;
  B2645:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*6);
    v7 := LongInt(Int64(v6) + (3));
    v8 := D.Check(D.Frame^+8);
    v9 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2658;
    D.Enter(12,D.Frame^);
    Exit;
  B2658:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2672;
    D.Invoke(D.Target(4),34);
    Exit;
  B2672:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2634); goto B2634 end else begin D.Step(2683); goto B2683 end;
  B2683:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine81;
  label B2684, B2700, B2707, B2708, B2714;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2684: goto B2684;
      2700: goto B2700;
      2707: goto B2707;
      2708: goto B2708;
      2714: goto B2714;
    else D.Trap('invalid continuation') end;
  B2684:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 9+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(2708); goto B2708 end else begin D.Step(2700); goto B2700 end;
  B2700:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2707;
    D.Enter(79,D.Frame^);
    Exit;
  B2707:
    D.ReturnFrame();
    Exit;
  B2708:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2714;
    D.Enter(80,D.Frame^);
    Exit;
  B2714:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine82;
  label B2715, B2733, B2737;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2715: goto B2715;
      2733: goto B2733;
      2737: goto B2737;
    else D.Trap('invalid continuation') end;
  B2715:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := 15;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v6 <> 4);
    if v7=0 then begin D.Step(2737); goto B2737 end else begin D.Step(2733); goto B2733 end;
  B2733:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B2737:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (8));
    D.Words[D.Check(Int64(v1)+2)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B2743, B2764, B2778, B2787, B2796;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2743: goto B2743;
      2764: goto B2764;
      2778: goto B2778;
      2787: goto B2787;
      2796: goto B2796;
    else D.Trap('invalid continuation') end;
  B2743:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 9+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+74)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(2796); goto B2796 end else begin D.Step(2764); goto B2764 end;
  B2764:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Check(Int64(v6)+20);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 2778;
    D.Enter(82,D.Frame^);
    Exit;
  B2778:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2787;
    D.Enter(81,D.Frame^);
    Exit;
  B2787:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2764); goto B2764 end else begin D.Step(2796); goto B2796 end;
  B2796:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine83;
  label B2797;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2797: goto B2797;
    else D.Trap('invalid continuation') end;
  B2797:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+1)] := 15;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2813, B2835, B2846, B2855, B2864;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2813: goto B2813;
      2835: goto B2835;
      2846: goto B2846;
      2855: goto B2855;
      2864: goto B2864;
    else D.Trap('invalid continuation') end;
  B2813:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 9+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+74)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(2864); goto B2864 end else begin D.Step(2835); goto B2835 end;
  B2835:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Check(Int64(v6)+20);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2846;
    D.Enter(83,D.Frame^);
    Exit;
  B2846:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2855;
    D.Enter(81,D.Frame^);
    Exit;
  B2855:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2835); goto B2835 end else begin D.Step(2864); goto B2864 end;
  B2864:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine84;
  label B2865, B2883, B2899, B2914, B2930, B2944, B2959, B2968;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2865: goto B2865;
      2883: goto B2883;
      2899: goto B2899;
      2914: goto B2914;
      2930: goto B2930;
      2944: goto B2944;
      2959: goto B2959;
      2968: goto B2968;
    else D.Trap('invalid continuation') end;
  B2865:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 1+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    D.Words[D.Check(D.Frame^+10)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(2968); goto B2968 end else begin D.Step(2883); goto B2883 end;
  B2883:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Check(v7);
    if (0<0) or (0>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Check(Int64(v9)+Int64(0)*3);
    v11 := D.Check(D.Frame^+6);
    v12 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 2899;
    D.Enter(12,D.Frame^);
    Exit;
  B2899:
    D.Words[D.Check(D.Frame^+11)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v2) + (v2));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := Ord(v7 >= 1);
    if v8=0 then begin D.Step(2959); goto B2959 end else begin D.Step(2914); goto B2914 end;
  B2914:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Check(v7);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Check(Int64(v10)+Int64(v8)*3);
    v12 := D.Check(D.Frame^+8);
    v13 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 2930;
    D.Enter(12,D.Frame^);
    Exit;
  B2930:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2944;
    D.Invoke(D.Target(4),34);
    Exit;
  B2944:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2914); goto B2914 end else begin D.Step(2959); goto B2959 end;
  B2959:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2883); goto B2883 end else begin D.Step(2968); goto B2968 end;
  B2968:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine85;
  label B2969, B2985, B2992, B3009, B3013, B3014, B3020;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2969: goto B2969;
      2985: goto B2985;
      2992: goto B2992;
      3009: goto B3009;
      3013: goto B3013;
      3014: goto B3014;
      3020: goto B3020;
    else D.Trap('invalid continuation') end;
  B2969:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 7+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(3014); goto B3014 end else begin D.Step(2985); goto B2985 end;
  B2985:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2992;
    D.Enter(12,D.Frame^);
    Exit;
  B2992:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := RealBits(RealValue(v8) * RealValue(v10));
    D.ResultWord(v11);
    PC := 3009;
    D.Invoke(D.Target(13),14);
    Exit;
  B3009:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 3013;
    D.Invoke(D.Target(4),45);
    Exit;
  B3013:
    D.ReturnFrame();
    Exit;
  B3014:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3020;
    D.Enter(84,D.Frame^);
    Exit;
  B3020:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B3021, B3042, B3056, B3065, B3074;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3021: goto B3021;
      3042: goto B3042;
      3056: goto B3056;
      3065: goto B3065;
      3074: goto B3074;
    else D.Trap('invalid continuation') end;
  B3021:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 7+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+74)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(3074); goto B3074 end else begin D.Step(3042); goto B3042 end;
  B3042:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Check(Int64(v6)+20);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 3056;
    D.Enter(82,D.Frame^);
    Exit;
  B3056:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3065;
    D.Enter(85,D.Frame^);
    Exit;
  B3065:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3042); goto B3042 end else begin D.Step(3074); goto B3074 end;
  B3074:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B3075, B3097, B3108, B3117, B3126;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3075: goto B3075;
      3097: goto B3097;
      3108: goto B3108;
      3117: goto B3117;
      3126: goto B3126;
    else D.Trap('invalid continuation') end;
  B3075:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 7+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+74)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(3126); goto B3126 end else begin D.Step(3097); goto B3097 end;
  B3097:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Check(Int64(v6)+20);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3108;
    D.Enter(83,D.Frame^);
    Exit;
  B3108:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3117;
    D.Enter(85,D.Frame^);
    Exit;
  B3117:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3097); goto B3097 end else begin D.Step(3126); goto B3126 end;
  B3126:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine86;
  label B3127, B3143, B3154, B3164, B3175, B3189, B3204, B3205, B3211;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3127: goto B3127;
      3143: goto B3143;
      3154: goto B3154;
      3164: goto B3164;
      3175: goto B3175;
      3189: goto B3189;
      3204: goto B3204;
      3205: goto B3205;
      3211: goto B3211;
    else D.Trap('invalid continuation') end;
  B3127:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 6+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(3205); goto B3205 end else begin D.Step(3143); goto B3143 end;
  B3143:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Check(Int64(v4)+Int64(0)*3);
    v6 := D.Check(D.Frame^+6);
    v7 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3154;
    D.Enter(12,D.Frame^);
    Exit;
  B3154:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(3211); goto B3211 end else begin D.Step(3164); goto B3164 end;
  B3164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    v7 := D.Check(D.Frame^+8);
    v8 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3175;
    D.Enter(12,D.Frame^);
    Exit;
  B3175:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3189;
    D.Invoke(D.Target(4),34);
    Exit;
  B3189:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(3164); goto B3164 end else begin D.Step(3204); goto B3204 end;
  B3204:
    D.ReturnFrame();
    Exit;
  B3205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3211;
    D.Enter(84,D.Frame^);
    Exit;
  B3211:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B3212, B3233, B3247, B3256, B3265;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3212: goto B3212;
      3233: goto B3233;
      3247: goto B3247;
      3256: goto B3256;
      3265: goto B3265;
    else D.Trap('invalid continuation') end;
  B3212:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 6+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+74)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(3265); goto B3265 end else begin D.Step(3233); goto B3233 end;
  B3233:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Check(Int64(v6)+20);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 3247;
    D.Enter(82,D.Frame^);
    Exit;
  B3247:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3256;
    D.Enter(86,D.Frame^);
    Exit;
  B3256:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3233); goto B3233 end else begin D.Step(3265); goto B3265 end;
  B3265:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3266, B3288, B3299, B3308, B3317;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3266: goto B3266;
      3288: goto B3288;
      3299: goto B3299;
      3308: goto B3308;
      3317: goto B3317;
    else D.Trap('invalid continuation') end;
  B3266:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 6+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+74)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(3317); goto B3317 end else begin D.Step(3288); goto B3288 end;
  B3288:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Check(Int64(v6)+20);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3299;
    D.Enter(83,D.Frame^);
    Exit;
  B3299:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3308;
    D.Enter(86,D.Frame^);
    Exit;
  B3308:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3288); goto B3288 end else begin D.Step(3317); goto B3317 end;
  B3317:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine87;
  label B3318, B3334, B3341, B3350, B3359, B3381, B3384, B3390;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3318: goto B3318;
      3334: goto B3334;
      3341: goto B3341;
      3350: goto B3350;
      3359: goto B3359;
      3381: goto B3381;
      3384: goto B3384;
      3390: goto B3390;
    else D.Trap('invalid continuation') end;
  B3318:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 12+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(3384); goto B3384 end else begin D.Step(3334); goto B3334 end;
  B3334:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3341;
    D.Enter(12,D.Frame^);
    Exit;
  B3341:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Check(D.Frame^+8);
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3350;
    D.Enter(12,D.Frame^);
    Exit;
  B3350:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3359;
    D.Enter(12,D.Frame^);
    Exit;
  B3359:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+20);
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 3381;
    D.Invoke(D.Target(4),43);
    Exit;
  B3381:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B3384:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (9));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3390;
    D.Enter(84,D.Frame^);
    Exit;
  B3390:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B3391, B3412, B3426, B3435, B3444;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3391: goto B3391;
      3412: goto B3412;
      3426: goto B3426;
      3435: goto B3435;
      3444: goto B3444;
    else D.Trap('invalid continuation') end;
  B3391:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 12+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+74)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(3444); goto B3444 end else begin D.Step(3412); goto B3412 end;
  B3412:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Check(Int64(v6)+20);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+11)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+12)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 3426;
    D.Enter(82,D.Frame^);
    Exit;
  B3426:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3435;
    D.Enter(87,D.Frame^);
    Exit;
  B3435:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3412); goto B3412 end else begin D.Step(3444); goto B3444 end;
  B3444:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3445, B3467, B3478, B3487, B3496;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3445: goto B3445;
      3467: goto B3467;
      3478: goto B3478;
      3487: goto B3487;
      3496: goto B3496;
    else D.Trap('invalid continuation') end;
  B3445:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 12+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+74)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(3496); goto B3496 end else begin D.Step(3467); goto B3467 end;
  B3467:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Check(Int64(v6)+20);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3478;
    D.Enter(83,D.Frame^);
    Exit;
  B3478:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3487;
    D.Enter(87,D.Frame^);
    Exit;
  B3487:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3467); goto B3467 end else begin D.Step(3496); goto B3496 end;
  B3496:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine88;
  label B3497;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3497: goto B3497;
    else D.Trap('invalid continuation') end;
  B3497:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 9+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B3506, B3527, B3541, B3550, B3559;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3506: goto B3506;
      3527: goto B3527;
      3541: goto B3541;
      3550: goto B3550;
      3559: goto B3559;
    else D.Trap('invalid continuation') end;
  B3506:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 9+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+74)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(3559); goto B3559 end else begin D.Step(3527); goto B3527 end;
  B3527:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Check(Int64(v6)+20);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 3541;
    D.Enter(82,D.Frame^);
    Exit;
  B3541:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3550;
    D.Enter(88,D.Frame^);
    Exit;
  B3550:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3527); goto B3527 end else begin D.Step(3559); goto B3559 end;
  B3559:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3560, B3582, B3593, B3602, B3611;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3560: goto B3560;
      3582: goto B3582;
      3593: goto B3593;
      3602: goto B3602;
      3611: goto B3611;
    else D.Trap('invalid continuation') end;
  B3560:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 9+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+74)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(3611); goto B3611 end else begin D.Step(3582); goto B3582 end;
  B3582:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Check(Int64(v6)+20);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3593;
    D.Enter(83,D.Frame^);
    Exit;
  B3593:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3602;
    D.Enter(88,D.Frame^);
    Exit;
  B3602:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3582); goto B3582 end else begin D.Step(3611); goto B3611 end;
  B3611:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine89;
  label B3612, B3626;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3612: goto B3612;
      3626: goto B3626;
    else D.Trap('invalid continuation') end;
  B3612:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 11+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (2));
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3626;
    D.Enter(80,D.Frame^);
    Exit;
  B3626:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B3627, B3648, B3661, B3670, B3679;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3627: goto B3627;
      3648: goto B3648;
      3661: goto B3661;
      3670: goto B3670;
      3679: goto B3679;
    else D.Trap('invalid continuation') end;
  B3627:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 11+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+74)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(3679); goto B3679 end else begin D.Step(3648); goto B3648 end;
  B3648:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Check(Int64(v6)+20);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+11)];
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v9);
    PC := 3661;
    D.Enter(82,D.Frame^);
    Exit;
  B3661:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3670;
    D.Enter(89,D.Frame^);
    Exit;
  B3670:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3648); goto B3648 end else begin D.Step(3679); goto B3679 end;
  B3679:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3680, B3702, B3713, B3722, B3731;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3680: goto B3680;
      3702: goto B3702;
      3713: goto B3713;
      3722: goto B3722;
      3731: goto B3731;
    else D.Trap('invalid continuation') end;
  B3680:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 11+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+74)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(3731); goto B3731 end else begin D.Step(3702); goto B3702 end;
  B3702:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Check(Int64(v6)+20);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3713;
    D.Enter(83,D.Frame^);
    Exit;
  B3713:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3722;
    D.Enter(89,D.Frame^);
    Exit;
  B3722:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3702); goto B3702 end else begin D.Step(3731); goto B3731 end;
  B3731:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B3732;
  var v1, v2: LongInt;
  begin
    case PC of
      3732: goto B3732;
    else D.Trap('invalid continuation') end;
  B3732:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B3737;
  var v1, v2: LongInt;
  begin
    case PC of
      3737: goto B3737;
    else D.Trap('invalid continuation') end;
  B3737:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine90;
  label B3742, B3762, B3779, B3787, B3796, B3806, B3829, B3840, B3849, B3859, B3880, B3890, B3899, B3909, B3930, B3940, B3949, B3959, B3980, B3990, B3999, B4009, B4022, B4032, B4041;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      3742: goto B3742;
      3762: goto B3762;
      3779: goto B3779;
      3787: goto B3787;
      3796: goto B3796;
      3806: goto B3806;
      3829: goto B3829;
      3840: goto B3840;
      3849: goto B3849;
      3859: goto B3859;
      3880: goto B3880;
      3890: goto B3890;
      3899: goto B3899;
      3909: goto B3909;
      3930: goto B3930;
      3940: goto B3940;
      3949: goto B3949;
      3959: goto B3959;
      3980: goto B3980;
      3990: goto B3990;
      3999: goto B3999;
      4009: goto B4009;
      4022: goto B4022;
      4032: goto B4032;
      4041: goto B4041;
    else D.Trap('invalid continuation') end;
  B3742:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 13+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(3796); goto B3796 end else begin D.Step(3762); goto B3762 end;
  B3762:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*10);
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := D.Check(Int64(v12)+Int64(v10)*10);
    v14 := D.Words[D.Check(Int64(v13)+9)];
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(v14);
    PC := 3779;
    D.Enter(82,D.Frame^);
    Exit;
  B3779:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*10);
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 3787;
    D.Enter(81,D.Frame^);
    Exit;
  B3787:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3762); goto B3762 end else begin D.Step(3796); goto B3796 end;
  B3796:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3849); goto B3849 end else begin D.Step(3806); goto B3806 end;
  B3806:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Cardinal(v5) shl (3 and 31));
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v11) + (2));
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Check(v12);
    if (v13<0) or (v13>D.Words[D.Check(v14+1)]) then D.Trap('dynamic array range');
    v15 := D.Words[v14];
    v16 := LongInt(Cardinal(v13) shl (3 and 31));
    v17 := LongInt(Int64(v15) + (v16));
    v18 := D.Words[D.Check(Int64(v17)+7)];
    D.ResultWord(v2);
    D.ResultWord(v10);
    D.ResultWord(v18);
    PC := 3829;
    D.Enter(82,D.Frame^);
    Exit;
  B3829:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Cardinal(v4) shl (3 and 31));
    v8 := LongInt(Int64(v6) + (v7));
    D.ResultWord(v1);
    D.ResultWord(v8);
    PC := 3840;
    D.Enter(85,D.Frame^);
    Exit;
  B3840:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3806); goto B3806 end else begin D.Step(3849); goto B3849 end;
  B3849:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3899); goto B3899 end else begin D.Step(3859); goto B3859 end;
  B3859:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*13);
    v9 := D.Words[D.Check(Int64(v8)+11)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (4));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := D.Check(Int64(v14)+Int64(v12)*13);
    v16 := D.Words[D.Check(Int64(v15)+12)];
    D.ResultWord(v2);
    D.ResultWord(v9);
    D.ResultWord(v16);
    PC := 3880;
    D.Enter(82,D.Frame^);
    Exit;
  B3880:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 3890;
    D.Enter(87,D.Frame^);
    Exit;
  B3890:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3859); goto B3859 end else begin D.Step(3899); goto B3899 end;
  B3899:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3949); goto B3949 end else begin D.Step(3909); goto B3909 end;
  B3909:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*10);
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (6));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := D.Check(Int64(v14)+Int64(v12)*10);
    v16 := D.Words[D.Check(Int64(v15)+9)];
    D.ResultWord(v2);
    D.ResultWord(v9);
    D.ResultWord(v16);
    PC := 3930;
    D.Enter(82,D.Frame^);
    Exit;
  B3930:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*10);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 3940;
    D.Enter(88,D.Frame^);
    Exit;
  B3940:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3909); goto B3909 end else begin D.Step(3949); goto B3949 end;
  B3949:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3999); goto B3999 end else begin D.Step(3959); goto B3959 end;
  B3959:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*7);
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (8));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Check(v11);
    if (v12<0) or (v12>D.Words[D.Check(v13+1)]) then D.Trap('dynamic array range');
    v14 := D.Words[v13];
    v15 := D.Check(Int64(v14)+Int64(v12)*7);
    v16 := D.Words[D.Check(Int64(v15)+6)];
    D.ResultWord(v2);
    D.ResultWord(v9);
    D.ResultWord(v16);
    PC := 3980;
    D.Enter(82,D.Frame^);
    Exit;
  B3980:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*7);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 3990;
    D.Enter(86,D.Frame^);
    Exit;
  B3990:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3959); goto B3959 end else begin D.Step(3999); goto B3999 end;
  B3999:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4041); goto B4041 end else begin D.Step(4009); goto B4009 end;
  B4009:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*12);
    v9 := D.Words[D.Check(Int64(v8)+11)];
    D.ResultWord(v2);
    D.ResultWord(v9);
    PC := 4022;
    D.Enter(83,D.Frame^);
    Exit;
  B4022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*12);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 4032;
    D.Enter(89,D.Frame^);
    Exit;
  B4032:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4009); goto B4009 end else begin D.Step(4041); goto B4041 end;
  B4041:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine91;
  label B4042, B4062, B4070, B4079, B4089, B4100, B4109, B4119, B4129, B4138, B4148, B4158, B4167, B4177, B4187, B4196, B4206, B4216, B4225;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4042: goto B4042;
      4062: goto B4062;
      4070: goto B4070;
      4079: goto B4079;
      4089: goto B4089;
      4100: goto B4100;
      4109: goto B4109;
      4119: goto B4119;
      4129: goto B4129;
      4138: goto B4138;
      4148: goto B4148;
      4158: goto B4158;
      4167: goto B4167;
      4177: goto B4177;
      4187: goto B4187;
      4196: goto B4196;
      4206: goto B4206;
      4216: goto B4216;
      4225: goto B4225;
    else D.Trap('invalid continuation') end;
  B4042:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 13+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(4079); goto B4079 end else begin D.Step(4062); goto B4062 end;
  B4062:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*10);
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 4070;
    D.Enter(81,D.Frame^);
    Exit;
  B4070:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4062); goto B4062 end else begin D.Step(4079); goto B4079 end;
  B4079:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4109); goto B4109 end else begin D.Step(4089); goto B4089 end;
  B4089:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Cardinal(v4) shl (3 and 31));
    v8 := LongInt(Int64(v6) + (v7));
    D.ResultWord(v1);
    D.ResultWord(v8);
    PC := 4100;
    D.Enter(85,D.Frame^);
    Exit;
  B4100:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4089); goto B4089 end else begin D.Step(4109); goto B4109 end;
  B4109:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4138); goto B4138 end else begin D.Step(4119); goto B4119 end;
  B4119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 4129;
    D.Enter(87,D.Frame^);
    Exit;
  B4129:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4119); goto B4119 end else begin D.Step(4138); goto B4138 end;
  B4138:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4167); goto B4167 end else begin D.Step(4148); goto B4148 end;
  B4148:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*10);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 4158;
    D.Enter(88,D.Frame^);
    Exit;
  B4158:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4148); goto B4148 end else begin D.Step(4167); goto B4167 end;
  B4167:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4196); goto B4196 end else begin D.Step(4177); goto B4177 end;
  B4177:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*7);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 4187;
    D.Enter(86,D.Frame^);
    Exit;
  B4187:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4177); goto B4177 end else begin D.Step(4196); goto B4196 end;
  B4196:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4225); goto B4225 end else begin D.Step(4206); goto B4206 end;
  B4206:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*12);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 4216;
    D.Enter(89,D.Frame^);
    Exit;
  B4216:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4206); goto B4206 end else begin D.Step(4225); goto B4225 end;
  B4225:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B4226, B4246, B4254, B4263, B4273, B4284, B4293, B4303, B4313, B4322, B4332, B4342, B4351, B4361, B4371, B4380, B4390, B4400, B4409;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4226: goto B4226;
      4246: goto B4246;
      4254: goto B4254;
      4263: goto B4263;
      4273: goto B4273;
      4284: goto B4284;
      4293: goto B4293;
      4303: goto B4303;
      4313: goto B4313;
      4322: goto B4322;
      4332: goto B4332;
      4342: goto B4342;
      4351: goto B4351;
      4361: goto B4361;
      4371: goto B4371;
      4380: goto B4380;
      4390: goto B4390;
      4400: goto B4400;
      4409: goto B4409;
    else D.Trap('invalid continuation') end;
  B4226:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 13+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(4263); goto B4263 end else begin D.Step(4246); goto B4246 end;
  B4246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*10);
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 4254;
    D.Enter(43,D.Frame^);
    Exit;
  B4254:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4246); goto B4246 end else begin D.Step(4263); goto B4263 end;
  B4263:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4293); goto B4293 end else begin D.Step(4273); goto B4273 end;
  B4273:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Cardinal(v4) shl (3 and 31));
    v8 := LongInt(Int64(v6) + (v7));
    D.ResultWord(v1);
    D.ResultWord(v8);
    PC := 4284;
    D.Enter(44,D.Frame^);
    Exit;
  B4284:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4273); goto B4273 end else begin D.Step(4293); goto B4293 end;
  B4293:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4322); goto B4322 end else begin D.Step(4303); goto B4303 end;
  B4303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 4313;
    D.Enter(45,D.Frame^);
    Exit;
  B4313:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4303); goto B4303 end else begin D.Step(4322); goto B4322 end;
  B4322:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4351); goto B4351 end else begin D.Step(4332); goto B4332 end;
  B4332:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*10);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 4342;
    D.Enter(47,D.Frame^);
    Exit;
  B4342:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4332); goto B4332 end else begin D.Step(4351); goto B4351 end;
  B4351:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4380); goto B4380 end else begin D.Step(4361); goto B4361 end;
  B4361:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*12);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 4371;
    D.Enter(48,D.Frame^);
    Exit;
  B4371:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4361); goto B4361 end else begin D.Step(4380); goto B4380 end;
  B4380:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4409); goto B4409 end else begin D.Step(4390); goto B4390 end;
  B4390:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*7);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 4400;
    D.Enter(46,D.Frame^);
    Exit;
  B4400:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4390); goto B4390 end else begin D.Step(4409); goto B4409 end;
  B4409:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4410, B4431, B4440, B4449, B4459, B4471, B4480, B4490, B4501, B4510, B4520, B4531, B4540, B4550, B4561, B4570, B4580, B4591, B4600;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4410: goto B4410;
      4431: goto B4431;
      4440: goto B4440;
      4449: goto B4449;
      4459: goto B4459;
      4471: goto B4471;
      4480: goto B4480;
      4490: goto B4490;
      4501: goto B4501;
      4510: goto B4510;
      4520: goto B4520;
      4531: goto B4531;
      4540: goto B4540;
      4550: goto B4550;
      4561: goto B4561;
      4570: goto B4570;
      4580: goto B4580;
      4591: goto B4591;
      4600: goto B4600;
    else D.Trap('invalid continuation') end;
  B4410:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 13+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(4449); goto B4449 end else begin D.Step(4431); goto B4431 end;
  B4431:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*10);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4440;
    D.Enter(35,D.Frame^);
    Exit;
  B4440:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4431); goto B4431 end else begin D.Step(4449); goto B4449 end;
  B4449:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4480); goto B4480 end else begin D.Step(4459); goto B4459 end;
  B4459:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Cardinal(v4) shl (3 and 31));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 4471;
    D.Enter(36,D.Frame^);
    Exit;
  B4471:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4459); goto B4459 end else begin D.Step(4480); goto B4480 end;
  B4480:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4510); goto B4510 end else begin D.Step(4490); goto B4490 end;
  B4490:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*13);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4501;
    D.Enter(37,D.Frame^);
    Exit;
  B4501:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4490); goto B4490 end else begin D.Step(4510); goto B4510 end;
  B4510:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4540); goto B4540 end else begin D.Step(4520); goto B4520 end;
  B4520:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*10);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4531;
    D.Enter(39,D.Frame^);
    Exit;
  B4531:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4520); goto B4520 end else begin D.Step(4540); goto B4540 end;
  B4540:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4570); goto B4570 end else begin D.Step(4550); goto B4550 end;
  B4550:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*12);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4561;
    D.Enter(40,D.Frame^);
    Exit;
  B4561:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4550); goto B4550 end else begin D.Step(4570); goto B4570 end;
  B4570:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4600); goto B4600 end else begin D.Step(4580); goto B4580 end;
  B4580:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4591;
    D.Enter(38,D.Frame^);
    Exit;
  B4591:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4580); goto B4580 end else begin D.Step(4600); goto B4600 end;
  B4600:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B4601, B4615, B4629, B4638, B4649, B4663, B4672, B4683, B4697, B4706, B4717, B4731, B4740, B4751, B4765, B4774, B4785, B4799, B4808, B4819, B4833, B4842;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4601: goto B4601;
      4615: goto B4615;
      4629: goto B4629;
      4638: goto B4638;
      4649: goto B4649;
      4663: goto B4663;
      4672: goto B4672;
      4683: goto B4683;
      4697: goto B4697;
      4706: goto B4706;
      4717: goto B4717;
      4731: goto B4731;
      4740: goto B4740;
      4751: goto B4751;
      4765: goto B4765;
      4774: goto B4774;
      4785: goto B4785;
      4799: goto B4799;
      4808: goto B4808;
      4819: goto B4819;
      4833: goto B4833;
      4842: goto B4842;
    else D.Trap('invalid continuation') end;
  B4601:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.ExternalWord(D.Target(2),3);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4638); goto B4638 end else begin D.Step(4615); goto B4615 end;
  B4615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.ExternalWord(D.Target(2),3);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 4629;
    D.Enter(81,D.Frame^);
    Exit;
  B4629:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4615); goto B4615 end else begin D.Step(4638); goto B4638 end;
  B4638:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.ExternalWord(D.Target(2),7);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4672); goto B4672 end else begin D.Step(4649); goto B4649 end;
  B4649:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(2),6);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.ExternalWord(D.Target(2),7);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 4663;
    D.Enter(85,D.Frame^);
    Exit;
  B4663:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4649); goto B4649 end else begin D.Step(4672); goto B4672 end;
  B4672:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.ExternalWord(D.Target(2),11);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4706); goto B4706 end else begin D.Step(4683); goto B4683 end;
  B4683:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(2),10);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.ExternalWord(D.Target(2),11);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 4697;
    D.Enter(87,D.Frame^);
    Exit;
  B4697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4683); goto B4683 end else begin D.Step(4706); goto B4706 end;
  B4706:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.ExternalWord(D.Target(2),19);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4740); goto B4740 end else begin D.Step(4717); goto B4717 end;
  B4717:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(2),18);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.ExternalWord(D.Target(2),19);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 4731;
    D.Enter(86,D.Frame^);
    Exit;
  B4731:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4717); goto B4717 end else begin D.Step(4740); goto B4740 end;
  B4740:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.ExternalWord(D.Target(2),27);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4774); goto B4774 end else begin D.Step(4751); goto B4751 end;
  B4751:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(2),26);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.ExternalWord(D.Target(2),27);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 4765;
    D.Enter(89,D.Frame^);
    Exit;
  B4765:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4751); goto B4751 end else begin D.Step(4774); goto B4774 end;
  B4774:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.ExternalWord(D.Target(2),15);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4808); goto B4808 end else begin D.Step(4785); goto B4785 end;
  B4785:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(2),14);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.ExternalWord(D.Target(2),15);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 4799;
    D.Enter(88,D.Frame^);
    Exit;
  B4799:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4785); goto B4785 end else begin D.Step(4808); goto B4808 end;
  B4808:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.ExternalWord(D.Target(2),23);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4842); goto B4842 end else begin D.Step(4819); goto B4819 end;
  B4819:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(2),22);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.ExternalWord(D.Target(2),23);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 4833;
    D.Enter(91,D.Frame^);
    Exit;
  B4833:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4819); goto B4819 end else begin D.Step(4842); goto B4842 end;
  B4842:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B4843, B4915;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      4843: goto B4843;
      4915: goto B4915;
    else D.Trap('invalid continuation') end;
  B4843:
    D.Reserve(3);
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := RealBits(v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if RealValue(v6)=0 then D.Trap('real division by zero');
    v7 := RealBits(RealValue(v4) / RealValue(v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := RealBits(RealValue(v7) + RealValue(v9));
    D.Words[D.Check(Int64(v2)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := RealBits(v12);
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    if RealValue(v15)=0 then D.Trap('real division by zero');
    v16 := RealBits(RealValue(v13) / RealValue(v15));
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := RealBits(RealValue(v16) + RealValue(v18));
    D.Words[D.Check(Int64(v11)+5)] := v19;
    v20 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+6)] := v20;
    v21 := D.Reserve(4);
    v22 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v21)+0)] := v22;
    v23 := D.Words[D.Global(30)];
    D.Words[D.Check(Int64(v21)+1)] := v23;
    D.Words[D.Check(Int64(v21)+2)] := 8;
    D.Words[D.Check(Int64(v21)+3)] := 3;
    v24 := D.ExternalWord(D.Target(14),17);
    v25 := D.Pool()+24;
    D.ResultWord(v24);
    D.ResultWord(v25);
    D.ResultWord(14);
    D.SaveValues();
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Check(D.Frame^+5)];
    v28 := D.Words[D.Check(Int64(v27)+4)];
    D.Words[D.Check(Int64(v26)+0)] := v28;
    v29 := D.Words[D.Check(D.Frame^+5)];
    v30 := D.Words[D.Check(Int64(v29)+5)];
    D.Words[D.Check(Int64(v26)+1)] := v30;
    D.RestoreValues(v26);
    D.ResultWord(1);
    PC := 4915;
    D.Invoke(D.Target(4),47);
    Exit;
  B4915:
    D.Release(6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B4918, B4944, B4953, B4959, B4964, B4971, B4976, B4978, B4979, B5022, B5028, B5034, B5040, B5046, B5090;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      4918: goto B4918;
      4944: goto B4944;
      4953: goto B4953;
      4959: goto B4959;
      4964: goto B4964;
      4971: goto B4971;
      4976: goto B4976;
      4978: goto B4978;
      4979: goto B4979;
      5022: goto B5022;
      5028: goto B5028;
      5034: goto B5034;
      5040: goto B5040;
      5046: goto B5046;
      5090: goto B5090;
    else D.Trap('invalid continuation') end;
  B4918:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+17)];
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := RealBits(RealValue(v7) * RealValue(v9));
    D.ResultWord(v10);
    PC := 4944;
    D.Invoke(D.Target(13),14);
    Exit;
  B4944:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := RealBits(RealValue(v3) * RealValue(v5));
    D.ResultWord(v6);
    PC := 4953;
    D.Invoke(D.Target(13),14);
    Exit;
  B4953:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 < 5);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4976); goto B4976 end end else begin D.Step(4959); goto B4959 end;
  B4959:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 5);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4976); goto B4976 end end else begin D.Step(4964); goto B4964 end;
  B4964:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+26)];
    v4 := Ord(v1 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4976); goto B4976 end end else begin D.Step(4971); goto B4971 end;
  B4971:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+27)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(4976); goto B4976 end;
  B4976:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4979); goto B4979 end else begin D.Step(4978); goto B4978 end;
  B4978:
    D.ReturnFrame();
    Exit;
  B4979:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if RealValue(v9)=0 then D.Trap('real division by zero');
    v10 := RealBits(RealValue(v7) / RealValue(v9));
    v11 := Trunc(RealValue(v10));
    v12 := RealBits(v11);
    v13 := RealBits(RealValue(v5) * RealValue(v12));
    D.Words[D.Check(Int64(v1)+(v3))] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    if (v16<0) or (v16>2) then D.Trap('range');
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(Int64(v19)+4)];
    v21 := D.Words[D.Check(D.Frame^+11)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    if RealValue(v22)=0 then D.Trap('real division by zero');
    v23 := RealBits(RealValue(v20) / RealValue(v22));
    v24 := Trunc(RealValue(v23));
    v25 := RealBits(v24);
    v26 := RealBits(RealValue(v18) * RealValue(v25));
    D.Words[D.Check(Int64(v14)+(v16))] := v26;
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := D.Words[D.Check(D.Frame^+7)];
    v29 := D.Words[D.Check(D.Frame^+8)];
    v30 := LongInt(Int64(v29) + (1));
    D.ResultWord(v27);
    D.ResultWord(v28);
    D.ResultWord(v29);
    D.ResultWord(v30);
    PC := 5022;
    D.Enter(12,D.Frame^);
    Exit;
  B5022:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(5034); goto B5034 end else begin D.Step(5028); goto B5028 end;
  B5028:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(5034); goto B5034 end;
  B5034:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(5046); goto B5046 end else begin D.Step(5040); goto B5040 end;
  B5040:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    begin D.Step(5046); goto B5046 end;
  B5046:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.Words[D.Check(Int64(v3)+21)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+18)];
    v8 := D.Words[D.Check(Int64(v7)+22)];
    D.Words[D.Check(Int64(v5)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Check(Int64(v10)+20);
    D.ForwardWords(v9,v11,10);
    v12 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v12)+22)] := 8;
    v13 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v13)+20)] := 1;
    v14 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v14)+21)] := 8;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(Int64(v15)+18)];
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Check(Int64(v17)+20);
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v16);
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    PC := 5090;
    D.Invoke(D.Target(4),32);
    Exit;
  B5090:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v2,v3,10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B5097, B5123, B5132, B5138, B5143, B5150, B5155, B5157, B5158, B5201, B5207, B5213, B5219, B5225, B5269;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      5097: goto B5097;
      5123: goto B5123;
      5132: goto B5132;
      5138: goto B5138;
      5143: goto B5143;
      5150: goto B5150;
      5155: goto B5155;
      5157: goto B5157;
      5158: goto B5158;
      5201: goto B5201;
      5207: goto B5207;
      5213: goto B5213;
      5219: goto B5219;
      5225: goto B5225;
      5269: goto B5269;
    else D.Trap('invalid continuation') end;
  B5097:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+17)];
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := RealBits(RealValue(v7) * RealValue(v9));
    D.ResultWord(v10);
    PC := 5123;
    D.Invoke(D.Target(13),14);
    Exit;
  B5123:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := RealBits(RealValue(v3) * RealValue(v5));
    D.ResultWord(v6);
    PC := 5132;
    D.Invoke(D.Target(13),14);
    Exit;
  B5132:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 < 5);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5155); goto B5155 end end else begin D.Step(5138); goto B5138 end;
  B5138:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 5);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5155); goto B5155 end end else begin D.Step(5143); goto B5143 end;
  B5143:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+26)];
    v4 := Ord(v1 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5155); goto B5155 end end else begin D.Step(5150); goto B5150 end;
  B5150:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+27)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(5155); goto B5155 end;
  B5155:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5158); goto B5158 end else begin D.Step(5157); goto B5157 end;
  B5157:
    D.ReturnFrame();
    Exit;
  B5158:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if RealValue(v9)=0 then D.Trap('real division by zero');
    v10 := RealBits(RealValue(v7) / RealValue(v9));
    v11 := Trunc(RealValue(v10));
    v12 := RealBits(v11);
    v13 := RealBits(RealValue(v5) * RealValue(v12));
    D.Words[D.Check(Int64(v1)+(v3))] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    if (v16<0) or (v16>2) then D.Trap('range');
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(Int64(v19)+4)];
    v21 := D.Words[D.Check(D.Frame^+11)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    if RealValue(v22)=0 then D.Trap('real division by zero');
    v23 := RealBits(RealValue(v20) / RealValue(v22));
    v24 := Trunc(RealValue(v23));
    v25 := RealBits(v24);
    v26 := RealBits(RealValue(v18) * RealValue(v25));
    D.Words[D.Check(Int64(v14)+(v16))] := v26;
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := D.Words[D.Check(D.Frame^+7)];
    v29 := D.Words[D.Check(D.Frame^+8)];
    v30 := LongInt(Int64(v29) + (1));
    D.ResultWord(v27);
    D.ResultWord(v28);
    D.ResultWord(v29);
    D.ResultWord(v30);
    PC := 5201;
    D.Enter(12,D.Frame^);
    Exit;
  B5201:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(5213); goto B5213 end else begin D.Step(5207); goto B5207 end;
  B5207:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(5213); goto B5213 end;
  B5213:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(5225); goto B5225 end else begin D.Step(5219); goto B5219 end;
  B5219:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    begin D.Step(5225); goto B5225 end;
  B5225:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.Words[D.Check(Int64(v3)+21)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+18)];
    v8 := D.Words[D.Check(Int64(v7)+22)];
    D.Words[D.Check(Int64(v5)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Check(Int64(v10)+20);
    D.ForwardWords(v9,v11,10);
    v12 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v12)+22)] := 8;
    v13 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v13)+20)] := 3;
    v14 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v14)+21)] := 8;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(Int64(v15)+18)];
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Check(Int64(v17)+20);
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v16);
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(v21);
    PC := 5269;
    D.Invoke(D.Target(4),32);
    Exit;
  B5269:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v2,v3,10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B5276, B5293, B5301, B5310;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5276: goto B5276;
      5293: goto B5293;
      5301: goto B5301;
      5310: goto B5310;
    else D.Trap('invalid continuation') end;
  B5276:
    D.Reserve(3);
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+74)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(5310); goto B5310 end else begin D.Step(5293); goto B5293 end;
  B5293:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    PC := 5301;
    D.Enter(56,D.Frame^);
    Exit;
  B5301:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5293); goto B5293 end else begin D.Step(5310); goto B5310 end;
  B5310:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B5311;
  begin
    case PC of
      5311: goto B5311;
    else D.Trap('invalid continuation') end;
  B5311:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine92;
  label B5312, B5327, B5337, B5340, B5350, B5357, B5367;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5312: goto B5312;
      5327: goto B5327;
      5337: goto B5337;
      5340: goto B5340;
      5350: goto B5350;
      5357: goto B5357;
      5367: goto B5367;
    else D.Trap('invalid continuation') end;
  B5312:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(5367); goto B5367 end else begin D.Step(5327); goto B5327 end;
  B5327:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := LongInt(Int64(v2) + (12));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5337;
    D.Enter(78,D.Frame^);
    Exit;
  B5337:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5357); goto B5357 end else begin D.Step(5340); goto B5340 end;
  B5340:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(Int64(v2)+20);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 5350;
    D.Enter(82,D.Frame^);
    Exit;
  B5350:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5357;
    D.Enter(81,D.Frame^);
    Exit;
  B5357:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v4 = v6);
    if v7=0 then begin D.Step(5327); goto B5327 end else begin D.Step(5367); goto B5367 end;
  B5367:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine93;
  label B5368, B5383, B5393, B5396, B5406, B5413, B5423;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5368: goto B5368;
      5383: goto B5383;
      5393: goto B5393;
      5396: goto B5396;
      5406: goto B5406;
      5413: goto B5413;
      5423: goto B5423;
    else D.Trap('invalid continuation') end;
  B5368:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(5423); goto B5423 end else begin D.Step(5383); goto B5383 end;
  B5383:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5393;
    D.Enter(78,D.Frame^);
    Exit;
  B5393:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5413); goto B5413 end else begin D.Step(5396); goto B5396 end;
  B5396:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(Int64(v2)+20);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 5406;
    D.Enter(82,D.Frame^);
    Exit;
  B5406:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5413;
    D.Enter(85,D.Frame^);
    Exit;
  B5413:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v4 = v6);
    if v7=0 then begin D.Step(5383); goto B5383 end else begin D.Step(5423); goto B5423 end;
  B5423:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine94;
  label B5424, B5439, B5449, B5452, B5462, B5469, B5479;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5424: goto B5424;
      5439: goto B5439;
      5449: goto B5449;
      5452: goto B5452;
      5462: goto B5462;
      5469: goto B5469;
      5479: goto B5479;
    else D.Trap('invalid continuation') end;
  B5424:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(5479); goto B5479 end else begin D.Step(5439); goto B5439 end;
  B5439:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := LongInt(Int64(v2) + (15));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5449;
    D.Enter(78,D.Frame^);
    Exit;
  B5449:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5469); goto B5469 end else begin D.Step(5452); goto B5452 end;
  B5452:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(Int64(v2)+20);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 5462;
    D.Enter(82,D.Frame^);
    Exit;
  B5462:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5469;
    D.Enter(87,D.Frame^);
    Exit;
  B5469:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v4 = v6);
    if v7=0 then begin D.Step(5439); goto B5439 end else begin D.Step(5479); goto B5479 end;
  B5479:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine95;
  label B5480, B5495, B5505, B5508, B5518, B5525, B5535;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5480: goto B5480;
      5495: goto B5495;
      5505: goto B5505;
      5508: goto B5508;
      5518: goto B5518;
      5525: goto B5525;
      5535: goto B5535;
    else D.Trap('invalid continuation') end;
  B5480:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(5535); goto B5535 end else begin D.Step(5495); goto B5495 end;
  B5495:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := LongInt(Int64(v2) + (9));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5505;
    D.Enter(78,D.Frame^);
    Exit;
  B5505:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5525); goto B5525 end else begin D.Step(5508); goto B5508 end;
  B5508:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(Int64(v2)+20);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 5518;
    D.Enter(82,D.Frame^);
    Exit;
  B5518:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5525;
    D.Enter(86,D.Frame^);
    Exit;
  B5525:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v4 = v6);
    if v7=0 then begin D.Step(5495); goto B5495 end else begin D.Step(5535); goto B5535 end;
  B5535:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine96;
  label B5536, B5551, B5561, B5564, B5572, B5579, B5589;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5536: goto B5536;
      5551: goto B5551;
      5561: goto B5561;
      5564: goto B5564;
      5572: goto B5572;
      5579: goto B5579;
      5589: goto B5589;
    else D.Trap('invalid continuation') end;
  B5536:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(5589); goto B5589 end else begin D.Step(5551); goto B5551 end;
  B5551:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := LongInt(Int64(v2) + (14));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5561;
    D.Enter(78,D.Frame^);
    Exit;
  B5561:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5579); goto B5579 end else begin D.Step(5564); goto B5564 end;
  B5564:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(Int64(v2)+20);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5572;
    D.Enter(83,D.Frame^);
    Exit;
  B5572:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5579;
    D.Enter(89,D.Frame^);
    Exit;
  B5579:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := Ord(v4 = v6);
    if v7=0 then begin D.Step(5551); goto B5551 end else begin D.Step(5589); goto B5589 end;
  B5589:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine97;
  label B5590, B5605, B5615, B5618, B5625, B5635;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5590: goto B5590;
      5605: goto B5605;
      5615: goto B5615;
      5618: goto B5618;
      5625: goto B5625;
      5635: goto B5635;
    else D.Trap('invalid continuation') end;
  B5590:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(5635); goto B5635 end else begin D.Step(5605); goto B5605 end;
  B5605:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5615;
    D.Enter(78,D.Frame^);
    Exit;
  B5615:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5625); goto B5625 end else begin D.Step(5618); goto B5618 end;
  B5618:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 5625;
    D.Enter(90,D.Frame^);
    Exit;
  B5625:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    v7 := Ord(v4 = v6);
    if v7=0 then begin D.Step(5605); goto B5605 end else begin D.Step(5635); goto B5635 end;
  B5635:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B5636, B5655, B5656, B5663, B5666, B5672, B5675, B5694, B5707, B5718, B5731, B5744, B5757, B5770, B5772, B5773, B5785, B5795, B5803, B5811, B5819, B5827, B5835, B5843, B5852, B5862, B5873, B5880, B5886;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5636: goto B5636;
      5655: goto B5655;
      5656: goto B5656;
      5663: goto B5663;
      5666: goto B5666;
      5672: goto B5672;
      5675: goto B5675;
      5694: goto B5694;
      5707: goto B5707;
      5718: goto B5718;
      5731: goto B5731;
      5744: goto B5744;
      5757: goto B5757;
      5770: goto B5770;
      5772: goto B5772;
      5773: goto B5773;
      5785: goto B5785;
      5795: goto B5795;
      5803: goto B5803;
      5811: goto B5811;
      5819: goto B5819;
      5827: goto B5827;
      5835: goto B5835;
      5843: goto B5843;
      5852: goto B5852;
      5862: goto B5862;
      5873: goto B5873;
      5880: goto B5880;
      5886: goto B5886;
    else D.Trap('invalid continuation') end;
  B5636:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+19)];
    if v6=0 then begin D.Step(5656); goto B5656 end else begin D.Step(5655); goto B5655 end;
  B5655:
    D.ReturnFrame();
    Exit;
  B5656:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 5663;
    D.Invoke(D.Target(4),27);
    Exit;
  B5663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5666;
    D.Enter(77,D.Frame^);
    Exit;
  B5666:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    if v3=0 then begin D.Step(5675); goto B5675 end else begin D.Step(5672); goto B5672 end;
  B5672:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5675;
    D.Enter(53,D.Frame^);
    Exit;
  B5675:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+20)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+21)] := 15;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(Int64(v3)+24);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 5694;
    D.Enter(13,D.Frame^);
    Exit;
  B5694:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 5707;
    D.Enter(13,D.Frame^);
    Exit;
  B5707:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v5);
    PC := 5718;
    D.Invoke(D.Target(13),14);
    Exit;
  B5718:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if (v7<0) or (v7>2) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    D.ResultWord(v8);
    PC := 5731;
    D.Invoke(D.Target(13),14);
    Exit;
  B5731:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if (v7<0) or (v7>2) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    D.ResultWord(v8);
    PC := 5744;
    D.Invoke(D.Target(13),14);
    Exit;
  B5744:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if (v7<0) or (v7>2) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    D.ResultWord(v8);
    PC := 5757;
    D.Invoke(D.Target(13),14);
    Exit;
  B5757:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+16)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+72)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(5773); goto B5773 end else begin D.Step(5770); goto B5770 end;
  B5770:
    PC := 5772;
    D.Enter(67,D.Frame^);
    Exit;
  B5772:
    D.ReturnFrame();
    Exit;
  B5773:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5852); goto B5852 end else begin D.Step(5785); goto B5785 end;
  B5785:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    if v7=0 then begin D.Step(5843); goto B5843 end else begin D.Step(5795); goto B5795 end;
  B5795:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    PC := 5803;
    D.Enter(92,D.Frame^);
    Exit;
  B5803:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    PC := 5811;
    D.Enter(93,D.Frame^);
    Exit;
  B5811:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    PC := 5819;
    D.Enter(94,D.Frame^);
    Exit;
  B5819:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    PC := 5827;
    D.Enter(95,D.Frame^);
    Exit;
  B5827:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    PC := 5835;
    D.Enter(96,D.Frame^);
    Exit;
  B5835:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    PC := 5843;
    D.Enter(97,D.Frame^);
    Exit;
  B5843:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5785); goto B5785 end else begin D.Step(5852); goto B5852 end;
  B5852:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(5873); goto B5873 end else begin D.Step(5862); goto B5862 end;
  B5862:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+22)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v3)+21)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 5873;
    D.Enter(51,D.Frame^);
    Exit;
  B5873:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 5880;
    D.Invoke(D.Target(4),27);
    Exit;
  B5880:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    PC := 5886;
    D.Invoke(D.Target(4),16);
    Exit;
  B5886:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B5887, B5901, B5909, B5918;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5887: goto B5887;
      5901: goto B5901;
      5909: goto B5909;
      5918: goto B5918;
    else D.Trap('invalid continuation') end;
  B5887:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+74)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5918); goto B5918 end else begin D.Step(5901); goto B5901 end;
  B5901:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    PC := 5909;
    D.Enter(56,D.Frame^);
    Exit;
  B5909:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5901); goto B5901 end else begin D.Step(5918); goto B5918 end;
  B5918:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B5919, B5941, B5944, B5946, B5961, B5965, B5967, B5982, B5986, B5988, B6003, B6007, B6017, B6020;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      5919: goto B5919;
      5941: goto B5941;
      5944: goto B5944;
      5946: goto B5946;
      5961: goto B5961;
      5965: goto B5965;
      5967: goto B5967;
      5982: goto B5982;
      5986: goto B5986;
      5988: goto B5988;
      6003: goto B6003;
      6007: goto B6007;
      6017: goto B6017;
      6020: goto B6020;
    else D.Trap('invalid continuation') end;
  B5919:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v6 div 4+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+6)] := v8;
    D.CopyWords(v8,v5,v7);
    v9 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+11)] := v9;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 5941;
    D.Invoke(D.Target(14),88);
    Exit;
  B5941:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5946); goto B5946 end else begin D.Step(5944); goto B5944 end;
  B5944:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5946:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(D.Frame^+10);
    v8 := D.Check(D.Frame^+9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 5961;
    D.Invoke(D.Target(11),16);
    Exit;
  B5961:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5967); goto B5967 end else begin D.Step(5965); goto B5965 end;
  B5965:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(D.Frame^+10);
    v8 := D.Check(D.Frame^+9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 5982;
    D.Invoke(D.Target(11),16);
    Exit;
  B5982:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5988); goto B5988 end else begin D.Step(5986); goto B5986 end;
  B5986:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5988:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(D.Frame^+10);
    v8 := D.Check(D.Frame^+9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 6003;
    D.Invoke(D.Target(11),16);
    Exit;
  B6003:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6017); goto B6017 end else begin D.Step(6007); goto B6007 end;
  B6007:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+17)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(Int64(v1)+(v3))] := v6;
    begin D.Step(6017); goto B6017 end;
  B6017:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6020;
    D.Enter(76,D.Frame^);
    Exit;
  B6020:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B6021, B6043, B6046, B6048, B6058;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      6021: goto B6021;
      6043: goto B6043;
      6046: goto B6046;
      6048: goto B6048;
      6058: goto B6058;
    else D.Trap('invalid continuation') end;
  B6021:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v6 div 4+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+6)] := v8;
    D.CopyWords(v8,v5,v7);
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 6043;
    D.Invoke(D.Target(14),88);
    Exit;
  B6043:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6048); goto B6048 end else begin D.Step(6046); goto B6046 end;
  B6046:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B6048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+9);
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6058;
    D.Invoke(D.Target(11),16);
    Exit;
  B6058:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B6060, B6099, B6140, B6154, B6157, B6160;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6060: goto B6060;
      6099: goto B6099;
      6140: goto B6140;
      6154: goto B6154;
      6157: goto B6157;
      6160: goto B6160;
    else D.Trap('invalid continuation') end;
  B6060:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v6 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Reserve(2);
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    D.Words[D.Check(Int64(v7)+0)] := 31;
    v9 := D.Pool()+28;
    D.ResultWord(v9);
    D.ResultWord(3);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v10)+0)] := 0;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 6099;
    D.Invoke(D.Target(11),4);
    Exit;
  B6099:
    D.Release(3);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(5);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 120;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
    D.Words[D.Check(Int64(v2)+3)] := 31;
    v6 := D.Pool()+29;
    D.ResultWord(v6);
    D.ResultWord(7);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v7)+1)] := v10;
    D.RestoreValues(v7);
    D.ResultWord(1);
    PC := 6140;
    D.Invoke(D.Target(14),17);
    Exit;
  B6140:
    D.Release(7);
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+10);
    v4 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6154;
    D.Invoke(D.Target(11),16);
    Exit;
  B6154:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(6160); goto B6160 end else begin D.Step(6157); goto B6157 end;
  B6157:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(6160); goto B6160 end;
  B6160:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B6162, B6177, B6185, B6195, B6202, B6205, B6210, B6213, B6278, B6279;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48: LongInt;
  begin
    case PC of
      6162: goto B6162;
      6177: goto B6177;
      6185: goto B6185;
      6195: goto B6195;
      6202: goto B6202;
      6205: goto B6205;
      6210: goto B6210;
      6213: goto B6213;
      6278: goto B6278;
      6279: goto B6279;
    else D.Trap('invalid continuation') end;
  B6162:
    D.Reserve(5);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+17)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+14)];
    if v4=0 then begin D.Step(6279); goto B6279 end else begin D.Step(6177); goto B6177 end;
  B6177:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := RealBits(RealValue(v2) * RealValue(v4));
    D.ResultWord(v5);
    PC := 6185;
    D.Invoke(D.Target(13),14);
    Exit;
  B6185:
    v1 := D.Argument();
    D.Words[D.Global(32)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := RealBits(RealValue(v3) * RealValue(v5));
    D.ResultWord(v6);
    PC := 6195;
    D.Invoke(D.Target(13),14);
    Exit;
  B6195:
    v1 := D.Argument();
    D.Words[D.Global(33)] := v1;
    v2 := D.Words[D.Global(32)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(6205); goto B6205 end else begin D.Step(6202); goto B6202 end;
  B6202:
    D.Words[D.Global(32)] := 1;
    begin D.Step(6205); goto B6205 end;
  B6205:
    v1 := D.Words[D.Global(33)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6213); goto B6213 end else begin D.Step(6210); goto B6210 end;
  B6210:
    D.Words[D.Global(33)] := 1;
    begin D.Step(6213); goto B6213 end;
  B6213:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := RealBits(v2);
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if RealValue(v5)=0 then D.Trap('real division by zero');
    v6 := RealBits(RealValue(v3) / RealValue(v5));
    v7 := D.Words[D.Global(14)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := RealBits(RealValue(v6) + RealValue(v8));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := RealBits(v11);
    v13 := D.Words[D.Global(14)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    if RealValue(v14)=0 then D.Trap('real division by zero');
    v15 := RealBits(RealValue(v12) / RealValue(v14));
    v16 := D.Words[D.Global(14)];
    v17 := D.Words[D.Check(Int64(v16)+4)];
    v18 := RealBits(RealValue(v15) + RealValue(v17));
    D.Words[D.Check(D.Frame^+5)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    if (v21<0) or (v21>2) then D.Trap('range');
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := D.Words[D.Check(Int64(v25)+0)];
    if RealValue(v26)=0 then D.Trap('real division by zero');
    v27 := RealBits(RealValue(v24) / RealValue(v26));
    v28 := Trunc(RealValue(v27));
    v29 := RealBits(v28);
    v30 := RealBits(RealValue(v23) * RealValue(v29));
    D.Words[D.Check(Int64(v19)+(v21))] := v30;
    v31 := D.Words[D.Check(D.Frame^+6)];
    v32 := D.Words[D.Check(D.Frame^+7)];
    v33 := D.Words[D.Check(Int64(v32)+1)];
    if (v33<0) or (v33>2) then D.Trap('range');
    v34 := D.Words[D.Check(D.Frame^+8)];
    v35 := D.Words[D.Check(Int64(v34)+1)];
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := D.Words[D.Check(D.Frame^+8)];
    v38 := D.Words[D.Check(Int64(v37)+1)];
    if RealValue(v38)=0 then D.Trap('real division by zero');
    v39 := RealBits(RealValue(v36) / RealValue(v38));
    v40 := Trunc(RealValue(v39));
    v41 := RealBits(v40);
    v42 := RealBits(RealValue(v35) * RealValue(v41));
    D.Words[D.Check(Int64(v31)+(v33))] := v42;
    v43 := D.Words[D.Global(14)];
    v44 := D.Words[D.Check(D.Frame^+6)];
    v45 := D.Words[D.Check(D.Frame^+8)];
    v46 := LongInt(Int64(v45) + (7));
    v47 := D.Words[D.Check(D.Frame^+8)];
    v48 := LongInt(Int64(v47) + (8));
    D.ResultWord(v43);
    D.ResultWord(v44);
    D.ResultWord(v46);
    D.ResultWord(v48);
    PC := 6278;
    D.Enter(12,D.Frame^);
    Exit;
  B6278:
    D.ReturnFrame();
    Exit;
  B6279:
    D.Words[D.Global(32)] := 1;
    D.Words[D.Global(33)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine99;
  label B6286, B6325, B6328, B6341, B6363, B6376, B6398;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      6286: goto B6286;
      6325: goto B6325;
      6328: goto B6328;
      6341: goto B6341;
      6363: goto B6363;
      6376: goto B6376;
      6398: goto B6398;
    else D.Trap('invalid continuation') end;
  B6286:
    D.Reserve(2);
    v1 := D.Pool()+31;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Check(Int64(v5)+20);
    D.ForwardWords(v3,v6,10);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.Words[D.Check(Int64(v8)+21)] := 15;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Check(Int64(v12)+20);
    D.ForwardWords(v10,v13,10);
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := D.Check(Int64(v15)+24);
    D.Words[D.Check(D.Frame^+4)] := v16;
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := Ord((v18>=0) and (v18<=3));
    D.ResultWord(v18);
    if v19=0 then begin D.Step(6398); goto B6398 end else begin D.Step(6325); goto B6325 end;
  B6325:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 33;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := -(32);
    D.Words[D.Check(Int64(v2)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+7)] := 0;
    D.ReturnFrame();
    Exit;
  B6341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (33));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := 33;
    v8 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v8)+6)] := 32;
    v9 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v9)+7)] := 0;
    D.ReturnFrame();
    Exit;
  B6363:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 33;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := -(32);
    D.Words[D.Check(Int64(v3)+7)] := v4;
    D.ReturnFrame();
    Exit;
  B6376:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) - (33));
    D.Words[D.Check(Int64(v1)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := 33;
    v8 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v8)+6)] := 0;
    v9 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v9)+7)] := 32;
    D.ReturnFrame();
    Exit;
  B6398:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine98;
  label B6400, B6412, B6424, B6471, B6474, B6481, B6490;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      6400: goto B6400;
      6412: goto B6412;
      6424: goto B6424;
      6471: goto B6471;
      6474: goto B6474;
      6481: goto B6481;
      6490: goto B6490;
    else D.Trap('invalid continuation') end;
  B6400:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v4;
    PC := 6412;
    D.Enter(99,D.Frame^);
    Exit;
  B6412:
    D.Words[D.Global(36)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 6424;
    D.Invoke(D.Target(4),27);
    Exit;
  B6424:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := RealBits(v3);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if RealValue(v6)=0 then D.Trap('real division by zero');
    v7 := RealBits(RealValue(v4) / RealValue(v6));
    v8 := RealBits(RealValue(v2) + RealValue(v7));
    D.Words[D.Check(Int64(v1)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := RealBits(v11);
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    if RealValue(v14)=0 then D.Trap('real division by zero');
    v15 := RealBits(RealValue(v12) / RealValue(v14));
    v16 := RealBits(RealValue(v10) + RealValue(v15));
    D.Words[D.Check(Int64(v9)+4)] := v16;
    v17 := D.Words[D.Global(7)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Global(7)] := v19;
    v20 := D.Words[D.Global(5)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := LongInt(Int64(v20) - (v21));
    D.Words[D.Global(5)] := v22;
    v23 := D.Words[D.Global(8)];
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := LongInt(Int64(v23) - (v24));
    D.Words[D.Global(8)] := v25;
    v26 := D.Words[D.Global(6)];
    v27 := D.Words[D.Check(D.Frame^+7)];
    v28 := LongInt(Int64(v26) - (v27));
    D.Words[D.Global(6)] := v28;
    v29 := D.Words[D.Check(D.Frame^+10)];
    v30 := D.Words[D.Check(Int64(v29)+18)];
    v31 := D.Words[D.Check(D.Frame^+9)];
    v32 := D.Words[D.Check(D.Frame^+6)];
    v33 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v30);
    D.ResultWord(v31);
    D.ResultWord(v32);
    D.ResultWord(v33);
    PC := 6471;
    D.Invoke(D.Target(4),40);
    Exit;
  B6471:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6474;
    D.Enter(56,D.Frame^);
    Exit;
  B6474:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 6481;
    D.Invoke(D.Target(4),27);
    Exit;
  B6481:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v2,v3,10);
    PC := 6490;
    D.Invoke(D.Target(14),91);
    Exit;
  B6490:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine100;
  label B6491, B6514, B6517, B6525, B6533, B6541, B6549, B6559, B6569, B6579, B6589, B6590, B6594, B6612, B6622, B6630, B6640, B6644, B6653, B6661, B6668, B6672, B6678, B6684, B6694, B6698, B6707, B6715, B6722, B6726, B6732, B6740, B6750, B6765, B6772, B6782, B6792, B6807, B6814, B6824, B6826;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6491: goto B6491;
      6514: goto B6514;
      6517: goto B6517;
      6525: goto B6525;
      6533: goto B6533;
      6541: goto B6541;
      6549: goto B6549;
      6559: goto B6559;
      6569: goto B6569;
      6579: goto B6579;
      6589: goto B6589;
      6590: goto B6590;
      6594: goto B6594;
      6612: goto B6612;
      6622: goto B6622;
      6630: goto B6630;
      6640: goto B6640;
      6644: goto B6644;
      6653: goto B6653;
      6661: goto B6661;
      6668: goto B6668;
      6672: goto B6672;
      6678: goto B6678;
      6684: goto B6684;
      6694: goto B6694;
      6698: goto B6698;
      6707: goto B6707;
      6715: goto B6715;
      6722: goto B6722;
      6726: goto B6726;
      6732: goto B6732;
      6740: goto B6740;
      6750: goto B6750;
      6765: goto B6765;
      6772: goto B6772;
      6782: goto B6782;
      6792: goto B6792;
      6807: goto B6807;
      6814: goto B6814;
      6824: goto B6824;
      6826: goto B6826;
    else D.Trap('invalid continuation') end;
  B6491:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+35;
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Check(Int64(v5)+17)];
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) - (128));
    v9 := Ord((v8>=0) and (v8<=19));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(6589); goto B6589 end else begin D.Step(6514); goto B6514 end;
  B6514:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6517:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Global(33)];
    Inc(D.Words[D.Check(v2)],v3);
    begin D.Step(6622); goto B6622 end;
  B6525:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Global(33)];
    Dec(D.Words[D.Check(v2)],v3);
    begin D.Step(6622); goto B6622 end;
  B6533:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Global(32)];
    Dec(D.Words[D.Check(v2)],v3);
    begin D.Step(6622); goto B6622 end;
  B6541:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Global(32)];
    Inc(D.Words[D.Check(v2)],v3);
    begin D.Step(6622); goto B6622 end;
  B6549:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Global(32)];
    v4 := LongInt(Int64(v3) * (10));
    Dec(D.Words[D.Check(v2)],v4);
    begin D.Step(6622); goto B6622 end;
  B6559:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Global(32)];
    v4 := LongInt(Int64(v3) * (10));
    Inc(D.Words[D.Check(v2)],v4);
    begin D.Step(6622); goto B6622 end;
  B6569:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Global(33)];
    v4 := LongInt(Int64(v3) * (10));
    Inc(D.Words[D.Check(v2)],v4);
    begin D.Step(6622); goto B6622 end;
  B6579:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Global(33)];
    v4 := LongInt(Int64(v3) * (10));
    Dec(D.Words[D.Check(v2)],v4);
    begin D.Step(6622); goto B6622 end;
  B6589:
    v1 := D.Argument();
    begin D.Step(6590); goto B6590 end;
  B6590:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    if v2=0 then begin D.Step(6612); goto B6612 end else begin D.Step(6594); goto B6594 end;
  B6594:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Global(32)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) * (v4));
    Inc(D.Words[D.Check(v2)],v5);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v6) + (8));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Global(33)];
    v10 := LongInt(Int64(v8) * (v9));
    Inc(D.Words[D.Check(v7)],v10);
    begin D.Step(6622); goto B6622 end;
  B6612:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) + (8));
    v6 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v5)],v6);
    begin D.Step(6622); goto B6622 end;
  B6622:
    v1 := D.Words[D.Global(14)];
    v2 := D.Check(Int64(v1)+24);
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    if v4=0 then begin D.Step(6740); goto B6740 end else begin D.Step(6630); goto B6630 end;
  B6630:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 > v7);
    if v8=0 then begin D.Step(6661); goto B6661 end else begin D.Step(6640); goto B6640 end;
  B6640:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 6644;
    D.Enter(98,D.Frame^);
    Exit;
  B6644:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(Int64(v1)+7)] := v6;
    PC := 6653;
    D.Enter(32,D.Frame^);
    Exit;
  B6653:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Global(34)] := v3;
    begin D.Step(6684); goto B6684 end;
  B6661:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(6684); goto B6684 end else begin D.Step(6668); goto B6668 end;
  B6668:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 6672;
    D.Enter(98,D.Frame^);
    Exit;
  B6672:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    PC := 6678;
    D.Enter(32,D.Frame^);
    Exit;
  B6678:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Global(34)] := v3;
    begin D.Step(6684); goto B6684 end;
  B6684:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 > v7);
    if v8=0 then begin D.Step(6715); goto B6715 end else begin D.Step(6694); goto B6694 end;
  B6694:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 6698;
    D.Enter(98,D.Frame^);
    Exit;
  B6698:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(Int64(v1)+8)] := v6;
    PC := 6707;
    D.Enter(32,D.Frame^);
    Exit;
  B6707:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Global(35)] := v3;
    begin D.Step(6824); goto B6824 end;
  B6715:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(6824); goto B6824 end else begin D.Step(6722); goto B6722 end;
  B6722:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 6726;
    D.Enter(98,D.Frame^);
    Exit;
  B6726:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+8)] := v3;
    PC := 6732;
    D.Enter(32,D.Frame^);
    Exit;
  B6732:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Global(35)] := v3;
    begin D.Step(6824); goto B6824 end;
  B6740:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 > v7);
    if v8=0 then begin D.Step(6765); goto B6765 end else begin D.Step(6750); goto B6750 end;
  B6750:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Global(32)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    v9 := D.Words[D.Global(32)];
    v10 := LongInt(Int64(v8) * (v9));
    D.Words[D.Check(Int64(v1)+7)] := v10;
    begin D.Step(6782); goto B6782 end;
  B6765:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(6782); goto B6782 end else begin D.Step(6772); goto B6772 end;
  B6772:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(32)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    v6 := D.Words[D.Global(32)];
    v7 := LongInt(Int64(v5) * (v6));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(6782); goto B6782 end;
  B6782:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 > v7);
    if v8=0 then begin D.Step(6807); goto B6807 end else begin D.Step(6792); goto B6792 end;
  B6792:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Global(33)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v6,v7,kdDiv);
    v9 := D.Words[D.Global(33)];
    v10 := LongInt(Int64(v8) * (v9));
    D.Words[D.Check(Int64(v1)+8)] := v10;
    begin D.Step(6824); goto B6824 end;
  B6807:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(6824); goto B6824 end else begin D.Step(6814); goto B6814 end;
  B6814:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Global(33)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    v6 := D.Words[D.Global(33)];
    v7 := LongInt(Int64(v5) * (v6));
    D.Words[D.Check(Int64(v1)+8)] := v7;
    begin D.Step(6824); goto B6824 end;
  B6824:
    PC := 6826;
    D.Enter(33,D.Frame^);
    Exit;
  B6826:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine101;
  label B6827, B6838, B6844, B6888, B6899, B7002, B7011, B7015, B7033, B7042, B7051;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57: LongInt;
  begin
    case PC of
      6827: goto B6827;
      6838: goto B6838;
      6844: goto B6844;
      6888: goto B6888;
      6899: goto B6899;
      7002: goto B7002;
      7011: goto B7011;
      7015: goto B7015;
      7033: goto B7033;
      7042: goto B7042;
      7051: goto B7051;
    else D.Trap('invalid continuation') end;
  B6827:
    D.Reserve(2);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Global(38)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 6838;
    D.Enter(13,D.Frame^);
    Exit;
  B6838:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(37)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6844;
    D.Enter(13,D.Frame^);
    Exit;
  B6844:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Global(39)] := v1;
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(25)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+24)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+17)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    v14 := LongInt(Int64(v10) + (v13));
    v15 := LongInt(Int64(v14) - (50));
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+18)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(Int64(v19)+25)];
    v21 := LongInt(Int64(v18) + (v20));
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(Int64(v22)+17)];
    v24 := D.Words[D.Check(Int64(v23)+8)];
    v25 := LongInt(Int64(v21) + (v24));
    v26 := LongInt(Int64(v25) - (50));
    D.ResultWord(v4);
    D.ResultWord(v15);
    D.ResultWord(v26);
    PC := 6888;
    D.Invoke(D.Target(4),5);
    Exit;
  B6888:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+17)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+17)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 6899;
    D.Enter(13,D.Frame^);
    Exit;
  B6899:
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := RealBits(RealValue(v3) * RealValue(1073741824));
    D.Words[D.Check(Int64(v1)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v8<0) or (v8>2) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+18)];
    v12 := D.Words[D.Check(Int64(v11)+21)];
    v13 := SarLongInt(v12,1 and 31);
    v14 := RealBits(v13);
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    if RealValue(v16)=0 then D.Trap('real division by zero');
    v17 := RealBits(RealValue(v14) / RealValue(v16));
    v18 := RealBits(RealValue(v9) - RealValue(v17));
    D.Words[D.Check(Int64(v5)+3)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    if (v22<0) or (v22>2) then D.Trap('range');
    v23 := D.Words[D.Check(Int64(v20)+(v22))];
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := D.Words[D.Check(Int64(v24)+18)];
    v26 := D.Words[D.Check(Int64(v25)+22)];
    v27 := SarLongInt(v26,1 and 31);
    v28 := RealBits(v27);
    v29 := D.Words[D.Check(D.Frame^+5)];
    v30 := D.Words[D.Check(Int64(v29)+5)];
    if RealValue(v30)=0 then D.Trap('real division by zero');
    v31 := RealBits(RealValue(v28) / RealValue(v30));
    v32 := RealBits(RealValue(v23) - RealValue(v31));
    D.Words[D.Check(Int64(v19)+4)] := v32;
    v33 := D.Words[D.Check(D.Frame^+5)];
    v34 := D.Words[D.Global(14)];
    v35 := D.Words[D.Check(Int64(v34)+0)];
    D.Words[D.Check(Int64(v33)+0)] := v35;
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := D.Words[D.Global(14)];
    v38 := D.Words[D.Check(Int64(v37)+1)];
    D.Words[D.Check(Int64(v36)+1)] := v38;
    v39 := D.Words[D.Check(D.Frame^+5)];
    v40 := D.Words[D.Global(14)];
    v41 := D.Words[D.Check(Int64(v40)+2)];
    D.Words[D.Check(Int64(v39)+2)] := v41;
    v42 := D.Words[D.Check(D.Frame^+5)];
    v43 := D.Words[D.Global(14)];
    v44 := D.Words[D.Check(Int64(v43)+15)];
    D.Words[D.Check(Int64(v42)+15)] := v44;
    v45 := D.Words[D.Check(D.Frame^+5)];
    v46 := D.Words[D.Global(14)];
    v47 := D.Words[D.Check(Int64(v46)+16)];
    D.Words[D.Check(Int64(v45)+16)] := v47;
    v48 := D.Words[D.Check(D.Frame^+5)];
    v49 := D.Words[D.Global(14)];
    v50 := D.Words[D.Check(Int64(v49)+17)];
    D.Words[D.Check(Int64(v48)+17)] := v50;
    v51 := D.Words[D.Check(D.Frame^+5)];
    v52 := D.Words[D.Check(Int64(v51)+17)];
    D.Words[D.Check(Int64(v52)+7)] := 50;
    v53 := D.Words[D.Check(D.Frame^+5)];
    v54 := D.Words[D.Check(Int64(v53)+17)];
    D.Words[D.Check(Int64(v54)+8)] := 50;
    v55 := D.Words[D.Check(D.Frame^+5)];
    v56 := D.Words[D.Check(Int64(v55)+18)];
    v57 := D.Words[D.Global(25)];
    D.ResultWord(v56);
    D.ResultWord(v57);
    PC := 7002;
    D.Invoke(D.Target(4),25);
    Exit;
  B7002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 7011;
    D.Invoke(D.Target(4),12);
    Exit;
  B7011:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    PC := 7015;
    D.Enter(56,D.Frame^);
    Exit;
  B7015:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+20)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+21)] := 8;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+22)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    D.ResultWord(v6);
    PC := 7033;
    D.Invoke(D.Target(4),3);
    Exit;
  B7033:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Global(38)];
    v3 := D.Global(7);
    v4 := D.Global(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7042;
    D.Enter(12,D.Frame^);
    Exit;
  B7042:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Global(37)];
    v3 := D.Global(5);
    v4 := D.Global(6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7051;
    D.Enter(12,D.Frame^);
    Exit;
  B7051:
    v1 := D.Words[D.Global(25)];
    D.Words[D.Global(14)] := v1;
    D.Words[D.Global(40)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine102;
  label B7058;
  begin
    case PC of
      7058: goto B7058;
    else D.Trap('invalid continuation') end;
  B7058:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine103;
  label B7059, B7075, B7081, B7092, B7100, B7113;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      7059: goto B7059;
      7075: goto B7075;
      7081: goto B7081;
      7092: goto B7092;
      7100: goto B7100;
      7113: goto B7113;
    else D.Trap('invalid continuation') end;
  B7059:
    D.Reserve(1);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(Int64(v2)+17)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Check(Int64(v5)+17)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 7075;
    D.Enter(13,D.Frame^);
    Exit;
  B7075:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    PC := 7081;
    D.Invoke(D.Target(4),4);
    Exit;
  B7081:
    v1 := D.Words[D.Global(39)];
    D.Words[D.Global(14)] := v1;
    v2 := D.Words[D.Global(38)];
    v3 := D.Global(7);
    v4 := D.Global(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7092;
    D.Enter(12,D.Frame^);
    Exit;
  B7092:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(37)];
    v3 := D.Global(5);
    v4 := D.Global(6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 7100;
    D.Enter(12,D.Frame^);
    Exit;
  B7100:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    v5 := LongInt(Int64(v4) + (7));
    v6 := D.Words[D.Global(14)];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    v8 := LongInt(Int64(v7) + (8));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 7113;
    D.Enter(12,D.Frame^);
    Exit;
  B7113:
    D.Words[D.Global(40)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine104;
  label B7117, B7122, B7127, B7129, B7130, B7135;
  var v1, v2: LongInt;
  begin
    case PC of
      7117: goto B7117;
      7122: goto B7122;
      7127: goto B7127;
      7129: goto B7129;
      7130: goto B7130;
      7135: goto B7135;
    else D.Trap('invalid continuation') end;
  B7117:
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(7130); goto B7130 end else begin D.Step(7122); goto B7122 end;
  B7122:
    v1 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    PC := 7127;
    D.Invoke(D.Target(4),3);
    Exit;
  B7127:
    PC := 7129;
    D.Enter(33,D.Frame^);
    Exit;
  B7129:
    D.ReturnFrame();
    Exit;
  B7130:
    v1 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    PC := 7135;
    D.Invoke(D.Target(4),4);
    Exit;
  B7135:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine105;
  label B7136, B7161;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      7136: goto B7136;
      7161: goto B7161;
    else D.Trap('invalid continuation') end;
  B7136:
    D.Reserve(1);
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+17)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+18)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+17)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := LongInt(Int64(v10) + (v13));
    D.ResultWord(v7);
    D.ResultWord(v14);
    PC := 7161;
    D.Invoke(D.Target(17),3);
    Exit;
  B7161:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine106;
  label B7162, B7187;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      7162: goto B7162;
      7187: goto B7187;
    else D.Trap('invalid continuation') end;
  B7162:
    D.Reserve(1);
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+17)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+18)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+17)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := LongInt(Int64(v10) + (v13));
    D.ResultWord(v7);
    D.ResultWord(v14);
    PC := 7187;
    D.Invoke(D.Target(17),2);
    Exit;
  B7187:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine107;
  label B7188, B7213;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      7188: goto B7188;
      7213: goto B7213;
    else D.Trap('invalid continuation') end;
  B7188:
    D.Reserve(1);
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+17)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+18)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+17)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := LongInt(Int64(v10) + (v13));
    D.ResultWord(v7);
    D.ResultWord(v14);
    PC := 7213;
    D.Invoke(D.Target(17),1);
    Exit;
  B7213:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine108;
  label B7214, B7239;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      7214: goto B7214;
      7239: goto B7239;
    else D.Trap('invalid continuation') end;
  B7214:
    D.Reserve(1);
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+17)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+18)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+17)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := LongInt(Int64(v10) + (v13));
    D.ResultWord(v7);
    D.ResultWord(v14);
    PC := 7239;
    D.Invoke(D.Target(17),5);
    Exit;
  B7239:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine109;
  label B7240, B7265;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      7240: goto B7240;
      7265: goto B7265;
    else D.Trap('invalid continuation') end;
  B7240:
    D.Reserve(1);
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+17)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+18)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+17)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := LongInt(Int64(v10) + (v13));
    D.ResultWord(v7);
    D.ResultWord(v14);
    PC := 7265;
    D.Invoke(D.Target(17),4);
    Exit;
  B7265:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B7266, B7284, B7289, B7310, B7317, B7322, B7349, B7359, B7361, B7368, B7370, B7394, B7399, B7403, B7409, B7414, B7418, B7425, B7431, B7435, B7437, B7444, B7463, B7469, B7472, B7476, B7479, B7481, B7484, B7493, B7503, B7507, B7510, B7517, B7521, B7523, B7540, B7542, B7549, B7551, B7554, B7563, B7570, B7574, B7576, B7583, B7585, B7592, B7596, B7598, B7601, B7603, B7605, B7624, B7626, B7633, B7638, B7640, B7647, B7649, B7656, B7668, B7677, B7679, B7686, B7698, B7707, B7710, B7717, B7729, B7738, B7741, B7748, B7760, B7769, B7772, B7779, B7791, B7800, B7803, B7810, B7822, B7831, B7834, B7835, B7838, B7840, B7870, B7880, B7882, B7886, B7888, B7895, B7902, B7904, B7911;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      7266: goto B7266;
      7284: goto B7284;
      7289: goto B7289;
      7310: goto B7310;
      7317: goto B7317;
      7322: goto B7322;
      7349: goto B7349;
      7359: goto B7359;
      7361: goto B7361;
      7368: goto B7368;
      7370: goto B7370;
      7394: goto B7394;
      7399: goto B7399;
      7403: goto B7403;
      7409: goto B7409;
      7414: goto B7414;
      7418: goto B7418;
      7425: goto B7425;
      7431: goto B7431;
      7435: goto B7435;
      7437: goto B7437;
      7444: goto B7444;
      7463: goto B7463;
      7469: goto B7469;
      7472: goto B7472;
      7476: goto B7476;
      7479: goto B7479;
      7481: goto B7481;
      7484: goto B7484;
      7493: goto B7493;
      7503: goto B7503;
      7507: goto B7507;
      7510: goto B7510;
      7517: goto B7517;
      7521: goto B7521;
      7523: goto B7523;
      7540: goto B7540;
      7542: goto B7542;
      7549: goto B7549;
      7551: goto B7551;
      7554: goto B7554;
      7563: goto B7563;
      7570: goto B7570;
      7574: goto B7574;
      7576: goto B7576;
      7583: goto B7583;
      7585: goto B7585;
      7592: goto B7592;
      7596: goto B7596;
      7598: goto B7598;
      7601: goto B7601;
      7603: goto B7603;
      7605: goto B7605;
      7624: goto B7624;
      7626: goto B7626;
      7633: goto B7633;
      7638: goto B7638;
      7640: goto B7640;
      7647: goto B7647;
      7649: goto B7649;
      7656: goto B7656;
      7668: goto B7668;
      7677: goto B7677;
      7679: goto B7679;
      7686: goto B7686;
      7698: goto B7698;
      7707: goto B7707;
      7710: goto B7710;
      7717: goto B7717;
      7729: goto B7729;
      7738: goto B7738;
      7741: goto B7741;
      7748: goto B7748;
      7760: goto B7760;
      7769: goto B7769;
      7772: goto B7772;
      7779: goto B7779;
      7791: goto B7791;
      7800: goto B7800;
      7803: goto B7803;
      7810: goto B7810;
      7822: goto B7822;
      7831: goto B7831;
      7834: goto B7834;
      7835: goto B7835;
      7838: goto B7838;
      7840: goto B7840;
      7870: goto B7870;
      7880: goto B7880;
      7882: goto B7882;
      7886: goto B7886;
      7888: goto B7888;
      7895: goto B7895;
      7902: goto B7902;
      7904: goto B7904;
      7911: goto B7911;
    else D.Trap('invalid continuation') end;
  B7266:
    D.SaveValues();
    D.Reserve(10);
    v1 := D.Pool()+58;
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := v3 div 4+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.CopyWords(v5,v2,v4);
    v6 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+13)] := v6;
    PC := 7284;
    D.Invoke(D.Target(14),91);
    Exit;
  B7284:
    D.Words[D.Global(40)] := 0;
    PC := 7289;
    D.Enter(32,D.Frame^);
    Exit;
  B7289:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+22)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v5)+20)] := 2;
    v6 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v6)+21)] := 8;
    PC := 7310;
    D.Enter(33,D.Frame^);
    Exit;
  B7310:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 7317;
    D.Invoke(D.Target(4),27);
    Exit;
  B7317:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(7370); goto B7370 end else begin D.Step(7322); goto B7322 end;
  B7322:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+55;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 7349;
    D.Invoke(D.Target(11),4);
    Exit;
  B7349:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    PC := 7359;
    D.Enter(26,D.Frame^);
    Exit;
  B7359:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7370); goto B7370 end else begin D.Step(7361); goto B7361 end;
  B7361:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 7368;
    D.Invoke(D.Target(4),27);
    Exit;
  B7368:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7370:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v5 := D.Words[D.Global(32)];
    v6 := Ord(v5 < 10);
    if v6=0 then begin D.Step(7399); goto B7399 end else begin D.Step(7394); goto B7394 end;
  B7394:
    D.Words[D.Global(41)] := 10;
    begin D.Step(7403); goto B7403 end;
  B7399:
    v1 := D.Words[D.Global(32)];
    D.Words[D.Global(41)] := v1;
    begin D.Step(7403); goto B7403 end;
  B7403:
    v1 := D.Words[D.Global(33)];
    v2 := Ord(v1 < 10);
    if v2=0 then begin D.Step(7414); goto B7414 end else begin D.Step(7409); goto B7409 end;
  B7409:
    D.Words[D.Global(42)] := 10;
    begin D.Step(7418); goto B7418 end;
  B7414:
    v1 := D.Words[D.Global(33)];
    D.Words[D.Global(42)] := v1;
    begin D.Step(7418); goto B7418 end;
  B7418:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7425;
    D.IndirectCall();
    Exit;
  B7425:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(41)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(7435); goto B7435 end end else begin D.Step(7431); goto B7431 end;
  B7431:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Global(42)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(7435); goto B7435 end;
  B7435:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7469); goto B7469 end else begin D.Step(7437); goto B7437 end;
  B7437:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7444;
    D.IndirectCall();
    Exit;
  B7444:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 7463;
    D.IndirectCall();
    Exit;
  B7463:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(7425); goto B7425 end;
  B7469:
    PC := 7472;
    D.Invoke(D.Target(9),5);
    Exit;
  B7472:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(7481); goto B7481 end end else begin D.Step(7476); goto B7476 end;
  B7476:
    PC := 7479;
    D.Invoke(D.Target(10),2);
    Exit;
  B7479:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    D.ResultWord(v2);
    begin D.Step(7481); goto B7481 end;
  B7481:
    v1 := D.Argument();
    if v1=0 then begin PC := 7967; Exit end else begin D.Step(7484); goto B7484 end;
  B7484:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7493;
    D.Invoke(D.Target(14),90);
    Exit;
  B7493:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) - (13));
    v3 := Ord((v2>=0) and (v2<=131));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(7834); goto B7834 end else begin D.Step(7503); goto B7503 end;
  B7503:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B7507:
    PC := 7510;
    D.Invoke(D.Target(14),91);
    Exit;
  B7510:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7517;
    D.IndirectCall();
    Exit;
  B7517:
    v1 := D.Words[D.Global(40)];
    if v1=0 then begin D.Step(7542); goto B7542 end else begin D.Step(7521); goto B7521 end;
  B7521:
    PC := 7523;
    D.Enter(103,D.Frame^);
    Exit;
  B7523:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v5);
    v6 := D.Words[D.Global(34)];
    v7 := D.Words[D.Global(35)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 7540;
    D.IndirectCall();
    Exit;
  B7540:
    begin D.Step(7425); goto B7425 end;
  B7542:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 7549;
    D.Invoke(D.Target(4),27);
    Exit;
  B7549:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7551:
    PC := 7554;
    D.Invoke(D.Target(14),91);
    Exit;
  B7554:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 7563;
    D.Enter(13,D.Frame^);
    Exit;
  B7563:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7570;
    D.IndirectCall();
    Exit;
  B7570:
    v1 := D.Words[D.Global(40)];
    if v1=0 then begin D.Step(7576); goto B7576 end else begin D.Step(7574); goto B7574 end;
  B7574:
    PC := 7576;
    D.Enter(103,D.Frame^);
    Exit;
  B7576:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 7583;
    D.Invoke(D.Target(4),27);
    Exit;
  B7583:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7585:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7592;
    D.IndirectCall();
    Exit;
  B7592:
    v1 := D.Words[D.Global(40)];
    if v1=0 then begin D.Step(7598); goto B7598 end else begin D.Step(7596); goto B7596 end;
  B7596:
    PC := 7598;
    D.Enter(103,D.Frame^);
    Exit;
  B7598:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    PC := 7601;
    D.IndirectCall();
    Exit;
  B7601:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7605); goto B7605 end else begin D.Step(7603); goto B7603 end;
  B7603:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B7605:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 7624;
    D.IndirectCall();
    Exit;
  B7624:
    begin D.Step(7425); goto B7425 end;
  B7626:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7633;
    D.IndirectCall();
    Exit;
  B7633:
    v1 := D.Words[D.Global(40)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(7425); goto B7425 end else begin D.Step(7638); goto B7638 end;
  B7638:
    PC := 7640;
    D.Enter(101,D.Frame^);
    Exit;
  B7640:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7647;
    D.IndirectCall();
    Exit;
  B7647:
    begin D.Step(7425); goto B7425 end;
  B7649:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7656;
    D.IndirectCall();
    Exit;
  B7656:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 7668;
    D.Enter(109,D.Frame^);
    Exit;
  B7668:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 7677;
    D.IndirectCall();
    Exit;
  B7677:
    begin D.Step(7425); goto B7425 end;
  B7679:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7686;
    D.IndirectCall();
    Exit;
  B7686:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 7698;
    D.Enter(108,D.Frame^);
    Exit;
  B7698:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 7707;
    D.IndirectCall();
    Exit;
  B7707:
    begin D.Step(7425); goto B7425 end;
  B7710:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7717;
    D.IndirectCall();
    Exit;
  B7717:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 7729;
    D.Enter(104,D.Frame^);
    Exit;
  B7729:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 7738;
    D.IndirectCall();
    Exit;
  B7738:
    begin D.Step(7425); goto B7425 end;
  B7741:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7748;
    D.IndirectCall();
    Exit;
  B7748:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 7760;
    D.Enter(105,D.Frame^);
    Exit;
  B7760:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 7769;
    D.IndirectCall();
    Exit;
  B7769:
    begin D.Step(7425); goto B7425 end;
  B7772:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7779;
    D.IndirectCall();
    Exit;
  B7779:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 7791;
    D.Enter(106,D.Frame^);
    Exit;
  B7791:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 7800;
    D.IndirectCall();
    Exit;
  B7800:
    begin D.Step(7425); goto B7425 end;
  B7803:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7810;
    D.IndirectCall();
    Exit;
  B7810:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 7822;
    D.Enter(107,D.Frame^);
    Exit;
  B7822:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 7831;
    D.IndirectCall();
    Exit;
  B7831:
    begin D.Step(7425); goto B7425 end;
  B7834:
    v1 := D.Argument();
    begin D.Step(7835); goto B7835 end;
  B7835:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 7838;
    D.Enter(75,D.Frame^);
    Exit;
  B7838:
    v1 := D.Argument();
    if v1=0 then begin PC := 7928; Exit end else begin D.Step(7840); goto B7840 end;
  B7840:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+56;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.Words[D.Check(Int64(v5)+1)] := 0;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 7870;
    D.Invoke(D.Target(11),4);
    Exit;
  B7870:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    PC := 7880;
    D.Enter(26,D.Frame^);
    Exit;
  B7880:
    v1 := D.Argument();
    if v1=0 then begin D.Step(7904); goto B7904 end else begin D.Step(7882); goto B7882 end;
  B7882:
    v1 := D.Words[D.Global(40)];
    if v1=0 then begin D.Step(7888); goto B7888 end else begin D.Step(7886); goto B7886 end;
  B7886:
    PC := 7888;
    D.Enter(103,D.Frame^);
    Exit;
  B7888:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7895;
    D.IndirectCall();
    Exit;
  B7895:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 7902;
    D.Invoke(D.Target(4),27);
    Exit;
  B7902:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B7904:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7911;
    D.IndirectCall();
    Exit;
  B7911:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v5);
    v6 := D.Words[D.Global(34)];
    v7 := D.Words[D.Global(35)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 7928;
    D.IndirectCall();
    Exit;
  end;
  procedure Routine28_1;
  label B7928, B7933, B7954, B7961, B7967, B7975, B7981, B7984, B7991, B8010;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      7928: goto B7928;
      7933: goto B7933;
      7954: goto B7954;
      7961: goto B7961;
      7967: goto B7967;
      7975: goto B7975;
      7981: goto B7981;
      7984: goto B7984;
      7991: goto B7991;
      8010: goto B8010;
    else D.Trap('invalid continuation') end;
  B7928:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7933;
    D.Enter(100,D.Frame^);
    Exit;
  B7933:
    v1 := D.Words[D.Global(34)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := Abs(v4);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Global(35)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := Abs(v9);
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Global(36)];
    if v11=0 then begin PC := 7425; Exit end else begin D.Step(7954); goto B7954 end;
  B7954:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7961;
    D.IndirectCall();
    Exit;
  B7961:
    D.Words[D.Global(36)] := 0;
    begin PC := 7425; Exit end;
  B7967:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Global(34)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(7981); goto B7981 end end else begin D.Step(7975); goto B7975 end;
  B7975:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Global(35)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(7981); goto B7981 end;
  B7981:
    v1 := D.Argument();
    if v1=0 then begin PC := 7425; Exit end else begin D.Step(7984); goto B7984 end;
  B7984:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 7991;
    D.IndirectCall();
    Exit;
  B7991:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 8010;
    D.IndirectCall();
    Exit;
  B8010:
    begin PC := 7425; Exit end;
  end;
  procedure Routine110;
  label B8013, B8029, B8035, B8047, B8050, B8056, B8078, B8084, B8105;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      8013: goto B8013;
      8029: goto B8029;
      8035: goto B8035;
      8047: goto B8047;
      8050: goto B8050;
      8056: goto B8056;
      8078: goto B8078;
      8084: goto B8084;
      8105: goto B8105;
    else D.Trap('invalid continuation') end;
  B8013:
    D.Reserve(1);
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+12)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 8029;
    D.Enter(13,D.Frame^);
    Exit;
  B8029:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(8050); goto B8050 end else begin D.Step(8035); goto B8035 end;
  B8035:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) - (3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+12)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 8047;
    D.Invoke(D.Target(7),4);
    Exit;
  B8047:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B8050:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(8078); goto B8078 end else begin D.Step(8056); goto B8056 end;
  B8056:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>2) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) - (3));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    if (v12<0) or (v12>2) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v10)+(v12))];
    v14 := RealBits(RealValue(v7) - RealValue(v13));
    v15 := RealBits(Abs(RealValue(v14)));
    D.Words[D.Check(Int64(v2)+0)] := v15;
    D.ReturnFrame();
    Exit;
  B8078:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(8105); goto B8105 end else begin D.Step(8084); goto B8084 end;
  B8084:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    if (v6<0) or (v6>2) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) - (3));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    if (v12<0) or (v12>2) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v10)+(v12))];
    v14 := RealBits(RealValue(v7) - RealValue(v13));
    v15 := RealBits(Abs(RealValue(v14)));
    D.Words[D.Check(Int64(v2)+0)] := v15;
    begin D.Step(8105); goto B8105 end;
  B8105:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B8106, B8150, B8155, B8176, B8183, B8188, B8215, B8224, B8227, B8229, B8236, B8238, B8262, B8267, B8271, B8277, B8282, B8286, B8293, B8299, B8303, B8305, B8312, B8331, B8337, B8340, B8344, B8347, B8349, B8352, B8361, B8371, B8375, B8378, B8385, B8387, B8391, B8393, B8400, B8402, B8409, B8413, B8415, B8418, B8420, B8422, B8441, B8443, B8446, B8453, B8457, B8459, B8476, B8478, B8485, B8487, B8494, B8499, B8501, B8508, B8510, B8517, B8529, B8538, B8540, B8547, B8559, B8568, B8571, B8578, B8590, B8599, B8602, B8609, B8621, B8630, B8633, B8640, B8652, B8661, B8664, B8671, B8683, B8692, B8695, B8696, B8699, B8701, B8731, B8743, B8745, B8749, B8751, B8758, B8765, B8767;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      8106: goto B8106;
      8150: goto B8150;
      8155: goto B8155;
      8176: goto B8176;
      8183: goto B8183;
      8188: goto B8188;
      8215: goto B8215;
      8224: goto B8224;
      8227: goto B8227;
      8229: goto B8229;
      8236: goto B8236;
      8238: goto B8238;
      8262: goto B8262;
      8267: goto B8267;
      8271: goto B8271;
      8277: goto B8277;
      8282: goto B8282;
      8286: goto B8286;
      8293: goto B8293;
      8299: goto B8299;
      8303: goto B8303;
      8305: goto B8305;
      8312: goto B8312;
      8331: goto B8331;
      8337: goto B8337;
      8340: goto B8340;
      8344: goto B8344;
      8347: goto B8347;
      8349: goto B8349;
      8352: goto B8352;
      8361: goto B8361;
      8371: goto B8371;
      8375: goto B8375;
      8378: goto B8378;
      8385: goto B8385;
      8387: goto B8387;
      8391: goto B8391;
      8393: goto B8393;
      8400: goto B8400;
      8402: goto B8402;
      8409: goto B8409;
      8413: goto B8413;
      8415: goto B8415;
      8418: goto B8418;
      8420: goto B8420;
      8422: goto B8422;
      8441: goto B8441;
      8443: goto B8443;
      8446: goto B8446;
      8453: goto B8453;
      8457: goto B8457;
      8459: goto B8459;
      8476: goto B8476;
      8478: goto B8478;
      8485: goto B8485;
      8487: goto B8487;
      8494: goto B8494;
      8499: goto B8499;
      8501: goto B8501;
      8508: goto B8508;
      8510: goto B8510;
      8517: goto B8517;
      8529: goto B8529;
      8538: goto B8538;
      8540: goto B8540;
      8547: goto B8547;
      8559: goto B8559;
      8568: goto B8568;
      8571: goto B8571;
      8578: goto B8578;
      8590: goto B8590;
      8599: goto B8599;
      8602: goto B8602;
      8609: goto B8609;
      8621: goto B8621;
      8630: goto B8630;
      8633: goto B8633;
      8640: goto B8640;
      8652: goto B8652;
      8661: goto B8661;
      8664: goto B8664;
      8671: goto B8671;
      8683: goto B8683;
      8692: goto B8692;
      8695: goto B8695;
      8696: goto B8696;
      8699: goto B8699;
      8701: goto B8701;
      8731: goto B8731;
      8743: goto B8743;
      8745: goto B8745;
      8749: goto B8749;
      8751: goto B8751;
      8758: goto B8758;
      8765: goto B8765;
      8767: goto B8767;
    else D.Trap('invalid continuation') end;
  B8106:
    D.SaveValues();
    D.Reserve(11);
    v1 := D.Pool()+193;
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Reserve(3);
    D.Words[D.Check(D.Frame^-3)] := v3;
    D.ForwardWords(v3,v2,3);
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Reserve(v6);
    D.Store(v6);
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Take();
    D.ForwardWords(v7,v8,v9);
    D.Words[D.Check(D.Frame^-1)] := v7;
    v10 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+13)] := v11;
    PC := 8150;
    D.Invoke(D.Target(14),91);
    Exit;
  B8150:
    D.Words[D.Global(40)] := 0;
    PC := 8155;
    D.Enter(32,D.Frame^);
    Exit;
  B8155:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+22)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v5)+20)] := 2;
    v6 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v6)+21)] := 8;
    PC := 8176;
    D.Enter(33,D.Frame^);
    Exit;
  B8176:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 8183;
    D.Invoke(D.Target(4),27);
    Exit;
  B8183:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(8238); goto B8238 end else begin D.Step(8188); goto B8188 end;
  B8188:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+190;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 8215;
    D.Invoke(D.Target(11),4);
    Exit;
  B8215:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    begin D.Step(8224); goto B8224 end;
  B8224:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 8227;
    D.Enter(24,D.Frame^);
    Exit;
  B8227:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8238); goto B8238 end else begin D.Step(8229); goto B8229 end;
  B8229:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 8236;
    D.Invoke(D.Target(4),27);
    Exit;
  B8236:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8238:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v5 := D.Words[D.Global(32)];
    v6 := Ord(v5 < 10);
    if v6=0 then begin D.Step(8267); goto B8267 end else begin D.Step(8262); goto B8262 end;
  B8262:
    D.Words[D.Global(41)] := 10;
    begin D.Step(8271); goto B8271 end;
  B8267:
    v1 := D.Words[D.Global(32)];
    D.Words[D.Global(41)] := v1;
    begin D.Step(8271); goto B8271 end;
  B8271:
    v1 := D.Words[D.Global(33)];
    v2 := Ord(v1 < 10);
    if v2=0 then begin D.Step(8282); goto B8282 end else begin D.Step(8277); goto B8277 end;
  B8277:
    D.Words[D.Global(42)] := 10;
    begin D.Step(8286); goto B8286 end;
  B8282:
    v1 := D.Words[D.Global(33)];
    D.Words[D.Global(42)] := v1;
    begin D.Step(8286); goto B8286 end;
  B8286:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8293;
    D.IndirectCall();
    Exit;
  B8293:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(41)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(8303); goto B8303 end end else begin D.Step(8299); goto B8299 end;
  B8299:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(42)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(8303); goto B8303 end;
  B8303:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8337); goto B8337 end else begin D.Step(8305); goto B8305 end;
  B8305:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8312;
    D.IndirectCall();
    Exit;
  B8312:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 8331;
    D.IndirectCall();
    Exit;
  B8331:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(8293); goto B8293 end;
  B8337:
    PC := 8340;
    D.Invoke(D.Target(9),5);
    Exit;
  B8340:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(8349); goto B8349 end end else begin D.Step(8344); goto B8344 end;
  B8344:
    PC := 8347;
    D.Invoke(D.Target(10),2);
    Exit;
  B8347:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    D.ResultWord(v2);
    begin D.Step(8349); goto B8349 end;
  B8349:
    v1 := D.Argument();
    if v1=0 then begin PC := 8830; Exit end else begin D.Step(8352); goto B8352 end;
  B8352:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8361;
    D.Invoke(D.Target(14),90);
    Exit;
  B8361:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) - (13));
    v3 := Ord((v2>=0) and (v2<=131));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(8695); goto B8695 end else begin D.Step(8371); goto B8371 end;
  B8371:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B8375:
    PC := 8378;
    D.Invoke(D.Target(14),91);
    Exit;
  B8378:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8385;
    D.IndirectCall();
    Exit;
  B8385:
    PC := 8387;
    D.Enter(110,D.Frame^);
    Exit;
  B8387:
    v1 := D.Words[D.Global(40)];
    if v1=0 then begin D.Step(8393); goto B8393 end else begin D.Step(8391); goto B8391 end;
  B8391:
    PC := 8393;
    D.Enter(103,D.Frame^);
    Exit;
  B8393:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 8400;
    D.Invoke(D.Target(4),27);
    Exit;
  B8400:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8402:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8409;
    D.IndirectCall();
    Exit;
  B8409:
    v1 := D.Words[D.Global(40)];
    if v1=0 then begin D.Step(8415); goto B8415 end else begin D.Step(8413); goto B8413 end;
  B8413:
    PC := 8415;
    D.Enter(103,D.Frame^);
    Exit;
  B8415:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    PC := 8418;
    D.IndirectCall();
    Exit;
  B8418:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8422); goto B8422 end else begin D.Step(8420); goto B8420 end;
  B8420:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8422:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 8441;
    D.IndirectCall();
    Exit;
  B8441:
    begin D.Step(8293); goto B8293 end;
  B8443:
    PC := 8446;
    D.Invoke(D.Target(14),91);
    Exit;
  B8446:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8453;
    D.IndirectCall();
    Exit;
  B8453:
    v1 := D.Words[D.Global(40)];
    if v1=0 then begin D.Step(8478); goto B8478 end else begin D.Step(8457); goto B8457 end;
  B8457:
    PC := 8459;
    D.Enter(103,D.Frame^);
    Exit;
  B8459:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v5);
    v6 := D.Words[D.Global(34)];
    v7 := D.Words[D.Global(35)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 8476;
    D.IndirectCall();
    Exit;
  B8476:
    begin D.Step(8293); goto B8293 end;
  B8478:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 8485;
    D.Invoke(D.Target(4),27);
    Exit;
  B8485:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8487:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8494;
    D.IndirectCall();
    Exit;
  B8494:
    v1 := D.Words[D.Global(40)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(8293); goto B8293 end else begin D.Step(8499); goto B8499 end;
  B8499:
    PC := 8501;
    D.Enter(101,D.Frame^);
    Exit;
  B8501:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8508;
    D.IndirectCall();
    Exit;
  B8508:
    begin D.Step(8293); goto B8293 end;
  B8510:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8517;
    D.IndirectCall();
    Exit;
  B8517:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 8529;
    D.Enter(109,D.Frame^);
    Exit;
  B8529:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 8538;
    D.IndirectCall();
    Exit;
  B8538:
    begin D.Step(8293); goto B8293 end;
  B8540:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8547;
    D.IndirectCall();
    Exit;
  B8547:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 8559;
    D.Enter(108,D.Frame^);
    Exit;
  B8559:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 8568;
    D.IndirectCall();
    Exit;
  B8568:
    begin D.Step(8293); goto B8293 end;
  B8571:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8578;
    D.IndirectCall();
    Exit;
  B8578:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 8590;
    D.Enter(104,D.Frame^);
    Exit;
  B8590:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 8599;
    D.IndirectCall();
    Exit;
  B8599:
    begin D.Step(8293); goto B8293 end;
  B8602:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8609;
    D.IndirectCall();
    Exit;
  B8609:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 8621;
    D.Enter(105,D.Frame^);
    Exit;
  B8621:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 8630;
    D.IndirectCall();
    Exit;
  B8630:
    begin D.Step(8293); goto B8293 end;
  B8633:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8640;
    D.IndirectCall();
    Exit;
  B8640:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 8652;
    D.Enter(106,D.Frame^);
    Exit;
  B8652:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 8661;
    D.IndirectCall();
    Exit;
  B8661:
    begin D.Step(8293); goto B8293 end;
  B8664:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8671;
    D.IndirectCall();
    Exit;
  B8671:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 8683;
    D.Enter(107,D.Frame^);
    Exit;
  B8683:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 8692;
    D.IndirectCall();
    Exit;
  B8692:
    begin D.Step(8293); goto B8293 end;
  B8695:
    v1 := D.Argument();
    begin D.Step(8696); goto B8696 end;
  B8696:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 8699;
    D.Enter(75,D.Frame^);
    Exit;
  B8699:
    v1 := D.Argument();
    if v1=0 then begin PC := 8791; Exit end else begin D.Step(8701); goto B8701 end;
  B8701:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+191;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.Words[D.Check(Int64(v5)+1)] := 0;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 8731;
    D.Invoke(D.Target(11),4);
    Exit;
  B8731:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    PC := 8743;
    D.Enter(24,D.Frame^);
    Exit;
  B8743:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8767); goto B8767 end else begin D.Step(8745); goto B8745 end;
  B8745:
    v1 := D.Words[D.Global(40)];
    if v1=0 then begin D.Step(8751); goto B8751 end else begin D.Step(8749); goto B8749 end;
  B8749:
    PC := 8751;
    D.Enter(103,D.Frame^);
    Exit;
  B8751:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8758;
    D.IndirectCall();
    Exit;
  B8758:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 8765;
    D.Invoke(D.Target(4),27);
    Exit;
  B8765:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B8767:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8774;
    D.IndirectCall();
    Exit;
  end;
  procedure Routine27_1;
  label B8774, B8791, B8796, B8817, B8824, B8830, B8838, B8844, B8847, B8854, B8873;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      8774: goto B8774;
      8791: goto B8791;
      8796: goto B8796;
      8817: goto B8817;
      8824: goto B8824;
      8830: goto B8830;
      8838: goto B8838;
      8844: goto B8844;
      8847: goto B8847;
      8854: goto B8854;
      8873: goto B8873;
    else D.Trap('invalid continuation') end;
  B8774:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v5);
    v6 := D.Words[D.Global(34)];
    v7 := D.Words[D.Global(35)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 8791;
    D.IndirectCall();
    Exit;
  B8791:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8796;
    D.Enter(100,D.Frame^);
    Exit;
  B8796:
    v1 := D.Words[D.Global(34)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := Abs(v4);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Global(35)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := Abs(v9);
    D.Words[D.Check(D.Frame^+11)] := v10;
    v11 := D.Words[D.Global(36)];
    if v11=0 then begin PC := 8293; Exit end else begin D.Step(8817); goto B8817 end;
  B8817:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8824;
    D.IndirectCall();
    Exit;
  B8824:
    D.Words[D.Global(36)] := 0;
    begin PC := 8293; Exit end;
  B8830:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Global(34)];
    v4 := Ord(v2 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(8844); goto B8844 end end else begin D.Step(8838); goto B8838 end;
  B8838:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Global(35)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(8844); goto B8844 end;
  B8844:
    v1 := D.Argument();
    if v1=0 then begin PC := 8293; Exit end else begin D.Step(8847); goto B8847 end;
  B8847:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 8854;
    D.IndirectCall();
    Exit;
  B8854:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 8873;
    D.IndirectCall();
    Exit;
  B8873:
    begin PC := 8293; Exit end;
  end;
  procedure Routine29;
  label B8876, B8893, B8913, B8931, B8933, B8943, B8945, B8952, B8962, B8964, B8980, B8996, B8998, B9003, B9013, B9015, B9031, B9047, B9049, B9054;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      8876: goto B8876;
      8893: goto B8893;
      8913: goto B8913;
      8931: goto B8931;
      8933: goto B8933;
      8943: goto B8943;
      8945: goto B8945;
      8952: goto B8952;
      8962: goto B8962;
      8964: goto B8964;
      8980: goto B8980;
      8996: goto B8996;
      8998: goto B8998;
      9003: goto B9003;
      9013: goto B9013;
      9015: goto B9015;
      9031: goto B9031;
      9047: goto B9047;
      9049: goto B9049;
      9054: goto B9054;
    else D.Trap('invalid continuation') end;
  B8876:
    D.Reserve(7);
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
    v7 := D.Words[D.Global(13)];
    if v7=0 then begin D.Step(8913); goto B8913 end else begin D.Step(8893); goto B8893 end;
  B8893:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+325;
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Pool()+329;
    D.ForwardWords(v3,v4,3);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Pool()+332;
    D.ForwardWords(v5,v6,4);
    begin D.Step(8931); goto B8931 end;
  B8913:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+336;
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Pool()+340;
    D.ForwardWords(v3,v4,3);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Pool()+343;
    D.ForwardWords(v5,v6,3);
    begin D.Step(8931); goto B8931 end;
  B8931:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(8933); goto B8933 end;
  B8933:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Token(0,1);
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8943;
    D.Enter(28,D.Frame^);
    Exit;
  B8943:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8933); goto B8933 end else begin D.Step(8945); goto B8945 end;
  B8945:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Global(7);
    v4 := D.Global(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8952;
    D.Enter(12,D.Frame^);
    Exit;
  B8952:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Token(0,2);
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 8962;
    D.Enter(28,D.Frame^);
    Exit;
  B8962:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8933); goto B8933 end else begin D.Step(8964); goto B8964 end;
  B8964:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if (v7<0) or (v7>2) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v8 and $7fffffff)<=$7f800000) and (RealValue(v4)>RealValue(v8)));
    v10 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v8 and $7fffffff)<=$7f800000) and (RealValue(v4)<RealValue(v8)));
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(8998); goto B8998 end else begin D.Step(8980); goto B8980 end;
  B8980:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if (v7<0) or (v7>2) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v8 and $7fffffff)<=$7f800000) and (RealValue(v4)>RealValue(v8)));
    v10 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v8 and $7fffffff)<=$7f800000) and (RealValue(v4)<RealValue(v8)));
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(8998); goto B8998 end else begin D.Step(8996); goto B8996 end;
  B8996:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B8998:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9003;
    D.Enter(79,D.Frame^);
    Exit;
  B9003:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Token(0,2);
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 9013;
    D.Enter(28,D.Frame^);
    Exit;
  B9013:
    v1 := D.Argument();
    if v1=0 then begin D.Step(8933); goto B8933 end else begin D.Step(9015); goto B9015 end;
  B9015:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if (v7<0) or (v7>2) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v8 and $7fffffff)<=$7f800000) and (RealValue(v4)>RealValue(v8)));
    v10 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v8 and $7fffffff)<=$7f800000) and (RealValue(v4)<RealValue(v8)));
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(9049); goto B9049 end else begin D.Step(9031); goto B9031 end;
  B9031:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if (v7<0) or (v7>2) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v8 and $7fffffff)<=$7f800000) and (RealValue(v4)>RealValue(v8)));
    v10 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v8 and $7fffffff)<=$7f800000) and (RealValue(v4)<RealValue(v8)));
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(9049); goto B9049 end else begin D.Step(9047); goto B9047 end;
  B9047:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9049:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9054;
    D.Enter(79,D.Frame^);
    Exit;
  B9054:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine111;
  label B9056, B9077, B9079, B9104, B9106, B9110, B9135, B9145, B9147, B9154, B9159, B9166, B9170, B9173, B9175, B9178, B9180, B9189, B9196, B9205, B9209, B9216, B9218, B9225, B9229, B9231, B9238, B9245, B9250, B9257, B9267, B9274, B9276, B9283, B9293, B9300, B9302, B9309, B9319, B9326, B9328, B9335, B9345, B9352, B9354, B9361, B9371, B9378, B9380, B9387, B9397, B9404, B9406, B9407, B9410, B9412, B9439, B9449, B9451, B9458, B9463, B9468, B9475;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      9056: goto B9056;
      9077: goto B9077;
      9079: goto B9079;
      9104: goto B9104;
      9106: goto B9106;
      9110: goto B9110;
      9135: goto B9135;
      9145: goto B9145;
      9147: goto B9147;
      9154: goto B9154;
      9159: goto B9159;
      9166: goto B9166;
      9170: goto B9170;
      9173: goto B9173;
      9175: goto B9175;
      9178: goto B9178;
      9180: goto B9180;
      9189: goto B9189;
      9196: goto B9196;
      9205: goto B9205;
      9209: goto B9209;
      9216: goto B9216;
      9218: goto B9218;
      9225: goto B9225;
      9229: goto B9229;
      9231: goto B9231;
      9238: goto B9238;
      9245: goto B9245;
      9250: goto B9250;
      9257: goto B9257;
      9267: goto B9267;
      9274: goto B9274;
      9276: goto B9276;
      9283: goto B9283;
      9293: goto B9293;
      9300: goto B9300;
      9302: goto B9302;
      9309: goto B9309;
      9319: goto B9319;
      9326: goto B9326;
      9328: goto B9328;
      9335: goto B9335;
      9345: goto B9345;
      9352: goto B9352;
      9354: goto B9354;
      9361: goto B9361;
      9371: goto B9371;
      9378: goto B9378;
      9380: goto B9380;
      9387: goto B9387;
      9397: goto B9397;
      9404: goto B9404;
      9406: goto B9406;
      9407: goto B9407;
      9410: goto B9410;
      9412: goto B9412;
      9439: goto B9439;
      9449: goto B9449;
      9451: goto B9451;
      9458: goto B9458;
      9463: goto B9463;
      9468: goto B9468;
      9475: goto B9475;
    else D.Trap('invalid continuation') end;
  B9056:
    D.SaveValues();
    D.Reserve(8);
    v1 := D.Pool()+348;
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := v3 div 4+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.CopyWords(v5,v2,v4);
    v6 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v6;
    D.Words[D.Global(40)] := 0;
    PC := 9077;
    D.Invoke(D.Target(14),91);
    Exit;
  B9077:
    PC := 9079;
    D.Enter(32,D.Frame^);
    Exit;
  B9079:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+22)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v5)+20)] := 2;
    v6 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v6)+21)] := 8;
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(Int64(v7)+18)];
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 9104;
    D.Invoke(D.Target(4),27);
    Exit;
  B9104:
    PC := 9106;
    D.Enter(33,D.Frame^);
    Exit;
  B9106:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(9159); goto B9159 end else begin D.Step(9110); goto B9110 end;
  B9110:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+346;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 9135;
    D.Invoke(D.Target(11),4);
    Exit;
  B9135:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    PC := 9145;
    D.Enter(26,D.Frame^);
    Exit;
  B9145:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9159); goto B9159 end else begin D.Step(9147); goto B9147 end;
  B9147:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 9154;
    D.Invoke(D.Target(4),27);
    Exit;
  B9154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B9159:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 9166;
    D.IndirectCall();
    Exit;
  B9166:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(9170); goto B9170 end;
  B9170:
    PC := 9173;
    D.Invoke(D.Target(9),5);
    Exit;
  B9173:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(9178); goto B9178 end end else begin D.Step(9175); goto B9175 end;
  B9175:
    PC := 9178;
    D.Invoke(D.Target(10),2);
    Exit;
  B9178:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9170); goto B9170 end else begin D.Step(9180); goto B9180 end;
  B9180:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9189;
    D.Invoke(D.Target(14),90);
    Exit;
  B9189:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 9196;
    D.IndirectCall();
    Exit;
  B9196:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) - (13));
    v3 := Ord((v2>=0) and (v2<=103));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(9406); goto B9406 end else begin D.Step(9205); goto B9205 end;
  B9205:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9209:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 9216;
    D.Invoke(D.Target(4),27);
    Exit;
  B9216:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B9218:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 9225;
    D.Enter(13,D.Frame^);
    Exit;
  B9225:
    v1 := D.Words[D.Global(40)];
    if v1=0 then begin D.Step(9238); goto B9238 end else begin D.Step(9229); goto B9229 end;
  B9229:
    PC := 9231;
    D.Enter(103,D.Frame^);
    Exit;
  B9231:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 9238;
    D.IndirectCall();
    Exit;
  B9238:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 9245;
    D.Invoke(D.Target(4),27);
    Exit;
  B9245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B9250:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9257;
    D.IndirectCall();
    Exit;
  B9257:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 9267;
    D.Enter(109,D.Frame^);
    Exit;
  B9267:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 9274;
    D.IndirectCall();
    Exit;
  B9274:
    begin D.Step(9170); goto B9170 end;
  B9276:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9283;
    D.IndirectCall();
    Exit;
  B9283:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 9293;
    D.Enter(108,D.Frame^);
    Exit;
  B9293:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 9300;
    D.IndirectCall();
    Exit;
  B9300:
    begin D.Step(9170); goto B9170 end;
  B9302:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9309;
    D.IndirectCall();
    Exit;
  B9309:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 9319;
    D.Enter(104,D.Frame^);
    Exit;
  B9319:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 9326;
    D.IndirectCall();
    Exit;
  B9326:
    begin D.Step(9170); goto B9170 end;
  B9328:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9335;
    D.IndirectCall();
    Exit;
  B9335:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 9345;
    D.Enter(105,D.Frame^);
    Exit;
  B9345:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 9352;
    D.IndirectCall();
    Exit;
  B9352:
    begin D.Step(9170); goto B9170 end;
  B9354:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9361;
    D.IndirectCall();
    Exit;
  B9361:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 9371;
    D.Enter(106,D.Frame^);
    Exit;
  B9371:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 9378;
    D.IndirectCall();
    Exit;
  B9378:
    begin D.Step(9170); goto B9170 end;
  B9380:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9387;
    D.IndirectCall();
    Exit;
  B9387:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Global(34)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Global(35)] := v4;
    PC := 9397;
    D.Enter(107,D.Frame^);
    Exit;
  B9397:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 9404;
    D.IndirectCall();
    Exit;
  B9404:
    begin D.Step(9170); goto B9170 end;
  B9406:
    v1 := D.Argument();
    begin D.Step(9407); goto B9407 end;
  B9407:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 9410;
    D.Enter(75,D.Frame^);
    Exit;
  B9410:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9463); goto B9463 end else begin D.Step(9412); goto B9412 end;
  B9412:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+347;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 9439;
    D.Invoke(D.Target(11),4);
    Exit;
  B9439:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    PC := 9449;
    D.Enter(26,D.Frame^);
    Exit;
  B9449:
    v1 := D.Argument();
    if v1=0 then begin D.Step(9463); goto B9463 end else begin D.Step(9451); goto B9451 end;
  B9451:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 9458;
    D.Invoke(D.Target(4),27);
    Exit;
  B9458:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B9463:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9468;
    D.Enter(100,D.Frame^);
    Exit;
  B9468:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 9475;
    D.IndirectCall();
    Exit;
  B9475:
    begin D.Step(9170); goto B9170 end;
  end;
  procedure Routine112;
  label B9478, B9485, B9488, B9492, B9496, B9497, B9500, B9504, B9513, B9519, B9523, B9536, B9539, B9545, B9546, B9553, B9554, B9561, B9562, B9563;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      9478: goto B9478;
      9485: goto B9485;
      9488: goto B9488;
      9492: goto B9492;
      9496: goto B9496;
      9497: goto B9497;
      9500: goto B9500;
      9504: goto B9504;
      9513: goto B9513;
      9519: goto B9519;
      9523: goto B9523;
      9536: goto B9536;
      9539: goto B9539;
      9545: goto B9545;
      9546: goto B9546;
      9553: goto B9553;
      9554: goto B9554;
      9561: goto B9561;
      9562: goto B9562;
      9563: goto B9563;
    else D.Trap('invalid continuation') end;
  B9478:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+452;
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(9485); goto B9485 end;
  B9485:
    PC := 9488;
    D.Invoke(D.Target(9),5);
    Exit;
  B9488:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(9497); goto B9497 end else begin D.Step(9492); goto B9492 end;
  B9492:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 9496;
    D.Invoke(D.Target(9),1);
    Exit;
  B9496:
    D.ReturnFrame();
    Exit;
  B9497:
    PC := 9500;
    D.Invoke(D.Target(10),2);
    Exit;
  B9500:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(9485); goto B9485 end else begin D.Step(9504); goto B9504 end;
  B9504:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 9513;
    D.Invoke(D.Target(10),1);
    Exit;
  B9513:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(31)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(9523); goto B9523 end else begin D.Step(9519); goto B9519 end;
  B9519:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B9523:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(31)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(9562); goto B9562 end else begin D.Step(9536); goto B9536 end;
  B9536:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B9539:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    PC := 9545;
    D.Invoke(D.Target(14),91);
    Exit;
  B9545:
    D.ReturnFrame();
    Exit;
  B9546:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 144;
    PC := 9553;
    D.Invoke(D.Target(14),91);
    Exit;
  B9553:
    D.ReturnFrame();
    Exit;
  B9554:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 27;
    PC := 9561;
    D.Invoke(D.Target(14),91);
    Exit;
  B9561:
    D.ReturnFrame();
    Exit;
  B9562:
    v1 := D.Argument();
    begin D.Step(9563); goto B9563 end;
  B9563:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine113;
  label B9567, B9600, B9610, B9623, B9633;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      9567: goto B9567;
      9600: goto B9600;
      9610: goto B9610;
      9623: goto B9623;
      9633: goto B9633;
    else D.Trap('invalid continuation') end;
  B9567:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+(772))];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+(773))];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(D.Frame^+10)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v12);
    D.SaveValues();
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(1000);
    PC := 9600;
    D.Invoke(D.Target(7),17);
    Exit;
  B9600:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1000);
    PC := 9610;
    D.Invoke(D.Target(7),17);
    Exit;
  B9610:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1000);
    PC := 9623;
    D.Invoke(D.Target(7),17);
    Exit;
  B9623:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1000);
    PC := 9633;
    D.Invoke(D.Target(7),17);
    Exit;
  B9633:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine115;
  label B9637, B9656, B9672, B9688, B9704, B9725, B9745, B9766, B9786, B9797, B9806;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      9637: goto B9637;
      9656: goto B9656;
      9672: goto B9672;
      9688: goto B9688;
      9704: goto B9704;
      9725: goto B9725;
      9745: goto B9745;
      9766: goto B9766;
      9786: goto B9786;
      9797: goto B9797;
      9806: goto B9806;
    else D.Trap('invalid continuation') end;
  B9637:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+(770))];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 9656;
    D.Invoke(D.Target(7),17);
    Exit;
  B9656:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+(770))];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 9672;
    D.Invoke(D.Target(7),17);
    Exit;
  B9672:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+(771))];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 9688;
    D.Invoke(D.Target(7),17);
    Exit;
  B9688:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+(771))];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 9704;
    D.Invoke(D.Target(7),17);
    Exit;
  B9704:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(v8)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(Int64(v10)+(775))];
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(1000);
    PC := 9725;
    D.Invoke(D.Target(7),17);
    Exit;
  B9725:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := D.Words[D.Check(Int64(v11)+(774))];
    D.ResultWord(v8);
    D.ResultWord(v12);
    D.ResultWord(1000);
    PC := 9745;
    D.Invoke(D.Target(7),17);
    Exit;
  B9745:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(v8)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(Int64(v10)+(775))];
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(1000);
    PC := 9766;
    D.Invoke(D.Target(7),17);
    Exit;
  B9766:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := D.Words[D.Check(Int64(v11)+(774))];
    D.ResultWord(v8);
    D.ResultWord(v12);
    D.ResultWord(1000);
    PC := 9786;
    D.Invoke(D.Target(7),17);
    Exit;
  B9786:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 9797;
    D.Enter(113,v10);
    Exit;
  B9797:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 9806;
    D.Enter(113,v7);
    Exit;
  B9806:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine114;
  label B9807, B9847, B9852, B9853, B9876, B9888, B9911, B9971, B9989, B10010, B10023, B10060, B10065, B10074, B10086, B10087, B10101, B10133, B10142;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      9807: goto B9807;
      9847: goto B9847;
      9852: goto B9852;
      9853: goto B9853;
      9876: goto B9876;
      9888: goto B9888;
      9911: goto B9911;
      9971: goto B9971;
      9989: goto B9989;
      10010: goto B10010;
      10023: goto B10023;
      10060: goto B10060;
      10065: goto B10065;
      10074: goto B10074;
      10086: goto B10086;
      10087: goto B10087;
      10101: goto B10101;
      10133: goto B10133;
      10142: goto B10142;
    else D.Trap('invalid continuation') end;
  B9807:
    D.Reserve(17);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+18)] := v4;
    v5 := D.Check(D.Frame^+17);
    v6 := D.Check(D.Frame^+18);
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v9) + (258));
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := LongInt(Int64(v11) + (v11));
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v14) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v15);
    D.ResultWord(24);
    PC := 9847;
    D.Enter(72,D.Frame^);
    Exit;
  B9847:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(9853); goto B9853 end else begin D.Step(9852); goto B9852 end;
  B9852:
    D.ReturnFrame();
    Exit;
  B9853:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(Int64(v7)+(770))];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 9876;
    D.Invoke(D.Target(7),17);
    Exit;
  B9876:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+13);
    v5 := D.Check(D.Frame^+14);
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 9888;
    D.Enter(113,v6);
    Exit;
  B9888:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (258));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+19)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(10023); goto B10023 end else begin D.Step(9911); goto B9911 end;
  B9911:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (258));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(v7))];
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := v10 and (255);
    D.Words[D.Check(D.Frame^+11)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := LongInt(RorDWord(Cardinal(v12),8 and 31));
    D.Words[D.Check(D.Frame^+10)] := v13;
    v14 := v13 and (255);
    D.Words[D.Check(D.Frame^+12)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := LongInt(RorDWord(Cardinal(v15),8 and 31));
    D.Words[D.Check(D.Frame^+10)] := v16;
    v17 := v16 and (255);
    D.Words[D.Check(D.Frame^+15)] := v17;
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := LongInt(RorDWord(Cardinal(v18),8 and 31));
    D.Words[D.Check(D.Frame^+10)] := v19;
    v20 := v19 and (255);
    D.Words[D.Check(D.Frame^+16)] := v20;
    v21 := D.Check(D.Frame^+11);
    v22 := D.Check(D.Frame^+12);
    v23 := D.Check(D.Frame^+15);
    v24 := D.Check(D.Frame^+16);
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(v24);
    PC := 9971;
    D.Enter(115,D.Frame^);
    Exit;
  B9971:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+17)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+18)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Check(Int64(v10)+Int64(v11)*6);
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    PC := 9989;
    D.Enter(13,D.Frame^);
    Exit;
  B9989:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+17)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+18)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Check(Int64(v10)+Int64(v11)*6);
    v14 := LongInt(Int64(v13) + (3));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v14);
    PC := 10010;
    D.Enter(13,D.Frame^);
    Exit;
  B10010:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(9911); goto B9911 end else begin D.Step(10023); goto B10023 end;
  B10023:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(Int64(v5)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(D.Frame^+19)] := v10;
    v11 := D.Words[D.Check(D.Frame^+19)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+19)];
    v14 := LongInt(Int64(v13) + (2));
    v15 := LongInt(Int64(v14) + (1));
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(D.Frame^+18)];
    v18 := LongInt(Int64(v16) + (v17));
    v19 := LongInt(Int64(v18) + (2));
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v19);
    D.ResultWord(24);
    PC := 10060;
    D.Enter(72,D.Frame^);
    Exit;
  B10060:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10087); goto B10087 end else begin D.Step(10065); goto B10065 end;
  B10065:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(24);
    PC := 10074;
    D.Enter(72,D.Frame^);
    Exit;
  B10074:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(24);
    PC := 10086;
    D.Enter(72,D.Frame^);
    Exit;
  B10086:
    D.ReturnFrame();
    Exit;
  B10087:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+20)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(10133); goto B10133 end else begin D.Step(10101); goto B10101 end;
  B10101:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*6);
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+18)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Check(Int64(v7)+Int64(v11)*6);
    D.ForwardWords(v6,v13,6);
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+7)] := v15;
    v16 := D.Words[D.Check(D.Frame^+20)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(10101); goto B10101 end else begin D.Step(10133); goto B10133 end;
  B10133:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(24);
    PC := 10142;
    D.Enter(72,D.Frame^);
    Exit;
  B10142:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B10143, B10165, B10166, B10174, B10178, B10179, B10202, B10212, B10216, B10221, B10230, B10236, B10245, B10253, B10258, B10267, B10273, B10282, B10290, B10299, B10301, B10307, B10313, B10323, B10328;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      10143: goto B10143;
      10165: goto B10165;
      10166: goto B10166;
      10174: goto B10174;
      10178: goto B10178;
      10179: goto B10179;
      10202: goto B10202;
      10212: goto B10212;
      10216: goto B10216;
      10221: goto B10221;
      10230: goto B10230;
      10236: goto B10236;
      10245: goto B10245;
      10253: goto B10253;
      10258: goto B10258;
      10267: goto B10267;
      10273: goto B10273;
      10282: goto B10282;
      10290: goto B10290;
      10299: goto B10299;
      10301: goto B10301;
      10307: goto B10307;
      10313: goto B10313;
      10323: goto B10323;
      10328: goto B10328;
    else D.Trap('invalid continuation') end;
  B10143:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := LongInt(Int64(v4) + (1));
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v7 := D.Words[D.Global(21)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(10166); goto B10166 end else begin D.Step(10165); goto B10165 end;
  B10165:
    D.ReturnFrame();
    Exit;
  B10166:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 10174;
    D.Invoke(D.Target(11),1);
    Exit;
  B10174:
    v1 := D.Argument();
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(10179); goto B10179 end else begin D.Step(10178); goto B10178 end;
  B10178:
    D.ReturnFrame();
    Exit;
  B10179:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v3)+5)] := 1140457472;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := RealBits(RealValue(v6) * RealValue(v8));
    D.ResultWord(v9);
    PC := 10202;
    D.Invoke(D.Target(13),14);
    Exit;
  B10202:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := RealBits(RealValue(v3) * RealValue(v5));
    D.ResultWord(v6);
    PC := 10212;
    D.Invoke(D.Target(13),14);
    Exit;
  B10212:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 10216;
    D.Invoke(D.Target(3),5);
    Exit;
  B10216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.ResultWord(v2);
    PC := 10221;
    D.Invoke(D.Target(13),3);
    Exit;
  B10221:
    v1 := D.Argument();
    v2 := RealBits(RealValue(v1) * RealValue(1120403456));
    D.ResultWord(v2);
    PC := 10230;
    D.Invoke(D.Target(13),14);
    Exit;
  B10230:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.ResultWord(v3);
    PC := 10236;
    D.Invoke(D.Target(13),4);
    Exit;
  B10236:
    v1 := D.Argument();
    v2 := RealBits(RealValue(v1) * RealValue(1120403456));
    D.ResultWord(v2);
    PC := 10245;
    D.Invoke(D.Target(13),14);
    Exit;
  B10245:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10253;
    D.Invoke(D.Target(3),6);
    Exit;
  B10253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 10258;
    D.Invoke(D.Target(13),4);
    Exit;
  B10258:
    v1 := D.Argument();
    v2 := RealBits(RealValue(v1) * RealValue(1120403456));
    D.ResultWord(v2);
    PC := 10267;
    D.Invoke(D.Target(13),14);
    Exit;
  B10267:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.ResultWord(v3);
    PC := 10273;
    D.Invoke(D.Target(13),3);
    Exit;
  B10273:
    v1 := D.Argument();
    v2 := RealBits(RealValue(v1) * RealValue(1120403456));
    D.ResultWord(v2);
    PC := 10282;
    D.Invoke(D.Target(13),14);
    Exit;
  B10282:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10290;
    D.Invoke(D.Target(3),7);
    Exit;
  B10290:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Check(D.Frame^+9);
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 10299;
    D.Enter(12,D.Frame^);
    Exit;
  B10299:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(10301); goto B10301 end;
  B10301:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(10328); goto B10328 end else begin D.Step(10307); goto B10307 end;
  B10307:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Bytes[D.ByteIndex(v4,v2)];
    if v5=0 then begin D.Step(10328); goto B10328 end else begin D.Step(10313); goto B10313 end;
  B10313:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Bytes[D.ByteIndex(v6,v4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    PC := 10323;
    D.Enter(114,D.Frame^);
    Exit;
  B10323:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(10301); goto B10301 end;
  B10328:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine116;
  label B10332, B10358;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      10332: goto B10332;
      10358: goto B10358;
    else D.Trap('invalid continuation') end;
  B10332:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+13)];
    v9 := D.ExternalWord(D.Target(3),2);
    v10 := D.Check(D.Frame^+4);
    v11 := D.Check(D.Frame^+5);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(127);
    PC := 10358;
    D.Invoke(D.Target(3),1);
    Exit;
  B10358:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine117;
  label B10361, B10367, B10368, B10371, B10426, B10439, B10444, B10445, B10456, B10461, B10462, B10473, B10478, B10479, B10486;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42: LongInt;
  begin
    case PC of
      10361: goto B10361;
      10367: goto B10367;
      10368: goto B10368;
      10371: goto B10371;
      10426: goto B10426;
      10439: goto B10439;
      10444: goto B10444;
      10445: goto B10445;
      10456: goto B10456;
      10461: goto B10461;
      10462: goto B10462;
      10473: goto B10473;
      10478: goto B10478;
      10479: goto B10479;
      10486: goto B10486;
    else D.Trap('invalid continuation') end;
  B10361:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(10368); goto B10368 end else begin D.Step(10367); goto B10367 end;
  B10367:
    D.ReturnFrame();
    Exit;
  B10368:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 10371;
    D.Enter(116,v1);
    Exit;
  B10371:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v3)+(v5))];
    D.Words[D.Check(Int64(v1)+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+12)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    if (v13<0) or (v13>v15) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v11)+(v13))];
    D.Words[D.Check(Int64(v9)+11)] := v16;
    v17 := D.Words[D.Global(14)];
    v18 := D.Words[D.Check(Int64(v17)+18)];
    D.Store(v18);
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+13)];
    v21 := D.Words[D.Global(27)];
    v22 := D.Words[D.Check(D.Frame^)];
    v23 := D.Words[D.Check(Int64(v22)+6)];
    v24 := D.Words[D.Check(D.Frame^)];
    v25 := D.Words[D.Check(Int64(v24)+12)];
    v26 := D.Words[D.Check(D.Frame^)];
    v27 := D.Words[D.Check(Int64(v26)+7)];
    if (v25<0) or (v25>v27) then D.Trap('range');
    v28 := LongInt(Int64(v23) + (v25));
    v29 := D.Words[D.Check(D.Frame^)];
    v30 := D.Words[D.Check(Int64(v29)+8)];
    v31 := D.Words[D.Check(D.Frame^)];
    v32 := D.Words[D.Check(Int64(v31)+12)];
    v33 := D.Words[D.Check(D.Frame^)];
    v34 := D.Words[D.Check(Int64(v33)+9)];
    if (v32<0) or (v32>v34) then D.Trap('range');
    v35 := LongInt(Int64(v30) + (v32));
    v36 := D.Words[D.Check(D.Frame^)];
    v37 := D.Words[D.Check(Int64(v36)+14)];
    v38 := D.Words[D.Check(D.Frame^)];
    v39 := D.Words[D.Check(Int64(v38)+12)];
    v40 := D.Words[D.Check(D.Frame^)];
    v41 := D.Words[D.Check(Int64(v40)+15)];
    if (v39<0) or (v39>v41) then D.Trap('range');
    v42 := D.Bytes[D.ByteIndex(v37,v39)];
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v28);
    D.ResultWord(v35);
    D.ResultWord(v42);
    PC := 10426;
    D.Invoke(D.Target(3),1);
    Exit;
  B10426:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (15));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 10439;
    D.Enter(72,D.Frame^);
    Exit;
  B10439:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10445); goto B10445 end else begin D.Step(10444); goto B10444 end;
  B10444:
    D.ReturnFrame();
    Exit;
  B10445:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (9));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 10456;
    D.Enter(72,D.Frame^);
    Exit;
  B10456:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10462); goto B10462 end else begin D.Step(10461); goto B10461 end;
  B10461:
    D.ReturnFrame();
    Exit;
  B10462:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 10473;
    D.Enter(72,D.Frame^);
    Exit;
  B10473:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10479); goto B10479 end else begin D.Step(10478); goto B10478 end;
  B10478:
    D.ReturnFrame();
    Exit;
  B10479:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.Words[D.Check(Int64(v1)+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    PC := 10486;
    D.Enter(116,v4);
    Exit;
  B10486:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine118;
  label B10487, B10491, B10504, B10509, B10510, B10527, B10532, B10533, B10546, B10551, B10552, B10599, B10604;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      10487: goto B10487;
      10491: goto B10491;
      10504: goto B10504;
      10509: goto B10509;
      10510: goto B10510;
      10527: goto B10527;
      10532: goto B10532;
      10533: goto B10533;
      10546: goto B10546;
      10551: goto B10551;
      10552: goto B10552;
      10599: goto B10599;
      10604: goto B10604;
    else D.Trap('invalid continuation') end;
  B10487:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    PC := 10491;
    D.Enter(116,v2);
    Exit;
  B10491:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (15));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    v7 := LongInt(Int64(v6) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 10504;
    D.Enter(72,D.Frame^);
    Exit;
  B10504:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10510); goto B10510 end else begin D.Step(10509); goto B10509 end;
  B10509:
    D.ReturnFrame();
    Exit;
  B10510:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.Words[D.Check(Int64(v1)+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (6));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (7));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+12)];
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 10527;
    D.Enter(72,D.Frame^);
    Exit;
  B10527:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10533); goto B10533 end else begin D.Step(10532); goto B10532 end;
  B10532:
    D.ReturnFrame();
    Exit;
  B10533:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (9));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 10546;
    D.Enter(72,D.Frame^);
    Exit;
  B10546:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10552); goto B10552 end else begin D.Step(10551); goto B10551 end;
  B10551:
    D.ReturnFrame();
    Exit;
  B10552:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    D.Words[D.Check(Int64(v2)+(v4))] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+12)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+9)];
    if (v12<0) or (v12>v14) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+11)];
    D.Words[D.Check(Int64(v10)+(v12))] := v16;
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+14)];
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+12)];
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+15)];
    if (v20<0) or (v20>v22) then D.Trap('range');
    v23 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v18,v20)] := Byte(v23);
    v24 := D.Words[D.Global(14)];
    v25 := D.Words[D.Check(Int64(v24)+18)];
    D.Store(v25);
    v26 := D.Words[D.Check(D.Frame^)];
    v27 := D.Words[D.Check(Int64(v26)+13)];
    v28 := D.Words[D.Global(27)];
    v29 := D.Words[D.Check(D.Frame^)];
    v30 := LongInt(Int64(v29) + (10));
    v31 := D.Words[D.Check(D.Frame^)];
    v32 := LongInt(Int64(v31) + (11));
    v33 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v27);
    D.ResultWord(v28);
    D.ResultWord(v30);
    D.ResultWord(v32);
    D.ResultWord(v33);
    PC := 10599;
    D.Invoke(D.Target(3),1);
    Exit;
  B10599:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 10604;
    D.Enter(116,v1);
    Exit;
  B10604:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine119;
  label B10605, B10610, B10616, B10653, B10658, B10659, B10711, B10719, B10724, B10725, B10748, B10779, B10799, B10821, B10831, B10841;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      10605: goto B10605;
      10610: goto B10610;
      10616: goto B10616;
      10653: goto B10653;
      10658: goto B10658;
      10659: goto B10659;
      10711: goto B10711;
      10719: goto B10719;
      10724: goto B10724;
      10725: goto B10725;
      10748: goto B10748;
      10779: goto B10779;
      10799: goto B10799;
      10821: goto B10821;
      10831: goto B10831;
      10841: goto B10841;
    else D.Trap('invalid continuation') end;
  B10605:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 10610;
    D.Enter(116,v1);
    Exit;
  B10610:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(10725); goto B10725 end else begin D.Step(10616); goto B10616 end;
  B10616:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ForwardWords(v3,v5,3);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(44)];
    D.Words[D.Check(Int64(v6)+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Global(43)];
    D.Words[D.Check(Int64(v8)+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Global(46)];
    D.Words[D.Check(Int64(v10)+10)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Global(45)];
    D.Words[D.Check(Int64(v12)+9)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v14) + (1));
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+15)];
    v18 := LongInt(Int64(v17) + (1));
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v18);
    D.ResultWord(1);
    PC := 10653;
    D.Enter(72,D.Frame^);
    Exit;
  B10653:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10659); goto B10659 end else begin D.Step(10658); goto B10658 end;
  B10658:
    D.ReturnFrame();
    Exit;
  B10659:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+15)];
    D.Store(v7);
    v8 := D.Take();
    if (v8<0) or (v8>v3) then D.Trap('range');
    v9 := LongInt(Int64(v8) + (4));
    v10 := SarLongInt(v9,2 and 31);
    D.ForwardWords(v2,v5,v10);
    v11 := D.Reserve(2);
    v12 := D.Words[D.Global(14)];
    v13 := D.Words[D.Check(Int64(v12)+18)];
    D.Words[D.Check(Int64(v11)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+13)];
    D.Words[D.Check(Int64(v11)+1)] := v15;
    v16 := D.Words[D.Global(27)];
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+6)];
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+7)];
    if (0<0) or (0>v20) then D.Trap('range');
    v21 := LongInt(Int64(v18) + (0));
    v22 := D.Words[D.Check(D.Frame^)];
    v23 := D.Words[D.Check(Int64(v22)+8)];
    v24 := D.Words[D.Check(D.Frame^)];
    v25 := D.Words[D.Check(Int64(v24)+9)];
    if (0<0) or (0>v25) then D.Trap('range');
    v26 := LongInt(Int64(v23) + (0));
    v27 := D.Words[D.Check(D.Frame^)];
    v28 := D.Words[D.Check(Int64(v27)+14)];
    v29 := D.Words[D.Check(D.Frame^)];
    v30 := D.Words[D.Check(Int64(v29)+15)];
    D.ResultWord(v16);
    D.ResultWord(v21);
    D.ResultWord(v26);
    D.ResultWord(v28);
    D.ResultWord(v30);
    PC := 10711;
    D.Invoke(D.Target(3),2);
    Exit;
  B10711:
    D.Release(2);
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 10719;
    D.Enter(31,D.Frame^);
    Exit;
  B10719:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(10725); goto B10725 end else begin D.Step(10724); goto B10724 end;
  B10724:
    D.ReturnFrame();
    Exit;
  B10725:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if (v5<0) or (v5>2) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    if (v9<0) or (v9>2) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    v11 := D.Words[D.Global(43)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.SaveValues();
    v12 := D.Words[D.Global(45)];
    D.ResultWord(v12);
    PC := 10748;
    D.Invoke(D.Target(13),4);
    Exit;
  B10748:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) * RealValue(v2));
    v5 := RealBits(RealValue(v4) * RealValue(1066192077));
    v6 := D.Argument();
    v7 := RealBits(RealValue(v6) - RealValue(v5));
    v8 := D.Argument();
    v9 := D.Argument();
    D.Words[D.Check(Int64(v9)+(v8))] := v7;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    if (v13<0) or (v13>2) then D.Trap('range');
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    if (v17<0) or (v17>2) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v15)+(v17))];
    v19 := D.Words[D.Global(43)];
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.SaveValues();
    v20 := D.Words[D.Global(45)];
    D.ResultWord(v20);
    PC := 10779;
    D.Invoke(D.Target(13),3);
    Exit;
  B10779:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) * RealValue(v2));
    v5 := RealBits(RealValue(v4) * RealValue(1066192077));
    v6 := D.Argument();
    v7 := RealBits(RealValue(v6) + RealValue(v5));
    v8 := D.Argument();
    v9 := D.Argument();
    D.Words[D.Check(Int64(v9)+(v8))] := v7;
    v10 := D.Words[D.Global(14)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) + (10));
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := LongInt(Int64(v15) + (11));
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(v16);
    PC := 10799;
    D.Enter(12,D.Frame^);
    Exit;
  B10799:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.Words[D.Check(Int64(v2)+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+17)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    D.Words[D.Check(Int64(v6)+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (6));
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := LongInt(Int64(v11) + (7));
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 10821;
    D.Enter(72,D.Frame^);
    Exit;
  B10821:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (9));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 10831;
    D.Enter(72,D.Frame^);
    Exit;
  B10831:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (15));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 10841;
    D.Enter(72,D.Frame^);
    Exit;
  B10841:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+12)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine120;
  label B10845, B10864, B10931, B10936, B10958, B10963, B10969, B10977, B10983, B10994, B10996, B11014, B11023, B11027, B11034, B11053, B11058, B11063, B11077, B11086, B11093, B11101;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      10845: goto B10845;
      10864: goto B10864;
      10931: goto B10931;
      10936: goto B10936;
      10958: goto B10958;
      10963: goto B10963;
      10969: goto B10969;
      10977: goto B10977;
      10983: goto B10983;
      10994: goto B10994;
      10996: goto B10996;
      11014: goto B11014;
      11023: goto B11023;
      11027: goto B11027;
      11034: goto B11034;
      11053: goto B11053;
      11058: goto B11058;
      11063: goto B11063;
      11077: goto B11077;
      11086: goto B11086;
      11093: goto B11093;
      11101: goto B11101;
    else D.Trap('invalid continuation') end;
  B10845:
    D.Reserve(7);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Global(7);
    v8 := D.Global(8);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 10864;
    D.Enter(12,D.Frame^);
    Exit;
  B10864:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v8<0) or (v8>2) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    D.Words[D.Check(Int64(v2)+(v4))] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    if (v12<0) or (v12>2) then D.Trap('range');
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    if (v16<0) or (v16>2) then D.Trap('range');
    v17 := D.Words[D.Check(Int64(v14)+(v16))];
    v18 := RealBits(RealValue(v17) + RealValue(1101004800));
    D.Words[D.Check(Int64(v10)+(v12))] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := D.Words[D.Check(Int64(v20)+2)];
    if (v21<0) or (v21>2) then D.Trap('range');
    v22 := D.Words[D.Global(19)];
    v23 := RealBits(RealValue(v22) + RealValue(1094713344));
    D.Words[D.Check(Int64(v19)+(v21))] := v23;
    v24 := D.Words[D.Check(D.Frame^+10)];
    v25 := D.Words[D.Check(Int64(v24)+17)];
    v26 := D.Words[D.Global(8)];
    D.ResultWord(v25);
    D.ResultWord(v26);
    D.SaveValues();
    v27 := D.Words[D.Global(43)];
    v28 := RealBits(RealValue(1077936128) * RealValue(v27));
    D.ResultWord(v28);
    D.SaveValues();
    v29 := D.Words[D.Global(46)];
    D.ResultWord(v29);
    PC := 10931;
    D.Invoke(D.Target(13),4);
    Exit;
  B10931:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) * RealValue(v2));
    D.ResultWord(v4);
    PC := 10936;
    D.Invoke(D.Target(13),14);
    Exit;
  B10936:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+8)] := v4;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    v8 := D.Words[D.Global(7)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.SaveValues();
    v9 := D.Words[D.Global(43)];
    v10 := RealBits(RealValue(1077936128) * RealValue(v9));
    D.ResultWord(v10);
    D.SaveValues();
    v11 := D.Words[D.Global(46)];
    D.ResultWord(v11);
    PC := 10958;
    D.Invoke(D.Target(13),3);
    Exit;
  B10958:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) * RealValue(v2));
    D.ResultWord(v4);
    PC := 10963;
    D.Invoke(D.Target(13),14);
    Exit;
  B10963:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+7)] := v4;
    v6 := D.Words[D.Global(13)];
    if v6=0 then begin D.Step(10977); goto B10977 end else begin D.Step(10969); goto B10969 end;
  B10969:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+456;
    D.ForwardWords(v1,v2,5);
    begin D.Step(10983); goto B10983 end;
  B10977:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+461;
    D.ForwardWords(v1,v2,6);
    begin D.Step(10983); goto B10983 end;
  B10983:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Token(0,2);
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 10994;
    D.Enter(28,D.Frame^);
    Exit;
  B10994:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11086); goto B11086 end else begin D.Step(10996); goto B10996 end;
  B10996:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Global(19)];
    v6 := RealBits(RealValue(v5) + RealValue(1094713344));
    v7 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v6 and $7fffffff)<=$7f800000) and (RealValue(v4)>RealValue(v6)));
    v8 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v6 and $7fffffff)<=$7f800000) and (RealValue(v4)<RealValue(v6)));
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(11027); goto B11027 end else begin D.Step(11014); goto B11014 end;
  B11014:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.ResultWord(v4);
    PC := 11023;
    D.Invoke(D.Target(13),13);
    Exit;
  B11023:
    v1 := D.Argument();
    D.Words[D.Global(46)] := v1;
    begin D.Step(11058); goto B11058 end;
  B11027:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 11034;
    D.Invoke(D.Target(7),6);
    Exit;
  B11034:
    v1 := D.Argument();
    D.Words[D.Global(46)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if (v9<0) or (v9>2) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    v11 := Ord(((v5 and $7fffffff)<=$7f800000) and ((v10 and $7fffffff)<=$7f800000) and (RealValue(v5)>RealValue(v10)));
    v12 := Ord(((v5 and $7fffffff)<=$7f800000) and ((v10 and $7fffffff)<=$7f800000) and (RealValue(v5)<RealValue(v10)));
    v13 := Ord(v11 < v12);
    if v13=0 then begin D.Step(11058); goto B11058 end else begin D.Step(11053); goto B11053 end;
  B11053:
    v1 := D.Words[D.Global(46)];
    v2 := RealBits(-RealValue(v1));
    D.Words[D.Global(46)] := v2;
    begin D.Step(11058); goto B11058 end;
  B11058:
    v1 := D.Words[D.Global(46)];
    D.ResultWord(v1);
    PC := 11063;
    D.Invoke(D.Target(13),4);
    Exit;
  B11063:
    v1 := D.Argument();
    v2 := RealBits(RealValue(v1) * RealValue(1120403456));
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(46)];
    D.ResultWord(v4);
    PC := 11077;
    D.Invoke(D.Target(13),3);
    Exit;
  B11077:
    v1 := D.Argument();
    v2 := RealBits(RealValue(v1) * RealValue(1120403456));
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(11086); goto B11086 end;
  B11086:
    v1 := D.Global(27);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11093;
    D.Invoke(D.Target(3),6);
    Exit;
  B11093:
    v1 := D.ExternalAddress(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11101;
    D.Invoke(D.Target(3),6);
    Exit;
  B11101:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine121;
  label B11102, B11121, B11124, B11132, B11138, B11201, B11222, B11239, B11241, B11259, B11268, B11272, B11278, B11297, B11307, B11312, B11326, B11335, B11342, B11350;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      11102: goto B11102;
      11121: goto B11121;
      11124: goto B11124;
      11132: goto B11132;
      11138: goto B11138;
      11201: goto B11201;
      11222: goto B11222;
      11239: goto B11239;
      11241: goto B11241;
      11259: goto B11259;
      11268: goto B11268;
      11272: goto B11272;
      11278: goto B11278;
      11297: goto B11297;
      11307: goto B11307;
      11312: goto B11312;
      11326: goto B11326;
      11335: goto B11335;
      11342: goto B11342;
      11350: goto B11350;
    else D.Trap('invalid continuation') end;
  B11102:
    D.Reserve(7);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Global(7);
    v8 := D.Global(8);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 11121;
    D.Enter(12,D.Frame^);
    Exit;
  B11121:
    v1 := D.Words[D.Global(13)];
    if v1=0 then begin D.Step(11132); goto B11132 end else begin D.Step(11124); goto B11124 end;
  B11124:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+467;
    D.ForwardWords(v1,v2,5);
    begin D.Step(11138); goto B11138 end;
  B11132:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+472;
    D.ForwardWords(v1,v2,6);
    begin D.Step(11138); goto B11138 end;
  B11138:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v8<0) or (v8>2) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := RealBits(RealValue(v9) + RealValue(1101004800));
    D.Words[D.Check(Int64(v2)+(v4))] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    if (v13<0) or (v13>2) then D.Trap('range');
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    if (v17<0) or (v17>2) then D.Trap('range');
    v18 := D.Words[D.Check(Int64(v15)+(v17))];
    D.Words[D.Check(Int64(v11)+(v13))] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := D.Words[D.Check(Int64(v20)+2)];
    if (v21<0) or (v21>2) then D.Trap('range');
    v22 := D.Words[D.Global(19)];
    v23 := RealBits(RealValue(v22) + RealValue(1094713344));
    D.Words[D.Check(Int64(v19)+(v21))] := v23;
    v24 := D.Words[D.Check(D.Frame^+10)];
    v25 := D.Words[D.Check(Int64(v24)+17)];
    v26 := D.Words[D.Global(7)];
    D.ResultWord(v25);
    D.ResultWord(v26);
    D.ResultWord(1101004800);
    D.SaveValues();
    v27 := D.Words[D.Global(45)];
    D.ResultWord(v27);
    PC := 11201;
    D.Invoke(D.Target(13),4);
    Exit;
  B11201:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) * RealValue(v2));
    v5 := Trunc(RealValue(v4));
    v6 := D.Argument();
    v7 := LongInt(Int64(v6) + (v5));
    v8 := D.Argument();
    D.Words[D.Check(Int64(v8)+7)] := v7;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+17)];
    v11 := D.Words[D.Global(8)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(1101004800);
    D.SaveValues();
    v12 := D.Words[D.Global(45)];
    D.ResultWord(v12);
    PC := 11222;
    D.Invoke(D.Target(13),3);
    Exit;
  B11222:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := RealBits(RealValue(v3) * RealValue(v2));
    v5 := Trunc(RealValue(v4));
    v6 := D.Argument();
    v7 := LongInt(Int64(v6) + (v5));
    v8 := D.Argument();
    D.Words[D.Check(Int64(v8)+8)] := v7;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Token(0,2);
    v11 := D.Words[D.Global(23)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.ResultWord(31);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 11239;
    D.Enter(28,D.Frame^);
    Exit;
  B11239:
    v1 := D.Argument();
    if v1=0 then begin D.Step(11335); goto B11335 end else begin D.Step(11241); goto B11241 end;
  B11241:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Global(19)];
    v6 := RealBits(RealValue(v5) + RealValue(1094713344));
    v7 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v6 and $7fffffff)<=$7f800000) and (RealValue(v4)>RealValue(v6)));
    v8 := Ord(((v4 and $7fffffff)<=$7f800000) and ((v6 and $7fffffff)<=$7f800000) and (RealValue(v4)<RealValue(v6)));
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(11272); goto B11272 end else begin D.Step(11259); goto B11259 end;
  B11259:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.ResultWord(v4);
    PC := 11268;
    D.Invoke(D.Target(13),13);
    Exit;
  B11268:
    v1 := D.Argument();
    D.Words[D.Global(45)] := v1;
    begin D.Step(11307); goto B11307 end;
  B11272:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11278;
    D.Invoke(D.Target(7),7);
    Exit;
  B11278:
    v1 := D.Argument();
    D.Words[D.Global(45)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    if (v9<0) or (v9>2) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    v11 := Ord(((v5 and $7fffffff)<=$7f800000) and ((v10 and $7fffffff)<=$7f800000) and (RealValue(v5)>RealValue(v10)));
    v12 := Ord(((v5 and $7fffffff)<=$7f800000) and ((v10 and $7fffffff)<=$7f800000) and (RealValue(v5)<RealValue(v10)));
    v13 := Ord(v11 < v12);
    if v13=0 then begin D.Step(11307); goto B11307 end else begin D.Step(11297); goto B11297 end;
  B11297:
    v1 := D.Words[D.Global(45)];
    v2 := RealBits(RealValue(1086918617) - RealValue(v1));
    D.Words[D.Global(45)] := v2;
    begin D.Step(11307); goto B11307 end;
  B11307:
    v1 := D.Words[D.Global(45)];
    D.ResultWord(v1);
    PC := 11312;
    D.Invoke(D.Target(13),4);
    Exit;
  B11312:
    v1 := D.Argument();
    v2 := RealBits(RealValue(v1) * RealValue(1120403456));
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(45)];
    D.ResultWord(v4);
    PC := 11326;
    D.Invoke(D.Target(13),3);
    Exit;
  B11326:
    v1 := D.Argument();
    v2 := RealBits(RealValue(v1) * RealValue(1120403456));
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(11335); goto B11335 end;
  B11335:
    v1 := D.Global(27);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11342;
    D.Invoke(D.Target(3),7);
    Exit;
  B11342:
    v1 := D.ExternalAddress(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 11350;
    D.Invoke(D.Target(3),7);
    Exit;
  B11350:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine122;
  label B11351, B11367, B11370, B11378, B11384, B11399, B11415, B11429, B11432, B11433, B11436, B11447, B11455, B11466, B11476, B11510, B11521, B11531, B11535, B11547, B11557, B11561;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      11351: goto B11351;
      11367: goto B11367;
      11370: goto B11370;
      11378: goto B11378;
      11384: goto B11384;
      11399: goto B11399;
      11415: goto B11415;
      11429: goto B11429;
      11432: goto B11432;
      11433: goto B11433;
      11436: goto B11436;
      11447: goto B11447;
      11455: goto B11455;
      11466: goto B11466;
      11476: goto B11476;
      11510: goto B11510;
      11521: goto B11521;
      11531: goto B11531;
      11535: goto B11535;
      11547: goto B11547;
      11557: goto B11557;
      11561: goto B11561;
    else D.Trap('invalid continuation') end;
  B11351:
    D.Reserve(5);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Global(7);
    v7 := D.Global(8);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 11367;
    D.Enter(12,D.Frame^);
    Exit;
  B11367:
    v1 := D.Words[D.Global(13)];
    if v1=0 then begin D.Step(11378); goto B11378 end else begin D.Step(11370); goto B11370 end;
  B11370:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+478;
    D.ForwardWords(v1,v2,5);
    begin D.Step(11384); goto B11384 end;
  B11378:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+483;
    D.ForwardWords(v1,v2,5);
    begin D.Step(11384); goto B11384 end;
  B11384:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Global(43)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := RealBits(RealValue(v4) * RealValue(v6));
    D.ResultWord(v7);
    PC := 11399;
    D.Invoke(D.Target(13),14);
    Exit;
  B11399:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+8)] := v4;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+17)];
    v8 := D.Words[D.Global(7)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.SaveValues();
    v9 := D.Words[D.Global(44)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := RealBits(RealValue(v9) * RealValue(v11));
    D.ResultWord(v12);
    PC := 11415;
    D.Invoke(D.Target(13),14);
    Exit;
  B11415:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+7)] := v4;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Token(0,6);
    v8 := D.Check(D.Frame^+7);
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(31);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 11429;
    D.Enter(111,D.Frame^);
    Exit;
  B11429:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11433); goto B11433 end else begin D.Step(11432); goto B11432 end;
  B11432:
    D.ReturnFrame();
    Exit;
  B11433:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(11476); goto B11476 end else begin D.Step(11436); goto B11436 end;
  B11436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(((v4 and $7fffffff)<=$7f800000) and True and (RealValue(v4)>RealValue(0)));
    v6 := Ord(((v4 and $7fffffff)<=$7f800000) and True and (RealValue(v4)<RealValue(0)));
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(11455); goto B11455 end else begin D.Step(11447); goto B11447 end;
  B11447:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Global(44)] := v4;
    begin D.Step(11455); goto B11455 end;
  B11455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(((v4 and $7fffffff)<=$7f800000) and True and (RealValue(v4)>RealValue(0)));
    v6 := Ord(((v4 and $7fffffff)<=$7f800000) and True and (RealValue(v4)<RealValue(0)));
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(11510); goto B11510 end else begin D.Step(11466); goto B11466 end;
  B11466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Global(43)] := v4;
    begin D.Step(11510); goto B11510 end;
  B11476:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v8<0) or (v8>2) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := RealBits(RealValue(v4) - RealValue(v9));
    v11 := RealBits(Abs(RealValue(v10)));
    D.Words[D.Global(44)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    if (v14<0) or (v14>2) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v12)+(v14))];
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+5)];
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    if (v19<0) or (v19>2) then D.Trap('range');
    v20 := D.Words[D.Check(Int64(v17)+(v19))];
    v21 := RealBits(RealValue(v15) - RealValue(v20));
    v22 := RealBits(Abs(RealValue(v21)));
    D.Words[D.Global(43)] := v22;
    begin D.Step(11510); goto B11510 end;
  B11510:
    v1 := D.Global(27);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(44)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := RealBits(RealValue(v2) * RealValue(v4));
    D.ResultWord(v5);
    PC := 11521;
    D.Invoke(D.Target(13),14);
    Exit;
  B11521:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(43)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := RealBits(RealValue(v2) * RealValue(v4));
    D.ResultWord(v5);
    PC := 11531;
    D.Invoke(D.Target(13),14);
    Exit;
  B11531:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 11535;
    D.Invoke(D.Target(3),5);
    Exit;
  B11535:
    v1 := D.ExternalAddress(D.Target(3),2);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(44)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := RealBits(RealValue(v2) * RealValue(v4));
    D.ResultWord(v5);
    PC := 11547;
    D.Invoke(D.Target(13),14);
    Exit;
  B11547:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(43)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := RealBits(RealValue(v2) * RealValue(v4));
    D.ResultWord(v5);
    PC := 11557;
    D.Invoke(D.Target(13),14);
    Exit;
  B11557:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 11561;
    D.Invoke(D.Target(3),5);
    Exit;
  B11561:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine124;
  label B11562, B11575, B11583, B11585, B11603;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      11562: goto B11562;
      11575: goto B11575;
      11583: goto B11583;
      11585: goto B11585;
      11603: goto B11603;
    else D.Trap('invalid continuation') end;
  B11562:
    D.Reserve(4);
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
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 11575;
    D.Invoke(D.Target(11),1);
    Exit;
  B11575:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (4));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(11585); goto B11585 end else begin D.Step(11583); goto B11583 end;
  B11583:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B11585:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+6);
    v5 := D.Pool()+488;
    v6 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    D.ResultWord(v6);
    PC := 11603;
    D.Invoke(D.Target(11),14);
    Exit;
  B11603:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine123;
  label B11607, B11654, B11656, B11660, B11664, B11667, B11672, B11673, B11680, B11685, B11688, B11691, B11715, B11719, B11744, B11748, B11756, B11762, B11765, B11790, B11793, B11818, B11821, B11826, B11839, B11849, B11853, B11858, B11872, B11888, B11893, B11907, B11923;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      11607: goto B11607;
      11654: goto B11654;
      11656: goto B11656;
      11660: goto B11660;
      11664: goto B11664;
      11667: goto B11667;
      11672: goto B11672;
      11673: goto B11673;
      11680: goto B11680;
      11685: goto B11685;
      11688: goto B11688;
      11691: goto B11691;
      11715: goto B11715;
      11719: goto B11719;
      11744: goto B11744;
      11748: goto B11748;
      11756: goto B11756;
      11762: goto B11762;
      11765: goto B11765;
      11790: goto B11790;
      11793: goto B11793;
      11818: goto B11818;
      11821: goto B11821;
      11826: goto B11826;
      11839: goto B11839;
      11849: goto B11849;
      11853: goto B11853;
      11858: goto B11858;
      11872: goto B11872;
      11888: goto B11888;
      11893: goto B11893;
      11907: goto B11907;
      11923: goto B11923;
    else D.Trap('invalid continuation') end;
  B11607:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Reserve(6);
    v5 := D.Check(D.Frame^+7);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) - (90));
    D.Words[D.Check(Int64(v4)+2)] := v8;
    D.Words[D.Check(Int64(v4)+3)] := 100;
    D.Words[D.Check(Int64(v4)+4)] := 90;
    D.Words[D.Check(Int64(v4)+5)] := 0;
    v9 := D.Pool()+490;
    v10 := D.Pool()+491;
    D.ResultWord(v9);
    D.ResultWord(1);
    D.ResultWord(v10);
    D.ResultWord(5);
    D.ResultWord(3);
    PC := 11654;
    D.Invoke(D.Target(14),32);
    Exit;
  B11654:
    D.Release(6);
    begin D.Step(11656); goto B11656 end;
  B11656:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 11660;
    D.Invoke(D.Target(14),37);
    Exit;
  B11660:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 11664;
    D.Invoke(D.Target(14),38);
    Exit;
  B11664:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11673); goto B11673 end else begin D.Step(11667); goto B11667 end;
  B11667:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 11672;
    D.Invoke(D.Target(14),33);
    Exit;
  B11672:
    D.ReturnFrame();
    Exit;
  B11673:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 11680;
    D.Invoke(D.Target(14),40);
    Exit;
  B11680:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 11685;
    D.Enter(124,D.Frame^);
    Exit;
  B11685:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11748); goto B11748 end else begin D.Step(11688); goto B11688 end;
  B11688:
    v1 := D.Words[D.Global(13)];
    if v1=0 then begin D.Step(11719); goto B11719 end else begin D.Step(11691); goto B11691 end;
  B11691:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Store(140);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (20));
    v4 := D.Pool()+493;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(11);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 11715;
    D.Invoke(D.Target(14),15);
    Exit;
  B11715:
    D.Release(2);
    begin D.Step(11656); goto B11656 end;
  B11719:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Store(140);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (20));
    v4 := D.Pool()+496;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(20);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 11744;
    D.Invoke(D.Target(14),15);
    Exit;
  B11744:
    D.Release(2);
    begin D.Step(11656); goto B11656 end;
  B11748:
    v1 := D.Global(27);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 11756;
    D.Invoke(D.Target(3),8);
    Exit;
  B11756:
    v1 := D.ExternalWord(D.Target(3),4);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(11821); goto B11821 end else begin D.Step(11762); goto B11762 end;
  B11762:
    v1 := D.Words[D.Global(13)];
    if v1=0 then begin D.Step(11793); goto B11793 end else begin D.Step(11765); goto B11765 end;
  B11765:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Store(140);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (20));
    v4 := D.Pool()+502;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(16);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 11790;
    D.Invoke(D.Target(14),15);
    Exit;
  B11790:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B11793:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Store(140);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (20));
    v4 := D.Pool()+507;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(27);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 11818;
    D.Invoke(D.Target(14),15);
    Exit;
  B11818:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B11821:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 11826;
    D.Invoke(D.Target(14),33);
    Exit;
  B11826:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Global(27);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(44)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := RealBits(RealValue(v3) * RealValue(v5));
    D.ResultWord(v6);
    PC := 11839;
    D.Invoke(D.Target(13),14);
    Exit;
  B11839:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(43)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := RealBits(RealValue(v2) * RealValue(v4));
    D.ResultWord(v5);
    PC := 11849;
    D.Invoke(D.Target(13),14);
    Exit;
  B11849:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 11853;
    D.Invoke(D.Target(3),5);
    Exit;
  B11853:
    v1 := D.Words[D.Global(45)];
    D.ResultWord(v1);
    PC := 11858;
    D.Invoke(D.Target(13),4);
    Exit;
  B11858:
    v1 := D.Argument();
    v2 := RealBits(RealValue(v1) * RealValue(1120403456));
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(45)];
    D.ResultWord(v4);
    PC := 11872;
    D.Invoke(D.Target(13),3);
    Exit;
  B11872:
    v1 := D.Argument();
    v2 := RealBits(RealValue(v1) * RealValue(1120403456));
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Global(27);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 11888;
    D.Invoke(D.Target(3),7);
    Exit;
  B11888:
    v1 := D.Words[D.Global(46)];
    D.ResultWord(v1);
    PC := 11893;
    D.Invoke(D.Target(13),4);
    Exit;
  B11893:
    v1 := D.Argument();
    v2 := RealBits(RealValue(v1) * RealValue(1120403456));
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Global(46)];
    D.ResultWord(v4);
    PC := 11907;
    D.Invoke(D.Target(13),3);
    Exit;
  B11907:
    v1 := D.Argument();
    v2 := RealBits(RealValue(v1) * RealValue(1120403456));
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Global(27);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 11923;
    D.Invoke(D.Target(3),6);
    Exit;
  B11923:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine125;
  label B11924, B11942, B11983, B11998, B12008, B12021, B12031, B12044, B12054, B12067, B12077, B12079, B12120, B12135, B12145, B12158, B12168, B12181, B12191, B12204, B12214, B12218, B12222, B12226, B12229, B12234, B12235, B12239, B12244, B12247, B12251, B12254, B12258, B12262, B12264, B12268, B12271, B12275, B12279, B12281, B12285, B12288, B12292, B12296, B12298, B12306, B12310, B12312;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      11924: goto B11924;
      11942: goto B11942;
      11983: goto B11983;
      11998: goto B11998;
      12008: goto B12008;
      12021: goto B12021;
      12031: goto B12031;
      12044: goto B12044;
      12054: goto B12054;
      12067: goto B12067;
      12077: goto B12077;
      12079: goto B12079;
      12120: goto B12120;
      12135: goto B12135;
      12145: goto B12145;
      12158: goto B12158;
      12168: goto B12168;
      12181: goto B12181;
      12191: goto B12191;
      12204: goto B12204;
      12214: goto B12214;
      12218: goto B12218;
      12222: goto B12222;
      12226: goto B12226;
      12229: goto B12229;
      12234: goto B12234;
      12235: goto B12235;
      12239: goto B12239;
      12244: goto B12244;
      12247: goto B12247;
      12251: goto B12251;
      12254: goto B12254;
      12258: goto B12258;
      12262: goto B12262;
      12264: goto B12264;
      12268: goto B12268;
      12271: goto B12271;
      12275: goto B12275;
      12279: goto B12279;
      12281: goto B12281;
      12285: goto B12285;
      12288: goto B12288;
      12292: goto B12292;
      12296: goto B12296;
      12298: goto B12298;
      12306: goto B12306;
      12310: goto B12310;
      12312: goto B12312;
    else D.Trap('invalid continuation') end;
  B11924:
    D.Reserve(3);
    v1 := D.Pool()+538;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v2 := D.ExternalWord(D.Target(14),17);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (5));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(13)];
    if v5=0 then begin D.Step(12079); goto B12079 end else begin D.Step(11942); goto B11942 end;
  B11942:
    v1 := D.Reserve(7);
    v2 := D.Check(D.Frame^+4);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 4;
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v3 := D.Words[D.Global(18)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) * (5));
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+4)] := v6;
    D.Words[D.Check(Int64(v1)+5)] := 90;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+6)] := v7;
    v8 := D.Pool()+514;
    v9 := -(1);
    D.ResultWord(16);
    D.ResultWord(v8);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v9);
    PC := 11983;
    D.Invoke(D.Target(14),45);
    Exit;
  B11983:
    D.Release(7);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+516;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 11998;
    D.Invoke(D.Target(14),59);
    Exit;
  B11998:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(115);
    D.ResultWord(1);
    PC := 12008;
    D.Invoke(D.Target(14),47);
    Exit;
  B12008:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+518;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 12021;
    D.Invoke(D.Target(14),59);
    Exit;
  B12021:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(105);
    D.ResultWord(1);
    PC := 12031;
    D.Invoke(D.Target(14),47);
    Exit;
  B12031:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+520;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 12044;
    D.Invoke(D.Target(14),59);
    Exit;
  B12044:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(97);
    D.ResultWord(1);
    PC := 12054;
    D.Invoke(D.Target(14),47);
    Exit;
  B12054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+522;
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 12067;
    D.Invoke(D.Target(14),59);
    Exit;
  B12067:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(102);
    D.ResultWord(1);
    PC := 12077;
    D.Invoke(D.Target(14),47);
    Exit;
  B12077:
    begin D.Step(12214); goto B12214 end;
  B12079:
    v1 := D.Reserve(7);
    v2 := D.Check(D.Frame^+4);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Check(Int64(v1)+2)] := 4;
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v3 := D.Words[D.Global(18)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) * (5));
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+4)] := v6;
    D.Words[D.Check(Int64(v1)+5)] := 120;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+6)] := v7;
    v8 := D.Pool()+524;
    v9 := -(1);
    D.ResultWord(16);
    D.ResultWord(v8);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v9);
    PC := 12120;
    D.Invoke(D.Target(14),45);
    Exit;
  B12120:
    D.Release(7);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+526;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 12135;
    D.Invoke(D.Target(14),59);
    Exit;
  B12135:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(210);
    D.ResultWord(1);
    PC := 12145;
    D.Invoke(D.Target(14),47);
    Exit;
  B12145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+529;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 12158;
    D.Invoke(D.Target(14),59);
    Exit;
  B12158:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(194);
    D.ResultWord(1);
    PC := 12168;
    D.Invoke(D.Target(14),47);
    Exit;
  B12168:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+532;
    v3 := -(1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 12181;
    D.Invoke(D.Target(14),59);
    Exit;
  B12181:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(211);
    D.ResultWord(1);
    PC := 12191;
    D.Invoke(D.Target(14),47);
    Exit;
  B12191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+535;
    v3 := -(1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 12204;
    D.Invoke(D.Target(14),59);
    Exit;
  B12204:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(219);
    D.ResultWord(1);
    PC := 12214;
    D.Invoke(D.Target(14),47);
    Exit;
  B12214:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12218;
    D.Invoke(D.Target(14),49);
    Exit;
  B12218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12222;
    D.Invoke(D.Target(14),51);
    Exit;
  B12222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12226;
    D.Invoke(D.Target(14),52);
    Exit;
  B12226:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12235); goto B12235 end else begin D.Step(12229); goto B12229 end;
  B12229:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 12234;
    D.Invoke(D.Target(14),46);
    Exit;
  B12234:
    D.ReturnFrame();
    Exit;
  B12235:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12239;
    D.Invoke(D.Target(14),56);
    Exit;
  B12239:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(12312); goto B12312 end else begin D.Step(12244); goto B12244 end;
  B12244:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B12247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12251;
    D.Invoke(D.Target(14),50);
    Exit;
  B12251:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 12254;
    D.Enter(122,v1);
    Exit;
  B12254:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12258;
    D.Invoke(D.Target(14),49);
    Exit;
  B12258:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12262;
    D.Invoke(D.Target(14),55);
    Exit;
  B12262:
    begin D.Step(12218); goto B12218 end;
  B12264:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12268;
    D.Invoke(D.Target(14),50);
    Exit;
  B12268:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 12271;
    D.Enter(120,v1);
    Exit;
  B12271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12275;
    D.Invoke(D.Target(14),49);
    Exit;
  B12275:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12279;
    D.Invoke(D.Target(14),55);
    Exit;
  B12279:
    begin D.Step(12218); goto B12218 end;
  B12281:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12285;
    D.Invoke(D.Target(14),50);
    Exit;
  B12285:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 12288;
    D.Enter(121,v1);
    Exit;
  B12288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12292;
    D.Invoke(D.Target(14),49);
    Exit;
  B12292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12296;
    D.Invoke(D.Target(14),55);
    Exit;
  B12296:
    begin D.Step(12218); goto B12218 end;
  B12298:
    v1 := D.Words[D.Global(18)];
    v2 := LongInt(Int64(v1) - (10));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(10);
    D.ResultWord(v2);
    PC := 12306;
    D.Enter(123,v3);
    Exit;
  B12306:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 12310;
    D.Invoke(D.Target(14),55);
    Exit;
  B12310:
    begin D.Step(12218); goto B12218 end;
  B12312:
    v1 := D.Argument();
    begin D.Step(12218); goto B12218 end;
  end;
  procedure Routine126;
  label B12315, B12321, B12325, B12327, B12328, B12361, B12366, B12376, B12386, B12396;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      12315: goto B12315;
      12321: goto B12321;
      12325: goto B12325;
      12327: goto B12327;
      12328: goto B12328;
      12361: goto B12361;
      12366: goto B12366;
      12376: goto B12376;
      12386: goto B12386;
      12396: goto B12396;
    else D.Trap('invalid continuation') end;
  B12315:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(12325); goto B12325 end end else begin D.Step(12321); goto B12321 end;
  B12321:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 < 0);
    D.ResultWord(v3);
    begin D.Step(12325); goto B12325 end;
  B12325:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12328); goto B12328 end else begin D.Step(12327); goto B12327 end;
  B12327:
    D.ReturnFrame();
    Exit;
  B12328:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Global(27)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    if (0<0) or (0>v10) then D.Trap('range');
    v11 := LongInt(Int64(v8) + (0));
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    if (0<0) or (0>v15) then D.Trap('range');
    v16 := LongInt(Int64(v13) + (0));
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+14)];
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+15)];
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v16);
    D.ResultWord(v18);
    D.ResultWord(v20);
    PC := 12361;
    D.Invoke(D.Target(3),2);
    Exit;
  B12361:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 12366;
    D.Enter(116,v1);
    Exit;
  B12366:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (7));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 12376;
    D.Enter(72,D.Frame^);
    Exit;
  B12376:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (9));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 12386;
    D.Enter(72,D.Frame^);
    Exit;
  B12386:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (15));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 12396;
    D.Enter(72,D.Frame^);
    Exit;
  B12396:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine127;
  label B12397, B12406, B12415, B12421, B12430, B12438, B12446, B12451, B12460, B12466, B12475, B12484, B12491, B12503, B12513, B12517, B12528, B12538, B12542;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      12397: goto B12397;
      12406: goto B12406;
      12415: goto B12415;
      12421: goto B12421;
      12430: goto B12430;
      12438: goto B12438;
      12446: goto B12446;
      12451: goto B12451;
      12460: goto B12460;
      12466: goto B12466;
      12475: goto B12475;
      12484: goto B12484;
      12491: goto B12491;
      12503: goto B12503;
      12513: goto B12513;
      12517: goto B12517;
      12528: goto B12528;
      12538: goto B12538;
      12542: goto B12542;
    else D.Trap('invalid continuation') end;
  B12397:
    D.Reserve(3);
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(46)];
    D.ResultWord(v2);
    PC := 12406;
    D.Invoke(D.Target(13),4);
    Exit;
  B12406:
    v1 := D.Argument();
    v2 := RealBits(RealValue(v1) * RealValue(1148846080));
    D.ResultWord(v2);
    PC := 12415;
    D.Invoke(D.Target(13),14);
    Exit;
  B12415:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(46)];
    D.ResultWord(v2);
    PC := 12421;
    D.Invoke(D.Target(13),3);
    Exit;
  B12421:
    v1 := D.Argument();
    v2 := RealBits(RealValue(v1) * RealValue(1148846080));
    D.ResultWord(v2);
    PC := 12430;
    D.Invoke(D.Target(13),14);
    Exit;
  B12430:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Global(27);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 12438;
    D.Invoke(D.Target(3),6);
    Exit;
  B12438:
    v1 := D.ExternalAddress(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12446;
    D.Invoke(D.Target(3),6);
    Exit;
  B12446:
    v1 := D.Words[D.Global(45)];
    D.ResultWord(v1);
    PC := 12451;
    D.Invoke(D.Target(13),4);
    Exit;
  B12451:
    v1 := D.Argument();
    v2 := RealBits(RealValue(v1) * RealValue(1148846080));
    D.ResultWord(v2);
    PC := 12460;
    D.Invoke(D.Target(13),14);
    Exit;
  B12460:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(45)];
    D.ResultWord(v2);
    PC := 12466;
    D.Invoke(D.Target(13),3);
    Exit;
  B12466:
    v1 := D.Argument();
    v2 := RealBits(RealValue(v1) * RealValue(1148846080));
    D.ResultWord(v2);
    PC := 12475;
    D.Invoke(D.Target(13),14);
    Exit;
  B12475:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalAddress(D.Target(3),2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 12484;
    D.Invoke(D.Target(3),7);
    Exit;
  B12484:
    v1 := D.Global(27);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 12491;
    D.Invoke(D.Target(3),7);
    Exit;
  B12491:
    v1 := D.ExternalAddress(D.Target(3),2);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(44)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := RealBits(RealValue(v2) * RealValue(v4));
    D.ResultWord(v5);
    PC := 12503;
    D.Invoke(D.Target(13),14);
    Exit;
  B12503:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(43)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := RealBits(RealValue(v2) * RealValue(v4));
    D.ResultWord(v5);
    PC := 12513;
    D.Invoke(D.Target(13),14);
    Exit;
  B12513:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 12517;
    D.Invoke(D.Target(3),5);
    Exit;
  B12517:
    v1 := D.Global(27);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(44)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := RealBits(RealValue(v2) * RealValue(v4));
    D.ResultWord(v5);
    PC := 12528;
    D.Invoke(D.Target(13),14);
    Exit;
  B12528:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(43)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := RealBits(RealValue(v2) * RealValue(v4));
    D.ResultWord(v5);
    PC := 12538;
    D.Invoke(D.Target(13),14);
    Exit;
  B12538:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 12542;
    D.Invoke(D.Target(3),5);
    Exit;
  B12542:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine128;
  label B12543, B12551, B12561, B12567, B12577, B12583, B12593;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      12543: goto B12543;
      12551: goto B12551;
      12561: goto B12561;
      12567: goto B12567;
      12577: goto B12577;
      12583: goto B12583;
      12593: goto B12593;
    else D.Trap('invalid continuation') end;
  B12543:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(12561); goto B12561 end else begin D.Step(12551); goto B12551 end;
  B12551:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (15));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 12561;
    D.Enter(72,D.Frame^);
    Exit;
  B12561:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(12577); goto B12577 end else begin D.Step(12567); goto B12567 end;
  B12567:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (7));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 12577;
    D.Enter(72,D.Frame^);
    Exit;
  B12577:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(12593); goto B12593 end else begin D.Step(12583); goto B12583 end;
  B12583:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (9));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 12593;
    D.Enter(72,D.Frame^);
    Exit;
  B12593:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B12597, B12626, B12648, B12664, B12666, B12668, B12684, B12686, B12688, B12704, B12706, B12708, B12729, B12731, B12733, B12749, B12751, B12753, B12760, B12762, B12766, B12776, B12780, B12782, B12784, B12786, B12791, B12793, B12795, B12803, B12811, B12819, B12821, B12826, B12828, B12830, B12832, B12834, B12836, B12838, B12840, B12841, B12845, B12847, B12851, B12856, B12858;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      12597: goto B12597;
      12626: goto B12626;
      12648: goto B12648;
      12664: goto B12664;
      12666: goto B12666;
      12668: goto B12668;
      12684: goto B12684;
      12686: goto B12686;
      12688: goto B12688;
      12704: goto B12704;
      12706: goto B12706;
      12708: goto B12708;
      12729: goto B12729;
      12731: goto B12731;
      12733: goto B12733;
      12749: goto B12749;
      12751: goto B12751;
      12753: goto B12753;
      12760: goto B12760;
      12762: goto B12762;
      12766: goto B12766;
      12776: goto B12776;
      12780: goto B12780;
      12782: goto B12782;
      12784: goto B12784;
      12786: goto B12786;
      12791: goto B12791;
      12793: goto B12793;
      12795: goto B12795;
      12803: goto B12803;
      12811: goto B12811;
      12819: goto B12819;
      12821: goto B12821;
      12826: goto B12826;
      12828: goto B12828;
      12830: goto B12830;
      12832: goto B12832;
      12834: goto B12834;
      12836: goto B12836;
      12838: goto B12838;
      12840: goto B12840;
      12841: goto B12841;
      12845: goto B12845;
      12847: goto B12847;
      12851: goto B12851;
      12856: goto B12856;
      12858: goto B12858;
    else D.Trap('invalid continuation') end;
  B12597:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+542;
    D.Words[D.Check(D.Frame^+17)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+13)] := v6;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v7 := -(1);
    D.Words[D.Check(D.Frame^+15)] := v7;
    PC := 12626;
    D.Enter(127,D.Frame^);
    Exit;
  B12626:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Global(14)];
    v3 := D.Check(Int64(v2)+20);
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v4)+0)] := 2;
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v5)+1)] := 8;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Global(14)];
    v9 := D.Words[D.Check(Int64(v8)+18)];
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 12648;
    D.Invoke(D.Target(4),27);
    Exit;
  B12648:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Check(D.Frame^+15);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Words[D.Global(21)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(12668); goto B12668 end else begin D.Step(12664); goto B12664 end;
  B12664:
    PC := 12666;
    D.Enter(128,D.Frame^);
    Exit;
  B12666:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B12668:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Words[D.Global(21)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(12688); goto B12688 end else begin D.Step(12684); goto B12684 end;
  B12684:
    PC := 12686;
    D.Enter(128,D.Frame^);
    Exit;
  B12686:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B12688:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Words[D.Global(21)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(12708); goto B12708 end else begin D.Step(12704); goto B12704 end;
  B12704:
    PC := 12706;
    D.Enter(128,D.Frame^);
    Exit;
  B12706:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B12708:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v6 := D.Words[D.Global(21)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(12733); goto B12733 end else begin D.Step(12729); goto B12729 end;
  B12729:
    PC := 12731;
    D.Enter(128,D.Frame^);
    Exit;
  B12731:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B12733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Words[D.Global(21)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(12753); goto B12753 end else begin D.Step(12749); goto B12749 end;
  B12749:
    PC := 12751;
    D.Enter(128,D.Frame^);
    Exit;
  B12751:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B12753:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+10);
    v4 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 12760;
    D.Enter(12,D.Frame^);
    Exit;
  B12760:
    PC := 12762;
    D.Enter(116,D.Frame^);
    Exit;
  B12762:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 12766;
    D.Enter(112,D.Frame^);
    Exit;
  B12766:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) - (8));
    v3 := Ord((v2>=0) and (v2<=136));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(12840); goto B12840 end else begin D.Step(12776); goto B12776 end;
  B12776:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B12780:
    PC := 12782;
    D.Enter(117,D.Frame^);
    Exit;
  B12782:
    begin D.Step(12762); goto B12762 end;
  B12784:
    PC := 12786;
    D.Enter(119,D.Frame^);
    Exit;
  B12786:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12795); goto B12795 end else begin D.Step(12791); goto B12791 end;
  B12791:
    PC := 12793;
    D.Enter(128,D.Frame^);
    Exit;
  B12793:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B12795:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 12803;
    D.Enter(72,D.Frame^);
    Exit;
  B12803:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 12811;
    D.Enter(72,D.Frame^);
    Exit;
  B12811:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 12819;
    D.Enter(72,D.Frame^);
    Exit;
  B12819:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B12821:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(12762); goto B12762 end else begin D.Step(12826); goto B12826 end;
  B12826:
    PC := 12828;
    D.Enter(116,D.Frame^);
    Exit;
  B12828:
    PC := 12830;
    D.Enter(125,D.Frame^);
    Exit;
  B12830:
    PC := 12832;
    D.Enter(116,D.Frame^);
    Exit;
  B12832:
    begin D.Step(12762); goto B12762 end;
  B12834:
    PC := 12836;
    D.Enter(126,D.Frame^);
    Exit;
  B12836:
    PC := 12838;
    D.Enter(128,D.Frame^);
    Exit;
  B12838:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B12840:
    v1 := D.Argument();
    begin D.Step(12841); goto B12841 end;
  B12841:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 12845;
    D.Enter(74,D.Frame^);
    Exit;
  B12845:
    v1 := D.Argument();
    if v1=0 then begin D.Step(12762); goto B12762 end else begin D.Step(12847); goto B12847 end;
  B12847:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 12851;
    D.Enter(118,D.Frame^);
    Exit;
  B12851:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(12762); goto B12762 end else begin D.Step(12856); goto B12856 end;
  B12856:
    PC := 12858;
    D.Enter(128,D.Frame^);
    Exit;
  B12858:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B12860, B12890, B12897, B12907, B12938;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      12860: goto B12860;
      12890: goto B12890;
      12897: goto B12897;
      12907: goto B12907;
      12938: goto B12938;
    else D.Trap('invalid continuation') end;
  B12860:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+18)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v6 := -(12);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+18)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := LongInt(Int64(v9) - (30));
    D.ResultWord(0);
    D.ResultWord(28);
    D.ResultWord(v6);
    D.ResultWord(v10);
    D.ResultWord(11);
    PC := 12890;
    D.Invoke(D.Target(16),6);
    Exit;
  B12890:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(12907); goto B12907 end else begin D.Step(12897); goto B12897 end;
  B12897:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(7);
    D.ResultWord(8);
    D.ResultWord(0);
    PC := 12907;
    D.Invoke(D.Target(16),9);
    Exit;
  B12907:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v5 := D.ExternalWord(D.Target(14),17);
    v6 := D.Pool()+679;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(4);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+16)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 12938;
    D.Invoke(D.Target(16),10);
    Exit;
  B12938:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine129;
  label B12941, B12947, B12967, B12991, B13010, B13034, B13053, B13077, B13097, B13121, B13142, B13166, B13187, B13211, B13232, B13256, B13276, B13300;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      12941: goto B12941;
      12947: goto B12947;
      12967: goto B12967;
      12991: goto B12991;
      13010: goto B13010;
      13034: goto B13034;
      13053: goto B13053;
      13077: goto B13077;
      13097: goto B13097;
      13121: goto B13121;
      13142: goto B13142;
      13166: goto B13166;
      13187: goto B13187;
      13211: goto B13211;
      13232: goto B13232;
      13256: goto B13256;
      13276: goto B13276;
      13300: goto B13300;
    else D.Trap('invalid continuation') end;
  B12941:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 12947;
    D.Enter(52,D.Frame^);
    Exit;
  B12947:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.Words[D.Check(Int64(v2)+1)] := 1;
    D.ResultWord(1);
    D.ResultWord(26);
    D.ResultWord(1);
    D.ResultWord(11);
    D.ResultWord(11);
    PC := 12967;
    D.Invoke(D.Target(16),6);
    Exit;
  B12967:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v4 := D.ExternalWord(D.Target(16),4);
    v5 := D.Pool()+681;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 12991;
    D.Invoke(D.Target(16),10);
    Exit;
  B12991:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 2;
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(11);
    D.ResultWord(11);
    PC := 13010;
    D.Invoke(D.Target(16),6);
    Exit;
  B13010:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v4 := D.ExternalWord(D.Target(14),17);
    v5 := D.Pool()+682;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 13034;
    D.Invoke(D.Target(16),10);
    Exit;
  B13034:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 3;
    D.ResultWord(1);
    D.ResultWord(14);
    D.ResultWord(1);
    D.ResultWord(11);
    D.ResultWord(11);
    PC := 13053;
    D.Invoke(D.Target(16),6);
    Exit;
  B13053:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 3;
    v4 := D.ExternalWord(D.Target(14),17);
    v5 := D.Pool()+683;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 13077;
    D.Invoke(D.Target(16),10);
    Exit;
  B13077:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 4;
    v4 := -(12);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(11);
    D.ResultWord(11);
    PC := 13097;
    D.Invoke(D.Target(16),6);
    Exit;
  B13097:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 4;
    v4 := D.ExternalWord(D.Target(16),4);
    v5 := D.Pool()+684;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 13121;
    D.Invoke(D.Target(16),10);
    Exit;
  B13121:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 5;
    v4 := -(25);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(11);
    D.ResultWord(11);
    PC := 13142;
    D.Invoke(D.Target(16),6);
    Exit;
  B13142:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 5;
    v4 := D.ExternalWord(D.Target(16),4);
    v5 := D.Pool()+685;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 13166;
    D.Invoke(D.Target(16),10);
    Exit;
  B13166:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 6;
    v4 := -(38);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(11);
    D.ResultWord(11);
    PC := 13187;
    D.Invoke(D.Target(16),6);
    Exit;
  B13187:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 6;
    v4 := D.ExternalWord(D.Target(16),4);
    v5 := D.Pool()+686;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 13211;
    D.Invoke(D.Target(16),10);
    Exit;
  B13211:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 7;
    v4 := -(51);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(11);
    D.ResultWord(11);
    PC := 13232;
    D.Invoke(D.Target(16),6);
    Exit;
  B13232:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 7;
    v4 := D.ExternalWord(D.Target(16),4);
    v5 := D.Pool()+687;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 13256;
    D.Invoke(D.Target(16),10);
    Exit;
  B13256:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 8;
    v4 := -(12);
    D.ResultWord(0);
    D.ResultWord(15);
    D.ResultWord(v4);
    D.ResultWord(11);
    D.ResultWord(11);
    PC := 13276;
    D.Invoke(D.Target(16),6);
    Exit;
  B13276:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 8;
    v4 := D.ExternalWord(D.Target(16),4);
    v5 := D.Pool()+688;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 13300;
    D.Invoke(D.Target(16),10);
    Exit;
  B13300:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine130;
  label B13303, B13313, B13314, B13327, B13333, B13344, B13352, B13358, B13378, B13388, B13394, B13402, B13417, B13436, B13454, B13478, B13484, B13499, B13505;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      13303: goto B13303;
      13313: goto B13313;
      13314: goto B13314;
      13327: goto B13327;
      13333: goto B13333;
      13344: goto B13344;
      13352: goto B13352;
      13358: goto B13358;
      13378: goto B13378;
      13388: goto B13388;
      13394: goto B13394;
      13402: goto B13402;
      13417: goto B13417;
      13436: goto B13436;
      13454: goto B13454;
      13478: goto B13478;
      13484: goto B13484;
      13499: goto B13499;
      13505: goto B13505;
    else D.Trap('invalid continuation') end;
  B13303:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(13314); goto B13314 end else begin D.Step(13313); goto B13313 end;
  B13313:
    D.ReturnFrame();
    Exit;
  B13314:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+18);
    D.ResultWord(v5);
    PC := 13327;
    D.Invoke(D.Target(16),1);
    Exit;
  B13327:
    v1 := D.ExternalWord(D.Target(16),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13344); goto B13344 end else begin D.Step(13333); goto B13333 end;
  B13333:
    v1 := D.ExternalWord(D.Target(16),2);
    D.Words[D.Global(21)] := v1;
    v2 := D.ExternalWord(D.Target(16),3);
    D.Words[D.Global(20)] := v2;
    D.ReturnFrame();
    Exit;
  B13344:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 13352;
    D.Invoke(D.Target(4),25);
    Exit;
  B13352:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    PC := 13358;
    D.Invoke(D.Target(16),4);
    Exit;
  B13358:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(26);
    D.SaveValues();
    v3 := D.Pool()+689;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+16)];
    D.Store(v6);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 13378;
    D.Invoke(D.Target(14),7);
    Exit;
  B13378:
    D.Release(1);
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := LongInt(Int64(v4) + (8));
    D.ResultWord(v5);
    D.ResultWord(15);
    PC := 13388;
    D.Invoke(D.Target(4),6);
    Exit;
  B13388:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13417); goto B13417 end else begin D.Step(13394); goto B13394 end;
  B13394:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    D.ResultWord(35);
    PC := 13402;
    D.Invoke(D.Target(19),5);
    Exit;
  B13402:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+18)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Global(21)] := v3;
    v4 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Global(20)] := v4;
    D.ReturnFrame();
    Exit;
  B13417:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+19)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+18)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 13436;
    D.Invoke(D.Target(4),8);
    Exit;
  B13436:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 8;
    v4 := -(12);
    D.ResultWord(0);
    D.ResultWord(15);
    D.ResultWord(v4);
    D.ResultWord(12);
    D.ResultWord(11);
    PC := 13454;
    D.Invoke(D.Target(16),6);
    Exit;
  B13454:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 8;
    v4 := D.ExternalWord(D.Target(16),4);
    v5 := D.Pool()+691;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 13478;
    D.Invoke(D.Target(16),10);
    Exit;
  B13478:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 13484;
    D.Enter(52,D.Frame^);
    Exit;
  B13484:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+24)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+25)] := v6;
    v7 := D.Check(D.Frame^+4);
    D.ResultWord(v7);
    PC := 13499;
    D.Invoke(D.Target(4),2);
    Exit;
  B13499:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    PC := 13505;
    D.Invoke(D.Target(4),3);
    Exit;
  B13505:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine131;
  label B13506, B13523, B13529, B13540, B13548, B13554, B13570, B13576, B13584, B13599, B13611, B13632, B13647, B13655, B13659, B13665;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      13506: goto B13506;
      13523: goto B13523;
      13529: goto B13529;
      13540: goto B13540;
      13548: goto B13548;
      13554: goto B13554;
      13570: goto B13570;
      13576: goto B13576;
      13584: goto B13584;
      13599: goto B13599;
      13611: goto B13611;
      13632: goto B13632;
      13647: goto B13647;
      13655: goto B13655;
      13659: goto B13659;
      13665: goto B13665;
    else D.Trap('invalid continuation') end;
  B13506:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Check(Int64(v4)+18);
    D.ResultWord(v5);
    PC := 13523;
    D.Invoke(D.Target(16),1);
    Exit;
  B13523:
    v1 := D.ExternalWord(D.Target(16),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13540); goto B13540 end else begin D.Step(13529); goto B13529 end;
  B13529:
    v1 := D.ExternalWord(D.Target(16),2);
    D.Words[D.Global(21)] := v1;
    v2 := D.ExternalWord(D.Target(16),3);
    D.Words[D.Global(20)] := v2;
    D.ReturnFrame();
    Exit;
  B13540:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 13548;
    D.Invoke(D.Target(4),25);
    Exit;
  B13548:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    PC := 13554;
    D.Invoke(D.Target(16),4);
    Exit;
  B13554:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+26)];
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+27)];
    v8 := D.Check(Int64(v7)+26);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 13570;
    D.Invoke(D.Target(4),6);
    Exit;
  B13570:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13599); goto B13599 end else begin D.Step(13576); goto B13576 end;
  B13576:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    D.ResultWord(35);
    PC := 13584;
    D.Invoke(D.Target(19),5);
    Exit;
  B13584:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+18)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Global(21)] := v3;
    v4 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Global(20)] := v4;
    D.ReturnFrame();
    Exit;
  B13599:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+24)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+25)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 13611;
    D.Invoke(D.Target(4),5);
    Exit;
  B13611:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v5) - (4));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+18)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) - (26));
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(13);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 13632;
    D.Invoke(D.Target(4),8);
    Exit;
  B13632:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+24);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := D.Check(Int64(v4)+19);
    D.ForwardWords(v2,v5,4);
    v6 := D.Check(D.Frame^+4);
    D.ResultWord(v6);
    PC := 13647;
    D.Invoke(D.Target(4),2);
    Exit;
  B13647:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+19)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v3);
    PC := 13655;
    D.Enter(129,D.Frame^);
    Exit;
  B13655:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 13659;
    D.Enter(56,D.Frame^);
    Exit;
  B13659:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    PC := 13665;
    D.Invoke(D.Target(4),3);
    Exit;
  B13665:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine132;
  label B13666, B13688;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      13666: goto B13666;
      13688: goto B13688;
    else D.Trap('invalid continuation') end;
  B13666:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := D.Check(Int64(v3)+19);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := SarLongInt(v8,1 and 31);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := SarLongInt(v11,1 and 31);
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 13688;
    D.Enter(13,D.Frame^);
    Exit;
  B13688:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine133;
  label B13689;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      13689: goto B13689;
    else D.Trap('invalid continuation') end;
  B13689:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>2) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+18)];
    v10 := D.Words[D.Check(Int64(v9)+21)];
    v11 := SarLongInt(v10,1 and 31);
    v12 := RealBits(v11);
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    if RealValue(v14)=0 then D.Trap('real division by zero');
    v15 := RealBits(RealValue(v12) / RealValue(v14));
    v16 := RealBits(RealValue(v7) - RealValue(v15));
    D.Words[D.Check(Int64(v2)+3)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(Int64(v18)+4)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    if (v21<0) or (v21>2) then D.Trap('range');
    v22 := D.Words[D.Check(Int64(v19)+(v21))];
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := D.Words[D.Check(Int64(v23)+18)];
    v25 := D.Words[D.Check(Int64(v24)+22)];
    v26 := SarLongInt(v25,1 and 31);
    v27 := RealBits(v26);
    v28 := D.Words[D.Check(D.Frame^+4)];
    v29 := D.Words[D.Check(Int64(v28)+5)];
    if RealValue(v29)=0 then D.Trap('real division by zero');
    v30 := RealBits(RealValue(v27) / RealValue(v29));
    v31 := RealBits(RealValue(v22) - RealValue(v30));
    D.Words[D.Check(Int64(v17)+4)] := v31;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine134;
  label B13739, B13751, B13752, B13755, B13769, B13773;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      13739: goto B13739;
      13751: goto B13751;
      13752: goto B13752;
      13755: goto B13755;
      13769: goto B13769;
      13773: goto B13773;
    else D.Trap('invalid continuation') end;
  B13739:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(Int64(v5)+17)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v7 and $7fffffff)<=$7f800000) and (RealValue(v3)>RealValue(v7)));
    v9 := Ord(((v3 and $7fffffff)<=$7f800000) and ((v7 and $7fffffff)<=$7f800000) and (RealValue(v3)<RealValue(v7)));
    v10 := Ord(v8 >= v9);
    if v10=0 then begin D.Step(13752); goto B13752 end else begin D.Step(13751); goto B13751 end;
  B13751:
    D.ReturnFrame();
    Exit;
  B13752:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 13755;
    D.Enter(132,v1);
    Exit;
  B13755:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := RealBits(RealValue(v3) * RealValue(1073741824));
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    PC := 13769;
    D.Enter(133,v5);
    Exit;
  B13769:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 13773;
    D.Enter(56,D.Frame^);
    Exit;
  B13773:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine135;
  label B13774, B13777, B13791, B13795;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      13774: goto B13774;
      13777: goto B13777;
      13791: goto B13791;
      13795: goto B13795;
    else D.Trap('invalid continuation') end;
  B13774:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 13777;
    D.Enter(132,v1);
    Exit;
  B13777:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if RealValue(1073741824)=0 then D.Trap('real division by zero');
    v4 := RealBits(RealValue(v3) / RealValue(1073741824));
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    PC := 13791;
    D.Enter(133,v5);
    Exit;
  B13791:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 13795;
    D.Enter(56,D.Frame^);
    Exit;
  B13795:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine136;
  label B13796, B13810, B13811, B13821, B13822, B13829, B13832;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      13796: goto B13796;
      13810: goto B13810;
      13811: goto B13811;
      13821: goto B13821;
      13822: goto B13822;
      13829: goto B13829;
      13832: goto B13832;
    else D.Trap('invalid continuation') end;
  B13796:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.ExternalWord(D.Target(16),5);
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(13811); goto B13811 end else begin D.Step(13810); goto B13810 end;
  B13810:
    D.ReturnFrame();
    Exit;
  B13811:
    v1 := D.ExternalWord(D.Target(16),5);
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+19)];
    if v3=0 then begin D.Step(13822); goto B13822 end else begin D.Step(13821); goto B13821 end;
  B13821:
    D.ReturnFrame();
    Exit;
  B13822:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 13829;
    D.Enter(52,D.Frame^);
    Exit;
  B13829:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 13832;
    D.Enter(52,D.Frame^);
    Exit;
  B13832:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine137;
  label B13833, B13846, B13851, B13853, B13854, B13879, B13893, B13899, B13901, B13907, B13908, B13928, B13934, B13943;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      13833: goto B13833;
      13846: goto B13846;
      13851: goto B13851;
      13853: goto B13853;
      13854: goto B13854;
      13879: goto B13879;
      13893: goto B13893;
      13899: goto B13899;
      13901: goto B13901;
      13907: goto B13907;
      13908: goto B13908;
      13928: goto B13928;
      13934: goto B13934;
      13943: goto B13943;
    else D.Trap('invalid continuation') end;
  B13833:
    D.Reserve(1);
    v1 := D.Global(48);
    v2 := D.Global(49);
    v3 := D.Words[D.Global(49)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 13846;
    D.Enter(72,D.Frame^);
    Exit;
  B13846:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13854); goto B13854 end else begin D.Step(13851); goto B13851 end;
  B13851:
    PC := 13853;
    D.Enter(73,D.Frame^);
    Exit;
  B13853:
    D.ReturnFrame();
    Exit;
  B13854:
    v1 := D.Words[D.Global(48)];
    v2 := D.Words[D.Global(49)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    v3 := D.ExternalWord(D.Target(16),5);
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Global(48)];
    v6 := D.Words[D.Global(49)];
    if (v6<0) or (v6>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+18)];
    D.ResultWord(v8);
    PC := 13879;
    D.Invoke(D.Target(4),4);
    Exit;
  B13879:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Global(17)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := D.Words[D.Global(18)];
    v6 := D.Check(Int64(v5)+26);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 13893;
    D.Invoke(D.Target(4),6);
    Exit;
  B13893:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(13908); goto B13908 end else begin D.Step(13899); goto B13899 end;
  B13899:
    PC := 13901;
    D.Enter(73,D.Frame^);
    Exit;
  B13901:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    PC := 13907;
    D.Invoke(D.Target(4),3);
    Exit;
  B13907:
    D.ReturnFrame();
    Exit;
  B13908:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+24);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := D.Check(Int64(v4)+19);
    D.ForwardWords(v2,v5,4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+18)];
    v8 := -(2);
    v9 := -(13);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 13928;
    D.Invoke(D.Target(4),5);
    Exit;
  B13928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    PC := 13934;
    D.Invoke(D.Target(4),3);
    Exit;
  B13934:
    v1 := D.Words[D.Global(48)];
    v2 := D.Words[D.Global(49)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    PC := 13943;
    D.Enter(56,D.Frame^);
    Exit;
  B13943:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine138;
  label B13944, B13952, B13954, B13955, B13961, B13962, B13971, B13974, B13990, B13993, B14009, B14012, B14028, B14039, B14041, B14050, B14063, B14086, B14107, B14111;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      13944: goto B13944;
      13952: goto B13952;
      13954: goto B13954;
      13955: goto B13955;
      13961: goto B13961;
      13962: goto B13962;
      13971: goto B13971;
      13974: goto B13974;
      13990: goto B13990;
      13993: goto B13993;
      14009: goto B14009;
      14012: goto B14012;
      14028: goto B14028;
      14039: goto B14039;
      14041: goto B14041;
      14050: goto B14050;
      14063: goto B14063;
      14086: goto B14086;
      14107: goto B14107;
      14111: goto B14111;
    else D.Trap('invalid continuation') end;
  B13944:
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(13955); goto B13955 end else begin D.Step(13952); goto B13952 end;
  B13952:
    PC := 13954;
    D.Enter(67,D.Frame^);
    Exit;
  B13954:
    D.ReturnFrame();
    Exit;
  B13955:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(13962); goto B13962 end else begin D.Step(13961); goto B13961 end;
  B13961:
    D.ReturnFrame();
    Exit;
  B13962:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := D.Words[D.Check(Int64(v3)+74)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(14012); goto B14012 end else begin D.Step(13971); goto B13971 end;
  B13971:
    v1 := D.Words[D.Global(13)];
    if v1=0 then begin D.Step(13993); goto B13993 end else begin D.Step(13974); goto B13974 end;
  B13974:
    D.Store(240);
    v1 := D.Pool()+692;
    v2 := -(1);
    D.ResultWord(180);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 13990;
    D.Invoke(D.Target(14),15);
    Exit;
  B13990:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B13993:
    D.Store(240);
    v1 := D.Pool()+698;
    v2 := -(1);
    D.ResultWord(180);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 14009;
    D.Invoke(D.Target(14),15);
    Exit;
  B14009:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B14012:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+74)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(14050); goto B14050 end else begin D.Step(14028); goto B14028 end;
  B14028:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := Ord(v6 = v8);
    if v9=0 then begin D.Step(14041); goto B14041 end else begin D.Step(14039); goto B14039 end;
  B14039:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(14041); goto B14041 end;
  B14041:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(14028); goto B14028 end else begin D.Step(14050); goto B14050 end;
  B14050:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+74)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(14086); goto B14086 end else begin D.Step(14063); goto B14063 end;
  B14063:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Check(Int64(v6)+73);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Check(v7);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Words[D.Check(Int64(v11)+(v9))];
    D.Words[D.Check(Int64(v5)+(v3))] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(14063); goto B14063 end else begin D.Step(14086); goto B14086 end;
  B14086:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+74)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    D.Words[D.Check(Int64(v6)+(v4))] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Check(Int64(v7)+73);
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+74)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(4);
    PC := 14107;
    D.Enter(72,D.Frame^);
    Exit;
  B14107:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    PC := 14111;
    D.Enter(63,D.Frame^);
    Exit;
  B14111:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B14112, B14128, B14130, B14137, B14138, B14148, B14149, B14154, B14160, B14168, B14173, B14177, B14185, B14190, B14194, B14202, B14208, B14209, B14222, B14225, B14226, B14231, B14243, B14244, B14249, B14251, B14252, B14260, B14263, B14265, B14267, B14269, B14271, B14273, B14275, B14277, B14279, B14283, B14288, B14292, B14297, B14301, B14306, B14310, B14315, B14320, B14322, B14324, B14326, B14328, B14329, B14334, B14344;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      14112: goto B14112;
      14128: goto B14128;
      14130: goto B14130;
      14137: goto B14137;
      14138: goto B14138;
      14148: goto B14148;
      14149: goto B14149;
      14154: goto B14154;
      14160: goto B14160;
      14168: goto B14168;
      14173: goto B14173;
      14177: goto B14177;
      14185: goto B14185;
      14190: goto B14190;
      14194: goto B14194;
      14202: goto B14202;
      14208: goto B14208;
      14209: goto B14209;
      14222: goto B14222;
      14225: goto B14225;
      14226: goto B14226;
      14231: goto B14231;
      14243: goto B14243;
      14244: goto B14244;
      14249: goto B14249;
      14251: goto B14251;
      14252: goto B14252;
      14260: goto B14260;
      14263: goto B14263;
      14265: goto B14265;
      14267: goto B14267;
      14269: goto B14269;
      14271: goto B14271;
      14273: goto B14273;
      14275: goto B14275;
      14277: goto B14277;
      14279: goto B14279;
      14283: goto B14283;
      14288: goto B14288;
      14292: goto B14292;
      14297: goto B14297;
      14301: goto B14301;
      14306: goto B14306;
      14310: goto B14310;
      14315: goto B14315;
      14320: goto B14320;
      14322: goto B14322;
      14324: goto B14324;
      14326: goto B14326;
      14328: goto B14328;
      14329: goto B14329;
      14334: goto B14334;
      14344: goto B14344;
    else D.Trap('invalid continuation') end;
  B14112:
    D.Reserve(5);
    v1 := D.Pool()+705;
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Global(24)];
    D.ResultWord(v3);
    PC := 14128;
    D.Invoke(D.Target(4),10);
    Exit;
  B14128:
    PC := 14130;
    D.Enter(33,D.Frame^);
    Exit;
  B14130:
    v1 := D.ExternalWord(D.Target(16),5);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(14138); goto B14138 end else begin D.Step(14137); goto B14137 end;
  B14137:
    D.ReturnFrame();
    Exit;
  B14138:
    v1 := D.ExternalWord(D.Target(16),5);
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(14149); goto B14149 end else begin D.Step(14148); goto B14148 end;
  B14148:
    D.ReturnFrame();
    Exit;
  B14149:
    v1 := D.ExternalWord(D.Target(16),11);
    if v1=0 then begin D.Step(14226); goto B14226 end else begin D.Step(14154); goto B14154 end;
  B14154:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(14226); goto B14226 end else begin D.Step(14160); goto B14160 end;
  B14160:
    v1 := D.ExternalWord(D.Target(16),13);
    v2 := Ord(v1 < 39);
    if v2=0 then begin D.Step(14173); goto B14173 end else begin D.Step(14168); goto B14168 end;
  B14168:
    D.Words[D.Check(D.Frame^+6)] := 39;
    begin D.Step(14177); goto B14177 end;
  B14173:
    v1 := D.ExternalWord(D.Target(16),13);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(14177); goto B14177 end;
  B14177:
    v1 := D.ExternalWord(D.Target(16),12);
    v2 := Ord(v1 < 91);
    if v2=0 then begin D.Step(14190); goto B14190 end else begin D.Step(14185); goto B14185 end;
  B14185:
    D.Words[D.Check(D.Frame^+5)] := 91;
    begin D.Step(14194); goto B14194 end;
  B14190:
    v1 := D.ExternalWord(D.Target(16),12);
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(14194); goto B14194 end;
  B14194:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 14202;
    D.Invoke(D.Target(4),6);
    Exit;
  B14202:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14209); goto B14209 end else begin D.Step(14208); goto B14208 end;
  B14208:
    D.ReturnFrame();
    Exit;
  B14209:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := LongInt(Int64(v4) + (15));
    D.ForwardWords(v2,v5,10);
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    PC := 14222;
    D.Enter(56,D.Frame^);
    Exit;
  B14222:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 14225;
    D.Enter(52,D.Frame^);
    Exit;
  B14225:
    D.ReturnFrame();
    Exit;
  B14226:
    v1 := D.ExternalWord(D.Target(16),8);
    if v1=0 then begin D.Step(14244); goto B14244 end else begin D.Step(14231); goto B14231 end;
  B14231:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.ExternalWord(D.Target(16),9);
    v4 := D.ExternalWord(D.Target(16),10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 14243;
    D.Invoke(D.Target(4),5);
    Exit;
  B14243:
    D.ReturnFrame();
    Exit;
  B14244:
    v1 := D.ExternalWord(D.Target(16),7);
    if v1=0 then begin D.Step(14252); goto B14252 end else begin D.Step(14249); goto B14249 end;
  B14249:
    PC := 14251;
    D.Enter(138,D.Frame^);
    Exit;
  B14251:
    D.ReturnFrame();
    Exit;
  B14252:
    v1 := D.ExternalWord(D.Target(16),6);
    v2 := Ord((v1>=0) and (v1<=8));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(14328); goto B14328 end else begin D.Step(14260); goto B14260 end;
  B14260:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B14263:
    PC := 14265;
    D.Enter(136,D.Frame^);
    Exit;
  B14265:
    begin D.Step(14329); goto B14329 end;
  B14267:
    PC := 14269;
    D.Enter(137,D.Frame^);
    Exit;
  B14269:
    begin D.Step(14329); goto B14329 end;
  B14271:
    PC := 14273;
    D.Enter(135,D.Frame^);
    Exit;
  B14273:
    begin D.Step(14329); goto B14329 end;
  B14275:
    PC := 14277;
    D.Enter(134,D.Frame^);
    Exit;
  B14277:
    begin D.Step(14329); goto B14329 end;
  B14279:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 14283;
    D.Enter(98,D.Frame^);
    Exit;
  B14283:
    D.Words[D.Global(36)] := 0;
    begin D.Step(14329); goto B14329 end;
  B14288:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 14292;
    D.Enter(98,D.Frame^);
    Exit;
  B14292:
    D.Words[D.Global(36)] := 0;
    begin D.Step(14329); goto B14329 end;
  B14297:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 14301;
    D.Enter(98,D.Frame^);
    Exit;
  B14301:
    D.Words[D.Global(36)] := 0;
    begin D.Step(14329); goto B14329 end;
  B14306:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 14310;
    D.Enter(98,D.Frame^);
    Exit;
  B14310:
    D.Words[D.Global(36)] := 0;
    begin D.Step(14329); goto B14329 end;
  B14315:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    if v2=0 then begin D.Step(14324); goto B14324 end else begin D.Step(14320); goto B14320 end;
  B14320:
    PC := 14322;
    D.Enter(131,D.Frame^);
    Exit;
  B14322:
    begin D.Step(14329); goto B14329 end;
  B14324:
    PC := 14326;
    D.Enter(130,D.Frame^);
    Exit;
  B14326:
    begin D.Step(14329); goto B14329 end;
  B14328:
    v1 := D.Argument();
    begin D.Step(14329); goto B14329 end;
  B14329:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(14344); goto B14344 end else begin D.Step(14334); goto B14334 end;
  B14334:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.ExternalWord(D.Target(16),6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 14344;
    D.Invoke(D.Target(16),8);
    Exit;
  B14344:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B14345, B14357, B14375, B14384, B14401;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      14345: goto B14345;
      14357: goto B14357;
      14375: goto B14375;
      14384: goto B14384;
      14401: goto B14401;
    else D.Trap('invalid continuation') end;
  B14345:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(49)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(14401); goto B14401 end else begin D.Step(14357); goto B14357 end;
  B14357:
    v1 := D.Words[D.Global(48)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(49)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+18)];
    v6 := -(26);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v6);
    PC := 14375;
    D.Invoke(D.Target(4),5);
    Exit;
  B14375:
    v1 := D.Words[D.Global(48)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(49)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v4);
    PC := 14384;
    D.Enter(52,D.Frame^);
    Exit;
  B14384:
    v1 := D.Words[D.Global(48)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(49)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(14357); goto B14357 end else begin D.Step(14401); goto B14401 end;
  B14401:
    v1 := D.Global(48);
    v2 := D.Global(49);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B14413, B14426, B14436, B14443;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      14413: goto B14413;
      14426: goto B14426;
      14436: goto B14436;
      14443: goto B14443;
    else D.Trap('invalid continuation') end;
  B14413:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(Int64(v2)+17);
    D.ResultWord(v3);
    D.ResultWord(19);
    PC := 14426;
    D.Invoke(D.Target(19),5);
    Exit;
  B14426:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+16)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v2)+18);
    D.ResultWord(v3);
    PC := 14436;
    D.Invoke(D.Target(4),2);
    Exit;
  B14436:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(30);
    PC := 14443;
    D.Invoke(D.Target(19),5);
    Exit;
  B14443:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B14444, B14463, B14468, B14469, B14481, B14486, B14487, B14503, B14508, B14509, B14516, B14521, B14522, B14528, B14534, B14545, B14559, B14565, B14575, B14581, B14589, B14597, B14603, B14615, B14626, B14647, B14657, B14663, B14790, B14798, B14806, B14812, B14824, B14826, B14827, B14846, B14851, B14859, B14867, B14873, B14885, B14886, B14897, B14913, B14923, B14944;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      14444: goto B14444;
      14463: goto B14463;
      14468: goto B14468;
      14469: goto B14469;
      14481: goto B14481;
      14486: goto B14486;
      14487: goto B14487;
      14503: goto B14503;
      14508: goto B14508;
      14509: goto B14509;
      14516: goto B14516;
      14521: goto B14521;
      14522: goto B14522;
      14528: goto B14528;
      14534: goto B14534;
      14545: goto B14545;
      14559: goto B14559;
      14565: goto B14565;
      14575: goto B14575;
      14581: goto B14581;
      14589: goto B14589;
      14597: goto B14597;
      14603: goto B14603;
      14615: goto B14615;
      14626: goto B14626;
      14647: goto B14647;
      14657: goto B14657;
      14663: goto B14663;
      14790: goto B14790;
      14798: goto B14798;
      14806: goto B14806;
      14812: goto B14812;
      14824: goto B14824;
      14826: goto B14826;
      14827: goto B14827;
      14846: goto B14846;
      14851: goto B14851;
      14859: goto B14859;
      14867: goto B14867;
      14873: goto B14873;
      14885: goto B14885;
      14886: goto B14886;
      14897: goto B14897;
      14913: goto B14913;
      14923: goto B14923;
      14944: goto B14944;
    else D.Trap('invalid continuation') end;
  B14444:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(Int64(v2)+73);
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+74)];
    v7 := LongInt(Int64(v6) + (2));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 14463;
    D.Enter(72,D.Frame^);
    Exit;
  B14463:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14469); goto B14469 end else begin D.Step(14468); goto B14468 end;
  B14468:
    D.ReturnFrame();
    Exit;
  B14469:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+74)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v6) + (v4));
    D.ResultWord(v7);
    D.ResultWord(30);
    PC := 14481;
    D.Enter(71,D.Frame^);
    Exit;
  B14481:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14487); goto B14487 end else begin D.Step(14486); goto B14486 end;
  B14486:
    D.ReturnFrame();
    Exit;
  B14487:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+74)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Check(Int64(v7)+17);
    D.ResultWord(v8);
    D.ResultWord(19);
    PC := 14503;
    D.Enter(71,D.Frame^);
    Exit;
  B14503:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14509); goto B14509 end else begin D.Step(14508); goto B14508 end;
  B14508:
    D.ReturnFrame();
    Exit;
  B14509:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    D.ResultWord(81);
    PC := 14516;
    D.Enter(71,D.Frame^);
    Exit;
  B14516:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14522); goto B14522 end else begin D.Step(14521); goto B14521 end;
  B14521:
    D.ReturnFrame();
    Exit;
  B14522:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    PC := 14528;
    D.Invoke(D.Target(16),1);
    Exit;
  B14528:
    v1 := D.ExternalWord(D.Target(16),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14545); goto B14545 end else begin D.Step(14534); goto B14534 end;
  B14534:
    v1 := D.ExternalWord(D.Target(16),2);
    D.Words[D.Global(21)] := v1;
    v2 := D.ExternalWord(D.Target(16),3);
    D.Words[D.Global(20)] := v2;
    D.ReturnFrame();
    Exit;
  B14545:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(Int64(v3)+73);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+74)];
    v7 := D.Check(v4);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(v6))];
    D.ResultWord(v2);
    D.ResultWord(v9);
    PC := 14559;
    D.Invoke(D.Target(4),25);
    Exit;
  B14559:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    PC := 14565;
    D.Invoke(D.Target(16),4);
    Exit;
  B14565:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(160);
    D.ResultWord(100);
    PC := 14575;
    D.Invoke(D.Target(4),6);
    Exit;
  B14575:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14626); goto B14626 end else begin D.Step(14581); goto B14581 end;
  B14581:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    D.ResultWord(81);
    PC := 14589;
    D.Invoke(D.Target(19),5);
    Exit;
  B14589:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+17);
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 14597;
    D.Invoke(D.Target(19),5);
    Exit;
  B14597:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    PC := 14603;
    D.Invoke(D.Target(4),2);
    Exit;
  B14603:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+73);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+74)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 14615;
    D.Enter(72,D.Frame^);
    Exit;
  B14615:
    v1 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Global(21)] := v1;
    v2 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Global(20)] := v2;
    D.ReturnFrame();
    Exit;
  B14626:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v5) - (4));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+18)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) - (26));
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(13);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 14647;
    D.Invoke(D.Target(4),8);
    Exit;
  B14647:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(50);
    D.ResultWord(240);
    PC := 14657;
    D.Invoke(D.Target(4),5);
    Exit;
  B14657:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    PC := 14663;
    D.Invoke(D.Target(4),3);
    Exit;
  B14663:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+5)] := 1065353216;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+15)] := 0;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+2)] := 2;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+1)] := 1;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Check(Int64(v8)+20);
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+18)];
    v12 := LongInt(Int64(v11) + (15));
    D.ForwardWords(v9,v12,10);
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v13)+19)] := 0;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+16)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(Int64(v16)+17)];
    D.Words[D.Check(D.Frame^+8)] := v17;
    D.Words[D.Check(Int64(v17)+0)] := 1092616192;
    v18 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v18)+1)] := 1092616192;
    v19 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v19)+2)] := 1036831949;
    v20 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v20)+3)] := 1036831949;
    v21 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v21)+4)] := 1120403456;
    v22 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v22)+5)] := 1120403456;
    v23 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v23)+6)] := 0;
    v24 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v24)+7)] := 100;
    v25 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v25)+8)] := 100;
    v26 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v26)+9)] := 1120403456;
    v27 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v27)+10)] := 0;
    v28 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v28)+13)] := 1;
    v29 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v29)+14)] := 0;
    v30 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v30)+12)] := 1;
    v31 := D.Words[D.Check(D.Frame^+6)];
    v32 := D.Words[D.Check(Int64(v31)+72)];
    v33 := D.Words[D.Check(Int64(v32)+1)];
    v34 := Ord(v33 < 0);
    if v34=0 then begin D.Step(14827); goto B14827 end else begin D.Step(14790); goto B14790 end;
  B14790:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    D.ResultWord(81);
    PC := 14798;
    D.Invoke(D.Target(19),5);
    Exit;
  B14798:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+17);
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 14806;
    D.Invoke(D.Target(19),5);
    Exit;
  B14806:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    PC := 14812;
    D.Invoke(D.Target(4),2);
    Exit;
  B14812:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+73);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+74)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 14824;
    D.Enter(72,D.Frame^);
    Exit;
  B14824:
    PC := 14826;
    D.Enter(69,D.Frame^);
    Exit;
  B14826:
    D.ReturnFrame();
    Exit;
  B14827:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+16);
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+72)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 14846;
    D.Enter(72,D.Frame^);
    Exit;
  B14846:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14886); goto B14886 end else begin D.Step(14851); goto B14851 end;
  B14851:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    D.ResultWord(81);
    PC := 14859;
    D.Invoke(D.Target(19),5);
    Exit;
  B14859:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+17);
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 14867;
    D.Invoke(D.Target(19),5);
    Exit;
  B14867:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    PC := 14873;
    D.Invoke(D.Target(4),2);
    Exit;
  B14873:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+73);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+74)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 14885;
    D.Enter(72,D.Frame^);
    Exit;
  B14885:
    D.ReturnFrame();
    Exit;
  B14886:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(14913); goto B14913 end else begin D.Step(14897); goto B14897 end;
  B14897:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Words[D.Check(Int64(v5)+(v3))] := 1;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(14897); goto B14897 end else begin D.Step(14913); goto B14913 end;
  B14913:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+74)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(Int64(v6)+(v4))];
    D.ResultWord(v7);
    PC := 14923;
    D.Enter(129,D.Frame^);
    Exit;
  B14923:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+18)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Check(v3);
    if (0<0) or (0>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Words[D.Check(Int64(v5)+(0))] := 2;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Check(Int64(v6)+73);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+74)];
    v10 := D.Check(v7);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Words[D.Check(Int64(v11)+(v9))];
    D.ResultWord(v12);
    PC := 14944;
    D.Enter(56,D.Frame^);
    Exit;
  B14944:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B14945, B14952, B14957, B14959, B14960;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      14945: goto B14945;
      14952: goto B14952;
      14957: goto B14957;
      14959: goto B14959;
      14960: goto B14960;
    else D.Trap('invalid continuation') end;
  B14945:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 14952;
    D.Enter(61,D.Frame^);
    Exit;
  B14952:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14960); goto B14960 end else begin D.Step(14957); goto B14957 end;
  B14957:
    PC := 14959;
    D.Enter(73,D.Frame^);
    Exit;
  B14959:
    D.ReturnFrame();
    Exit;
  B14960:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v2)+73);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+74)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    D.Words[D.Check(Int64(v1)+0)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B14971, B14976, B14981, B14983, B14984;
  var v1, v2: LongInt;
  begin
    case PC of
      14971: goto B14971;
      14976: goto B14976;
      14981: goto B14981;
      14983: goto B14983;
      14984: goto B14984;
    else D.Trap('invalid continuation') end;
  B14971:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    D.ResultWord(v2);
    PC := 14976;
    D.Enter(61,D.Frame^);
    Exit;
  B14976:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(14984); goto B14984 end else begin D.Step(14981); goto B14981 end;
  B14981:
    PC := 14983;
    D.Enter(73,D.Frame^);
    Exit;
  B14983:
    D.ReturnFrame();
    Exit;
  B14984:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B14985, B14999, B15004, B15006, B15007, B15012, B15025, B15026, B15041, B15046, B15052, B15053, B15071, B15078, B15084, B15085, B15091, B15097, B15107, B15114, B15120, B15121, B15150, B15158, B15168, B15178, B15185, B15191, B15192, B15196, B15201, B15211, B15219, B15229, B15239, B15246, B15252, B15253;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      14985: goto B14985;
      14999: goto B14999;
      15004: goto B15004;
      15006: goto B15006;
      15007: goto B15007;
      15012: goto B15012;
      15025: goto B15025;
      15026: goto B15026;
      15041: goto B15041;
      15046: goto B15046;
      15052: goto B15052;
      15053: goto B15053;
      15071: goto B15071;
      15078: goto B15078;
      15084: goto B15084;
      15085: goto B15085;
      15091: goto B15091;
      15097: goto B15097;
      15107: goto B15107;
      15114: goto B15114;
      15120: goto B15120;
      15121: goto B15121;
      15150: goto B15150;
      15158: goto B15158;
      15168: goto B15168;
      15178: goto B15178;
      15185: goto B15185;
      15191: goto B15191;
      15192: goto B15192;
      15196: goto B15196;
      15201: goto B15201;
      15211: goto B15211;
      15219: goto B15219;
      15229: goto B15229;
      15239: goto B15239;
      15246: goto B15246;
      15252: goto B15252;
      15253: goto B15253;
    else D.Trap('invalid continuation') end;
  B14985:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Global(15);
    v3 := D.Global(16);
    v4 := D.Words[D.Global(16)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 14999;
    D.Enter(72,D.Frame^);
    Exit;
  B14999:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15007); goto B15007 end else begin D.Step(15004); goto B15004 end;
  B15004:
    PC := 15006;
    D.Enter(73,D.Frame^);
    Exit;
  B15006:
    D.ReturnFrame();
    Exit;
  B15007:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(81);
    PC := 15012;
    D.Enter(71,D.Frame^);
    Exit;
  B15012:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Global(21)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(15026); goto B15026 end else begin D.Step(15025); goto B15025 end;
  B15025:
    D.ReturnFrame();
    Exit;
  B15026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+714;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(Int64(v5)+72);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 15041;
    D.Enter(71,D.Frame^);
    Exit;
  B15041:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15053); goto B15053 end else begin D.Step(15046); goto B15046 end;
  B15046:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(81);
    PC := 15052;
    D.Invoke(D.Target(19),5);
    Exit;
  B15052:
    D.ReturnFrame();
    Exit;
  B15053:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Global(21)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(15085); goto B15085 end else begin D.Step(15071); goto B15071 end;
  B15071:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+72);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 15078;
    D.Invoke(D.Target(19),5);
    Exit;
  B15078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(81);
    PC := 15084;
    D.Invoke(D.Target(19),5);
    Exit;
  B15084:
    D.ReturnFrame();
    Exit;
  B15085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    D.ResultWord(v2);
    PC := 15091;
    D.Invoke(D.Target(2),11);
    Exit;
  B15091:
    v1 := D.ExternalWord(D.Target(2),36);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15121); goto B15121 end else begin D.Step(15097); goto B15097 end;
  B15097:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 15107;
    D.Enter(72,D.Frame^);
    Exit;
  B15107:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+72);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 15114;
    D.Invoke(D.Target(19),5);
    Exit;
  B15114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(81);
    PC := 15120;
    D.Invoke(D.Target(19),5);
    Exit;
  B15120:
    D.ReturnFrame();
    Exit;
  B15121:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(0))];
    v6 := D.Pool()+715;
    D.ForwardWords(v5,v6,2);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Check(Int64(v7)+73);
    v9 := LongInt(Int64(v8) + (1));
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.Words[D.Check(Int64(v8)+0)] := 2147483520;
    v11 := D.Words[D.Global(21)];
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(15192); goto B15192 end else begin D.Step(15150); goto B15150 end;
  B15150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 15158;
    D.Invoke(D.Target(2),31);
    Exit;
  B15158:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v4) + (0));
    D.ResultWord(v5);
    D.ResultWord(12);
    PC := 15168;
    D.Invoke(D.Target(19),5);
    Exit;
  B15168:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 15178;
    D.Enter(72,D.Frame^);
    Exit;
  B15178:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+72);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 15185;
    D.Invoke(D.Target(19),5);
    Exit;
  B15185:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(81);
    PC := 15191;
    D.Invoke(D.Target(19),5);
    Exit;
  B15191:
    D.ReturnFrame();
    Exit;
  B15192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 15196;
    D.Enter(61,D.Frame^);
    Exit;
  B15196:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15253); goto B15253 end else begin D.Step(15201); goto B15201 end;
  B15201:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+73);
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 15211;
    D.Enter(72,D.Frame^);
    Exit;
  B15211:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+72)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 15219;
    D.Invoke(D.Target(2),31);
    Exit;
  B15219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Int64(v4) + (0));
    D.ResultWord(v5);
    D.ResultWord(12);
    PC := 15229;
    D.Invoke(D.Target(19),5);
    Exit;
  B15229:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 15239;
    D.Enter(72,D.Frame^);
    Exit;
  B15239:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+72);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 15246;
    D.Invoke(D.Target(19),5);
    Exit;
  B15246:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(81);
    PC := 15252;
    D.Invoke(D.Target(19),5);
    Exit;
  B15252:
    D.ReturnFrame();
    Exit;
  B15253:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+75);
    v3 := D.Words[D.Global(22)];
    D.ForwardWords(v2,v3,6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B15261, B15269, B15270, B15283, B15293, B15294, B15303, B15309, B15320, B15328, B15337, B15347, B15354, B15364, B15374, B15376, B15385, B15397, B15420, B15427, B15436;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      15261: goto B15261;
      15269: goto B15269;
      15270: goto B15270;
      15283: goto B15283;
      15293: goto B15293;
      15294: goto B15294;
      15303: goto B15303;
      15309: goto B15309;
      15320: goto B15320;
      15328: goto B15328;
      15337: goto B15337;
      15347: goto B15347;
      15354: goto B15354;
      15364: goto B15364;
      15374: goto B15374;
      15376: goto B15376;
      15385: goto B15385;
      15397: goto B15397;
      15420: goto B15420;
      15427: goto B15427;
      15436: goto B15436;
    else D.Trap('invalid continuation') end;
  B15261:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(15270); goto B15270 end else begin D.Step(15269); goto B15269 end;
  B15269:
    D.ReturnFrame();
    Exit;
  B15270:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+74)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(15303); goto B15303 end else begin D.Step(15283); goto B15283 end;
  B15283:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Global(14)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(15294); goto B15294 end else begin D.Step(15293); goto B15293 end;
  B15293:
    D.ReturnFrame();
    Exit;
  B15294:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(15283); goto B15283 end else begin D.Step(15303); goto B15303 end;
  B15303:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+72)];
    D.ResultWord(v2);
    PC := 15309;
    D.Invoke(D.Target(2),32);
    Exit;
  B15309:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+74)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(15337); goto B15337 end else begin D.Step(15320); goto B15320 end;
  B15320:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    PC := 15328;
    D.Enter(63,D.Frame^);
    Exit;
  B15328:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(15320); goto B15320 end else begin D.Step(15337); goto B15337 end;
  B15337:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+73);
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 15347;
    D.Enter(72,D.Frame^);
    Exit;
  B15347:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+72);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 15354;
    D.Invoke(D.Target(19),5);
    Exit;
  B15354:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(16)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(15385); goto B15385 end else begin D.Step(15364); goto B15364 end;
  B15364:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(15376); goto B15376 end else begin D.Step(15374); goto B15374 end;
  B15374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(15376); goto B15376 end;
  B15376:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(15364); goto B15364 end else begin D.Step(15385); goto B15385 end;
  B15385:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(16)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(15420); goto B15420 end else begin D.Step(15397); goto B15397 end;
  B15397:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Global(16)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v4)+(v6))];
    D.Words[D.Check(Int64(v1)+(v2))] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(15397); goto B15397 end else begin D.Step(15420); goto B15420 end;
  B15420:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(81);
    PC := 15427;
    D.Invoke(D.Target(19),5);
    Exit;
  B15427:
    v1 := D.Global(15);
    v2 := D.Global(16);
    v3 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 15436;
    D.Enter(72,D.Frame^);
    Exit;
  B15436:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine139;
  label B15437, B15499, B15550, B15578, B15607;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      15437: goto B15437;
      15499: goto B15499;
      15550: goto B15550;
      15578: goto B15578;
      15607: goto B15607;
    else D.Trap('invalid continuation') end;
  B15437:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+25);
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v12)+0)] := 0;
    v13 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v13)+2)] := 4;
    v14 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v15);
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Check(Int64(v17)+29);
    D.ResultWord(v16);
    D.ResultWord(v18);
    D.ResultWord(32);
    D.SaveValues();
    v19 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v19)+0)] := -1431655766;
    D.Words[D.Check(Int64(v19)+1)] := 1431655765;
    D.RestoreValues(v19);
    D.ResultWord(1);
    PC := 15499;
    D.Invoke(D.Target(4),29);
    Exit;
  B15499:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+2)] := 6;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+1)] := 6;
    v5 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Reserve(4);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    D.Words[D.Check(Int64(v6)+2)] := 15;
    D.Words[D.Check(Int64(v6)+3)] := 340;
    v9 := D.ExternalWord(D.Target(14),17);
    v10 := D.Pool()+727;
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(73);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v11)+0)] := 176;
    D.RestoreValues(v11);
    D.ResultWord(0);
    PC := 15550;
    D.Invoke(D.Target(4),47);
    Exit;
  B15550:
    D.Release(5);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 120;
    D.Words[D.Check(Int64(v1)+3)] := 120;
    v4 := D.Words[D.Global(50)];
    v5 := D.Pool()+717;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 15578;
    D.Invoke(D.Target(4),49);
    Exit;
  B15578:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 50;
    D.Words[D.Check(Int64(v1)+3)] := 10;
    v4 := D.Words[D.Global(51)];
    v5 := D.Pool()+719;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(28);
    D.ResultWord(0);
    D.ResultWord(28);
    PC := 15607;
    D.Invoke(D.Target(4),49);
    Exit;
  B15607:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine140;
  label B15610, B15630, B15635, B15638, B15902, B15908, B15914, B15920, B15928;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81: LongInt;
  begin
    case PC of
      15610: goto B15610;
      15630: goto B15630;
      15635: goto B15635;
      15638: goto B15638;
      15902: goto B15902;
      15908: goto B15908;
      15914: goto B15914;
      15920: goto B15920;
      15928: goto B15928;
    else D.Trap('invalid continuation') end;
  B15610:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Check(D.Frame^+4);
    v3 := D.Check(D.Frame^+5);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(16);
    D.ResultWord(12);
    PC := 15630;
    D.Enter(72,D.Frame^);
    Exit;
  B15630:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15638); goto B15638 end else begin D.Step(15635); goto B15635 end;
  B15635:
    D.Trap('TRAP 72');
    Exit;
  B15638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(0)*3);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (1<0) or (1>v7) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(1)*3);
    D.Words[D.Check(D.Frame^+6)] := v8;
    D.Words[D.Check(Int64(v8)+0)] := 2;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+1)] := 0;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+2)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    if (2<0) or (2>v12) then D.Trap('range');
    v13 := D.Check(Int64(v11)+Int64(2)*3);
    D.Words[D.Check(D.Frame^+6)] := v13;
    D.Words[D.Check(Int64(v13)+0)] := 0;
    v14 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v14)+1)] := 1;
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v15)+2)] := 0;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    if (3<0) or (3>v17) then D.Trap('range');
    v18 := D.Check(Int64(v16)+Int64(3)*3);
    D.Words[D.Check(D.Frame^+6)] := v18;
    D.Words[D.Check(Int64(v18)+0)] := 2;
    v19 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v19)+1)] := 2;
    v20 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v20)+2)] := 0;
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(D.Frame^+5)];
    if (4<0) or (4>v22) then D.Trap('range');
    v23 := D.Check(Int64(v21)+Int64(4)*3);
    D.Words[D.Check(D.Frame^+6)] := v23;
    D.Words[D.Check(Int64(v23)+0)] := 0;
    v24 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v24)+1)] := 0;
    v25 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v25)+2)] := 1;
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := D.Words[D.Check(D.Frame^+5)];
    if (5<0) or (5>v27) then D.Trap('range');
    v28 := D.Check(Int64(v26)+Int64(5)*3);
    D.Words[D.Check(D.Frame^+6)] := v28;
    D.Words[D.Check(Int64(v28)+0)] := 1;
    v29 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v29)+1)] := 0;
    v30 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v30)+2)] := 1;
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := D.Words[D.Check(D.Frame^+5)];
    if (6<0) or (6>v32) then D.Trap('range');
    v33 := D.Check(Int64(v31)+Int64(6)*3);
    D.Words[D.Check(D.Frame^+6)] := v33;
    D.Words[D.Check(Int64(v33)+0)] := 0;
    v34 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v34)+1)] := 1;
    v35 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v35)+2)] := 1;
    v36 := D.Words[D.Check(D.Frame^+4)];
    v37 := D.Words[D.Check(D.Frame^+5)];
    if (7<0) or (7>v37) then D.Trap('range');
    v38 := D.Check(Int64(v36)+Int64(7)*3);
    D.Words[D.Check(D.Frame^+6)] := v38;
    D.Words[D.Check(Int64(v38)+0)] := 2;
    v39 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v39)+1)] := 2;
    v40 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v40)+2)] := 2;
    v41 := D.Words[D.Check(D.Frame^+4)];
    v42 := D.Words[D.Check(D.Frame^+5)];
    if (8<0) or (8>v42) then D.Trap('range');
    v43 := D.Check(Int64(v41)+Int64(8)*3);
    D.Words[D.Check(D.Frame^+6)] := v43;
    D.Words[D.Check(Int64(v43)+0)] := 1;
    v44 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v44)+1)] := 1;
    v45 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v45)+2)] := 1;
    v46 := D.Words[D.Check(D.Frame^+4)];
    v47 := D.Words[D.Check(D.Frame^+5)];
    if (9<0) or (9>v47) then D.Trap('range');
    v48 := D.Check(Int64(v46)+Int64(9)*3);
    D.Words[D.Check(D.Frame^+6)] := v48;
    D.Words[D.Check(Int64(v48)+0)] := 3;
    v49 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v49)+1)] := 0;
    v50 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v50)+2)] := 0;
    v51 := D.Words[D.Check(D.Frame^+4)];
    v52 := D.Words[D.Check(D.Frame^+5)];
    if (10<0) or (10>v52) then D.Trap('range');
    v53 := D.Check(Int64(v51)+Int64(10)*3);
    D.Words[D.Check(D.Frame^+6)] := v53;
    D.Words[D.Check(Int64(v53)+0)] := 0;
    v54 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v54)+1)] := 3;
    v55 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v55)+2)] := 0;
    v56 := D.Words[D.Check(D.Frame^+4)];
    v57 := D.Words[D.Check(D.Frame^+5)];
    if (11<0) or (11>v57) then D.Trap('range');
    v58 := D.Check(Int64(v56)+Int64(11)*3);
    D.Words[D.Check(D.Frame^+6)] := v58;
    D.Words[D.Check(Int64(v58)+0)] := 3;
    v59 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v59)+1)] := 3;
    v60 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v60)+2)] := 0;
    v61 := D.Words[D.Check(D.Frame^+4)];
    v62 := D.Words[D.Check(D.Frame^+5)];
    if (12<0) or (12>v62) then D.Trap('range');
    v63 := D.Check(Int64(v61)+Int64(12)*3);
    D.Words[D.Check(D.Frame^+6)] := v63;
    D.Words[D.Check(Int64(v63)+0)] := 0;
    v64 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v64)+1)] := 1;
    v65 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v65)+2)] := 3;
    v66 := D.Words[D.Check(D.Frame^+4)];
    v67 := D.Words[D.Check(D.Frame^+5)];
    if (13<0) or (13>v67) then D.Trap('range');
    v68 := D.Check(Int64(v66)+Int64(13)*3);
    D.Words[D.Check(D.Frame^+6)] := v68;
    D.Words[D.Check(Int64(v68)+0)] := 3;
    v69 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v69)+1)] := 0;
    v70 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v70)+2)] := 3;
    v71 := D.Words[D.Check(D.Frame^+4)];
    v72 := D.Words[D.Check(D.Frame^+5)];
    if (14<0) or (14>v72) then D.Trap('range');
    v73 := D.Check(Int64(v71)+Int64(14)*3);
    D.Words[D.Check(D.Frame^+6)] := v73;
    D.Words[D.Check(Int64(v73)+0)] := 0;
    v74 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v74)+1)] := 3;
    v75 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v75)+2)] := 3;
    v76 := D.Words[D.Check(D.Frame^+4)];
    v77 := D.Words[D.Check(D.Frame^+5)];
    if (15<0) or (15>v77) then D.Trap('range');
    v78 := D.Check(Int64(v76)+Int64(15)*3);
    D.Words[D.Check(D.Frame^+6)] := v78;
    D.Words[D.Check(Int64(v78)+0)] := 3;
    v79 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v79)+1)] := 3;
    v80 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v80)+2)] := 3;
    v81 := D.Check(D.Frame^+4);
    D.ResultWord(v81);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 15902;
    D.Invoke(D.Target(18),4);
    Exit;
  B15902:
    v1 := D.ExternalWord(D.Target(18),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15914); goto B15914 end else begin D.Step(15908); goto B15908 end;
  B15908:
    v1 := D.ExternalWord(D.Target(18),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B15914:
    D.ResultWord(8);
    D.ResultWord(7);
    D.ResultWord(15);
    PC := 15920;
    D.Invoke(D.Target(14),9);
    Exit;
  B15920:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 15928;
    D.Enter(72,D.Frame^);
    Exit;
  B15928:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine141;
  label B15929, B15947, B15952, B15955, B15964, B15970, B15973, B15981, B15991, B15997, B16000, B16006, B16009, B16015, B16022, B16068, B16073, B16076, B16119, B16125, B16128, B16134, B16144, B16150, B16153, B16165, B16180, B16194, B16211, B16226, B16236, B16250;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      15929: goto B15929;
      15947: goto B15947;
      15952: goto B15952;
      15955: goto B15955;
      15964: goto B15964;
      15970: goto B15970;
      15973: goto B15973;
      15981: goto B15981;
      15991: goto B15991;
      15997: goto B15997;
      16000: goto B16000;
      16006: goto B16006;
      16009: goto B16009;
      16015: goto B16015;
      16022: goto B16022;
      16068: goto B16068;
      16073: goto B16073;
      16076: goto B16076;
      16119: goto B16119;
      16125: goto B16125;
      16128: goto B16128;
      16134: goto B16134;
      16144: goto B16144;
      16150: goto B16150;
      16153: goto B16153;
      16165: goto B16165;
      16180: goto B16180;
      16194: goto B16194;
      16211: goto B16211;
      16226: goto B16226;
      16236: goto B16236;
      16250: goto B16250;
    else D.Trap('invalid continuation') end;
  B15929:
    D.Reserve(3);
    v1 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Global(18)] := v1;
    v2 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Global(17)] := v2;
    v3 := D.Global(26);
    D.ResultWord(v3);
    D.ResultWord(30);
    PC := 15947;
    D.Enter(71,D.Frame^);
    Exit;
  B15947:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15955); goto B15955 end else begin D.Step(15952); goto B15952 end;
  B15952:
    D.Trap('TRAP 72');
    Exit;
  B15955:
    v1 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    PC := 15964;
    D.Invoke(D.Target(4),1);
    Exit;
  B15964:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(15973); goto B15973 end else begin D.Step(15970); goto B15970 end;
  B15970:
    D.Trap('TRAP 72');
    Exit;
  B15973:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(0);
    PC := 15981;
    D.Invoke(D.Target(4),7);
    Exit;
  B15981:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(96);
    D.ResultWord(72);
    PC := 15991;
    D.Invoke(D.Target(4),6);
    Exit;
  B15991:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(16000); goto B16000 end else begin D.Step(15997); goto B15997 end;
  B15997:
    D.Trap('TRAP 72');
    Exit;
  B16000:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(16009); goto B16009 end else begin D.Step(16006); goto B16006 end;
  B16006:
    D.Trap('TRAP 72');
    Exit;
  B16009:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    PC := 16015;
    D.Invoke(D.Target(4),4);
    Exit;
  B16015:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 16022;
    D.Invoke(D.Target(4),27);
    Exit;
  B16022:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := LongInt(Int64(v4) + (15));
    D.ForwardWords(v2,v5,10);
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+1)] := 1;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+2)] := 2;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+3)] := 0;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+4)] := 0;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+5)] := 1065353216;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+16)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v13)+17)] := 2147483520;
    v14 := D.Global(25);
    D.ResultWord(v14);
    D.ResultWord(30);
    PC := 16068;
    D.Enter(71,D.Frame^);
    Exit;
  B16068:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(16076); goto B16076 end else begin D.Step(16073); goto B16073 end;
  B16073:
    D.Trap('TRAP 72');
    Exit;
  B16076:
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 1;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+2)] := 2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+4)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+5)] := 1065353216;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+16)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+17)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+19)] := 0;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Check(Int64(v10)+18);
    D.ResultWord(v11);
    PC := 16119;
    D.Invoke(D.Target(16),1);
    Exit;
  B16119:
    v1 := D.ExternalWord(D.Target(16),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(16128); goto B16128 end else begin D.Step(16125); goto B16125 end;
  B16125:
    D.Trap('TRAP 72');
    Exit;
  B16128:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    PC := 16134;
    D.Invoke(D.Target(4),4);
    Exit;
  B16134:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(104);
    D.ResultWord(104);
    PC := 16144;
    D.Invoke(D.Target(4),6);
    Exit;
  B16144:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(16153); goto B16153 end else begin D.Step(16150); goto B16150 end;
  B16150:
    D.Trap('TRAP 72');
    Exit;
  B16153:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(2);
    D.ResultWord(100);
    D.ResultWord(100);
    PC := 16165;
    D.Invoke(D.Target(4),8);
    Exit;
  B16165:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    v5 := LongInt(Int64(v4) + (15));
    D.ForwardWords(v2,v5,10);
    v6 := D.Global(24);
    D.ResultWord(v6);
    PC := 16180;
    D.Invoke(D.Target(4),1);
    Exit;
  B16180:
    v1 := D.ExternalWord(D.Target(14),17);
    v2 := D.Pool()+746;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 16194;
    D.Invoke(D.Target(4),52);
    Exit;
  B16194:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (6));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.ExternalWord(D.Target(14),17);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (6));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Global(24)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 16211;
    D.Invoke(D.Target(4),6);
    Exit;
  B16211:
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(480) - (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(360) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 16226;
    D.Invoke(D.Target(4),5);
    Exit;
  B16226:
    v1 := D.Words[D.Global(24)];
    v2 := D.Check(Int64(v1)+29);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 16236;
    D.Invoke(D.Target(14),1);
    Exit;
  B16236:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(24)];
    v3 := LongInt(Int64(v2) + (15));
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Global(24)];
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 16250;
    D.Invoke(D.Target(4),27);
    Exit;
  B16250:
    v1 := D.Words[D.Global(30)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+4)] := 2;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+5)] := 2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (4));
    D.Words[D.Check(Int64(v3)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) - (4));
    D.Words[D.Check(Int64(v6)+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.ExternalWord(D.Target(14),8);
    D.Words[D.Check(Int64(v9)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.ExternalWord(D.Target(14),10);
    D.Words[D.Check(Int64(v11)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v13)+0)] := 0;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.ExternalWord(D.Target(14),10);
    D.Words[D.Check(Int64(v14)+1)] := v15;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine142;
  label B16288, B16308, B16311, B16315, B16320, B16323, B16341;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      16288: goto B16288;
      16308: goto B16308;
      16311: goto B16311;
      16315: goto B16315;
      16320: goto B16320;
      16323: goto B16323;
      16341: goto B16341;
    else D.Trap('invalid continuation') end;
  B16288:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Global(15);
    v2 := D.Global(16);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Words[D.Global(21)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(16311); goto B16311 end else begin D.Step(16308); goto B16308 end;
  B16308:
    D.Trap('TRAP 72');
    Exit;
  B16311:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 16315;
    D.Enter(59,D.Frame^);
    Exit;
  B16315:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(16323); goto B16323 end else begin D.Step(16320); goto B16320 end;
  B16320:
    D.Trap('TRAP 72');
    Exit;
  B16323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+73);
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(0))];
    D.Words[D.Global(14)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+16)];
    v7 := D.Pool()+751;
    D.ForwardWords(v6,v7,3);
    v8 := D.Words[D.Global(14)];
    D.ResultWord(v8);
    PC := 16341;
    D.Enter(52,D.Frame^);
    Exit;
  B16341:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine143;
  label B16342;
  begin
    case PC of
      16342: goto B16342;
    else D.Trap('invalid continuation') end;
  B16342:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine144;
  label B16344, B16440, B16446, B16449, B16458, B16464, B16467, B16472, B16478, B16481, B16486, B16492, B16495, B16504, B16513, B16519, B16528, B16534, B16537, B16539, B16555, B16558, B16571, B16581, B16585, B16597, B16607, B16611, B16625, B16634, B16637, B16640;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      16344: goto B16344;
      16440: goto B16440;
      16446: goto B16446;
      16449: goto B16449;
      16458: goto B16458;
      16464: goto B16464;
      16467: goto B16467;
      16472: goto B16472;
      16478: goto B16478;
      16481: goto B16481;
      16486: goto B16486;
      16492: goto B16492;
      16495: goto B16495;
      16504: goto B16504;
      16513: goto B16513;
      16519: goto B16519;
      16528: goto B16528;
      16534: goto B16534;
      16537: goto B16537;
      16539: goto B16539;
      16555: goto B16555;
      16558: goto B16558;
      16571: goto B16571;
      16581: goto B16581;
      16585: goto B16585;
      16597: goto B16597;
      16607: goto B16607;
      16611: goto B16611;
      16625: goto B16625;
      16634: goto B16634;
      16637: goto B16637;
      16640: goto B16640;
    else D.Trap('invalid continuation') end;
  B16344:
    D.Reserve(4);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(20)] := 0;
    D.Words[D.Global(21)] := 1;
    D.Words[D.Global(19)] := 1182400512;
    v2 := D.Token(0,143);
    D.Words[D.Global(23)] := v2;
    v3 := D.Words[D.Global(22)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(19)];
    v7 := RealBits(-RealValue(v6));
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v8)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(19)];
    v12 := RealBits(-RealValue(v11));
    D.Words[D.Check(Int64(v10)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v13)+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Global(19)];
    v17 := RealBits(-RealValue(v16));
    D.Words[D.Check(Int64(v15)+5)] := v17;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(44)] := 1084227584;
    D.Words[D.Global(43)] := 1090519040;
    D.Words[D.Global(45)] := 0;
    D.Words[D.Global(46)] := 0;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(4)] := 8;
    D.Words[D.Global(3)] := 8;
    v18 := D.Global(50);
    v19 := D.Pool()+754;
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(11);
    PC := 16440;
    D.Invoke(D.Target(12),3);
    Exit;
  B16440:
    v1 := D.ExternalWord(D.Target(12),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(16449); goto B16449 end else begin D.Step(16446); goto B16446 end;
  B16446:
    D.Trap('TRAP 72');
    Exit;
  B16449:
    v1 := D.Global(51);
    v2 := D.Pool()+757;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 16458;
    D.Invoke(D.Target(12),3);
    Exit;
  B16458:
    v1 := D.ExternalWord(D.Target(12),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(16467); goto B16467 end else begin D.Step(16464); goto B16464 end;
  B16464:
    D.Trap('TRAP 72');
    Exit;
  B16467:
    v1 := D.Words[D.Global(50)];
    D.ResultWord(v1);
    PC := 16472;
    D.Invoke(D.Target(12),6);
    Exit;
  B16472:
    v1 := D.ExternalWord(D.Target(12),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(16481); goto B16481 end else begin D.Step(16478); goto B16478 end;
  B16478:
    D.Trap('TRAP 72');
    Exit;
  B16481:
    v1 := D.Words[D.Global(51)];
    D.ResultWord(v1);
    PC := 16486;
    D.Invoke(D.Target(12),6);
    Exit;
  B16486:
    v1 := D.ExternalWord(D.Target(12),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(16495); goto B16495 end else begin D.Step(16492); goto B16492 end;
  B16492:
    D.Trap('TRAP 72');
    Exit;
  B16495:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Token(0,139);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 16504;
    D.Invoke(D.Target(4),23);
    Exit;
  B16504:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Token(0,139);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 16513;
    D.Invoke(D.Target(4),24);
    Exit;
  B16513:
    v1 := D.ExternalWord(D.Target(4),9);
    D.ResultWord(v1);
    PC := 16519;
    D.Invoke(D.Target(4),16);
    Exit;
  B16519:
    v1 := D.Global(27);
    v2 := D.Pool()+760;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 16528;
    D.Invoke(D.Target(3),8);
    Exit;
  B16528:
    v1 := D.ExternalWord(D.Target(3),4);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(16537); goto B16537 end else begin D.Step(16534); goto B16534 end;
  B16534:
    D.Trap('TRAP 72');
    Exit;
  B16537:
    PC := 16539;
    D.Enter(142,D.Frame^);
    Exit;
  B16539:
    v1 := D.Global(48);
    v2 := D.Global(49);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Words[D.Global(21)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(16558); goto B16558 end else begin D.Step(16555); goto B16555 end;
  B16555:
    D.Trap('TRAP 72');
    Exit;
  B16558:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Global(27);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(44)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := RealBits(RealValue(v3) * RealValue(v5));
    D.ResultWord(v6);
    PC := 16571;
    D.Invoke(D.Target(13),14);
    Exit;
  B16571:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(43)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := RealBits(RealValue(v2) * RealValue(v4));
    D.ResultWord(v5);
    PC := 16581;
    D.Invoke(D.Target(13),14);
    Exit;
  B16581:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 16585;
    D.Invoke(D.Target(3),5);
    Exit;
  B16585:
    v1 := D.ExternalAddress(D.Target(3),2);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(44)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := RealBits(RealValue(v2) * RealValue(v4));
    D.ResultWord(v5);
    PC := 16597;
    D.Invoke(D.Target(13),14);
    Exit;
  B16597:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(43)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := RealBits(RealValue(v2) * RealValue(v4));
    D.ResultWord(v5);
    PC := 16607;
    D.Invoke(D.Target(13),14);
    Exit;
  B16607:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 16611;
    D.Invoke(D.Target(3),5);
    Exit;
  B16611:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Global(34)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.Words[D.Global(35)] := v5;
    PC := 16625;
    D.Enter(33,D.Frame^);
    Exit;
  B16625:
    D.Words[D.Global(31)] := 0;
    D.Words[D.Global(36)] := 0;
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 16634;
    D.Enter(53,D.Frame^);
    Exit;
  B16634:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 16637;
    D.Enter(56,D.Frame^);
    Exit;
  B16637:
    PC := 16640;
    D.Invoke(D.Target(14),91);
    Exit;
  B16640:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B16641, B16685, B16687, B16689;
  var v1, v2: LongInt;
  begin
    case PC of
      16641: goto B16641;
      16685: goto B16685;
      16687: goto B16687;
      16689: goto B16689;
    else D.Trap('invalid continuation') end;
  B16641:
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(16)] := v1;
    D.Words[D.Global(24)] := 2147483520;
    D.Words[D.Global(25)] := 2147483520;
    D.Words[D.Global(26)] := 2147483520;
    D.Words[D.Global(27)] := 2147483520;
    D.Words[D.Global(39)] := 2147483520;
    D.Words[D.Global(48)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(49)] := v2;
    D.Words[D.Global(50)] := 2147483520;
    D.Words[D.Global(51)] := 2147483520;
    D.Words[D.Global(20)] := 0;
    D.Words[D.Global(21)] := 1;
    PC := 16685;
    D.Enter(140,D.Frame^);
    Exit;
  B16685:
    PC := 16687;
    D.Enter(141,D.Frame^);
    Exit;
  B16687:
    PC := 16689;
    D.Enter(144,D.Frame^);
    Exit;
  B16689:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    580..580: Routine67;
    588..588: Routine68;
    597..597: Routine69;
    605..605: Routine70;
    613..633: Routine71;
    634..653: Routine72;
    654..704: Routine73;
    707..794: Routine12;
    797..797: Routine13;
    841..891: Routine74;
    892..915: Routine75;
    916..1019: Routine76;
    1021..1068: Routine77;
    1071..1191: Routine14;
    1192..1340: Routine15;
    1341..1357: Routine16;
    1358..1371: Routine18;
    1372..1393: Routine19;
    1394..1394: Routine20;
    1403..1437: Routine17;
    1438..1485: Routine21;
    1486..1486: Routine22;
    1491..1702: Routine23;
    1703..1751: Routine1;
    1754..1818: Routine2;
    1821..1885: Routine3;
    1888..1952: Routine4;
    1955..2036: Routine5;
    2037..2103: Routine6;
    2106..2178: Routine7;
    2181..2208: Routine8;
    2209..2416: Routine9;
    2417..2461: Routine10;
    2464..2503: Routine11;
    2504..2544: Routine78;
    2545..2586: Routine79;
    2589..2615: Routine34;
    2616..2683: Routine80;
    2684..2714: Routine81;
    2715..2737: Routine82;
    2743..2796: Routine43;
    2797..2797: Routine83;
    2813..2864: Routine35;
    2865..2968: Routine84;
    2969..3020: Routine85;
    3021..3074: Routine44;
    3075..3126: Routine36;
    3127..3211: Routine86;
    3212..3265: Routine46;
    3266..3317: Routine38;
    3318..3390: Routine87;
    3391..3444: Routine45;
    3445..3496: Routine37;
    3497..3497: Routine88;
    3506..3559: Routine47;
    3560..3611: Routine39;
    3612..3626: Routine89;
    3627..3679: Routine48;
    3680..3731: Routine40;
    3732..3732: Routine49;
    3737..3737: Routine41;
    3742..4041: Routine90;
    4042..4225: Routine91;
    4226..4409: Routine50;
    4410..4600: Routine42;
    4601..4842: Routine51;
    4843..4915: Routine33;
    4918..5090: Routine53;
    5097..5269: Routine54;
    5276..5310: Routine57;
    5311..5311: Routine58;
    5312..5367: Routine92;
    5368..5423: Routine93;
    5424..5479: Routine94;
    5480..5535: Routine95;
    5536..5589: Routine96;
    5590..5635: Routine97;
    5636..5886: Routine56;
    5887..5918: Routine55;
    5919..6020: Routine26;
    6021..6058: Routine24;
    6060..6160: Routine25;
    6162..6279: Routine32;
    6286..6398: Routine99;
    6400..6490: Routine98;
    6491..6826: Routine100;
    6827..7051: Routine101;
    7058..7058: Routine102;
    7059..7113: Routine103;
    7117..7135: Routine104;
    7136..7161: Routine105;
    7162..7187: Routine106;
    7188..7213: Routine107;
    7214..7239: Routine108;
    7240..7265: Routine109;
    7266..7911: Routine28;
    7928..8010: Routine28_1;
    8013..8105: Routine110;
    8106..8767: Routine27;
    8774..8873: Routine27_1;
    8876..9054: Routine29;
    9056..9475: Routine111;
    9478..9563: Routine112;
    9567..9633: Routine113;
    9637..9806: Routine115;
    9807..10142: Routine114;
    10143..10328: Routine31;
    10332..10358: Routine116;
    10361..10486: Routine117;
    10487..10604: Routine118;
    10605..10841: Routine119;
    10845..11101: Routine120;
    11102..11350: Routine121;
    11351..11561: Routine122;
    11562..11603: Routine124;
    11607..11923: Routine123;
    11924..12312: Routine125;
    12315..12396: Routine126;
    12397..12542: Routine127;
    12543..12593: Routine128;
    12597..12858: Routine30;
    12860..12938: Routine52;
    12941..13300: Routine129;
    13303..13505: Routine130;
    13506..13665: Routine131;
    13666..13688: Routine132;
    13689..13689: Routine133;
    13739..13773: Routine134;
    13774..13795: Routine135;
    13796..13832: Routine136;
    13833..13943: Routine137;
    13944..14111: Routine138;
    14112..14344: Routine65;
    14345..14401: Routine66;
    14413..14443: Routine63;
    14444..14944: Routine61;
    14945..14960: Routine62;
    14971..14984: Routine64;
    14985..15253: Routine59;
    15261..15436: Routine60;
    15437..15607: Routine139;
    15610..15928: Routine140;
    15929..16250: Routine141;
    16288..16341: Routine142;
    16342..16342: Routine143;
    16344..16640: Routine144;
    16641..16689: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

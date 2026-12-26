unit ExAot165_human;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/human.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init165(var Image: TCodeModule);
procedure Run165(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init165(var Image: TCodeModule);
  const DataBytes: array[0..3763] of Byte = (
    104,117,109,97,110,0,0,0,80,65,83,83,46,87,68,0,92,110,32,32,34,104,117,109,97,110,34,32,117,115,101,114,
    32,109,97,110,97,103,101,114,32,117,116,105,108,105,116,121,32,112,114,111,103,114,97,109,32,32,32,32,40,99,41,32,
    75,82,79,78,79,83,92,110,117,115,97,103,101,58,92,110,32,32,32,32,32,104,117,109,97,110,32,91,45,105,93,32,
    91,45,101,93,92,110,92,110,32,45,104,58,32,104,101,108,112,92,110,0,32,45,105,58,32,108,111,97,100,32,32,32,
    112,97,115,115,119,111,114,100,32,102,105,108,101,92,110,32,43,99,58,32,99,114,101,97,116,101,32,112,97,115,115,119,
    111,114,100,32,102,105,108,101,92,110,92,110,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,74,111,104,110,44,32,77,97,121,32,48,53,32,57,48,92,110,
    0,0,0,0,101,114,114,111,114,32,105,110,32,34,37,115,34,32,108,105,110,101,61,37,100,32,99,111,108,117,109,110,
    61,37,100,92,110,42,42,42,32,37,115,32,42,42,42,92,110,0,0,0,110,117,109,98,101,114,32,101,120,112,101,99,
    116,101,100,0,110,117,109,98,101,114,32,111,117,116,32,111,102,32,114,97,110,103,101,0,116,111,111,32,108,111,110,103,
    32,110,97,109,101,0,0,0,34,112,97,115,115,119,111,114,100,34,32,101,120,112,101,99,116,101,100,0,34,112,97,115,
    115,119,111,114,100,34,32,101,120,112,101,99,116,101,100,0,116,111,111,32,108,111,110,103,32,34,112,97,115,115,119,111,
    114,100,34,0,115,104,101,108,108,32,110,97,109,101,32,101,120,112,101,99,116,101,100,32,111,114,32,105,108,108,101,103,
    97,108,0,0,0,0,0,0,39,85,39,32,111,114,32,39,71,39,32,101,120,112,101,99,116,101,100,0,105,108,108,101,
    103,97,108,32,115,121,110,116,97,120,0,0,13,4,0,0,20,4,0,0,20,4,0,0,20,4,0,0,20,4,0,0,
    20,4,0,0,20,4,0,0,20,4,0,0,20,4,0,0,20,4,0,0,20,4,0,0,20,4,0,0,20,4,0,0,
    20,4,0,0,16,4,0,0,37,115,40,37,115,41,58,32,37,37,115,92,110,0,0,0,103,101,116,95,112,97,116,104,
    115,0,0,0,114,0,0,0,108,111,111,107,117,112,0,0,108,111,111,107,117,112,0,0,108,111,111,107,117,112,0,0,
    34,37,115,34,32,100,111,32,110,111,116,32,98,101,108,111,110,103,32,116,111,32,83,85,33,92,110,0,114,101,97,100,
    0,0,0,0,99,108,111,115,101,0,0,0,99,108,111,115,101,95,112,97,116,104,115,0,0,0,0,0,0,0,0,0,
    103,101,116,95,112,97,116,104,115,0,0,0,119,0,0,0,108,111,111,107,117,112,0,0,0,0,0,0,71,32,32,32,
    32,37,48,51,100,32,37,115,37,99,0,0,112,117,116,0,0,0,0,0,34,37,115,34,0,0,0,0,85,32,32,32,
    32,37,48,51,100,32,37,45,56,115,32,37,51,100,32,37,45,57,115,32,37,115,37,99,0,0,0,0,112,117,116,0,
    99,117,116,0,99,108,111,115,101,0,0,0,99,108,111,115,101,95,112,97,116,104,115,0,101,120,101,99,117,116,101,32,
    34,104,117,109,97,110,32,45,105,34,32,116,111,32,117,112,100,97,116,101,32,99,104,97,110,103,101,115,32,105,110,116,
    111,32,119,111,114,107,105,110,103,32,115,121,115,116,101,109,92,110,0,0,37,99,0,0,32,81,85,73,67,75,32,104,
    117,109,97,110,32,72,69,76,80,32,0,0,32,67,82,44,76,70,44,78,76,44,83,80,65,67,69,32,45,32,116,111,
    32,115,101,108,101,99,116,32,105,116,101,109,32,0,0,0,32,69,83,67,65,80,69,32,32,32,32,32,32,32,32,32,
    45,32,101,120,105,116,32,32,32,32,32,32,32,32,32,32,32,0,0,0,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,0,0,0,32,84,111,32,100,101,108,101,
    116,101,32,105,116,101,109,32,45,32,101,109,112,116,121,32,110,97,109,101,32,32,32,32,32,0,0,0,32,84,111,32,
    99,114,101,97,116,101,32,105,116,101,109,32,45,32,101,110,116,101,114,32,110,101,119,32,110,97,109,101,32,0,0,0,
    33,10,0,0,165,9,0,0,165,9,0,0,33,10,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,
    165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,
    165,9,0,0,218,9,0,0,165,9,0,0,165,9,0,0,33,10,0,0,165,9,0,0,33,10,0,0,165,9,0,0,
    165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,
    165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,
    165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,
    165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,
    165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,
    165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,
    165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,
    165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,
    165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,
    165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,
    165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,
    165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,224,9,0,0,224,9,0,0,
    165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,
    165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,165,9,0,0,214,9,0,0,0,0,0,0,
    134,10,0,0,187,10,0,0,1,11,0,0,187,10,0,0,187,10,0,0,1,11,0,0,187,10,0,0,187,10,0,0,
    187,10,0,0,187,10,0,0,187,10,0,0,187,10,0,0,187,10,0,0,187,10,0,0,187,10,0,0,187,10,0,0,
    187,10,0,0,187,10,0,0,187,10,0,0,133,10,0,0,187,10,0,0,187,10,0,0,1,11,0,0,83,72,69,76,
    76,58,32,0,110,97,109,101,32,32,32,32,32,32,32,37,55,115,0,0,112,97,115,115,119,111,114,100,32,32,32,37,
    55,115,0,0,110,97,109,101,32,32,32,32,32,32,32,37,55,115,0,0,112,97,115,115,119,111,114,100,32,32,32,37,
    55,115,0,0,115,104,101,108,108,32,32,32,32,32,32,32,32,32,32,32,32,32,0,0,85,80,68,65,84,69,32,38,
    32,69,88,73,84,32,32,32,32,32,0,0,0,0,0,0,0,0,0,0,69,109,112,116,121,32,110,97,109,101,32,100,
    101,108,101,116,101,115,32,117,115,101,114,46,32,84,111,32,100,101,108,101,116,101,32,121,111,117,114,115,101,108,102,32,
    99,97,108,108,32,115,117,112,101,114,117,115,101,114,46,0,0,0,0,0,146,13,0,0,146,13,0,0,201,13,0,0,
    216,13,0,0,37,45,56,115,0,0,0,0,110,97,109,101,32,32,32,32,32,32,32,37,55,115,0,0,112,114,105,118,
    105,108,101,103,101,115,32,32,32,32,32,0,32,79,78,0,79,70,70,0,32,32,85,80,68,65,84,69,32,38,32,69,
    88,73,84,32,32,32,0,0,0,0,0,0,70,105,114,115,116,32,103,114,111,117,112,32,77,85,83,84,32,98,101,32,
    110,111,116,32,101,109,112,116,121,46,32,84,114,121,32,101,110,111,116,104,101,114,32,111,110,101,46,0,175,15,0,0,
    236,15,0,0,243,15,0,0,0,0,0,0,110,97,109,101,32,32,32,32,32,32,32,37,55,115,0,0,112,97,115,115,
    119,111,114,100,32,32,32,37,55,115,0,0,103,114,111,117,112,32,32,32,32,32,32,37,55,115,0,0,112,114,105,118,
    105,108,101,103,101,115,32,32,32,32,32,0,32,79,78,0,79,70,70,0,115,104,101,108,108,32,32,32,32,32,32,32,
    32,32,32,32,32,32,0,0,32,32,85,80,68,65,84,69,32,38,32,69,88,73,84,32,32,32,0,0,0,0,0,0,
    70,105,114,115,116,32,117,115,101,114,32,77,85,83,84,32,98,101,32,110,111,116,32,101,109,112,116,121,46,32,84,114,
    121,32,101,110,111,116,104,101,114,32,111,110,101,46,0,0,0,0,0,0,37,115,0,0,0,0,0,0,80,108,101,97,
    115,101,44,32,101,110,116,101,114,32,102,117,108,108,32,103,114,111,117,112,32,110,97,109,101,46,0,0,71,114,111,117,
    112,32,34,37,115,34,32,105,115,32,97,98,115,101,110,100,46,32,67,114,101,97,116,101,63,0,0,0,84,104,101,114,
    101,32,97,114,101,32,110,111,32,102,114,101,101,32,103,114,111,117,112,32,104,101,114,101,46,32,67,108,101,97,110,32,
    111,110,101,32,116,111,32,99,114,101,97,116,101,32,101,110,97,116,104,101,114,46,0,0,0,0,0,0,77,97,107,101,
    32,112,97,115,115,119,111,114,100,32,66,69,70,79,82,69,32,115,101,116,116,105,110,103,32,112,114,105,118,105,108,101,
    103,101,115,32,33,33,33,0,0,0,0,0,168,17,0,0,168,17,0,0,43,18,0,0,210,18,0,0,240,18,0,0,
    255,18,0,0,151,19,0,0,89,19,0,0,89,19,0,0,151,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,
    89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,
    89,19,0,0,89,19,0,0,144,19,0,0,89,19,0,0,89,19,0,0,151,19,0,0,89,19,0,0,151,19,0,0,
    89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,
    89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,
    89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,
    89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,
    89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,
    89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,
    89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,
    89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,
    89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,
    89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,
    89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,
    89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,212,19,0,0,
    229,19,0,0,246,19,0,0,7,20,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,
    89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,89,19,0,0,120,19,0,0,
    32,117,115,101,114,115,32,32,32,116,97,98,108,101,32,0,32,103,114,111,117,112,115,32,32,116,97,98,108,101,32,0,
    32,85,80,68,65,84,69,32,38,32,69,88,73,84,32,0,155,22,0,0,41,22,0,0,41,22,0,0,155,22,0,0,
    41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,
    41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,196,22,0,0,41,22,0,0,41,22,0,0,
    155,22,0,0,41,22,0,0,155,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,
    41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,
    41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,
    41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,
    41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,
    41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,
    41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,
    41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,
    41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,
    41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,
    41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,
    41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,
    41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,99,22,0,0,127,22,0,0,41,22,0,0,41,22,0,0,
    41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,41,22,0,0,
    41,22,0,0,41,22,0,0,86,22,0,0,92,110,117,115,101,114,110,97,109,101,58,32,0,0,0,0,92,110,112,97,
    115,115,119,111,114,100,58,32,0,0,0,0,119,0,0,0,99,114,101,97,116,101,0,0,99,108,111,115,101,0,0,0,
    114,111,111,116,0,0,0,0,115,117,0,0,0,0,0,0,0,0,0,0,7,24,0,0,168,0,0,0,176,0,0,0,
    202,0,0,0,231,0,0,0,233,3,0,0,13,1,0,0,46,1,0,0,78,1,0,0,186,1,0,0,63,2,0,0,
    197,3,0,0,71,4,0,0,110,4,0,0,91,5,0,0,230,5,0,0,144,7,0,0,201,22,0,0,175,7,0,0,
    242,7,0,0,241,8,0,0,98,9,0,0,152,9,0,0,39,10,0,0,97,11,0,0,41,13,0,0,48,12,0,0,
    180,12,0,0,1,22,0,0,240,13,0,0,47,14,0,0,120,14,0,0,76,15,0,0,198,14,0,0,64,17,0,0,
    7,16,0,0,45,16,0,0,88,16,0,0,50,19,0,0,28,20,0,0,78,23,0,0,156,23,0,0,7,0,0,0,
    0,1,0,0,6,0,0,0,0,4,0,0,5,0,0,0,0,4,0,0);

  begin with Image do begin
    Name := 'human'; Path := Name+'.pas';
    Pool := 893; Procs := 42; Code := Procs;
    Multi := 3; Extra := 2304;
    Globals := 20; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 32;
    Imports[1].Target := 37;
    Imports[2].Target := 8;
    Imports[3].Target := 6;
    Imports[4].Target := 7;
    Imports[5].Target := 41;
    Imports[6].Target := 34;
    Imports[7].Target := 45;
    Imports[8].Target := 36;
    Imports[9].Target := 46;
    Imports[10].Target := 48;
  end end;

procedure Run165(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B168, B175;
  var v1: LongInt;
  begin
    case PC of
      168: goto B168;
      175: goto B175;
    else D.Trap('invalid continuation') end;
  B168:
    D.Reserve(1);
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 175;
    D.Invoke(D.Target(8),1);
    Exit;
  B175:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B176, B187, B198, B201;
  var v1, v2: LongInt;
  begin
    case PC of
      176: goto B176;
      187: goto B187;
      198: goto B198;
      201: goto B201;
    else D.Trap('invalid continuation') end;
  B176:
    v1 := D.Pool()+4;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(99);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 187;
    D.Invoke(D.Target(6),12);
    Exit;
  B187:
    v1 := D.Pool()+29;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(108);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 198;
    D.Invoke(D.Target(6),12);
    Exit;
  B198:
    D.Finished^ := True;
    Exit;
  B201:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B202, B212, B216, B221, B226, B230;
  var v1, v2: LongInt;
  begin
    case PC of
      202: goto B202;
      212: goto B212;
      216: goto B216;
      221: goto B221;
      226: goto B226;
      230: goto B230;
    else D.Trap('invalid continuation') end;
  B202:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(23);
    D.ResultWord(0);
    PC := 212;
    D.Invoke(D.Target(7),8);
    Exit;
  B212:
    D.ResultWord(2);
    PC := 216;
    D.Invoke(D.Target(7),13);
    Exit;
  B216:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 221;
    D.Invoke(D.Target(7),2);
    Exit;
  B221:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 226;
    D.Invoke(D.Target(8),6);
    Exit;
  B226:
    D.ResultWord(2);
    PC := 230;
    D.Invoke(D.Target(7),13);
    Exit;
  B230:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B231, B238, B242, B249, B254, B258, B264, B268;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      231: goto B231;
      238: goto B238;
      242: goto B242;
      249: goto B249;
      254: goto B254;
      258: goto B258;
      264: goto B264;
      268: goto B268;
    else D.Trap('invalid continuation') end;
  B231:
    D.SaveValues();
    D.ResultWord(23);
    D.ResultWord(0);
    PC := 238;
    D.Invoke(D.Target(7),8);
    Exit;
  B238:
    D.ResultWord(2);
    PC := 242;
    D.Invoke(D.Target(7),13);
    Exit;
  B242:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 249;
    D.Invoke(D.Target(7),5);
    Exit;
  B249:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 254;
    D.Invoke(D.Target(8),1);
    Exit;
  B254:
    D.ResultWord(2);
    PC := 258;
    D.Invoke(D.Target(7),13);
    Exit;
  B258:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 121);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(268); goto B268 end end else begin D.Step(264); goto B264 end;
  B264:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 89);
    D.ResultWord(v2);
    begin D.Step(268); goto B268 end;
  B268:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B269, B298, B301;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      269: goto B269;
      298: goto B298;
      301: goto B301;
    else D.Trap('invalid continuation') end;
  B269:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(4)] := 0;
    v3 := D.Pool()+57;
    v4 := D.Reserve(0);
    v5 := D.Pool()+2;
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v10);
    D.ResultWord(v3);
    D.ResultWord(45);
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 298;
    D.Invoke(D.Target(7),5);
    Exit;
  B298:
    D.Release(4);
    PC := 301;
    D.Enter(1,D.Frame^);
    Exit;
  B301:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B302, B308, B319, B333;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      302: goto B302;
      308: goto B308;
      319: goto B319;
      333: goto B333;
    else D.Trap('invalid continuation') end;
  B302:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(333); goto B333 end else begin D.Step(308); goto B308 end;
  B308:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Global(3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 32);
    if v6=0 then begin D.Step(333); goto B333 end else begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v5)+5)] := v8;
    begin D.Step(302); goto B302 end;
  B333:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B334, B338, B352, B361, B363, B370, B371, B382, B393, B400, B426, B433, B441;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      334: goto B334;
      338: goto B338;
      352: goto B352;
      361: goto B361;
      363: goto B363;
      370: goto B370;
      371: goto B371;
      382: goto B382;
      393: goto B393;
      400: goto B400;
      426: goto B426;
      433: goto B433;
      441: goto B441;
    else D.Trap('invalid continuation') end;
  B334:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    PC := 338;
    D.Enter(7,v2);
    Exit;
  B338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Global(3)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v4)];
    v7 := Ord(v6 < 48);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(361); goto B361 end end else begin D.Step(352); goto B352 end;
  B352:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Global(3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 > 57);
    D.ResultWord(v6);
    begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Argument();
    if v1=0 then begin D.Step(371); goto B371 end else begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Pool()+69;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 370;
    D.Enter(6,v2);
    Exit;
  B370:
    D.ReturnFrame();
    Exit;
  B371:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Global(3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(48 <= v5);
    if v6=0 then begin D.Step(426); goto B426 end else begin D.Step(382); goto B382 end;
  B382:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Global(3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <= 57);
    if v6=0 then begin D.Step(426); goto B426 end else begin D.Step(393); goto B393 end;
  B393:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 127);
    if v3=0 then begin D.Step(426); goto B426 end else begin D.Step(400); goto B400 end;
  B400:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (10));
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Global(3)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v4,v6)];
    v9 := LongInt(Int64(v3) + (v8));
    v10 := LongInt(Int64(v9) - (48));
    D.Words[D.Check(Int64(v1)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := LongInt(Int64(v11) + (5));
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) + (8));
    Inc(D.Words[D.Check(v14)],1);
    begin D.Step(371); goto B371 end;
  B426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 127);
    if v3=0 then begin D.Step(441); goto B441 end else begin D.Step(433); goto B433 end;
  B433:
    v1 := D.Pool()+73;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 441;
    D.Enter(6,v2);
    Exit;
  B441:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B442, B460, B477, B485, B490, B494, B495, B498, B508, B514, B524, B542, B547, B554, B555, B572;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      442: goto B442;
      460: goto B460;
      477: goto B477;
      485: goto B485;
      490: goto B490;
      494: goto B494;
      495: goto B495;
      498: goto B498;
      508: goto B508;
      514: goto B514;
      524: goto B524;
      542: goto B542;
      547: goto B547;
      554: goto B554;
      555: goto B555;
      572: goto B572;
    else D.Trap('invalid continuation') end;
  B442:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v2)+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(Int64(v6)+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    PC := 460;
    D.Enter(7,v10);
    Exit;
  B460:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Global(3)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v3,v5)];
    v8 := Ord(v7 = 43);
    D.Words[D.Check(Int64(v2)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    if v11=0 then begin D.Step(485); goto B485 end else begin D.Step(477); goto B477 end;
  B477:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (8));
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(485); goto B485 end;
  B485:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 490;
    D.Enter(8,v3);
    Exit;
  B490:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(495); goto B495 end else begin D.Step(494); goto B494 end;
  B494:
    D.ReturnFrame();
    Exit;
  B495:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 498;
    D.Enter(7,v1);
    Exit;
  B498:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(508); goto B508 end;
  B508:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(542); goto B542 end else begin D.Step(514); goto B514 end;
  B514:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Global(3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(542); goto B542 end else begin D.Step(524); goto B524 end;
  B524:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v5)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+6)] := v10;
    begin D.Step(508); goto B508 end;
  B542:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 7);
    if v2=0 then begin D.Step(555); goto B555 end else begin D.Step(547); goto B547 end;
  B547:
    v1 := D.Pool()+78;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 554;
    D.Enter(6,v2);
    Exit;
  B554:
    D.ReturnFrame();
    Exit;
  B555:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (3));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 572;
    D.Invoke(D.Target(5),9);
    Exit;
  B572:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B575, B587, B602, B606, B607, B610, B616, B625, B627, B635, B636, B653, B659, B670, B681, B692, B710, B716, B725, B727, B735, B736, B741, B749, B750, B767, B784, B789, B795, B806, B824, B828, B832, B834, B842, B843, B867, B895, B925, B931, B942, B950, B964;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      575: goto B575;
      587: goto B587;
      602: goto B602;
      606: goto B606;
      607: goto B607;
      610: goto B610;
      616: goto B616;
      625: goto B625;
      627: goto B627;
      635: goto B635;
      636: goto B636;
      653: goto B653;
      659: goto B659;
      670: goto B670;
      681: goto B681;
      692: goto B692;
      710: goto B710;
      716: goto B716;
      725: goto B725;
      727: goto B727;
      735: goto B735;
      736: goto B736;
      741: goto B741;
      749: goto B749;
      750: goto B750;
      767: goto B767;
      784: goto B784;
      789: goto B789;
      795: goto B795;
      806: goto B806;
      824: goto B824;
      828: goto B828;
      832: goto B832;
      834: goto B834;
      842: goto B842;
      843: goto B843;
      867: goto B867;
      895: goto B895;
      925: goto B925;
      931: goto B931;
      942: goto B942;
      950: goto B950;
      964: goto B964;
    else D.Trap('invalid continuation') end;
  B575:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(32);
    PC := 587;
    D.Enter(9,v2);
    Exit;
  B587:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (8));
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v7);
    PC := 602;
    D.Enter(8,v8);
    Exit;
  B602:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(607); goto B607 end else begin D.Step(606); goto B606 end;
  B606:
    D.ReturnFrame();
    Exit;
  B607:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 610;
    D.Enter(7,v1);
    Exit;
  B610:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(625); goto B625 end end else begin D.Step(616); goto B616 end;
  B616:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Global(3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 34);
    D.ResultWord(v6);
    begin D.Step(625); goto B625 end;
  B625:
    v1 := D.Argument();
    if v1=0 then begin D.Step(636); goto B636 end else begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Pool()+82;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 635;
    D.Enter(6,v2);
    Exit;
  B635:
    D.ReturnFrame();
    Exit;
  B636:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v5)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.Words[D.Check(D.Frame^+5)] := v10;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(653); goto B653 end;
  B653:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(710); goto B710 end else begin D.Step(659); goto B659 end;
  B659:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Global(3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 34);
    if v6=0 then begin D.Step(710); goto B710 end else begin D.Step(670); goto B670 end;
  B670:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Global(3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 32);
    if v6=0 then begin D.Step(710); goto B710 end else begin D.Step(681); goto B681 end;
  B681:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Global(3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 30);
    if v6=0 then begin D.Step(710); goto B710 end else begin D.Step(692); goto B692 end;
  B692:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v5)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+6)] := v10;
    begin D.Step(653); goto B653 end;
  B710:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(725); goto B725 end end else begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Global(3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 34);
    D.ResultWord(v6);
    begin D.Step(725); goto B725 end;
  B725:
    v1 := D.Argument();
    if v1=0 then begin D.Step(736); goto B736 end else begin D.Step(727); goto B727 end;
  B727:
    v1 := D.Pool()+87;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 735;
    D.Enter(6,v2);
    Exit;
  B735:
    D.ReturnFrame();
    Exit;
  B736:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 7);
    if v2=0 then begin D.Step(750); goto B750 end else begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Pool()+92;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 749;
    D.Enter(6,v2);
    Exit;
  B749:
    D.ReturnFrame();
    Exit;
  B750:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (5));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 767;
    D.Invoke(D.Target(5),9);
    Exit;
  B767:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v5)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    PC := 784;
    D.Enter(7,v9);
    Exit;
  B784:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(789); goto B789 end;
  B789:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(824); goto B824 end else begin D.Step(795); goto B795 end;
  B795:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Global(3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 30);
    if v6=0 then begin D.Step(824); goto B824 end else begin D.Step(806); goto B806 end;
  B806:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v5)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+6)] := v10;
    begin D.Step(789); goto B789 end;
  B824:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(832); goto B832 end end else begin D.Step(828); goto B828 end;
  B828:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v4);
    begin D.Step(832); goto B832 end;
  B832:
    v1 := D.Argument();
    if v1=0 then begin D.Step(843); goto B843 end else begin D.Step(834); goto B834 end;
  B834:
    v1 := D.Pool()+97;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(30);
    PC := 842;
    D.Enter(6,v2);
    Exit;
  B842:
    D.ReturnFrame();
    Exit;
  B843:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>127) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 867;
    D.Invoke(D.Target(10),3);
    Exit;
  B867:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if (v5<0) or (v5>127) then D.Trap('range');
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    D.Store(v9);
    D.Words[D.Check(Int64(v1)+1)] := v8;
    v10 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v10;
    v11 := D.Words[D.Global(2)];
    v12 := D.Words[D.Global(3)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 895;
    D.Invoke(D.Target(5),9);
    Exit;
  B895:
    D.Release(2);
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>127) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    D.Bytes[D.ByteIndex(v9,v7)] := Byte(0);
    v10 := D.Words[D.Global(5)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    if (v13<0) or (v13>127) then D.Trap('range');
    v14 := LongInt(Cardinal(v13) shl (3 and 31));
    v15 := LongInt(Int64(v10) + (v14));
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+4)];
    D.ForwardWords(v15,v17,8);
    begin D.Step(925); goto B925 end;
  B925:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(964); goto B964 end else begin D.Step(931); goto B931 end;
  B931:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Global(3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 30);
    if v6=0 then begin D.Step(964); goto B964 end else begin D.Step(942); goto B942 end;
  B942:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Global(3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    if v5=0 then begin D.Step(964); goto B964 end else begin D.Step(950); goto B950 end;
  B950:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v5)+5)] := v8;
    begin D.Step(925); goto B925 end;
  B964:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B965, B979, B986, B1000;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      965: goto B965;
      979: goto B979;
      986: goto B986;
      1000: goto B1000;
    else D.Trap('invalid continuation') end;
  B965:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Pool()+105;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(30);
    PC := 979;
    D.Enter(9,v6);
    Exit;
  B979:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Global(4)];
    if v3=0 then begin D.Step(1000); goto B1000 end else begin D.Step(986); goto B986 end;
  B986:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if (v4<0) or (v4>127) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ForwardWords(v6,v8,8);
    begin D.Step(1000); goto B1000 end;
  B1000:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1001, B1016, B1021, B1034, B1037, B1038, B1040, B1041, B1043, B1044, B1050, B1051, B1055, B1056, B1061, B1071, B1078, B1083, B1084, B1094;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1001: goto B1001;
      1016: goto B1016;
      1021: goto B1021;
      1034: goto B1034;
      1037: goto B1037;
      1038: goto B1038;
      1040: goto B1040;
      1041: goto B1041;
      1043: goto B1043;
      1044: goto B1044;
      1050: goto B1050;
      1051: goto B1051;
      1055: goto B1055;
      1056: goto B1056;
      1061: goto B1061;
      1071: goto B1071;
      1078: goto B1078;
      1083: goto B1083;
      1084: goto B1084;
      1094: goto B1094;
    else D.Trap('invalid continuation') end;
  B1001:
    D.Reserve(6);
    v1 := D.Pool()+115;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1016); goto B1016 end;
  B1016:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1094); goto B1094 end else begin D.Step(1021); goto B1021 end;
  B1021:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := LongInt(Int64(v4) - (71));
    v6 := Ord((v5>=0) and (v5<=14));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1043); goto B1043 end else begin D.Step(1034); goto B1034 end;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1037:
    PC := 1038;
    D.Enter(11,D.Frame^);
    Exit;
  B1038:
    begin D.Step(1050); goto B1050 end;
  B1040:
    PC := 1041;
    D.Enter(10,D.Frame^);
    Exit;
  B1041:
    begin D.Step(1050); goto B1050 end;
  B1043:
    v1 := D.Argument();
    begin D.Step(1044); goto B1044 end;
  B1044:
    v1 := D.Pool()+106;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 1050;
    D.Enter(6,D.Frame^);
    Exit;
  B1050:
    PC := 1051;
    D.Enter(7,D.Frame^);
    Exit;
  B1051:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1056); goto B1056 end else begin D.Step(1055); goto B1055 end;
  B1055:
    D.ReturnFrame();
    Exit;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1084); goto B1084 end else begin D.Step(1061); goto B1061 end;
  B1061:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 30);
    if v5=0 then begin D.Step(1084); goto B1084 end else begin D.Step(1071); goto B1071 end;
  B1071:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1084); goto B1084 end else begin D.Step(1078); goto B1078 end;
  B1078:
    v1 := D.Pool()+111;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 1083;
    D.Enter(6,D.Frame^);
    Exit;
  B1083:
    D.ReturnFrame();
    Exit;
  B1084:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v2)],1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1016); goto B1016 end;
  B1094:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1095, B1107, B1131;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1095: goto B1095;
      1107: goto B1107;
      1131: goto B1131;
    else D.Trap('invalid continuation') end;
  B1095:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(4)] := 0;
    D.ResultWord(23);
    D.ResultWord(0);
    PC := 1107;
    D.Invoke(D.Target(7),8);
    Exit;
  B1107:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Pool()+130;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Pool()+2;
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 1131;
    D.Invoke(D.Target(7),7);
    Exit;
  B1131:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1134, B1157, B1158, B1169, B1175, B1180, B1184, B1199, B1207, B1212, B1213, B1220, B1226, B1231, B1232, B1239, B1245, B1250, B1251, B1257, B1261, B1263, B1278, B1281, B1294, B1301, B1315, B1319, B1325, B1330, B1331, B1342, B1348, B1353, B1358, B1364, B1369, B1370;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1134: goto B1134;
      1157: goto B1157;
      1158: goto B1158;
      1169: goto B1169;
      1175: goto B1175;
      1180: goto B1180;
      1184: goto B1184;
      1199: goto B1199;
      1207: goto B1207;
      1212: goto B1212;
      1213: goto B1213;
      1220: goto B1220;
      1226: goto B1226;
      1231: goto B1231;
      1232: goto B1232;
      1239: goto B1239;
      1245: goto B1245;
      1250: goto B1250;
      1251: goto B1251;
      1257: goto B1257;
      1261: goto B1261;
      1263: goto B1263;
      1278: goto B1278;
      1281: goto B1281;
      1294: goto B1294;
      1301: goto B1301;
      1315: goto B1315;
      1319: goto B1319;
      1325: goto B1325;
      1330: goto B1330;
      1331: goto B1331;
      1342: goto B1342;
      1348: goto B1348;
      1353: goto B1353;
      1358: goto B1358;
      1364: goto B1364;
      1369: goto B1369;
      1370: goto B1370;
    else D.Trap('invalid continuation') end;
  B1134:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Global(4)] := 1;
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1158); goto B1158 end else begin D.Step(1157); goto B1157 end;
  B1157:
    D.ReturnFrame();
    Exit;
  B1158:
    v1 := D.Check(D.Frame^+5);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := LongInt(Int64(v2) + (9));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 1169;
    D.Invoke(D.Target(3),62);
    Exit;
  B1169:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1184); goto B1184 end else begin D.Step(1175); goto B1175 end;
  B1175:
    v1 := D.Pool()+134;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 1180;
    D.Enter(12,D.Frame^);
    Exit;
  B1180:
    v1 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1184); goto B1184 end;
  B1184:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+4);
    v3 := D.Pool()+2;
    v4 := D.Pool()+137;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1199;
    D.Invoke(D.Target(3),63);
    Exit;
  B1199:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1213); goto B1213 end else begin D.Step(1207); goto B1207 end;
  B1207:
    v1 := D.Pool()+138;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1212;
    D.Enter(12,D.Frame^);
    Exit;
  B1212:
    D.ReturnFrame();
    Exit;
  B1213:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 1220;
    D.Invoke(D.Target(3),24);
    Exit;
  B1220:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1232); goto B1232 end else begin D.Step(1226); goto B1226 end;
  B1226:
    v1 := D.Pool()+140;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1231;
    D.Enter(12,D.Frame^);
    Exit;
  B1231:
    D.ReturnFrame();
    Exit;
  B1232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 1239;
    D.Invoke(D.Target(3),24);
    Exit;
  B1239:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1245); goto B1245 end;
  B1245:
    v1 := D.Pool()+142;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1250;
    D.Enter(12,D.Frame^);
    Exit;
  B1250:
    D.ReturnFrame();
    Exit;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (127);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1261); goto B1261 end end else begin D.Step(1257); goto B1257 end;
  B1257:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (127);
    D.ResultWord(v2);
    begin D.Step(1261); goto B1261 end;
  B1261:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1281); goto B1281 end else begin D.Step(1263); goto B1263 end;
  B1263:
    v1 := D.Pool()+144;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1278;
    D.Invoke(D.Target(7),5);
    Exit;
  B1278:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1281:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 1294;
    D.Invoke(D.Target(3),18);
    Exit;
  B1294:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1301;
    D.Invoke(D.Target(10),3);
    Exit;
  B1301:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    PC := 1315;
    D.Invoke(D.Target(3),18);
    Exit;
  B1315:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1319;
    D.Invoke(D.Target(3),34);
    Exit;
  B1319:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1331); goto B1331 end else begin D.Step(1325); goto B1325 end;
  B1325:
    v1 := D.Pool()+151;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1330;
    D.Enter(12,D.Frame^);
    Exit;
  B1330:
    D.ReturnFrame();
    Exit;
  B1331:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    PC := 1342;
    D.Invoke(D.Target(3),3);
    Exit;
  B1342:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1353); goto B1353 end else begin D.Step(1348); goto B1348 end;
  B1348:
    v1 := D.Pool()+153;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1353;
    D.Enter(12,D.Frame^);
    Exit;
  B1353:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1358;
    D.Invoke(D.Target(3),61);
    Exit;
  B1358:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1369); goto B1369 end else begin D.Step(1364); goto B1364 end;
  B1364:
    v1 := D.Pool()+155;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 1369;
    D.Enter(12,D.Frame^);
    Exit;
  B1369:
    PC := 1370;
    D.Enter(5,D.Frame^);
    Exit;
  B1370:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1371, B1374, B1379, B1392, B1409, B1420, B1429, B1434, B1447, B1460, B1477, B1500, B1509;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1371: goto B1371;
      1374: goto B1374;
      1379: goto B1379;
      1392: goto B1392;
      1409: goto B1409;
      1420: goto B1420;
      1429: goto B1429;
      1434: goto B1434;
      1447: goto B1447;
      1460: goto B1460;
      1477: goto B1477;
      1500: goto B1500;
      1509: goto B1509;
    else D.Trap('invalid continuation') end;
  B1371:
    D.Reserve(2);
    PC := 1374;
    D.Enter(13,D.Frame^);
    Exit;
  B1374:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 127;
    begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(1420); goto B1420 end else begin D.Step(1392); goto B1392 end;
  B1392:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Pool()+158;
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(1420); goto B1420 end else begin D.Step(1409); goto B1409 end;
  B1409:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    PC := 1420;
    D.Invoke(D.Target(1),4);
    Exit;
  B1420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1379); goto B1379 end else begin D.Step(1429); goto B1429 end;
  B1429:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 127;
    begin D.Step(1434); goto B1434 end;
  B1434:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1500); goto B1500 end else begin D.Step(1447); goto B1447 end;
  B1447:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(1500); goto B1500 end else begin D.Step(1460); goto B1460 end;
  B1460:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Pool()+159;
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(1500); goto B1500 end else begin D.Step(1477); goto B1477 end;
  B1477:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>127) then D.Trap('range');
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v8)+1)];
    D.ResultWord(v4);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1500;
    D.Invoke(D.Target(1),2);
    Exit;
  B1500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1434); goto B1434 end else begin D.Step(1509); goto B1509 end;
  B1509:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1510, B1537, B1543, B1548, B1552, B1567, B1575, B1580, B1581, B1586, B1601, B1611, B1646, B1652, B1657, B1668, B1672, B1678, B1683, B1688, B1689, B1698, B1703, B1718, B1728, B1734, B1761, B1817, B1823, B1828, B1839, B1843, B1849, B1854, B1859, B1860, B1869, B1873, B1878, B1882, B1888, B1892, B1898, B1903, B1908, B1914, B1919, B1924, B1930, B1935;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1510: goto B1510;
      1537: goto B1537;
      1543: goto B1543;
      1548: goto B1548;
      1552: goto B1552;
      1567: goto B1567;
      1575: goto B1575;
      1580: goto B1580;
      1581: goto B1581;
      1586: goto B1586;
      1601: goto B1601;
      1611: goto B1611;
      1646: goto B1646;
      1652: goto B1652;
      1657: goto B1657;
      1668: goto B1668;
      1672: goto B1672;
      1678: goto B1678;
      1683: goto B1683;
      1688: goto B1688;
      1689: goto B1689;
      1698: goto B1698;
      1703: goto B1703;
      1718: goto B1718;
      1728: goto B1728;
      1734: goto B1734;
      1761: goto B1761;
      1817: goto B1817;
      1823: goto B1823;
      1828: goto B1828;
      1839: goto B1839;
      1843: goto B1843;
      1849: goto B1849;
      1854: goto B1854;
      1859: goto B1859;
      1860: goto B1860;
      1869: goto B1869;
      1873: goto B1873;
      1878: goto B1878;
      1882: goto B1882;
      1888: goto B1888;
      1892: goto B1892;
      1898: goto B1898;
      1903: goto B1903;
      1908: goto B1908;
      1914: goto B1914;
      1919: goto B1919;
      1924: goto B1924;
      1930: goto B1930;
      1935: goto B1935;
    else D.Trap('invalid continuation') end;
  B1510:
    D.Reserve(8);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Global(4)] := 1;
    v3 := D.Check(D.Frame^+5);
    v4 := D.ExternalWord(D.Target(2),1);
    v5 := LongInt(Int64(v4) + (9));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 1537;
    D.Invoke(D.Target(3),62);
    Exit;
  B1537:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1552); goto B1552 end else begin D.Step(1543); goto B1543 end;
  B1543:
    v1 := D.Pool()+160;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 1548;
    D.Enter(12,D.Frame^);
    Exit;
  B1548:
    v1 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1552); goto B1552 end;
  B1552:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+4);
    v3 := D.Pool()+2;
    v4 := D.Pool()+163;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1567;
    D.Invoke(D.Target(3),63);
    Exit;
  B1567:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1581); goto B1581 end else begin D.Step(1575); goto B1575 end;
  B1575:
    v1 := D.Pool()+164;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1580;
    D.Enter(12,D.Frame^);
    Exit;
  B1580:
    D.ReturnFrame();
    Exit;
  B1581:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 127;
    begin D.Step(1586); goto B1586 end;
  B1586:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(1689); goto B1689 end else begin D.Step(1601); goto B1601 end;
  B1601:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Pool()+166;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1689); goto B1689 end else begin D.Step(1611); goto B1611 end;
  B1611:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+167;
    D.ResultWord(v4);
    D.ResultWord(14);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(Int64(v5)+1)] := v9;
    D.Words[D.Check(Int64(v5)+2)] := 30;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 1646;
    D.Invoke(D.Target(5),4);
    Exit;
  B1646:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1657); goto B1657 end else begin D.Step(1652); goto B1652 end;
  B1652:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(43);
    begin D.Step(1657); goto B1657 end;
  B1657:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 1668;
    D.Invoke(D.Target(5),1);
    Exit;
  B1668:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1672;
    D.Invoke(D.Target(3),35);
    Exit;
  B1672:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1689); goto B1689 end else begin D.Step(1678); goto B1678 end;
  B1678:
    v1 := D.Pool()+171;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1683;
    D.Enter(12,D.Frame^);
    Exit;
  B1683:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1688;
    D.Invoke(D.Target(3),4);
    Exit;
  B1688:
    D.ReturnFrame();
    Exit;
  B1689:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1586); goto B1586 end else begin D.Step(1698); goto B1698 end;
  B1698:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 127;
    begin D.Step(1703); goto B1703 end;
  B1703:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(1860); goto B1860 end else begin D.Step(1718); goto B1718 end;
  B1718:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Pool()+172;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1860); goto B1860 end else begin D.Step(1728); goto B1728 end;
  B1728:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1860); goto B1860 end else begin D.Step(1734); goto B1734 end;
  B1734:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+173;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v6) + (5));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1761;
    D.Invoke(D.Target(5),4);
    Exit;
  B1761:
    D.Release(3);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+175;
    D.ResultWord(v4);
    D.ResultWord(28);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(Int64(v5)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.Check(Int64(v5)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+3)] := v12;
    v13 := D.Words[D.Global(7)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    if (v14<0) or (v14>127) then D.Trap('range');
    v15 := LongInt(Int64(v14) + (v14));
    v16 := LongInt(Int64(v13) + (v15));
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.Words[D.Check(Int64(v5)+4)] := v17;
    D.Words[D.Check(Int64(v5)+5)] := 30;
    D.RestoreValues(v5);
    D.ResultWord(5);
    PC := 1817;
    D.Invoke(D.Target(5),4);
    Exit;
  B1817:
    D.Release(8);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1828); goto B1828 end else begin D.Step(1823); goto B1823 end;
  B1823:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(43);
    begin D.Step(1828); goto B1828 end;
  B1828:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 1839;
    D.Invoke(D.Target(5),1);
    Exit;
  B1839:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1843;
    D.Invoke(D.Target(3),35);
    Exit;
  B1843:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1860); goto B1860 end else begin D.Step(1849); goto B1849 end;
  B1849:
    v1 := D.Pool()+183;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1854;
    D.Enter(12,D.Frame^);
    Exit;
  B1854:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1859;
    D.Invoke(D.Target(3),4);
    Exit;
  B1859:
    D.ReturnFrame();
    Exit;
  B1860:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1703); goto B1703 end else begin D.Step(1869); goto B1869 end;
  B1869:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1873;
    D.Invoke(D.Target(3),17);
    Exit;
  B1873:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1878;
    D.Invoke(D.Target(3),18);
    Exit;
  B1878:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    if v4=0 then begin D.Step(1892); goto B1892 end else begin D.Step(1882); goto B1882 end;
  B1882:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1888;
    D.Invoke(D.Target(3),17);
    Exit;
  B1888:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1892;
    D.Invoke(D.Target(3),19);
    Exit;
  B1892:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1903); goto B1903 end else begin D.Step(1898); goto B1898 end;
  B1898:
    v1 := D.Pool()+184;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1903;
    D.Enter(12,D.Frame^);
    Exit;
  B1903:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1908;
    D.Invoke(D.Target(3),3);
    Exit;
  B1908:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1919); goto B1919 end else begin D.Step(1914); goto B1914 end;
  B1914:
    v1 := D.Pool()+185;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1919;
    D.Enter(12,D.Frame^);
    Exit;
  B1919:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1924;
    D.Invoke(D.Target(3),61);
    Exit;
  B1924:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1935); goto B1935 end else begin D.Step(1930); goto B1930 end;
  B1930:
    v1 := D.Pool()+187;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 1935;
    D.Enter(12,D.Frame^);
    Exit;
  B1935:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1936, B1941, B1945, B1955, B1966;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1936: goto B1936;
      1941: goto B1941;
      1945: goto B1945;
      1955: goto B1955;
      1966: goto B1966;
    else D.Trap('invalid continuation') end;
  B1936:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1941;
    D.Invoke(D.Target(7),8);
    Exit;
  B1941:
    D.ResultWord(0);
    PC := 1945;
    D.Invoke(D.Target(7),12);
    Exit;
  B1945:
    v1 := D.ExternalWord(D.Target(7),5);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1955;
    D.Invoke(D.Target(7),8);
    Exit;
  B1955:
    v1 := D.Pool()+190;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(58);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1966;
    D.Invoke(D.Target(7),5);
    Exit;
  B1966:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1967, B1974, B1979, B1985, B1991, B2003, B2015, B2017, B2022, B2025, B2027;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1967: goto B1967;
      1974: goto B1974;
      1979: goto B1979;
      1985: goto B1985;
      1991: goto B1991;
      2003: goto B2003;
      2015: goto B2015;
      2017: goto B2017;
      2022: goto B2022;
      2025: goto B2025;
      2027: goto B2027;
    else D.Trap('invalid continuation') end;
  B1967:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1974); goto B1974 end;
  B1974:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 1979;
    D.Invoke(D.Target(8),1);
    Exit;
  B1979:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 32);
    if v2=0 then begin D.Step(2017); goto B2017 end else begin D.Step(1985); goto B1985 end;
  B1985:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 127);
    if v2=0 then begin D.Step(2017); goto B2017 end else begin D.Step(1991); goto B1991 end;
  B1991:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=0 then begin D.Step(2017); goto B2017 end else begin D.Step(2003); goto B2003 end;
  B2003:
    v1 := D.Pool()+205;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2015;
    D.Invoke(D.Target(7),5);
    Exit;
  B2015:
    D.Release(1);
    begin D.Step(2017); goto B2017 end;
  B2017:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 13);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2025); goto B2025 end end else begin D.Step(2022); goto B2022 end;
  B2022:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(2025); goto B2025 end;
  B2025:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1974); goto B1974 end else begin D.Step(2027); goto B2027 end;
  B2027:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2034, B2062, B2083, B2110, B2116, B2134, B2153, B2183, B2192, B2198, B2207, B2230, B2251, B2282, B2288;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2034: goto B2034;
      2062: goto B2062;
      2083: goto B2083;
      2110: goto B2110;
      2116: goto B2116;
      2134: goto B2134;
      2153: goto B2153;
      2183: goto B2183;
      2192: goto B2192;
      2198: goto B2198;
      2207: goto B2207;
      2230: goto B2230;
      2251: goto B2251;
      2282: goto B2282;
      2288: goto B2288;
    else D.Trap('invalid continuation') end;
  B2034:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(21);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(7),5);
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v4);
    D.Words[D.Check(D.Frame^+9)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (2));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(2083); goto B2083 end else begin D.Step(2062); goto B2062 end;
  B2062:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>83) then D.Trap('range');
    v4 := D.ExternalWord(D.Target(7),5);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(2062); goto B2062 end else begin D.Step(2083); goto B2083 end;
  B2083:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>83) then D.Trap('range');
    v3 := D.ExternalWord(D.Target(7),5);
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Bytes[D.ByteIndex(v4,2)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    if (v8<0) or (v8>83) then D.Trap('range');
    D.Bytes[D.ByteIndex(v6,v8)] := Byte(0);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2110;
    D.Invoke(D.Target(7),8);
    Exit;
  B2110:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(83);
    PC := 2116;
    D.Invoke(D.Target(7),2);
    Exit;
  B2116:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(7),5);
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v3);
    D.Words[D.Check(D.Frame^+9)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (2));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(2153); goto B2153 end else begin D.Step(2134); goto B2134 end;
  B2134:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>83) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(32);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2134); goto B2134 end else begin D.Step(2153); goto B2153 end;
  B2153:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>83) then D.Trap('range');
    v3 := D.ExternalWord(D.Target(7),5);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    if (v7<0) or (v7>83) then D.Trap('range');
    D.Bytes[D.ByteIndex(v5,v7)] := Byte(0);
    D.Words[D.Check(D.Frame^+9)] := 0;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) - (2));
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(2207); goto B2207 end else begin D.Step(2183); goto B2183 end;
  B2183:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2192;
    D.Invoke(D.Target(7),8);
    Exit;
  B2192:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(83);
    PC := 2198;
    D.Invoke(D.Target(7),2);
    Exit;
  B2198:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2183); goto B2183 end else begin D.Step(2207); goto B2207 end;
  B2207:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(7),5);
    v3 := LongInt(Int64(v2) + (5));
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v5);
    D.Words[D.Check(D.Frame^+9)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) - (2));
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(2251); goto B2251 end else begin D.Step(2230); goto B2230 end;
  B2230:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>83) then D.Trap('range');
    v4 := D.ExternalWord(D.Target(7),5);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(2230); goto B2230 end else begin D.Step(2251); goto B2251 end;
  B2251:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>83) then D.Trap('range');
    v3 := D.ExternalWord(D.Target(7),5);
    v4 := LongInt(Int64(v3) + (5));
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Bytes[D.ByteIndex(v5,2)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    if (v9<0) or (v9>83) then D.Trap('range');
    D.Bytes[D.ByteIndex(v7,v9)] := Byte(0);
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 2282;
    D.Invoke(D.Target(7),8);
    Exit;
  B2282:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(83);
    PC := 2288;
    D.Invoke(D.Target(7),2);
    Exit;
  B2288:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2289, B2298, B2304, B2315, B2321, B2332, B2338, B2349, B2355, B2366, B2372, B2383, B2389, B2400, B2401;
  var v1, v2: LongInt;
  begin
    case PC of
      2289: goto B2289;
      2298: goto B2298;
      2304: goto B2304;
      2315: goto B2315;
      2321: goto B2321;
      2332: goto B2332;
      2338: goto B2338;
      2349: goto B2349;
      2355: goto B2355;
      2366: goto B2366;
      2372: goto B2372;
      2383: goto B2383;
      2389: goto B2389;
      2400: goto B2400;
      2401: goto B2401;
    else D.Trap('invalid continuation') end;
  B2289:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(10);
    D.ResultWord(20);
    D.ResultWord(6);
    D.ResultWord(34);
    PC := 2298;
    D.Enter(19,v1);
    Exit;
  B2298:
    D.ResultWord(10);
    D.ResultWord(27);
    PC := 2304;
    D.Invoke(D.Target(7),8);
    Exit;
  B2304:
    v1 := D.Pool()+206;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2315;
    D.Invoke(D.Target(7),5);
    Exit;
  B2315:
    D.ResultWord(11);
    D.ResultWord(21);
    PC := 2321;
    D.Invoke(D.Target(7),8);
    Exit;
  B2321:
    v1 := D.Pool()+211;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2332;
    D.Invoke(D.Target(7),5);
    Exit;
  B2332:
    D.ResultWord(12);
    D.ResultWord(21);
    PC := 2338;
    D.Invoke(D.Target(7),8);
    Exit;
  B2338:
    v1 := D.Pool()+220;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2349;
    D.Invoke(D.Target(7),5);
    Exit;
  B2349:
    D.ResultWord(13);
    D.ResultWord(21);
    PC := 2355;
    D.Invoke(D.Target(7),8);
    Exit;
  B2355:
    v1 := D.Pool()+229;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2366;
    D.Invoke(D.Target(7),5);
    Exit;
  B2366:
    D.ResultWord(14);
    D.ResultWord(21);
    PC := 2372;
    D.Invoke(D.Target(7),8);
    Exit;
  B2372:
    v1 := D.Pool()+238;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2383;
    D.Invoke(D.Target(7),5);
    Exit;
  B2383:
    D.ResultWord(15);
    D.ResultWord(21);
    PC := 2389;
    D.Invoke(D.Target(7),8);
    Exit;
  B2389:
    v1 := D.Pool()+247;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2400;
    D.Invoke(D.Target(7),5);
    Exit;
  B2400:
    PC := 2401;
    D.Enter(1,D.Frame^);
    Exit;
  B2401:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2402, B2415, B2424, B2435, B2446, B2455;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2402: goto B2402;
      2415: goto B2415;
      2424: goto B2424;
      2435: goto B2435;
      2446: goto B2446;
      2455: goto B2455;
    else D.Trap('invalid continuation') end;
  B2402:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(19);
    PC := 2415;
    D.Enter(19,v5);
    Exit;
  B2415:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2455); goto B2455 end else begin D.Step(2424); goto B2424 end;
  B2424:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 2435;
    D.Invoke(D.Target(7),8);
    Exit;
  B2435:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*5);
    D.ResultWord(v4);
    D.ResultWord(19);
    PC := 2446;
    D.Invoke(D.Target(7),2);
    Exit;
  B2446:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2424); goto B2424 end else begin D.Step(2455); goto B2455 end;
  B2455:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2456, B2467, B2469, B2481, B2485, B2497, B2501, B2506, B2515, B2518, B2522, B2528, B2540, B2552, B2558, B2574, B2590, B2593, B2597;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2456: goto B2456;
      2467: goto B2467;
      2469: goto B2469;
      2481: goto B2481;
      2485: goto B2485;
      2497: goto B2497;
      2501: goto B2501;
      2506: goto B2506;
      2515: goto B2515;
      2518: goto B2518;
      2522: goto B2522;
      2528: goto B2528;
      2540: goto B2540;
      2552: goto B2552;
      2558: goto B2558;
      2574: goto B2574;
      2590: goto B2590;
      2593: goto B2593;
      2597: goto B2597;
    else D.Trap('invalid continuation') end;
  B2456:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Pool()+256;
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.ResultWord(0);
    PC := 2467;
    D.Invoke(D.Target(7),27);
    Exit;
  B2467:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2469); goto B2469 end;
  B2469:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2481;
    D.Invoke(D.Target(7),8);
    Exit;
  B2481:
    D.ResultWord(1);
    PC := 2485;
    D.Invoke(D.Target(7),28);
    Exit;
  B2485:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*5);
    D.ResultWord(v5);
    D.ResultWord(19);
    PC := 2497;
    D.Invoke(D.Target(7),2);
    Exit;
  B2497:
    D.ResultWord(0);
    PC := 2501;
    D.Invoke(D.Target(7),28);
    Exit;
  B2501:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 2506;
    D.Invoke(D.Target(8),1);
    Exit;
  B2506:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (10));
    v3 := Ord((v2>=0) and (v2<=134));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2590); goto B2590 end else begin D.Step(2515); goto B2515 end;
  B2515:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2518:
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(2593); goto B2593 end;
  B2522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(2593); goto B2593 end;
  B2528:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2540;
    D.Invoke(D.Target(7),8);
    Exit;
  B2540:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*5);
    D.ResultWord(v5);
    D.ResultWord(19);
    PC := 2552;
    D.Invoke(D.Target(7),2);
    Exit;
  B2552:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 128);
    if v2=0 then begin D.Step(2574); goto B2574 end else begin D.Step(2558); goto B2558 end;
  B2558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (1));
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v6,v8,kdMod);
    D.Words[D.Check(Int64(v1)+0)] := v9;
    begin D.Step(2469); goto B2469 end;
  B2574:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (1));
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v6,v8,kdMod);
    D.Words[D.Check(Int64(v1)+0)] := v9;
    begin D.Step(2469); goto B2469 end;
  B2590:
    v1 := D.Argument();
    begin D.Step(2469); goto B2469 end;
  B2593:
    D.ResultWord(1);
    PC := 2597;
    D.Invoke(D.Target(7),27);
    Exit;
  B2597:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2599, B2621, B2638, B2656, B2662, B2667, B2672, B2676, B2681, B2690, B2693, B2694, B2697, B2702, B2712, B2717, B2724, B2726, B2731, B2737, B2742, B2746, B2747, B2753, B2759, B2762, B2767, B2771, B2783, B2787, B2789, B2802, B2808, B2815, B2817, B2820, B2834, B2845, B2847, B2857, B2860, B2872, B2893, B2900, B2912;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2599: goto B2599;
      2621: goto B2621;
      2638: goto B2638;
      2656: goto B2656;
      2662: goto B2662;
      2667: goto B2667;
      2672: goto B2672;
      2676: goto B2676;
      2681: goto B2681;
      2690: goto B2690;
      2693: goto B2693;
      2694: goto B2694;
      2697: goto B2697;
      2702: goto B2702;
      2712: goto B2712;
      2717: goto B2717;
      2724: goto B2724;
      2726: goto B2726;
      2731: goto B2731;
      2737: goto B2737;
      2742: goto B2742;
      2746: goto B2746;
      2747: goto B2747;
      2753: goto B2753;
      2759: goto B2759;
      2762: goto B2762;
      2767: goto B2767;
      2771: goto B2771;
      2783: goto B2783;
      2787: goto B2787;
      2789: goto B2789;
      2802: goto B2802;
      2808: goto B2808;
      2815: goto B2815;
      2817: goto B2817;
      2820: goto B2820;
      2834: goto B2834;
      2845: goto B2845;
      2847: goto B2847;
      2857: goto B2857;
      2860: goto B2860;
      2872: goto B2872;
      2893: goto B2893;
      2900: goto B2900;
      2912: goto B2912;
    else D.Trap('invalid continuation') end;
  B2599:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Pool()+392;
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(2638); goto B2638 end else begin D.Step(2621); goto B2621 end;
  B2621:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2621); goto B2621 end else begin D.Step(2638); goto B2638 end;
  B2638:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2656;
    D.Invoke(D.Target(7),8);
    Exit;
  B2656:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2662;
    D.Invoke(D.Target(7),2);
    Exit;
  B2662:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2667;
    D.Invoke(D.Target(7),8);
    Exit;
  B2667:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2672;
    D.Invoke(D.Target(7),2);
    Exit;
  B2672:
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2676); goto B2676 end;
  B2676:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 2681;
    D.Invoke(D.Target(8),1);
    Exit;
  B2681:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (8));
    v3 := Ord((v2>=0) and (v2<=22));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2746); goto B2746 end else begin D.Step(2690); goto B2690 end;
  B2690:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2693:
    D.ReturnFrame();
    Exit;
  B2694:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(2726); goto B2726 end else begin D.Step(2697); goto B2697 end;
  B2697:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2676); goto B2676 end else begin D.Step(2702); goto B2702 end;
  B2702:
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 2712;
    D.Invoke(D.Target(7),8);
    Exit;
  B2712:
    D.ResultWord(32);
    PC := 2717;
    D.Invoke(D.Target(7),1);
    Exit;
  B2717:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2724;
    D.Invoke(D.Target(7),8);
    Exit;
  B2724:
    begin D.Step(2676); goto B2676 end;
  B2726:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2731;
    D.Invoke(D.Target(7),8);
    Exit;
  B2731:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2737;
    D.Invoke(D.Target(7),2);
    Exit;
  B2737:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2742;
    D.Invoke(D.Target(7),8);
    Exit;
  B2742:
    D.Words[D.Check(D.Frame^+13)] := 1;
    begin D.Step(2676); goto B2676 end;
  B2746:
    v1 := D.Argument();
    begin D.Step(2747); goto B2747 end;
  B2747:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 32);
    if v2=0 then begin D.Step(2676); goto B2676 end else begin D.Step(2753); goto B2753 end;
  B2753:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 127);
    if v2=0 then begin D.Step(2676); goto B2676 end else begin D.Step(2759); goto B2759 end;
  B2759:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(2789); goto B2789 end else begin D.Step(2762); goto B2762 end;
  B2762:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2783); goto B2783 end else begin D.Step(2767); goto B2767 end;
  B2767:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 2771;
    D.Invoke(D.Target(7),1);
    Exit;
  B2771:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(2676); goto B2676 end;
  B2783:
    D.ResultWord(7);
    PC := 2787;
    D.Invoke(D.Target(7),1);
    Exit;
  B2787:
    begin D.Step(2676); goto B2676 end;
  B2789:
    D.Words[D.Check(D.Frame^+13)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v2);
    D.Words[D.Check(D.Frame^+10)] := 1;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2802;
    D.Invoke(D.Target(7),8);
    Exit;
  B2802:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2808;
    D.Invoke(D.Target(7),2);
    Exit;
  B2808:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2815;
    D.Invoke(D.Target(7),8);
    Exit;
  B2815:
    begin D.Step(2676); goto B2676 end;
  B2817:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(2912); goto B2912 end else begin D.Step(2820); goto B2820 end;
  B2820:
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2857); goto B2857 end else begin D.Step(2834); goto B2834 end;
  B2834:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(2847); goto B2847 end else begin D.Step(2845); goto B2845 end;
  B2845:
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(2847); goto B2847 end;
  B2847:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2834); goto B2834 end else begin D.Step(2857); goto B2857 end;
  B2857:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(2900); goto B2900 end else begin D.Step(2860); goto B2860 end;
  B2860:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2893); goto B2893 end else begin D.Step(2872); goto B2872 end;
  B2872:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>79) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+16)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(2872); goto B2872 end else begin D.Step(2893); goto B2893 end;
  B2893:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B2900:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+391;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    begin D.Step(2912); goto B2912 end;
  B2912:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2913, B2927, B2933, B2941, B2953, B2973, B3025, B3034, B3041, B3049, B3053, B3064, B3075, B3095, B3100, B3105, B3111, B3115, B3119;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2913: goto B2913;
      2927: goto B2927;
      2933: goto B2933;
      2941: goto B2941;
      2953: goto B2953;
      2973: goto B2973;
      3025: goto B3025;
      3034: goto B3034;
      3041: goto B3041;
      3049: goto B3049;
      3053: goto B3053;
      3064: goto B3064;
      3075: goto B3075;
      3095: goto B3095;
      3100: goto B3100;
      3105: goto B3105;
      3111: goto B3111;
      3115: goto B3115;
      3119: goto B3119;
    else D.Trap('invalid continuation') end;
  B2913:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(256);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.ResultWord(1);
    PC := 2927;
    D.Invoke(D.Target(7),27);
    Exit;
  B2927:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2933;
    D.Invoke(D.Target(9),3);
    Exit;
  B2933:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2941;
    D.Invoke(D.Target(5),1);
    Exit;
  B2941:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2973); goto B2973 end else begin D.Step(2953); goto B2953 end;
  B2953:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Bytes[D.ByteIndex(v6,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(2953); goto B2953 end else begin D.Step(2973); goto B2973 end;
  B2973:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+5)] := 4;
    v4 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(5);
    v6 := D.Pool()+415;
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.Words[D.Check(Int64(v5)+0)] := 7;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+3)] := v7;
    D.Words[D.Check(Int64(v5)+2)] := 1023;
    D.Words[D.Check(Int64(v5)+4)] := 23;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(0);
    D.ResultWord(78);
    D.ResultWord(v8);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v9,0)] := Byte(27);
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 3025;
    D.Invoke(D.Target(9),2);
    Exit;
  B3025:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 27);
    if v3=0 then begin D.Step(3100); goto B3100 end else begin D.Step(3034); goto B3034 end;
  B3034:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1023);
    PC := 3041;
    D.Invoke(D.Target(5),1);
    Exit;
  B3041:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 > 1023);
    if v2=0 then begin D.Step(3053); goto B3053 end else begin D.Step(3049); goto B3049 end;
  B3049:
    D.Words[D.Check(D.Frame^+8)] := 1023;
    begin D.Step(3053); goto B3053 end;
  B3053:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 3064;
    D.Invoke(D.Target(10),3);
    Exit;
  B3064:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3095); goto B3095 end else begin D.Step(3075); goto B3075 end;
  B3075:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>1023) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v4,v2)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(3075); goto B3075 end else begin D.Step(3095); goto B3095 end;
  B3095:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    D.Bytes[D.ByteIndex(v4,v2)] := Byte(0);
    begin D.Step(3100); goto B3100 end;
  B3100:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 3105;
    D.Invoke(D.Target(9),4);
    Exit;
  B3105:
    D.ResultWord(23);
    D.ResultWord(0);
    PC := 3111;
    D.Invoke(D.Target(7),8);
    Exit;
  B3111:
    D.ResultWord(2);
    PC := 3115;
    D.Invoke(D.Target(7),13);
    Exit;
  B3115:
    D.ResultWord(0);
    PC := 3119;
    D.Invoke(D.Target(7),27);
    Exit;
  B3119:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3120, B3127, B3135, B3147, B3151, B3165, B3195, B3199, B3213, B3245, B3247, B3251;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3120: goto B3120;
      3127: goto B3127;
      3135: goto B3135;
      3147: goto B3147;
      3151: goto B3151;
      3165: goto B3165;
      3195: goto B3195;
      3199: goto B3199;
      3213: goto B3213;
      3245: goto B3245;
      3247: goto B3247;
      3251: goto B3251;
    else D.Trap('invalid continuation') end;
  B3120:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(1);
    PC := 3127;
    D.Invoke(D.Target(7),27);
    Exit;
  B3127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(11) + (v1));
    D.ResultWord(v2);
    D.ResultWord(26);
    PC := 3135;
    D.Invoke(D.Target(7),8);
    Exit;
  B3135:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*5);
    D.ResultWord(v4);
    D.ResultWord(19);
    PC := 3147;
    D.Invoke(D.Target(7),2);
    Exit;
  B3147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3199); goto B3199 end else begin D.Step(3151); goto B3151 end;
  B3151:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(11);
    D.ResultWord(37);
    D.ResultWord(7);
    PC := 3165;
    D.Enter(23,v6);
    Exit;
  B3165:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 19;
    v5 := D.Pool()+417;
    D.ResultWord(v5);
    D.ResultWord(14);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v9) + (3));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 3195;
    D.Invoke(D.Target(5),4);
    Exit;
  B3195:
    D.Release(3);
    begin D.Step(3247); goto B3247 end;
  B3199:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(12);
    D.ResultWord(37);
    D.ResultWord(7);
    PC := 3213;
    D.Enter(23,v6);
    Exit;
  B3213:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (5));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 19;
    v6 := D.Pool()+421;
    D.ResultWord(v6);
    D.ResultWord(14);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(v8)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := LongInt(Int64(v10) + (5));
    D.Words[D.Check(Int64(v7)+0)] := v11;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 3245;
    D.Invoke(D.Target(5),4);
    Exit;
  B3245:
    D.Release(3);
    begin D.Step(3247); goto B3247 end;
  B3247:
    D.ResultWord(0);
    PC := 3251;
    D.Invoke(D.Target(7),27);
    Exit;
  B3251:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3252, B3284, B3318, B3342, B3366;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3252: goto B3252;
      3284: goto B3284;
      3318: goto B3318;
      3342: goto B3342;
      3366: goto B3366;
    else D.Trap('invalid continuation') end;
  B3252:
    D.Reserve(1);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 19;
    v5 := D.Pool()+425;
    D.ResultWord(v5);
    D.ResultWord(14);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v9) + (3));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 3284;
    D.Invoke(D.Target(5),4);
    Exit;
  B3284:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v4) + (5));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 19;
    v6 := D.Pool()+429;
    D.ResultWord(v6);
    D.ResultWord(14);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(v8)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := LongInt(Int64(v10) + (5));
    D.Words[D.Check(Int64(v7)+0)] := v11;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 3318;
    D.Invoke(D.Target(5),4);
    Exit;
  B3318:
    D.Release(3);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (10));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+0)] := 19;
    v5 := D.Pool()+433;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 3342;
    D.Invoke(D.Target(5),4);
    Exit;
  B3342:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (15));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+0)] := 19;
    v5 := D.Pool()+438;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 3366;
    D.Invoke(D.Target(5),4);
    Exit;
  B3366:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3369, B3394, B3402, B3403, B3419, B3427, B3429, B3439, B3441, B3444, B3448, B3456, B3458, B3464, B3465, B3471, B3474, B3477, B3488, B3494, B3512, B3523, B3529, B3542, B3544, B3559, B3560, B3564, B3566;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3369: goto B3369;
      3394: goto B3394;
      3402: goto B3402;
      3403: goto B3403;
      3419: goto B3419;
      3427: goto B3427;
      3429: goto B3429;
      3439: goto B3439;
      3441: goto B3441;
      3444: goto B3444;
      3448: goto B3448;
      3456: goto B3456;
      3458: goto B3458;
      3464: goto B3464;
      3465: goto B3465;
      3471: goto B3471;
      3474: goto B3474;
      3477: goto B3477;
      3488: goto B3488;
      3494: goto B3494;
      3512: goto B3512;
      3523: goto B3523;
      3529: goto B3529;
      3542: goto B3542;
      3544: goto B3544;
      3559: goto B3559;
      3560: goto B3560;
      3564: goto B3564;
      3566: goto B3566;
    else D.Trap('invalid continuation') end;
  B3369:
    D.Reserve(5);
    v1 := D.Pool()+461;
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v5) + (5));
    v7 := D.Pool()+443;
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    PC := 3394;
    D.Enter(27,D.Frame^);
    Exit;
  B3394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(10);
    D.ResultWord(25);
    PC := 3402;
    D.Enter(21,v2);
    Exit;
  B3402:
    PC := 3403;
    D.Enter(13,D.Frame^);
    Exit;
  B3403:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>127) then D.Trap('range');
    v7 := LongInt(Cardinal(v6) shl (3 and 31));
    v8 := LongInt(Int64(v3) + (v7));
    D.ForwardWords(v2,v8,8);
    PC := 3419;
    D.Enter(27,D.Frame^);
    Exit;
  B3419:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(10);
    D.ResultWord(25);
    PC := 3427;
    D.Enter(21,v2);
    Exit;
  B3427:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(3429); goto B3429 end;
  B3429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(10);
    D.ResultWord(25);
    D.ResultWord(v2);
    PC := 3439;
    D.Enter(22,v3);
    Exit;
  B3439:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3458); goto B3458 end else begin D.Step(3441); goto B3441 end;
  B3441:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3444;
    D.Enter(20,v1);
    Exit;
  B3444:
    D.ResultWord(2);
    PC := 3448;
    D.Invoke(D.Target(7),12);
    Exit;
  B3448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(10);
    D.ResultWord(25);
    PC := 3456;
    D.Enter(21,v2);
    Exit;
  B3456:
    begin D.Step(3429); goto B3429 end;
  B3458:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3465); goto B3465 end else begin D.Step(3464); goto B3464 end;
  B3464:
    D.ReturnFrame();
    Exit;
  B3465:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3560); goto B3560 end else begin D.Step(3471); goto B3471 end;
  B3471:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3474:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3477;
    D.Enter(26,D.Frame^);
    Exit;
  B3477:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Pool()+444;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(3512); goto B3512 end else begin D.Step(3488); goto B3488 end;
  B3488:
    v1 := D.Pool()+445;
    D.ResultWord(v1);
    D.ResultWord(59);
    PC := 3494;
    D.Enter(3,D.Frame^);
    Exit;
  B3494:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if (v7<0) or (v7>127) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (3 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := LongInt(Int64(v9) + (3));
    D.ForwardWords(v3,v10,2);
    begin D.Step(3512); goto B3512 end;
  B3512:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Pool()+460;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(3564); goto B3564 end else begin D.Step(3523); goto B3523 end;
  B3523:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    begin D.Step(3564); goto B3564 end;
  B3529:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>127) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v6);
    PC := 3542;
    D.Enter(24,v7);
    Exit;
  B3542:
    begin D.Step(3564); goto B3564 end;
  B3544:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>127) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.ForwardWords(v6,v8,8);
    PC := 3559;
    D.Enter(15,D.Frame^);
    Exit;
  B3559:
    D.ReturnFrame();
    Exit;
  B3560:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B3564:
    PC := 3566;
    D.Enter(27,D.Frame^);
    Exit;
  B3566:
    begin D.Step(3429); goto B3429 end;
  end;
  procedure Routine29;
  label B3568, B3608, B3625, B3630;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      3568: goto B3568;
      3608: goto B3608;
      3625: goto B3625;
      3630: goto B3630;
    else D.Trap('invalid continuation') end;
  B3568:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 15;
    v8 := D.Pool()+465;
    D.ResultWord(v8);
    D.ResultWord(4);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := LongInt(Cardinal(v11) shl (3 and 31));
    v14 := LongInt(Int64(v10) + (v13));
    v15 := LongInt(Int64(v14) + (3));
    D.Words[D.Check(Int64(v9)+0)] := v15;
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 3608;
    D.Invoke(D.Target(5),4);
    Exit;
  B3608:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (15);
    v3 := LongInt(Int64(4) + (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,4 and 31);
    v6 := LongInt(Int64(v5) * (9));
    v7 := LongInt(Int64(1) + (v6));
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 3625;
    D.Invoke(D.Target(7),8);
    Exit;
  B3625:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 3630;
    D.Invoke(D.Target(7),2);
    Exit;
  B3630:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3631, B3647, B3652, B3665, B3671, B3678, B3681, B3685, B3694, B3703;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3631: goto B3631;
      3647: goto B3647;
      3652: goto B3652;
      3665: goto B3665;
      3671: goto B3671;
      3678: goto B3678;
      3681: goto B3681;
      3685: goto B3685;
      3694: goto B3694;
      3703: goto B3703;
    else D.Trap('invalid continuation') end;
  B3631:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(3703); goto B3703 end else begin D.Step(3647); goto B3647 end;
  B3647:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3652;
    D.Invoke(D.Target(7),8);
    Exit;
  B3652:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(3694); goto B3694 end else begin D.Step(3665); goto B3665 end;
  B3665:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := KronosDivide(v1,9,kdMod);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3678); goto B3678 end else begin D.Step(3671); goto B3671 end;
  B3671:
    v1 := D.ExternalWord(D.Target(7),5);
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(3681); goto B3681 end;
  B3678:
    D.Words[D.Check(D.Frame^+10)] := 32;
    begin D.Step(3681); goto B3681 end;
  B3681:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 3685;
    D.Invoke(D.Target(7),1);
    Exit;
  B3685:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3665); goto B3665 end else begin D.Step(3694); goto B3694 end;
  B3694:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3647); goto B3647 end else begin D.Step(3703); goto B3703 end;
  B3703:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3704, B3714, B3724, B3743, B3750, B3757, B3764, B3772, B3781;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3704: goto B3704;
      3714: goto B3714;
      3724: goto B3724;
      3743: goto B3743;
      3750: goto B3750;
      3757: goto B3757;
      3764: goto B3764;
      3772: goto B3772;
      3781: goto B3781;
    else D.Trap('invalid continuation') end;
  B3704:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3714;
    D.Enter(30,v5);
    Exit;
  B3714:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(3781); goto B3781 end else begin D.Step(3724); goto B3724 end;
  B3724:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (15);
    v3 := LongInt(Int64(4) + (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := SarLongInt(v4,4 and 31);
    v6 := LongInt(Int64(v5) * (9));
    v7 := LongInt(Int64(1) + (v6));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := Ord(v8 >= v9);
    if v10=0 then begin D.Step(3772); goto B3772 end else begin D.Step(3743); goto B3743 end;
  B3743:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(3772); goto B3772 end else begin D.Step(3750); goto B3750 end;
  B3750:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(3772); goto B3772 end else begin D.Step(3757); goto B3757 end;
  B3757:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(3772); goto B3772 end else begin D.Step(3764); goto B3764 end;
  B3764:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3772;
    D.Enter(29,v4);
    Exit;
  B3772:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3724); goto B3724 end else begin D.Step(3781); goto B3781 end;
  B3781:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3782, B3813, B3836, B3843, B3864, B3868, B3889, B3891, B3913;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3782: goto B3782;
      3813: goto B3813;
      3836: goto B3836;
      3843: goto B3843;
      3864: goto B3864;
      3868: goto B3868;
      3889: goto B3889;
      3891: goto B3891;
      3913: goto B3913;
    else D.Trap('invalid continuation') end;
  B3782:
    D.Reserve(1);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 19;
    v5 := D.Pool()+467;
    D.ResultWord(v5);
    D.ResultWord(14);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(Int64(v6)+0)] := v9;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 3813;
    D.Invoke(D.Target(5),4);
    Exit;
  B3813:
    D.Release(3);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Int64(v3) + (5));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+0)] := 19;
    v5 := D.Pool()+471;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 3836;
    D.Invoke(D.Target(5),4);
    Exit;
  B3836:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    if v3=0 then begin D.Step(3868); goto B3868 end else begin D.Step(3843); goto B3843 end;
  B3843:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Int64(v3) + (5));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+0)] := 19;
    v5 := D.Pool()+475;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 3864;
    D.Invoke(D.Target(5),5);
    Exit;
  B3864:
    D.Release(2);
    begin D.Step(3891); goto B3891 end;
  B3868:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Int64(v3) + (5));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+0)] := 19;
    v5 := D.Pool()+476;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 3889;
    D.Invoke(D.Target(5),5);
    Exit;
  B3889:
    D.Release(2);
    begin D.Step(3891); goto B3891 end;
  B3891:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Int64(v3) + (10));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+0)] := 19;
    v5 := D.Pool()+477;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 3913;
    D.Invoke(D.Target(5),4);
    Exit;
  B3913:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3916, B3944, B3952, B3954, B3964, B3966, B3970, B3987, B3997, B3999, B4005, B4006, B4012, B4015, B4024, B4030, B4045, B4050, B4060, B4066, B4076, B4083, B4095, B4099, B4101;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3916: goto B3916;
      3944: goto B3944;
      3952: goto B3952;
      3954: goto B3954;
      3964: goto B3964;
      3966: goto B3966;
      3970: goto B3970;
      3987: goto B3987;
      3997: goto B3997;
      3999: goto B3999;
      4005: goto B4005;
      4006: goto B4006;
      4012: goto B4012;
      4015: goto B4015;
      4024: goto B4024;
      4030: goto B4030;
      4045: goto B4045;
      4050: goto B4050;
      4060: goto B4060;
      4066: goto B4066;
      4076: goto B4076;
      4083: goto B4083;
      4095: goto B4095;
      4099: goto B4099;
      4101: goto B4101;
    else D.Trap('invalid continuation') end;
  B3916:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+495;
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Reserve(15);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Global(6)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    if (v9<0) or (v9>127) then D.Trap('range');
    v10 := LongInt(Cardinal(v9) shl (3 and 31));
    v11 := LongInt(Int64(v8) + (v10));
    D.ForwardWords(v7,v11,8);
    PC := 3944;
    D.Enter(33,D.Frame^);
    Exit;
  B3944:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3952;
    D.Enter(21,v5);
    Exit;
  B3952:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(3954); goto B3954 end;
  B3954:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+9);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3964;
    D.Enter(22,v6);
    Exit;
  B3964:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3999); goto B3999 end else begin D.Step(3966); goto B3966 end;
  B3966:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    PC := 3970;
    D.Enter(20,v2);
    Exit;
  B3970:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 127;
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(10);
    D.ResultWord(20);
    D.ResultWord(7);
    D.ResultWord(35);
    PC := 3987;
    D.Enter(31,v3);
    Exit;
  B3987:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3997;
    D.Enter(21,v5);
    Exit;
  B3997:
    begin D.Step(3954); goto B3954 end;
  B3999:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4006); goto B4006 end else begin D.Step(4005); goto B4005 end;
  B4005:
    D.ReturnFrame();
    Exit;
  B4006:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4095); goto B4095 end else begin D.Step(4012); goto B4012 end;
  B4012:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4015:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4024;
    D.Invoke(D.Target(7),8);
    Exit;
  B4024:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 4030;
    D.Invoke(D.Target(7),2);
    Exit;
  B4030:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (12));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(7);
    PC := 4045;
    D.Enter(23,v8);
    Exit;
  B4045:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4099); goto B4099 end else begin D.Step(4050); goto B4050 end;
  B4050:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Pool()+482;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(4099); goto B4099 end else begin D.Step(4060); goto B4060 end;
  B4060:
    v1 := D.Pool()+483;
    D.ResultWord(v1);
    D.ResultWord(47);
    PC := 4066;
    D.Enter(3,D.Frame^);
    Exit;
  B4066:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v3) + (3));
    D.ForwardWords(v2,v4,2);
    begin D.Step(4099); goto B4099 end;
  B4076:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(4099); goto B4099 end;
  B4083:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v4,v5,8);
    D.ReturnFrame();
    Exit;
  B4095:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B4099:
    PC := 4101;
    D.Enter(33,D.Frame^);
    Exit;
  B4101:
    begin D.Step(3954); goto B3954 end;
  end;
  procedure Routine35;
  label B4103, B4110, B4127, B4129, B4138;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4103: goto B4103;
      4110: goto B4110;
      4127: goto B4127;
      4129: goto B4129;
      4138: goto B4138;
    else D.Trap('invalid continuation') end;
  B4103:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 127;
    begin D.Step(4110); goto B4110 end;
  B4110:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Pool()+498;
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(4129); goto B4129 end else begin D.Step(4127); goto B4127 end;
  B4127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4110); goto B4110 end else begin D.Step(4138); goto B4138 end;
  B4138:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B4141, B4155, B4170, B4174, B4183;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4141: goto B4141;
      4155: goto B4155;
      4170: goto B4170;
      4174: goto B4174;
      4183: goto B4183;
    else D.Trap('invalid continuation') end;
  B4141:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 127;
    begin D.Step(4155); goto B4155 end;
  B4155:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(4174); goto B4174 end else begin D.Step(4170); goto B4170 end;
  B4170:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B4174:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4155); goto B4155 end else begin D.Step(4183); goto B4183 end;
  B4183:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B4184, B4215, B4248, B4289, B4312, B4319, B4340, B4344, B4365, B4367, B4389, B4413;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      4184: goto B4184;
      4215: goto B4215;
      4248: goto B4248;
      4289: goto B4289;
      4312: goto B4312;
      4319: goto B4319;
      4340: goto B4340;
      4344: goto B4344;
      4365: goto B4365;
      4367: goto B4367;
      4389: goto B4389;
      4413: goto B4413;
    else D.Trap('invalid continuation') end;
  B4184:
    D.Reserve(1);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 19;
    v5 := D.Pool()+499;
    D.ResultWord(v5);
    D.ResultWord(14);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(Int64(v6)+0)] := v9;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 4215;
    D.Invoke(D.Target(5),4);
    Exit;
  B4215:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v4) + (5));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 19;
    v6 := D.Pool()+503;
    D.ResultWord(v6);
    D.ResultWord(14);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := LongInt(Int64(v9) + (5));
    D.Words[D.Check(Int64(v7)+0)] := v10;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 4248;
    D.Invoke(D.Target(5),4);
    Exit;
  B4248:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v4) + (10));
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 19;
    v6 := D.Pool()+507;
    D.ResultWord(v6);
    D.ResultWord(14);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Global(6)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    if (v11<0) or (v11>127) then D.Trap('range');
    v12 := LongInt(Cardinal(v11) shl (3 and 31));
    v13 := LongInt(Int64(v8) + (v12));
    v14 := LongInt(Int64(v13) + (3));
    D.Words[D.Check(Int64(v7)+0)] := v14;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 4289;
    D.Invoke(D.Target(5),4);
    Exit;
  B4289:
    D.Release(3);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Int64(v3) + (15));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+0)] := 19;
    v5 := D.Pool()+511;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 4312;
    D.Invoke(D.Target(5),4);
    Exit;
  B4312:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    if v3=0 then begin D.Step(4344); goto B4344 end else begin D.Step(4319); goto B4319 end;
  B4319:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Int64(v3) + (15));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+0)] := 19;
    v5 := D.Pool()+515;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 4340;
    D.Invoke(D.Target(5),5);
    Exit;
  B4340:
    D.Release(2);
    begin D.Step(4367); goto B4367 end;
  B4344:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Int64(v3) + (15));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+0)] := 19;
    v5 := D.Pool()+516;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 4365;
    D.Invoke(D.Target(5),5);
    Exit;
  B4365:
    D.Release(2);
    begin D.Step(4367); goto B4367 end;
  B4367:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Check(Int64(v3)+20);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+0)] := 19;
    v5 := D.Pool()+517;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 4389;
    D.Invoke(D.Target(5),4);
    Exit;
  B4389:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Check(Int64(v3)+25);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    D.Words[D.Check(Int64(v1)+0)] := 19;
    v5 := D.Pool()+522;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 4413;
    D.Invoke(D.Target(5),4);
    Exit;
  B4413:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B4416, B4448, B4456, B4458, B4468, B4470, B4474, B4491, B4501, B4503, B4510, B4517, B4520, B4531, B4542, B4546, B4563, B4569, B4580, B4586, B4597, B4614, B4625, B4630, B4641, B4649, B4651, B4660, B4668, B4702, B4717, B4725, B4731, B4733, B4739, B4744, B4755, B4759, B4761, B4767, B4773, B4775, B4813, B4818, B4823, B4833, B4839, B4841, B4848, B4861, B4863, B4877, B4881, B4883, B4886, B4896, B4913;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      4416: goto B4416;
      4448: goto B4448;
      4456: goto B4456;
      4458: goto B4458;
      4468: goto B4468;
      4470: goto B4470;
      4474: goto B4474;
      4491: goto B4491;
      4501: goto B4501;
      4503: goto B4503;
      4510: goto B4510;
      4517: goto B4517;
      4520: goto B4520;
      4531: goto B4531;
      4542: goto B4542;
      4546: goto B4546;
      4563: goto B4563;
      4569: goto B4569;
      4580: goto B4580;
      4586: goto B4586;
      4597: goto B4597;
      4614: goto B4614;
      4625: goto B4625;
      4630: goto B4630;
      4641: goto B4641;
      4649: goto B4649;
      4651: goto B4651;
      4660: goto B4660;
      4668: goto B4668;
      4702: goto B4702;
      4717: goto B4717;
      4725: goto B4725;
      4731: goto B4731;
      4733: goto B4733;
      4739: goto B4739;
      4744: goto B4744;
      4755: goto B4755;
      4759: goto B4759;
      4761: goto B4761;
      4767: goto B4767;
      4773: goto B4773;
      4775: goto B4775;
      4813: goto B4813;
      4818: goto B4818;
      4823: goto B4823;
      4833: goto B4833;
      4839: goto B4839;
      4841: goto B4841;
      4848: goto B4848;
      4861: goto B4861;
      4863: goto B4863;
      4877: goto B4877;
      4881: goto B4881;
      4883: goto B4883;
      4886: goto B4886;
      4896: goto B4896;
      4913: goto B4913;
    else D.Trap('invalid continuation') end;
  B4416:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+587;
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Reserve(30);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Global(5)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    if (v10<0) or (v10>127) then D.Trap('range');
    v11 := LongInt(Cardinal(v10) shl (3 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    D.ForwardWords(v8,v12,8);
    PC := 4448;
    D.Enter(37,D.Frame^);
    Exit;
  B4448:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4456;
    D.Enter(21,v5);
    Exit;
  B4456:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(4458); goto B4458 end;
  B4458:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+10);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4468;
    D.Enter(22,v6);
    Exit;
  B4468:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4503); goto B4503 end else begin D.Step(4470); goto B4470 end;
  B4470:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    PC := 4474;
    D.Enter(20,v2);
    Exit;
  B4474:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 127;
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(10);
    D.ResultWord(20);
    D.ResultWord(7);
    D.ResultWord(35);
    PC := 4491;
    D.Enter(31,v3);
    Exit;
  B4491:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4501;
    D.Enter(21,v5);
    Exit;
  B4501:
    begin D.Step(4458); goto B4458 end;
  B4503:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4886); goto B4886 end else begin D.Step(4510); goto B4510 end;
  B4510:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((v1>=0) and (v1<=5));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4877); goto B4877 end else begin D.Step(4517); goto B4517 end;
  B4517:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4520:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 4531;
    D.Invoke(D.Target(7),8);
    Exit;
  B4531:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>5) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*5);
    D.ResultWord(v3);
    D.ResultWord(19);
    PC := 4542;
    D.Invoke(D.Target(7),2);
    Exit;
  B4542:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4597); goto B4597 end else begin D.Step(4546); goto B4546 end;
  B4546:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (12));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(7);
    PC := 4563;
    D.Enter(23,v10);
    Exit;
  B4563:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4881); goto B4881 end else begin D.Step(4569); goto B4569 end;
  B4569:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Pool()+527;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(4881); goto B4881 end else begin D.Step(4580); goto B4580 end;
  B4580:
    v1 := D.Pool()+528;
    D.ResultWord(v1);
    D.ResultWord(46);
    PC := 4586;
    D.Enter(3,D.Frame^);
    Exit;
  B4586:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (3));
    D.ForwardWords(v2,v4,2);
    begin D.Step(4881); goto B4881 end;
  B4597:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (12));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(7);
    PC := 4614;
    D.Enter(23,v10);
    Exit;
  B4614:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Pool()+540;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(4881); goto B4881 end else begin D.Step(4625); goto B4625 end;
  B4625:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    PC := 4630;
    D.Enter(37,D.Frame^);
    Exit;
  B4630:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4641;
    D.Invoke(D.Target(7),8);
    Exit;
  B4641:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (15));
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 4649;
    D.Invoke(D.Target(7),2);
    Exit;
  B4649:
    begin D.Step(4881); goto B4881 end;
  B4651:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4660;
    D.Invoke(D.Target(7),8);
    Exit;
  B4660:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (10));
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 4668;
    D.Invoke(D.Target(7),2);
    Exit;
  B4668:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 7;
    v4 := D.Pool()+541;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Global(6)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    if (v8<0) or (v8>127) then D.Trap('range');
    v9 := LongInt(Cardinal(v8) shl (3 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    v11 := LongInt(Int64(v10) + (3));
    D.Words[D.Check(Int64(v5)+0)] := v11;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 4702;
    D.Invoke(D.Target(5),4);
    Exit;
  B4702:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (12));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(7);
    PC := 4717;
    D.Enter(23,v7);
    Exit;
  B4717:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+542;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4733); goto B4733 end else begin D.Step(4725); goto B4725 end;
  B4725:
    v1 := D.Pool()+543;
    D.ResultWord(v1);
    D.ResultWord(30);
    PC := 4731;
    D.Enter(3,D.Frame^);
    Exit;
  B4731:
    begin D.Step(4881); goto B4881 end;
  B4733:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    PC := 4739;
    D.Enter(36,D.Frame^);
    Exit;
  B4739:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4813); goto B4813 end else begin D.Step(4744); goto B4744 end;
  B4744:
    v1 := D.Pool()+551;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4755;
    D.Enter(4,D.Frame^);
    Exit;
  B4755:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(4881); goto B4881 end else begin D.Step(4759); goto B4759 end;
  B4759:
    PC := 4761;
    D.Enter(35,D.Frame^);
    Exit;
  B4761:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4775); goto B4775 end else begin D.Step(4767); goto B4767 end;
  B4767:
    v1 := D.Pool()+559;
    D.ResultWord(v1);
    D.ResultWord(58);
    PC := 4773;
    D.Enter(3,D.Frame^);
    Exit;
  B4773:
    begin D.Step(4881); goto B4881 end;
  B4775:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ForwardWords(v5,v6,2);
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    if (v8<0) or (v8>127) then D.Trap('range');
    v9 := LongInt(Cardinal(v8) shl (3 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(Int64(v10)+2)] := 0;
    v11 := D.Words[D.Global(6)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    if (v12<0) or (v12>127) then D.Trap('range');
    v13 := LongInt(Cardinal(v12) shl (3 and 31));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v14)+1)] := v15;
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v16)+1)] := v17;
    begin D.Step(4881); goto B4881 end;
  B4813:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(4881); goto B4881 end;
  B4818:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4841); goto B4841 end else begin D.Step(4823); goto B4823 end;
  B4823:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Pool()+574;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(4841); goto B4841 end else begin D.Step(4833); goto B4833 end;
  B4833:
    v1 := D.Pool()+575;
    D.ResultWord(v1);
    D.ResultWord(43);
    PC := 4839;
    D.Enter(3,D.Frame^);
    Exit;
  B4839:
    begin D.Step(4881); goto B4881 end;
  B4841:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(4881); goto B4881 end;
  B4848:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>127) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    D.ResultWord(v5);
    PC := 4861;
    D.Enter(24,v7);
    Exit;
  B4861:
    begin D.Step(4881); goto B4881 end;
  B4863:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>127) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v5,v6,8);
    begin D.Step(4886); goto B4886 end;
  B4877:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B4881:
    PC := 4883;
    D.Enter(37,D.Frame^);
    Exit;
  B4883:
    begin D.Step(4458); goto B4458 end;
  B4886:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Pool()+586;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(4913); goto B4913 end else begin D.Step(4896); goto B4896 end;
  B4896:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>127) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 4913;
    D.Invoke(D.Target(10),3);
    Exit;
  B4913:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B4914, B4927, B4936, B4942, B4951, B4953, B4957, B4963, B4967, B4972, B4981, B4984, B4988, B5004, B5008, B5014, B5015, B5018, B5025, B5041, B5045, B5052, B5068, B5070, B5074, B5076, B5082, B5093, B5099, B5110, B5116, B5127, B5133, B5145;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4914: goto B4914;
      4927: goto B4927;
      4936: goto B4936;
      4942: goto B4942;
      4951: goto B4951;
      4953: goto B4953;
      4957: goto B4957;
      4963: goto B4963;
      4967: goto B4967;
      4972: goto B4972;
      4981: goto B4981;
      4984: goto B4984;
      4988: goto B4988;
      5004: goto B5004;
      5008: goto B5008;
      5014: goto B5014;
      5015: goto B5015;
      5018: goto B5018;
      5025: goto B5025;
      5041: goto B5041;
      5045: goto B5045;
      5052: goto B5052;
      5068: goto B5068;
      5070: goto B5070;
      5074: goto B5074;
      5076: goto B5076;
      5082: goto B5082;
      5093: goto B5093;
      5099: goto B5099;
      5110: goto B5110;
      5116: goto B5116;
      5127: goto B5127;
      5133: goto B5133;
      5145: goto B5145;
    else D.Trap('invalid continuation') end;
  B4914:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+593;
    D.Words[D.Check(D.Frame^+10)] := v4;
    D.ResultWord(0);
    PC := 4927;
    D.Invoke(D.Target(7),28);
    Exit;
  B4927:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4951); goto B4951 end else begin D.Step(4936); goto B4936 end;
  B4936:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4942;
    D.Enter(29,v4);
    Exit;
  B4942:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4936); goto B4936 end else begin D.Step(4951); goto B4951 end;
  B4951:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(4953); goto B4953 end;
  B4953:
    D.ResultWord(1);
    PC := 4957;
    D.Invoke(D.Target(7),28);
    Exit;
  B4957:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4963;
    D.Enter(29,v4);
    Exit;
  B4963:
    D.ResultWord(0);
    PC := 4967;
    D.Invoke(D.Target(7),28);
    Exit;
  B4967:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 4972;
    D.Invoke(D.Target(8),1);
    Exit;
  B4972:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (10));
    v3 := Ord((v2>=0) and (v2<=134));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5145); goto B5145 end else begin D.Step(4981); goto B4981 end;
  B4981:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4984:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    PC := 4988;
    D.Enter(20,v2);
    Exit;
  B4988:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(10);
    D.ResultWord(20);
    D.ResultWord(7);
    D.ResultWord(35);
    PC := 5004;
    D.Enter(31,v4);
    Exit;
  B5004:
    D.Release(2);
    begin D.Step(4953); goto B4953 end;
  B5008:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5014;
    D.Enter(29,v4);
    Exit;
  B5014:
    D.ReturnFrame();
    Exit;
  B5015:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5045); goto B5045 end else begin D.Step(5018); goto B5018 end;
  B5018:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(25);
    PC := 5025;
    D.Enter(32,v2);
    Exit;
  B5025:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(10);
    D.ResultWord(25);
    D.ResultWord(5);
    D.ResultWord(21);
    PC := 5041;
    D.Enter(31,v4);
    Exit;
  B5041:
    D.Release(2);
    begin D.Step(5070); goto B5070 end;
  B5045:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(25);
    PC := 5052;
    D.Enter(34,v2);
    Exit;
  B5052:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(10);
    D.ResultWord(25);
    D.ResultWord(8);
    D.ResultWord(21);
    PC := 5068;
    D.Enter(31,v4);
    Exit;
  B5068:
    D.Release(2);
    begin D.Step(5070); goto B5070 end;
  B5070:
    D.ResultWord(0);
    PC := 5074;
    D.Invoke(D.Target(7),27);
    Exit;
  B5074:
    begin D.Step(4953); goto B4953 end;
  B5076:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5082;
    D.Enter(29,v4);
    Exit;
  B5082:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+128);
    v3 := LongInt(Int64(v2) - (1));
    v4 := v3 and (127);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(4953); goto B4953 end;
  B5093:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5099;
    D.Enter(29,v4);
    Exit;
  B5099:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+128);
    v3 := LongInt(Int64(v2) + (1));
    v4 := v3 and (127);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(4953); goto B4953 end;
  B5110:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5116;
    D.Enter(29,v4);
    Exit;
  B5116:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+128);
    v3 := D.Check(Int64(v2)+16);
    v4 := v3 and (127);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(4953); goto B4953 end;
  B5127:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5133;
    D.Enter(29,v4);
    Exit;
  B5133:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+128);
    v3 := LongInt(Int64(v2) - (16));
    v4 := v3 and (127);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(4953); goto B4953 end;
  B5145:
    v1 := D.Argument();
    begin D.Step(4953); goto B4953 end;
  end;
  procedure Routine39;
  label B5148, B5159, B5178, B5231, B5237, B5298, B5304, B5309, B5316, B5322, B5329, B5335, B5342, B5348, B5355, B5359, B5368, B5380, B5389, B5394, B5411, B5415, B5436, B5445, B5452, B5458, B5467, B5472, B5491, B5495, B5521, B5552, B5558, B5562, B5590, B5626, B5632;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      5148: goto B5148;
      5159: goto B5159;
      5178: goto B5178;
      5231: goto B5231;
      5237: goto B5237;
      5298: goto B5298;
      5304: goto B5304;
      5309: goto B5309;
      5316: goto B5316;
      5322: goto B5322;
      5329: goto B5329;
      5335: goto B5335;
      5342: goto B5342;
      5348: goto B5348;
      5355: goto B5355;
      5359: goto B5359;
      5368: goto B5368;
      5380: goto B5380;
      5389: goto B5389;
      5394: goto B5394;
      5411: goto B5411;
      5415: goto B5415;
      5436: goto B5436;
      5445: goto B5445;
      5452: goto B5452;
      5458: goto B5458;
      5467: goto B5467;
      5472: goto B5472;
      5491: goto B5491;
      5495: goto B5495;
      5521: goto B5521;
      5552: goto B5552;
      5558: goto B5558;
      5562: goto B5562;
      5590: goto B5590;
      5626: goto B5626;
      5632: goto B5632;
    else D.Trap('invalid continuation') end;
  B5148:
    D.Reserve(3);
    v1 := D.Reserve(21);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 49;
    begin D.Step(5159); goto B5159 end;
  B5159:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>83) then D.Trap('range');
    v3 := D.ExternalWord(D.Target(7),5);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(5159); goto B5159 end else begin D.Step(5178); goto B5178 end;
  B5178:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(7),5);
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Bytes[D.ByteIndex(v3,1)];
    D.Bytes[D.ByteIndex(v1,16)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.ExternalWord(D.Target(7),5);
    v7 := LongInt(Int64(v6) + (5));
    v8 := D.Bytes[D.ByteIndex(v7,1)];
    D.Bytes[D.ByteIndex(v5,32)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.ExternalWord(D.Target(7),5);
    v11 := LongInt(Int64(v10) + (5));
    v12 := D.Bytes[D.ByteIndex(v11,0)];
    D.Bytes[D.ByteIndex(v9,0)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.ExternalWord(D.Target(7),5);
    v15 := LongInt(Int64(v14) + (5));
    v16 := D.Bytes[D.ByteIndex(v15,2)];
    D.Bytes[D.ByteIndex(v13,48)] := Byte(v16);
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v17,49)] := Byte(0);
    D.ResultWord(0);
    D.ResultWord(11);
    PC := 5231;
    D.Invoke(D.Target(7),8);
    Exit;
  B5231:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(83);
    PC := 5237;
    D.Invoke(D.Target(7),2);
    Exit;
  B5237:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(7),5);
    v3 := LongInt(Int64(v2) + (5));
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Bytes[D.ByteIndex(v4,1)];
    D.Bytes[D.ByteIndex(v1,16)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.ExternalWord(D.Target(7),5);
    v8 := LongInt(Int64(v7) + (5));
    v9 := LongInt(Int64(v8) + (2));
    v10 := D.Bytes[D.ByteIndex(v9,1)];
    D.Bytes[D.ByteIndex(v6,32)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.ExternalWord(D.Target(7),5);
    v13 := LongInt(Int64(v12) + (5));
    v14 := LongInt(Int64(v13) + (2));
    v15 := D.Bytes[D.ByteIndex(v14,0)];
    D.Bytes[D.ByteIndex(v11,0)] := Byte(v15);
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.ExternalWord(D.Target(7),5);
    v18 := LongInt(Int64(v17) + (5));
    v19 := LongInt(Int64(v18) + (2));
    v20 := D.Bytes[D.ByteIndex(v19,2)];
    D.Bytes[D.ByteIndex(v16,48)] := Byte(v20);
    v21 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v21,49)] := Byte(0);
    D.ResultWord(2);
    D.ResultWord(11);
    PC := 5298;
    D.Invoke(D.Target(7),8);
    Exit;
  B5298:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(83);
    PC := 5304;
    D.Invoke(D.Target(7),2);
    Exit;
  B5304:
    D.ResultWord(1);
    D.ResultWord(11);
    PC := 5309;
    D.Invoke(D.Target(7),8);
    Exit;
  B5309:
    v1 := D.ExternalWord(D.Target(7),5);
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 5316;
    D.Invoke(D.Target(7),1);
    Exit;
  B5316:
    D.ResultWord(1);
    D.ResultWord(27);
    PC := 5322;
    D.Invoke(D.Target(7),8);
    Exit;
  B5322:
    v1 := D.ExternalWord(D.Target(7),5);
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 5329;
    D.Invoke(D.Target(7),1);
    Exit;
  B5329:
    D.ResultWord(1);
    D.ResultWord(43);
    PC := 5335;
    D.Invoke(D.Target(7),8);
    Exit;
  B5335:
    v1 := D.ExternalWord(D.Target(7),5);
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 5342;
    D.Invoke(D.Target(7),1);
    Exit;
  B5342:
    D.ResultWord(1);
    D.ResultWord(59);
    PC := 5348;
    D.Invoke(D.Target(7),8);
    Exit;
  B5348:
    v1 := D.ExternalWord(D.Target(7),5);
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 5355;
    D.Invoke(D.Target(7),1);
    Exit;
  B5355:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(5359); goto B5359 end;
  B5359:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (4 and 31));
    v3 := LongInt(Int64(12) + (v2));
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 5368;
    D.Invoke(D.Target(7),8);
    Exit;
  B5368:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    D.ResultWord(15);
    PC := 5380;
    D.Invoke(D.Target(7),2);
    Exit;
  B5380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5359); goto B5359 end else begin D.Step(5389); goto B5389 end;
  B5389:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 83;
    begin D.Step(5394); goto B5394 end;
  B5394:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>83) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(5394); goto B5394 end else begin D.Step(5411); goto B5411 end;
  B5411:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 8;
    begin D.Step(5415); goto B5415 end;
  B5415:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) * (9));
    if (v3<0) or (v3>83) then D.Trap('range');
    v4 := D.ExternalWord(D.Target(7),5);
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(5415); goto B5415 end else begin D.Step(5436); goto B5436 end;
  B5436:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,80)] := Byte(0);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 15;
    begin D.Step(5445); goto B5445 end;
  B5445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(4) + (v1));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5452;
    D.Invoke(D.Target(7),8);
    Exit;
  B5452:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(83);
    PC := 5458;
    D.Invoke(D.Target(7),2);
    Exit;
  B5458:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5445); goto B5445 end else begin D.Step(5467); goto B5467 end;
  B5467:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 71;
    begin D.Step(5472); goto B5472 end;
  B5472:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>83) then D.Trap('range');
    v3 := D.ExternalWord(D.Target(7),5);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(5472); goto B5472 end else begin D.Step(5491); goto B5491 end;
  B5491:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 6;
    begin D.Step(5495); goto B5495 end;
  B5495:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Int64(v3) * (9));
    if (v4<0) or (v4>83) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(7),5);
    v6 := LongInt(Int64(v5) + (5));
    v7 := D.Bytes[D.ByteIndex(v6,1)];
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(5495); goto B5495 end else begin D.Step(5521); goto B5521 end;
  B5521:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(7),5);
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.ExternalWord(D.Target(7),5);
    v7 := LongInt(Int64(v6) + (5));
    v8 := D.Bytes[D.ByteIndex(v7,2)];
    D.Bytes[D.ByteIndex(v5,72)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v9,80)] := Byte(0);
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 5552;
    D.Invoke(D.Target(7),8);
    Exit;
  B5552:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(83);
    PC := 5558;
    D.Invoke(D.Target(7),2);
    Exit;
  B5558:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 6;
    begin D.Step(5562); goto B5562 end;
  B5562:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := LongInt(Int64(v3) * (9));
    if (v4<0) or (v4>83) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(7),5);
    v6 := LongInt(Int64(v5) + (5));
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Bytes[D.ByteIndex(v7,1)];
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(5562); goto B5562 end else begin D.Step(5590); goto B5590 end;
  B5590:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(7),5);
    v3 := LongInt(Int64(v2) + (5));
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.ExternalWord(D.Target(7),5);
    v8 := LongInt(Int64(v7) + (5));
    v9 := LongInt(Int64(v8) + (2));
    v10 := D.Bytes[D.ByteIndex(v9,2)];
    D.Bytes[D.ByteIndex(v6,72)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v11,80)] := Byte(0);
    D.ResultWord(20);
    D.ResultWord(0);
    PC := 5626;
    D.Invoke(D.Target(7),8);
    Exit;
  B5626:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(83);
    PC := 5632;
    D.Invoke(D.Target(7),2);
    Exit;
  B5632:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B5633, B5666, B5669, B5673, B5677, B5686, B5697, B5701, B5706, B5715, B5718, B5721, B5729, B5731, B5740, B5751, B5759, B5768, B5779, B5787, B5792, B5793, B5795, B5799, B5805, B5807, B5812, B5818, B5820, B5823, B5825, B5828, B5832;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5633: goto B5633;
      5666: goto B5666;
      5669: goto B5669;
      5673: goto B5673;
      5677: goto B5677;
      5686: goto B5686;
      5697: goto B5697;
      5701: goto B5701;
      5706: goto B5706;
      5715: goto B5715;
      5718: goto B5718;
      5721: goto B5721;
      5729: goto B5729;
      5731: goto B5731;
      5740: goto B5740;
      5751: goto B5751;
      5759: goto B5759;
      5768: goto B5768;
      5779: goto B5779;
      5787: goto B5787;
      5792: goto B5792;
      5793: goto B5793;
      5795: goto B5795;
      5799: goto B5799;
      5805: goto B5805;
      5807: goto B5807;
      5812: goto B5812;
      5818: goto B5818;
      5820: goto B5820;
      5823: goto B5823;
      5825: goto B5825;
      5828: goto B5828;
      5832: goto B5832;
    else D.Trap('invalid continuation') end;
  B5633:
    D.Reserve(4);
    v1 := D.Pool()+740;
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+728;
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := D.Pool()+732;
    D.ForwardWords(v6,v7,4);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (8));
    v10 := D.Pool()+736;
    D.ForwardWords(v9,v10,4);
    PC := 5666;
    D.Enter(39,D.Frame^);
    Exit;
  B5666:
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 5669;
    D.Enter(13,D.Frame^);
    Exit;
  B5669:
    D.ResultWord(0);
    PC := 5673;
    D.Invoke(D.Target(7),27);
    Exit;
  B5673:
    D.ResultWord(1);
    PC := 5677;
    D.Invoke(D.Target(7),28);
    Exit;
  B5677:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (4 and 31));
    v3 := LongInt(Int64(12) + (v2));
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 5686;
    D.Invoke(D.Target(7),8);
    Exit;
  B5686:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>2) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5697;
    D.Invoke(D.Target(7),2);
    Exit;
  B5697:
    D.ResultWord(0);
    PC := 5701;
    D.Invoke(D.Target(7),28);
    Exit;
  B5701:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5706;
    D.Invoke(D.Target(8),1);
    Exit;
  B5706:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (10));
    v3 := Ord((v2>=0) and (v2<=134));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5825); goto B5825 end else begin D.Step(5715); goto B5715 end;
  B5715:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5718:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5721;
    D.Enter(20,v1);
    Exit;
  B5721:
    D.ResultWord(10);
    D.ResultWord(20);
    D.ResultWord(7);
    D.ResultWord(35);
    PC := 5729;
    D.Enter(30,D.Frame^);
    Exit;
  B5729:
    begin D.Step(5673); goto B5673 end;
  B5731:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (4 and 31));
    v3 := LongInt(Int64(12) + (v2));
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 5740;
    D.Invoke(D.Target(7),8);
    Exit;
  B5740:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>2) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5751;
    D.Invoke(D.Target(7),2);
    Exit;
  B5751:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := KronosDivide(v2,3,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(5673); goto B5673 end;
  B5759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (4 and 31));
    v3 := LongInt(Int64(12) + (v2));
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 5768;
    D.Invoke(D.Target(7),8);
    Exit;
  B5768:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>2) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 5779;
    D.Invoke(D.Target(7),2);
    Exit;
  B5779:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := KronosDivide(v2,3,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(5673); goto B5673 end;
  B5787:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(5795); goto B5795 end else begin D.Step(5792); goto B5792 end;
  B5792:
    PC := 5793;
    D.Enter(15,D.Frame^);
    Exit;
  B5793:
    begin D.Step(5828); goto B5828 end;
  B5795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5807); goto B5807 end else begin D.Step(5799); goto B5799 end;
  B5799:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(0);
    PC := 5805;
    D.Enter(38,D.Frame^);
    Exit;
  B5805:
    begin D.Step(5673); goto B5673 end;
  B5807:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(5820); goto B5820 end else begin D.Step(5812); goto B5812 end;
  B5812:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(1);
    PC := 5818;
    D.Enter(38,D.Frame^);
    Exit;
  B5818:
    begin D.Step(5673); goto B5673 end;
  B5820:
    D.Trap('TRAP 72');
    Exit;
  B5823:
    begin D.Step(5673); goto B5673 end;
  B5825:
    v1 := D.Argument();
    begin D.Step(5673); goto B5673 end;
  B5828:
    D.ResultWord(1);
    PC := 5832;
    D.Invoke(D.Target(7),27);
    Exit;
  B5832:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B5833, B5851, B5858, B5864, B5869, B5871, B5875, B5879, B5884, B5886, B5888, B5898, B5903, B5910, B5916, B5918, B5921, B5923, B5926, B5932, B5934, B5935, B5941, B5946, B5950, B5955, B5960, B5962, B5963, B5965;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5833: goto B5833;
      5851: goto B5851;
      5858: goto B5858;
      5864: goto B5864;
      5869: goto B5869;
      5871: goto B5871;
      5875: goto B5875;
      5879: goto B5879;
      5884: goto B5884;
      5886: goto B5886;
      5888: goto B5888;
      5898: goto B5898;
      5903: goto B5903;
      5910: goto B5910;
      5916: goto B5916;
      5918: goto B5918;
      5921: goto B5921;
      5923: goto B5923;
      5926: goto B5926;
      5932: goto B5932;
      5934: goto B5934;
      5935: goto B5935;
      5941: goto B5941;
      5946: goto B5946;
      5950: goto B5950;
      5955: goto B5955;
      5960: goto B5960;
      5962: goto B5962;
      5963: goto B5963;
      5965: goto B5965;
    else D.Trap('invalid continuation') end;
  B5833:
    D.Reserve(4);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Pool()+875;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5851;
    D.Invoke(D.Target(7),5);
    Exit;
  B5851:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 5858;
    D.Enter(18,D.Frame^);
    Exit;
  B5858:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5864;
    D.Invoke(D.Target(1),5);
    Exit;
  B5864:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5871); goto B5871 end else begin D.Step(5869); goto B5869 end;
  B5869:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(5871); goto B5871 end;
  B5871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(5886); goto B5886 end else begin D.Step(5875); goto B5875 end;
  B5875:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5879;
    D.Invoke(D.Target(1),1);
    Exit;
  B5879:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5886); goto B5886 end else begin D.Step(5884); goto B5884 end;
  B5884:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(5886); goto B5886 end;
  B5886:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(5888); goto B5888 end;
  B5888:
    v1 := D.Pool()+879;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5898;
    D.Invoke(D.Target(7),5);
    Exit;
  B5898:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 5903;
    D.Enter(18,D.Frame^);
    Exit;
  B5903:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(5916); goto B5916 end end else begin D.Step(5910); goto B5910 end;
  B5910:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (5));
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 = v5);
    D.ResultWord(v6);
    begin D.Step(5916); goto B5916 end;
  B5916:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5921); goto B5921 end end else begin D.Step(5918); goto B5918 end;
  B5918:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 3);
    D.ResultWord(v2);
    begin D.Step(5921); goto B5921 end;
  B5921:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5888); goto B5888 end else begin D.Step(5923); goto B5923 end;
  B5923:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5932); goto B5932 end end else begin D.Step(5926); goto B5926 end;
  B5926:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (5));
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    D.ResultWord(v6);
    begin D.Step(5932); goto B5932 end;
  B5932:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5935); goto B5935 end else begin D.Step(5934); goto B5934 end;
  B5934:
    D.ReturnFrame();
    Exit;
  B5935:
    v1 := D.Token(0,16);
    D.ResultWord(v1);
    PC := 5941;
    D.Invoke(D.Target(2),6);
    Exit;
  B5941:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 5946;
    D.Invoke(D.Target(7),8);
    Exit;
  B5946:
    D.ResultWord(0);
    PC := 5950;
    D.Invoke(D.Target(7),12);
    Exit;
  B5950:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5963); goto B5963 end else begin D.Step(5955); goto B5955 end;
  B5955:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5963); goto B5963 end else begin D.Step(5960); goto B5960 end;
  B5960:
    PC := 5962;
    D.Enter(28,D.Frame^);
    Exit;
  B5962:
    D.ReturnFrame();
    Exit;
  B5963:
    PC := 5965;
    D.Enter(25,D.Frame^);
    Exit;
  B5965:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B5966, B5985, B5993, B5998, B5999, B6004, B6010, B6015, B6043;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5966: goto B5966;
      5985: goto B5985;
      5993: goto B5993;
      5998: goto B5998;
      5999: goto B5999;
      6004: goto B6004;
      6010: goto B6010;
      6015: goto B6015;
      6043: goto B6043;
    else D.Trap('invalid continuation') end;
  B5966:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+2;
    v3 := D.Pool()+883;
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 5985;
    D.Invoke(D.Target(3),2);
    Exit;
  B5985:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5999); goto B5999 end else begin D.Step(5993); goto B5993 end;
  B5993:
    v1 := D.Pool()+884;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 5998;
    D.Enter(12,D.Frame^);
    Exit;
  B5998:
    D.ReturnFrame();
    Exit;
  B5999:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 6004;
    D.Invoke(D.Target(3),3);
    Exit;
  B6004:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6015); goto B6015 end else begin D.Step(6010); goto B6010 end;
  B6010:
    v1 := D.Pool()+886;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 6015;
    D.Enter(12,D.Frame^);
    Exit;
  B6015:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Pool()+888;
    D.ForwardWords(v2,v3,2);
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Pool()+890;
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) + (5));
    D.Words[D.Check(Int64(v9)+0)] := 88;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+2)] := 1;
    v1 := D.Reserve(2);
    D.Words[D.Check(v1)] := $6C656873;
    D.Words[D.Check(v1+1)] := Ord('l');
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(v2)] := v1;
    D.Words[D.Check(v2+1)] := 5;
    PC := 6043;
    D.Enter(15,D.Frame^);
    Exit;
  B6043:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B6044, B6081, B6150;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      6044: goto B6044;
      6081: goto B6081;
      6150: goto B6150;
    else D.Trap('invalid continuation') end;
  B6044:
    D.Reserve(3);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (3));
    v5 := D.Pool()+891;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (5));
    v9 := D.Pool()+892;
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+2)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 127;
    begin D.Step(6081); goto B6081 end;
  B6081:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v4,v5,8);
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>127) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (3 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Global(6)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    if (v12<0) or (v12>127) then D.Trap('range');
    v13 := LongInt(Cardinal(v12) shl (3 and 31));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v14,v15,8);
    v16 := D.Words[D.Global(6)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    if (v17<0) or (v17>127) then D.Trap('range');
    v18 := LongInt(Cardinal(v17) shl (3 and 31));
    v19 := LongInt(Int64(v16) + (v18));
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v19)+1)] := v20;
    v21 := D.Words[D.Global(7)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    if (v22<0) or (v22>127) then D.Trap('range');
    v23 := LongInt(Int64(v22) + (v22));
    v24 := LongInt(Int64(v21) + (v23));
    v25 := LongInt(Int64(v24) + (1));
    v26 := -(1);
    D.Words[D.Check(Int64(v25)+0)] := v26;
    D.Words[D.Check(Int64(v24)+0)] := 2147483520;
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := LongInt(Int64(v27) + (1));
    D.Words[D.Check(D.Frame^+4)] := v28;
    v29 := D.Words[D.Check(D.Frame^+6)];
    v30 := Ord(v28 > v29);
    if v30=0 then begin D.Step(6081); goto B6081 end else begin D.Step(6150); goto B6150 end;
  B6150:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B6151, B6158, B6165, B6167, B6168, B6171, B6178, B6180, B6181, B6184, B6191, B6193, B6195, B6198, B6200;
  var v1: LongInt;
  begin
    case PC of
      6151: goto B6151;
      6158: goto B6158;
      6165: goto B6165;
      6167: goto B6167;
      6168: goto B6168;
      6171: goto B6171;
      6178: goto B6178;
      6180: goto B6180;
      6181: goto B6181;
      6184: goto B6184;
      6191: goto B6191;
      6193: goto B6193;
      6195: goto B6195;
      6198: goto B6198;
      6200: goto B6200;
    else D.Trap('invalid continuation') end;
  B6151:
    D.Words[D.Global(2)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(3)] := v1;
    PC := 6158;
    D.Enter(41,D.Frame^);
    Exit;
  B6158:
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 6165;
    D.Invoke(D.Target(4),3);
    Exit;
  B6165:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6171); goto B6171 end else begin D.Step(6167); goto B6167 end;
  B6167:
    PC := 6168;
    D.Enter(2,D.Frame^);
    Exit;
  B6168:
    D.Finished^ := True;
    Exit;
  B6171:
    D.ResultWord(45);
    D.ResultWord(105);
    PC := 6178;
    D.Invoke(D.Target(4),3);
    Exit;
  B6178:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6184); goto B6184 end else begin D.Step(6180); goto B6180 end;
  B6180:
    PC := 6181;
    D.Enter(14,D.Frame^);
    Exit;
  B6181:
    D.Finished^ := True;
    Exit;
  B6184:
    D.ResultWord(43);
    D.ResultWord(99);
    PC := 6191;
    D.Invoke(D.Target(4),3);
    Exit;
  B6191:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6198); goto B6198 end else begin D.Step(6193); goto B6193 end;
  B6193:
    PC := 6195;
    D.Enter(40,D.Frame^);
    Exit;
  B6195:
    D.Finished^ := True;
    Exit;
  B6198:
    PC := 6200;
    D.Enter(17,D.Frame^);
    Exit;
  B6200:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    168..175: Routine1;
    176..201: Routine2;
    202..230: Routine3;
    231..268: Routine4;
    269..301: Routine6;
    302..333: Routine7;
    334..441: Routine8;
    442..572: Routine9;
    575..964: Routine10;
    965..1000: Routine11;
    1001..1094: Routine5;
    1095..1131: Routine12;
    1134..1370: Routine13;
    1371..1509: Routine14;
    1510..1935: Routine15;
    1936..1966: Routine16;
    1967..2027: Routine18;
    2034..2288: Routine19;
    2289..2401: Routine20;
    2402..2455: Routine21;
    2456..2597: Routine22;
    2599..2912: Routine23;
    2913..3119: Routine24;
    3120..3251: Routine26;
    3252..3366: Routine27;
    3369..3566: Routine25;
    3568..3630: Routine29;
    3631..3703: Routine30;
    3704..3781: Routine31;
    3782..3913: Routine33;
    3916..4101: Routine32;
    4103..4138: Routine35;
    4141..4183: Routine36;
    4184..4413: Routine37;
    4416..4913: Routine34;
    4914..5145: Routine38;
    5148..5632: Routine39;
    5633..5832: Routine28;
    5833..5965: Routine17;
    5966..6043: Routine40;
    6044..6150: Routine41;
    6151..6200: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

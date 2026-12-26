unit ExAot161_fschk;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/fschk.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init161(var Image: TCodeModule);
procedure Run161(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init161(var Image: TCodeModule);
  const DataBytes: array[0..3559] of Byte = (
    102,115,99,104,107,0,0,0,37,37,115,0,109,99,0,0,114,0,0,0,34,37,115,34,32,105,115,32,110,111,116,32,
    100,105,115,107,32,100,101,118,105,99,101,0,114,101,97,100,105,110,103,32,105,110,111,100,101,32,98,108,111,99,107,32,
    37,48,53,100,58,32,37,115,0,0,0,0,78,111,32,109,101,109,111,114,121,0,0,0,78,111,32,109,101,109,111,114,
    121,0,0,0,73,115,32,110,111,116,32,100,105,114,101,99,116,111,114,121,0,0,0,0,66,97,100,32,69,111,102,32,
    105,110,32,100,105,114,32,37,100,32,0,0,0,0,0,0,65,84,84,69,78,84,73,79,78,33,32,119,114,105,116,116,
    105,110,103,32,115,117,112,101,114,32,98,108,111,99,107,58,32,37,115,0,65,84,84,69,78,84,73,79,78,33,32,119,
    114,105,116,116,105,110,103,32,105,110,111,100,101,32,98,108,111,99,107,32,37,48,53,100,58,32,37,115,0,0,0,0,
    92,114,0,0,37,115,92,114,0,0,0,0,92,114,37,115,0,0,0,0,92,110,37,115,92,114,0,0,0,0,0,0,
    37,99,92,110,0,0,0,0,92,110,0,0,92,110,73,115,32,105,116,32,100,97,110,103,101,114,111,117,115,63,0,0,
    37,115,32,0,32,32,32,32,32,32,32,32,32,0,0,0,0,0,0,0,78,79,32,70,82,69,69,32,66,76,79,67,
    75,32,79,78,32,86,79,76,85,77,69,92,110,0,0,0,197,32,213,205,197,192,32,210,193,194,207,212,193,212,216,32,
    211,32,196,204,201,206,206,217,205,201,32,196,201,210,197,203,212,207,210,201,209,205,201,92,110,0,0,0,105,110,111,100,
    101,32,37,100,32,109,111,100,101,115,61,37,123,125,32,45,62,32,37,123,125,0,0,0,105,110,111,100,101,32,37,100,
    32,101,111,102,61,37,100,32,45,62,32,48,0,0,0,0,105,110,111,100,101,32,37,100,32,105,115,32,100,105,114,32,
    40,101,111,102,32,77,79,68,32,54,52,32,35,32,48,41,32,37,100,32,45,62,32,37,100,0,0,0,105,110,111,100,
    101,32,37,100,32,105,115,32,100,105,114,32,40,108,105,110,107,115,32,62,32,49,41,32,37,100,32,45,62,32,49,0,
    105,110,111,100,101,32,37,100,32,108,105,110,107,115,61,37,100,32,45,62,32,48,0,0,105,110,111,100,101,32,37,100,
    32,114,102,101,37,100,61,37,48,56,104,32,45,62,32,48,0,0,0,0,32,37,115,32,105,110,100,105,114,101,99,116,
    45,98,108,111,99,107,32,37,48,53,100,46,82,101,102,91,37,100,93,61,37,48,53,100,32,91,37,35,104,93,0,0,
    73,108,108,101,103,97,108,32,98,108,111,99,107,32,37,48,53,100,46,114,101,102,91,37,100,93,61,37,48,53,100,32,
    40,119,105,108,108,32,98,101,32,99,108,101,97,114,101,100,41,0,0,0,73,110,99,111,114,114,101,99,116,32,98,108,
    111,99,107,32,110,117,109,98,101,114,32,105,37,100,46,82,101,102,91,37,100,93,61,37,100,32,45,62,32,45,49,46,
    0,0,0,0,114,101,97,100,105,110,103,0,119,114,105,116,101,105,110,103,0,0,0,0,32,37,100,37,37,92,114,0,
    114,101,97,100,105,110,103,32,105,110,111,100,101,32,37,100,0,0,0,0,100,105,114,32,37,100,32,45,32,98,114,111,
    107,101,110,32,112,101,114,115,105,115,116,101,110,115,101,59,32,101,111,102,40,37,100,32,45,62,32,37,100,41,0,0,
    119,114,105,116,116,105,110,103,32,105,110,111,100,101,32,37,100,0,0,0,73,108,108,101,103,97,108,32,110,97,109,101,
    32,32,34,37,46,51,50,115,34,32,40,105,61,37,48,53,100,41,32,105,110,32,100,105,114,32,37,48,53,100,32,99,
    111,114,114,101,99,116,101,100,32,116,111,32,34,37,46,51,50,115,34,0,84,111,111,32,108,111,110,103,32,110,97,109,
    101,32,34,37,46,51,50,115,34,32,40,105,61,37,48,53,100,41,32,105,110,32,100,105,114,32,37,48,53,100,32,116,
    114,117,110,99,97,116,101,100,32,116,111,32,34,37,46,51,49,115,34,0,73,108,108,101,103,97,108,32,101,110,116,114,
    121,32,34,37,46,51,50,115,34,32,40,105,61,37,48,53,100,41,32,105,110,32,100,105,114,32,37,48,53,100,32,40,
    100,110,111,100,101,32,119,105,108,108,32,98,101,32,99,108,101,97,114,101,100,41,0,0,87,97,114,110,105,110,103,58,
    32,100,105,114,116,121,32,34,34,32,105,110,32,100,105,114,32,37,48,53,100,32,40,110,111,100,101,32,119,105,108,108,
    32,98,101,32,99,111,114,114,101,99,116,101,100,41,0,0,87,97,114,110,105,110,103,58,32,100,105,114,116,121,32,101,
    110,116,114,121,32,34,37,46,51,50,115,34,32,40,105,61,37,48,53,100,41,32,105,110,32,100,105,114,32,37,48,53,
    100,32,40,100,110,111,100,101,32,119,105,108,108,32,98,101,32,99,111,114,114,101,99,116,101,100,41,0,0,0,0,0,
    73,108,108,101,103,97,108,32,34,100,101,108,34,32,98,105,116,32,117,115,97,103,101,32,40,105,61,37,48,53,100,41,
    32,105,110,32,100,105,114,32,37,48,53,100,46,32,66,105,116,32,119,105,108,32,98,101,32,99,108,101,97,114,101,100,
    46,0,0,0,0,0,0,0,0,0,0,0,46,46,0,0,37,56,100,92,114,0,0,0,114,101,97,100,105,110,103,32,
    100,105,114,101,99,116,111,114,121,32,37,100,32,0,0,0,46,46,0,0,46,46,0,0,99,108,111,115,101,32,100,105,
    114,101,99,116,111,114,121,32,37,100,0,0,0,0,0,0,0,0,0,0,37,100,47,34,37,115,34,32,112,111,105,110,
    116,115,32,116,111,32,102,114,101,101,32,105,110,111,100,101,32,37,100,32,99,111,114,114,101,99,116,32,105,116,32,116,
    111,32,98,117,115,121,0,0,46,46,0,0,105,116,101,114,97,116,101,32,100,105,114,101,99,116,111,114,121,32,37,100,
    0,0,0,0,99,108,111,115,101,32,100,105,114,101,99,116,111,114,121,32,37,100,0,0,37,115,67,104,101,99,107,105,
    110,103,32,105,110,100,101,120,32,110,111,100,101,115,92,114,0,0,0,0,37,115,67,104,101,99,107,105,110,103,32,102,
    105,108,101,32,116,114,101,101,92,114,0,0,0,0,0,0,98,108,111,99,107,32,37,100,32,119,114,111,110,103,108,121,
    32,114,101,112,111,114,116,101,100,32,117,115,101,100,44,32,109,117,115,116,32,98,101,32,102,114,101,101,59,32,83,69,
    84,32,99,111,114,114,101,99,116,101,100,0,98,108,111,99,107,32,37,100,32,119,114,111,110,103,108,121,32,114,101,112,
    111,114,116,101,100,32,102,114,101,101,44,32,109,117,115,116,32,98,101,32,98,117,115,121,59,32,83,69,84,32,99,111,
    114,114,101,99,116,101,100,0,95,18,0,0,39,18,0,0,65,18,0,0,95,18,0,0,82,101,102,46,0,0,0,0,
    0,0,0,0,68,117,112,108,105,99,97,116,101,32,98,108,111,99,107,32,37,115,37,48,53,100,32,105,110,32,102,105,
    108,101,32,37,48,53,100,32,40,119,105,108,108,32,98,101,32,114,101,97,108,108,111,99,97,116,101,100,32,97,110,100,
    32,99,111,112,105,101,100,41,0,0,0,0,114,101,97,100,105,110,103,32,105,110,111,100,101,32,37,100,0,0,0,0,
    114,101,97,100,105,110,103,32,105,110,100,105,114,101,99,116,45,98,108,111,99,107,32,37,100,0,0,0,119,114,105,116,
    116,105,110,103,32,105,110,100,105,114,101,99,116,45,98,108,111,99,107,32,37,100,0,0,114,101,97,100,105,110,103,32,
    32,98,108,111,99,107,32,37,100,0,0,0,119,114,105,116,116,105,110,103,32,98,108,111,99,107,32,37,100,0,0,0,
    105,110,111,100,101,32,37,100,46,108,105,110,107,115,61,48,32,109,117,115,116,32,98,101,32,62,48,0,105,110,111,100,
    101,32,37,100,32,119,114,111,110,103,32,102,114,101,101,44,32,109,117,115,116,32,98,101,32,98,117,115,121,59,32,83,
    69,84,32,99,111,114,114,101,99,116,101,100,0,0,0,0,105,110,111,100,101,32,37,100,32,102,114,101,101,32,38,32,
    101,109,112,116,121,32,98,117,116,32,117,115,101,100,32,105,110,32,115,111,109,101,32,100,105,114,92,110,0,0,0,0,
    105,110,111,100,101,32,37,100,32,97,110,111,110,105,109,44,32,119,105,108,108,32,98,101,32,108,105,110,107,101,100,0,
    105,110,111,100,101,32,37,100,32,119,114,111,110,103,32,102,114,101,101,44,32,109,117,115,116,32,98,101,32,98,117,115,
    121,59,32,83,69,84,32,99,111,114,114,101,99,116,101,100,0,0,0,0,105,110,111,100,101,32,37,100,32,119,114,111,
    110,103,32,98,117,115,121,44,32,109,117,115,116,32,98,101,32,102,114,101,101,59,32,83,69,84,32,99,111,114,114,101,
    99,116,101,100,0,0,0,0,105,110,111,100,101,32,37,100,32,97,110,111,110,105,109,0,81,20,0,0,182,19,0,0,
    200,19,0,0,228,19,0,0,246,19,0,0,33,20,0,0,59,20,0,0,81,20,0,0,108,111,115,116,43,102,105,110,
    100,0,0,0,37,100,0,0,111,112,101,110,32,114,111,111,116,32,34,47,34,32,100,105,114,101,99,116,111,114,121,0,
    99,108,111,115,101,32,114,111,111,116,32,34,47,34,32,100,105,114,101,99,116,111,114,121,0,0,0,0,99,108,111,115,
    101,32,114,111,111,116,32,34,47,34,32,100,105,114,101,99,116,111,114,121,0,0,0,0,67,97,110,32,110,111,116,32,
    102,105,110,100,32,34,37,115,34,32,111,110,32,114,111,111,116,0,0,0,100,105,114,0,102,105,108,101,0,0,0,0,
    65,110,111,110,121,109,111,117,115,32,37,115,32,37,48,53,100,46,32,67,97,110,32,110,111,116,32,108,105,110,107,32,
    116,111,32,34,37,115,34,0,111,112,101,110,32,34,37,115,34,0,0,0,110,111,32,102,114,101,101,32,101,110,116,114,
    121,32,105,110,32,34,37,115,34,0,0,0,99,108,111,115,101,32,34,37,115,34,0,0,114,101,97,100,105,110,103,32,
    105,110,111,100,101,32,37,48,53,100,0,0,114,101,97,100,105,110,103,32,100,105,114,101,99,116,111,114,121,32,37,48,
    53,100,0,0,99,108,111,115,101,32,100,105,114,101,99,116,111,114,121,32,37,48,53,100,0,0,0,0,100,105,114,0,
    102,105,108,101,0,0,0,0,65,110,111,110,121,109,111,117,115,32,37,115,32,37,48,53,100,46,32,76,105,110,107,101,
    100,32,97,115,32,34,37,115,47,37,115,34,0,0,0,0,99,108,111,115,101,32,34,37,115,34,0,0,114,101,97,100,
    105,110,103,32,105,110,111,100,101,32,37,100,0,0,0,0,37,100,46,108,105,110,107,115,61,37,100,32,45,62,32,37,
    100,0,0,0,119,114,105,116,116,105,110,103,32,105,110,111,100,101,32,37,100,0,0,0,37,115,67,111,114,114,101,99,
    116,32,98,108,111,99,107,32,109,97,112,92,114,0,0,0,37,115,67,111,114,114,101,99,116,32,100,111,117,98,108,101,
    32,117,115,97,103,101,32,111,102,32,98,108,111,99,107,115,92,114,0,0,37,115,67,111,114,114,101,99,116,32,105,110,
    111,100,101,32,109,97,112,92,114,0,0,0,37,115,67,111,108,108,101,99,116,32,97,110,111,110,105,109,32,102,105,108,
    101,115,32,97,110,100,32,115,117,98,116,114,101,101,115,92,114,0,0,0,37,115,67,111,114,114,101,99,116,32,108,105,
    110,107,115,92,110,0,0,0,0,0,0,0,37,51,100,32,119,114,111,110,103,32,117,115,101,100,32,98,108,111,99,107,
    37,99,32,99,111,114,114,101,99,116,101,100,0,0,0,0,37,51,100,32,119,114,111,110,103,32,102,114,101,101,32,98,
    108,111,99,107,37,99,32,99,111,114,114,101,99,116,101,100,0,0,0,0,37,51,100,32,119,114,111,110,103,32,117,115,
    101,100,32,105,110,111,100,101,37,99,32,99,111,114,114,101,99,116,101,100,0,0,0,0,37,51,100,32,119,114,111,110,
    103,32,102,114,101,101,32,105,110,111,100,101,37,99,32,99,111,114,114,101,99,116,101,100,0,0,0,0,119,97,0,0,
    119,0,0,0,119,97,0,0,119,0,0,0,119,0,0,0,32,32,34,102,115,99,104,107,34,32,32,102,105,108,101,32,
    115,121,115,116,101,109,32,99,104,101,99,107,32,117,116,105,108,105,116,121,32,112,114,111,103,114,97,109,109,32,40,99,
    41,32,75,82,79,78,79,83,92,110,117,115,97,103,101,58,92,110,32,32,102,115,99,104,107,32,32,100,114,118,95,110,
    97,109,101,32,91,32,114,101,112,111,114,116,115,95,102,105,108,101,32,93,32,91,43,87,93,32,91,45,104,93,92,110,
    115,97,109,112,108,101,115,58,92,110,32,32,34,102,115,99,104,107,32,47,100,101,118,47,100,107,48,32,32,32,34,32,
    45,45,32,99,104,101,99,107,32,102,105,108,101,32,115,121,115,116,101,109,32,97,116,32,34,47,100,101,118,47,100,107,
    48,34,92,110,0,0,0,0,32,32,34,102,115,99,104,107,32,47,100,101,118,47,100,107,48,32,43,87,34,32,45,45,
    32,99,104,101,99,107,32,38,32,99,111,114,114,101,99,116,32,34,47,100,101,118,47,100,107,48,34,92,110,32,32,34,
    102,115,99,104,107,32,47,100,101,118,47,100,107,48,32,47,108,111,115,116,47,101,114,114,111,114,115,34,32,45,45,32,
    99,104,101,99,107,32,34,47,100,101,118,47,100,107,48,34,59,92,110,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,119,114,105,116,105,110,103,32,114,101,112,111,114,116,115,32,116,111,32,34,47,108,111,115,116,47,101,
    114,114,111,114,115,34,92,110,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,72,97,100,121,32,78,111,118,32,50,51,32,57,48,46,92,110,0,
    100,101,118,105,99,101,32,34,37,115,34,0,68,101,118,105,99,101,32,34,37,115,34,58,32,98,108,111,99,107,115,32,
    37,100,44,32,102,105,108,101,115,32,37,100,92,110,0,0,0,0,0,0,204,25,0,0,252,0,0,0,28,1,0,0,
    56,1,0,0,89,1,0,0,144,1,0,0,13,2,0,0,125,2,0,0,145,2,0,0,168,2,0,0,215,3,0,0,
    181,2,0,0,31,3,0,0,197,4,0,0,47,5,0,0,56,5,0,0,201,5,0,0,224,5,0,0,46,6,0,0,
    57,6,0,0,69,6,0,0,108,6,0,0,119,6,0,0,133,6,0,0,182,6,0,0,65,7,0,0,119,7,0,0,
    168,7,0,0,211,7,0,0,254,7,0,0,26,8,0,0,51,8,0,0,76,8,0,0,111,8,0,0,129,8,0,0,
    44,9,0,0,85,9,0,0,213,12,0,0,95,10,0,0,110,12,0,0,80,11,0,0,175,11,0,0,73,17,0,0,
    58,14,0,0,163,13,0,0,77,15,0,0,167,15,0,0,203,17,0,0,249,17,0,0,105,18,0,0,124,19,0,0,
    191,20,0,0,91,20,0,0,138,22,0,0,42,23,0,0,142,23,0,0,171,23,0,0,28,24,0,0,113,24,0,0,
    81,25,0,0,130,24,0,0,117,25,0,0,168,25,0,0,40,0,0,0,64,0,0,0,21,0,0,0,20,0,0,0,
    15,0,0,0,20,0,0,0);

  begin with Image do begin
    Name := 'fschk'; Path := Name+'.pas';
    Pool := 821; Procs := 63; Code := Procs;
    Multi := 3; Extra := 104;
    Globals := 52; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 38;
    Imports[1].Target := 37;
    Imports[2].Target := 46;
    Imports[3].Target := 45;
    Imports[4].Target := 35;
    Imports[5].Target := 6;
    Imports[6].Target := 7;
    Imports[7].Target := 34;
    Imports[8].Target := 32;
    Imports[9].Target := 36;
  end end;

procedure Run161(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B252, B257, B258, B281;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      252: goto B252;
      257: goto B257;
      258: goto B258;
      281: goto B281;
    else D.Trap('invalid continuation') end;
  B252:
    v1 := D.ExternalWord(D.Target(1),8);
    if v1=0 then begin D.Step(258); goto B258 end else begin D.Step(257); goto B257 end;
  B257:
    D.ReturnFrame();
    Exit;
  B258:
    D.Words[D.Global(14)] := 1;
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.ExternalWord(D.Target(1),9);
    v4 := D.Pool()+2;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 281;
    D.Invoke(D.Target(10),6);
    Exit;
  B281:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B284, B298, B299, B302, B303, B310, B311;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      284: goto B284;
      298: goto B298;
      299: goto B299;
      302: goto B302;
      303: goto B303;
      310: goto B310;
      311: goto B311;
    else D.Trap('invalid continuation') end;
  B284:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Cardinal(v5) shl (12 and 31));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 298;
    D.Invoke(D.Target(1),16);
    Exit;
  B298:
    PC := 299;
    D.Enter(1,D.Frame^);
    Exit;
  B299:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(303); goto B303 end else begin D.Step(302); goto B302 end;
  B302:
    D.ReturnFrame();
    Exit;
  B303:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 310;
    D.Invoke(D.Target(1),30);
    Exit;
  B310:
    PC := 311;
    D.Enter(1,D.Frame^);
    Exit;
  B311:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B312, B321, B322, B331, B332, B335, B336, B343, B344;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      312: goto B312;
      321: goto B321;
      322: goto B322;
      331: goto B331;
      332: goto B332;
      335: goto B335;
      336: goto B336;
      343: goto B343;
      344: goto B344;
    else D.Trap('invalid continuation') end;
  B312:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(322); goto B322 end else begin D.Step(321); goto B321 end;
  B321:
    D.ReturnFrame();
    Exit;
  B322:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 331;
    D.Invoke(D.Target(1),16);
    Exit;
  B331:
    PC := 332;
    D.Enter(1,D.Frame^);
    Exit;
  B332:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(336); goto B336 end else begin D.Step(335); goto B335 end;
  B335:
    D.ReturnFrame();
    Exit;
  B336:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 343;
    D.Invoke(D.Target(1),31);
    Exit;
  B343:
    PC := 344;
    D.Enter(1,D.Frame^);
    Exit;
  B344:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B345;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      345: goto B345;
    else D.Trap('invalid continuation') end;
  B345:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Global(7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Global(6)] := v4;
    v5 := D.Check(Int64(v4)+31);
    v6 := SarLongInt(v5,5 and 31);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Global(7)];
    v8 := D.Check(Int64(v7)+31);
    v9 := SarLongInt(v8,5 and 31);
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Global(17)];
    v11 := D.Check(Int64(v10)+16);
    D.Words[D.Global(11)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(v12) - (1));
    D.Words[D.Global(12)] := v13;
    v14 := D.Words[D.Global(11)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := LongInt(Int64(v14) + (v15));
    D.Words[D.Global(9)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := LongInt(Int64(v17) - (1));
    D.Words[D.Global(10)] := v18;
    v19 := D.Words[D.Global(6)];
    v20 := D.Check(Int64(v19)+64);
    v21 := LongInt(Int64(v20) - (1));
    v22 := SarLongInt(v21,6 and 31);
    v23 := LongInt(Int64(1) + (v22));
    D.Words[D.Global(8)] := v23;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B400, B416, B419, B430, B431, B433, B444, B445, B448, B451, B458, B463, B489, B496, B503, B506, B509, B516, B517, B520, B523, B524;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      400: goto B400;
      416: goto B416;
      419: goto B419;
      430: goto B430;
      431: goto B431;
      433: goto B433;
      444: goto B444;
      445: goto B445;
      448: goto B448;
      451: goto B451;
      458: goto B458;
      463: goto B463;
      489: goto B489;
      496: goto B496;
      503: goto B503;
      506: goto B506;
      509: goto B509;
      516: goto B516;
      517: goto B517;
      520: goto B520;
      523: goto B523;
      524: goto B524;
    else D.Trap('invalid continuation') end;
  B400:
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
    v7 := D.Global(17);
    D.ResultWord(v7);
    D.ResultWord(1024);
    PC := 416;
    D.Invoke(D.Target(9),1);
    Exit;
  B416:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(433); goto B433 end else begin D.Step(419); goto B419 end;
  B419:
    v1 := D.Global(16);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 430;
    D.Invoke(D.Target(1),1);
    Exit;
  B430:
    PC := 431;
    D.Enter(1,D.Frame^);
    Exit;
  B431:
    begin D.Step(445); goto B445 end;
  B433:
    v1 := D.Global(16);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+4;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 444;
    D.Invoke(D.Target(1),1);
    Exit;
  B444:
    PC := 445;
    D.Enter(1,D.Frame^);
    Exit;
  B445:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(451); goto B451 end else begin D.Step(448); goto B448 end;
  B448:
    D.Words[D.Global(4)] := 1;
    D.ReturnFrame();
    Exit;
  B451:
    D.ResultWord(4);
    D.SaveValues();
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    PC := 458;
    D.Invoke(D.Target(1),22);
    Exit;
  B458:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(496); goto B496 end else begin D.Step(463); goto B463 end;
  B463:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+5;
    D.ResultWord(v4);
    D.ResultWord(23);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 489;
    D.Invoke(D.Target(3),4);
    Exit;
  B489:
    D.Release(3);
    D.Words[D.Global(14)] := 1;
    D.Words[D.Global(4)] := 1;
    D.ReturnFrame();
    Exit;
  B496:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(4096);
    PC := 503;
    D.Enter(2,D.Frame^);
    Exit;
  B503:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(509); goto B509 end else begin D.Step(506); goto B506 end;
  B506:
    D.Words[D.Global(4)] := 1;
    D.ReturnFrame();
    Exit;
  B509:
    v1 := -(1);
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 516;
    D.Invoke(D.Target(1),56);
    Exit;
  B516:
    PC := 517;
    D.Enter(1,D.Frame^);
    Exit;
  B517:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(523); goto B523 end else begin D.Step(520); goto B520 end;
  B520:
    D.Words[D.Global(4)] := 1;
    D.ReturnFrame();
    Exit;
  B523:
    PC := 524;
    D.Enter(4,D.Frame^);
    Exit;
  B524:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B525, B538, B546, B549, B561, B565, B573, B576, B583, B586, B620, B624, B627;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      525: goto B525;
      538: goto B538;
      546: goto B546;
      549: goto B549;
      561: goto B561;
      565: goto B565;
      573: goto B573;
      576: goto B576;
      583: goto B583;
      586: goto B586;
      620: goto B620;
      624: goto B624;
      627: goto B627;
    else D.Trap('invalid continuation') end;
  B525:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(18)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(549); goto B549 end else begin D.Step(538); goto B538 end;
  B538:
    v1 := D.Global(18);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 546;
    D.Invoke(D.Target(9),1);
    Exit;
  B546:
    D.Words[D.Global(20)] := 0;
    begin D.Step(549); goto B549 end;
  B549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,6 and 31);
    v3 := LongInt(Int64(2) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(19)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(627); goto B627 end else begin D.Step(561); goto B561 end;
  B561:
    v1 := D.Words[D.Global(20)];
    if v1=0 then begin D.Step(576); goto B576 end else begin D.Step(565); goto B565 end;
  B565:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 573;
    D.Enter(3,D.Frame^);
    Exit;
  B573:
    D.Words[D.Global(20)] := 0;
    begin D.Step(576); goto B576 end;
  B576:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 583;
    D.Enter(2,D.Frame^);
    Exit;
  B583:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(624); goto B624 end else begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(15)];
    D.ForwardWords(v1,v2,20);
    v3 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 79;
    v6 := D.Pool()+11;
    D.ResultWord(v6);
    D.ResultWord(28);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    D.RestoreValues(v7);
    D.ResultWord(1);
    PC := 620;
    D.Invoke(D.Target(3),4);
    Exit;
  B620:
    D.Release(4);
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B624:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(19)] := v1;
    begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (63);
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B637, B645, B651, B656;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      637: goto B637;
      645: goto B645;
      651: goto B651;
      656: goto B656;
    else D.Trap('invalid continuation') end;
  B637:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 645;
    D.Enter(6,D.Frame^);
    Exit;
  B645:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(656); goto B656 end else begin D.Step(651); goto B651 end;
  B651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,16);
    begin D.Step(656); goto B656 end;
  B656:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B657, B665, B671, B679;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      657: goto B657;
      665: goto B665;
      671: goto B671;
      679: goto B679;
    else D.Trap('invalid continuation') end;
  B657:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 665;
    D.Enter(6,D.Frame^);
    Exit;
  B665:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(679); goto B679 end else begin D.Step(671); goto B671 end;
  B671:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,16);
    D.Words[D.Global(20)] := 1;
    begin D.Step(679); goto B679 end;
  B679:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B680, B689, B691;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      680: goto B680;
      689: goto B689;
      691: goto B691;
    else D.Trap('invalid continuation') end;
  B680:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(691); goto B691 end else begin D.Step(689); goto B689 end;
  B689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B691:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B693, B699, B704, B713, B722, B731, B750, B759, B770, B795;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      693: goto B693;
      699: goto B699;
      704: goto B704;
      713: goto B713;
      722: goto B722;
      731: goto B731;
      750: goto B750;
      759: goto B759;
      770: goto B770;
      795: goto B795;
    else D.Trap('invalid continuation') end;
  B693:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(699); goto B699 end;
  B699:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(795); goto B795 end else begin D.Step(704); goto B704 end;
  B704:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(795); goto B795 end else begin D.Step(713); goto B713 end;
  B713:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Words[D.Global(7)];
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(795); goto B795 end else begin D.Step(722); goto B722 end;
  B722:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    v6 := Ord(v2 > v5);
    if v6=0 then begin D.Step(770); goto B770 end else begin D.Step(731); goto B731 end;
  B731:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(Int64(v2)+19);
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(Int64(v6)+20)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Int64(v8) + (8));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v9);
    D.ResultWord(4);
    PC := 750;
    D.Invoke(D.Target(9),3);
    Exit;
  B750:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    v6 := Ord(v2 > v5);
    if v6=0 then begin D.Step(770); goto B770 end else begin D.Step(759); goto B759 end;
  B759:
    D.Words[D.Global(14)] := 1;
    v1 := D.Words[D.Global(15)];
    v2 := D.Pool()+19;
    D.ForwardWords(v1,v2,3);
    v3 := -(1);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B770:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(Int64(v2)+19);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Check(v3);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v9))];
    D.Words[D.Check(Int64(v7)+(v5))] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+6)] := v13;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+9)];
    v17 := LongInt(Int64(v16) + (1));
    D.Words[D.Check(Int64(v14)+9)] := v17;
    begin D.Step(699); goto B699 end;
  B795:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B799, B820, B828, B838, B843, B852, B857, B863, B872, B879, B882, B892, B896, B907, B921, B927, B935, B937, B944, B946, B952, B959, B963, B982;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      799: goto B799;
      820: goto B820;
      828: goto B828;
      838: goto B838;
      843: goto B843;
      852: goto B852;
      857: goto B857;
      863: goto B863;
      872: goto B872;
      879: goto B879;
      882: goto B882;
      892: goto B892;
      896: goto B896;
      907: goto B907;
      921: goto B921;
      927: goto B927;
      935: goto B935;
      937: goto B937;
      944: goto B944;
      946: goto B946;
      952: goto B952;
      959: goto B959;
      963: goto B963;
      982: goto B982;
    else D.Trap('invalid continuation') end;
  B799:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Check(Int64(v3)+19);
    v5 := LongInt(Int64(v4) + (1));
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(8);
    D.ResultWord(4);
    PC := 820;
    D.Invoke(D.Target(9),3);
    Exit;
  B820:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := 4 and (v3);
    if v4=0 then begin D.Step(937); goto B937 end else begin D.Step(828); goto B828 end;
  B828:
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 838;
    D.Invoke(D.Target(9),1);
    Exit;
  B838:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(852); goto B852 end else begin D.Step(843); goto B843 end;
  B843:
    D.Words[D.Global(14)] := 1;
    v1 := D.Words[D.Global(15)];
    v2 := D.Pool()+22;
    D.ForwardWords(v1,v2,3);
    D.ReturnFrame();
    Exit;
  B852:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    begin D.Step(857); goto B857 end;
  B857:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(927); goto B927 end else begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <= 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(879); goto B879 end end else begin D.Step(872); goto B872 end;
  B872:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(7)];
    v5 := Ord(v3 >= v4);
    D.ResultWord(v5);
    begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(927); goto B927 end else begin D.Step(882); goto B882 end;
  B882:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4096);
    PC := 892;
    D.Enter(2,D.Frame^);
    Exit;
  B892:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(927); goto B927 end else begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    D.ResultWord(1023);
    PC := 907;
    D.Enter(11,v5);
    Exit;
  B907:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+7)] := v4;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Cardinal(v8) shl (10 and 31));
    v10 := LongInt(Cardinal(v9) shl (12 and 31));
    v11 := Ord(v7 < v10);
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(927); goto B927 end else begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(857); goto B857 end;
  B927:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 935;
    D.Invoke(D.Target(9),2);
    Exit;
  B935:
    begin D.Step(946); goto B946 end;
  B937:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 944;
    D.Enter(11,v3);
    Exit;
  B944:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    begin D.Step(946); goto B946 end;
  B946:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(963); goto B963 end else begin D.Step(952); goto B952 end;
  B952:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(963); goto B963 end else begin D.Step(959); goto B959 end;
  B959:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(963); goto B963 end;
  B963:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := SarLongInt(v3,6 and 31);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Check(Int64(v6)+19);
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 982;
    D.Invoke(D.Target(9),3);
    Exit;
  B982:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B983, B992, B998, B1000, B1007, B1028, B1032, B1039, B1070, B1073, B1084, B1091, B1093, B1097, B1104, B1132, B1136, B1152, B1154, B1159, B1180, B1182, B1185, B1196, B1203, B1205, B1211, B1219;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      983: goto B983;
      992: goto B992;
      998: goto B998;
      1000: goto B1000;
      1007: goto B1007;
      1028: goto B1028;
      1032: goto B1032;
      1039: goto B1039;
      1070: goto B1070;
      1073: goto B1073;
      1084: goto B1084;
      1091: goto B1091;
      1093: goto B1093;
      1097: goto B1097;
      1104: goto B1104;
      1132: goto B1132;
      1136: goto B1136;
      1152: goto B1152;
      1154: goto B1154;
      1159: goto B1159;
      1180: goto B1180;
      1182: goto B1182;
      1185: goto B1185;
      1196: goto B1196;
      1203: goto B1203;
      1205: goto B1205;
      1211: goto B1211;
      1219: goto B1219;
    else D.Trap('invalid continuation') end;
  B983:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 992;
    D.Enter(6,D.Frame^);
    Exit;
  B992:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1000); goto B1000 end else begin D.Step(998); goto B998 end;
  B998:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B1000:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := v2 and (2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1032); goto B1032 end else begin D.Step(1007); goto B1007 end;
  B1007:
    D.Words[D.Global(14)] := 1;
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Pool()+25;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1028;
    D.Invoke(D.Target(3),4);
    Exit;
  B1028:
    D.Release(2);
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B1032:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 1039;
    D.Invoke(D.Target(9),1);
    Exit;
  B1039:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+19);
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v8,v9,16);
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v11);
    PC := 1070;
    D.Enter(12,D.Frame^);
    Exit;
  B1070:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(1093); goto B1093 end else begin D.Step(1073); goto B1073 end;
  B1073:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+19);
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1084;
    D.Invoke(D.Target(9),3);
    Exit;
  B1084:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 1091;
    D.Invoke(D.Target(9),2);
    Exit;
  B1091:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B1093:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 1104;
    D.Invoke(D.Target(9),2);
    Exit;
  B1104:
    D.Words[D.Global(14)] := 1;
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+30;
    D.ResultWord(v4);
    D.ResultWord(18);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1132;
    D.Invoke(D.Target(3),4);
    Exit;
  B1132:
    D.Release(3);
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+17);
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(64);
    PC := 1152;
    D.Invoke(D.Target(9),3);
    Exit;
  B1152:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1154); goto B1154 end;
  B1154:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1219); goto B1219 end else begin D.Step(1159); goto B1159 end;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+19);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+17)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Cardinal(v9) shl (10 and 31));
    v11 := LongInt(Int64(v8) + (v10));
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Cardinal(v12) shl (6 and 31));
    D.ResultWord(4096);
    D.ResultWord(v13);
    PC := 1180;
    D.Enter(9,D.Frame^);
    Exit;
  B1180:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1182;
    D.Enter(2,D.Frame^);
    Exit;
  B1182:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(1205); goto B1205 end else begin D.Step(1185); goto B1185 end;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+19);
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1196;
    D.Invoke(D.Target(9),3);
    Exit;
  B1196:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 1203;
    D.Invoke(D.Target(9),2);
    Exit;
  B1203:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B1205:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 1211;
    D.Enter(9,D.Frame^);
    Exit;
  B1211:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(1154); goto B1154 end;
  B1219:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1221, B1232, B1233, B1236, B1244, B1249, B1270, B1272, B1278, B1286, B1292, B1295, B1296, B1308, B1319, B1326;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1221: goto B1221;
      1232: goto B1232;
      1233: goto B1233;
      1236: goto B1236;
      1244: goto B1244;
      1249: goto B1249;
      1270: goto B1270;
      1272: goto B1272;
      1278: goto B1278;
      1286: goto B1286;
      1292: goto B1292;
      1295: goto B1295;
      1296: goto B1296;
      1308: goto B1308;
      1319: goto B1319;
      1326: goto B1326;
    else D.Trap('invalid continuation') end;
  B1221:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1233); goto B1233 end else begin D.Step(1232); goto B1232 end;
  B1232:
    D.ReturnFrame();
    Exit;
  B1233:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1296); goto B1296 end else begin D.Step(1236); goto B1236 end;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1244); goto B1244 end;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1286); goto B1286 end else begin D.Step(1249); goto B1249 end;
  B1249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+19);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+17)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Cardinal(v9) shl (10 and 31));
    v11 := LongInt(Int64(v8) + (v10));
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Cardinal(v12) shl (6 and 31));
    D.ResultWord(4096);
    D.ResultWord(v13);
    PC := 1270;
    D.Enter(9,D.Frame^);
    Exit;
  B1270:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1272;
    D.Enter(3,D.Frame^);
    Exit;
  B1272:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(64);
    D.ResultWord(v2);
    PC := 1278;
    D.Enter(9,D.Frame^);
    Exit;
  B1278:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(1244); goto B1244 end;
  B1286:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1292;
    D.Enter(8,D.Frame^);
    Exit;
  B1292:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(1296); goto B1296 end else begin D.Step(1295); goto B1295 end;
  B1295:
    D.ReturnFrame();
    Exit;
  B1296:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+17);
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(64);
    PC := 1308;
    D.Invoke(D.Target(9),3);
    Exit;
  B1308:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+19);
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1319;
    D.Invoke(D.Target(9),3);
    Exit;
  B1319:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 1326;
    D.Invoke(D.Target(9),2);
    Exit;
  B1326:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1327;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1327: goto B1327;
    else D.Trap('invalid continuation') end;
  B1327:
    D.Words[D.Global(14)] := 0;
    v1 := D.Words[D.Global(15)];
    v2 := D.Pool()+35;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1336, B1345, B1352, B1357, B1388, B1391, B1399, B1403, B1411, B1417, B1452, B1455, B1463, B1468, B1469, B1474, B1475;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1336: goto B1336;
      1345: goto B1345;
      1352: goto B1352;
      1357: goto B1357;
      1388: goto B1388;
      1391: goto B1391;
      1399: goto B1399;
      1403: goto B1403;
      1411: goto B1411;
      1417: goto B1417;
      1452: goto B1452;
      1455: goto B1455;
      1463: goto B1463;
      1468: goto B1468;
      1469: goto B1469;
      1474: goto B1474;
      1475: goto B1475;
    else D.Trap('invalid continuation') end;
  B1336:
    D.Reserve(2);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(13)];
    if v2=0 then begin D.Step(1399); goto B1399 end else begin D.Step(1345); goto B1345 end;
  B1345:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(4096);
    PC := 1352;
    D.Enter(3,D.Frame^);
    Exit;
  B1352:
    D.Words[D.Global(13)] := 0;
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(1391); goto B1391 end else begin D.Step(1357); goto B1357 end;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(15)];
    D.ForwardWords(v1,v2,20);
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 79;
    v6 := D.Pool()+36;
    D.ResultWord(v6);
    D.ResultWord(35);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 1388;
    D.Invoke(D.Target(3),4);
    Exit;
  B1388:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B1391:
    v1 := D.Global(17);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 1399;
    D.Invoke(D.Target(9),2);
    Exit;
  B1399:
    v1 := D.Words[D.Global(20)];
    if v1=0 then begin D.Step(1463); goto B1463 end else begin D.Step(1403); goto B1403 end;
  B1403:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 1411;
    D.Enter(3,D.Frame^);
    Exit;
  B1411:
    D.Words[D.Global(20)] := 0;
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(1455); goto B1455 end else begin D.Step(1417); goto B1417 end;
  B1417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(15)];
    D.ForwardWords(v1,v2,20);
    v3 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 79;
    v6 := D.Pool()+45;
    D.ResultWord(v6);
    D.ResultWord(40);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    D.RestoreValues(v7);
    D.ResultWord(1);
    PC := 1452;
    D.Invoke(D.Target(3),4);
    Exit;
  B1452:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  B1455:
    v1 := D.Global(18);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 1463;
    D.Invoke(D.Target(9),2);
    Exit;
  B1463:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    PC := 1468;
    D.Invoke(D.Target(1),57);
    Exit;
  B1468:
    PC := 1469;
    D.Enter(1,D.Frame^);
    Exit;
  B1469:
    v1 := D.Global(16);
    D.ResultWord(v1);
    PC := 1474;
    D.Invoke(D.Target(1),3);
    Exit;
  B1474:
    PC := 1475;
    D.Enter(1,D.Frame^);
    Exit;
  B1475:
    v1 := D.ExternalWord(D.Target(1),2);
    D.Words[D.Global(16)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1481, B1493;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1481: goto B1481;
      1493: goto B1493;
    else D.Trap('invalid continuation') end;
  B1481:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 1493;
    D.Invoke(D.Target(9),1);
    Exit;
  B1493:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+2)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1504, B1517, B1524, B1528, B1537, B1543, B1549, B1550, B1556, B1565, B1571, B1577, B1578;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1504: goto B1504;
      1517: goto B1517;
      1524: goto B1524;
      1528: goto B1528;
      1537: goto B1537;
      1543: goto B1543;
      1549: goto B1549;
      1550: goto B1550;
      1556: goto B1556;
      1565: goto B1565;
      1571: goto B1571;
      1577: goto B1577;
      1578: goto B1578;
    else D.Trap('invalid continuation') end;
  B1504:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1517;
    D.Enter(16,D.Frame^);
    Exit;
  B1517:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1528); goto B1528 end else begin D.Step(1524); goto B1524 end;
  B1524:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1528:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1550); goto B1550 end else begin D.Step(1537); goto B1537 end;
  B1537:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1550); goto B1550 end else begin D.Step(1543); goto B1543 end;
  B1543:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1549;
    D.Invoke(D.Target(9),2);
    Exit;
  B1549:
    D.ReturnFrame();
    Exit;
  B1550:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1578); goto B1578 end else begin D.Step(1556); goto B1556 end;
  B1556:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1550); goto B1550 end else begin D.Step(1565); goto B1565 end;
  B1565:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1550); goto B1550 end else begin D.Step(1571); goto B1571 end;
  B1571:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1577;
    D.Invoke(D.Target(9),2);
    Exit;
  B1577:
    D.ReturnFrame();
    Exit;
  B1578:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1582, B1592;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1582: goto B1582;
      1592: goto B1592;
    else D.Trap('invalid continuation') end;
  B1582:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Global(23);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1592;
    D.Enter(17,D.Frame^);
    Exit;
  B1592:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1593, B1601;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1593: goto B1593;
      1601: goto B1601;
    else D.Trap('invalid continuation') end;
  B1593:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Global(24);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1601;
    D.Enter(17,D.Frame^);
    Exit;
  B1601:
    v1 := D.Global(22);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1605, B1618, B1620, B1642;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1605: goto B1605;
      1618: goto B1618;
      1620: goto B1620;
      1642: goto B1642;
    else D.Trap('invalid continuation') end;
  B1605:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(1620); goto B1620 end else begin D.Step(1618); goto B1618 end;
  B1618:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1620:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.Check(Int64(v9)+0)] := v11;
    v12 := D.Check(D.Frame^+7);
    D.ResultWord(v12);
    D.ResultWord(3);
    PC := 1642;
    D.Invoke(D.Target(9),2);
    Exit;
  B1642:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1644, B1654;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1644: goto B1644;
      1654: goto B1654;
    else D.Trap('invalid continuation') end;
  B1644:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Global(23);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1654;
    D.Enter(20,D.Frame^);
    Exit;
  B1654:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1655, B1668;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1655: goto B1655;
      1668: goto B1668;
    else D.Trap('invalid continuation') end;
  B1655:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Global(22);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Global(24);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1668;
    D.Enter(20,D.Frame^);
    Exit;
  B1668:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1669, B1680, B1684, B1700, B1715;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1669: goto B1669;
      1680: goto B1680;
      1684: goto B1684;
      1700: goto B1700;
      1715: goto B1715;
    else D.Trap('invalid continuation') end;
  B1669:
    D.SaveValues();
    v1 := D.Pool()+56;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1680;
    D.Invoke(D.Target(4),5);
    Exit;
  B1680:
    D.ResultWord(0);
    PC := 1684;
    D.Invoke(D.Target(4),13);
    Exit;
  B1684:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1700;
    D.Invoke(D.Target(3),4);
    Exit;
  B1700:
    D.Release(2);
    v1 := D.Pool()+57;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(21)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1715;
    D.Invoke(D.Target(4),5);
    Exit;
  B1715:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1718, B1742, B1756, B1762, B1775, B1781, B1782, B1788, B1801, B1808, B1811, B1845, B1856;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1718: goto B1718;
      1742: goto B1742;
      1756: goto B1756;
      1762: goto B1762;
      1775: goto B1775;
      1781: goto B1781;
      1782: goto B1782;
      1788: goto B1788;
      1801: goto B1801;
      1808: goto B1808;
      1811: goto B1811;
      1845: goto B1845;
      1856: goto B1856;
    else D.Trap('invalid continuation') end;
  B1718:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1742;
    D.Invoke(D.Target(3),4);
    Exit;
  B1742:
    D.Release(2);
    v1 := D.Pool()+59;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1756;
    D.Invoke(D.Target(4),5);
    Exit;
  B1756:
    D.Release(1);
    D.ResultWord(0);
    PC := 1762;
    D.Invoke(D.Target(4),13);
    Exit;
  B1762:
    v1 := D.Pool()+61;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(21)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1775;
    D.Invoke(D.Target(4),5);
    Exit;
  B1775:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1782); goto B1782 end else begin D.Step(1781); goto B1781 end;
  B1781:
    D.ReturnFrame();
    Exit;
  B1782:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1788;
    D.Invoke(D.Target(9),1);
    Exit;
  B1788:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(25)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ResultWord(79);
    PC := 1801;
    D.Invoke(D.Target(3),1);
    Exit;
  B1801:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 > 79);
    if v2=0 then begin D.Step(1811); goto B1811 end else begin D.Step(1808); goto B1808 end;
  B1808:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1811); goto B1811 end;
  B1811:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(30);
    v3 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(0);
    v6 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 1845;
    D.Invoke(D.Target(9),3);
    Exit;
  B1845:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(79);
    PC := 1856;
    D.Invoke(D.Target(3),3);
    Exit;
  B1856:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1857, B1870, B1872, B1890, B1903, B1909;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1857: goto B1857;
      1870: goto B1870;
      1872: goto B1872;
      1890: goto B1890;
      1903: goto B1903;
      1909: goto B1909;
    else D.Trap('invalid continuation') end;
  B1857:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Global(25)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1872); goto B1872 end else begin D.Step(1870); goto B1870 end;
  B1870:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1872:
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Global(25)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1890;
    D.Invoke(D.Target(3),3);
    Exit;
  B1890:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1903;
    D.Invoke(D.Target(9),3);
    Exit;
  B1903:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1909;
    D.Invoke(D.Target(9),2);
    Exit;
  B1909:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1911, B1915, B1921, B1935, B1937, B1943, B1957, B1959;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1911: goto B1911;
      1915: goto B1915;
      1921: goto B1921;
      1935: goto B1935;
      1937: goto B1937;
      1943: goto B1943;
      1957: goto B1957;
      1959: goto B1959;
    else D.Trap('invalid continuation') end;
  B1911:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    begin D.Step(1915); goto B1915 end;
  B1915:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1937); goto B1937 end else begin D.Step(1921); goto B1921 end;
  B1921:
    v1 := D.Words[D.Global(23)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Global(23)] := v3;
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 1935;
    D.Invoke(D.Target(9),2);
    Exit;
  B1935:
    begin D.Step(1915); goto B1915 end;
  B1937:
    v1 := D.Words[D.Global(24)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1959); goto B1959 end else begin D.Step(1943); goto B1943 end;
  B1943:
    v1 := D.Words[D.Global(24)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(24)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Global(24)] := v3;
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 1957;
    D.Invoke(D.Target(9),2);
    Exit;
  B1957:
    begin D.Step(1937); goto B1937 end;
  B1959:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1960, B1962, B1967, B1978, B1982, B1984, B1996;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1960: goto B1960;
      1962: goto B1962;
      1967: goto B1967;
      1978: goto B1978;
      1982: goto B1982;
      1984: goto B1984;
      1996: goto B1996;
    else D.Trap('invalid continuation') end;
  B1960:
    D.Reserve(2);
    begin D.Step(1962); goto B1962 end;
  B1962:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1967;
    D.Invoke(D.Target(5),1);
    Exit;
  B1967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 89);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1982); goto B1982 end end else begin D.Step(1978); goto B1978 end;
  B1978:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 78);
    D.ResultWord(v2);
    begin D.Step(1982); goto B1982 end;
  B1982:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1962); goto B1962 end else begin D.Step(1984); goto B1984 end;
  B1984:
    v1 := D.Pool()+64;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1996;
    D.Invoke(D.Target(4),5);
    Exit;
  B1996:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 89);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2003, B2011, B2014, B2024, B2027, B2038, B2040, B2042, B2045;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2003: goto B2003;
      2011: goto B2011;
      2014: goto B2014;
      2024: goto B2024;
      2027: goto B2027;
      2038: goto B2038;
      2040: goto B2040;
      2042: goto B2042;
      2045: goto B2045;
    else D.Trap('invalid continuation') end;
  B2003:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2011;
    D.Invoke(D.Target(4),5);
    Exit;
  B2011:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(2027); goto B2027 end else begin D.Step(2014); goto B2014 end;
  B2014:
    v1 := D.Pool()+66;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2024;
    D.Invoke(D.Target(4),5);
    Exit;
  B2024:
    D.Finished^ := True;
    Exit;
  B2027:
    v1 := D.Pool()+67;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2038;
    D.Invoke(D.Target(4),5);
    Exit;
  B2038:
    PC := 2040;
    D.Enter(27,D.Frame^);
    Exit;
  B2040:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2045); goto B2045 end else begin D.Step(2042); goto B2042 end;
  B2042:
    D.Finished^ := True;
    Exit;
  B2045:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2046, B2051, B2052, B2064, B2072, B2073;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2046: goto B2046;
      2051: goto B2051;
      2052: goto B2052;
      2064: goto B2064;
      2072: goto B2072;
      2073: goto B2073;
    else D.Trap('invalid continuation') end;
  B2046:
    D.SaveValues();
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2052); goto B2052 end else begin D.Step(2051); goto B2051 end;
  B2051:
    D.ReturnFrame();
    Exit;
  B2052:
    v1 := D.Pool()+72;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(15)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2064;
    D.Invoke(D.Target(4),5);
    Exit;
  B2064:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2072;
    D.Enter(28,D.Frame^);
    Exit;
  B2072:
    PC := 2073;
    D.Enter(14,D.Frame^);
    Exit;
  B2073:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2074;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2074: goto B2074;
    else D.Trap('invalid continuation') end;
  B2074:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,5 and 31);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 and (31);
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Int64(v8) + (v9));
    v12 := D.Words[D.Check(D.Frame^+8)];
    if (v12<0) or (v12>31) then D.Trap('range');
    v13 := D.Check(v11);
    if Cardinal(v12)>31 then D.Trap('set element');
    D.Words[v13] := D.Words[v13] or (1 shl v12);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2099;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2099: goto B2099;
    else D.Trap('invalid continuation') end;
  B2099:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,5 and 31);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 and (31);
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Int64(v8) + (v9));
    v12 := D.Words[D.Check(D.Frame^+8)];
    if (v12<0) or (v12>31) then D.Trap('range');
    v13 := D.Check(v11);
    if Cardinal(v12)>31 then D.Trap('set element');
    D.Words[v13] := D.Words[v13] and not (1 shl v12);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2124;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      2124: goto B2124;
    else D.Trap('invalid continuation') end;
  B2124:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,5 and 31);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 and (31);
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v9))];
    v12 := Ord((Cardinal(v7)<32) and Odd(Cardinal(v11) shr (v7 and 31)));
    v13 := Ord(v12=0);
    D.Words[D.Check(D.Frame^+9)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := LongInt(Int64(v14) + (v15));
    v18 := D.Words[D.Check(D.Frame^+8)];
    if (v18<0) or (v18>31) then D.Trap('range');
    v19 := D.Check(v17);
    if Cardinal(v18)>31 then D.Trap('set element');
    D.Words[v19] := D.Words[v19] and not (1 shl v18);
    v20 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v20);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2159;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2159: goto B2159;
    else D.Trap('invalid continuation') end;
  B2159:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (31);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := SarLongInt(v7,5 and 31);
    v9 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v6)+(v8))];
    v11 := Ord((Cardinal(v5)<32) and Odd(Cardinal(v10) shr (v5 and 31)));
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2177, B2194, B2209, B2224, B2237, B2252, B2260, B2269, B2278, B2285, B2294, B2311, B2318, B2327, B2335;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2177: goto B2177;
      2194: goto B2194;
      2209: goto B2209;
      2224: goto B2224;
      2237: goto B2237;
      2252: goto B2252;
      2260: goto B2260;
      2269: goto B2269;
      2278: goto B2278;
      2285: goto B2285;
      2294: goto B2294;
      2311: goto B2311;
      2318: goto B2318;
      2327: goto B2327;
      2335: goto B2335;
    else D.Trap('invalid continuation') end;
  B2177:
    D.Reserve(2);
    v1 := D.Global(26);
    v2 := D.Global(27);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 2194;
    D.Invoke(D.Target(9),3);
    Exit;
  B2194:
    v1 := D.Global(30);
    v2 := D.Global(31);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 2209;
    D.Invoke(D.Target(9),3);
    Exit;
  B2209:
    v1 := D.Global(32);
    v2 := D.Global(33);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(12)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 2224;
    D.Invoke(D.Target(9),3);
    Exit;
  B2224:
    v1 := D.Global(34);
    v2 := D.Global(35);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 2237;
    D.Invoke(D.Target(9),3);
    Exit;
  B2237:
    v1 := D.Global(28);
    v2 := D.Global(29);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 2252;
    D.Invoke(D.Target(9),3);
    Exit;
  B2252:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Global(29)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2260;
    D.Invoke(D.Target(6),6);
    Exit;
  B2260:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(27)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2269;
    D.Invoke(D.Target(6),6);
    Exit;
  B2269:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(31)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2278;
    D.Invoke(D.Target(6),6);
    Exit;
  B2278:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(31)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2285;
    D.Enter(31,D.Frame^);
    Exit;
  B2285:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Global(33)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2294;
    D.Invoke(D.Target(6),6);
    Exit;
  B2294:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(6)];
    v2 := D.Check(Int64(v1)+64);
    v3 := LongInt(Int64(v2) - (1));
    v4 := SarLongInt(v3,6 and 31);
    v5 := LongInt(Int64(1) + (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(2327); goto B2327 end else begin D.Step(2311); goto B2311 end;
  B2311:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Global(33)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2318;
    D.Enter(31,D.Frame^);
    Exit;
  B2318:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2311); goto B2311 end else begin D.Step(2327); goto B2327 end;
  B2327:
    v1 := D.Words[D.Global(34)];
    v2 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2335;
    D.Invoke(D.Target(6),6);
    Exit;
  B2335:
    D.Words[D.Global(36)] := 0;
    D.Words[D.Global(37)] := 0;
    D.Words[D.Global(38)] := 0;
    D.Words[D.Global(39)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2348, B2361, B2366, B2368, B2373, B2377, B2386;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2348: goto B2348;
      2361: goto B2361;
      2366: goto B2366;
      2368: goto B2368;
      2373: goto B2373;
      2377: goto B2377;
      2386: goto B2386;
    else D.Trap('invalid continuation') end;
  B2348:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2386); goto B2386 end else begin D.Step(2361); goto B2361 end;
  B2361:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2366;
    D.Enter(33,D.Frame^);
    Exit;
  B2366:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2377); goto B2377 end else begin D.Step(2368); goto B2368 end;
  B2368:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2373;
    D.Enter(31,D.Frame^);
    Exit;
  B2373:
    D.Words[D.Global(13)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2377:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2361); goto B2361 end else begin D.Step(2386); goto B2386 end;
  B2386:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2389, B2403, B2418, B2426, B2432, B2434, B2442, B2451, B2458, B2467, B2469, B2473, B2484, B2493, B2507, B2518, B2521, B2526, B2537, B2540, B2549, B2570, B2588, B2604, B2608, B2625, B2629, B2646;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2389: goto B2389;
      2403: goto B2403;
      2418: goto B2418;
      2426: goto B2426;
      2432: goto B2432;
      2434: goto B2434;
      2442: goto B2442;
      2451: goto B2451;
      2458: goto B2458;
      2467: goto B2467;
      2469: goto B2469;
      2473: goto B2473;
      2484: goto B2484;
      2493: goto B2493;
      2507: goto B2507;
      2518: goto B2518;
      2521: goto B2521;
      2526: goto B2526;
      2537: goto B2537;
      2540: goto B2540;
      2549: goto B2549;
      2570: goto B2570;
      2588: goto B2588;
      2604: goto B2604;
      2608: goto B2608;
      2625: goto B2625;
      2629: goto B2629;
      2646: goto B2646;
    else D.Trap('invalid continuation') end;
  B2389:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 1);
    if v4=0 then begin D.Step(2451); goto B2451 end else begin D.Step(2403); goto B2403 end;
  B2403:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+17);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (4 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+13)];
    v10 := 1 and (v9);
    if v10<>0 then begin D.ResultWord(1); begin D.Step(2432); goto B2432 end end else begin D.Step(2418); goto B2418 end;
  B2418:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 and (22);
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2432); goto B2432 end end else begin D.Step(2426); goto B2426 end;
  B2426:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+76;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(2432); goto B2432 end;
  B2432:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2442); goto B2442 end else begin D.Step(2434); goto B2434 end;
  B2434:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 and not (1);
    D.Words[D.Check(Int64(v1)+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B2442:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2403); goto B2403 end else begin D.Step(2451); goto B2451 end;
  B2451:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2467); goto B2467 end end else begin D.Step(2458); goto B2458 end;
  B2458:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := SarLongInt(v1,6 and 31);
    v3 := LongInt(Int64(v2) + (1));
    v4 := v3 and (63);
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(2467); goto B2467 end;
  B2467:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2549); goto B2549 end else begin D.Step(2469); goto B2469 end;
  B2469:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 7;
    begin D.Step(2473); goto B2473 end;
  B2473:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(2521); goto B2521 end else begin D.Step(2484); goto B2484 end;
  B2484:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>7) then D.Trap('range');
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    PC := 2493;
    D.Enter(35,D.Frame^);
    Exit;
  B2493:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := -(1);
    v10 := Ord(v8 = v9);
    if v10=0 then begin D.Step(2540); goto B2540 end else begin D.Step(2507); goto B2507 end;
  B2507:
    v1 := D.Pool()+77;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2518;
    D.Invoke(D.Target(4),5);
    Exit;
  B2518:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2521:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.Step(2540); goto B2540 end else begin D.Step(2526); goto B2526 end;
  B2526:
    v1 := D.Pool()+84;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(41);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2537;
    D.Invoke(D.Target(4),5);
    Exit;
  B2537:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2540:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2473); goto B2473 end else begin D.Step(2549); goto B2549 end;
  B2549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(Int64(v2)+64);
    D.Words[D.Check(Int64(v1)+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(Int64(v4)+17);
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+18)];
    v9 := LongInt(Int64(v8) + (2));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(64);
    PC := 2570;
    D.Invoke(D.Target(9),3);
    Exit;
  B2570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(Int64(v3)+17);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := LongInt(Cardinal(v5) shl (4 and 31));
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+8)] := v9;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 31;
    begin D.Step(2588); goto B2588 end;
  B2588:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2588); goto B2588 end else begin D.Step(2604); goto B2604 end;
  B2604:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(2608); goto B2608 end;
  B2608:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>3) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2608); goto B2608 end else begin D.Step(2625); goto B2625 end;
  B2625:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(2629); goto B2629 end;
  B2629:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>1) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2629); goto B2629 end else begin D.Step(2646); goto B2646 end;
  B2646:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+13)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B2655, B2670, B2691, B2702, B2708, B2723, B2730, B2736, B2743, B2767, B2774, B2780, B2795, B2802, B2808, B2823, B2838, B2842, B2851, B2873, B2885, B2894;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2655: goto B2655;
      2670: goto B2670;
      2691: goto B2691;
      2702: goto B2702;
      2708: goto B2708;
      2723: goto B2723;
      2730: goto B2730;
      2736: goto B2736;
      2743: goto B2743;
      2767: goto B2767;
      2774: goto B2774;
      2780: goto B2780;
      2795: goto B2795;
      2802: goto B2802;
      2808: goto B2808;
      2823: goto B2823;
      2838: goto B2838;
      2842: goto B2842;
      2851: goto B2851;
      2873: goto B2873;
      2885: goto B2885;
      2894: goto B2894;
    else D.Trap('invalid continuation') end;
  B2655:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := v4 and not (30);
    if v5=0 then begin D.Step(2702); goto B2702 end else begin D.Step(2670); goto B2670 end;
  B2670:
    v1 := D.Pool()+95;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := v7 and (30);
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2691;
    D.Enter(24,D.Frame^);
    Exit;
  B2691:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := v2 and (30);
    D.Words[D.Check(Int64(v1)+8)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(2702); goto B2702 end;
  B2702:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2730); goto B2730 end else begin D.Step(2708); goto B2708 end;
  B2708:
    v1 := D.Pool()+102;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2723;
    D.Enter(24,D.Frame^);
    Exit;
  B2723:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(2730); goto B2730 end;
  B2730:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(2802); goto B2802 end else begin D.Step(2736); goto B2736 end;
  B2736:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (63);
    if v3=0 then begin D.Step(2774); goto B2774 end else begin D.Step(2743); goto B2743 end;
  B2743:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := SarLongInt(v2,6 and 31);
    v4 := LongInt(Cardinal(v3) shl (6 and 31));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Pool()+108;
    v6 := D.Reserve(0);
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+10)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v10);
    D.ResultWord(v5);
    D.ResultWord(41);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 2767;
    D.Enter(24,D.Frame^);
    Exit;
  B2767:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(2774); goto B2774 end;
  B2774:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(2802); goto B2802 end else begin D.Step(2780); goto B2780 end;
  B2780:
    v1 := D.Pool()+119;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2795;
    D.Enter(24,D.Frame^);
    Exit;
  B2795:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+9)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(2802); goto B2802 end;
  B2802:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2838); goto B2838 end else begin D.Step(2808); goto B2808 end;
  B2808:
    v1 := D.Pool()+128;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2823;
    D.Enter(24,D.Frame^);
    Exit;
  B2823:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(35)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 0;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(2838); goto B2838 end;
  B2838:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(2842); goto B2842 end;
  B2842:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>0) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    if v4=0 then begin D.Step(2885); goto B2885 end else begin D.Step(2851); goto B2851 end;
  B2851:
    v1 := D.Pool()+134;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (15));
    v7 := D.Words[D.Check(D.Frame^+7)];
    if (v7<0) or (v7>0) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2873;
    D.Enter(24,D.Frame^);
    Exit;
  B2873:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (15));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>0) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 0;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(2885); goto B2885 end;
  B2885:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2842); goto B2842 end else begin D.Step(2894); goto B2894 end;
  B2894:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B2896, B2907, B2911, B2913, B2918, B2922, B2926, B2944, B2952, B2958, B2966, B2968, B2973, B2977, B2986, B2989;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2896: goto B2896;
      2907: goto B2907;
      2911: goto B2911;
      2913: goto B2913;
      2918: goto B2918;
      2922: goto B2922;
      2926: goto B2926;
      2944: goto B2944;
      2952: goto B2952;
      2958: goto B2958;
      2966: goto B2966;
      2968: goto B2968;
      2973: goto B2973;
      2977: goto B2977;
      2986: goto B2986;
      2989: goto B2989;
    else D.Trap('invalid continuation') end;
  B2896:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := -(1);
    v6 := Ord(v4 < v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2911); goto B2911 end end else begin D.Step(2907); goto B2907 end;
  B2907:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 >= v3);
    D.ResultWord(v4);
    begin D.Step(2911); goto B2911 end;
  B2911:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2952); goto B2952 end else begin D.Step(2913); goto B2913 end;
  B2913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2922); goto B2922 end else begin D.Step(2918); goto B2918 end;
  B2918:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(2926); goto B2926 end;
  B2922:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(8) - (v1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2926); goto B2926 end;
  B2926:
    v1 := D.Pool()+152;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(49);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2944;
    D.Enter(24,D.Frame^);
    Exit;
  B2944:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2952:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2986); goto B2986 end else begin D.Step(2958); goto B2958 end;
  B2958:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Global(33)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2966;
    D.Enter(32,D.Frame^);
    Exit;
  B2966:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2973); goto B2973 end else begin D.Step(2968); goto B2968 end;
  B2968:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2973;
    D.Enter(18,D.Frame^);
    Exit;
  B2973:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(2989); goto B2989 end else begin D.Step(2977); goto B2977 end;
  B2977:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(2989); goto B2989 end;
  B2986:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    begin D.Step(2989); goto B2989 end;
  B2989:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B2991, B3008, B3025, B3036, B3044, B3069, B3074, B3076, B3084, B3098, B3109, B3111, B3128, B3130, B3131, B3132, B3141, B3145, B3147, B3155, B3178;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2991: goto B2991;
      3008: goto B3008;
      3025: goto B3025;
      3036: goto B3036;
      3044: goto B3044;
      3069: goto B3069;
      3074: goto B3074;
      3076: goto B3076;
      3084: goto B3084;
      3098: goto B3098;
      3109: goto B3109;
      3111: goto B3111;
      3128: goto B3128;
      3130: goto B3130;
      3131: goto B3131;
      3132: goto B3132;
      3141: goto B3141;
      3145: goto B3145;
      3147: goto B3147;
      3155: goto B3155;
      3178: goto B3178;
    else D.Trap('invalid continuation') end;
  B2991:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>7) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(8)];
    v7 := Ord(v5 <= v6);
    if v7=0 then begin D.Step(3036); goto B3036 end else begin D.Step(3008); goto B3008 end;
  B3008:
    v1 := D.Pool()+165;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(44);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 3025;
    D.Enter(24,D.Frame^);
    Exit;
  B3025:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3036:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(4096);
    PC := 3044;
    D.Enter(2,D.Frame^);
    Exit;
  B3044:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Pool()+141;
    v3 := D.Reserve(0);
    v4 := D.Pool()+177;
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v9);
    D.ResultWord(v2);
    D.ResultWord(42);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 3069;
    D.Enter(29,D.Frame^);
    Exit;
  B3069:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(3076); goto B3076 end else begin D.Step(3074); goto B3074 end;
  B3074:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3076:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 1023;
    begin D.Step(3084); goto B3084 end;
  B3084:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>1023) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := -(1);
    v7 := Ord(v5 < v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(3109); goto B3109 end end else begin D.Step(3098); goto B3098 end;
  B3098:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>1023) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord(v5 > 0);
    D.ResultWord(v6);
    begin D.Step(3109); goto B3109 end;
  B3109:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3132); goto B3132 end else begin D.Step(3111); goto B3111 end;
  B3111:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>1023) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Cardinal(v6) shl (10 and 31));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 3128;
    D.Enter(40,v10);
    Exit;
  B3128:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3131); goto B3131 end end else begin D.Step(3130); goto B3130 end;
  B3130:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    begin D.Step(3131); goto B3131 end;
  B3131:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3132); goto B3132 end;
  B3132:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3084); goto B3084 end else begin D.Step(3141); goto B3141 end;
  B3141:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3147); goto B3147 end else begin D.Step(3145); goto B3145 end;
  B3145:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3147:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(4096);
    PC := 3155;
    D.Enter(3,D.Frame^);
    Exit;
  B3155:
    v1 := D.Pool()+141;
    v2 := D.Reserve(0);
    v3 := D.Pool()+179;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 3178;
    D.Enter(29,D.Frame^);
    Exit;
  B3178:
    D.Release(5);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3182, B3200, B3212, B3214, B3215, B3225, B3232, B3234, B3240, B3249, B3258, B3267, B3270, B3272, B3273, B3274, B3283;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3182: goto B3182;
      3200: goto B3200;
      3212: goto B3212;
      3214: goto B3214;
      3215: goto B3215;
      3225: goto B3225;
      3232: goto B3232;
      3234: goto B3234;
      3240: goto B3240;
      3249: goto B3249;
      3258: goto B3258;
      3267: goto B3267;
      3270: goto B3270;
      3272: goto B3272;
      3273: goto B3273;
      3274: goto B3274;
      3283: goto B3283;
    else D.Trap('invalid continuation') end;
  B3182:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 7;
    begin D.Step(3200); goto B3200 end;
  B3200:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) - (7));
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 3212;
    D.Enter(40,D.Frame^);
    Exit;
  B3212:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3215); goto B3215 end end else begin D.Step(3214); goto B3214 end;
  B3214:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    begin D.Step(3215); goto B3215 end;
  B3215:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(3200); goto B3200 end else begin D.Step(3225); goto B3225 end;
  B3225:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := v2 and (4);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3234); goto B3234 end else begin D.Step(3232); goto B3232 end;
  B3232:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3234:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3249); goto B3249 end else begin D.Step(3240); goto B3240 end;
  B3240:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(1024);
    PC := 3249;
    D.Invoke(D.Target(9),1);
    Exit;
  B3249:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 7;
    begin D.Step(3258); goto B3258 end;
  B3258:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(3274); goto B3274 end else begin D.Step(3267); goto B3267 end;
  B3267:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3270;
    D.Enter(41,D.Frame^);
    Exit;
  B3270:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3273); goto B3273 end end else begin D.Step(3272); goto B3272 end;
  B3272:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    begin D.Step(3273); goto B3273 end;
  B3273:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(3274); goto B3274 end;
  B3274:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3258); goto B3258 end else begin D.Step(3283); goto B3283 end;
  B3283:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3285, B3306, B3313, B3330, B3332, B3335, B3349, B3355, B3359, B3366, B3375, B3391, B3397, B3399, B3400, B3401, B3407, B3414, B3424, B3441, B3448, B3451, B3454, B3466, B3468, B3477, B3482, B3490;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3285: goto B3285;
      3306: goto B3306;
      3313: goto B3313;
      3330: goto B3330;
      3332: goto B3332;
      3335: goto B3335;
      3349: goto B3349;
      3355: goto B3355;
      3359: goto B3359;
      3366: goto B3366;
      3375: goto B3375;
      3391: goto B3391;
      3397: goto B3397;
      3399: goto B3399;
      3400: goto B3400;
      3401: goto B3401;
      3407: goto B3407;
      3414: goto B3414;
      3424: goto B3424;
      3441: goto B3441;
      3448: goto B3448;
      3451: goto B3451;
      3454: goto B3454;
      3466: goto B3466;
      3468: goto B3468;
      3477: goto B3477;
      3482: goto B3482;
      3490: goto B3490;
    else D.Trap('invalid continuation') end;
  B3285:
    D.Reserve(8);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(3477); goto B3477 end else begin D.Step(3306); goto B3306 end;
  B3306:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (63);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3332); goto B3332 end else begin D.Step(3313); goto B3313 end;
  B3313:
    v1 := D.Pool()+182;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) * (100));
    v5 := D.Words[D.Global(6)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdDiv);
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3330;
    D.Invoke(D.Target(4),5);
    Exit;
  B3330:
    D.Release(1);
    begin D.Step(3332); goto B3332 end;
  B3332:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3335;
    D.Enter(7,D.Frame^);
    Exit;
  B3335:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Pool()+184;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 3349;
    D.Enter(29,D.Frame^);
    Exit;
  B3349:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3468); goto B3468 end else begin D.Step(3355); goto B3355 end;
  B3355:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3359;
    D.Enter(38,D.Frame^);
    Exit;
  B3359:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(3448); goto B3448 end else begin D.Step(3366); goto B3366 end;
  B3366:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Global(26)];
    v3 := D.Words[D.Global(27)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3375;
    D.Enter(31,D.Frame^);
    Exit;
  B3375:
    v1 := D.Words[D.Global(34)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(35)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.Words[D.Check(Int64(v1)+(v2))] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := v7 and (8);
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(3401); goto B3401 end else begin D.Step(3391); goto B3391 end;
  B3391:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3397;
    D.Enter(39,D.Frame^);
    Exit;
  B3397:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3400); goto B3400 end end else begin D.Step(3399); goto B3399 end;
  B3399:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    begin D.Step(3400); goto B3400 end;
  B3400:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(3401); goto B3401 end;
  B3401:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(3448); goto B3448 end else begin D.Step(3407); goto B3407 end;
  B3407:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Global(29)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3414;
    D.Enter(30,D.Frame^);
    Exit;
  B3414:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(3448); goto B3448 end else begin D.Step(3424); goto B3424 end;
  B3424:
    v1 := D.Pool()+189;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 3441;
    D.Enter(24,D.Frame^);
    Exit;
  B3441:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(3448); goto B3448 end;
  B3448:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(3468); goto B3468 end else begin D.Step(3451); goto B3451 end;
  B3451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3454;
    D.Enter(8,D.Frame^);
    Exit;
  B3454:
    v1 := D.Pool()+200;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3466;
    D.Enter(29,D.Frame^);
    Exit;
  B3466:
    D.Release(1);
    begin D.Step(3468); goto B3468 end;
  B3468:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3306); goto B3306 end else begin D.Step(3477); goto B3477 end;
  B3477:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3490); goto B3490 end else begin D.Step(3482); goto B3482 end;
  B3482:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 3490;
    D.Invoke(D.Target(9),2);
    Exit;
  B3490:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B3491, B3509, B3515, B3523, B3540, B3549, B3564, B3569, B3572, B3597, B3607, B3613, B3614, B3634;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3491: goto B3491;
      3509: goto B3509;
      3515: goto B3515;
      3523: goto B3523;
      3540: goto B3540;
      3549: goto B3549;
      3564: goto B3564;
      3569: goto B3569;
      3572: goto B3572;
      3597: goto B3597;
      3607: goto B3607;
      3613: goto B3613;
      3614: goto B3614;
      3634: goto B3634;
    else D.Trap('invalid continuation') end;
  B3491:
    D.Reserve(5);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 3509;
    D.Invoke(D.Target(6),6);
    Exit;
  B3509:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 31);
    if v2=0 then begin D.Step(3569); goto B3569 end else begin D.Step(3515); goto B3515 end;
  B3515:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(3569); goto B3569 end else begin D.Step(3523); goto B3523 end;
  B3523:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(40)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(3549); goto B3549 end else begin D.Step(3540); goto B3540 end;
  B3540:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    begin D.Step(3564); goto B3564 end;
  B3549:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (31);
    v5 := LongInt(Int64(64) + (v4));
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    begin D.Step(3564); goto B3564 end;
  B3564:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3509); goto B3509 end;
  B3569:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(3607); goto B3607 end else begin D.Step(3572); goto B3572 end;
  B3572:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v1,31)] := Byte(0);
    v2 := D.Pool()+205;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v9);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 3597;
    D.Enter(24,D.Frame^);
    Exit;
  B3597:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,8);
    v3 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v3)+6)] := 1;
    D.ReturnFrame();
    Exit;
  B3607:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 31);
    if v2=0 then begin D.Step(3614); goto B3614 end else begin D.Step(3613); goto B3613 end;
  B3613:
    D.ReturnFrame();
    Exit;
  B3614:
    v1 := D.Pool()+221;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 3634;
    D.Enter(24,D.Frame^);
    Exit;
  B3634:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,31)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B3642, B3660, B3666, B3681, B3693, B3696, B3700, B3702, B3706, B3708, B3725, B3741, B3745, B3752, B3756, B3758, B3770, B3786, B3793, B3802, B3806, B3815, B3825, B3834, B3838, B3847, B3857, B3866, B3869, B3872, B3884, B3888, B3891, B3908, B3910, B3913, B3915;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3642: goto B3642;
      3660: goto B3660;
      3666: goto B3666;
      3681: goto B3681;
      3693: goto B3693;
      3696: goto B3696;
      3700: goto B3700;
      3702: goto B3702;
      3706: goto B3706;
      3708: goto B3708;
      3725: goto B3725;
      3741: goto B3741;
      3745: goto B3745;
      3752: goto B3752;
      3756: goto B3756;
      3758: goto B3758;
      3770: goto B3770;
      3786: goto B3786;
      3793: goto B3793;
      3802: goto B3802;
      3806: goto B3806;
      3815: goto B3815;
      3825: goto B3825;
      3834: goto B3834;
      3838: goto B3838;
      3847: goto B3847;
      3857: goto B3857;
      3866: goto B3866;
      3869: goto B3869;
      3872: goto B3872;
      3884: goto B3884;
      3888: goto B3888;
      3891: goto B3891;
      3908: goto B3908;
      3910: goto B3910;
      3913: goto B3913;
      3915: goto B3915;
    else D.Trap('invalid continuation') end;
  B3642:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Pool()+287;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 <> v6);
    D.Words[D.Check(D.Frame^+8)] := v7;
    if v7=0 then begin D.Step(3693); goto B3693 end else begin D.Step(3660); goto B3660 end;
  B3660:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(3693); goto B3693 end else begin D.Step(3666); goto B3666 end;
  B3666:
    v1 := D.Pool()+288;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(65);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3681;
    D.Enter(24,D.Frame^);
    Exit;
  B3681:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 and not (1);
    v4 := v3 or (2);
    D.Words[D.Check(Int64(v1)+13)] := v4;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(3693); goto B3693 end;
  B3693:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(3700); goto B3700 end end else begin D.Step(3696); goto B3696 end;
  B3696:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 < 0);
    D.ResultWord(v3);
    begin D.Step(3700); goto B3700 end;
  B3700:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3706); goto B3706 end end else begin D.Step(3702); goto B3702 end;
  B3702:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Global(6)];
    v4 := Ord(v2 >= v3);
    D.ResultWord(v4);
    begin D.Step(3706); goto B3706 end;
  B3706:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3741); goto B3741 end else begin D.Step(3708); goto B3708 end;
  B3708:
    v1 := D.Pool()+237;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(66);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 3725;
    D.Enter(24,D.Frame^);
    Exit;
  B3725:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+12)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Pool()+305;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+13)] := 0;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3741:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3786); goto B3786 end else begin D.Step(3745); goto B3745 end;
  B3745:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := -(1);
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3756); goto B3756 end end else begin D.Step(3752); goto B3752 end;
  B3752:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Global(6)];
    v4 := Ord(v2 >= v3);
    D.ResultWord(v4);
    begin D.Step(3756); goto B3756 end;
  B3756:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3786); goto B3786 end else begin D.Step(3758); goto B3758 end;
  B3758:
    v1 := D.Pool()+254;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(54);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3770;
    D.Enter(24,D.Frame^);
    Exit;
  B3770:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+12)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Pool()+306;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+13)] := 0;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3786:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 and not (63);
    if v3=0 then begin D.Step(3802); goto B3802 end else begin D.Step(3793); goto B3793 end;
  B3793:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 and (63);
    D.Words[D.Check(Int64(v1)+13)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(3802); goto B3802 end;
  B3802:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 3;
    begin D.Step(3806); goto B3806 end;
  B3806:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    if v4=0 then begin D.Step(3825); goto B3825 end else begin D.Step(3815); goto B3815 end;
  B3815:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>3) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 0;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(3825); goto B3825 end;
  B3825:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3806); goto B3806 end else begin D.Step(3834); goto B3834 end;
  B3834:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(3838); goto B3838 end;
  B3838:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    if v4=0 then begin D.Step(3857); goto B3857 end else begin D.Step(3847); goto B3847 end;
  B3847:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>1) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 0;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(3857); goto B3857 end;
  B3857:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3838); goto B3838 end else begin D.Step(3866); goto B3866 end;
  B3866:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(3888); goto B3888 end else begin D.Step(3869); goto B3869 end;
  B3869:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3888); goto B3888 end else begin D.Step(3872); goto B3872 end;
  B3872:
    v1 := D.Pool()+254;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(54);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3884;
    D.Enter(24,D.Frame^);
    Exit;
  B3884:
    D.Release(1);
    begin D.Step(3910); goto B3910 end;
  B3888:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(3910); goto B3910 end else begin D.Step(3891); goto B3891 end;
  B3891:
    v1 := D.Pool()+268;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(75);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 3908;
    D.Enter(24,D.Frame^);
    Exit;
  B3908:
    D.Release(3);
    begin D.Step(3910); goto B3910 end;
  B3910:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(3915); goto B3915 end else begin D.Step(3913); goto B3913 end;
  B3913:
    PC := 3915;
    D.Enter(44,D.Frame^);
    Exit;
  B3915:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B3917, B3928, B3936, B3944, B3961, B3969, B3978, B3985, B3995, B4003, B4005;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3917: goto B3917;
      3928: goto B3928;
      3936: goto B3936;
      3944: goto B3944;
      3961: goto B3961;
      3969: goto B3969;
      3978: goto B3978;
      3985: goto B3985;
      3995: goto B3995;
      4003: goto B4003;
      4005: goto B4005;
    else D.Trap('invalid continuation') end;
  B3917:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(4005); goto B4005 end else begin D.Step(3928); goto B3928 end;
  B3928:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+307;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(4005); goto B4005 end else begin D.Step(3936); goto B3936 end;
  B3936:
    v1 := D.Words[D.Global(30)];
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3944;
    D.Enter(31,D.Frame^);
    Exit;
  B3944:
    v1 := D.Words[D.Global(34)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := D.Words[D.Global(35)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v1) + (v3));
    Dec(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+13)];
    v8 := 16 and (v7);
    v9 := Ord(v8=0);
    if v9=0 then begin D.ResultWord(0); begin D.Step(3969); goto B3969 end end else begin D.Step(3961); goto B3961 end;
  B3961:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Global(29)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3969;
    D.Enter(33,D.Frame^);
    Exit;
  B3969:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := 4 and (v2);
    v4 := Ord(v3 <> 0);
    v5 := D.Argument();
    v6 := Ord(v5 <> v4);
    if v6=0 then begin D.Step(4005); goto B4005 end else begin D.Step(3978); goto B3978 end;
  B3978:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := 4 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3995); goto B3995 end else begin D.Step(3985); goto B3985 end;
  B3985:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 or (4);
    v4 := v3 and not (2);
    D.Words[D.Check(Int64(v1)+13)] := v4;
    begin D.Step(4003); goto B4003 end;
  B3995:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 and not (4);
    v4 := v3 or (2);
    D.Words[D.Check(Int64(v1)+13)] := v4;
    begin D.Step(4003); goto B4003 end;
  B4003:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4005:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B4007, B4026, B4030, B4043, B4050, B4051, B4060, B4065, B4077, B4095, B4106, B4112, B4117, B4122, B4128, B4143, B4150, B4152, B4159, B4161, B4164, B4176, B4182, B4189, B4196, B4208, B4210, B4211, B4236, B4244, B4255, B4269, B4275, B4282, B4289, B4295, B4297, B4305, B4307, B4324, B4335, B4343, B4345, B4356, B4358, B4359, B4368, B4370, B4378, B4387, B4400, B4402, B4407, B4410, B4422;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      4007: goto B4007;
      4026: goto B4026;
      4030: goto B4030;
      4043: goto B4043;
      4050: goto B4050;
      4051: goto B4051;
      4060: goto B4060;
      4065: goto B4065;
      4077: goto B4077;
      4095: goto B4095;
      4106: goto B4106;
      4112: goto B4112;
      4117: goto B4117;
      4122: goto B4122;
      4128: goto B4128;
      4143: goto B4143;
      4150: goto B4150;
      4152: goto B4152;
      4159: goto B4159;
      4161: goto B4161;
      4164: goto B4164;
      4176: goto B4176;
      4182: goto B4182;
      4189: goto B4189;
      4196: goto B4196;
      4208: goto B4208;
      4210: goto B4210;
      4211: goto B4211;
      4236: goto B4236;
      4244: goto B4244;
      4255: goto B4255;
      4269: goto B4269;
      4275: goto B4275;
      4282: goto B4282;
      4289: goto B4289;
      4295: goto B4295;
      4297: goto B4297;
      4305: goto B4305;
      4307: goto B4307;
      4324: goto B4324;
      4335: goto B4335;
      4343: goto B4343;
      4345: goto B4345;
      4356: goto B4356;
      4358: goto B4358;
      4359: goto B4359;
      4368: goto B4368;
      4370: goto B4370;
      4378: goto B4378;
      4387: goto B4387;
      4400: goto B4400;
      4402: goto B4402;
      4407: goto B4407;
      4410: goto B4410;
      4422: goto B4422;
    else D.Trap('invalid continuation') end;
  B4007:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Pool()+308;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v6);
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 4026;
    D.Invoke(D.Target(4),5);
    Exit;
  B4026:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4030;
    D.Enter(10,D.Frame^);
    Exit;
  B4030:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Pool()+310;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 4043;
    D.Enter(29,D.Frame^);
    Exit;
  B4043:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4051); goto B4051 end else begin D.Step(4050); goto B4050 end;
  B4050:
    D.ReturnFrame();
    Exit;
  B4051:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4122); goto B4122 end else begin D.Step(4060); goto B4060 end;
  B4060:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4122); goto B4122 end else begin D.Step(4065); goto B4065 end;
  B4065:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+17);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (4 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4077;
    D.Enter(43,v9);
    Exit;
  B4077:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(Int64(v2)+17);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Cardinal(v4) shl (4 and 31));
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Pool()+316;
    D.CompareText(v8,v9,v10,v11);
    v12 := Ord(v10 <> v11);
    if v12=0 then begin D.Step(4106); goto B4106 end else begin D.Step(4095); goto B4095 end;
  B4095:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+317;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+13)] := 12;
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(4106); goto B4106 end;
  B4106:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(4117); goto B4117 end else begin D.Step(4112); goto B4112 end;
  B4112:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+12)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(4117); goto B4117 end;
  B4117:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4182); goto B4182 end;
  B4122:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(2);
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4182); goto B4182 end else begin D.Step(4128); goto B4128 end;
  B4128:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+17);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (4 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+12)];
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(4182); goto B4182 end else begin D.Step(4143); goto B4143 end;
  B4143:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Global(29)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4150;
    D.Enter(33,D.Frame^);
    Exit;
  B4150:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4182); goto B4182 end else begin D.Step(4152); goto B4152 end;
  B4152:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4159;
    D.Enter(33,D.Frame^);
    Exit;
  B4159:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4182); goto B4182 end else begin D.Step(4161); goto B4161 end;
  B4161:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4164;
    D.Enter(13,D.Frame^);
    Exit;
  B4164:
    v1 := D.Pool()+318;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4176;
    D.Enter(29,D.Frame^);
    Exit;
  B4176:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    D.ReturnFrame();
    Exit;
  B4182:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4189;
    D.Enter(31,D.Frame^);
    Exit;
  B4189:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(4407); goto B4407 end else begin D.Step(4196); goto B4196 end;
  B4196:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+17);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (4 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4208;
    D.Enter(43,v9);
    Exit;
  B4208:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4211); goto B4211 end end else begin D.Step(4210); goto B4210 end;
  B4210:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    begin D.Step(4211); goto B4211 end;
  B4211:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(Int64(v2)+17);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Cardinal(v4) shl (4 and 31));
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Pool()+323;
    D.CompareText(v8,v9,v10,v11);
    v12 := Ord(v10 = v11);
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(Int64(v13)+13)];
    v15 := v14 and (1);
    v16 := Ord(v15 <> 0);
    v17 := Ord(v12 <> v16);
    if v17=0 then begin D.Step(4275); goto B4275 end else begin D.Step(4236); goto B4236 end;
  B4236:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+324;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4255); goto B4255 end else begin D.Step(4244); goto B4244 end;
  B4244:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 or (1);
    v4 := v3 and not (22);
    D.Words[D.Check(Int64(v1)+13)] := v4;
    begin D.Step(4275); goto B4275 end;
  B4255:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 and not (1);
    D.Words[D.Check(Int64(v1)+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := v5 and (22);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(4275); goto B4275 end else begin D.Step(4269); goto B4269 end;
  B4269:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 or (2);
    D.Words[D.Check(Int64(v1)+13)] := v3;
    begin D.Step(4275); goto B4275 end;
  B4275:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4402); goto B4402 end else begin D.Step(4282); goto B4282 end;
  B4282:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 and (22);
    if v3=0 then begin D.Step(4402); goto B4402 end else begin D.Step(4289); goto B4289 end;
  B4289:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4295;
    D.Enter(33,D.Frame^);
    Exit;
  B4295:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4305); goto B4305 end end else begin D.Step(4297); goto B4297 end;
  B4297:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(27)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4305;
    D.Enter(33,D.Frame^);
    Exit;
  B4305:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4345); goto B4345 end else begin D.Step(4307); goto B4307 end;
  B4307:
    v1 := D.Pool()+325;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(50);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 4324;
    D.Enter(24,D.Frame^);
    Exit;
  B4324:
    D.Release(3);
    v1 := D.Global(39);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4335;
    D.Enter(31,D.Frame^);
    Exit;
  B4335:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(27)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 4343;
    D.Enter(31,D.Frame^);
    Exit;
  B4343:
    D.Words[D.Global(13)] := 1;
    begin D.Step(4345); goto B4345 end;
  B4345:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+17);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (4 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v7);
    PC := 4356;
    D.Enter(45,v8);
    Exit;
  B4356:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4359); goto B4359 end end else begin D.Step(4358); goto B4358 end;
  B4358:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    begin D.Step(4359); goto B4359 end;
  B4359:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+12)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 4368;
    D.Enter(33,D.Frame^);
    Exit;
  B4368:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4402); goto B4402 end else begin D.Step(4370); goto B4370 end;
  B4370:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+338;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(4402); goto B4402 end else begin D.Step(4378); goto B4378 end;
  B4378:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4387;
    D.Enter(46,v6);
    Exit;
  B4387:
    v1 := D.Pool()+339;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4400;
    D.Enter(29,D.Frame^);
    Exit;
  B4400:
    D.Release(1);
    begin D.Step(4402); goto B4402 end;
  B4402:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4189); goto B4189 end;
  B4407:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4410;
    D.Enter(13,D.Frame^);
    Exit;
  B4410:
    v1 := D.Pool()+345;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4422;
    D.Enter(29,D.Frame^);
    Exit;
  B4422:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4425, B4448, B4468, B4479, B4484, B4486, B4494, B4497, B4500, B4509, B4520, B4525, B4527, B4530, B4536, B4545, B4554;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4425: goto B4425;
      4448: goto B4448;
      4468: goto B4468;
      4479: goto B4479;
      4484: goto B4484;
      4486: goto B4486;
      4494: goto B4494;
      4497: goto B4497;
      4500: goto B4500;
      4509: goto B4509;
      4520: goto B4520;
      4525: goto B4525;
      4527: goto B4527;
      4530: goto B4530;
      4536: goto B4536;
      4545: goto B4545;
      4554: goto B4554;
    else D.Trap('invalid continuation') end;
  B4425:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Check(D.Frame^+4);
    v3 := D.Check(D.Frame^+5);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(29)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 4448;
    D.Invoke(D.Target(9),3);
    Exit;
  B4448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(28)];
    v4 := D.Words[D.Global(29)];
    D.Store(v4);
    v5 := D.Take();
    if (v2<v5) or (v2>v5) then D.Trap('range');
    v6 := LongInt(Int64(v2) + (1));
    D.ForwardWords(v1,v3,v6);
    v7 := -(1);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4468;
    D.Enter(46,D.Frame^);
    Exit;
  B4468:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(4509); goto B4509 end else begin D.Step(4479); goto B4479 end;
  B4479:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4484;
    D.Enter(33,D.Frame^);
    Exit;
  B4484:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4500); goto B4500 end else begin D.Step(4486); goto B4486 end;
  B4486:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := -(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4494;
    D.Enter(46,D.Frame^);
    Exit;
  B4494:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(4500); goto B4500 end else begin D.Step(4497); goto B4497 end;
  B4497:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4500;
    D.Enter(19,D.Frame^);
    Exit;
  B4500:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4479); goto B4479 end else begin D.Step(4509); goto B4509 end;
  B4509:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(4545); goto B4545 end else begin D.Step(4520); goto B4520 end;
  B4520:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4525;
    D.Enter(33,D.Frame^);
    Exit;
  B4525:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4536); goto B4536 end else begin D.Step(4527); goto B4527 end;
  B4527:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4530;
    D.Enter(19,D.Frame^);
    Exit;
  B4530:
    v1 := -(1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4536;
    D.Enter(46,D.Frame^);
    Exit;
  B4536:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4520); goto B4520 end else begin D.Step(4545); goto B4545 end;
  B4545:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 4554;
    D.Invoke(D.Target(9),3);
    Exit;
  B4554:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B4555, B4569, B4573, B4587, B4591, B4600;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4555: goto B4555;
      4569: goto B4569;
      4573: goto B4573;
      4587: goto B4587;
      4591: goto B4591;
      4600: goto B4600;
    else D.Trap('invalid continuation') end;
  B4555:
    v1 := D.Pool()+350;
    v2 := D.Reserve(0);
    v3 := D.Pool()+73;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4569;
    D.Enter(23,D.Frame^);
    Exit;
  B4569:
    D.Release(1);
    PC := 4573;
    D.Enter(37,D.Frame^);
    Exit;
  B4573:
    v1 := D.Pool()+357;
    v2 := D.Reserve(0);
    v3 := D.Pool()+73;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4587;
    D.Enter(23,D.Frame^);
    Exit;
  B4587:
    D.Release(1);
    PC := 4591;
    D.Enter(42,D.Frame^);
    Exit;
  B4591:
    v1 := D.Pool()+363;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4600;
    D.Enter(23,D.Frame^);
    Exit;
  B4600:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B4601, B4618, B4625, B4631, B4642, B4645, B4647, B4659, B4669, B4673, B4685, B4695, B4699, B4703, B4712;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4601: goto B4601;
      4618: goto B4618;
      4625: goto B4625;
      4631: goto B4631;
      4642: goto B4642;
      4645: goto B4645;
      4647: goto B4647;
      4659: goto B4659;
      4669: goto B4669;
      4673: goto B4673;
      4685: goto B4685;
      4695: goto B4695;
      4699: goto B4699;
      4703: goto B4703;
      4712: goto B4712;
    else D.Trap('invalid continuation') end;
  B4601:
    D.Reserve(4);
    v1 := D.Pool()+394;
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(4712); goto B4712 end else begin D.Step(4618); goto B4618 end;
  B4618:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Global(33)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4625;
    D.Enter(33,D.Frame^);
    Exit;
  B4625:
    D.SaveValues();
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4631;
    D.Enter(33,D.Frame^);
    Exit;
  B4631:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v2));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(4699); goto B4699 end else begin D.Step(4642); goto B4642 end;
  B4642:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4645:
    begin D.Step(4703); goto B4703 end;
  B4647:
    v1 := D.Pool()+364;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(59);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4659;
    D.Enter(24,D.Frame^);
    Exit;
  B4659:
    D.Release(1);
    v1 := D.Global(36);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4669;
    D.Enter(30,D.Frame^);
    Exit;
  B4669:
    D.Words[D.Global(13)] := 1;
    begin D.Step(4703); goto B4703 end;
  B4673:
    v1 := D.Pool()+379;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(59);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4685;
    D.Enter(24,D.Frame^);
    Exit;
  B4685:
    D.Release(1);
    v1 := D.Global(37);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4695;
    D.Enter(31,D.Frame^);
    Exit;
  B4695:
    D.Words[D.Global(13)] := 1;
    begin D.Step(4703); goto B4703 end;
  B4699:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B4703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4618); goto B4618 end else begin D.Step(4712); goto B4712 end;
  B4712:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B4713, B4726, B4732, B4734, B4739, B4751, B4759, B4775, B4780, B4792, B4801, B4809, B4820, B4825, B4833, B4847, B4859, B4875, B4894, B4906, B4908, B4913, B4918, B4926, B4932, B4944, B4952, B4964, B4966, B4969, B4972, B4974, B4979, B4987;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4713: goto B4713;
      4726: goto B4726;
      4732: goto B4732;
      4734: goto B4734;
      4739: goto B4739;
      4751: goto B4751;
      4759: goto B4759;
      4775: goto B4775;
      4780: goto B4780;
      4792: goto B4792;
      4801: goto B4801;
      4809: goto B4809;
      4820: goto B4820;
      4825: goto B4825;
      4833: goto B4833;
      4847: goto B4847;
      4859: goto B4859;
      4875: goto B4875;
      4894: goto B4894;
      4906: goto B4906;
      4908: goto B4908;
      4913: goto B4913;
      4918: goto B4918;
      4926: goto B4926;
      4932: goto B4932;
      4944: goto B4944;
      4952: goto B4952;
      4964: goto B4964;
      4966: goto B4966;
      4969: goto B4969;
      4972: goto B4972;
      4974: goto B4974;
      4979: goto B4979;
      4987: goto B4987;
    else D.Trap('invalid continuation') end;
  B4713:
    D.Reserve(10);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    begin D.Step(4726); goto B4726 end;
  B4726:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4732;
    D.Enter(21,D.Frame^);
    Exit;
  B4732:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4974); goto B4974 end else begin D.Step(4734); goto B4734 end;
  B4734:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4751); goto B4751 end else begin D.Step(4739); goto B4739 end;
  B4739:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(8) + (v1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Pool()+398;
    D.ForwardWords(v3,v4,2);
    begin D.Step(4759); goto B4759 end;
  B4751:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Pool()+400;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(4759); goto B4759 end;
  B4759:
    v1 := D.Pool()+401;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(68);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 4775;
    D.Enter(24,D.Frame^);
    Exit;
  B4775:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4780;
    D.Enter(7,D.Frame^);
    Exit;
  B4780:
    v1 := D.Pool()+419;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4792;
    D.Enter(29,D.Frame^);
    Exit;
  B4792:
    D.Release(1);
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4820); goto B4820 end else begin D.Step(4801); goto B4801 end;
  B4801:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+10)] := v3;
    PC := 4809;
    D.Enter(35,D.Frame^);
    Exit;
  B4809:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(4908); goto B4908 end;
  B4820:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4833); goto B4833 end else begin D.Step(4825); goto B4825 end;
  B4825:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 4833;
    D.Invoke(D.Target(9),1);
    Exit;
  B4833:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := SarLongInt(v2,10 and 31);
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4096);
    PC := 4847;
    D.Enter(2,D.Frame^);
    Exit;
  B4847:
    v1 := D.Pool()+424;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4859;
    D.Enter(29,D.Frame^);
    Exit;
  B4859:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 and (1023);
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+10)] := v4;
    PC := 4875;
    D.Enter(35,D.Frame^);
    Exit;
  B4875:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v3 and (1023);
    if (v4<0) or (v4>1023) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v2)+(v4))] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(4096);
    PC := 4894;
    D.Enter(3,D.Frame^);
    Exit;
  B4894:
    v1 := D.Pool()+431;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4906;
    D.Enter(29,D.Frame^);
    Exit;
  B4906:
    D.Release(1);
    begin D.Step(4908); goto B4908 end;
  B4908:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4966); goto B4966 end else begin D.Step(4913); goto B4913 end;
  B4913:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4926); goto B4926 end else begin D.Step(4918); goto B4918 end;
  B4918:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 4926;
    D.Invoke(D.Target(9),1);
    Exit;
  B4926:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 4932;
    D.Enter(2,D.Frame^);
    Exit;
  B4932:
    v1 := D.Pool()+438;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4944;
    D.Enter(29,D.Frame^);
    Exit;
  B4944:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 4952;
    D.Enter(3,D.Frame^);
    Exit;
  B4952:
    v1 := D.Pool()+443;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4964;
    D.Enter(29,D.Frame^);
    Exit;
  B4964:
    D.Release(1);
    begin D.Step(4966); goto B4966 end;
  B4966:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(4726); goto B4726 end else begin D.Step(4969); goto B4969 end;
  B4969:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4972;
    D.Enter(8,D.Frame^);
    Exit;
  B4972:
    begin D.Step(4726); goto B4726 end;
  B4974:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4987); goto B4987 end else begin D.Step(4979); goto B4979 end;
  B4979:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 4987;
    D.Invoke(D.Target(9),2);
    Exit;
  B4987:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B4988, B5005, B5012, B5018, B5030, B5041, B5044, B5046, B5060, B5064, B5078, B5088, B5092, B5106, B5110, B5113, B5125, B5139, B5149, B5153, B5165, B5175, B5179, B5190, B5195, B5197, B5201, B5210;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4988: goto B4988;
      5005: goto B5005;
      5012: goto B5012;
      5018: goto B5018;
      5030: goto B5030;
      5041: goto B5041;
      5044: goto B5044;
      5046: goto B5046;
      5060: goto B5060;
      5064: goto B5064;
      5078: goto B5078;
      5088: goto B5088;
      5092: goto B5092;
      5106: goto B5106;
      5110: goto B5110;
      5113: goto B5113;
      5125: goto B5125;
      5139: goto B5139;
      5149: goto B5149;
      5153: goto B5153;
      5165: goto B5165;
      5175: goto B5175;
      5179: goto B5179;
      5190: goto B5190;
      5195: goto B5195;
      5197: goto B5197;
      5201: goto B5201;
      5210: goto B5210;
    else D.Trap('invalid continuation') end;
  B4988:
    D.Reserve(4);
    v1 := D.Pool()+518;
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5210); goto B5210 end else begin D.Step(5005); goto B5005 end;
  B5005:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(27)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5012;
    D.Enter(33,D.Frame^);
    Exit;
  B5012:
    D.SaveValues();
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5018;
    D.Enter(33,D.Frame^);
    Exit;
  B5018:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v2));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Global(30)];
    v7 := D.Words[D.Global(31)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 5030;
    D.Enter(33,D.Frame^);
    Exit;
  B5030:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord((v5>=0) and (v5<=7));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(5197); goto B5197 end else begin D.Step(5041); goto B5041 end;
  B5041:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5044:
    begin D.Step(5201); goto B5201 end;
  B5046:
    D.Words[D.Global(3)] := 1;
    v1 := D.Pool()+448;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5060;
    D.Enter(24,D.Frame^);
    Exit;
  B5060:
    D.Release(1);
    begin D.Step(5201); goto B5201 end;
  B5064:
    D.Words[D.Global(3)] := 1;
    v1 := D.Pool()+455;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5078;
    D.Enter(24,D.Frame^);
    Exit;
  B5078:
    D.Release(1);
    v1 := D.Global(39);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5088;
    D.Enter(31,D.Frame^);
    Exit;
  B5088:
    D.Words[D.Global(13)] := 1;
    begin D.Step(5201); goto B5201 end;
  B5092:
    D.Words[D.Global(3)] := 1;
    v1 := D.Pool()+468;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(44);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5106;
    D.Enter(24,D.Frame^);
    Exit;
  B5106:
    D.Release(1);
    begin D.Step(5201); goto B5201 end;
  B5110:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5113;
    D.Enter(19,D.Frame^);
    Exit;
  B5113:
    v1 := D.Pool()+480;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5125;
    D.Enter(24,D.Frame^);
    Exit;
  B5125:
    D.Release(1);
    v1 := D.Pool()+488;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5139;
    D.Enter(24,D.Frame^);
    Exit;
  B5139:
    D.Release(1);
    v1 := D.Global(39);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5149;
    D.Enter(31,D.Frame^);
    Exit;
  B5149:
    D.Words[D.Global(13)] := 1;
    begin D.Step(5201); goto B5201 end;
  B5153:
    v1 := D.Pool()+501;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5165;
    D.Enter(24,D.Frame^);
    Exit;
  B5165:
    D.Release(1);
    v1 := D.Global(38);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5175;
    D.Enter(30,D.Frame^);
    Exit;
  B5175:
    D.Words[D.Global(13)] := 1;
    begin D.Step(5201); goto B5201 end;
  B5179:
    v1 := D.Pool()+514;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5190;
    D.Enter(24,D.Frame^);
    Exit;
  B5190:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5195;
    D.Enter(19,D.Frame^);
    Exit;
  B5195:
    begin D.Step(5201); goto B5201 end;
  B5197:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B5201:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5005); goto B5005 end else begin D.Step(5210); goto B5210 end;
  B5210:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B5211, B5217, B5221, B5224, B5226, B5236, B5238, B5240, B5247, B5264, B5272, B5279, B5289, B5291, B5296, B5299, B5309;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5211: goto B5211;
      5217: goto B5217;
      5221: goto B5221;
      5224: goto B5224;
      5226: goto B5226;
      5236: goto B5236;
      5238: goto B5238;
      5240: goto B5240;
      5247: goto B5247;
      5264: goto B5264;
      5272: goto B5272;
      5279: goto B5279;
      5289: goto B5289;
      5291: goto B5291;
      5296: goto B5296;
      5299: goto B5299;
      5309: goto B5309;
    else D.Trap('invalid continuation') end;
  B5211:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.ResultWord(0);
    PC := 5217;
    D.Enter(10,D.Frame^);
    Exit;
  B5217:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(14)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5224); goto B5224 end end else begin D.Step(5221); goto B5221 end;
  B5221:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(5224); goto B5224 end;
  B5224:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5238); goto B5238 end else begin D.Step(5226); goto B5226 end;
  B5226:
    v1 := D.Pool()+530;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5236;
    D.Enter(29,D.Frame^);
    Exit;
  B5236:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5238:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(5240); goto B5240 end;
  B5240:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(5296); goto B5296 end else begin D.Step(5247); goto B5247 end;
  B5247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+17);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (4 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Pool()+526;
    D.CompareText(v7,v8,v9,v10);
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(5291); goto B5291 end else begin D.Step(5264); goto B5264 end;
  B5264:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := 5 and (v2);
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(5291); goto B5291 end else begin D.Step(5272); goto B5272 end;
  B5272:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 5279;
    D.Enter(13,D.Frame^);
    Exit;
  B5279:
    v1 := D.Pool()+536;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5289;
    D.Enter(29,D.Frame^);
    Exit;
  B5289:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5291:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(5240); goto B5240 end;
  B5296:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 5299;
    D.Enter(13,D.Frame^);
    Exit;
  B5299:
    v1 := D.Pool()+543;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5309;
    D.Enter(29,D.Frame^);
    Exit;
  B5309:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B5311, B5331, B5332, B5334, B5337, B5351, B5353, B5357, B5359, B5366, B5368, B5386, B5390, B5408, B5410, B5428, B5432, B5433, B5437, B5453, B5455, B5459, B5462, B5465, B5473, B5487, B5492, B5505, B5508, B5511, B5514, B5526, B5529, B5535, B5539, B5541, B5575, B5583, B5593, B5606, B5621, B5633, B5653, B5657, B5683, B5685, B5708, B5721, B5741, B5746, B5751, B5754, B5767, B5769;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      5311: goto B5311;
      5331: goto B5331;
      5332: goto B5332;
      5334: goto B5334;
      5337: goto B5337;
      5351: goto B5351;
      5353: goto B5353;
      5357: goto B5357;
      5359: goto B5359;
      5366: goto B5366;
      5368: goto B5368;
      5386: goto B5386;
      5390: goto B5390;
      5408: goto B5408;
      5410: goto B5410;
      5428: goto B5428;
      5432: goto B5432;
      5433: goto B5433;
      5437: goto B5437;
      5453: goto B5453;
      5455: goto B5455;
      5459: goto B5459;
      5462: goto B5462;
      5465: goto B5465;
      5473: goto B5473;
      5487: goto B5487;
      5492: goto B5492;
      5505: goto B5505;
      5508: goto B5508;
      5511: goto B5511;
      5514: goto B5514;
      5526: goto B5526;
      5529: goto B5529;
      5535: goto B5535;
      5539: goto B5539;
      5541: goto B5541;
      5575: goto B5575;
      5583: goto B5583;
      5593: goto B5593;
      5606: goto B5606;
      5621: goto B5621;
      5633: goto B5633;
      5653: goto B5653;
      5657: goto B5657;
      5683: goto B5683;
      5685: goto B5685;
      5708: goto B5708;
      5721: goto B5721;
      5741: goto B5741;
      5746: goto B5746;
      5751: goto B5751;
      5754: goto B5754;
      5767: goto B5767;
      5769: goto B5769;
    else D.Trap('invalid continuation') end;
  B5311:
    D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v3 := D.Words[D.Global(22)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(5332); goto B5332 end else begin D.Step(5331); goto B5331 end;
  B5331:
    D.ReturnFrame();
    Exit;
  B5332:
    PC := 5334;
    D.Enter(52,D.Frame^);
    Exit;
  B5334:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5433); goto B5433 end else begin D.Step(5337); goto B5337 end;
  B5337:
    v1 := D.Pool()+550;
    v2 := D.Reserve(0);
    v3 := D.Pool()+526;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5351;
    D.Enter(24,D.Frame^);
    Exit;
  B5351:
    D.Release(1);
    begin D.Step(5353); goto B5353 end;
  B5353:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5357;
    D.Enter(22,D.Frame^);
    Exit;
  B5357:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5432); goto B5432 end else begin D.Step(5359); goto B5359 end;
  B5359:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Global(29)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5366;
    D.Enter(33,D.Frame^);
    Exit;
  B5366:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5390); goto B5390 end else begin D.Step(5368); goto B5368 end;
  B5368:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Pool()+557;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5386;
    D.Invoke(D.Target(3),4);
    Exit;
  B5386:
    D.Release(2);
    begin D.Step(5410); goto B5410 end;
  B5390:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Pool()+558;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5408;
    D.Invoke(D.Target(3),4);
    Exit;
  B5408:
    D.Release(2);
    begin D.Step(5410); goto B5410 end;
  B5410:
    v1 := D.Pool()+560;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    v5 := D.Pool()+526;
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(39);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 5428;
    D.Enter(24,D.Frame^);
    Exit;
  B5428:
    D.Release(3);
    begin D.Step(5353); goto B5353 end;
  B5432:
    D.ReturnFrame();
    Exit;
  B5433:
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5437;
    D.Enter(10,D.Frame^);
    Exit;
  B5437:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v2 := D.Pool()+570;
    v3 := D.Reserve(0);
    v4 := D.Pool()+526;
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 5453;
    D.Enter(29,D.Frame^);
    Exit;
  B5453:
    D.Release(1);
    begin D.Step(5455); goto B5455 end;
  B5455:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5459;
    D.Enter(22,D.Frame^);
    Exit;
  B5459:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5746); goto B5746 end else begin D.Step(5462); goto B5462 end;
  B5462:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5465;
    D.Enter(36,D.Frame^);
    Exit;
  B5465:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(5508); goto B5508 end else begin D.Step(5473); goto B5473 end;
  B5473:
    v1 := D.Pool()+573;
    v2 := D.Reserve(0);
    v3 := D.Pool()+526;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5487;
    D.Enter(24,D.Frame^);
    Exit;
  B5487:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5492;
    D.Enter(13,D.Frame^);
    Exit;
  B5492:
    v1 := D.Pool()+579;
    v2 := D.Reserve(0);
    v3 := D.Pool()+526;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5505;
    D.Enter(29,D.Frame^);
    Exit;
  B5505:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B5508:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5511;
    D.Enter(7,D.Frame^);
    Exit;
  B5511:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(5529); goto B5529 end else begin D.Step(5514); goto B5514 end;
  B5514:
    v1 := D.Pool()+582;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5526;
    D.Enter(29,D.Frame^);
    Exit;
  B5526:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B5529:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5539); goto B5539 end end else begin D.Step(5535); goto B5535 end;
  B5535:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := v2 and (2);
    D.ResultWord(v3);
    begin D.Step(5539); goto B5539 end;
  B5539:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5721); goto B5721 end else begin D.Step(5541); goto B5541 end;
  B5541:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+17);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (4 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Reserve(2);
    v10 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v9)+1)] := v10;
    D.Words[D.Check(Int64(v9)+0)] := 31;
    v11 := D.Pool()+529;
    D.ResultWord(v11);
    D.ResultWord(2);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.RestoreValues(v12);
    D.ResultWord(0);
    PC := 5575;
    D.Invoke(D.Target(3),4);
    Exit;
  B5575:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(5657); goto B5657 end else begin D.Step(5583); goto B5583 end;
  B5583:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 or (4);
    v4 := v3 and not (2);
    D.Words[D.Check(Int64(v1)+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    PC := 5593;
    D.Enter(10,D.Frame^);
    Exit;
  B5593:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Pool()+587;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(22);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 5606;
    D.Enter(29,D.Frame^);
    Exit;
  B5606:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(Int64(v1)+17);
    v3 := D.Check(v2);
    if (0<0) or (0>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := LongInt(Cardinal(0) shl (4 and 31));
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 5621;
    D.Enter(13,D.Frame^);
    Exit;
  B5621:
    v1 := D.Pool()+593;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5633;
    D.Enter(29,D.Frame^);
    Exit;
  B5633:
    D.Release(1);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Pool()+599;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5653;
    D.Invoke(D.Target(3),4);
    Exit;
  B5653:
    D.Release(2);
    begin D.Step(5685); goto B5685 end;
  B5657:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := v2 or (2);
    v4 := v3 and not (4);
    D.Words[D.Check(Int64(v1)+13)] := v4;
    v5 := D.Reserve(2);
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.Words[D.Check(Int64(v5)+0)] := 79;
    v7 := D.Pool()+600;
    v8 := -(1);
    D.ResultWord(v7);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v8);
    PC := 5683;
    D.Invoke(D.Target(3),4);
    Exit;
  B5683:
    D.Release(2);
    begin D.Step(5685); goto B5685 end;
  B5685:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+12)] := v2;
    v3 := D.Pool()+602;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v6);
    v7 := D.Pool()+526;
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v8);
    D.ResultWord(v3);
    D.ResultWord(36);
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 5708;
    D.Enter(24,D.Frame^);
    Exit;
  B5708:
    D.Release(4);
    v1 := D.Words[D.Global(34)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(35)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v2));
    Dec(D.Words[D.Check(v4)],1);
    begin D.Step(5455); goto B5455 end;
  B5721:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+17);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Cardinal(v3) shl (4 and 31));
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+13)];
    v9 := v8 or (1);
    D.Words[D.Check(Int64(v7)+13)] := v9;
    v10 := D.Words[D.Global(9)];
    v11 := D.Words[D.Global(10)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 5741;
    D.Enter(31,D.Frame^);
    Exit;
  B5741:
    D.Words[D.Global(13)] := 1;
    begin D.Step(5455); goto B5455 end;
  B5746:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5769); goto B5769 end else begin D.Step(5751); goto B5751 end;
  B5751:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5754;
    D.Enter(13,D.Frame^);
    Exit;
  B5754:
    v1 := D.Pool()+612;
    v2 := D.Reserve(0);
    v3 := D.Pool()+526;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5767;
    D.Enter(29,D.Frame^);
    Exit;
  B5767:
    D.Release(1);
    begin D.Step(5769); goto B5769 end;
  B5769:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B5770, B5787, B5796, B5803, B5805, B5814, B5817, B5820, B5834, B5840, B5866, B5883, B5895, B5902, B5909, B5911, B5918, B5920, B5929;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5770: goto B5770;
      5787: goto B5787;
      5796: goto B5796;
      5803: goto B5803;
      5805: goto B5805;
      5814: goto B5814;
      5817: goto B5817;
      5820: goto B5820;
      5834: goto B5834;
      5840: goto B5840;
      5866: goto B5866;
      5883: goto B5883;
      5895: goto B5895;
      5902: goto B5902;
      5909: goto B5909;
      5911: goto B5911;
      5918: goto B5918;
      5920: goto B5920;
      5929: goto B5929;
    else D.Trap('invalid continuation') end;
  B5770:
    D.Reserve(4);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 1;
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 1);
    if v4=0 then begin D.Step(5929); goto B5929 end else begin D.Step(5787); goto B5787 end;
  B5787:
    v1 := D.Words[D.Global(34)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(35)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    if v4=0 then begin D.Step(5920); goto B5920 end else begin D.Step(5796); goto B5796 end;
  B5796:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Global(29)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5803;
    D.Enter(33,D.Frame^);
    Exit;
  B5803:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(5814); goto B5814 end end else begin D.Step(5805); goto B5805 end;
  B5805:
    v1 := D.Words[D.Global(34)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(35)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := Ord(v4 < 0);
    D.ResultWord(v5);
    begin D.Step(5814); goto B5814 end;
  B5814:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5920); goto B5920 end else begin D.Step(5817); goto B5817 end;
  B5817:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5820;
    D.Enter(7,D.Frame^);
    Exit;
  B5820:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+615;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 5834;
    D.Enter(29,D.Frame^);
    Exit;
  B5834:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5920); goto B5920 end else begin D.Step(5840); goto B5840 end;
  B5840:
    v1 := D.Pool()+620;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := D.Words[D.Global(34)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Global(35)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v9))];
    v12 := LongInt(Int64(v7) - (v11));
    D.Store(v12);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 5866;
    D.Enter(24,D.Frame^);
    Exit;
  B5866:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Global(34)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(35)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v4))];
    v7 := LongInt(Int64(v2) - (v6));
    D.Words[D.Check(Int64(v1)+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5883;
    D.Enter(8,D.Frame^);
    Exit;
  B5883:
    v1 := D.Pool()+625;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5895;
    D.Enter(29,D.Frame^);
    Exit;
  B5895:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5911); goto B5911 end else begin D.Step(5902); goto B5902 end;
  B5902:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(27)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5909;
    D.Enter(30,D.Frame^);
    Exit;
  B5909:
    begin D.Step(5918); goto B5918 end;
  B5911:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(27)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5918;
    D.Enter(31,D.Frame^);
    Exit;
  B5918:
    D.Words[D.Global(3)] := 1;
    begin D.Step(5920); goto B5920 end;
  B5920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5787); goto B5787 end else begin D.Step(5929); goto B5929 end;
  B5929:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B5930, B5944, B5948, B5962, B5966, B5980, B5984, B5998, B6002, B6016, B6020, B6029;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5930: goto B5930;
      5944: goto B5944;
      5948: goto B5948;
      5962: goto B5962;
      5966: goto B5966;
      5980: goto B5980;
      5984: goto B5984;
      5998: goto B5998;
      6002: goto B6002;
      6016: goto B6016;
      6020: goto B6020;
      6029: goto B6029;
    else D.Trap('invalid continuation') end;
  B5930:
    v1 := D.Pool()+630;
    v2 := D.Reserve(0);
    v3 := D.Pool()+73;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5944;
    D.Enter(23,D.Frame^);
    Exit;
  B5944:
    D.Release(1);
    PC := 5948;
    D.Enter(48,D.Frame^);
    Exit;
  B5948:
    v1 := D.Pool()+636;
    v2 := D.Reserve(0);
    v3 := D.Pool()+73;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5962;
    D.Enter(23,D.Frame^);
    Exit;
  B5962:
    D.Release(1);
    PC := 5966;
    D.Enter(49,D.Frame^);
    Exit;
  B5966:
    v1 := D.Pool()+645;
    v2 := D.Reserve(0);
    v3 := D.Pool()+73;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5980;
    D.Enter(23,D.Frame^);
    Exit;
  B5980:
    D.Release(1);
    PC := 5984;
    D.Enter(50,D.Frame^);
    Exit;
  B5984:
    v1 := D.Pool()+651;
    v2 := D.Reserve(0);
    v3 := D.Pool()+73;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5998;
    D.Enter(23,D.Frame^);
    Exit;
  B5998:
    D.Release(1);
    PC := 6002;
    D.Enter(51,D.Frame^);
    Exit;
  B6002:
    v1 := D.Pool()+661;
    v2 := D.Reserve(0);
    v3 := D.Pool()+73;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6016;
    D.Enter(23,D.Frame^);
    Exit;
  B6016:
    D.Release(1);
    PC := 6020;
    D.Enter(53,D.Frame^);
    Exit;
  B6020:
    v1 := D.Pool()+666;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6029;
    D.Enter(23,D.Frame^);
    Exit;
  B6029:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B6030, B6035, B6041, B6043, B6046, B6053, B6056;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6030: goto B6030;
      6035: goto B6035;
      6041: goto B6041;
      6043: goto B6043;
      6046: goto B6046;
      6053: goto B6053;
      6056: goto B6056;
    else D.Trap('invalid continuation') end;
  B6030:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(6041); goto B6041 end end else begin D.Step(6035); goto B6035 end;
  B6035:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := KronosDivide(v1,100,kdMod);
    v3 := Ord(v2 = 11);
    D.ResultWord(v3);
    begin D.Step(6041); goto B6041 end;
  B6041:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6046); goto B6046 end else begin D.Step(6043); goto B6043 end;
  B6043:
    D.ResultWord(115);
    D.ReturnFrame();
    Exit;
  B6046:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := KronosDivide(v1,10,kdMod);
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(6056); goto B6056 end else begin D.Step(6053); goto B6053 end;
  B6053:
    D.ResultWord(32);
    D.ReturnFrame();
    Exit;
  B6056:
    D.ResultWord(115);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B6059, B6065, B6080, B6085, B6087, B6093, B6108, B6113, B6115, B6121, B6136, B6141, B6143, B6149, B6164, B6169, B6171;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6059: goto B6059;
      6065: goto B6065;
      6080: goto B6080;
      6085: goto B6085;
      6087: goto B6087;
      6093: goto B6093;
      6108: goto B6108;
      6113: goto B6113;
      6115: goto B6115;
      6121: goto B6121;
      6136: goto B6136;
      6141: goto B6141;
      6143: goto B6143;
      6149: goto B6149;
      6164: goto B6164;
      6169: goto B6169;
      6171: goto B6171;
    else D.Trap('invalid continuation') end;
  B6059:
    v1 := D.Words[D.Global(36)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6087); goto B6087 end else begin D.Step(6065); goto B6065 end;
  B6065:
    v1 := D.Pool()+667;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(36)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Global(36)];
    D.ResultWord(v4);
    PC := 6080;
    D.Enter(55,D.Frame^);
    Exit;
  B6080:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(1);
    PC := 6085;
    D.Enter(24,D.Frame^);
    Exit;
  B6085:
    D.Release(2);
    begin D.Step(6087); goto B6087 end;
  B6087:
    v1 := D.Words[D.Global(37)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6115); goto B6115 end else begin D.Step(6093); goto B6093 end;
  B6093:
    v1 := D.Pool()+676;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(37)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Global(37)];
    D.ResultWord(v4);
    PC := 6108;
    D.Enter(55,D.Frame^);
    Exit;
  B6108:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(1);
    PC := 6113;
    D.Enter(24,D.Frame^);
    Exit;
  B6113:
    D.Release(2);
    begin D.Step(6115); goto B6115 end;
  B6115:
    v1 := D.Words[D.Global(38)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6143); goto B6143 end else begin D.Step(6121); goto B6121 end;
  B6121:
    v1 := D.Pool()+685;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(38)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Global(38)];
    D.ResultWord(v4);
    PC := 6136;
    D.Enter(55,D.Frame^);
    Exit;
  B6136:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(1);
    PC := 6141;
    D.Enter(24,D.Frame^);
    Exit;
  B6141:
    D.Release(2);
    begin D.Step(6143); goto B6143 end;
  B6143:
    v1 := D.Words[D.Global(39)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6171); goto B6171 end else begin D.Step(6149); goto B6149 end;
  B6149:
    v1 := D.Pool()+694;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(39)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Global(39)];
    D.ResultWord(v4);
    PC := 6164;
    D.Enter(55,D.Frame^);
    Exit;
  B6164:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(1);
    PC := 6169;
    D.Enter(24,D.Frame^);
    Exit;
  B6169:
    D.Release(2);
    begin D.Step(6171); goto B6171 end;
  B6171:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B6172, B6193, B6199, B6214, B6216, B6222, B6223, B6230, B6232, B6238, B6244, B6250, B6251, B6256;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6172: goto B6172;
      6193: goto B6193;
      6199: goto B6199;
      6214: goto B6214;
      6216: goto B6216;
      6222: goto B6222;
      6223: goto B6223;
      6230: goto B6230;
      6232: goto B6232;
      6238: goto B6238;
      6244: goto B6244;
      6250: goto B6250;
      6251: goto B6251;
      6256: goto B6256;
    else D.Trap('invalid continuation') end;
  B6172:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Check(D.Frame^+8);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Pool()+703;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(2);
    PC := 6193;
    D.Invoke(D.Target(1),1);
    Exit;
  B6193:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6216); goto B6216 end else begin D.Step(6199); goto B6199 end;
  B6199:
    v1 := D.Check(D.Frame^+8);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+704;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 6214;
    D.Invoke(D.Target(1),2);
    Exit;
  B6214:
    D.Release(1);
    begin D.Step(6216); goto B6216 end;
  B6216:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6223); goto B6223 end else begin D.Step(6222); goto B6222 end;
  B6222:
    D.ReturnFrame();
    Exit;
  B6223:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    PC := 6230;
    D.Enter(25,D.Frame^);
    Exit;
  B6230:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6251); goto B6251 end else begin D.Step(6232); goto B6232 end;
  B6232:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6238;
    D.Invoke(D.Target(1),31);
    Exit;
  B6238:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(30);
    PC := 6244;
    D.Invoke(D.Target(1),37);
    Exit;
  B6244:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6223); goto B6223 end else begin D.Step(6250); goto B6250 end;
  B6250:
    D.ReturnFrame();
    Exit;
  B6251:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 6256;
    D.Invoke(D.Target(1),3);
    Exit;
  B6256:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B6257, B6263, B6270, B6273;
  var v1, v2: LongInt;
  begin
    case PC of
      6257: goto B6257;
      6263: goto B6263;
      6270: goto B6270;
      6273: goto B6273;
    else D.Trap('invalid continuation') end;
  B6257:
    D.Reserve(2);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(6263); goto B6263 end;
  B6263:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    PC := 6270;
    D.Enter(25,D.Frame^);
    Exit;
  B6270:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6263); goto B6263 end else begin D.Step(6273); goto B6273 end;
  B6273:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B6274, B6296, B6312, B6331, B6370, B6382, B6390, B6403, B6408, B6409, B6426, B6433, B6434, B6443, B6454, B6459, B6471, B6476, B6477, B6480;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      6274: goto B6274;
      6296: goto B6296;
      6312: goto B6312;
      6331: goto B6331;
      6370: goto B6370;
      6382: goto B6382;
      6390: goto B6390;
      6403: goto B6403;
      6408: goto B6408;
      6409: goto B6409;
      6426: goto B6426;
      6433: goto B6433;
      6434: goto B6434;
      6443: goto B6443;
      6454: goto B6454;
      6459: goto B6459;
      6471: goto B6471;
      6476: goto B6476;
      6477: goto B6477;
      6480: goto B6480;
    else D.Trap('invalid continuation') end;
  B6274:
    D.Reserve(6);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v3 := D.ExternalWord(D.Target(7),3);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(6443); goto B6443 end else begin D.Step(6296); goto B6296 end;
  B6296:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(7),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(6434); goto B6434 end else begin D.Step(6312); goto B6312 end;
  B6312:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(7),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Check(v5);
    if (0<0) or (0>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Bytes[D.ByteIndex(v7,0)];
    v9 := Ord(v8 = 62);
    if v9=0 then begin D.Step(6434); goto B6434 end else begin D.Step(6331); goto B6331 end;
  B6331:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.ExternalWord(D.Target(7),2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(7),3);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v4));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    v10 := D.ExternalWord(D.Target(7),2);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.ExternalWord(D.Target(7),3);
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := LongInt(Int64(v11) + (v11));
    v14 := LongInt(Int64(v10) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(1);
    D.ResultWord(v15);
    PC := 6370;
    D.Invoke(D.Target(3),9);
    Exit;
  B6370:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 62);
    D.Words[D.Check(D.Frame^+6)] := v3;
    if v3=0 then begin D.Step(6409); goto B6409 end else begin D.Step(6382); goto B6382 end;
  B6382:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6390;
    D.Invoke(D.Target(3),7);
    Exit;
  B6390:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+705;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(79);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 6403;
    D.Invoke(D.Target(1),1);
    Exit;
  B6403:
    v1 := D.ExternalWord(D.Target(1),8);
    if v1=0 then begin D.Step(6409); goto B6409 end else begin D.Step(6408); goto B6408 end;
  B6408:
    D.ReturnFrame();
    Exit;
  B6409:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (4));
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+706;
    D.ResultWord(v3);
    D.ResultWord(79);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 6426;
    D.Invoke(D.Target(1),2);
    Exit;
  B6426:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),8);
    if v1=0 then begin D.Step(6434); goto B6434 end else begin D.Step(6433); goto B6433 end;
  B6433:
    D.ReturnFrame();
    Exit;
  B6434:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6296); goto B6296 end else begin D.Step(6443); goto B6443 end;
  B6443:
    v1 := D.ExternalWord(D.Target(8),1);
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 6454;
    D.Invoke(D.Target(8),1);
    Exit;
  B6454:
    v1 := D.ExternalWord(D.Target(8),3);
    if v1=0 then begin D.Step(6477); goto B6477 end else begin D.Step(6459); goto B6459 end;
  B6459:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Pool()+707;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 6471;
    D.Invoke(D.Target(1),1);
    Exit;
  B6471:
    v1 := D.ExternalWord(D.Target(1),8);
    if v1=0 then begin D.Step(6477); goto B6477 end else begin D.Step(6476); goto B6476 end;
  B6476:
    D.ReturnFrame();
    Exit;
  B6477:
    D.Finished^ := True;
    Exit;
  B6480:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B6481, B6487, B6499, B6511, B6516;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6481: goto B6481;
      6487: goto B6487;
      6499: goto B6499;
      6511: goto B6511;
      6516: goto B6516;
    else D.Trap('invalid continuation') end;
  B6481:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 6487;
    D.Enter(60,D.Frame^);
    Exit;
  B6487:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+708;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(180);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6499;
    D.Invoke(D.Target(1),40);
    Exit;
  B6499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+754;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(215);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6511;
    D.Invoke(D.Target(1),40);
    Exit;
  B6511:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 6516;
    D.Invoke(D.Target(1),3);
    Exit;
  B6516:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B6517, B6521, B6523, B6525, B6529, B6530, B6532, B6535, B6539, B6546, B6563, B6565, B6567;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      6517: goto B6517;
      6521: goto B6521;
      6523: goto B6523;
      6525: goto B6525;
      6529: goto B6529;
      6530: goto B6530;
      6532: goto B6532;
      6535: goto B6535;
      6539: goto B6539;
      6546: goto B6546;
      6563: goto B6563;
      6565: goto B6565;
      6567: goto B6567;
    else D.Trap('invalid continuation') end;
  B6517:
    D.Words[D.Global(3)] := 0;
    PC := 6521;
    D.Enter(34,D.Frame^);
    Exit;
  B6521:
    PC := 6523;
    D.Enter(47,D.Frame^);
    Exit;
  B6523:
    PC := 6525;
    D.Enter(54,D.Frame^);
    Exit;
  B6525:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6530); goto B6530 end else begin D.Step(6529); goto B6529 end;
  B6529:
    PC := 6530;
    D.Enter(15,D.Frame^);
    Exit;
  B6530:
    PC := 6532;
    D.Enter(56,D.Frame^);
    Exit;
  B6532:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(6565); goto B6565 end else begin D.Step(6535); goto B6535 end;
  B6535:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6565); goto B6565 end else begin D.Step(6539); goto B6539 end;
  B6539:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6565); goto B6565 end else begin D.Step(6546); goto B6546 end;
  B6546:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := LongInt(Int64(1) + (1));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6563;
    D.Enter(57,D.Frame^);
    Exit;
  B6563:
    PC := 6565;
    D.Enter(58,D.Frame^);
    Exit;
  B6565:
    PC := 6567;
    D.Enter(26,D.Frame^);
    Exit;
  B6567:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B6568, B6580;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6568: goto B6568;
      6580: goto B6580;
    else D.Trap('invalid continuation') end;
  B6568:
    D.Reserve(1);
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Global(40)];
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(0);
    PC := 6580;
    D.Invoke(D.Target(6),6);
    Exit;
  B6580:
    v1 := D.Words[D.Global(40)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(1);
    v2 := D.Words[D.Global(40)];
    D.Bytes[D.ByteIndex(v2,47)] := Byte(1);
    v3 := D.Words[D.Global(40)];
    D.Bytes[D.ByteIndex(v3,32)] := Byte(1);
    v4 := D.Words[D.Global(40)];
    D.Bytes[D.ByteIndex(v4,58)] := Byte(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B6604, B6624, B6736, B6739, B6746, B6753, B6755, B6757, B6760, B6776, B6798, B6828, B6837, B6853, B6871, B6876, B6878, B6882, B6884, B6886;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      6604: goto B6604;
      6624: goto B6624;
      6736: goto B6736;
      6739: goto B6739;
      6746: goto B6746;
      6753: goto B6753;
      6755: goto B6755;
      6757: goto B6757;
      6760: goto B6760;
      6776: goto B6776;
      6798: goto B6798;
      6828: goto B6828;
      6837: goto B6837;
      6853: goto B6853;
      6871: goto B6871;
      6876: goto B6876;
      6878: goto B6878;
      6882: goto B6882;
      6884: goto B6884;
      6886: goto B6886;
    else D.Trap('invalid continuation') end;
  B6604:
    D.Words[D.Global(9)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(10)] := v1;
    D.Words[D.Global(11)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(12)] := v2;
    D.Words[D.Global(16)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    PC := 6624;
    D.Enter(14,D.Frame^);
    Exit;
  B6624:
    v1 := D.ExternalWord(D.Target(1),2);
    D.Words[D.Global(16)] := v1;
    v2 := -(1);
    D.Words[D.Global(19)] := v2;
    D.Words[D.Global(20)] := 0;
    D.Words[D.Global(13)] := 0;
    v3 := D.Global(9);
    v4 := D.Global(10);
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v6 := D.Global(11);
    v7 := D.Global(12);
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(23)] := 2147483520;
    D.Words[D.Global(24)] := 2147483520;
    D.Words[D.Global(25)] := 2147483520;
    D.Words[D.Global(24)] := 2147483520;
    D.Words[D.Global(23)] := 2147483520;
    D.Words[D.Global(22)] := 0;
    D.Words[D.Global(25)] := 2147483520;
    v9 := D.Words[D.Global(21)];
    v10 := D.Pool()+63;
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v9)+0)] := v11;
    D.Words[D.Global(26)] := 2147483520;
    v12 := -(1);
    D.Words[D.Global(27)] := v12;
    D.Words[D.Global(28)] := 2147483520;
    v13 := -(1);
    D.Words[D.Global(29)] := v13;
    D.Words[D.Global(30)] := 2147483520;
    v14 := -(1);
    D.Words[D.Global(31)] := v14;
    D.Words[D.Global(32)] := 2147483520;
    v15 := -(1);
    D.Words[D.Global(33)] := v15;
    D.Words[D.Global(34)] := 2147483520;
    v16 := -(1);
    D.Words[D.Global(35)] := v16;
    D.ResultWord(43);
    D.ResultWord(87);
    PC := 6736;
    D.Invoke(D.Target(7),3);
    Exit;
  B6736:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    PC := 6739;
    D.Enter(62,D.Frame^);
    Exit;
  B6739:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6753); goto B6753 end end else begin D.Step(6746); goto B6746 end;
  B6746:
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 6753;
    D.Invoke(D.Target(7),3);
    Exit;
  B6753:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6760); goto B6760 end else begin D.Step(6755); goto B6755 end;
  B6755:
    PC := 6757;
    D.Enter(59,D.Frame^);
    Exit;
  B6757:
    D.Finished^ := True;
    Exit;
  B6760:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 6776;
    D.Enter(5,D.Frame^);
    Exit;
  B6776:
    v1 := D.Pool()+808;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(7),2);
    v4 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6798;
    D.Enter(29,D.Frame^);
    Exit;
  B6798:
    D.Release(1);
    v1 := D.Pool()+811;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(7),2);
    v4 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Store(v7);
    v8 := D.Words[D.Global(7)];
    D.Store(v8);
    v9 := D.Words[D.Global(6)];
    D.Store(v9);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 6828;
    D.Invoke(D.Target(4),5);
    Exit;
  B6828:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(6871); goto B6871 end end else begin D.Step(6837); goto B6837 end;
  B6837:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := LongInt(Int64(1) + (1));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.ResultWord(0); begin D.Step(6871); goto B6871 end end else begin D.Step(6853); goto B6853 end;
  B6853:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.ExternalWord(D.Target(7),3);
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := LongInt(Int64(1) + (1));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Pool()+820;
    v6 := D.Words[D.Check(Int64(v4)+0)];
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 <> v8);
    D.ResultWord(v9);
    begin D.Step(6871); goto B6871 end;
  B6871:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    D.ResultWord(0);
    PC := 6876;
    D.Invoke(D.Target(4),27);
    Exit;
  B6876:
    PC := 6878;
    D.Enter(61,D.Frame^);
    Exit;
  B6878:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(6884); goto B6884 end end else begin D.Step(6882); goto B6882 end;
  B6882:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(6884); goto B6884 end;
  B6884:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6876); goto B6876 end else begin D.Step(6886); goto B6886 end;
  B6886:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    252..281: Routine1;
    284..311: Routine2;
    312..344: Routine3;
    345..345: Routine4;
    400..524: Routine5;
    525..627: Routine6;
    637..656: Routine7;
    657..679: Routine8;
    680..691: Routine9;
    693..795: Routine11;
    799..982: Routine12;
    983..1219: Routine10;
    1221..1326: Routine13;
    1327..1327: Routine14;
    1336..1475: Routine15;
    1481..1493: Routine16;
    1504..1578: Routine17;
    1582..1592: Routine18;
    1593..1601: Routine19;
    1605..1642: Routine20;
    1644..1654: Routine21;
    1655..1668: Routine22;
    1669..1715: Routine23;
    1718..1856: Routine24;
    1857..1909: Routine25;
    1911..1959: Routine26;
    1960..1996: Routine27;
    2003..2045: Routine28;
    2046..2073: Routine29;
    2074..2074: Routine30;
    2099..2099: Routine31;
    2124..2124: Routine32;
    2159..2159: Routine33;
    2177..2335: Routine34;
    2348..2386: Routine35;
    2389..2646: Routine36;
    2655..2894: Routine38;
    2896..2989: Routine40;
    2991..3178: Routine41;
    3182..3283: Routine39;
    3285..3490: Routine37;
    3491..3634: Routine44;
    3642..3915: Routine43;
    3917..4005: Routine45;
    4007..4422: Routine46;
    4425..4554: Routine42;
    4555..4600: Routine47;
    4601..4712: Routine48;
    4713..4987: Routine49;
    4988..5210: Routine50;
    5211..5309: Routine52;
    5311..5769: Routine51;
    5770..5929: Routine53;
    5930..6029: Routine54;
    6030..6056: Routine55;
    6059..6171: Routine56;
    6172..6256: Routine57;
    6257..6273: Routine58;
    6274..6480: Routine60;
    6481..6516: Routine59;
    6517..6567: Routine61;
    6568..6580: Routine62;
    6604..6886: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

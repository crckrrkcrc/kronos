unit ExAot160_dsu;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/dsu.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init160(var Image: TCodeModule);
procedure Run160(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init160(var Image: TCodeModule);
  const DataBytes: array[0..2703] of Byte = (
    100,115,117,0,92,110,67,65,83,72,32,37,100,75,66,92,110,0,0,0,119,114,105,116,101,58,32,37,54,100,32,115,
    101,99,116,111,114,115,92,110,0,0,0,0,114,101,97,100,32,102,114,111,109,58,92,110,0,0,0,0,100,105,115,107,
    32,58,32,37,54,100,32,115,101,99,116,111,114,115,32,40,37,50,100,37,37,41,92,110,0,0,0,0,99,97,115,104,
    32,58,32,37,54,100,32,115,101,99,116,111,114,115,32,40,37,50,100,37,37,41,92,110,0,0,0,0,92,110,0,0,
    37,115,40,34,37,115,34,41,32,37,37,115,92,110,0,0,92,110,68,73,83,75,32,32,32,32,32,32,32,32,32,32,
    99,121,108,115,32,104,100,32,109,105,110,32,109,97,120,32,32,115,115,32,32,114,115,32,32,32,115,101,99,115,32,114,
    116,32,112,114,101,99,92,110,0,0,0,0,92,110,83,69,82,73,65,76,32,32,32,32,32,32,32,32,98,97,117,100,
    32,120,111,110,32,32,120,111,102,102,32,32,111,110,32,111,102,102,32,32,112,97,114,32,115,116,111,112,115,32,32,32,
    32,32,92,110,0,0,0,0,92,110,83,80,69,67,73,65,76,92,110,0,92,110,85,78,68,69,70,92,110,0,0,0,
    37,45,49,50,115,92,110,0,103,101,116,95,115,112,101,99,0,0,0,0,37,45,49,50,115,32,37,53,100,32,37,50,
    100,32,37,50,100,32,32,37,50,100,32,37,52,100,32,37,51,100,32,37,54,100,32,37,50,100,32,37,52,100,0,0,
    32,32,123,0,32,110,114,100,121,0,0,0,32,104,114,100,0,0,0,0,32,102,108,112,0,0,0,0,32,119,112,114,
    111,0,0,0,32,102,109,116,84,0,0,0,32,102,109,116,83,0,0,0,32,102,109,116,85,0,0,0,32,125,92,110,
    0,0,0,0,37,45,49,50,115,32,37,53,100,32,37,48,51,98,99,32,37,48,51,98,99,32,37,51,100,32,37,51,
    100,0,0,0,32,32,110,111,32,32,0,0,32,32,111,100,100,32,0,0,32,101,118,101,110,32,0,0,32,32,32,63,
    32,32,0,0,32,32,49,32,32,0,0,0,32,32,50,32,32,0,0,0,32,49,46,53,32,0,0,0,32,32,63,32,
    32,0,0,0,32,32,32,32,32,123,0,0,32,114,97,119,0,0,0,0,32,115,121,110,99,0,0,0,32,125,0,0,
    92,110,0,0,0,0,0,0,111,112,101,110,0,0,0,0,37,45,56,115,92,110,0,0,88,100,99,0,88,0,0,0,
    111,112,101,110,0,0,0,0,47,100,101,118,47,37,115,0,111,112,101,110,0,0,0,0,103,101,116,95,115,112,101,99,
    0,0,0,0,92,110,87,65,82,78,73,78,71,58,32,115,115,99,61,37,100,32,115,101,99,115,105,122,101,61,37,100,
    32,40,109,117,115,116,32,98,101,32,37,100,41,59,32,99,111,114,114,101,99,116,101,100,33,92,110,0,115,101,116,95,
    115,112,101,99,0,0,0,0,97,114,101,32,121,111,117,32,115,117,114,101,63,0,0,0,37,99,0,0,92,110,0,0,
    115,101,101,107,40,48,41,0,114,101,97,100,95,115,101,99,116,111,114,48,0,0,0,0,115,101,101,107,40,48,41,0,
    114,101,97,100,95,115,101,99,116,111,114,48,0,0,0,0,34,37,115,34,32,115,101,99,116,111,114,58,32,37,100,32,
    32,118,101,114,105,102,121,32,101,114,114,111,114,58,32,37,37,115,92,110,0,0,0,0,34,37,115,34,32,116,37,48,
    52,100,32,104,37,100,32,115,37,48,50,100,32,118,101,114,105,102,121,32,101,114,114,111,114,58,32,37,37,115,92,110,
    0,0,0,0,34,37,115,34,32,105,115,32,110,111,116,32,100,105,115,107,32,100,101,118,105,99,101,92,110,0,0,0,
    118,101,114,105,102,121,105,110,103,32,34,37,115,34,92,110,0,0,0,0,115,101,101,107,0,0,0,0,37,50,100,37,
    37,0,0,0,37,115,92,114,0,0,0,0,118,101,114,105,102,121,105,110,103,32,99,111,109,112,108,101,116,101,100,0,
    32,119,105,116,104,32,37,100,32,101,114,114,111,114,115,0,32,37,100,32,115,101,99,116,111,114,115,32,114,101,97,100,
    32,97,102,116,101,114,32,114,101,116,114,121,0,0,0,0,92,110,0,0,34,37,115,34,32,116,37,48,52,100,46,104,
    37,49,100,32,37,124,54,115,32,101,114,114,111,114,58,32,37,37,115,92,110,0,0,0,34,37,115,34,32,116,37,48,
    52,100,46,104,37,49,100,46,115,37,48,50,100,32,37,124,54,115,32,101,114,114,111,114,58,32,37,37,115,92,110,0,
    102,111,114,109,97,116,116,105,110,103,32,99,111,109,112,108,101,116,101,100,0,0,0,0,32,119,105,116,104,32,37,100,
    32,101,114,114,111,114,115,0,92,110,0,0,85,76,0,0,109,107,102,115,0,0,0,0,34,37,115,34,32,112,114,101,
    112,97,114,101,32,101,114,114,111,114,58,32,37,37,115,92,110,0,0,0,102,111,114,109,97,116,0,0,115,101,101,107,
    0,0,0,0,115,101,101,107,0,0,0,0,114,101,97,100,0,0,0,0,115,101,101,107,0,0,0,0,119,114,105,116,
    101,0,0,0,34,37,115,34,32,105,115,32,110,111,116,32,100,105,115,107,32,100,101,118,105,99,101,92,110,0,0,0,
    70,79,82,77,65,84,32,110,111,116,32,97,118,97,105,108,97,98,108,101,32,102,111,114,32,34,37,115,34,92,110,0,
    116,111,111,32,109,97,110,121,32,102,111,114,109,97,116,32,112,111,115,105,98,105,108,105,116,105,101,115,32,102,111,114,
    32,34,37,115,34,92,110,0,83,79,70,84,32,0,0,0,87,65,82,78,73,78,71,58,32,83,79,70,84,32,102,111,
    114,109,97,116,32,100,101,110,105,100,101,100,33,32,87,104,111,108,101,32,117,110,105,116,32,102,111,114,109,97,116,44,
    32,111,110,108,121,92,110,0,70,79,82,77,65,84,32,34,37,115,34,59,32,0,0,0,102,111,114,109,97,116,116,105,
    110,103,32,34,37,115,34,92,110,0,0,0,116,37,36,42,100,32,104,48,46,46,37,49,100,0,0,0,37,115,92,114,
    0,0,0,0,102,111,114,109,97,116,0,0,34,37,115,34,32,105,115,32,110,111,116,32,100,105,115,107,32,100,101,118,
    105,99,101,92,110,0,0,0,37,100,32,32,92,114,0,0,0,0,0,0,100,101,118,105,99,101,32,34,37,115,34,32,
    112,111,119,101,114,101,100,32,111,102,102,92,110,0,0,0,34,37,115,34,32,37,37,115,92,110,0,0,116,0,0,0,
    115,0,0,0,104,0,0,0,118,0,0,0,102,115,0,0,108,115,0,0,115,115,0,0,114,115,0,0,114,97,116,101,
    0,0,0,0,112,114,101,99,0,0,0,0,105,108,108,101,103,97,108,32,115,101,99,116,111,114,115,32,115,112,101,99,
    105,102,105,99,97,116,105,111,110,92,110,0,32,32,34,100,115,117,34,32,32,100,101,118,105,99,101,32,115,101,116,117,
    112,32,117,116,105,108,105,116,121,32,112,114,111,103,114,97,109,32,40,99,41,32,75,82,79,78,79,83,92,110,92,110,
    32,32,32,32,32,32,32,32,32,115,101,116,117,112,32,100,101,118,105,99,101,32,97,116,116,114,105,98,117,116,101,115,
    32,97,116,32,34,46,34,32,38,32,34,47,100,101,118,34,32,100,105,114,101,99,116,111,114,105,101,115,92,110,117,115,
    97,103,101,58,92,110,32,32,32,100,115,117,32,91,110,97,109,101,93,32,91,45,104,108,116,118,112,102,70,115,93,32,
    123,99,104,97,110,103,101,95,115,112,101,99,95,101,113,117,97,116,105,111,110,125,92,110,0,0,0,0,87,65,82,78,
    73,78,71,58,32,66,101,32,115,117,114,101,44,32,116,104,97,116,32,110,111,32,111,116,104,101,114,32,116,97,115,107,
    115,32,97,114,101,32,111,112,101,114,97,116,105,110,103,32,111,110,32,100,101,118,105,99,101,32,110,111,119,33,92,110,
    92,110,0,0,32,32,45,99,32,32,32,99,108,101,97,114,32,104,101,97,100,115,32,40,102,111,114,32,102,108,111,112,
    112,121,32,100,114,105,118,101,115,32,111,110,108,121,41,92,110,32,32,45,108,32,32,32,100,101,118,105,99,101,32,32,
    32,108,105,115,116,32,32,32,32,32,45,102,32,32,32,102,111,114,109,97,116,32,97,110,100,32,109,97,114,107,92,110,
    32,32,45,118,32,32,32,118,101,114,105,102,121,32,32,32,100,105,115,107,32,32,32,32,32,45,115,102,32,32,115,97,
    118,101,32,32,32,32,32,102,111,114,109,97,116,92,110,32,32,45,116,32,32,32,102,115,32,115,116,97,116,105,115,116,
    105,99,115,32,32,32,32,32,45,70,32,32,32,102,111,114,109,97,116,32,32,32,32,32,100,105,115,107,92,110,32,32,
    45,112,32,32,32,112,111,119,101,114,32,32,32,32,32,111,102,102,32,32,32,32,32,45,109,32,32,32,109,97,114,107,
    32,32,32,32,32,32,32,100,105,115,107,92,110,0,0,0,32,32,115,61,115,101,99,116,111,114,115,32,32,32,32,32,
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
    47,100,101,118,0,0,0,0,114,120,0,0,47,100,101,118,0,0,0,0,111,112,101,110,0,0,0,0,127,16,0,0,
    132,0,0,0,8,1,0,0,71,1,0,0,41,1,0,0,126,1,0,0,227,3,0,0,111,3,0,0,191,3,0,0,
    46,4,0,0,156,4,0,0,183,4,0,0,8,5,0,0,29,5,0,0,64,5,0,0,138,5,0,0,193,5,0,0,
    5,7,0,0,157,6,0,0,99,11,0,0,163,8,0,0,54,9,0,0,196,9,0,0,24,10,0,0,198,10,0,0,
    110,13,0,0,210,14,0,0,253,13,0,0,48,14,0,0,158,14,0,0,87,15,0,0,65,15,0,0,60,16,0,0,
    5,0,0,0,14,0,0,0,3,0,0,0,16,0,0,0);

  begin with Image do begin
    Name := 'dsu'; Path := Name+'.pas';
    Pool := 639; Procs := 33; Code := Procs;
    Multi := 2; Extra := 30;
    Globals := 30; SetLength(Imports,15);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 40;
    Imports[1].Target := 58;
    Imports[2].Target := 56;
    Imports[3].Target := 6;
    Imports[4].Target := 7;
    Imports[5].Target := 34;
    Imports[6].Target := 45;
    Imports[7].Target := 46;
    Imports[8].Target := 41;
    Imports[9].Target := 43;
    Imports[10].Target := 36;
    Imports[11].Target := 35;
    Imports[12].Target := 55;
    Imports[13].Target := 54;
    Imports[14].Target := 37;
  end end;

procedure Run160(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B132, B142, B156, B166, B179, B189, B197, B207, B231, B251, B263;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      132: goto B132;
      142: goto B142;
      156: goto B156;
      166: goto B166;
      179: goto B179;
      189: goto B189;
      197: goto B197;
      207: goto B207;
      231: goto B231;
      251: goto B251;
      263: goto B263;
    else D.Trap('invalid continuation') end;
  B132:
    D.Reserve(3);
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(769);
    D.ResultWord(v1);
    PC := 142;
    D.Invoke(D.Target(15),1);
    Exit;
  B142:
    v1 := D.Pool()+1;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,8 and 31);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 156;
    D.Invoke(D.Target(7),12);
    Exit;
  B156:
    D.Release(1);
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(770);
    D.ResultWord(v1);
    PC := 166;
    D.Invoke(D.Target(15),1);
    Exit;
  B166:
    v1 := D.Pool()+5;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 179;
    D.Invoke(D.Target(7),12);
    Exit;
  B179:
    D.Release(1);
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(771);
    D.ResultWord(v1);
    PC := 189;
    D.Invoke(D.Target(15),1);
    Exit;
  B189:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(772);
    D.ResultWord(v1);
    PC := 197;
    D.Invoke(D.Target(15),1);
    Exit;
  B197:
    v1 := D.Pool()+11;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 207;
    D.Invoke(D.Target(7),12);
    Exit;
  B207:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) * (100));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v2,v5,kdDiv);
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Pool()+15;
    v8 := D.Reserve(0);
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v10);
    D.ResultWord(v7);
    D.ResultWord(28);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 231;
    D.Invoke(D.Target(7),12);
    Exit;
  B231:
    D.Release(2);
    v1 := D.Pool()+23;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(100) - (v4));
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 251;
    D.Invoke(D.Target(7),12);
    Exit;
  B251:
    D.Release(2);
    v1 := D.Pool()+31;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 263;
    D.Invoke(D.Target(7),12);
    Exit;
  B263:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B264, B294;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      264: goto B264;
      294: goto B294;
    else D.Trap('invalid continuation') end;
  B264:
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
    v7 := D.ExternalWord(D.Target(5),9);
    v8 := D.Pool()+32;
    v9 := D.Reserve(2);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(14);
    D.SaveValues();
    D.Store(v9);
    v10 := D.Take();
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    v12 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v10)+1)] := v12;
    D.RestoreValues(v10);
    D.ResultWord(1);
    PC := 294;
    D.Invoke(D.Target(11),7);
    Exit;
  B294:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B297, B306, B307, B314, B322, B326;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      297: goto B297;
      306: goto B306;
      307: goto B307;
      314: goto B314;
      322: goto B322;
      326: goto B326;
    else D.Trap('invalid continuation') end;
  B297:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(307); goto B307 end else begin D.Step(306); goto B306 end;
  B306:
    D.ReturnFrame();
    Exit;
  B307:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ResultWord(1);
    PC := 314;
    D.Invoke(D.Target(11),29);
    Exit;
  B314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 322;
    D.Invoke(D.Target(7),12);
    Exit;
  B322:
    D.ResultWord(0);
    PC := 326;
    D.Invoke(D.Target(11),29);
    Exit;
  B326:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B327, B333, B341, B342, B347, B355, B356, B362, B369, B370, B374, B381;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      327: goto B327;
      333: goto B333;
      341: goto B341;
      342: goto B342;
      347: goto B347;
      355: goto B355;
      356: goto B356;
      362: goto B362;
      369: goto B369;
      370: goto B370;
      374: goto B374;
      381: goto B381;
    else D.Trap('invalid continuation') end;
  B327:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (4);
    if v3=0 then begin D.Step(342); goto B342 end else begin D.Step(333); goto B333 end;
  B333:
    v1 := D.Global(8);
    v2 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(56);
    PC := 341;
    D.Enter(4,D.Frame^);
    Exit;
  B341:
    D.ReturnFrame();
    Exit;
  B342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(356); goto B356 end else begin D.Step(347); goto B347 end;
  B347:
    v1 := D.Global(7);
    v2 := D.Pool()+51;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(56);
    PC := 355;
    D.Enter(4,D.Frame^);
    Exit;
  B355:
    D.ReturnFrame();
    Exit;
  B356:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (16);
    if v2=0 then begin D.Step(370); goto B370 end else begin D.Step(362); goto B362 end;
  B362:
    v1 := D.Global(6);
    v2 := D.Pool()+66;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(11);
    PC := 369;
    D.Enter(4,D.Frame^);
    Exit;
  B369:
    D.ReturnFrame();
    Exit;
  B370:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(381); goto B381 end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Global(9);
    v2 := D.Pool()+69;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 381;
    D.Enter(4,D.Frame^);
    Exit;
  B381:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B382, B394, B395, B399, B404, B416, B419, B424, B433, B439, B444, B445, B449, B453, B493, B505, B512, B522, B528, B538, B544, B554, B561, B571, B578, B588, B594, B604, B611, B621, B631, B632, B636, B640, B668, B676, B682, B692, B698, B708, B714, B724, B726, B736, B743, B750, B760, B767, B777, B784, B794, B796, B806, B814, B824, B830, B840, B848, B858, B868, B878;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      382: goto B382;
      394: goto B394;
      395: goto B395;
      399: goto B399;
      404: goto B404;
      416: goto B416;
      419: goto B419;
      424: goto B424;
      433: goto B433;
      439: goto B439;
      444: goto B444;
      445: goto B445;
      449: goto B449;
      453: goto B453;
      493: goto B493;
      505: goto B505;
      512: goto B512;
      522: goto B522;
      528: goto B528;
      538: goto B538;
      544: goto B544;
      554: goto B554;
      561: goto B561;
      571: goto B571;
      578: goto B578;
      588: goto B588;
      594: goto B594;
      604: goto B604;
      611: goto B611;
      621: goto B621;
      631: goto B631;
      632: goto B632;
      636: goto B636;
      640: goto B640;
      668: goto B668;
      676: goto B676;
      682: goto B682;
      692: goto B692;
      698: goto B698;
      708: goto B708;
      714: goto B714;
      724: goto B724;
      726: goto B726;
      736: goto B736;
      743: goto B743;
      750: goto B750;
      760: goto B760;
      767: goto B767;
      777: goto B777;
      784: goto B784;
      794: goto B794;
      796: goto B796;
      806: goto B806;
      814: goto B814;
      824: goto B824;
      830: goto B830;
      840: goto B840;
      848: goto B848;
      858: goto B858;
      868: goto B868;
      878: goto B878;
    else D.Trap('invalid continuation') end;
  B382:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 394;
    D.Invoke(D.Target(5),22);
    Exit;
  B394:
    PC := 395;
    D.Enter(3,D.Frame^);
    Exit;
  B395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 399;
    D.Invoke(D.Target(5),22);
    Exit;
  B399:
    v1 := D.Argument();
    v2 := v1 and (16);
    if v2=0 then begin D.Step(419); goto B419 end else begin D.Step(404); goto B404 end;
  B404:
    v1 := D.Pool()+72;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 416;
    D.Invoke(D.Target(7),12);
    Exit;
  B416:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B419:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 424;
    D.Invoke(D.Target(4),5);
    Exit;
  B424:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 433;
    D.Invoke(D.Target(5),69);
    Exit;
  B433:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(445); goto B445 end else begin D.Step(439); goto B439 end;
  B439:
    v1 := D.Pool()+74;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 444;
    D.Enter(2,D.Frame^);
    Exit;
  B444:
    D.ReturnFrame();
    Exit;
  B445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 449;
    D.Invoke(D.Target(5),22);
    Exit;
  B449:
    v1 := D.Argument();
    v2 := v1 and (4);
    if v2=0 then begin D.Step(632); goto B632 end else begin D.Step(453); goto B453 end;
  B453:
    v1 := D.Pool()+77;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+10)];
    D.Store(v11);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    D.Store(v13);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+11)];
    D.Store(v15);
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+4)];
    D.Store(v17);
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+13)];
    D.Store(v19);
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+12)];
    D.Store(v21);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 493;
    D.Invoke(D.Target(7),12);
    Exit;
  B493:
    D.Release(10);
    v1 := D.Pool()+88;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 505;
    D.Invoke(D.Target(7),12);
    Exit;
  B505:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(522); goto B522 end else begin D.Step(512); goto B512 end;
  B512:
    v1 := D.Pool()+89;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 522;
    D.Invoke(D.Target(7),12);
    Exit;
  B522:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 4 and (v2);
    if v3=0 then begin D.Step(538); goto B538 end else begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Pool()+91;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 538;
    D.Invoke(D.Target(7),12);
    Exit;
  B538:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 2 and (v2);
    if v3=0 then begin D.Step(554); goto B554 end else begin D.Step(544); goto B544 end;
  B544:
    v1 := D.Pool()+93;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 554;
    D.Invoke(D.Target(7),12);
    Exit;
  B554:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 64 and (v2);
    if v3=0 then begin D.Step(571); goto B571 end else begin D.Step(561); goto B561 end;
  B561:
    v1 := D.Pool()+95;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 571;
    D.Invoke(D.Target(7),12);
    Exit;
  B571:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 16 and (v2);
    if v3=0 then begin D.Step(588); goto B588 end else begin D.Step(578); goto B578 end;
  B578:
    v1 := D.Pool()+97;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 588;
    D.Invoke(D.Target(7),12);
    Exit;
  B588:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 8 and (v2);
    if v3=0 then begin D.Step(604); goto B604 end else begin D.Step(594); goto B594 end;
  B594:
    v1 := D.Pool()+99;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 604;
    D.Invoke(D.Target(7),12);
    Exit;
  B604:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 32 and (v2);
    if v3=0 then begin D.Step(621); goto B621 end else begin D.Step(611); goto B611 end;
  B611:
    v1 := D.Pool()+101;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 621;
    D.Invoke(D.Target(7),12);
    Exit;
  B621:
    v1 := D.Pool()+103;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 631;
    D.Invoke(D.Target(7),12);
    Exit;
  B631:
    D.ReturnFrame();
    Exit;
  B632:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 636;
    D.Invoke(D.Target(5),22);
    Exit;
  B636:
    v1 := D.Argument();
    v2 := v1 and (8);
    if v2=0 then begin D.Step(878); goto B878 end else begin D.Step(640); goto B640 end;
  B640:
    v1 := D.Pool()+105;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    D.Store(v11);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    D.Store(v13);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 668;
    D.Invoke(D.Target(7),12);
    Exit;
  B668:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 14 and (v2);
    if v3=0 then begin D.Step(726); goto B726 end else begin D.Step(676); goto B676 end;
  B676:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 2 and (v2);
    if v3=0 then begin D.Step(692); goto B692 end else begin D.Step(682); goto B682 end;
  B682:
    v1 := D.Pool()+113;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 692;
    D.Invoke(D.Target(7),12);
    Exit;
  B692:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 4 and (v2);
    if v3=0 then begin D.Step(708); goto B708 end else begin D.Step(698); goto B698 end;
  B698:
    v1 := D.Pool()+115;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 708;
    D.Invoke(D.Target(7),12);
    Exit;
  B708:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 8 and (v2);
    if v3=0 then begin D.Step(736); goto B736 end else begin D.Step(714); goto B714 end;
  B714:
    v1 := D.Pool()+117;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 724;
    D.Invoke(D.Target(7),12);
    Exit;
  B724:
    begin D.Step(736); goto B736 end;
  B726:
    v1 := D.Pool()+119;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 736;
    D.Invoke(D.Target(7),12);
    Exit;
  B736:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 224 and (v2);
    if v3=0 then begin D.Step(796); goto B796 end else begin D.Step(743); goto B743 end;
  B743:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 32 and (v2);
    if v3=0 then begin D.Step(760); goto B760 end else begin D.Step(750); goto B750 end;
  B750:
    v1 := D.Pool()+121;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 760;
    D.Invoke(D.Target(7),12);
    Exit;
  B760:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 128 and (v2);
    if v3=0 then begin D.Step(777); goto B777 end else begin D.Step(767); goto B767 end;
  B767:
    v1 := D.Pool()+123;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 777;
    D.Invoke(D.Target(7),12);
    Exit;
  B777:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 64 and (v2);
    if v3=0 then begin D.Step(806); goto B806 end else begin D.Step(784); goto B784 end;
  B784:
    v1 := D.Pool()+125;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 794;
    D.Invoke(D.Target(7),12);
    Exit;
  B794:
    begin D.Step(806); goto B806 end;
  B796:
    v1 := D.Pool()+127;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 806;
    D.Invoke(D.Target(7),12);
    Exit;
  B806:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 257 and (v2);
    if v3=0 then begin D.Step(868); goto B868 end else begin D.Step(814); goto B814 end;
  B814:
    v1 := D.Pool()+129;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 824;
    D.Invoke(D.Target(7),12);
    Exit;
  B824:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 1 and (v2);
    if v3=0 then begin D.Step(840); goto B840 end else begin D.Step(830); goto B830 end;
  B830:
    v1 := D.Pool()+131;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 840;
    D.Invoke(D.Target(7),12);
    Exit;
  B840:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := 256 and (v2);
    if v3=0 then begin D.Step(858); goto B858 end else begin D.Step(848); goto B848 end;
  B848:
    v1 := D.Pool()+133;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 858;
    D.Invoke(D.Target(7),12);
    Exit;
  B858:
    v1 := D.Pool()+135;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 868;
    D.Invoke(D.Target(7),12);
    Exit;
  B868:
    v1 := D.Pool()+136;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 878;
    D.Invoke(D.Target(7),12);
    Exit;
  B878:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B879, B898, B906, B914, B919, B920, B924, B926, B938, B941, B947, B951, B953, B958;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      879: goto B879;
      898: goto B898;
      906: goto B906;
      914: goto B914;
      919: goto B919;
      920: goto B920;
      924: goto B924;
      926: goto B926;
      938: goto B938;
      941: goto B941;
      947: goto B947;
      951: goto B951;
      953: goto B953;
      958: goto B958;
    else D.Trap('invalid continuation') end;
  B879:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(4)];
    D.Store(v2);
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Global(3)];
    v5 := D.Pool()+137;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(63);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 898;
    D.Invoke(D.Target(5),46);
    Exit;
  B898:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(941); goto B941 end else begin D.Step(906); goto B906 end;
  B906:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := Ord(v1 <> 143);
    if v2=0 then begin D.Step(920); goto B920 end else begin D.Step(914); goto B914 end;
  B914:
    v1 := D.Pool()+138;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 919;
    D.Enter(2,D.Frame^);
    Exit;
  B919:
    D.ReturnFrame();
    Exit;
  B920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(958); goto B958 end else begin D.Step(924); goto B924 end;
  B924:
    D.ResultWord(0);
    PC := 926;
    D.Enter(3,D.Frame^);
    Exit;
  B926:
    v1 := D.Pool()+140;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 938;
    D.Invoke(D.Target(7),12);
    Exit;
  B938:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 947;
    D.Invoke(D.Target(5),22);
    Exit;
  B947:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    if v4=0 then begin D.Step(958); goto B958 end else begin D.Step(951); goto B951 end;
  B951:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 953;
    D.Enter(5,D.Frame^);
    Exit;
  B953:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 958;
    D.Invoke(D.Target(5),3);
    Exit;
  B958:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B959, B968, B977, B979, B984, B988, B990, B994;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      959: goto B959;
      968: goto B968;
      977: goto B977;
      979: goto B979;
      984: goto B984;
      988: goto B988;
      990: goto B990;
      994: goto B994;
    else D.Trap('invalid continuation') end;
  B959:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 968;
    D.Invoke(D.Target(5),64);
    Exit;
  B968:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(v3);
    PC := 977;
    D.Invoke(D.Target(5),65);
    Exit;
  B977:
    v1 := D.Argument();
    if v1=0 then begin D.Step(990); goto B990 end else begin D.Step(979); goto B979 end;
  B979:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(968); goto B968 end else begin D.Step(984); goto B984 end;
  B984:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 988;
    D.Enter(7,v2);
    Exit;
  B988:
    begin D.Step(968); goto B968 end;
  B990:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 994;
    D.Invoke(D.Target(5),67);
    Exit;
  B994:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B995, B1000, B1007, B1010, B1013, B1019, B1026, B1029, B1033, B1038, B1045, B1048, B1051, B1056, B1063, B1066, B1069;
  var v1, v2: LongInt;
  begin
    case PC of
      995: goto B995;
      1000: goto B1000;
      1007: goto B1007;
      1010: goto B1010;
      1013: goto B1013;
      1019: goto B1019;
      1026: goto B1026;
      1029: goto B1029;
      1033: goto B1033;
      1038: goto B1038;
      1045: goto B1045;
      1048: goto B1048;
      1051: goto B1051;
      1056: goto B1056;
      1063: goto B1063;
      1066: goto B1066;
      1069: goto B1069;
    else D.Trap('invalid continuation') end;
  B995:
    v1 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1000;
    D.Enter(8,D.Frame^);
    Exit;
  B1000:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1007;
    D.Invoke(D.Target(5),9);
    Exit;
  B1007:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1013); goto B1013 end else begin D.Step(1010); goto B1010 end;
  B1010:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1013;
    D.Enter(8,D.Frame^);
    Exit;
  B1013:
    v1 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 1019;
    D.Enter(8,D.Frame^);
    Exit;
  B1019:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1026;
    D.Invoke(D.Target(5),9);
    Exit;
  B1026:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1033); goto B1033 end else begin D.Step(1029); goto B1029 end;
  B1029:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 1033;
    D.Enter(8,D.Frame^);
    Exit;
  B1033:
    v1 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1038;
    D.Enter(8,D.Frame^);
    Exit;
  B1038:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1045;
    D.Invoke(D.Target(5),9);
    Exit;
  B1045:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1051); goto B1051 end else begin D.Step(1048); goto B1048 end;
  B1048:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1051;
    D.Enter(8,D.Frame^);
    Exit;
  B1051:
    v1 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1056;
    D.Enter(8,D.Frame^);
    Exit;
  B1056:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1063;
    D.Invoke(D.Target(5),9);
    Exit;
  B1063:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1069); goto B1069 end else begin D.Step(1066); goto B1066 end;
  B1066:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1069;
    D.Enter(8,D.Frame^);
    Exit;
  B1069:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1070, B1082, B1094, B1099, B1103, B1108, B1109, B1114, B1119, B1133, B1141, B1146, B1152, B1177;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1070: goto B1070;
      1082: goto B1082;
      1094: goto B1094;
      1099: goto B1099;
      1103: goto B1103;
      1108: goto B1108;
      1109: goto B1109;
      1114: goto B1114;
      1119: goto B1119;
      1133: goto B1133;
      1141: goto B1141;
      1146: goto B1146;
      1152: goto B1152;
      1177: goto B1177;
    else D.Trap('invalid continuation') end;
  B1070:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1082;
    D.Invoke(D.Target(10),3);
    Exit;
  B1082:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(3)];
    v3 := D.Pool()+142;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 1094;
    D.Invoke(D.Target(5),1);
    Exit;
  B1094:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(1109); goto B1109 end else begin D.Step(1099); goto B1099 end;
  B1099:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1103;
    D.Invoke(D.Target(5),22);
    Exit;
  B1103:
    v1 := D.Argument();
    v2 := v1 and (28);
    if v2=0 then begin D.Step(1109); goto B1109 end else begin D.Step(1108); goto B1108 end;
  B1108:
    D.ReturnFrame();
    Exit;
  B1109:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(1119); goto B1119 end else begin D.Step(1114); goto B1114 end;
  B1114:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1119;
    D.Invoke(D.Target(5),3);
    Exit;
  B1119:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Global(2);
    v3 := D.Words[D.Global(3)];
    v4 := D.Pool()+143;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1133;
    D.Invoke(D.Target(5),46);
    Exit;
  B1133:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1152); goto B1152 end else begin D.Step(1141); goto B1141 end;
  B1141:
    v1 := D.Pool()+144;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1146;
    D.Enter(2,D.Frame^);
    Exit;
  B1146:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1152:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+146;
    D.ResultWord(v4);
    D.ResultWord(7);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1177;
    D.Invoke(D.Target(10),4);
    Exit;
  B1177:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1180, B1185, B1191, B1196, B1202, B1206;
  var v1, v2: LongInt;
  begin
    case PC of
      1180: goto B1180;
      1185: goto B1185;
      1191: goto B1191;
      1196: goto B1196;
      1202: goto B1202;
      1206: goto B1206;
    else D.Trap('invalid continuation') end;
  B1180:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1185;
    D.Invoke(D.Target(5),3);
    Exit;
  B1185:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1202); goto B1202 end else begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Pool()+148;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1196;
    D.Enter(2,D.Frame^);
    Exit;
  B1196:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1202:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 1206;
    D.Enter(9,D.Frame^);
    Exit;
  B1206:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1207, B1212, B1221, B1227, B1232, B1238, B1242, B1247, B1254, B1256, B1257, B1279;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1207: goto B1207;
      1212: goto B1212;
      1221: goto B1221;
      1227: goto B1227;
      1232: goto B1232;
      1238: goto B1238;
      1242: goto B1242;
      1247: goto B1247;
      1254: goto B1254;
      1256: goto B1256;
      1257: goto B1257;
      1279: goto B1279;
    else D.Trap('invalid continuation') end;
  B1207:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1212;
    D.Invoke(D.Target(4),5);
    Exit;
  B1212:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 1221;
    D.Invoke(D.Target(5),69);
    Exit;
  B1221:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1238); goto B1238 end else begin D.Step(1227); goto B1227 end;
  B1227:
    v1 := D.Pool()+150;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1232;
    D.Enter(2,D.Frame^);
    Exit;
  B1232:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1238:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1242;
    D.Invoke(D.Target(5),22);
    Exit;
  B1242:
    v1 := D.Argument();
    v2 := v1 and (4);
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1254); goto B1254 end end else begin D.Step(1247); goto B1247 end;
  B1247:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(RolDWord(Cardinal(1),v4 and 31));
    v6 := Ord(v2 = v5);
    D.ResultWord(v6);
    begin D.Step(1254); goto B1254 end;
  B1254:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1257); goto B1257 end else begin D.Step(1256); goto B1256 end;
  B1256:
    D.ReturnFrame();
    Exit;
  B1257:
    v1 := D.Pool()+153;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Store(v6);
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(RolDWord(Cardinal(1),v8 and 31));
    D.Store(v9);
    D.ResultWord(v1);
    D.ResultWord(55);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1279;
    D.Invoke(D.Target(11),5);
    Exit;
  B1279:
    D.Release(3);
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(RolDWord(Cardinal(1),v3 and 31));
    D.Words[D.Check(Int64(v1)+6)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1288, B1293, B1298, B1307;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1288: goto B1288;
      1293: goto B1293;
      1298: goto B1298;
      1307: goto B1307;
    else D.Trap('invalid continuation') end;
  B1288:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1293); goto B1293 end;
  B1293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(1307); goto B1307 end else begin D.Step(1298); goto B1298 end;
  B1298:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(1293); goto B1293 end;
  B1307:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1309, B1314, B1325, B1331, B1336, B1342, B1343;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1309: goto B1309;
      1314: goto B1314;
      1325: goto B1325;
      1331: goto B1331;
      1336: goto B1336;
      1342: goto B1342;
      1343: goto B1343;
    else D.Trap('invalid continuation') end;
  B1309:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 1314;
    D.Enter(12,D.Frame^);
    Exit;
  B1314:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v4)+0)] := 9;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(13);
    PC := 1325;
    D.Invoke(D.Target(5),69);
    Exit;
  B1325:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1342); goto B1342 end else begin D.Step(1331); goto B1331 end;
  B1331:
    v1 := D.Pool()+167;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1336;
    D.Enter(2,D.Frame^);
    Exit;
  B1336:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1342:
    PC := 1343;
    D.Enter(10,D.Frame^);
    Exit;
  B1343:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1344, B1356, B1361, B1370, B1382, B1384, B1394, B1399, B1403, B1405, B1410;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1344: goto B1344;
      1356: goto B1356;
      1361: goto B1361;
      1370: goto B1370;
      1382: goto B1382;
      1384: goto B1384;
      1394: goto B1394;
      1399: goto B1399;
      1403: goto B1403;
      1405: goto B1405;
      1410: goto B1410;
    else D.Trap('invalid continuation') end;
  B1344:
    D.Reserve(1);
    v1 := D.Pool()+170;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1356;
    D.Invoke(D.Target(11),5);
    Exit;
  B1356:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1361;
    D.Invoke(D.Target(12),1);
    Exit;
  B1361:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (127);
    v3 := Ord(v2 >= 32);
    if v3=0 then begin D.Step(1384); goto B1384 end else begin D.Step(1370); goto B1370 end;
  B1370:
    v1 := D.Pool()+174;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1382;
    D.Invoke(D.Target(11),5);
    Exit;
  B1382:
    D.Release(1);
    begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.Pool()+175;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1394;
    D.Invoke(D.Target(11),5);
    Exit;
  B1394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 3);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1403); goto B1403 end end else begin D.Step(1399); goto B1399 end;
  B1399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 27);
    D.ResultWord(v2);
    begin D.Step(1403); goto B1403 end;
  B1403:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1410); goto B1410 end else begin D.Step(1405); goto B1405 end;
  B1405:
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 89);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1418, B1423, B1428, B1430, B1431, B1436, B1445, B1451, B1452, B1464, B1469, B1472;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1418: goto B1418;
      1423: goto B1423;
      1428: goto B1428;
      1430: goto B1430;
      1431: goto B1431;
      1436: goto B1436;
      1445: goto B1445;
      1451: goto B1451;
      1452: goto B1452;
      1464: goto B1464;
      1469: goto B1469;
      1472: goto B1472;
    else D.Trap('invalid continuation') end;
  B1418:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1428); goto B1428 end end else begin D.Step(1423); goto B1423 end;
  B1423:
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(1428); goto B1428 end;
  B1428:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1431); goto B1431 end else begin D.Step(1430); goto B1430 end;
  B1430:
    D.ReturnFrame();
    Exit;
  B1431:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1436;
    D.Invoke(D.Target(4),5);
    Exit;
  B1436:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 1445;
    D.Invoke(D.Target(5),69);
    Exit;
  B1445:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1452); goto B1452 end else begin D.Step(1451); goto B1451 end;
  B1451:
    D.ReturnFrame();
    Exit;
  B1452:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+0)] := 9;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Global(5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(13);
    PC := 1464;
    D.Invoke(D.Target(5),69);
    Exit;
  B1464:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(1472); goto B1472 end else begin D.Step(1469); goto B1469 end;
  B1469:
    v1 := -(1);
    D.Words[D.Global(10)] := v1;
    begin D.Step(1472); goto B1472 end;
  B1472:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1473, B1487, B1488, B1492, B1499, B1504, B1508, B1510, B1516, B1522, B1527, B1533, B1543, B1549, B1554, B1560, B1631, B1641, B1647, B1653, B1658, B1664, B1674, B1680, B1685, B1691, B1692;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      1473: goto B1473;
      1487: goto B1487;
      1488: goto B1488;
      1492: goto B1492;
      1499: goto B1499;
      1504: goto B1504;
      1508: goto B1508;
      1510: goto B1510;
      1516: goto B1516;
      1522: goto B1522;
      1527: goto B1527;
      1533: goto B1533;
      1543: goto B1543;
      1549: goto B1549;
      1554: goto B1554;
      1560: goto B1560;
      1631: goto B1631;
      1641: goto B1641;
      1647: goto B1647;
      1653: goto B1653;
      1658: goto B1658;
      1664: goto B1664;
      1674: goto B1674;
      1680: goto B1680;
      1685: goto B1685;
      1691: goto B1691;
      1692: goto B1692;
    else D.Trap('invalid continuation') end;
  B1473:
    D.Reserve(5);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v3;
    PC := 1487;
    D.Enter(15,D.Frame^);
    Exit;
  B1487:
    PC := 1488;
    D.Enter(11,D.Frame^);
    Exit;
  B1488:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    if v2=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1492); goto B1492 end;
  B1492:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+11)] := 0;
    PC := 1499;
    D.Enter(13,D.Frame^);
    Exit;
  B1499:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1508); goto B1508 end else begin D.Step(1504); goto B1504 end;
  B1504:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1510); goto B1510 end;
  B1508:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1510); goto B1510 end;
  B1510:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1516;
    D.Invoke(D.Target(5),16);
    Exit;
  B1516:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1533); goto B1533 end else begin D.Step(1522); goto B1522 end;
  B1522:
    v1 := D.Pool()+176;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1527;
    D.Enter(2,D.Frame^);
    Exit;
  B1527:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1533:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1023);
    D.ResultWord(v4);
    PC := 1543;
    D.Invoke(D.Target(5),34);
    Exit;
  B1543:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1560); goto B1560 end else begin D.Step(1549); goto B1549 end;
  B1549:
    v1 := D.Pool()+178;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 1554;
    D.Enter(2,D.Frame^);
    Exit;
  B1554:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1560:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(88);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v2,1)] := Byte(68);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v3,2)] := Byte(48);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v4,3)] := Byte(0);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := v7 and (255);
    D.Bytes[D.ByteIndex(v5,4)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Global(5)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := SarLongInt(v11,8 and 31);
    D.Bytes[D.ByteIndex(v9,5)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Global(5)];
    v15 := D.Words[D.Check(Int64(v14)+9)];
    D.Bytes[D.ByteIndex(v13,6)] := Byte(v15);
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Global(5)];
    v18 := D.Words[D.Check(Int64(v17)+10)];
    D.Bytes[D.ByteIndex(v16,7)] := Byte(v18);
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Global(5)];
    v21 := D.Words[D.Check(Int64(v20)+8)];
    D.Bytes[D.ByteIndex(v19,8)] := Byte(v21);
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Global(5)];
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
    PC := 1631;
    D.Invoke(D.Target(6),1);
    Exit;
  B1631:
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
    PC := 1641;
    D.Invoke(D.Target(4),1);
    Exit;
  B1641:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1647;
    D.Invoke(D.Target(5),16);
    Exit;
  B1647:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1664); goto B1664 end else begin D.Step(1653); goto B1653 end;
  B1653:
    v1 := D.Pool()+182;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1658;
    D.Enter(2,D.Frame^);
    Exit;
  B1658:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1664:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1023);
    D.ResultWord(v4);
    PC := 1674;
    D.Invoke(D.Target(5),35);
    Exit;
  B1674:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1691); goto B1691 end else begin D.Step(1680); goto B1680 end;
  B1680:
    v1 := D.Pool()+184;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 1685;
    D.Enter(2,D.Frame^);
    Exit;
  B1685:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1691:
    PC := 1692;
    D.Enter(15,D.Frame^);
    Exit;
  B1692:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1693, B1707, B1713, B1717, B1719, B1742, B1745, B1794;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1693: goto B1693;
      1707: goto B1707;
      1713: goto B1713;
      1717: goto B1717;
      1719: goto B1719;
      1742: goto B1742;
      1745: goto B1745;
      1794: goto B1794;
    else D.Trap('invalid continuation') end;
  B1693:
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := Ord(v7 <= 0);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(1717); goto B1717 end end else begin D.Step(1707); goto B1707 end;
  B1707:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <= 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1717); goto B1717 end end else begin D.Step(1713); goto B1713 end;
  B1713:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(1717); goto B1717 end;
  B1717:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1745); goto B1745 end else begin D.Step(1719); goto B1719 end;
  B1719:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Pool()+188;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(36);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 1742;
    D.Invoke(D.Target(7),13);
    Exit;
  B1742:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B1745:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v1,v3,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v4,v6,kdMod);
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+13)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v8,v10,kdMod);
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Global(5)];
    v14 := D.Words[D.Check(Int64(v13)+8)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v12,v14,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v15;
    v16 := D.ExternalWord(D.Target(5),9);
    v17 := D.Pool()+198;
    v18 := D.Reserve(4);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(40);
    D.SaveValues();
    D.Store(v18);
    v19 := D.Take();
    v20 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v19)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v19)+1)] := v21;
    v22 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v19)+2)] := v22;
    v23 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v19)+3)] := v23;
    D.RestoreValues(v19);
    D.ResultWord(3);
    PC := 1794;
    D.Invoke(D.Target(7),13);
    Exit;
  B1794:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1797, B1814, B1819, B1832, B1835, B1836, B1839, B1842, B1846, B1859, B1861, B1886, B1891, B1893, B1899, B1912, B1923, B1930, B1934, B1946, B1956, B1961, B1963, B1970, B1974, B1980, B1986, B1992, B1997, B2007, B2045, B2059, B2062, B2065, B2077, B2079, B2092, B2098, B2103, B2110, B2116, B2118, B2121, B2127, B2135, B2138, B2139, B2141, B2152, B2157, B2169, B2173, B2179, B2193, B2195, B2205, B2209, B2210;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1797: goto B1797;
      1814: goto B1814;
      1819: goto B1819;
      1832: goto B1832;
      1835: goto B1835;
      1836: goto B1836;
      1839: goto B1839;
      1842: goto B1842;
      1846: goto B1846;
      1859: goto B1859;
      1861: goto B1861;
      1886: goto B1886;
      1891: goto B1891;
      1893: goto B1893;
      1899: goto B1899;
      1912: goto B1912;
      1923: goto B1923;
      1930: goto B1930;
      1934: goto B1934;
      1946: goto B1946;
      1956: goto B1956;
      1961: goto B1961;
      1963: goto B1963;
      1970: goto B1970;
      1974: goto B1974;
      1980: goto B1980;
      1986: goto B1986;
      1992: goto B1992;
      1997: goto B1997;
      2007: goto B2007;
      2045: goto B2045;
      2059: goto B2059;
      2062: goto B2062;
      2065: goto B2065;
      2077: goto B2077;
      2079: goto B2079;
      2092: goto B2092;
      2098: goto B2098;
      2103: goto B2103;
      2110: goto B2110;
      2116: goto B2116;
      2118: goto B2118;
      2121: goto B2121;
      2127: goto B2127;
      2135: goto B2135;
      2138: goto B2138;
      2139: goto B2139;
      2141: goto B2141;
      2152: goto B2152;
      2157: goto B2157;
      2169: goto B2169;
      2173: goto B2173;
      2179: goto B2179;
      2193: goto B2193;
      2195: goto B2195;
      2205: goto B2205;
      2209: goto B2209;
      2210: goto B2210;
    else D.Trap('invalid continuation') end;
  B1797:
    D.Reserve(14);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Global(2)];
    D.ResultWord(v4);
    PC := 1814;
    D.Invoke(D.Target(5),22);
    Exit;
  B1814:
    v1 := D.Argument();
    v2 := v1 and (4);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1835); goto B1835 end else begin D.Step(1819); goto B1819 end;
  B1819:
    v1 := D.Pool()+209;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1832;
    D.Invoke(D.Target(11),5);
    Exit;
  B1832:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1835:
    PC := 1836;
    D.Enter(11,D.Frame^);
    Exit;
  B1836:
    PC := 1839;
    D.Invoke(D.Target(8),7);
    Exit;
  B1839:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1861); goto B1861 end else begin D.Step(1842); goto B1842 end;
  B1842:
    D.ResultWord(0);
    PC := 1846;
    D.Invoke(D.Target(11),27);
    Exit;
  B1846:
    v1 := D.Pool()+216;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1859;
    D.Invoke(D.Target(11),5);
    Exit;
  B1859:
    D.Release(1);
    begin D.Step(1861); goto B1861 end;
  B1861:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) * (v8));
    v10 := D.Words[D.Global(5)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := LongInt(Int64(v9) * (v11));
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := Ord(v12 > 131072);
    if v13<>0 then begin D.ResultWord(1); begin D.Step(1891); goto B1891 end end else begin D.Step(1886); goto B1886 end;
  B1886:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 4096);
    D.ResultWord(v2);
    begin D.Step(1891); goto B1891 end;
  B1891:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1899); goto B1899 end else begin D.Step(1893); goto B1893 end;
  B1893:
    D.Words[D.Check(D.Frame^+9)] := 65536;
    begin D.Step(1899); goto B1899 end;
  B1899:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1912;
    D.Invoke(D.Target(1),3);
    Exit;
  B1912:
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1930); goto B1930 end else begin D.Step(1923); goto B1923 end;
  B1923:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+11)] := 0;
    PC := 1930;
    D.Enter(13,D.Frame^);
    Exit;
  B1930:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1934;
    D.Invoke(D.Target(5),18);
    Exit;
  B1934:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+14)] := -999999;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1946); goto B1946 end;
  B1946:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := Ord(v4 < v6);
    if v7=0 then begin D.Step(1961); goto B1961 end else begin D.Step(1956); goto B1956 end;
  B1956:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1963); goto B1963 end;
  B1961:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1963); goto B1963 end;
  B1963:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1974); goto B1974 end else begin D.Step(1970); goto B1970 end;
  B1970:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1974); goto B1974 end;
  B1974:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2127); goto B2127 end else begin D.Step(1980); goto B1980 end;
  B1980:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1986;
    D.Invoke(D.Target(5),16);
    Exit;
  B1986:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1997); goto B1997 end else begin D.Step(1992); goto B1992 end;
  B1992:
    v1 := D.Pool()+221;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1997;
    D.Enter(2,D.Frame^);
    Exit;
  B1997:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := KronosDivide(v3,100,kdDiv);
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdDiv);
    v6 := Ord(v1 <> v5);
    if v6=0 then begin D.Step(2079); goto B2079 end else begin D.Step(2007); goto B2007 end;
  B2007:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := KronosDivide(v2,100,kdDiv);
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v1,v3,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 15;
    v8 := D.Pool()+223;
    D.ResultWord(v8);
    D.ResultWord(5);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+17)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := KronosDivide(v11,100,kdDiv);
    if v12=0 then D.Trap('division by zero');
    v13 := KronosDivide(v10,v12,kdDiv);
    D.Words[D.Check(Int64(v9)+0)] := v13;
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 2045;
    D.Invoke(D.Target(10),4);
    Exit;
  B2045:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(8),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(1);
    PC := 2059;
    D.Invoke(D.Target(8),4);
    Exit;
  B2059:
    PC := 2062;
    D.Invoke(D.Target(8),7);
    Exit;
  B2062:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2079); goto B2079 end else begin D.Step(2065); goto B2065 end;
  B2065:
    v1 := D.Pool()+225;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2077;
    D.Invoke(D.Target(11),5);
    Exit;
  B2077:
    D.Release(1);
    begin D.Step(2079); goto B2079 end;
  B2079:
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
    PC := 2092;
    D.Invoke(D.Target(5),34);
    Exit;
  B2092:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2121); goto B2121 end else begin D.Step(2098); goto B2098 end;
  B2098:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2110); goto B2110 end else begin D.Step(2103); goto B2103 end;
  B2103:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v2 := D.Check(D.Frame^+16);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(2110); goto B2110 end;
  B2110:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(2121); goto B2121 end else begin D.Step(2116); goto B2116 end;
  B2116:
    PC := 2118;
    D.Enter(18,D.Frame^);
    Exit;
  B2118:
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2121); goto B2121 end;
  B2121:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(1946); goto B1946 end;
  B2127:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 > 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2139); goto B2139 end end else begin D.Step(2135); goto B2135 end;
  B2135:
    PC := 2138;
    D.Invoke(D.Target(8),7);
    Exit;
  B2138:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(2139); goto B2139 end;
  B2139:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2209); goto B2209 end else begin D.Step(2141); goto B2141 end;
  B2141:
    v1 := D.Pool()+227;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2152;
    D.Invoke(D.Target(11),5);
    Exit;
  B2152:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2173); goto B2173 end else begin D.Step(2157); goto B2157 end;
  B2157:
    v1 := D.Pool()+232;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2169;
    D.Invoke(D.Target(11),5);
    Exit;
  B2169:
    D.Release(1);
    begin D.Step(2195); goto B2195 end;
  B2173:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2195); goto B2195 end else begin D.Step(2179); goto B2179 end;
  B2179:
    v1 := D.Pool()+236;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2193;
    D.Invoke(D.Target(11),5);
    Exit;
  B2193:
    D.Release(1);
    begin D.Step(2195); goto B2195 end;
  B2195:
    v1 := D.Pool()+244;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2205;
    D.Invoke(D.Target(11),5);
    Exit;
  B2205:
    D.ResultWord(1);
    PC := 2209;
    D.Invoke(D.Target(11),27);
    Exit;
  B2209:
    PC := 2210;
    D.Enter(15,D.Frame^);
    Exit;
  B2210:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2211, B2224, B2227, B2228, B2230, B2241, B2247, B2260, B2262, B2272, B2279, B2281, B2283, B2284, B2291, B2293, B2300, B2303, B2333, B2341, B2346, B2353, B2355, B2357;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2211: goto B2211;
      2224: goto B2224;
      2227: goto B2227;
      2228: goto B2228;
      2230: goto B2230;
      2241: goto B2241;
      2247: goto B2247;
      2260: goto B2260;
      2262: goto B2262;
      2272: goto B2272;
      2279: goto B2279;
      2281: goto B2281;
      2283: goto B2283;
      2284: goto B2284;
      2291: goto B2291;
      2293: goto B2293;
      2300: goto B2300;
      2303: goto B2303;
      2333: goto B2333;
      2341: goto B2341;
      2346: goto B2346;
      2353: goto B2353;
      2355: goto B2355;
      2357: goto B2357;
    else D.Trap('invalid continuation') end;
  B2211:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := Ord(v3 > 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2228); goto B2228 end end else begin D.Step(2224); goto B2224 end;
  B2224:
    PC := 2227;
    D.Invoke(D.Target(8),7);
    Exit;
  B2227:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(2228); goto B2228 end;
  B2228:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2272); goto B2272 end else begin D.Step(2230); goto B2230 end;
  B2230:
    v1 := D.Pool()+264;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2241;
    D.Invoke(D.Target(11),5);
    Exit;
  B2241:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2247); goto B2247 end;
  B2247:
    v1 := D.Pool()+270;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2260;
    D.Invoke(D.Target(11),5);
    Exit;
  B2260:
    D.Release(1);
    begin D.Step(2262); goto B2262 end;
  B2262:
    v1 := D.Pool()+274;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2272;
    D.Invoke(D.Target(11),5);
    Exit;
  B2272:
    D.ResultWord(45);
    D.ResultWord(102);
    PC := 2279;
    D.Invoke(D.Target(9),3);
    Exit;
  B2279:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2283); goto B2283 end else begin D.Step(2281); goto B2281 end;
  B2281:
    PC := 2283;
    D.Enter(16,D.Frame^);
    Exit;
  B2283:
    PC := 2284;
    D.Enter(15,D.Frame^);
    Exit;
  B2284:
    D.ResultWord(45);
    D.ResultWord(102);
    PC := 2291;
    D.Invoke(D.Target(9),3);
    Exit;
  B2291:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2346); goto B2346 end else begin D.Step(2293); goto B2293 end;
  B2293:
    D.ResultWord(45);
    D.ResultWord(115);
    PC := 2300;
    D.Invoke(D.Target(9),3);
    Exit;
  B2300:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2346); goto B2346 end else begin D.Step(2303); goto B2303 end;
  B2303:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v4)+1)] := 1;
    v6 := D.Pool()+275;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(4096);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2333;
    D.Invoke(D.Target(5),68);
    Exit;
  B2333:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2346); goto B2346 end else begin D.Step(2341); goto B2341 end;
  B2341:
    v1 := D.Pool()+276;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2346;
    D.Enter(2,D.Frame^);
    Exit;
  B2346:
    D.ResultWord(45);
    D.ResultWord(118);
    PC := 2353;
    D.Invoke(D.Target(9),3);
    Exit;
  B2353:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2357); goto B2357 end else begin D.Step(2355); goto B2355 end;
  B2355:
    PC := 2357;
    D.Enter(17,D.Frame^);
    Exit;
  B2357:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2358, B2386, B2394, B2401, B2418, B2450, B2452, B2465, B2470, B2471, B2491, B2499;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      2358: goto B2358;
      2386: goto B2386;
      2394: goto B2394;
      2401: goto B2401;
      2418: goto B2418;
      2450: goto B2450;
      2452: goto B2452;
      2465: goto B2465;
      2470: goto B2470;
      2471: goto B2471;
      2491: goto B2491;
      2499: goto B2499;
    else D.Trap('invalid continuation') end;
  B2358:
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
    PC := 2386;
    D.Invoke(D.Target(5),69);
    Exit;
  B2386:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 129);
    if v4=0 then begin D.Step(2452); goto B2452 end else begin D.Step(2394); goto B2394 end;
  B2394:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(2452); goto B2452 end else begin D.Step(2401); goto B2401 end;
  B2401:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 2418;
    D.Invoke(D.Target(1),3);
    Exit;
  B2418:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v5)+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v10)+5)] := 0;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+9)];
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
    PC := 2450;
    D.Invoke(D.Target(5),69);
    Exit;
  B2450:
    begin D.Step(2465); goto B2465 end;
  B2452:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (10));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    begin D.Step(2465); goto B2465 end;
  B2465:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(2471); goto B2471 end else begin D.Step(2470); goto B2470 end;
  B2470:
    D.ReturnFrame();
    Exit;
  B2471:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Pool()+278;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(25);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 2491;
    D.Invoke(D.Target(7),13);
    Exit;
  B2491:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2499:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2500, B2531, B2537, B2572, B2580, B2583;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2500: goto B2500;
      2531: goto B2531;
      2537: goto B2537;
      2572: goto B2572;
      2580: goto B2580;
      2583: goto B2583;
    else D.Trap('invalid continuation') end;
  B2500:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+3)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v4)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.Words[D.Check(Int64(v9)+5)] := 0;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+9)];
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
    PC := 2531;
    D.Invoke(D.Target(5),69);
    Exit;
  B2531:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2580); goto B2580 end else begin D.Step(2537); goto B2537 end;
  B2537:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (14));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.ExternalWord(D.Target(5),9);
    v4 := D.Pool()+245;
    v5 := D.Reserve(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(33);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v6)+1)] := 0;
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v8 := D.Pool()+285;
    D.Words[D.Check(Int64(v6)+3)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(3);
    PC := 2572;
    D.Invoke(D.Target(7),13);
    Exit;
  B2572:
    D.Release(4);
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2580:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2583;
    D.Enter(20,v1);
    Exit;
  B2583:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2584, B2599, B2605, B2610, B2616, B2634, B2639, B2640, B2653, B2659, B2664, B2670, B2684, B2691, B2697, B2739, B2741, B2757;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2584: goto B2584;
      2599: goto B2599;
      2605: goto B2605;
      2610: goto B2610;
      2616: goto B2616;
      2634: goto B2634;
      2639: goto B2639;
      2640: goto B2640;
      2653: goto B2653;
      2659: goto B2659;
      2664: goto B2664;
      2670: goto B2670;
      2684: goto B2684;
      2691: goto B2691;
      2697: goto B2697;
      2739: goto B2739;
      2741: goto B2741;
      2757: goto B2757;
    else D.Trap('invalid continuation') end;
  B2584:
    D.Reserve(3);
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) * (v8));
    D.ResultWord(v1);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 2599;
    D.Invoke(D.Target(5),16);
    Exit;
  B2599:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2616); goto B2616 end else begin D.Step(2605); goto B2605 end;
  B2605:
    v1 := D.Pool()+287;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2610;
    D.Enter(2,D.Frame^);
    Exit;
  B2610:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2616:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 2634;
    D.Invoke(D.Target(5),34);
    Exit;
  B2634:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(2640); goto B2640 end else begin D.Step(2639); goto B2639 end;
  B2639:
    D.ReturnFrame();
    Exit;
  B2640:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) * (v8));
    D.ResultWord(v1);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 2653;
    D.Invoke(D.Target(5),16);
    Exit;
  B2653:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2670); goto B2670 end else begin D.Step(2659); goto B2659 end;
  B2659:
    v1 := D.Pool()+289;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2664;
    D.Enter(2,D.Frame^);
    Exit;
  B2664:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2670:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := Ord(v4 <= v6);
    if v7=0 then begin D.Step(2757); goto B2757 end else begin D.Step(2684); goto B2684 end;
  B2684:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2691;
    D.Invoke(D.Target(5),30);
    Exit;
  B2691:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2741); goto B2741 end else begin D.Step(2697); goto B2697 end;
  B2697:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Pool()+254;
    v3 := D.Reserve(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(39);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v7,v9,kdDiv);
    D.Words[D.Check(Int64(v4)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := D.Words[D.Global(5)];
    v14 := D.Words[D.Check(Int64(v13)+8)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v12,v14,kdMod);
    D.Words[D.Check(Int64(v4)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := v16;
    v17 := D.Pool()+291;
    D.Words[D.Check(Int64(v4)+4)] := v17;
    D.RestoreValues(v4);
    D.ResultWord(4);
    PC := 2739;
    D.Invoke(D.Target(7),13);
    Exit;
  B2739:
    D.Release(5);
    begin D.Step(2741); goto B2741 end;
  B2741:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := SarLongInt(v3,2 and 31);
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(2684); goto B2684 end else begin D.Step(2757); goto B2757 end;
  B2757:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2758, B2773, B2779, B2784, B2790, B2808, B2813, B2814, B2827, B2841, B2848, B2854, B2896, B2898, B2914;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2758: goto B2758;
      2773: goto B2773;
      2779: goto B2779;
      2784: goto B2784;
      2790: goto B2790;
      2808: goto B2808;
      2813: goto B2813;
      2814: goto B2814;
      2827: goto B2827;
      2841: goto B2841;
      2848: goto B2848;
      2854: goto B2854;
      2896: goto B2896;
      2898: goto B2898;
      2914: goto B2914;
    else D.Trap('invalid continuation') end;
  B2758:
    D.Reserve(3);
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) * (v8));
    D.ResultWord(v1);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 2773;
    D.Invoke(D.Target(5),16);
    Exit;
  B2773:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2790); goto B2790 end else begin D.Step(2779); goto B2779 end;
  B2779:
    v1 := D.Pool()+293;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2784;
    D.Enter(2,D.Frame^);
    Exit;
  B2784:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2790:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 2808;
    D.Invoke(D.Target(5),35);
    Exit;
  B2808:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(2814); goto B2814 end else begin D.Step(2813); goto B2813 end;
  B2813:
    D.ReturnFrame();
    Exit;
  B2814:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) * (v8));
    D.ResultWord(v1);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 2827;
    D.Invoke(D.Target(5),16);
    Exit;
  B2827:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := Ord(v4 <= v6);
    if v7=0 then begin D.Step(2914); goto B2914 end else begin D.Step(2841); goto B2841 end;
  B2841:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2848;
    D.Invoke(D.Target(5),31);
    Exit;
  B2848:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2898); goto B2898 end else begin D.Step(2854); goto B2854 end;
  B2854:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Pool()+254;
    v3 := D.Reserve(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(39);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v7,v9,kdDiv);
    D.Words[D.Check(Int64(v4)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := D.Words[D.Global(5)];
    v14 := D.Words[D.Check(Int64(v13)+8)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v12,v14,kdMod);
    D.Words[D.Check(Int64(v4)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := v16;
    v17 := D.Pool()+295;
    D.Words[D.Check(Int64(v4)+4)] := v17;
    D.RestoreValues(v4);
    D.ResultWord(4);
    PC := 2896;
    D.Invoke(D.Target(7),13);
    Exit;
  B2896:
    D.Release(5);
    begin D.Step(2898); goto B2898 end;
  B2898:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := SarLongInt(v3,2 and 31);
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(2841); goto B2841 end else begin D.Step(2914); goto B2914 end;
  B2914:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2915, B2937, B2942, B2955, B2958, B2959, B2961, B2997, B3001, B3003, B3006, B3019, B3022, B3033, B3046, B3049, B3056, B3061, B3065, B3069, B3072, B3082, B3083, B3087, B3090, B3093, B3103, B3105, B3112, B3114, B3125, B3137, B3143, B3144, B3147, B3148, B3163, B3169, B3171, B3177, B3184, B3194, B3196, B3197, B3200, B3216, B3225, B3230, B3239, B3241, B3252, B3260, B3301, B3315, B3318, B3321, B3333, B3335, B3338, B3340, B3365, B3371, B3413, B3415, B3418, B3420, B3425, B3427, B3430, B3433, B3437;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      2915: goto B2915;
      2937: goto B2937;
      2942: goto B2942;
      2955: goto B2955;
      2958: goto B2958;
      2959: goto B2959;
      2961: goto B2961;
      2997: goto B2997;
      3001: goto B3001;
      3003: goto B3003;
      3006: goto B3006;
      3019: goto B3019;
      3022: goto B3022;
      3033: goto B3033;
      3046: goto B3046;
      3049: goto B3049;
      3056: goto B3056;
      3061: goto B3061;
      3065: goto B3065;
      3069: goto B3069;
      3072: goto B3072;
      3082: goto B3082;
      3083: goto B3083;
      3087: goto B3087;
      3090: goto B3090;
      3093: goto B3093;
      3103: goto B3103;
      3105: goto B3105;
      3112: goto B3112;
      3114: goto B3114;
      3125: goto B3125;
      3137: goto B3137;
      3143: goto B3143;
      3144: goto B3144;
      3147: goto B3147;
      3148: goto B3148;
      3163: goto B3163;
      3169: goto B3169;
      3171: goto B3171;
      3177: goto B3177;
      3184: goto B3184;
      3194: goto B3194;
      3196: goto B3196;
      3197: goto B3197;
      3200: goto B3200;
      3216: goto B3216;
      3225: goto B3225;
      3230: goto B3230;
      3239: goto B3239;
      3241: goto B3241;
      3252: goto B3252;
      3260: goto B3260;
      3301: goto B3301;
      3315: goto B3315;
      3318: goto B3318;
      3321: goto B3321;
      3333: goto B3333;
      3335: goto B3335;
      3338: goto B3338;
      3340: goto B3340;
      3365: goto B3365;
      3371: goto B3371;
      3413: goto B3413;
      3415: goto B3415;
      3418: goto B3418;
      3420: goto B3420;
      3425: goto B3425;
      3427: goto B3427;
      3430: goto B3430;
      3433: goto B3433;
      3437: goto B3437;
    else D.Trap('invalid continuation') end;
  B2915:
    D.Reserve(17);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Global(2)];
    D.ResultWord(v5);
    PC := 2937;
    D.Invoke(D.Target(5),22);
    Exit;
  B2937:
    v1 := D.Argument();
    v2 := v1 and (4);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2958); goto B2958 end else begin D.Step(2942); goto B2942 end;
  B2942:
    v1 := D.Pool()+297;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2955;
    D.Invoke(D.Target(11),5);
    Exit;
  B2955:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2958:
    PC := 2959;
    D.Enter(11,D.Frame^);
    Exit;
  B2959:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 2961;
    D.Enter(5,D.Frame^);
    Exit;
  B2961:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := v8 and (8);
    v10 := Ord(v9 <> 0);
    D.Words[D.Check(D.Frame^+15)] := v10;
    v11 := D.Words[D.Global(5)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := v12 and (16);
    v14 := Ord(v13 <> 0);
    D.Words[D.Check(D.Frame^+16)] := v14;
    v15 := D.Words[D.Global(5)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := v16 and (32);
    v18 := Ord(v17 <> 0);
    D.Words[D.Check(D.Frame^+17)] := v18;
    v19 := D.Words[D.Check(D.Frame^+15)];
    if v19<>0 then begin D.ResultWord(1); begin D.Step(3003); goto B3003 end end else begin D.Step(2997); goto B2997 end;
  B2997:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3003); goto B3003 end end else begin D.Step(3001); goto B3001 end;
  B3001:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    begin D.Step(3003); goto B3003 end;
  B3003:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3022); goto B3022 end else begin D.Step(3006); goto B3006 end;
  B3006:
    v1 := D.Pool()+304;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3019;
    D.Invoke(D.Target(11),5);
    Exit;
  B3019:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3022:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := Ord(v5 > 1);
    if v6=0 then begin D.Step(3049); goto B3049 end else begin D.Step(3033); goto B3033 end;
  B3033:
    v1 := D.Pool()+312;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(39);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3046;
    D.Invoke(D.Target(11),5);
    Exit;
  B3046:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3049:
    D.ResultWord(45);
    D.ResultWord(115);
    PC := 3056;
    D.Invoke(D.Target(9),3);
    Exit;
  B3056:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    if v2=0 then begin D.Step(3065); goto B3065 end else begin D.Step(3061); goto B3061 end;
  B3061:
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(3083); goto B3083 end;
  B3065:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(3083); goto B3083 end else begin D.Step(3069); goto B3069 end;
  B3069:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(3082); goto B3082 end end else begin D.Step(3072); goto B3072 end;
  B3072:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v1) * (v3));
    v5 := Ord(v4 <= 131072);
    D.ResultWord(v5);
    begin D.Step(3082); goto B3082 end;
  B3082:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(3083); goto B3083 end;
  B3083:
    D.ResultWord(1);
    PC := 3087;
    D.Invoke(D.Target(11),37);
    Exit;
  B3087:
    PC := 3090;
    D.Invoke(D.Target(11),3);
    Exit;
  B3090:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(3105); goto B3105 end else begin D.Step(3093); goto B3093 end;
  B3093:
    v1 := D.Pool()+322;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3103;
    D.Invoke(D.Target(11),5);
    Exit;
  B3103:
    begin D.Step(3125); goto B3125 end;
  B3105:
    D.ResultWord(45);
    D.ResultWord(115);
    PC := 3112;
    D.Invoke(D.Target(9),3);
    Exit;
  B3112:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3125); goto B3125 end else begin D.Step(3114); goto B3114 end;
  B3114:
    v1 := D.Pool()+324;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(55);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3125;
    D.Invoke(D.Target(11),5);
    Exit;
  B3125:
    v1 := D.Pool()+338;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3137;
    D.Invoke(D.Target(11),5);
    Exit;
  B3137:
    D.Release(1);
    D.ResultWord(0);
    PC := 3143;
    D.Invoke(D.Target(11),37);
    Exit;
  B3143:
    PC := 3144;
    D.Enter(14,D.Frame^);
    Exit;
  B3144:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3148); goto B3148 end else begin D.Step(3147); goto B3147 end;
  B3147:
    D.ReturnFrame();
    Exit;
  B3148:
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.Pool()+342;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3163;
    D.Invoke(D.Target(11),5);
    Exit;
  B3163:
    D.Release(1);
    D.ResultWord(0);
    PC := 3169;
    D.Invoke(D.Target(11),27);
    Exit;
  B3169:
    PC := 3171;
    D.Enter(21,D.Frame^);
    Exit;
  B3171:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(3184); goto B3184 end else begin D.Step(3177); goto B3177 end;
  B3177:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+11)] := 0;
    PC := 3184;
    D.Enter(13,D.Frame^);
    Exit;
  B3184:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := v2 and (56);
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(3197); goto B3197 end else begin D.Step(3194); goto B3194 end;
  B3194:
    PC := 3196;
    D.Enter(22,D.Frame^);
    Exit;
  B3196:
    D.ReturnFrame();
    Exit;
  B3197:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(3216); goto B3216 end else begin D.Step(3200); goto B3200 end;
  B3200:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) * (v6));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 3216;
    D.Invoke(D.Target(1),3);
    Exit;
  B3216:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+18)] := 0;
    begin D.Step(3225); goto B3225 end;
  B3225:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3239); goto B3239 end else begin D.Step(3230); goto B3230 end;
  B3230:
    v1 := D.Check(D.Frame^+18);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := KronosDivide(v2,10,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(3225); goto B3225 end;
  B3239:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(3241); goto B3241 end;
  B3241:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := Ord(v1 < v6);
    if v7=0 then begin D.Step(3425); goto B3425 end else begin D.Step(3252); goto B3252 end;
  B3252:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v1,v3,kdMod);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3335); goto B3335 end else begin D.Step(3260); goto B3260 end;
  B3260:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 15;
    v4 := D.Pool()+347;
    D.ResultWord(v4);
    D.ResultWord(13);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+20)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+19)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v7,v9,kdDiv);
    D.Words[D.Check(Int64(v5)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+19)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := LongInt(Int64(v12) - (1));
    D.Words[D.Check(Int64(v5)+2)] := v13;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 3301;
    D.Invoke(D.Target(10),4);
    Exit;
  B3301:
    D.Release(5);
    v1 := D.ExternalWord(D.Target(8),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(1);
    PC := 3315;
    D.Invoke(D.Target(8),4);
    Exit;
  B3315:
    PC := 3318;
    D.Invoke(D.Target(8),7);
    Exit;
  B3318:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3335); goto B3335 end else begin D.Step(3321); goto B3321 end;
  B3321:
    v1 := D.Pool()+351;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3333;
    D.Invoke(D.Target(11),5);
    Exit;
  B3333:
    D.Release(1);
    begin D.Step(3335); goto B3335 end;
  B3335:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(3340); goto B3340 end else begin D.Step(3338); goto B3338 end;
  B3338:
    PC := 3340;
    D.Enter(23,D.Frame^);
    Exit;
  B3340:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 11;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v3)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := LongInt(Int64(v7) * (v8));
    D.Words[D.Check(Int64(v6)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v10)+4)] := v11;
    v12 := D.Words[D.Global(2)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(13);
    PC := 3365;
    D.Invoke(D.Target(5),69);
    Exit;
  B3365:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3415); goto B3415 end else begin D.Step(3371); goto B3371 end;
  B3371:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(5),9);
    v3 := D.Pool()+245;
    v4 := D.Reserve(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(33);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+19)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v7,v9,kdDiv);
    D.Words[D.Check(Int64(v5)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+19)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v11,v13,kdMod);
    D.Words[D.Check(Int64(v5)+2)] := v14;
    v15 := D.Pool()+353;
    D.Words[D.Check(Int64(v5)+3)] := v15;
    D.RestoreValues(v5);
    D.ResultWord(3);
    PC := 3413;
    D.Invoke(D.Target(7),13);
    Exit;
  B3413:
    D.Release(4);
    begin D.Step(3415); goto B3415 end;
  B3415:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(3420); goto B3420 end else begin D.Step(3418); goto B3418 end;
  B3418:
    PC := 3420;
    D.Enter(24,D.Frame^);
    Exit;
  B3420:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3241); goto B3241 end;
  B3425:
    PC := 3427;
    D.Enter(20,D.Frame^);
    Exit;
  B3427:
    PC := 3430;
    D.Invoke(D.Target(8),7);
    Exit;
  B3430:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3437); goto B3437 end else begin D.Step(3433); goto B3433 end;
  B3433:
    D.ResultWord(1);
    PC := 3437;
    D.Invoke(D.Target(11),27);
    Exit;
  B3437:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3438, B3447, B3452, B3465, B3468, B3469, B3481, B3487, B3490, B3494, B3498, B3507, B3510, B3513, B3528, B3530, B3553, B3560, B3566, B3570, B3573, B3576, B3580;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3438: goto B3438;
      3447: goto B3447;
      3452: goto B3452;
      3465: goto B3465;
      3468: goto B3468;
      3469: goto B3469;
      3481: goto B3481;
      3487: goto B3487;
      3490: goto B3490;
      3494: goto B3494;
      3498: goto B3498;
      3507: goto B3507;
      3510: goto B3510;
      3513: goto B3513;
      3528: goto B3528;
      3530: goto B3530;
      3553: goto B3553;
      3560: goto B3560;
      3566: goto B3566;
      3570: goto B3570;
      3573: goto B3573;
      3576: goto B3576;
      3580: goto B3580;
    else D.Trap('invalid continuation') end;
  B3438:
    D.Reserve(8);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    PC := 3447;
    D.Invoke(D.Target(5),22);
    Exit;
  B3447:
    v1 := D.Argument();
    v2 := v1 and (4);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3468); goto B3468 end else begin D.Step(3452); goto B3452 end;
  B3452:
    v1 := D.Pool()+355;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3465;
    D.Invoke(D.Target(11),5);
    Exit;
  B3465:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3468:
    PC := 3469;
    D.Enter(11,D.Frame^);
    Exit;
  B3469:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+8)] := v6;
    D.ResultWord(3);
    PC := 3481;
    D.Invoke(D.Target(6),5);
    Exit;
  B3481:
    v1 := D.Argument();
    v2 := D.Check(Int64(v1)+30);
    D.Words[D.Check(D.Frame^+7)] := v2;
    PC := 3487;
    D.Invoke(D.Target(8),7);
    Exit;
  B3487:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3494); goto B3494 end else begin D.Step(3490); goto B3490 end;
  B3490:
    D.ResultWord(0);
    PC := 3494;
    D.Invoke(D.Target(11),27);
    Exit;
  B3494:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(3498); goto B3498 end;
  B3498:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := Ord(v1 < v6);
    if v7=0 then begin D.Step(3560); goto B3560 end else begin D.Step(3507); goto B3507 end;
  B3507:
    PC := 3510;
    D.Invoke(D.Target(8),7);
    Exit;
  B3510:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3530); goto B3530 end else begin D.Step(3513); goto B3513 end;
  B3513:
    v1 := D.Pool()+362;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v3,v5,kdDiv);
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3528;
    D.Invoke(D.Target(11),5);
    Exit;
  B3528:
    D.Release(1);
    begin D.Step(3530); goto B3530 end;
  B3530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 12;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v5) * (v6));
    D.Words[D.Check(Int64(v4)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+4)] := 2147483520;
    v9 := D.Words[D.Global(2)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(13);
    PC := 3553;
    D.Invoke(D.Target(5),69);
    Exit;
  B3553:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    Inc(D.Words[D.Check(v1)],v3);
    begin D.Step(3498); goto B3498 end;
  B3560:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(3);
    PC := 3566;
    D.Invoke(D.Target(6),5);
    Exit;
  B3566:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    if v4=0 then begin D.Step(3494); goto B3494 end else begin D.Step(3570); goto B3570 end;
  B3570:
    PC := 3573;
    D.Invoke(D.Target(8),7);
    Exit;
  B3573:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3580); goto B3580 end else begin D.Step(3576); goto B3576 end;
  B3576:
    D.ResultWord(1);
    PC := 3580;
    D.Invoke(D.Target(11),27);
    Exit;
  B3580:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3581, B3602, B3609, B3627, B3631;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3581: goto B3581;
      3602: goto B3602;
      3609: goto B3609;
      3627: goto B3627;
      3631: goto B3631;
    else D.Trap('invalid continuation') end;
  B3581:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if (v6<0) or (v6>63) then D.Trap('range');
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Global(3)];
    v9 := D.Pool()+364;
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(63);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 3602;
    D.Invoke(D.Target(5),46);
    Exit;
  B3602:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(3631); goto B3631 end else begin D.Step(3609); goto B3609 end;
  B3609:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if (v4<0) or (v4>63) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Global(3)];
    D.ResultWord(v6);
    D.ResultWord(31);
    D.ResultWord(v7);
    D.ResultWord(63);
    PC := 3627;
    D.Invoke(D.Target(10),3);
    Exit;
  B3627:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(3631); goto B3631 end;
  B3631:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3632, B3646, B3656, B3660, B3673, B3678, B3699, B3703, B3730, B3732, B3741;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3632: goto B3632;
      3646: goto B3646;
      3656: goto B3656;
      3660: goto B3660;
      3673: goto B3673;
      3678: goto B3678;
      3699: goto B3699;
      3703: goto B3703;
      3730: goto B3730;
      3732: goto B3732;
      3741: goto B3741;
    else D.Trap('invalid continuation') end;
  B3632:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(3741); goto B3741 end else begin D.Step(3646); goto B3646 end;
  B3646:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    PC := 3656;
    D.Invoke(D.Target(5),22);
    Exit;
  B3656:
    v1 := D.Argument();
    v2 := v1 and (4);
    if v2=0 then begin D.Step(3732); goto B3732 end else begin D.Step(3660); goto B3660 end;
  B3660:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(13);
    PC := 3673;
    D.Invoke(D.Target(5),69);
    Exit;
  B3673:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(3703); goto B3703 end else begin D.Step(3678); goto B3678 end;
  B3678:
    v1 := D.Pool()+365;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3699;
    D.Invoke(D.Target(7),12);
    Exit;
  B3699:
    D.Release(1);
    begin D.Step(3732); goto B3732 end;
  B3703:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Pool()+372;
    v5 := D.Reserve(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>63) then D.Trap('range');
    v10 := LongInt(Cardinal(v9) shl (3 and 31));
    v11 := LongInt(Int64(v8) + (v10));
    D.Words[D.Check(Int64(v6)+0)] := v11;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 3730;
    D.Invoke(D.Target(7),13);
    Exit;
  B3730:
    D.Release(1);
    begin D.Step(3732); goto B3732 end;
  B3732:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3646); goto B3646 end else begin D.Step(3741); goto B3741 end;
  B3741:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B3742, B3756, B3766, B3771, B3784, B3793;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3742: goto B3742;
      3756: goto B3756;
      3766: goto B3766;
      3771: goto B3771;
      3784: goto B3784;
      3793: goto B3793;
    else D.Trap('invalid continuation') end;
  B3742:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(3793); goto B3793 end else begin D.Step(3756); goto B3756 end;
  B3756:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    PC := 3766;
    D.Invoke(D.Target(5),22);
    Exit;
  B3766:
    v1 := D.Argument();
    v2 := v1 and (4);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3784); goto B3784 end else begin D.Step(3771); goto B3771 end;
  B3771:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(13);
    PC := 3784;
    D.Invoke(D.Target(5),69);
    Exit;
  B3784:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3756); goto B3756 end else begin D.Step(3793); goto B3793 end;
  B3793:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3794, B3831, B3836, B3847, B3849, B3855, B3864, B3866, B3868, B3873, B3875, B3877, B3881, B3887, B3892, B3894, B3896, B3901, B3904;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3794: goto B3794;
      3831: goto B3831;
      3836: goto B3836;
      3847: goto B3847;
      3849: goto B3849;
      3855: goto B3855;
      3864: goto B3864;
      3866: goto B3866;
      3868: goto B3868;
      3873: goto B3873;
      3875: goto B3875;
      3877: goto B3877;
      3881: goto B3881;
      3887: goto B3887;
      3892: goto B3892;
      3894: goto B3894;
      3896: goto B3896;
      3901: goto B3901;
      3904: goto B3904;
    else D.Trap('invalid continuation') end;
  B3794:
    D.Reserve(6);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Reserve(512);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 10;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+4)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v8 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 3831;
    D.Invoke(D.Target(5),64);
    Exit;
  B3831:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3836;
    D.Invoke(D.Target(5),64);
    Exit;
  B3836:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := D.Words[D.Global(3)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(v3);
    PC := 3847;
    D.Invoke(D.Target(5),65);
    Exit;
  B3847:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3855); goto B3855 end else begin D.Step(3849); goto B3849 end;
  B3849:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3868); goto B3868 end;
  B3855:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(v3);
    PC := 3864;
    D.Invoke(D.Target(5),65);
    Exit;
  B3864:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3877); goto B3877 end else begin D.Step(3866); goto B3866 end;
  B3866:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3868); goto B3868 end;
  B3868:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(3836); goto B3836 end else begin D.Step(3873); goto B3873 end;
  B3873:
    PC := 3875;
    D.Enter(27,D.Frame^);
    Exit;
  B3875:
    begin D.Step(3836); goto B3836 end;
  B3877:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 3881;
    D.Invoke(D.Target(5),67);
    Exit;
  B3881:
    v1 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    PC := 3887;
    D.Invoke(D.Target(5),67);
    Exit;
  B3887:
    D.ResultWord(5);
    D.ResultWord(3);
    PC := 3892;
    D.Invoke(D.Target(6),7);
    Exit;
  B3892:
    PC := 3894;
    D.Enter(28,D.Frame^);
    Exit;
  B3894:
    PC := 3896;
    D.Enter(29,D.Frame^);
    Exit;
  B3896:
    D.ResultWord(1);
    D.ResultWord(3);
    PC := 3901;
    D.Invoke(D.Target(6),7);
    Exit;
  B3901:
    D.Mask^ := 0;
    PC := 3904;
    D.Idle();
    Exit;
  B3904:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3905, B3916, B3918, B3922;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3905: goto B3905;
      3916: goto B3916;
      3918: goto B3918;
      3922: goto B3922;
    else D.Trap('invalid continuation') end;
  B3905:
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
    PC := 3916;
    D.Invoke(D.Target(9),5);
    Exit;
  B3916:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3922); goto B3922 end else begin D.Step(3918); goto B3918 end;
  B3918:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+14)] := 1;
    D.ReturnFrame();
    Exit;
  B3922:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3927, B3939, B3947, B3955, B3963, B3971, B3979, B3987, B3995, B4003, B4011, B4015, B4016, B4021, B4026, B4031, B4038, B4040, B4043, B4045, B4056, B4061, B4062, B4064, B4069, B4072, B4077, B4080, B4085, B4088, B4093, B4101, B4106, B4109, B4114, B4117, B4122, B4125, B4130, B4133, B4138, B4141, B4146, B4149, B4150, B4152, B4155;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3927: goto B3927;
      3939: goto B3939;
      3947: goto B3947;
      3955: goto B3955;
      3963: goto B3963;
      3971: goto B3971;
      3979: goto B3979;
      3987: goto B3987;
      3995: goto B3995;
      4003: goto B4003;
      4011: goto B4011;
      4015: goto B4015;
      4016: goto B4016;
      4021: goto B4021;
      4026: goto B4026;
      4031: goto B4031;
      4038: goto B4038;
      4040: goto B4040;
      4043: goto B4043;
      4045: goto B4045;
      4056: goto B4056;
      4061: goto B4061;
      4062: goto B4062;
      4064: goto B4064;
      4069: goto B4069;
      4072: goto B4072;
      4077: goto B4077;
      4080: goto B4080;
      4085: goto B4085;
      4088: goto B4088;
      4093: goto B4093;
      4101: goto B4101;
      4106: goto B4106;
      4109: goto B4109;
      4114: goto B4114;
      4117: goto B4117;
      4122: goto B4122;
      4125: goto B4125;
      4130: goto B4130;
      4133: goto B4133;
      4138: goto B4138;
      4141: goto B4141;
      4146: goto B4146;
      4149: goto B4149;
      4150: goto B4150;
      4152: goto B4152;
      4155: goto B4155;
    else D.Trap('invalid continuation') end;
  B3927:
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.Pool()+375;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 3939;
    D.Enter(31,D.Frame^);
    Exit;
  B3939:
    v1 := D.Pool()+376;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 3947;
    D.Enter(31,D.Frame^);
    Exit;
  B3947:
    v1 := D.Pool()+377;
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 3955;
    D.Enter(31,D.Frame^);
    Exit;
  B3955:
    v1 := D.Pool()+378;
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 3963;
    D.Enter(31,D.Frame^);
    Exit;
  B3963:
    v1 := D.Pool()+379;
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 3971;
    D.Enter(31,D.Frame^);
    Exit;
  B3971:
    v1 := D.Pool()+380;
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 3979;
    D.Enter(31,D.Frame^);
    Exit;
  B3979:
    v1 := D.Pool()+381;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 3987;
    D.Enter(31,D.Frame^);
    Exit;
  B3987:
    v1 := D.Pool()+382;
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 3995;
    D.Enter(31,D.Frame^);
    Exit;
  B3995:
    v1 := D.Pool()+383;
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 4003;
    D.Enter(31,D.Frame^);
    Exit;
  B4003:
    v1 := D.Pool()+385;
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 4011;
    D.Enter(31,D.Frame^);
    Exit;
  B4011:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4016); goto B4016 end else begin D.Step(4015); goto B4015 end;
  B4015:
    D.ReturnFrame();
    Exit;
  B4016:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4061); goto B4061 end else begin D.Step(4021); goto B4021 end;
  B4021:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4061); goto B4061 end else begin D.Step(4026); goto B4026 end;
  B4026:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(4038); goto B4038 end end else begin D.Step(4031); goto B4031 end;
  B4031:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    v6 := Ord(v1 <> v5);
    D.ResultWord(v6);
    begin D.Step(4038); goto B4038 end;
  B4038:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4043); goto B4043 end end else begin D.Step(4040); goto B4040 end;
  B4040:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(4043); goto B4043 end;
  B4043:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4061); goto B4061 end else begin D.Step(4045); goto B4045 end;
  B4045:
    v1 := D.Pool()+387;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4056;
    D.Invoke(D.Target(11),5);
    Exit;
  B4056:
    D.ResultWord(132);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4061:
    PC := 4062;
    D.Enter(11,D.Frame^);
    Exit;
  B4062:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 4064;
    D.Enter(5,D.Frame^);
    Exit;
  B4064:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4072); goto B4072 end else begin D.Step(4069); goto B4069 end;
  B4069:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    begin D.Step(4072); goto B4072 end;
  B4072:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4080); goto B4080 end else begin D.Step(4077); goto B4077 end;
  B4077:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(4080); goto B4080 end;
  B4080:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4088); goto B4088 end else begin D.Step(4085); goto B4085 end;
  B4085:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    begin D.Step(4088); goto B4088 end;
  B4088:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4101); goto B4101 end else begin D.Step(4093); goto B4093 end;
  B4093:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(Int64(v1)+10)] := v5;
    begin D.Step(4101); goto B4101 end;
  B4101:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4109); goto B4109 end else begin D.Step(4106); goto B4106 end;
  B4106:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    begin D.Step(4109); goto B4109 end;
  B4109:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4117); goto B4117 end else begin D.Step(4114); goto B4114 end;
  B4114:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(4117); goto B4117 end;
  B4117:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4125); goto B4125 end else begin D.Step(4122); goto B4122 end;
  B4122:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    begin D.Step(4125); goto B4125 end;
  B4125:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4133); goto B4133 end else begin D.Step(4130); goto B4130 end;
  B4130:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(4133); goto B4133 end;
  B4133:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4141); goto B4141 end else begin D.Step(4138); goto B4138 end;
  B4138:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+13)] := v2;
    begin D.Step(4141); goto B4141 end;
  B4141:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4149); goto B4149 end else begin D.Step(4146); goto B4146 end;
  B4146:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+12)] := v2;
    begin D.Step(4149); goto B4149 end;
  B4149:
    PC := 4150;
    D.Enter(13,D.Frame^);
    Exit;
  B4150:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 4152;
    D.Enter(5,D.Frame^);
    Exit;
  B4152:
    D.Finished^ := True;
    Exit;
  B4155:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B4156, B4167, B4178, B4189, B4200, B4211, B4222;
  var v1, v2: LongInt;
  begin
    case PC of
      4156: goto B4156;
      4167: goto B4167;
      4178: goto B4178;
      4189: goto B4189;
      4200: goto B4200;
      4211: goto B4211;
      4222: goto B4222;
    else D.Trap('invalid continuation') end;
  B4156:
    v1 := D.Pool()+395;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(172);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4167;
    D.Invoke(D.Target(7),12);
    Exit;
  B4167:
    v1 := D.Pool()+439;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(70);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4178;
    D.Invoke(D.Target(7),12);
    Exit;
  B4178:
    v1 := D.Pool()+457;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(233);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4189;
    D.Invoke(D.Target(7),12);
    Exit;
  B4189:
    v1 := D.Pool()+516;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(229);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4200;
    D.Invoke(D.Target(7),12);
    Exit;
  B4200:
    v1 := D.Pool()+574;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(175);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4211;
    D.Invoke(D.Target(7),12);
    Exit;
  B4211:
    v1 := D.Pool()+618;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(55);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4222;
    D.Invoke(D.Target(7),12);
    Exit;
  B4222:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4223, B4245, B4252, B4254, B4256, B4259, B4280, B4286, B4297, B4303, B4310, B4312, B4313, B4316, B4323, B4325, B4326, B4329, B4336, B4338, B4340, B4343, B4350, B4352, B4355, B4371, B4378, B4380, B4382, B4385, B4392, B4394, B4396, B4399, B4406, B4408, B4410, B4413, B4420, B4422, B4424, B4427, B4434, B4436, B4438, B4441, B4445, B4449, B4451, B4453;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4223: goto B4223;
      4245: goto B4245;
      4252: goto B4252;
      4254: goto B4254;
      4256: goto B4256;
      4259: goto B4259;
      4280: goto B4280;
      4286: goto B4286;
      4297: goto B4297;
      4303: goto B4303;
      4310: goto B4310;
      4312: goto B4312;
      4313: goto B4313;
      4316: goto B4316;
      4323: goto B4323;
      4325: goto B4325;
      4326: goto B4326;
      4329: goto B4329;
      4336: goto B4336;
      4338: goto B4338;
      4340: goto B4340;
      4343: goto B4343;
      4350: goto B4350;
      4352: goto B4352;
      4355: goto B4355;
      4371: goto B4371;
      4378: goto B4378;
      4380: goto B4380;
      4382: goto B4382;
      4385: goto B4385;
      4392: goto B4392;
      4394: goto B4394;
      4396: goto B4396;
      4399: goto B4399;
      4406: goto B4406;
      4408: goto B4408;
      4410: goto B4410;
      4413: goto B4413;
      4420: goto B4420;
      4422: goto B4422;
      4424: goto B4424;
      4427: goto B4427;
      4434: goto B4434;
      4436: goto B4436;
      4438: goto B4438;
      4441: goto B4441;
      4445: goto B4445;
      4449: goto B4449;
      4451: goto B4451;
      4453: goto B4453;
    else D.Trap('invalid continuation') end;
  B4223:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(13)] := v1;
    v2 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Global(2)] := v2;
    v3 := -(1);
    D.Words[D.Global(10)] := v3;
    v4 := D.Token(0,15);
    D.ResultWord(v4);
    PC := 4245;
    D.Invoke(D.Target(8),6);
    Exit;
  B4245:
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 4252;
    D.Invoke(D.Target(9),3);
    Exit;
  B4252:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4259); goto B4259 end else begin D.Step(4254); goto B4254 end;
  B4254:
    PC := 4256;
    D.Enter(32,D.Frame^);
    Exit;
  B4256:
    D.Finished^ := True;
    Exit;
  B4259:
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(9)] := 0;
    v1 := D.Global(4);
    v2 := D.Pool()+632;
    v3 := D.Pool()+634;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 4280;
    D.Invoke(D.Target(5),1);
    Exit;
  B4280:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4303); goto B4303 end else begin D.Step(4286); goto B4286 end;
  B4286:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+635;
    D.ForwardWords(v1,v2,2);
    v3 := D.Pool()+637;
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 4297;
    D.Enter(2,D.Frame^);
    Exit;
  B4297:
    v1 := D.ExternalWord(D.Target(5),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4303:
    D.ResultWord(45);
    D.ResultWord(116);
    PC := 4310;
    D.Invoke(D.Target(9),3);
    Exit;
  B4310:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4316); goto B4316 end else begin D.Step(4312); goto B4312 end;
  B4312:
    PC := 4313;
    D.Enter(1,D.Frame^);
    Exit;
  B4313:
    D.Finished^ := True;
    Exit;
  B4316:
    D.ResultWord(45);
    D.ResultWord(108);
    PC := 4323;
    D.Invoke(D.Target(9),3);
    Exit;
  B4323:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4329); goto B4329 end else begin D.Step(4325); goto B4325 end;
  B4325:
    PC := 4326;
    D.Enter(6,D.Frame^);
    Exit;
  B4326:
    D.Finished^ := True;
    Exit;
  B4329:
    D.ResultWord(45);
    D.ResultWord(112);
    PC := 4336;
    D.Invoke(D.Target(9),3);
    Exit;
  B4336:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4343); goto B4343 end else begin D.Step(4338); goto B4338 end;
  B4338:
    PC := 4340;
    D.Enter(26,D.Frame^);
    Exit;
  B4340:
    D.Finished^ := True;
    Exit;
  B4343:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4355); goto B4355 end else begin D.Step(4350); goto B4350 end;
  B4350:
    PC := 4352;
    D.Enter(32,D.Frame^);
    Exit;
  B4352:
    D.Finished^ := True;
    Exit;
  B4355:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4371;
    D.Enter(9,D.Frame^);
    Exit;
  B4371:
    D.ResultWord(45);
    D.ResultWord(99);
    PC := 4378;
    D.Invoke(D.Target(9),3);
    Exit;
  B4378:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4385); goto B4385 end else begin D.Step(4380); goto B4380 end;
  B4380:
    PC := 4382;
    D.Enter(25,D.Frame^);
    Exit;
  B4382:
    D.Finished^ := True;
    Exit;
  B4385:
    D.ResultWord(45);
    D.ResultWord(102);
    PC := 4392;
    D.Invoke(D.Target(9),3);
    Exit;
  B4392:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4399); goto B4399 end else begin D.Step(4394); goto B4394 end;
  B4394:
    PC := 4396;
    D.Enter(19,D.Frame^);
    Exit;
  B4396:
    D.Finished^ := True;
    Exit;
  B4399:
    D.ResultWord(45);
    D.ResultWord(70);
    PC := 4406;
    D.Invoke(D.Target(9),3);
    Exit;
  B4406:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4413); goto B4413 end else begin D.Step(4408); goto B4408 end;
  B4408:
    PC := 4410;
    D.Enter(19,D.Frame^);
    Exit;
  B4410:
    D.Finished^ := True;
    Exit;
  B4413:
    D.ResultWord(45);
    D.ResultWord(109);
    PC := 4420;
    D.Invoke(D.Target(9),3);
    Exit;
  B4420:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4427); goto B4427 end else begin D.Step(4422); goto B4422 end;
  B4422:
    PC := 4424;
    D.Enter(16,D.Frame^);
    Exit;
  B4424:
    D.Finished^ := True;
    Exit;
  B4427:
    D.ResultWord(45);
    D.ResultWord(118);
    PC := 4434;
    D.Invoke(D.Target(9),3);
    Exit;
  B4434:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4441); goto B4441 end else begin D.Step(4436); goto B4436 end;
  B4436:
    PC := 4438;
    D.Enter(17,D.Frame^);
    Exit;
  B4438:
    D.Finished^ := True;
    Exit;
  B4441:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 4445;
    D.Invoke(D.Target(5),22);
    Exit;
  B4445:
    v1 := D.Argument();
    v2 := v1 and (4);
    if v2=0 then begin D.Step(4451); goto B4451 end else begin D.Step(4449); goto B4449 end;
  B4449:
    PC := 4451;
    D.Enter(30,D.Frame^);
    Exit;
  B4451:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 4453;
    D.Enter(5,D.Frame^);
    Exit;
  B4453:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    132..263: Routine1;
    264..294: Routine2;
    297..326: Routine4;
    327..381: Routine3;
    382..878: Routine5;
    879..958: Routine7;
    959..994: Routine8;
    995..1069: Routine6;
    1070..1177: Routine9;
    1180..1206: Routine10;
    1207..1279: Routine11;
    1288..1307: Routine12;
    1309..1343: Routine13;
    1344..1410: Routine14;
    1418..1472: Routine15;
    1473..1692: Routine16;
    1693..1794: Routine18;
    1797..2210: Routine17;
    2211..2357: Routine20;
    2358..2499: Routine21;
    2500..2583: Routine22;
    2584..2757: Routine23;
    2758..2914: Routine24;
    2915..3437: Routine19;
    3438..3580: Routine25;
    3581..3631: Routine27;
    3632..3741: Routine28;
    3742..3793: Routine29;
    3794..3904: Routine26;
    3905..3922: Routine31;
    3927..4155: Routine30;
    4156..4222: Routine32;
    4223..4453: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

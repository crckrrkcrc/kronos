unit ExAot281_remind;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from util/remind.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init281(var Image: TCodeModule);
procedure Run281(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init281(var Image: TCodeModule);
  const DataBytes: array[0..2647] of Byte = (
    114,101,109,105,110,100,0,0,82,69,77,73,78,68,46,68,65,84,0,0,32,37,51,46,51,115,32,32,37,51,46,51,
    115,32,37,48,50,100,32,32,37,48,50,100,58,37,48,50,100,46,37,48,50,100,32,32,37,48,52,100,46,32,0,0,
    26,0,0,0,30,0,0,0,34,0,0,0,37,0,0,0,40,0,0,0,44,0,0,0,32,37,51,46,51,115,32,32,
    37,51,46,51,115,32,37,48,50,100,32,32,37,48,50,100,58,37,48,50,100,46,37,48,50,100,32,32,37,48,52,100,
    46,32,0,0,48,49,50,51,52,53,54,55,56,57,0,0,181,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,
    58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,
    58,2,0,0,58,2,0,0,181,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,
    58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,
    58,2,0,0,58,2,0,0,104,2,0,0,58,2,0,0,141,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,
    58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,
    58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,
    58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,
    58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,
    58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,
    58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,
    58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,
    58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,
    58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,
    58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,58,2,0,0,104,2,0,0,
    141,2,0,0,77,2,0,0,91,2,0,0,78,3,0,0,85,3,0,0,96,3,0,0,104,3,0,0,112,3,0,0,
    120,3,0,0,74,97,110,117,97,114,121,0,70,101,98,114,117,97,114,121,0,0,0,0,77,97,114,99,104,0,0,0,
    65,112,114,105,108,0,0,0,77,97,121,0,74,117,110,101,0,0,0,0,74,117,108,121,0,0,0,0,65,117,103,117,
    115,116,0,0,83,101,112,116,101,109,98,101,114,0,0,0,79,99,116,111,98,101,114,0,78,111,118,101,109,98,101,114,
    0,0,0,0,68,101,99,101,109,98,101,114,0,0,0,0,77,111,110,100,97,121,0,0,84,117,101,115,100,97,121,0,
    87,101,100,110,101,115,100,97,121,0,0,0,84,104,117,114,115,100,97,121,0,0,0,0,70,114,105,100,97,121,0,0,
    83,97,116,117,114,100,97,121,0,0,0,0,83,117,110,100,97,121,0,0,37,115,40,34,37,115,34,41,58,32,37,37,
    115,92,110,0,111,112,101,110,95,112,97,116,104,0,0,0,114,0,0,0,111,112,101,110,0,0,0,0,114,101,97,100,
    0,0,0,0,32,239,214,201,196,193,204,211,209,32,211,201,205,215,207,204,32,34,37,115,34,46,0,0,32,206,197,212,
    32,208,193,205,209,212,201,32,33,0,0,0,238,197,207,214,201,196,193,206,206,217,202,32,203,207,206,197,195,32,212,197,
    203,211,212,193,33,0,0,0,32,240,207,215,212,207,210,206,207,32,201,211,208,207,204,216,218,207,215,193,206,32,211,201,
    205,215,207,204,32,34,37,115,34,46,0,0,208,197,210,197,208,207,204,206,197,206,201,197,32,195,197,204,207,199,207,46,
    0,0,0,0,206,197,218,193,203,210,217,212,193,209,32,211,212,210,207,203,193,59,0,0,196,207,204,214,206,193,32,194,
    217,212,216,32,243,233,237,247,239,236,248,238,225,241,32,203,207,206,211,212,193,206,212,193,33,0,0,0,42,42,42,32,
    103,101,116,95,108,101,120,58,32,115,121,58,37,100,32,108,101,120,58,34,37,115,34,92,110,0,0,0,215,7,0,0,
    99,8,0,0,99,8,0,0,99,8,0,0,99,8,0,0,99,8,0,0,204,7,0,0,99,8,0,0,99,8,0,0,
    223,7,0,0,99,8,0,0,204,7,0,0,38,8,0,0,53,8,0,0,99,8,0,0,99,8,0,0,234,7,0,0,
    68,8,0,0,23,8,0,0,99,8,0,0,99,8,0,0,99,8,0,0,99,8,0,0,99,8,0,0,99,8,0,0,
    99,8,0,0,99,8,0,0,99,8,0,0,99,8,0,0,99,8,0,0,249,7,0,0,8,8,0,0,99,8,0,0,
    83,8,0,0,32,239,219,201,194,203,193,32,215,32,211,212,210,207,203,197,32,37,100,44,32,208,207,218,201,195,201,209,
    32,37,100,46,92,110,0,0,92,110,37,42,115,92,110,0,32,94,32,0,74,97,110,117,97,114,121,32,32,70,101,98,
    114,117,97,114,121,32,77,97,114,99,104,32,32,32,32,65,112,114,105,108,32,32,32,32,77,97,121,32,32,32,32,32,
    32,74,117,110,101,32,32,32,32,32,74,117,108,121,32,32,32,32,32,65,117,103,117,115,116,32,32,32,83,101,112,116,
    101,109,98,101,114,79,99,116,111,98,101,114,32,32,78,111,118,101,109,98,101,114,32,68,101,99,101,109,98,101,114,32,
    32,32,0,0,241,206,215,193,210,216,32,32,32,230,197,215,210,193,204,216,32,32,237,193,210,212,32,32,32,32,32,225,
    208,210,197,204,216,32,32,32,237,193,202,32,32,32,32,32,32,233,192,206,216,32,32,32,32,32,233,192,204,216,32,32,
    32,32,32,225,215,199,213,211,212,32,32,32,243,197,206,212,209,194,210,216,32,239,203,212,209,194,210,216,32,32,238,207,
    209,194,210,216,32,32,32,228,197,203,193,194,210,216,32,32,32,32,0,0,32,239,214,201,196,193,204,207,211,216,32,196,
    197,211,209,212,201,222,206,207,197,32,222,201,211,204,207,32,0,0,0,0,32,45,32,0,32,238,197,208,210,193,215,201,
    204,216,206,207,197,32,206,193,218,215,193,206,201,197,32,205,197,211,209,195,193,46,0,0,32,239,214,201,196,193,204,211,
    209,32,201,196,197,206,212,201,198,201,203,193,212,207,210,46,0,0,0,0,32,45,32,0,32,239,214,201,196,193,204,207,
    211,216,32,196,197,211,209,212,201,222,206,207,197,32,222,201,211,204,207,32,0,0,0,0,32,206,197,215,201,196,201,205,
    217,202,32,207,194,223,197,203,212,32,37,115,0,0,0,0,32,206,197,32,205,207,199,213,32,207,194,223,209,211,206,201,
    212,216,44,32,206,207,32,207,219,201,194,203,193,0,0,0,32,239,214,201,196,193,204,193,211,216,32,211,212,210,207,222,
    206,193,209,32,203,207,206,211,212,193,206,212,193,0,0,0,32,41,32,0,32,239,214,201,196,193,204,211,209,32,201,196,
    197,206,212,201,198,201,203,193,212,207,210,0,32,59,32,0,32,59,32,0,32,238,197,212,32,208,193,205,209,212,201,0,
    32,238,197,208,210,193,215,201,204,216,206,207,197,32,222,201,211,204,207,32,208,193,210,193,205,197,212,210,207,215,0,0,
    32,239,214,201,196,193,204,211,209,32,201,196,197,206,212,201,198,201,203,193,212,207,210,0,32,238,213,44,32,209,32,208,
    210,207,211,212,207,32,206,197,32,218,206,193,192,44,32,203,193,203,32,220,212,207,32,206,193,218,217,215,193,197,212,211,
    209,32,33,33,0,0,0,0,32,59,32,0,37,46,42,99,37,115,37,46,42,99,0,0,109,101,110,116,105,111,110,32,
    102,111,114,32,37,115,44,32,37,115,32,37,100,44,32,37,100,0,0,0,32,239,214,201,196,193,204,211,209,32,201,196,
    197,206,212,201,198,201,203,193,212,207,210,0,32,61,32,0,32,239,214,201,196,193,204,193,211,216,32,211,212,210,207,222,
    206,193,209,32,203,207,206,211,212,193,206,212,193,0,0,0,32,59,32,0,32,239,214,201,196,193,204,211,209,32,201,196,
    197,206,212,201,198,201,203,193,212,207,210,46,0,0,0,0,32,59,32,0,84,69,88,84,32,79,82,32,67,79,78,83,
    84,32,79,82,32,67,72,79,79,83,69,0,37,115,40,0,34,37,115,34,0,0,0,0,44,0,0,0,41,92,110,0,
    32,239,244,243,245,244,243,244,247,245,224,244,32,239,240,233,243,225,238,233,241,32,244,229,235,243,244,239,247,58,92,110,
    0,0,0,0,69,78,68,0,84,69,88,84,0,0,0,0,67,72,79,79,83,69,0,0,67,79,78,83,84,0,0,0,
    88,88,0,0,111,112,101,110,40,34,37,115,34,41,58,32,110,111,32,115,117,99,104,32,101,110,116,114,121,92,110,0,
    32,68,79,78,39,84,32,70,79,82,71,69,84,33,32,0,92,110,0,0,32,32,34,114,101,109,105,110,100,34,32,111,
    102,32,101,118,101,110,116,115,32,111,102,32,100,97,116,101,32,117,116,105,108,105,116,121,32,40,99,41,49,57,57,49,
    32,75,82,79,78,79,83,92,110,117,115,97,103,101,58,92,110,32,32,32,114,101,109,105,110,100,32,91,45,100,104,93,
    32,123,32,102,105,108,101,95,110,97,109,101,32,125,92,110,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,72,97,100,114,105,97,110,44,32,74,97,110,32,50,57,44,32,57,49,92,110,
    0,0,0,0,92,114,0,0,92,114,0,0,86,17,0,0,12,1,0,0,105,1,0,0,138,1,0,0,54,3,0,0,
    144,1,0,0,208,1,0,0,241,1,0,0,21,2,0,0,254,1,0,0,195,2,0,0,185,3,0,0,197,3,0,0,
    248,3,0,0,103,4,0,0,130,4,0,0,114,8,0,0,174,4,0,0,193,4,0,0,31,5,0,0,60,5,0,0,
    69,5,0,0,81,5,0,0,93,5,0,0,95,5,0,0,98,5,0,0,110,5,0,0,135,5,0,0,172,5,0,0,
    182,5,0,0,11,6,0,0,69,6,0,0,91,6,0,0,113,6,0,0,120,6,0,0,123,6,0,0,135,6,0,0,
    160,6,0,0,189,6,0,0,251,6,0,0,155,7,0,0,178,8,0,0,231,8,0,0,29,9,0,0,126,9,0,0,
    115,9,0,0,30,10,0,0,10,11,0,0,153,11,0,0,179,11,0,0,236,11,0,0,74,12,0,0,118,12,0,0,
    155,12,0,0,208,12,0,0,121,13,0,0,253,13,0,0,186,13,0,0,122,14,0,0,241,14,0,0,124,15,0,0,
    198,15,0,0,51,16,0,0,223,15,0,0,90,16,0,0,218,16,0,0,74,17,0,0,43,0,0,0,0,1,0,0,
    42,0,0,0,0,1,0,0,26,0,0,0,0,1,0,0,19,0,0,0,64,0,0,0,16,0,0,0,64,0,0,0,
    6,0,0,0,21,0,0,0,5,0,0,0,36,0,0,0,4,0,0,0,21,0,0,0);

  begin with Image do begin
    Name := 'remind'; Path := Name+'.pas';
    Pool := 579; Procs := 67; Code := Procs;
    Multi := 8; Extra := 974;
    Globals := 64; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 43;
    Imports[1].Target := 32;
    Imports[2].Target := 36;
    Imports[3].Target := 37;
    Imports[4].Target := 56;
    Imports[5].Target := 34;
    Imports[6].Target := 45;
    Imports[7].Target := 46;
    Imports[8].Target := 6;
    Imports[9].Target := 7;
  end end;

procedure Run281(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B268, B294, B320, B358;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      268: goto B268;
      294: goto B294;
      320: goto B320;
      358: goto B358;
    else D.Trap('invalid continuation') end;
  B268:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Global(8);
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Global(7);
    v8 := D.Global(12);
    v9 := D.Global(9);
    v10 := D.Global(10);
    v11 := D.Global(11);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 294;
    D.Invoke(D.Target(10),9);
    Exit;
  B294:
    D.Release(2);
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+22;
    D.ResultWord(v5);
    D.ResultWord(42);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Global(6)];
    D.ResultWord(v6);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    PC := 320;
    D.Invoke(D.Target(10),10);
    Exit;
  B320:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>6) then D.Trap('range');
    v4 := D.Argument();
    v5 := D.Check(Int64(v4)+Int64(v3)*3);
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+0)] := v5;
    v7 := D.Argument();
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Global(7)];
    v10 := LongInt(Int64(v9) - (1));
    if (v10<0) or (v10>11) then D.Trap('range');
    v11 := D.Check(Int64(v8)+Int64(v10)*3);
    D.Words[D.Check(Int64(v7)+1)] := v11;
    v12 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v7)+2)] := v12;
    v13 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v7)+3)] := v13;
    v14 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v7)+4)] := v14;
    v15 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v7)+5)] := v15;
    v16 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v7)+6)] := v16;
    D.RestoreValues(v7);
    D.ResultWord(6);
    PC := 358;
    D.Invoke(D.Target(5),4);
    Exit;
  B358:
    D.Release(9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B361, B369, B375, B379, B385, B389, B393;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      361: goto B361;
      369: goto B369;
      375: goto B375;
      379: goto B379;
      385: goto B385;
      389: goto B389;
      393: goto B393;
    else D.Trap('invalid continuation') end;
  B361:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    D.ResultWord(80);
    D.ResultWord(v3);
    PC := 369;
    D.Enter(1,D.Frame^);
    Exit;
  B369:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 375;
    D.Invoke(D.Target(1),8);
    Exit;
  B375:
    D.ResultWord(1);
    PC := 379;
    D.Invoke(D.Target(1),28);
    Exit;
  B379:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 385;
    D.Invoke(D.Target(1),2);
    Exit;
  B385:
    D.ResultWord(0);
    PC := 389;
    D.Invoke(D.Target(1),28);
    Exit;
  B389:
    D.ResultWord(0);
    PC := 393;
    D.Invoke(D.Target(1),13);
    Exit;
  B393:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B394, B399;
  var v1, v2: LongInt;
  begin
    case PC of
      394: goto B394;
      399: goto B399;
    else D.Trap('invalid continuation') end;
  B394:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v2;
    D.ResultWord(0);
    PC := 399;
    D.Enter(2,D.Frame^);
    Exit;
  B399:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B400, B412, B415, B420, B426, B432, B438, B440, B443, B448, B451, B458, B461;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      400: goto B400;
      412: goto B412;
      415: goto B415;
      420: goto B420;
      426: goto B426;
      432: goto B432;
      438: goto B438;
      440: goto B440;
      443: goto B443;
      448: goto B448;
      451: goto B451;
      458: goto B458;
      461: goto B461;
    else D.Trap('invalid continuation') end;
  B400:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(8190) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(415); goto B415 end else begin D.Step(412); goto B412 end;
  B412:
    D.Trap('TRAP 72');
    Exit;
  B415:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(443); goto B443 end else begin D.Step(420); goto B420 end;
  B420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (3);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(443); goto B443 end else begin D.Step(426); goto B426 end;
  B426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := KronosDivide(v1,100,kdMod);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(438); goto B438 end end else begin D.Step(432); goto B432 end;
  B432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := KronosDivide(v1,400,kdMod);
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(438); goto B438 end;
  B438:
    v1 := D.Argument();
    if v1=0 then begin D.Step(443); goto B443 end else begin D.Step(440); goto B440 end;
  B440:
    D.ResultWord(29);
    D.ReturnFrame();
    Exit;
  B443:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(451); goto B451 end else begin D.Step(448); goto B448 end;
  B448:
    D.ResultWord(28);
    D.ReturnFrame();
    Exit;
  B451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(5546) shr (v1 and 31)));
    if v2=0 then begin D.Step(461); goto B461 end else begin D.Step(458); goto B458 end;
  B458:
    D.ResultWord(31);
    D.ReturnFrame();
    Exit;
  B461:
    D.ResultWord(30);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B464, B471, B475, B480, B481, B491, B496;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      464: goto B464;
      471: goto B471;
      475: goto B475;
      480: goto B480;
      481: goto B481;
      491: goto B491;
      496: goto B496;
    else D.Trap('invalid continuation') end;
  B464:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 471;
    D.Enter(5,v4);
    Exit;
  B471:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 > v2);
    if v4=0 then begin D.Step(481); goto B481 end else begin D.Step(475); goto B475 end;
  B475:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 480;
    D.Enter(5,v3);
    Exit;
  B480:
    v1 := D.Argument();
    D.Words[D.Global(12)] := v1;
    begin D.Step(481); goto B481 end;
  B481:
    v1 := D.Words[D.Global(8)];
    D.Store(v1);
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Global(11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 491;
    D.Invoke(D.Target(10),8);
    Exit;
  B491:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    D.ResultWord(1);
    PC := 496;
    D.Enter(2,D.Frame^);
    Exit;
  B496:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B497, B509;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      497: goto B497;
      509: goto B509;
    else D.Trap('invalid continuation') end;
  B497:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+16;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if (v4<0) or (v4>5) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 509;
    D.Invoke(D.Target(1),8);
    Exit;
  B509:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B510, B528, B532;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      510: goto B510;
      528: goto B528;
      532: goto B532;
    else D.Trap('invalid continuation') end;
  B510:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) * (10));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v4) + (v7));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := Ord(v8 >= v10);
    if v11=0 then begin D.ResultWord(0); begin D.Step(532); goto B532 end end else begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 <= v3);
    D.ResultWord(v4);
    begin D.Step(532); goto B532 end;
  B532:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B533, B570, B576, B586, B589, B595, B599, B603, B608, B612, B616, B631, B633, B647, B651, B653, B668, B670, B684, B688, B690, B693, B697;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      533: goto B533;
      570: goto B570;
      576: goto B576;
      586: goto B586;
      589: goto B589;
      595: goto B595;
      599: goto B599;
      603: goto B603;
      608: goto B608;
      612: goto B612;
      616: goto B616;
      631: goto B631;
      633: goto B633;
      647: goto B647;
      651: goto B651;
      653: goto B653;
      668: goto B668;
      670: goto B670;
      684: goto B684;
      688: goto B688;
      690: goto B690;
      693: goto B693;
      697: goto B697;
    else D.Trap('invalid continuation') end;
  B533:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+36;
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := KronosDivide(v7,100,kdMod);
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := KronosDivide(v11,10,kdDiv);
    D.Words[D.Check(Int64(v9)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := KronosDivide(v15,10,kdMod);
    D.Words[D.Check(Int64(v13)+1)] := v16;
    D.ResultWord(1);
    PC := 570;
    D.Invoke(D.Target(1),28);
    Exit;
  B570:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 576;
    D.Invoke(D.Target(2),1);
    Exit;
  B576:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) - (13));
    v4 := Ord((v3>=0) and (v3<=118));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(690); goto B690 end else begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B589:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(693); goto B693 end else begin D.Step(595); goto B595 end;
  B595:
    D.ResultWord(1);
    PC := 599;
    D.Invoke(D.Target(1),22);
    Exit;
  B599:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(570); goto B570 end;
  B603:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(693); goto B693 end else begin D.Step(608); goto B608 end;
  B608:
    D.ResultWord(1);
    PC := 612;
    D.Invoke(D.Target(1),20);
    Exit;
  B612:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(570); goto B570 end;
  B616:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := LongInt(Int64(v5) + (1));
    v7 := KronosDivide(v6,10,kdMod);
    D.Words[D.Check(Int64(v1)+(v2))] := v7;
    PC := 631;
    D.Enter(9,D.Frame^);
    Exit;
  B631:
    v1 := D.Argument();
    if v1=0 then begin D.Step(616); goto B616 end else begin D.Step(633); goto B633 end;
  B633:
    v1 := D.Pool()+33;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    if (v4<0) or (v4>9) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v4)];
    D.ResultWord(v5);
    PC := 647;
    D.Invoke(D.Target(1),1);
    Exit;
  B647:
    D.ResultWord(1);
    PC := 651;
    D.Invoke(D.Target(1),20);
    Exit;
  B651:
    begin D.Step(570); goto B570 end;
  B653:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := LongInt(Int64(v5) + (9));
    v7 := KronosDivide(v6,10,kdMod);
    D.Words[D.Check(Int64(v1)+(v2))] := v7;
    PC := 668;
    D.Enter(9,D.Frame^);
    Exit;
  B668:
    v1 := D.Argument();
    if v1=0 then begin D.Step(653); goto B653 end else begin D.Step(670); goto B670 end;
  B670:
    v1 := D.Pool()+33;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    if (v4<0) or (v4>9) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v4)];
    D.ResultWord(v5);
    PC := 684;
    D.Invoke(D.Target(1),1);
    Exit;
  B684:
    D.ResultWord(1);
    PC := 688;
    D.Invoke(D.Target(1),20);
    Exit;
  B688:
    begin D.Step(570); goto B570 end;
  B690:
    v1 := D.Argument();
    begin D.Step(570); goto B570 end;
  B693:
    D.ResultWord(0);
    PC := 697;
    D.Invoke(D.Target(1),28);
    Exit;
  B697:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) * (10));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B707, B716, B722, B729, B734, B736, B753, B756, B758, B765, B770, B772, B789, B792, B794, B801, B807, B814, B819, B821;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      707: goto B707;
      716: goto B716;
      722: goto B722;
      729: goto B729;
      734: goto B734;
      736: goto B736;
      753: goto B753;
      756: goto B756;
      758: goto B758;
      765: goto B765;
      770: goto B770;
      772: goto B772;
      789: goto B789;
      792: goto B792;
      794: goto B794;
      801: goto B801;
      807: goto B807;
      814: goto B814;
      819: goto B819;
      821: goto B821;
    else D.Trap('invalid continuation') end;
  B707:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 722;
    D.Invoke(D.Target(2),1);
    Exit;
  B722:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 43);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(734); goto B734 end end else begin D.Step(729); goto B729 end;
  B729:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 128);
    D.ResultWord(v3);
    begin D.Step(734); goto B734 end;
  B734:
    v1 := D.Argument();
    if v1=0 then begin D.Step(758); goto B758 end else begin D.Step(736); goto B736 end;
  B736:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) + (1));
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v7,v9,kdMod);
    v11 := LongInt(Int64(v2) + (v10));
    D.Words[D.Check(Int64(v1)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^)];
    PC := 753;
    D.Enter(6,v12);
    Exit;
  B753:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 756;
    D.Enter(7,v1);
    Exit;
  B756:
    begin D.Step(716); goto B716 end;
  B758:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 45);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(770); goto B770 end end else begin D.Step(765); goto B765 end;
  B765:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 129);
    D.ResultWord(v3);
    begin D.Step(770); goto B770 end;
  B770:
    v1 := D.Argument();
    if v1=0 then begin D.Step(794); goto B794 end else begin D.Step(772); goto B772 end;
  B772:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) + (1));
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v8,v10,kdMod);
    v12 := LongInt(Int64(v2) + (v11));
    D.Words[D.Check(Int64(v1)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    PC := 789;
    D.Enter(6,v13);
    Exit;
  B789:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 792;
    D.Enter(7,v1);
    Exit;
  B792:
    begin D.Step(716); goto B716 end;
  B794:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 27);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(819); goto B819 end end else begin D.Step(801); goto B801 end;
  B801:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 13);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(819); goto B819 end end else begin D.Step(807); goto B807 end;
  B807:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 131);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(819); goto B819 end end else begin D.Step(814); goto B814 end;
  B814:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 130);
    D.ResultWord(v3);
    begin D.Step(819); goto B819 end;
  B819:
    v1 := D.Argument();
    if v1=0 then begin D.Step(716); goto B716 end else begin D.Step(821); goto B821 end;
  B821:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B822, B834, B837, B843, B846, B851, B853, B860, B862, B864, B870, B872, B878, B880, B886, B888, B897, B899, B903, B909, B916, B918, B924, B931, B933, B938, B942, B944, B945;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      822: goto B822;
      834: goto B834;
      837: goto B837;
      843: goto B843;
      846: goto B846;
      851: goto B851;
      853: goto B853;
      860: goto B860;
      862: goto B862;
      864: goto B864;
      870: goto B870;
      872: goto B872;
      878: goto B878;
      880: goto B880;
      886: goto B886;
      888: goto B888;
      897: goto B897;
      899: goto B899;
      903: goto B903;
      909: goto B909;
      916: goto B916;
      918: goto B918;
      924: goto B924;
      931: goto B931;
      933: goto B933;
      938: goto B938;
      942: goto B942;
      944: goto B944;
      945: goto B945;
    else D.Trap('invalid continuation') end;
  B822:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+155;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Global(3)] := v4;
    D.ResultWord(1);
    PC := 834;
    D.Enter(2,D.Frame^);
    Exit;
  B834:
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 837;
    D.Enter(7,D.Frame^);
    Exit;
  B837:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=5));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(899); goto B899 end else begin D.Step(843); goto B843 end;
  B843:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B846:
    v1 := D.Global(7);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(12);
    PC := 851;
    D.Enter(10,D.Frame^);
    Exit;
  B851:
    begin D.Step(903); goto B903 end;
  B853:
    v1 := D.Global(12);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.SaveValues();
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 860;
    D.Enter(5,D.Frame^);
    Exit;
  B860:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 862;
    D.Enter(10,D.Frame^);
    Exit;
  B862:
    begin D.Step(903); goto B903 end;
  B864:
    v1 := D.Global(9);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(23);
    PC := 870;
    D.Enter(8,D.Frame^);
    Exit;
  B870:
    begin D.Step(903); goto B903 end;
  B872:
    v1 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(59);
    PC := 878;
    D.Enter(8,D.Frame^);
    Exit;
  B878:
    begin D.Step(903); goto B903 end;
  B880:
    v1 := D.Global(11);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(59);
    PC := 886;
    D.Enter(8,D.Frame^);
    Exit;
  B886:
    begin D.Step(903); goto B903 end;
  B888:
    v1 := D.Global(8);
    D.ResultWord(v1);
    D.ResultWord(1986);
    D.ResultWord(2017);
    PC := 897;
    D.Enter(10,D.Frame^);
    Exit;
  B897:
    begin D.Step(903); goto B903 end;
  B899:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B903:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 131);
    if v2=0 then begin D.Step(918); goto B918 end else begin D.Step(909); goto B909 end;
  B909:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := KronosDivide(v2,6,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v3;
    PC := 916;
    D.Enter(7,D.Frame^);
    Exit;
  B916:
    begin D.Step(837); goto B837 end;
  B918:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 130);
    if v2=0 then begin D.Step(933); goto B933 end else begin D.Step(924); goto B924 end;
  B924:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := KronosDivide(v2,6,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v3;
    PC := 931;
    D.Enter(7,D.Frame^);
    Exit;
  B931:
    begin D.Step(837); goto B837 end;
  B933:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 13);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(942); goto B942 end end else begin D.Step(938); goto B938 end;
  B938:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 27);
    D.ResultWord(v2);
    begin D.Step(942); goto B942 end;
  B942:
    v1 := D.Argument();
    if v1=0 then begin D.Step(837); goto B837 end else begin D.Step(944); goto B944 end;
  B944:
    PC := 945;
    D.Enter(6,D.Frame^);
    Exit;
  B945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3 <> 27);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B953, B959, B962;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      953: goto B953;
      959: goto B959;
      962: goto B962;
    else D.Trap('invalid continuation') end;
  B953:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(962); goto B962 end else begin D.Step(959); goto B959 end;
  B959:
    D.Trap('TRAP 72');
    Exit;
  B962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(15)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B965, B971, B973, B981, B1003, B1008, B1010, B1012, B1015;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      965: goto B965;
      971: goto B971;
      973: goto B973;
      981: goto B981;
      1003: goto B1003;
      1008: goto B1008;
      1010: goto B1010;
      1012: goto B1012;
      1015: goto B1015;
    else D.Trap('invalid continuation') end;
  B965:
    D.SaveValues();
    v1 := D.ExternalWord(D.Target(8),8);
    if v1=0 then begin D.Step(973); goto B973 end else begin D.Step(971); goto B971 end;
  B971:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B973:
    v1 := D.ExternalWord(D.Target(8),9);
    v2 := Ord(v1 <> 143);
    if v2=0 then begin D.Step(1010); goto B1010 end else begin D.Step(981); goto B981 end;
  B981:
    v1 := D.ExternalWord(D.Target(8),9);
    v2 := D.Pool()+205;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 1003;
    D.Invoke(D.Target(1),7);
    Exit;
  B1003:
    D.Release(2);
    D.Finished^ := True;
    Exit;
  B1008:
    begin D.Step(1012); goto B1012 end;
  B1010:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1012:
    D.Trap('TRAP 70');
    Exit;
  B1015:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1016, B1035, B1046, B1048, B1050, B1063, B1072, B1074, B1076, B1080, B1094, B1107, B1114, B1116, B1118, B1125;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1016: goto B1016;
      1035: goto B1035;
      1046: goto B1046;
      1048: goto B1048;
      1050: goto B1050;
      1063: goto B1063;
      1072: goto B1072;
      1074: goto B1074;
      1076: goto B1076;
      1080: goto B1080;
      1094: goto B1094;
      1107: goto B1107;
      1114: goto B1114;
      1116: goto B1116;
      1118: goto B1118;
      1125: goto B1125;
    else D.Trap('invalid continuation') end;
  B1016:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Check(D.Frame^+8);
    v4 := D.ExternalWord(D.Target(3),1);
    v5 := LongInt(Int64(v4) + (9));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 1035;
    D.Invoke(D.Target(8),62);
    Exit;
  B1035:
    v1 := D.Pool()+209;
    v2 := D.ExternalWord(D.Target(3),1);
    v3 := LongInt(Int64(v2) + (9));
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 1046;
    D.Enter(12,D.Frame^);
    Exit;
  B1046:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1050); goto B1050 end else begin D.Step(1048); goto B1048 end;
  B1048:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1050:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Pool()+212;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 1063;
    D.Invoke(D.Target(8),63);
    Exit;
  B1063:
    D.Release(1);
    v1 := D.Pool()+213;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1072;
    D.Enter(12,D.Frame^);
    Exit;
  B1072:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1076); goto B1076 end else begin D.Step(1074); goto B1074 end;
  B1074:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1076:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1080;
    D.Invoke(D.Target(8),18);
    Exit;
  B1080:
    v1 := D.Argument();
    D.Words[D.Global(15)] := v1;
    v2 := D.Global(13);
    v3 := D.Global(14);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 1094;
    D.Invoke(D.Target(7),3);
    Exit;
  B1094:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(14)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1107;
    D.Invoke(D.Target(8),34);
    Exit;
  B1107:
    v1 := D.Pool()+215;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1114;
    D.Enter(12,D.Frame^);
    Exit;
  B1114:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1118); goto B1118 end else begin D.Step(1116); goto B1116 end;
  B1116:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1118:
    D.Words[D.Global(15)] := 0;
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1125;
    D.Invoke(D.Target(8),4);
    Exit;
  B1125:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1127, B1149, B1153;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1127: goto B1127;
      1149: goto B1149;
      1153: goto B1153;
    else D.Trap('invalid continuation') end;
  B1127:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(17)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    v5 := D.Words[D.Global(17)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Global(17)] := v6;
    v7 := Ord(v6 >= 255);
    if v7=0 then begin D.Step(1153); goto B1153 end else begin D.Step(1149); goto B1149 end;
  B1149:
    D.Words[D.Global(17)] := 255;
    begin D.Step(1153); goto B1153 end;
  B1153:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1154, B1161, B1166, B1178, B1184, B1186, B1194, B1196;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1154: goto B1154;
      1161: goto B1161;
      1166: goto B1166;
      1178: goto B1178;
      1184: goto B1184;
      1186: goto B1186;
      1194: goto B1194;
      1196: goto B1196;
    else D.Trap('invalid continuation') end;
  B1154:
    D.Reserve(1);
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1166); goto B1166 end else begin D.Step(1161); goto B1161 end;
  B1161:
    D.Words[D.Check(D.Frame^+4)] := 28;
    begin D.Step(1178); goto B1178 end;
  B1166:
    v1 := D.Words[D.Global(15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(15)] := v2;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Global(15)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Global(14)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Words[D.Check(D.Frame^+4)] := v7;
    begin D.Step(1178); goto B1178 end;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(1194); goto B1194 end else begin D.Step(1184); goto B1184 end;
  B1184:
    D.ResultWord(0);
    PC := 1186;
    D.Enter(14,D.Frame^);
    Exit;
  B1186:
    D.Words[D.Global(17)] := 0;
    v1 := D.Global(18);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1196); goto B1196 end;
  B1194:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1196;
    D.Enter(14,D.Frame^);
    Exit;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1198, B1214;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1198: goto B1198;
      1214: goto B1214;
    else D.Trap('invalid continuation') end;
  B1198:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+217;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(22);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 1214;
    D.Enter(16,D.Frame^);
    Exit;
  B1214:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1217, B1229, B1234, B1243, B1247, B1249, B1254, B1261, B1266, B1281, B1291, B1309;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1217: goto B1217;
      1229: goto B1229;
      1234: goto B1234;
      1243: goto B1243;
      1247: goto B1247;
      1249: goto B1249;
      1254: goto B1254;
      1261: goto B1261;
      1266: goto B1266;
      1281: goto B1281;
      1291: goto B1291;
      1309: goto B1309;
    else D.Trap('invalid continuation') end;
  B1217:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 1229;
    D.Invoke(D.Target(7),1);
    Exit;
  B1229:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1247); goto B1247 end else begin D.Step(1234); goto B1234 end;
  B1234:
    v1 := D.Pool()+223;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1243;
    D.Enter(16,D.Frame^);
    Exit;
  B1243:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1247:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1249); goto B1249 end;
  B1249:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1266); goto B1266 end else begin D.Step(1254); goto B1254 end;
  B1254:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1266); goto B1266 end else begin D.Step(1261); goto B1261 end;
  B1261:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1249); goto B1249 end;
  B1266:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 1281;
    D.Invoke(D.Target(7),3);
    Exit;
  B1281:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1309); goto B1309 end else begin D.Step(1291); goto B1291 end;
  B1291:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v4,v2)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(1291); goto B1291 end else begin D.Step(1309); goto B1309 end;
  B1309:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1311, B1318, B1321, B1331, B1336;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1311: goto B1311;
      1318: goto B1318;
      1321: goto B1321;
      1331: goto B1331;
      1336: goto B1336;
    else D.Trap('invalid continuation') end;
  B1311:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1321); goto B1321 end else begin D.Step(1318); goto B1318 end;
  B1318:
    D.Trap('TRAP 72');
    Exit;
  B1321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1331;
    D.Invoke(D.Target(7),3);
    Exit;
  B1331:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1336;
    D.Invoke(D.Target(7),2);
    Exit;
  B1336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1340, B1345;
  var v1, v2: LongInt;
  begin
    case PC of
      1340: goto B1340;
      1345: goto B1345;
    else D.Trap('invalid continuation') end;
  B1340:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1345;
    D.Invoke(D.Target(9),1);
    Exit;
  B1345:
    v1 := D.Argument();
    v2 := v1 and (48);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1349, B1356, B1360;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1349: goto B1349;
      1356: goto B1356;
      1360: goto B1360;
    else D.Trap('invalid continuation') end;
  B1349:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 48);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1360); goto B1360 end end else begin D.Step(1356); goto B1356 end;
  B1356:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(1360); goto B1360 end;
  B1360:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1361, B1368, B1372;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1361: goto B1361;
      1368: goto B1368;
      1372: goto B1372;
    else D.Trap('invalid continuation') end;
  B1361:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 48);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1372); goto B1372 end end else begin D.Step(1368); goto B1368 end;
  B1368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 55);
    D.ResultWord(v2);
    begin D.Step(1372); goto B1372 end;
  B1372:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1373;
  var v1: LongInt;
  begin
    case PC of
      1373: goto B1373;
    else D.Trap('invalid continuation') end;
  B1373:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1375;
  begin
    case PC of
      1375: goto B1375;
    else D.Trap('invalid continuation') end;
  B1375:
    D.ResultWord(28);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1378, B1386, B1389;
  var v1: LongInt;
  begin
    case PC of
      1378: goto B1378;
      1386: goto B1386;
      1389: goto B1389;
    else D.Trap('invalid continuation') end;
  B1378:
    v1 := D.Pool()+227;
    D.ResultWord(v1);
    D.ResultWord(25);
    PC := 1386;
    D.Invoke(D.Target(1),4);
    Exit;
  B1386:
    D.Finished^ := True;
    Exit;
  B1389:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1390, B1397, B1414;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1390: goto B1390;
      1397: goto B1397;
      1414: goto B1414;
    else D.Trap('invalid continuation') end;
  B1390:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(1397); goto B1397 end;
  B1397:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1397); goto B1397 end else begin D.Step(1414); goto B1414 end;
  B1414:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1415, B1422, B1433, B1442, B1451;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1415: goto B1415;
      1422: goto B1422;
      1433: goto B1433;
      1442: goto B1442;
      1451: goto B1451;
    else D.Trap('invalid continuation') end;
  B1415:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(1422); goto B1422 end;
  B1422:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1442); goto B1442 end else begin D.Step(1433); goto B1433 end;
  B1433:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 1442;
    D.Enter(19,D.Frame^);
    Exit;
  B1442:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1422); goto B1422 end else begin D.Step(1451); goto B1451 end;
  B1451:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1452;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1452: goto B1452;
    else D.Trap('invalid continuation') end;
  B1452:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,0)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1462, B1470, B1473, B1484, B1495, B1499, B1513, B1527, B1531, B1538, B1543;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1462: goto B1462;
      1470: goto B1470;
      1473: goto B1473;
      1484: goto B1484;
      1495: goto B1495;
      1499: goto B1499;
      1513: goto B1513;
      1527: goto B1527;
      1531: goto B1531;
      1538: goto B1538;
      1543: goto B1543;
    else D.Trap('invalid continuation') end;
  B1462:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1470;
    D.Enter(28,D.Frame^);
    Exit;
  B1470:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1473); goto B1473 end;
  B1473:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1484); goto B1484 end;
  B1484:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1495;
    D.Enter(18,D.Frame^);
    Exit;
  B1495:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B1499:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v3)+0)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(1531); goto B1531 end else begin D.Step(1513); goto B1513 end;
  B1513:
    v1 := D.Pool()+234;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Global(23)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1527;
    D.IndirectCall();
    Exit;
  B1527:
    D.Release(1);
    begin D.Step(1538); goto B1538 end;
  B1531:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+17);
    v3 := v2 and (255);
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1538); goto B1538 end;
  B1538:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1473); goto B1473 end else begin D.Step(1543); goto B1543 end;
  B1543:
    D.ResultWord(256);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1547, B1555, B1558, B1569, B1573, B1587, B1589, B1601;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1547: goto B1547;
      1555: goto B1555;
      1558: goto B1558;
      1569: goto B1569;
      1573: goto B1573;
      1587: goto B1587;
      1589: goto B1589;
      1601: goto B1601;
    else D.Trap('invalid continuation') end;
  B1547:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1555;
    D.Enter(28,D.Frame^);
    Exit;
  B1555:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1558); goto B1558 end;
  B1558:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1573); goto B1573 end else begin D.Step(1569); goto B1569 end;
  B1569:
    D.ResultWord(256);
    D.ReturnFrame();
    Exit;
  B1573:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v3)+0)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(1589); goto B1589 end else begin D.Step(1587); goto B1587 end;
  B1587:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1589:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+17);
    v3 := v2 and (255);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1558); goto B1558 end else begin D.Step(1601); goto B1601 end;
  B1601:
    D.ResultWord(256);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1605, B1612, B1615, B1617, B1619;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1605: goto B1605;
      1612: goto B1612;
      1615: goto B1615;
      1617: goto B1617;
      1619: goto B1619;
    else D.Trap('invalid continuation') end;
  B1605:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 > 255);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1615); goto B1615 end end else begin D.Step(1612); goto B1612 end;
  B1612:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(1615); goto B1615 end;
  B1615:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1619); goto B1619 end else begin D.Step(1617); goto B1617 end;
  B1617:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B1619:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B1627, B1639, B1648;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1627: goto B1627;
      1639: goto B1639;
      1648: goto B1648;
    else D.Trap('invalid continuation') end;
  B1627:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(26)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(1648); goto B1648 end else begin D.Step(1639); goto B1639 end;
  B1639:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 1648;
    D.Enter(19,D.Frame^);
    Exit;
  B1648:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B1649, B1653;
  var v1: LongInt;
  begin
    case PC of
      1649: goto B1649;
      1653: goto B1653;
    else D.Trap('invalid continuation') end;
  B1649:
    v1 := D.Words[D.Global(22)];
    D.Store(v1);
    PC := 1653;
    D.IndirectCall();
    Exit;
  B1653:
    v1 := D.Argument();
    D.Words[D.Global(27)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B1656, B1658;
  begin
    case PC of
      1656: goto B1656;
      1658: goto B1658;
    else D.Trap('invalid continuation') end;
  B1656:
    PC := 1658;
    D.Enter(33,D.Frame^);
    Exit;
  B1658:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B1659, B1666, B1668, B1670;
  var v1, v2: LongInt;
  begin
    case PC of
      1659: goto B1659;
      1666: goto B1666;
      1668: goto B1668;
      1670: goto B1670;
    else D.Trap('invalid continuation') end;
  B1659:
    v1 := D.Words[D.Global(27)];
    v2 := Ord(v1 <> 30);
    if v2=0 then begin D.Step(1670); goto B1670 end else begin D.Step(1666); goto B1666 end;
  B1666:
    PC := 1668;
    D.Enter(33,D.Frame^);
    Exit;
  B1668:
    begin D.Step(1659); goto B1659 end;
  B1670:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B1671, B1679, B1683;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1671: goto B1671;
      1679: goto B1679;
      1683: goto B1683;
    else D.Trap('invalid continuation') end;
  B1671:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(28)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(1683); goto B1683 end else begin D.Step(1679); goto B1679 end;
  B1679:
    D.Words[D.Global(28)] := 255;
    begin D.Step(1683); goto B1683 end;
  B1683:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(28)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Global(28);
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B1696, B1700, B1702, B1706, B1708, B1712, B1714, B1716, B1719;
  var v1: LongInt;
  begin
    case PC of
      1696: goto B1696;
      1700: goto B1700;
      1702: goto B1702;
      1706: goto B1706;
      1708: goto B1708;
      1712: goto B1712;
      1714: goto B1714;
      1716: goto B1716;
      1719: goto B1719;
    else D.Trap('invalid continuation') end;
  B1696:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 1700;
    D.Enter(20,D.Frame^);
    Exit;
  B1700:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1706); goto B1706 end end else begin D.Step(1702); goto B1702 end;
  B1702:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 1706;
    D.Enter(21,D.Frame^);
    Exit;
  B1706:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1716); goto B1716 end else begin D.Step(1708); goto B1708 end;
  B1708:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 1712;
    D.Enter(36,D.Frame^);
    Exit;
  B1712:
    PC := 1714;
    D.Enter(33,D.Frame^);
    Exit;
  B1714:
    begin D.Step(1696); goto B1696 end;
  B1716:
    D.ResultWord(0);
    PC := 1719;
    D.Enter(36,D.Frame^);
    Exit;
  B1719:
    D.Words[D.Global(20)] := 257;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B1725, B1728, B1732, B1734, B1744, B1756, B1758, B1770, B1774, B1776, B1778, B1781;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1725: goto B1725;
      1728: goto B1728;
      1732: goto B1732;
      1734: goto B1734;
      1744: goto B1744;
      1756: goto B1756;
      1758: goto B1758;
      1770: goto B1770;
      1774: goto B1774;
      1776: goto B1776;
      1778: goto B1778;
      1781: goto B1781;
    else D.Trap('invalid continuation') end;
  B1725:
    D.Words[D.Global(21)] := 0;
    begin D.Step(1728); goto B1728 end;
  B1728:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 1732;
    D.Enter(21,D.Frame^);
    Exit;
  B1732:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1778); goto B1778 end else begin D.Step(1734); goto B1734 end;
  B1734:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(26843545 < v1);
    if v2=0 then begin D.Step(1758); goto B1758 end else begin D.Step(1744); goto B1744 end;
  B1744:
    v1 := D.Pool()+243;
    v2 := -(1);
    v3 := D.Words[D.Global(23)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1756;
    D.IndirectCall();
    Exit;
  B1756:
    begin D.Step(1770); goto B1770 end;
  B1758:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Global(27)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Global(21)] := v5;
    begin D.Step(1770); goto B1770 end;
  B1770:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 1774;
    D.Enter(36,D.Frame^);
    Exit;
  B1774:
    PC := 1776;
    D.Enter(33,D.Frame^);
    Exit;
  B1776:
    begin D.Step(1728); goto B1728 end;
  B1778:
    D.ResultWord(0);
    PC := 1781;
    D.Enter(36,D.Frame^);
    Exit;
  B1781:
    D.Words[D.Global(20)] := 259;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B1787, B1791, B1798, B1803, B1805, B1810, B1816, B1823, B1827, B1829, B1831, B1838, B1850, B1851, B1853, B1855, B1859, B1861, B1863, B1875, B1879, B1882, B1889, B1901, B1902, B1905, B1907, B1909, B1916, B1921, B1923, B1930, B1935, B1937, B1939, B1941, B1943, B1946;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1787: goto B1787;
      1791: goto B1791;
      1798: goto B1798;
      1803: goto B1803;
      1805: goto B1805;
      1810: goto B1810;
      1816: goto B1816;
      1823: goto B1823;
      1827: goto B1827;
      1829: goto B1829;
      1831: goto B1831;
      1838: goto B1838;
      1850: goto B1850;
      1851: goto B1851;
      1853: goto B1853;
      1855: goto B1855;
      1859: goto B1859;
      1861: goto B1861;
      1863: goto B1863;
      1875: goto B1875;
      1879: goto B1879;
      1882: goto B1882;
      1889: goto B1889;
      1901: goto B1901;
      1902: goto B1902;
      1905: goto B1905;
      1907: goto B1907;
      1909: goto B1909;
      1916: goto B1916;
      1921: goto B1921;
      1923: goto B1923;
      1930: goto B1930;
      1935: goto B1935;
      1937: goto B1937;
      1939: goto B1939;
      1941: goto B1941;
      1943: goto B1943;
      1946: goto B1946;
    else D.Trap('invalid continuation') end;
  B1787:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1791); goto B1791 end;
  B1791:
    v1 := D.Words[D.Global(27)];
    v2 := Ord(v1 = 34);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1803); goto B1803 end end else begin D.Step(1798); goto B1798 end;
  B1798:
    v1 := D.Words[D.Global(27)];
    v2 := Ord(v1 = 39);
    D.ResultWord(v2);
    begin D.Step(1803); goto B1803 end;
  B1803:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1855); goto B1855 end else begin D.Step(1805); goto B1805 end;
  B1805:
    v1 := D.Words[D.Global(27)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1810;
    D.Enter(33,D.Frame^);
    Exit;
  B1810:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1831); goto B1831 end else begin D.Step(1816); goto B1816 end;
  B1816:
    v1 := D.Words[D.Global(27)];
    v2 := Ord(v1 <> 30);
    if v2=0 then begin D.Step(1831); goto B1831 end else begin D.Step(1823); goto B1823 end;
  B1823:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 1827;
    D.Enter(36,D.Frame^);
    Exit;
  B1827:
    PC := 1829;
    D.Enter(33,D.Frame^);
    Exit;
  B1829:
    begin D.Step(1810); goto B1810 end;
  B1831:
    v1 := D.Words[D.Global(27)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(1851); goto B1851 end else begin D.Step(1838); goto B1838 end;
  B1838:
    v1 := D.Pool()+249;
    v2 := -(1);
    v3 := D.Words[D.Global(23)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1850;
    D.IndirectCall();
    Exit;
  B1850:
    D.ReturnFrame();
    Exit;
  B1851:
    PC := 1853;
    D.Enter(33,D.Frame^);
    Exit;
  B1853:
    begin D.Step(1943); goto B1943 end;
  B1855:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 1859;
    D.Enter(22,D.Frame^);
    Exit;
  B1859:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1909); goto B1909 end else begin D.Step(1861); goto B1861 end;
  B1861:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1863); goto B1863 end;
  B1863:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),3 and 31));
    v3 := D.Words[D.Global(27)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := v2 or (v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    PC := 1875;
    D.Enter(33,D.Frame^);
    Exit;
  B1875:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 1879;
    D.Enter(22,D.Frame^);
    Exit;
  B1879:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1863); goto B1863 end else begin D.Step(1882); goto B1882 end;
  B1882:
    v1 := D.Words[D.Global(27)];
    v2 := Ord(v1 <> 99);
    if v2=0 then begin D.Step(1902); goto B1902 end else begin D.Step(1889); goto B1889 end;
  B1889:
    v1 := D.Pool()+254;
    v2 := -(1);
    v3 := D.Words[D.Global(23)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1901;
    D.IndirectCall();
    Exit;
  B1901:
    D.ReturnFrame();
    Exit;
  B1902:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1905;
    D.Enter(36,D.Frame^);
    Exit;
  B1905:
    PC := 1907;
    D.Enter(33,D.Frame^);
    Exit;
  B1907:
    begin D.Step(1943); goto B1943 end;
  B1909:
    v1 := D.Words[D.Global(27)];
    v2 := Ord(v1 = 32);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1921); goto B1921 end end else begin D.Step(1916); goto B1916 end;
  B1916:
    v1 := D.Words[D.Global(27)];
    v2 := Ord(v1 = 30);
    D.ResultWord(v2);
    begin D.Step(1921); goto B1921 end;
  B1921:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1941); goto B1941 end else begin D.Step(1923); goto B1923 end;
  B1923:
    v1 := D.Words[D.Global(27)];
    v2 := Ord(v1 = 32);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1935); goto B1935 end end else begin D.Step(1930); goto B1930 end;
  B1930:
    v1 := D.Words[D.Global(27)];
    v2 := Ord(v1 = 30);
    D.ResultWord(v2);
    begin D.Step(1935); goto B1935 end;
  B1935:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1943); goto B1943 end else begin D.Step(1937); goto B1937 end;
  B1937:
    PC := 1939;
    D.Enter(33,D.Frame^);
    Exit;
  B1939:
    begin D.Step(1923); goto B1923 end;
  B1941:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(1943); goto B1943 end;
  B1943:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1791); goto B1791 end else begin D.Step(1946); goto B1946 end;
  B1946:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B1947, B1958, B1962, B1964, B1966, B1970, B1974, B1976, B1978, B1982, B1993, B1996, B1998, B2007, B2011, B2015, B2017, B2024, B2026, B2030, B2032, B2041, B2045, B2047, B2056, B2060, B2062, B2071, B2075, B2077, B2086, B2090, B2092, B2101, B2105, B2107, B2116, B2120, B2122, B2131, B2135, B2137, B2146, B2147, B2153, B2155, B2158, B2161;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1947: goto B1947;
      1958: goto B1958;
      1962: goto B1962;
      1964: goto B1964;
      1966: goto B1966;
      1970: goto B1970;
      1974: goto B1974;
      1976: goto B1976;
      1978: goto B1978;
      1982: goto B1982;
      1993: goto B1993;
      1996: goto B1996;
      1998: goto B1998;
      2007: goto B2007;
      2011: goto B2011;
      2015: goto B2015;
      2017: goto B2017;
      2024: goto B2024;
      2026: goto B2026;
      2030: goto B2030;
      2032: goto B2032;
      2041: goto B2041;
      2045: goto B2045;
      2047: goto B2047;
      2056: goto B2056;
      2060: goto B2060;
      2062: goto B2062;
      2071: goto B2071;
      2075: goto B2075;
      2077: goto B2077;
      2086: goto B2086;
      2090: goto B2090;
      2092: goto B2092;
      2101: goto B2101;
      2105: goto B2105;
      2107: goto B2107;
      2116: goto B2116;
      2120: goto B2120;
      2122: goto B2122;
      2131: goto B2131;
      2135: goto B2135;
      2137: goto B2137;
      2146: goto B2146;
      2147: goto B2147;
      2153: goto B2153;
      2155: goto B2155;
      2158: goto B2158;
      2161: goto B2161;
    else D.Trap('invalid continuation') end;
  B1947:
    D.Reserve(2);
    v1 := D.Pool()+271;
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Global(28)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(1958); goto B1958 end;
  B1958:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 1962;
    D.Enter(20,D.Frame^);
    Exit;
  B1962:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1970); goto B1970 end else begin D.Step(1964); goto B1964 end;
  B1964:
    PC := 1966;
    D.Enter(37,D.Frame^);
    Exit;
  B1966:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(2155); goto B2155 end;
  B1970:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 1974;
    D.Enter(21,D.Frame^);
    Exit;
  B1974:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1982); goto B1982 end else begin D.Step(1976); goto B1976 end;
  B1976:
    PC := 1978;
    D.Enter(38,D.Frame^);
    Exit;
  B1978:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(2155); goto B2155 end;
  B1982:
    v1 := D.Words[D.Global(27)];
    v2 := LongInt(Int64(v1) - (28));
    v3 := Ord((v2>=0) and (v2<=33));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2146); goto B2146 end else begin D.Step(1993); goto B1993 end;
  B1993:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1996:
    PC := 1998;
    D.Enter(39,D.Frame^);
    Exit;
  B1998:
    D.Words[D.Global(20)] := 258;
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(2155); goto B2155 end;
  B2007:
    v1 := D.Words[D.Global(25)];
    D.Store(v1);
    PC := 2011;
    D.IndirectCall();
    Exit;
  B2011:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(2155); goto B2155 end;
  B2015:
    PC := 2017;
    D.Enter(33,D.Frame^);
    Exit;
  B2017:
    v1 := D.Words[D.Global(27)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(2015); goto B2015 end else begin D.Step(2024); goto B2024 end;
  B2024:
    begin D.Step(2155); goto B2155 end;
  B2026:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 2030;
    D.Enter(36,D.Frame^);
    Exit;
  B2030:
    PC := 2032;
    D.Enter(33,D.Frame^);
    Exit;
  B2032:
    D.Words[D.Global(20)] := 261;
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(2155); goto B2155 end;
  B2041:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 2045;
    D.Enter(36,D.Frame^);
    Exit;
  B2045:
    PC := 2047;
    D.Enter(33,D.Frame^);
    Exit;
  B2047:
    D.Words[D.Global(20)] := 262;
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(2155); goto B2155 end;
  B2056:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 2060;
    D.Enter(36,D.Frame^);
    Exit;
  B2060:
    PC := 2062;
    D.Enter(33,D.Frame^);
    Exit;
  B2062:
    D.Words[D.Global(20)] := 263;
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(2155); goto B2155 end;
  B2071:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 2075;
    D.Enter(36,D.Frame^);
    Exit;
  B2075:
    PC := 2077;
    D.Enter(33,D.Frame^);
    Exit;
  B2077:
    D.Words[D.Global(20)] := 260;
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(2155); goto B2155 end;
  B2086:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 2090;
    D.Enter(36,D.Frame^);
    Exit;
  B2090:
    PC := 2092;
    D.Enter(33,D.Frame^);
    Exit;
  B2092:
    D.Words[D.Global(20)] := 264;
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(2155); goto B2155 end;
  B2101:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 2105;
    D.Enter(36,D.Frame^);
    Exit;
  B2105:
    PC := 2107;
    D.Enter(33,D.Frame^);
    Exit;
  B2107:
    D.Words[D.Global(20)] := 265;
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(2155); goto B2155 end;
  B2116:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 2120;
    D.Enter(36,D.Frame^);
    Exit;
  B2120:
    PC := 2122;
    D.Enter(33,D.Frame^);
    Exit;
  B2122:
    D.Words[D.Global(20)] := 266;
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(2155); goto B2155 end;
  B2131:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 2135;
    D.Enter(36,D.Frame^);
    Exit;
  B2135:
    PC := 2137;
    D.Enter(33,D.Frame^);
    Exit;
  B2137:
    D.Words[D.Global(20)] := 267;
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(2155); goto B2155 end;
  B2146:
    v1 := D.Argument();
    begin D.Step(2147); goto B2147 end;
  B2147:
    v1 := D.Words[D.Global(24)];
    D.Store(v1);
    v2 := D.Words[D.Global(27)];
    D.ResultWord(v2);
    PC := 2153;
    D.IndirectCall();
    Exit;
  B2153:
    PC := 2155;
    D.Enter(33,D.Frame^);
    Exit;
  B2155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1958); goto B1958 end else begin D.Step(2158); goto B2158 end;
  B2158:
    D.ResultWord(0);
    PC := 2161;
    D.Enter(36,D.Frame^);
    Exit;
  B2161:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2162, B2183, B2187, B2194, B2212, B2221, B2225;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2162: goto B2162;
      2183: goto B2183;
      2187: goto B2187;
      2194: goto B2194;
      2212: goto B2212;
      2221: goto B2221;
      2225: goto B2225;
    else D.Trap('invalid continuation') end;
  B2162:
    D.SaveValues();
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Pool()+305;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Global(18)];
    D.Store(v4);
    v5 := D.Words[D.Global(17)];
    D.Store(v5);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 2183;
    D.Invoke(D.Target(1),5);
    Exit;
  B2183:
    D.Release(2);
    PC := 2187;
    D.Enter(35,D.Frame^);
    Exit;
  B2187:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 2194;
    D.Invoke(D.Target(1),2);
    Exit;
  B2194:
    v1 := D.Pool()+314;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Store(v4);
    v5 := D.Pool()+316;
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2212;
    D.Invoke(D.Target(1),5);
    Exit;
  B2212:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2221;
    D.Invoke(D.Target(1),5);
    Exit;
  B2221:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2225:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B2226, B2240, B2246, B2257, B2261, B2264, B2270, B2275;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2226: goto B2226;
      2240: goto B2240;
      2246: goto B2246;
      2257: goto B2257;
      2261: goto B2261;
      2264: goto B2264;
      2270: goto B2270;
      2275: goto B2275;
    else D.Trap('invalid continuation') end;
  B2226:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 2240;
    D.Invoke(D.Target(7),1);
    Exit;
  B2240:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2246;
    D.Enter(18,D.Frame^);
    Exit;
  B2246:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Words[D.Global(32)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(2261); goto B2261 end else begin D.Step(2257); goto B2257 end;
  B2257:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(32)] := v1;
    D.ReturnFrame();
    Exit;
  B2261:
    v1 := D.Words[D.Global(32)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(2264); goto B2264 end;
  B2264:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2275); goto B2275 end else begin D.Step(2270); goto B2270 end;
  B2270:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2264); goto B2264 end;
  B2275:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B2279, B2292, B2311, B2315, B2318, B2324, B2329;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2279: goto B2279;
      2292: goto B2292;
      2311: goto B2311;
      2315: goto B2315;
      2318: goto B2318;
      2324: goto B2324;
      2329: goto B2329;
    else D.Trap('invalid continuation') end;
  B2279:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2292;
    D.Invoke(D.Target(7),1);
    Exit;
  B2292:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(32)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Global(32)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+2)] := 2147483520;
    v6 := D.Words[D.Global(31)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(2315); goto B2315 end else begin D.Step(2311); goto B2311 end;
  B2311:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(31)] := v1;
    D.ReturnFrame();
    Exit;
  B2315:
    v1 := D.Words[D.Global(31)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(2318); goto B2318 end;
  B2318:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2329); goto B2329 end else begin D.Step(2324); goto B2324 end;
  B2324:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2318); goto B2318 end;
  B2329:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B2333, B2346, B2349, B2357, B2367, B2370, B2376, B2382, B2387, B2393, B2396, B2404, B2409, B2412, B2418;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2333: goto B2333;
      2346: goto B2346;
      2349: goto B2349;
      2357: goto B2357;
      2367: goto B2367;
      2370: goto B2370;
      2376: goto B2376;
      2382: goto B2382;
      2387: goto B2387;
      2393: goto B2393;
      2396: goto B2396;
      2404: goto B2404;
      2409: goto B2409;
      2412: goto B2412;
      2418: goto B2418;
    else D.Trap('invalid continuation') end;
  B2333:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Global(31)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2349); goto B2349 end else begin D.Step(2346); goto B2346 end;
  B2346:
    D.Trap('TRAP 72');
    Exit;
  B2349:
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Words[D.Global(31)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2367); goto B2367 end else begin D.Step(2357); goto B2357 end;
  B2357:
    v1 := D.Words[D.Global(31)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(31)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Global(31)] := v3;
    begin D.Step(2404); goto B2404 end;
  B2367:
    v1 := D.Words[D.Global(31)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2370); goto B2370 end;
  B2370:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2387); goto B2387 end else begin D.Step(2376); goto B2376 end;
  B2376:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(2387); goto B2387 end else begin D.Step(2382); goto B2382 end;
  B2382:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2370); goto B2370 end;
  B2387:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2396); goto B2396 end else begin D.Step(2393); goto B2393 end;
  B2393:
    D.Trap('TRAP 72');
    Exit;
  B2396:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(Int64(v3)+2)] := v5;
    begin D.Step(2404); goto B2404 end;
  B2404:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2412); goto B2412 end else begin D.Step(2409); goto B2409 end;
  B2409:
    D.Trap('TRAP 72');
    Exit;
  B2412:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2418;
    D.Invoke(D.Target(7),2);
    Exit;
  B2418:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B2419;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2419: goto B2419;
    else D.Trap('invalid continuation') end;
  B2419:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] and not (1 shl 5);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B2430, B2441, B2449, B2457, B2462, B2478, B2482, B2496, B2500, B2514, B2518, B2522, B2534, B2538, B2552, B2556, B2570, B2574, B2578, B2587;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2430: goto B2430;
      2441: goto B2441;
      2449: goto B2449;
      2457: goto B2457;
      2462: goto B2462;
      2478: goto B2478;
      2482: goto B2482;
      2496: goto B2496;
      2500: goto B2500;
      2514: goto B2514;
      2518: goto B2518;
      2522: goto B2522;
      2534: goto B2534;
      2538: goto B2538;
      2552: goto B2552;
      2556: goto B2556;
      2570: goto B2570;
      2574: goto B2574;
      2578: goto B2578;
      2587: goto B2587;
    else D.Trap('invalid continuation') end;
  B2430:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,0)];
    D.ResultWord(v5);
    PC := 2441;
    D.Enter(45,D.Frame^);
    Exit;
  B2441:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,1)];
    D.ResultWord(v4);
    PC := 2449;
    D.Enter(45,D.Frame^);
    Exit;
  B2449:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,2)];
    D.ResultWord(v4);
    PC := 2457;
    D.Enter(45,D.Frame^);
    Exit;
  B2457:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 11;
    begin D.Step(2462); goto B2462 end;
  B2462:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (9));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Pool()+317;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>110) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.ResultWord(v6);
    PC := 2478;
    D.Enter(45,D.Frame^);
    Exit;
  B2478:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(2522); goto B2522 end else begin D.Step(2482); goto B2482 end;
  B2482:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+317;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    if (v4<0) or (v4>110) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.ResultWord(v5);
    PC := 2496;
    D.Enter(45,D.Frame^);
    Exit;
  B2496:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(2522); goto B2522 end else begin D.Step(2500); goto B2500 end;
  B2500:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+317;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (2));
    if (v4<0) or (v4>110) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.ResultWord(v5);
    PC := 2514;
    D.Enter(45,D.Frame^);
    Exit;
  B2514:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(2522); goto B2522 end else begin D.Step(2518); goto B2518 end;
  B2518:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B2522:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+345;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>110) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.ResultWord(v4);
    PC := 2534;
    D.Enter(45,D.Frame^);
    Exit;
  B2534:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(2578); goto B2578 end else begin D.Step(2538); goto B2538 end;
  B2538:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+345;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    if (v4<0) or (v4>110) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.ResultWord(v5);
    PC := 2552;
    D.Enter(45,D.Frame^);
    Exit;
  B2552:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(2578); goto B2578 end else begin D.Step(2556); goto B2556 end;
  B2556:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Pool()+345;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (2));
    if (v4<0) or (v4>110) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.ResultWord(v5);
    PC := 2570;
    D.Enter(45,D.Frame^);
    Exit;
  B2570:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(2578); goto B2578 end else begin D.Step(2574); goto B2574 end;
  B2574:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B2578:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2462); goto B2462 end else begin D.Step(2587); goto B2587 end;
  B2587:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B2590, B2600, B2605, B2613, B2619, B2624, B2629, B2639, B2641, B2649, B2655, B2657, B2665, B2671, B2676, B2681, B2687, B2693, B2703, B2705, B2715, B2717, B2725, B2731, B2733, B2741, B2750, B2758, B2766, B2772, B2777, B2782, B2792, B2794, B2800, B2803, B2805, B2811, B2814, B2816, B2822, B2825;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2590: goto B2590;
      2600: goto B2600;
      2605: goto B2605;
      2613: goto B2613;
      2619: goto B2619;
      2624: goto B2624;
      2629: goto B2629;
      2639: goto B2639;
      2641: goto B2641;
      2649: goto B2649;
      2655: goto B2655;
      2657: goto B2657;
      2665: goto B2665;
      2671: goto B2671;
      2676: goto B2676;
      2681: goto B2681;
      2687: goto B2687;
      2693: goto B2693;
      2703: goto B2703;
      2705: goto B2705;
      2715: goto B2715;
      2717: goto B2717;
      2725: goto B2725;
      2731: goto B2731;
      2733: goto B2733;
      2741: goto B2741;
      2750: goto B2750;
      2758: goto B2758;
      2766: goto B2766;
      2772: goto B2772;
      2777: goto B2777;
      2782: goto B2782;
      2792: goto B2792;
      2794: goto B2794;
      2800: goto B2800;
      2803: goto B2803;
      2805: goto B2805;
      2811: goto B2811;
      2814: goto B2814;
      2816: goto B2816;
      2822: goto B2822;
      2825: goto B2825;
    else D.Trap('invalid continuation') end;
  B2590:
    D.Reserve(3);
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 259);
    if v2=0 then begin D.Step(2605); goto B2605 end else begin D.Step(2600); goto B2600 end;
  B2600:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2639); goto B2639 end;
  B2605:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 257);
    if v2=0 then begin D.Step(2629); goto B2629 end else begin D.Step(2613); goto B2613 end;
  B2613:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 2619;
    D.Enter(30,D.Frame^);
    Exit;
  B2619:
    v1 := D.Words[D.Global(36)];
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.Step(2629); goto B2629 end else begin D.Step(2624); goto B2624 end;
  B2624:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2639); goto B2639 end;
  B2629:
    v1 := D.Pool()+373;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2639;
    D.Enter(16,D.Frame^);
    Exit;
  B2639:
    PC := 2641;
    D.Enter(40,D.Frame^);
    Exit;
  B2641:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 266);
    if v2=0 then begin D.Step(2655); goto B2655 end else begin D.Step(2649); goto B2649 end;
  B2649:
    v1 := D.Pool()+381;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2655;
    D.Enter(17,D.Frame^);
    Exit;
  B2655:
    PC := 2657;
    D.Enter(40,D.Frame^);
    Exit;
  B2657:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 257);
    if v2=0 then begin D.Step(2705); goto B2705 end else begin D.Step(2665); goto B2665 end;
  B2665:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 2671;
    D.Enter(30,D.Frame^);
    Exit;
  B2671:
    v1 := D.Words[D.Global(36)];
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.Step(2681); goto B2681 end else begin D.Step(2676); goto B2676 end;
  B2676:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(2715); goto B2715 end;
  B2681:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 2687;
    D.Enter(44,D.Frame^);
    Exit;
  B2687:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2715); goto B2715 end else begin D.Step(2693); goto B2693 end;
  B2693:
    v1 := D.Pool()+382;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2703;
    D.Enter(16,D.Frame^);
    Exit;
  B2703:
    begin D.Step(2715); goto B2715 end;
  B2705:
    v1 := D.Pool()+390;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2715;
    D.Enter(16,D.Frame^);
    Exit;
  B2715:
    PC := 2717;
    D.Enter(40,D.Frame^);
    Exit;
  B2717:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 266);
    if v2=0 then begin D.Step(2731); goto B2731 end else begin D.Step(2725); goto B2725 end;
  B2725:
    v1 := D.Pool()+397;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2731;
    D.Enter(17,D.Frame^);
    Exit;
  B2731:
    PC := 2733;
    D.Enter(40,D.Frame^);
    Exit;
  B2733:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 259);
    if v2=0 then begin D.Step(2758); goto B2758 end else begin D.Step(2741); goto B2741 end;
  B2741:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 < 100);
    if v2=0 then begin D.Step(2792); goto B2792 end else begin D.Step(2750); goto B2750 end;
  B2750:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1900));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2792); goto B2792 end;
  B2758:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 257);
    if v2=0 then begin D.Step(2782); goto B2782 end else begin D.Step(2766); goto B2766 end;
  B2766:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 2772;
    D.Enter(30,D.Frame^);
    Exit;
  B2772:
    v1 := D.Words[D.Global(36)];
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.Step(2782); goto B2782 end else begin D.Step(2777); goto B2777 end;
  B2777:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2792); goto B2792 end;
  B2782:
    v1 := D.Pool()+398;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2792;
    D.Enter(16,D.Frame^);
    Exit;
  B2792:
    PC := 2794;
    D.Enter(40,D.Frame^);
    Exit;
  B2794:
    v1 := D.Words[D.Global(38)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2803); goto B2803 end end else begin D.Step(2800); goto B2800 end;
  B2800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(2803); goto B2803 end;
  B2803:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2825); goto B2825 end end else begin D.Step(2805); goto B2805 end;
  B2805:
    v1 := D.Words[D.Global(39)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2814); goto B2814 end end else begin D.Step(2811); goto B2811 end;
  B2811:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(2814); goto B2814 end;
  B2814:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(2825); goto B2825 end end else begin D.Step(2816); goto B2816 end;
  B2816:
    v1 := D.Words[D.Global(40)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2825); goto B2825 end end else begin D.Step(2822); goto B2822 end;
  B2822:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(2825); goto B2825 end;
  B2825:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B2826, B2828, B2838, B2844, B2846, B2848, B2856, B2862, B2870, B2883, B2887, B2898, B2911, B2913, B2915, B2925, B2927, B2937, B2945, B2947, B2951, B2959, B2965, B2968;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2826: goto B2826;
      2828: goto B2828;
      2838: goto B2838;
      2844: goto B2844;
      2846: goto B2846;
      2848: goto B2848;
      2856: goto B2856;
      2862: goto B2862;
      2870: goto B2870;
      2883: goto B2883;
      2887: goto B2887;
      2898: goto B2898;
      2911: goto B2911;
      2913: goto B2913;
      2915: goto B2915;
      2925: goto B2925;
      2927: goto B2927;
      2937: goto B2937;
      2945: goto B2945;
      2947: goto B2947;
      2951: goto B2951;
      2959: goto B2959;
      2965: goto B2965;
      2968: goto B2968;
    else D.Trap('invalid continuation') end;
  B2826:
    D.Reserve(2);
    begin D.Step(2828); goto B2828 end;
  B2828:
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 258);
    if v2=0 then begin D.Step(2848); goto B2848 end else begin D.Step(2838); goto B2838 end;
  B2838:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 2844;
    D.Enter(41,D.Frame^);
    Exit;
  B2844:
    PC := 2846;
    D.Enter(40,D.Frame^);
    Exit;
  B2846:
    begin D.Step(2937); goto B2937 end;
  B2848:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 257);
    if v2=0 then begin D.Step(2927); goto B2927 end else begin D.Step(2856); goto B2856 end;
  B2856:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 2862;
    D.Enter(30,D.Frame^);
    Exit;
  B2862:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 >= 256);
    if v2=0 then begin D.Step(2887); goto B2887 end else begin D.Step(2870); goto B2870 end;
  B2870:
    v1 := D.Pool()+406;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(19)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2883;
    D.Enter(16,D.Frame^);
    Exit;
  B2883:
    D.Release(1);
    begin D.Step(2937); goto B2937 end;
  B2887:
    v1 := D.Words[D.Global(42)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(2915); goto B2915 end else begin D.Step(2898); goto B2898 end;
  B2898:
    v1 := D.Words[D.Global(42)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2911;
    D.Enter(41,D.Frame^);
    Exit;
  B2911:
    PC := 2913;
    D.Enter(40,D.Frame^);
    Exit;
  B2913:
    begin D.Step(2937); goto B2937 end;
  B2915:
    v1 := D.Pool()+412;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2925;
    D.Enter(16,D.Frame^);
    Exit;
  B2925:
    begin D.Step(2937); goto B2937 end;
  B2927:
    v1 := D.Pool()+420;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2937;
    D.Enter(16,D.Frame^);
    Exit;
  B2937:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 261);
    if v2=0 then begin D.Step(2951); goto B2951 end else begin D.Step(2945); goto B2945 end;
  B2945:
    PC := 2947;
    D.Enter(40,D.Frame^);
    Exit;
  B2947:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(2965); goto B2965 end;
  B2951:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 265);
    if v2=0 then begin D.Step(2965); goto B2965 end else begin D.Step(2959); goto B2959 end;
  B2959:
    v1 := D.Pool()+428;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2965;
    D.Enter(17,D.Frame^);
    Exit;
  B2965:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2828); goto B2828 end else begin D.Step(2968); goto B2968 end;
  B2968:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B2969, B2971, B2979, B2981, B2982, B2984, B2992, B2994;
  var v1, v2: LongInt;
  begin
    case PC of
      2969: goto B2969;
      2971: goto B2971;
      2979: goto B2979;
      2981: goto B2981;
      2982: goto B2982;
      2984: goto B2984;
      2992: goto B2992;
      2994: goto B2994;
    else D.Trap('invalid continuation') end;
  B2969:
    PC := 2971;
    D.Enter(40,D.Frame^);
    Exit;
  B2971:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 265);
    if v2=0 then begin D.Step(2982); goto B2982 end else begin D.Step(2979); goto B2979 end;
  B2979:
    PC := 2981;
    D.Enter(40,D.Frame^);
    Exit;
  B2981:
    D.ReturnFrame();
    Exit;
  B2982:
    PC := 2984;
    D.Enter(47,D.Frame^);
    Exit;
  B2984:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 265);
    if v2=0 then begin D.Step(2982); goto B2982 end else begin D.Step(2992); goto B2992 end;
  B2992:
    PC := 2994;
    D.Enter(40,D.Frame^);
    Exit;
  B2994:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B2995, B3005, B3015, B3021, B3029, B3035, B3036, B3038, B3046, B3048, B3051;
  var v1, v2: LongInt;
  begin
    case PC of
      2995: goto B2995;
      3005: goto B3005;
      3015: goto B3015;
      3021: goto B3021;
      3029: goto B3029;
      3035: goto B3035;
      3036: goto B3036;
      3038: goto B3038;
      3046: goto B3046;
      3048: goto B3048;
      3051: goto B3051;
    else D.Trap('invalid continuation') end;
  B2995:
    D.Reserve(1);
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 257);
    if v2=0 then begin D.Step(3015); goto B3015 end else begin D.Step(3005); goto B3005 end;
  B3005:
    v1 := D.Pool()+429;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3015;
    D.Enter(16,D.Frame^);
    Exit;
  B3015:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3021;
    D.Enter(30,D.Frame^);
    Exit;
  B3021:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 256);
    if v2=0 then begin D.Step(3036); goto B3036 end else begin D.Step(3029); goto B3029 end;
  B3029:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3035;
    D.Enter(29,D.Frame^);
    Exit;
  B3035:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3036); goto B3036 end;
  B3036:
    PC := 3038;
    D.Enter(40,D.Frame^);
    Exit;
  B3038:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 264);
    if v2=0 then begin D.Step(3048); goto B3048 end else begin D.Step(3046); goto B3046 end;
  B3046:
    PC := 3048;
    D.Enter(48,D.Frame^);
    Exit;
  B3048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3051;
    D.Enter(42,D.Frame^);
    Exit;
  B3051:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B3052, B3056, B3057, B3065, B3073, B3075, B3077, B3079, B3083, B3084, B3087, B3090, B3092, B3100, B3102, B3110, B3112, B3114, B3122, B3128, B3130, B3132, B3133, B3135, B3143, B3145;
  var v1, v2: LongInt;
  begin
    case PC of
      3052: goto B3052;
      3056: goto B3056;
      3057: goto B3057;
      3065: goto B3065;
      3073: goto B3073;
      3075: goto B3075;
      3077: goto B3077;
      3079: goto B3079;
      3083: goto B3083;
      3084: goto B3084;
      3087: goto B3087;
      3090: goto B3090;
      3092: goto B3092;
      3100: goto B3100;
      3102: goto B3102;
      3110: goto B3110;
      3112: goto B3112;
      3114: goto B3114;
      3122: goto B3122;
      3128: goto B3128;
      3130: goto B3130;
      3132: goto B3132;
      3133: goto B3133;
      3135: goto B3135;
      3143: goto B3143;
      3145: goto B3145;
    else D.Trap('invalid continuation') end;
  B3052:
    D.Reserve(2);
    PC := 3056;
    D.Enter(46,D.Frame^);
    Exit;
  B3056:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3057); goto B3057 end;
  B3057:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 262);
    if v2=0 then begin D.Step(3087); goto B3087 end else begin D.Step(3065); goto B3065 end;
  B3065:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 261);
    if v2=0 then begin D.Step(3077); goto B3077 end else begin D.Step(3073); goto B3073 end;
  B3073:
    PC := 3075;
    D.Enter(40,D.Frame^);
    Exit;
  B3075:
    begin D.Step(3057); goto B3057 end;
  B3077:
    PC := 3079;
    D.Enter(46,D.Frame^);
    Exit;
  B3079:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3084); goto B3084 end end else begin D.Step(3083); goto B3083 end;
  B3083:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    begin D.Step(3084); goto B3084 end;
  B3084:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3057); goto B3057 end;
  B3087:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3133); goto B3133 end else begin D.Step(3090); goto B3090 end;
  B3090:
    PC := 3092;
    D.Enter(40,D.Frame^);
    Exit;
  B3092:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 263);
    if v2=0 then begin D.Step(3130); goto B3130 end else begin D.Step(3100); goto B3100 end;
  B3100:
    PC := 3102;
    D.Enter(49,D.Frame^);
    Exit;
  B3102:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 261);
    if v2=0 then begin D.Step(3114); goto B3114 end else begin D.Step(3110); goto B3110 end;
  B3110:
    PC := 3112;
    D.Enter(40,D.Frame^);
    Exit;
  B3112:
    begin D.Step(3092); goto B3092 end;
  B3114:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 263);
    if v2=0 then begin D.Step(3092); goto B3092 end else begin D.Step(3122); goto B3122 end;
  B3122:
    v1 := D.Pool()+435;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3128;
    D.Enter(17,D.Frame^);
    Exit;
  B3128:
    begin D.Step(3092); goto B3092 end;
  B3130:
    PC := 3132;
    D.Enter(40,D.Frame^);
    Exit;
  B3132:
    D.ReturnFrame();
    Exit;
  B3133:
    PC := 3135;
    D.Enter(40,D.Frame^);
    Exit;
  B3135:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 263);
    if v2=0 then begin D.Step(3133); goto B3133 end else begin D.Step(3143); goto B3143 end;
  B3143:
    PC := 3145;
    D.Enter(40,D.Frame^);
    Exit;
  B3145:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B3146, B3150, B3158, B3164, B3167, B3169, B3171, B3173, B3175, B3183, B3189;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3146: goto B3146;
      3150: goto B3150;
      3158: goto B3158;
      3164: goto B3164;
      3167: goto B3167;
      3169: goto B3169;
      3171: goto B3171;
      3173: goto B3173;
      3175: goto B3175;
      3183: goto B3183;
      3189: goto B3189;
    else D.Trap('invalid continuation') end;
  B3146:
    D.Reserve(2);
    PC := 3150;
    D.Enter(40,D.Frame^);
    Exit;
  B3150:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 257);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3167); goto B3167 end end else begin D.Step(3158); goto B3158 end;
  B3158:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3164;
    D.Enter(30,D.Frame^);
    Exit;
  B3164:
    v1 := D.Words[D.Global(33)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    D.ResultWord(v3);
    begin D.Step(3167); goto B3167 end;
  B3167:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3173); goto B3173 end else begin D.Step(3169); goto B3169 end;
  B3169:
    PC := 3171;
    D.Enter(50,D.Frame^);
    Exit;
  B3171:
    begin D.Step(3150); goto B3150 end;
  B3173:
    PC := 3175;
    D.Enter(40,D.Frame^);
    Exit;
  B3175:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 263);
    if v2=0 then begin D.Step(3189); goto B3189 end else begin D.Step(3183); goto B3183 end;
  B3183:
    v1 := D.Pool()+436;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3189;
    D.Enter(17,D.Frame^);
    Exit;
  B3189:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B3190, B3201, B3206, B3215, B3216;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3190: goto B3190;
      3201: goto B3201;
      3206: goto B3206;
      3215: goto B3215;
      3216: goto B3216;
    else D.Trap('invalid continuation') end;
  B3190:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 3201;
    D.Invoke(D.Target(7),1);
    Exit;
  B3201:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3216); goto B3216 end else begin D.Step(3206); goto B3206 end;
  B3206:
    v1 := D.Pool()+437;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3215;
    D.Enter(16,D.Frame^);
    Exit;
  B3215:
    D.ReturnFrame();
    Exit;
  B3216:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(44)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(44)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B3227, B3231, B3237, B3249, B3261, B3271, B3277, B3279;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3227: goto B3227;
      3231: goto B3231;
      3237: goto B3237;
      3249: goto B3249;
      3261: goto B3261;
      3271: goto B3271;
      3277: goto B3277;
      3279: goto B3279;
    else D.Trap('invalid continuation') end;
  B3227:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    begin D.Step(3231); goto B3231 end;
  B3231:
    v1 := D.Words[D.Global(44)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3279); goto B3279 end else begin D.Step(3237); goto B3237 end;
  B3237:
    v1 := D.Words[D.Global(44)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(44)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Global(44)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 3249;
    D.Enter(32,D.Frame^);
    Exit;
  B3249:
    v1 := D.Words[D.Global(42)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(3271); goto B3271 end else begin D.Step(3261); goto B3261 end;
  B3261:
    v1 := D.Words[D.Global(42)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    PC := 3271;
    D.Enter(19,D.Frame^);
    Exit;
  B3271:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 3277;
    D.Invoke(D.Target(7),2);
    Exit;
  B3277:
    begin D.Step(3231); goto B3231 end;
  B3279:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B3280, B3287, B3295, B3303, B3313, B3315, B3321, B3329, B3335, B3336, B3347, B3357, B3359, B3365, B3375, B3377, B3396, B3402, B3404, B3412, B3414, B3416, B3422, B3432, B3434, B3442, B3448;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3280: goto B3280;
      3287: goto B3287;
      3295: goto B3295;
      3303: goto B3303;
      3313: goto B3313;
      3315: goto B3315;
      3321: goto B3321;
      3329: goto B3329;
      3335: goto B3335;
      3336: goto B3336;
      3347: goto B3347;
      3357: goto B3357;
      3359: goto B3359;
      3365: goto B3365;
      3375: goto B3375;
      3377: goto B3377;
      3396: goto B3396;
      3402: goto B3402;
      3404: goto B3404;
      3412: goto B3412;
      3414: goto B3414;
      3416: goto B3416;
      3422: goto B3422;
      3432: goto B3432;
      3434: goto B3434;
      3442: goto B3442;
      3448: goto B3448;
    else D.Trap('invalid continuation') end;
  B3280:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    PC := 3287;
    D.Enter(40,D.Frame^);
    Exit;
  B3287:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 265);
    if v2=0 then begin D.Step(3416); goto B3416 end else begin D.Step(3295); goto B3295 end;
  B3295:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 257);
    if v2=0 then begin D.Step(3315); goto B3315 end else begin D.Step(3303); goto B3303 end;
  B3303:
    v1 := D.Pool()+448;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3313;
    D.Enter(16,D.Frame^);
    Exit;
  B3313:
    begin D.Step(3287); goto B3287 end;
  B3315:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3321;
    D.Enter(30,D.Frame^);
    Exit;
  B3321:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 256);
    if v2=0 then begin D.Step(3336); goto B3336 end else begin D.Step(3329); goto B3329 end;
  B3329:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3335;
    D.Enter(29,D.Frame^);
    Exit;
  B3335:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3336); goto B3336 end;
  B3336:
    v1 := D.Words[D.Global(42)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(3359); goto B3359 end else begin D.Step(3347); goto B3347 end;
  B3347:
    v1 := D.Pool()+454;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(44);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3357;
    D.Enter(16,D.Frame^);
    Exit;
  B3357:
    begin D.Step(3402); goto B3402 end;
  B3359:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3377); goto B3377 end else begin D.Step(3365); goto B3365 end;
  B3365:
    v1 := D.Pool()+440;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3375;
    D.Enter(16,D.Frame^);
    Exit;
  B3375:
    begin D.Step(3402); goto B3402 end;
  B3377:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(42)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v3)+(v4))] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v10);
    PC := 3396;
    D.Enter(52,D.Frame^);
    Exit;
  B3396:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 3402;
    D.Invoke(D.Target(7),2);
    Exit;
  B3402:
    PC := 3404;
    D.Enter(40,D.Frame^);
    Exit;
  B3404:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 261);
    if v2=0 then begin D.Step(3287); goto B3287 end else begin D.Step(3412); goto B3412 end;
  B3412:
    PC := 3414;
    D.Enter(40,D.Frame^);
    Exit;
  B3414:
    begin D.Step(3287); goto B3287 end;
  B3416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(3432); goto B3432 end else begin D.Step(3422); goto B3422 end;
  B3422:
    v1 := D.Pool()+440;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3432;
    D.Enter(16,D.Frame^);
    Exit;
  B3432:
    PC := 3434;
    D.Enter(40,D.Frame^);
    Exit;
  B3434:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 263);
    if v2=0 then begin D.Step(3448); goto B3448 end else begin D.Step(3442); goto B3442 end;
  B3442:
    v1 := D.Pool()+466;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3448;
    D.Enter(17,D.Frame^);
    Exit;
  B3448:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B3449, B3467, B3470, B3488, B3511;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3449: goto B3449;
      3467: goto B3467;
      3470: goto B3470;
      3488: goto B3488;
      3511: goto B3511;
    else D.Trap('invalid continuation') end;
  B3449:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(45)] := 1;
    v3 := D.ExternalWord(D.Target(1),5);
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 > 64);
    if v5=0 then begin D.Step(3470); goto B3470 end else begin D.Step(3467); goto B3467 end;
  B3467:
    D.Words[D.Check(D.Frame^+6)] := 64;
    begin D.Step(3470); goto B3470 end;
  B3470:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := KronosDivide(v3,10,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3488;
    D.Invoke(D.Target(5),1);
    Exit;
  B3488:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Pool()+467;
    v6 := D.Reserve(0);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v11);
    D.ResultWord(v5);
    D.ResultWord(10);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 3511;
    D.Invoke(D.Target(1),5);
    Exit;
  B3511:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B3514, B3573, B3580;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      3514: goto B3514;
      3573: goto B3573;
      3580: goto B3580;
    else D.Trap('invalid continuation') end;
  B3514:
    D.Reserve(2);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 79;
    v5 := D.Pool()+470;
    D.ResultWord(v5);
    D.ResultWord(25);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Global(41)];
    v9 := LongInt(Int64(v8) - (1));
    if (v9<0) or (v9>6) then D.Trap('range');
    v10 := D.Check(Int64(v7)+Int64(v9)*3);
    D.Words[D.Check(Int64(v6)+0)] := v10;
    v11 := D.Words[D.Global(5)];
    v12 := D.Words[D.Global(39)];
    v13 := LongInt(Int64(v12) - (1));
    if (v13<0) or (v13>11) then D.Trap('range');
    v14 := D.Check(Int64(v11)+Int64(v13)*3);
    D.Words[D.Check(Int64(v6)+1)] := v14;
    v15 := D.Words[D.Global(38)];
    D.Words[D.Check(Int64(v6)+2)] := v15;
    v16 := D.Words[D.Global(40)];
    D.Words[D.Check(Int64(v6)+3)] := v16;
    D.RestoreValues(v6);
    D.ResultWord(3);
    PC := 3573;
    D.Invoke(D.Target(5),4);
    Exit;
  B3573:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 3580;
    D.Enter(55,D.Frame^);
    Exit;
  B3580:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B3581, B3585, B3595, B3603, B3609, B3612, B3614, B3622, B3629, B3631, B3639, B3645, B3653, B3664, B3678, B3680, B3687, B3689, B3696, B3698, B3700, B3705;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3581: goto B3581;
      3585: goto B3585;
      3595: goto B3595;
      3603: goto B3603;
      3609: goto B3609;
      3612: goto B3612;
      3614: goto B3614;
      3622: goto B3622;
      3629: goto B3629;
      3631: goto B3631;
      3639: goto B3639;
      3645: goto B3645;
      3653: goto B3653;
      3664: goto B3664;
      3678: goto B3678;
      3680: goto B3680;
      3687: goto B3687;
      3689: goto B3689;
      3696: goto B3696;
      3698: goto B3698;
      3700: goto B3700;
      3705: goto B3705;
    else D.Trap('invalid continuation') end;
  B3581:
    D.Reserve(2);
    PC := 3585;
    D.Enter(57,D.Frame^);
    Exit;
  B3585:
    v1 := D.Words[D.Global(24)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Token(1,1);
    D.Words[D.Global(24)] := v2;
    PC := 3595;
    D.Enter(40,D.Frame^);
    Exit;
  B3595:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 257);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3612); goto B3612 end end else begin D.Step(3603); goto B3603 end;
  B3603:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3609;
    D.Enter(30,D.Frame^);
    Exit;
  B3609:
    v1 := D.Words[D.Global(33)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    D.ResultWord(v3);
    begin D.Step(3612); goto B3612 end;
  B3612:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3700); goto B3700 end else begin D.Step(3614); goto B3614 end;
  B3614:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 258);
    if v2=0 then begin D.Step(3631); goto B3631 end else begin D.Step(3622); goto B3622 end;
  B3622:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3629;
    D.Invoke(D.Target(1),2);
    Exit;
  B3629:
    begin D.Step(3696); goto B3696 end;
  B3631:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 257);
    if v2=0 then begin D.Step(3689); goto B3689 end else begin D.Step(3639); goto B3639 end;
  B3639:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3645;
    D.Enter(30,D.Frame^);
    Exit;
  B3645:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(3680); goto B3680 end else begin D.Step(3653); goto B3653 end;
  B3653:
    v1 := D.Words[D.Global(42)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(3680); goto B3680 end else begin D.Step(3664); goto B3664 end;
  B3664:
    v1 := D.Words[D.Global(42)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3678;
    D.Invoke(D.Target(1),2);
    Exit;
  B3678:
    begin D.Step(3696); goto B3696 end;
  B3680:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3687;
    D.Invoke(D.Target(1),2);
    Exit;
  B3687:
    begin D.Step(3696); goto B3696 end;
  B3689:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3696;
    D.Invoke(D.Target(1),2);
    Exit;
  B3696:
    PC := 3698;
    D.Enter(40,D.Frame^);
    Exit;
  B3698:
    begin D.Step(3595); goto B3595 end;
  B3700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(24)] := v1;
    PC := 3705;
    D.Enter(40,D.Frame^);
    Exit;
  B3705:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B3706, B3710, B3718, B3728, B3730, B3736, B3748, B3751, B3753, B3761, B3767, B3769, B3771, B3779, B3789, B3791, B3804, B3806, B3808, B3816, B3822, B3824;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3706: goto B3706;
      3710: goto B3710;
      3718: goto B3718;
      3728: goto B3728;
      3730: goto B3730;
      3736: goto B3736;
      3748: goto B3748;
      3751: goto B3751;
      3753: goto B3753;
      3761: goto B3761;
      3767: goto B3767;
      3769: goto B3769;
      3771: goto B3771;
      3779: goto B3779;
      3789: goto B3789;
      3791: goto B3791;
      3804: goto B3804;
      3806: goto B3806;
      3808: goto B3808;
      3816: goto B3816;
      3822: goto B3822;
      3824: goto B3824;
    else D.Trap('invalid continuation') end;
  B3706:
    D.Reserve(1);
    PC := 3710;
    D.Enter(40,D.Frame^);
    Exit;
  B3710:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 257);
    if v2=0 then begin D.Step(3730); goto B3730 end else begin D.Step(3718); goto B3718 end;
  B3718:
    v1 := D.Pool()+477;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3728;
    D.Enter(16,D.Frame^);
    Exit;
  B3728:
    begin D.Step(3806); goto B3806 end;
  B3730:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3736;
    D.Enter(29,D.Frame^);
    Exit;
  B3736:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(42)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(3751); goto B3751 end else begin D.Step(3748); goto B3748 end;
  B3748:
    D.Trap('TRAP 72');
    Exit;
  B3751:
    PC := 3753;
    D.Enter(40,D.Frame^);
    Exit;
  B3753:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 267);
    if v2=0 then begin D.Step(3769); goto B3769 end else begin D.Step(3761); goto B3761 end;
  B3761:
    v1 := D.Pool()+483;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3767;
    D.Enter(17,D.Frame^);
    Exit;
  B3767:
    begin D.Step(3806); goto B3806 end;
  B3769:
    PC := 3771;
    D.Enter(40,D.Frame^);
    Exit;
  B3771:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 258);
    if v2=0 then begin D.Step(3791); goto B3791 end else begin D.Step(3779); goto B3779 end;
  B3779:
    v1 := D.Pool()+484;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3789;
    D.Enter(16,D.Frame^);
    Exit;
  B3789:
    begin D.Step(3806); goto B3806 end;
  B3791:
    v1 := D.Words[D.Global(42)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(19)];
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 3804;
    D.Enter(18,D.Frame^);
    Exit;
  B3804:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    begin D.Step(3806); goto B3806 end;
  B3806:
    PC := 3808;
    D.Enter(40,D.Frame^);
    Exit;
  B3808:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 263);
    if v2=0 then begin D.Step(3822); goto B3822 end else begin D.Step(3816); goto B3816 end;
  B3816:
    v1 := D.Pool()+492;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3822;
    D.Enter(17,D.Frame^);
    Exit;
  B3822:
    PC := 3824;
    D.Enter(40,D.Frame^);
    Exit;
  B3824:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine59;
  label B3825, B3835, B3843, B3853, B3854, B3860, B3866, B3871, B3877, B3885, B3887, B3889, B3891, B3893, B3901, B3904, B3906, B3914, B3920, B3922, B3925, B3927, B3931, B3936, B3940, B3942, B3950, B3956, B3961, B3963;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3825: goto B3825;
      3835: goto B3835;
      3843: goto B3843;
      3853: goto B3853;
      3854: goto B3854;
      3860: goto B3860;
      3866: goto B3866;
      3871: goto B3871;
      3877: goto B3877;
      3885: goto B3885;
      3887: goto B3887;
      3889: goto B3889;
      3891: goto B3891;
      3893: goto B3893;
      3901: goto B3901;
      3904: goto B3904;
      3906: goto B3906;
      3914: goto B3914;
      3920: goto B3920;
      3922: goto B3922;
      3925: goto B3925;
      3927: goto B3927;
      3931: goto B3931;
      3936: goto B3936;
      3940: goto B3940;
      3942: goto B3942;
      3950: goto B3950;
      3956: goto B3956;
      3961: goto B3961;
      3963: goto B3963;
    else D.Trap('invalid continuation') end;
  B3825:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 3835;
    D.Enter(40,D.Frame^);
    Exit;
  B3835:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 257);
    if v2=0 then begin D.Step(3854); goto B3854 end else begin D.Step(3843); goto B3843 end;
  B3843:
    v1 := D.Pool()+493;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3853;
    D.Enter(16,D.Frame^);
    Exit;
  B3853:
    D.ReturnFrame();
    Exit;
  B3854:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3860;
    D.Enter(30,D.Frame^);
    Exit;
  B3860:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(31)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(3866); goto B3866 end;
  B3866:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3936); goto B3936 end else begin D.Step(3871); goto B3871 end;
  B3871:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3931); goto B3931 end else begin D.Step(3877); goto B3877 end;
  B3877:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=0 then begin D.Step(3891); goto B3891 end else begin D.Step(3885); goto B3885 end;
  B3885:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3887;
    D.Enter(11,D.Frame^);
    Exit;
  B3887:
    PC := 3889;
    D.Enter(34,D.Frame^);
    Exit;
  B3889:
    PC := 3891;
    D.Enter(40,D.Frame^);
    Exit;
  B3891:
    PC := 3893;
    D.Enter(40,D.Frame^);
    Exit;
  B3893:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 264);
    if v2=0 then begin D.Step(3906); goto B3906 end else begin D.Step(3901); goto B3901 end;
  B3901:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3904;
    D.Enter(54,D.Frame^);
    Exit;
  B3904:
    begin D.Step(3920); goto B3920 end;
  B3906:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 263);
    if v2=0 then begin D.Step(3920); goto B3920 end else begin D.Step(3914); goto B3914 end;
  B3914:
    v1 := D.Pool()+500;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 3920;
    D.Enter(17,D.Frame^);
    Exit;
  B3920:
    PC := 3922;
    D.Enter(56,D.Frame^);
    Exit;
  B3922:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3925;
    D.Enter(43,D.Frame^);
    Exit;
  B3925:
    PC := 3927;
    D.Enter(53,D.Frame^);
    Exit;
  B3927:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(3866); goto B3866 end;
  B3931:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3866); goto B3866 end;
  B3936:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3963); goto B3963 end else begin D.Step(3940); goto B3940 end;
  B3940:
    PC := 3942;
    D.Enter(40,D.Frame^);
    Exit;
  B3942:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 257);
    if v2=0 then begin D.Step(3940); goto B3940 end else begin D.Step(3950); goto B3950 end;
  B3950:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3956;
    D.Enter(30,D.Frame^);
    Exit;
  B3956:
    v1 := D.Words[D.Global(33)];
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.Step(3940); goto B3940 end else begin D.Step(3961); goto B3961 end;
  B3961:
    PC := 3963;
    D.Enter(40,D.Frame^);
    Exit;
  B3963:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine60;
  label B3964, B3972, B3978, B3983, B3985, B3986, B3994, B4000, B4005, B4007, B4008, B4016, B4022, B4027, B4029, B4030, B4037;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3964: goto B3964;
      3972: goto B3972;
      3978: goto B3978;
      3983: goto B3983;
      3985: goto B3985;
      3986: goto B3986;
      3994: goto B3994;
      4000: goto B4000;
      4005: goto B4005;
      4007: goto B4007;
      4008: goto B4008;
      4016: goto B4016;
      4022: goto B4022;
      4027: goto B4027;
      4029: goto B4029;
      4030: goto B4030;
      4037: goto B4037;
    else D.Trap('invalid continuation') end;
  B3964:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 257);
    if v2=0 then begin D.Step(3986); goto B3986 end else begin D.Step(3972); goto B3972 end;
  B3972:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3978;
    D.Enter(30,D.Frame^);
    Exit;
  B3978:
    v1 := D.Words[D.Global(34)];
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.Step(3986); goto B3986 end else begin D.Step(3983); goto B3983 end;
  B3983:
    PC := 3985;
    D.Enter(59,D.Frame^);
    Exit;
  B3985:
    D.ReturnFrame();
    Exit;
  B3986:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 257);
    if v2=0 then begin D.Step(4008); goto B4008 end else begin D.Step(3994); goto B3994 end;
  B3994:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 4000;
    D.Enter(30,D.Frame^);
    Exit;
  B4000:
    v1 := D.Words[D.Global(37)];
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.Step(4008); goto B4008 end else begin D.Step(4005); goto B4005 end;
  B4005:
    PC := 4007;
    D.Enter(58,D.Frame^);
    Exit;
  B4007:
    D.ReturnFrame();
    Exit;
  B4008:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 257);
    if v2=0 then begin D.Step(4030); goto B4030 end else begin D.Step(4016); goto B4016 end;
  B4016:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 4022;
    D.Enter(30,D.Frame^);
    Exit;
  B4022:
    v1 := D.Words[D.Global(35)];
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    if v3=0 then begin D.Step(4030); goto B4030 end else begin D.Step(4027); goto B4027 end;
  B4027:
    PC := 4029;
    D.Enter(51,D.Frame^);
    Exit;
  B4029:
    D.ReturnFrame();
    Exit;
  B4030:
    v1 := D.Pool()+501;
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 4037;
    D.Enter(17,D.Frame^);
    Exit;
  B4037:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine61;
  label B4038, B4040, B4048, B4050, B4058, B4060, B4062;
  var v1, v2: LongInt;
  begin
    case PC of
      4038: goto B4038;
      4040: goto B4040;
      4048: goto B4048;
      4050: goto B4050;
      4058: goto B4058;
      4060: goto B4060;
      4062: goto B4062;
    else D.Trap('invalid continuation') end;
  B4038:
    PC := 4040;
    D.Enter(40,D.Frame^);
    Exit;
  B4040:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 260);
    if v2=0 then begin D.Step(4062); goto B4062 end else begin D.Step(4048); goto B4048 end;
  B4048:
    PC := 4050;
    D.Enter(60,D.Frame^);
    Exit;
  B4050:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 263);
    if v2=0 then begin D.Step(4040); goto B4040 end else begin D.Step(4058); goto B4058 end;
  B4058:
    PC := 4060;
    D.Enter(40,D.Frame^);
    Exit;
  B4060:
    begin D.Step(4040); goto B4040 end;
  B4062:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine63;
  label B4063, B4074, B4088, B4093, B4098, B4114, B4124, B4134, B4136, B4146;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4063: goto B4063;
      4074: goto B4074;
      4088: goto B4088;
      4093: goto B4093;
      4098: goto B4098;
      4114: goto B4114;
      4124: goto B4124;
      4134: goto B4134;
      4136: goto B4136;
      4146: goto B4146;
    else D.Trap('invalid continuation') end;
  B4063:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 4074;
    D.Enter(31,D.Frame^);
    Exit;
  B4074:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+507;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Store(v5);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 4088;
    D.Invoke(D.Target(1),5);
    Exit;
  B4088:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(4093); goto B4093 end;
  B4093:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4136); goto B4136 end else begin D.Step(4098); goto B4098 end;
  B4098:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Pool()+508;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Store(v6);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 4114;
    D.Invoke(D.Target(1),5);
    Exit;
  B4114:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(4093); goto B4093 end else begin D.Step(4124); goto B4124 end;
  B4124:
    v1 := D.Pool()+510;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4134;
    D.Invoke(D.Target(1),5);
    Exit;
  B4134:
    begin D.Step(4093); goto B4093 end;
  B4136:
    v1 := D.Pool()+511;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4146;
    D.Invoke(D.Target(1),5);
    Exit;
  B4146:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine62;
  label B4147, B4157, B4158, B4169, B4172, B4177, B4180, B4185;
  var v1, v2: LongInt;
  begin
    case PC of
      4147: goto B4147;
      4157: goto B4157;
      4158: goto B4158;
      4169: goto B4169;
      4172: goto B4172;
      4177: goto B4177;
      4180: goto B4180;
      4185: goto B4185;
    else D.Trap('invalid continuation') end;
  B4147:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(31)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4158); goto B4158 end else begin D.Step(4157); goto B4157 end;
  B4157:
    D.ReturnFrame();
    Exit;
  B4158:
    v1 := D.Pool()+512;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4169;
    D.Invoke(D.Target(1),5);
    Exit;
  B4169:
    v1 := D.Words[D.Global(31)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(4172); goto B4172 end;
  B4172:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4185); goto B4185 end else begin D.Step(4177); goto B4177 end;
  B4177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4180;
    D.Enter(63,D.Frame^);
    Exit;
  B4180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(4172); goto B4172 end;
  B4185:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine64;
  label B4186, B4203, B4208, B4234, B4240, B4248, B4256, B4264, B4272, B4286, B4300, B4302, B4311, B4313;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4186: goto B4186;
      4203: goto B4203;
      4208: goto B4208;
      4234: goto B4234;
      4240: goto B4240;
      4248: goto B4248;
      4256: goto B4256;
      4264: goto B4264;
      4272: goto B4272;
      4286: goto B4286;
      4300: goto B4300;
      4302: goto B4302;
      4311: goto B4311;
      4313: goto B4313;
    else D.Trap('invalid continuation') end;
  B4186:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Global(32)] := 2147483520;
    D.Words[D.Global(31)] := 2147483520;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(18)] := 0;
    PC := 4203;
    D.Enter(26,D.Frame^);
    Exit;
  B4203:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 255;
    begin D.Step(4208); goto B4208 end;
  B4208:
    v1 := D.Words[D.Global(42)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Global(43)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := -(1);
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(4208); goto B4208 end else begin D.Step(4234); goto B4234 end;
  B4234:
    v1 := D.Pool()+521;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 4240;
    D.Enter(29,D.Frame^);
    Exit;
  B4240:
    v1 := D.Argument();
    D.Words[D.Global(33)] := v1;
    v2 := D.Pool()+522;
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 4248;
    D.Enter(29,D.Frame^);
    Exit;
  B4248:
    v1 := D.Argument();
    D.Words[D.Global(34)] := v1;
    v2 := D.Pool()+524;
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 4256;
    D.Enter(29,D.Frame^);
    Exit;
  B4256:
    v1 := D.Argument();
    D.Words[D.Global(35)] := v1;
    v2 := D.Pool()+526;
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 4264;
    D.Enter(29,D.Frame^);
    Exit;
  B4264:
    v1 := D.Argument();
    D.Words[D.Global(37)] := v1;
    v2 := D.Pool()+528;
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 4272;
    D.Enter(29,D.Frame^);
    Exit;
  B4272:
    v1 := D.Argument();
    D.Words[D.Global(36)] := v1;
    v2 := D.Token(0,15);
    D.Words[D.Global(22)] := v2;
    v3 := D.Token(0,16);
    D.Words[D.Global(23)] := v3;
    PC := 4286;
    D.Enter(34,D.Frame^);
    Exit;
  B4286:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(38)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(39)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(40)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(41)] := v4;
    PC := 4300;
    D.Enter(61,D.Frame^);
    Exit;
  B4300:
    PC := 4302;
    D.Enter(62,D.Frame^);
    Exit;
  B4302:
    v1 := D.Global(13);
    v2 := D.Global(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 4311;
    D.Invoke(D.Target(7),3);
    Exit;
  B4311:
    PC := 4313;
    D.Enter(27,D.Frame^);
    Exit;
  B4313:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine65;
  label B4314, B4325, B4327, B4333, B4344, B4360, B4362, B4368, B4370, B4394, B4396, B4405, B4409, B4415, B4425;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4314: goto B4314;
      4325: goto B4325;
      4327: goto B4327;
      4333: goto B4333;
      4344: goto B4344;
      4360: goto B4360;
      4362: goto B4362;
      4368: goto B4368;
      4370: goto B4370;
      4394: goto B4394;
      4396: goto B4396;
      4405: goto B4405;
      4409: goto B4409;
      4415: goto B4415;
      4425: goto B4425;
    else D.Trap('invalid continuation') end;
  B4314:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Global(45)] := 0;
    v1 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 4325;
    D.Enter(13,D.Frame^);
    Exit;
  B4325:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4333); goto B4333 end else begin D.Step(4327); goto B4327 end;
  B4327:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4333;
    D.Enter(64,D.Frame^);
    Exit;
  B4333:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4405); goto B4405 end else begin D.Step(4344); goto B4344 end;
  B4344:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(4),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4360;
    D.Enter(13,D.Frame^);
    Exit;
  B4360:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4370); goto B4370 end else begin D.Step(4362); goto B4362 end;
  B4362:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4368;
    D.Enter(64,D.Frame^);
    Exit;
  B4368:
    begin D.Step(4396); goto B4396 end;
  B4370:
    v1 := D.Pool()+529;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.ExternalWord(D.Target(4),3);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v4));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4394;
    D.Invoke(D.Target(1),5);
    Exit;
  B4394:
    D.Release(1);
    begin D.Step(4396); goto B4396 end;
  B4396:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4344); goto B4344 end else begin D.Step(4405); goto B4405 end;
  B4405:
    v1 := D.Words[D.Global(45)];
    if v1=0 then begin D.Step(4425); goto B4425 end else begin D.Step(4409); goto B4409 end;
  B4409:
    v1 := D.Pool()+536;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 4415;
    D.Enter(55,D.Frame^);
    Exit;
  B4415:
    v1 := D.Pool()+540;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4425;
    D.Invoke(D.Target(1),5);
    Exit;
  B4425:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine66;
  label B4426, B4437;
  var v1, v2: LongInt;
  begin
    case PC of
      4426: goto B4426;
      4437: goto B4437;
    else D.Trap('invalid continuation') end;
  B4426:
    v1 := D.Pool()+541;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(140);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4437;
    D.Invoke(D.Target(1),5);
    Exit;
  B4437:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4438, B4441, B4628, B4649, B4661, B4670, B4672, B4674, B4677, B4684, B4686, B4689, B4691, B4701, B4705, B4727, B4734, B4746, B4748, B4758, B4762, B4764, B4786, B4793, B4805;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64: LongInt;
  begin
    case PC of
      4438: goto B4438;
      4441: goto B4441;
      4628: goto B4628;
      4649: goto B4649;
      4661: goto B4661;
      4670: goto B4670;
      4672: goto B4672;
      4674: goto B4674;
      4677: goto B4677;
      4684: goto B4684;
      4686: goto B4686;
      4689: goto B4689;
      4691: goto B4691;
      4701: goto B4701;
      4705: goto B4705;
      4727: goto B4727;
      4734: goto B4734;
      4746: goto B4746;
      4748: goto B4748;
      4758: goto B4758;
      4762: goto B4762;
      4764: goto B4764;
      4786: goto B4786;
      4793: goto B4793;
      4805: goto B4805;
    else D.Trap('invalid continuation') end;
  B4438:
    PC := 4441;
    D.Invoke(D.Target(1),39);
    Exit;
  B4441:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Global(2)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Pool()+161;
    D.ForwardWords(v4,v5,2);
    v6 := D.Words[D.Global(5)];
    v7 := LongInt(Int64(v6) + (3));
    v8 := D.Pool()+163;
    D.ForwardWords(v7,v8,3);
    v9 := D.Words[D.Global(5)];
    v10 := LongInt(Int64(v9) + (6));
    v11 := D.Pool()+166;
    D.ForwardWords(v10,v11,2);
    v12 := D.Words[D.Global(5)];
    v13 := LongInt(Int64(v12) + (9));
    v14 := D.Pool()+168;
    D.ForwardWords(v13,v14,2);
    v15 := D.Words[D.Global(5)];
    v16 := LongInt(Int64(v15) + (12));
    v17 := D.Pool()+170;
    v18 := D.Words[D.Check(Int64(v17)+0)];
    D.Words[D.Check(Int64(v16)+0)] := v18;
    v19 := D.Words[D.Global(5)];
    v20 := LongInt(Int64(v19) + (15));
    v21 := D.Pool()+171;
    D.ForwardWords(v20,v21,2);
    v22 := D.Words[D.Global(5)];
    v23 := D.Check(Int64(v22)+18);
    v24 := D.Pool()+173;
    D.ForwardWords(v23,v24,2);
    v25 := D.Words[D.Global(5)];
    v26 := D.Check(Int64(v25)+21);
    v27 := D.Pool()+175;
    D.ForwardWords(v26,v27,2);
    v28 := D.Words[D.Global(5)];
    v29 := D.Check(Int64(v28)+24);
    v30 := D.Pool()+177;
    D.ForwardWords(v29,v30,3);
    v31 := D.Words[D.Global(5)];
    v32 := D.Check(Int64(v31)+27);
    v33 := D.Pool()+180;
    D.ForwardWords(v32,v33,2);
    v34 := D.Words[D.Global(5)];
    v35 := D.Check(Int64(v34)+30);
    v36 := D.Pool()+182;
    D.ForwardWords(v35,v36,3);
    v37 := D.Words[D.Global(5)];
    v38 := D.Check(Int64(v37)+33);
    v39 := D.Pool()+185;
    D.ForwardWords(v38,v39,3);
    v40 := D.Words[D.Global(6)];
    v41 := D.Pool()+188;
    D.ForwardWords(v40,v41,2);
    v42 := D.Words[D.Global(6)];
    v43 := LongInt(Int64(v42) + (3));
    v44 := D.Pool()+190;
    D.ForwardWords(v43,v44,2);
    v45 := D.Words[D.Global(6)];
    v46 := LongInt(Int64(v45) + (6));
    v47 := D.Pool()+192;
    D.ForwardWords(v46,v47,3);
    v48 := D.Words[D.Global(6)];
    v49 := LongInt(Int64(v48) + (9));
    v50 := D.Pool()+195;
    D.ForwardWords(v49,v50,3);
    v51 := D.Words[D.Global(6)];
    v52 := LongInt(Int64(v51) + (12));
    v53 := D.Pool()+198;
    D.ForwardWords(v52,v53,2);
    v54 := D.Words[D.Global(6)];
    v55 := LongInt(Int64(v54) + (15));
    v56 := D.Pool()+200;
    D.ForwardWords(v55,v56,3);
    v57 := D.Words[D.Global(6)];
    v58 := D.Check(Int64(v57)+18);
    v59 := D.Pool()+203;
    D.ForwardWords(v58,v59,2);
    D.Words[D.Global(13)] := 2147483520;
    v60 := -(1);
    D.Words[D.Global(14)] := v60;
    v61 := D.Token(0,24);
    D.Words[D.Global(22)] := v61;
    v62 := D.Token(0,23);
    D.Words[D.Global(24)] := v62;
    v63 := D.Token(0,25);
    D.Words[D.Global(25)] := v63;
    v64 := D.Token(1,5);
    D.Words[D.Global(23)] := v64;
    D.Words[D.Global(29)] := 0;
    D.Words[D.Global(30)] := 255;
    begin D.Step(4628); goto B4628 end;
  B4628:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(29)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Global(29)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(29)] := v4;
    v5 := D.Words[D.Global(30)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(4628); goto B4628 end else begin D.Step(4649); goto B4649 end;
  B4649:
    D.Words[D.Global(31)] := 2147483520;
    D.Words[D.Global(32)] := 2147483520;
    D.Words[D.Global(44)] := 2147483520;
    PC := 4661;
    D.Invoke(D.Target(10),1);
    Exit;
  B4661:
    v1 := D.Argument();
    D.Words[D.Global(46)] := v1;
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 4670;
    D.Invoke(D.Target(4),3);
    Exit;
  B4670:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4677); goto B4677 end else begin D.Step(4672); goto B4672 end;
  B4672:
    PC := 4674;
    D.Enter(66,D.Frame^);
    Exit;
  B4674:
    D.Finished^ := True;
    Exit;
  B4677:
    D.ResultWord(45);
    D.ResultWord(100);
    PC := 4684;
    D.Invoke(D.Target(4),3);
    Exit;
  B4684:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4764); goto B4764 end else begin D.Step(4686); goto B4686 end;
  B4686:
    v1 := D.Global(46);
    D.ResultWord(v1);
    PC := 4689;
    D.Enter(4,D.Frame^);
    Exit;
  B4689:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4748); goto B4748 end else begin D.Step(4691); goto B4691 end;
  B4691:
    v1 := D.Pool()+577;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4701;
    D.Invoke(D.Target(1),5);
    Exit;
  B4701:
    D.ResultWord(0);
    PC := 4705;
    D.Invoke(D.Target(1),13);
    Exit;
  B4705:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(46)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(47);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(48);
    v5 := D.Global(49);
    v6 := D.Global(50);
    v7 := D.Global(51);
    v8 := D.Global(52);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4727;
    D.Invoke(D.Target(10),9);
    Exit;
  B4727:
    D.Release(2);
    v1 := D.Words[D.Global(46)];
    D.ResultWord(v1);
    PC := 4734;
    D.Invoke(D.Target(10),10);
    Exit;
  B4734:
    v1 := D.Argument();
    D.Words[D.Global(50)] := v1;
    v2 := D.Words[D.Global(49)];
    v3 := D.Words[D.Global(48)];
    v4 := D.Words[D.Global(47)];
    v5 := D.Words[D.Global(50)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4746;
    D.Enter(65,D.Frame^);
    Exit;
  B4746:
    begin D.Step(4686); goto B4686 end;
  B4748:
    v1 := D.Pool()+578;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4758;
    D.Invoke(D.Target(1),5);
    Exit;
  B4758:
    D.ResultWord(0);
    PC := 4762;
    D.Invoke(D.Target(1),13);
    Exit;
  B4762:
    begin D.Step(4805); goto B4805 end;
  B4764:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(46)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Global(47);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Global(48);
    v5 := D.Global(49);
    v6 := D.Global(50);
    v7 := D.Global(51);
    v8 := D.Global(52);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4786;
    D.Invoke(D.Target(10),9);
    Exit;
  B4786:
    D.Release(2);
    v1 := D.Words[D.Global(46)];
    D.ResultWord(v1);
    PC := 4793;
    D.Invoke(D.Target(10),10);
    Exit;
  B4793:
    v1 := D.Argument();
    D.Words[D.Global(50)] := v1;
    v2 := D.Words[D.Global(49)];
    v3 := D.Words[D.Global(48)];
    v4 := D.Words[D.Global(47)];
    v5 := D.Words[D.Global(50)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4805;
    D.Enter(65,D.Frame^);
    Exit;
  B4805:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    268..358: Routine1;
    361..393: Routine2;
    394..399: Routine3;
    400..461: Routine5;
    464..496: Routine6;
    497..509: Routine7;
    510..532: Routine9;
    533..697: Routine8;
    707..821: Routine10;
    822..945: Routine4;
    953..962: Routine11;
    965..1015: Routine12;
    1016..1125: Routine13;
    1127..1153: Routine14;
    1154..1196: Routine15;
    1198..1214: Routine17;
    1217..1309: Routine18;
    1311..1336: Routine19;
    1340..1345: Routine20;
    1349..1360: Routine21;
    1361..1372: Routine22;
    1373..1373: Routine23;
    1375..1375: Routine24;
    1378..1389: Routine25;
    1390..1414: Routine26;
    1415..1451: Routine27;
    1452..1452: Routine28;
    1462..1543: Routine29;
    1547..1601: Routine30;
    1605..1619: Routine31;
    1627..1648: Routine32;
    1649..1653: Routine33;
    1656..1658: Routine34;
    1659..1670: Routine35;
    1671..1683: Routine36;
    1696..1719: Routine37;
    1725..1781: Routine38;
    1787..1946: Routine39;
    1947..2161: Routine40;
    2162..2225: Routine16;
    2226..2275: Routine41;
    2279..2329: Routine42;
    2333..2418: Routine43;
    2419..2419: Routine45;
    2430..2587: Routine44;
    2590..2825: Routine46;
    2826..2968: Routine47;
    2969..2994: Routine48;
    2995..3051: Routine49;
    3052..3145: Routine50;
    3146..3189: Routine51;
    3190..3216: Routine52;
    3227..3279: Routine53;
    3280..3448: Routine54;
    3449..3511: Routine55;
    3514..3580: Routine57;
    3581..3705: Routine56;
    3706..3824: Routine58;
    3825..3963: Routine59;
    3964..4037: Routine60;
    4038..4062: Routine61;
    4063..4146: Routine63;
    4147..4185: Routine62;
    4186..4313: Routine64;
    4314..4425: Routine65;
    4426..4437: Routine66;
    4438..4805: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot207_inConst;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/inConst.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init207(var Image: TCodeModule);
procedure Run207(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init207(var Image: TCodeModule);
  const DataBytes: array[0..2531] of Byte = (
    105,110,67,111,110,115,116,0,101,114,114,111,114,32,105,110,32,99,111,109,112,105,108,101,114,0,0,0,109,117,115,116,
    32,98,101,32,99,111,110,115,116,97,110,116,0,0,0,0,77,73,78,58,32,105,108,108,101,103,97,108,32,116,121,112,
    101,0,0,0,16,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,81,2,0,0,41,2,0,0,
    96,2,0,0,51,2,0,0,66,2,0,0,45,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,
    101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,
    101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,
    101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,
    101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,
    101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,
    101,2,0,0,101,2,0,0,101,2,0,0,101,2,0,0,21,2,0,0,26,2,0,0,101,2,0,0,101,2,0,0,
    101,2,0,0,31,2,0,0,36,2,0,0,77,65,88,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,0,
    148,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,184,2,0,0,173,2,0,0,229,2,0,0,
    199,2,0,0,214,2,0,0,177,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,
    235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,
    235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,
    235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,
    235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,
    235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,
    235,2,0,0,235,2,0,0,235,2,0,0,153,2,0,0,158,2,0,0,235,2,0,0,235,2,0,0,235,2,0,0,
    163,2,0,0,168,2,0,0,119,4,0,0,169,4,0,0,109,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,
    169,4,0,0,20,4,0,0,65,4,0,0,69,4,0,0,35,4,0,0,50,4,0,0,73,4,0,0,81,4,0,0,
    140,4,0,0,132,4,0,0,89,4,0,0,97,4,0,0,101,4,0,0,124,4,0,0,136,4,0,0,93,4,0,0,
    105,4,0,0,128,4,0,0,77,4,0,0,85,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,
    169,4,0,0,169,4,0,0,159,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,
    164,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,
    169,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,
    169,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,149,4,0,0,
    144,4,0,0,169,4,0,0,169,4,0,0,169,4,0,0,154,4,0,0,114,4,0,0,108,111,99,97,108,32,118,97,
    114,105,97,98,108,101,32,119,105,116,104,32,115,105,122,101,32,62,32,48,70,70,70,70,104,32,105,115,32,110,111,116,
    32,97,108,108,111,119,101,100,0,0,0,0,109,117,115,116,32,98,101,32,99,111,110,115,116,97,110,116,0,0,0,0,
    72,73,71,72,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,144,11,0,0,159,11,0,0,159,11,0,0,
    159,11,0,0,159,11,0,0,151,11,0,0,203,11,0,0,218,11,0,0,218,11,0,0,218,11,0,0,218,11,0,0,
    210,11,0,0,72,73,71,72,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,9,12,0,0,34,12,0,0,
    34,12,0,0,34,12,0,0,34,12,0,0,21,12,0,0,87,12,0,0,95,12,0,0,140,12,0,0,149,12,0,0,
    196,12,0,0,206,12,0,0,19,13,0,0,19,13,0,0,170,13,0,0,104,13,0,0,117,13,0,0,128,13,0,0,
    164,13,0,0,139,13,0,0,164,13,0,0,151,13,0,0,32,13,0,0,43,13,0,0,54,13,0,0,65,13,0,0,
    76,13,0,0,87,13,0,0,91,15,0,0,91,15,0,0,61,17,0,0,73,16,0,0,179,16,0,0,192,16,0,0,
    216,16,0,0,240,16,0,0,8,17,0,0,55,17,0,0,55,17,0,0,55,17,0,0,32,17,0,0,43,17,0,0,
    86,16,0,0,97,16,0,0,108,16,0,0,119,16,0,0,174,16,0,0,174,16,0,0,174,16,0,0,130,16,0,0,
    151,16,0,0,104,15,0,0,129,15,0,0,154,15,0,0,179,15,0,0,204,15,0,0,229,15,0,0,254,15,0,0,
    23,16,0,0,45,16,0,0,82,14,0,0,82,14,0,0,20,15,0,0,152,14,0,0,189,14,0,0,33,15,0,0,
    202,14,0,0,209,14,0,0,15,15,0,0,15,15,0,0,15,15,0,0,15,15,0,0,15,15,0,0,15,15,0,0,
    15,15,0,0,15,15,0,0,15,15,0,0,15,15,0,0,15,15,0,0,248,14,0,0,165,14,0,0,172,14,0,0,
    95,14,0,0,102,14,0,0,147,14,0,0,147,14,0,0,147,14,0,0,147,14,0,0,147,14,0,0,147,14,0,0,
    147,14,0,0,147,14,0,0,147,14,0,0,147,14,0,0,124,14,0,0,105,110,100,101,120,32,99,104,101,99,107,32,
    101,114,114,111,114,0,0,0,105,110,100,101,120,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,105,110,100,101,
    120,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,109,117,115,116,32,98,101,32,99,111,110,115,116,97,110,116,
    0,0,0,0,57,20,0,0,111,20,0,0,92,20,0,0,91,20,0,0,111,20,0,0,74,20,0,0,93,20,0,0,
    138,19,0,0,251,19,0,0,154,19,0,0,251,19,0,0,170,19,0,0,186,19,0,0,202,19,0,0,218,19,0,0,
    234,19,0,0,114,97,110,103,101,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,202,21,0,0,211,22,0,0,
    211,22,0,0,193,22,0,0,200,22,0,0,200,22,0,0,200,22,0,0,200,22,0,0,200,22,0,0,200,22,0,0,
    200,22,0,0,200,22,0,0,200,22,0,0,200,22,0,0,200,22,0,0,200,22,0,0,200,22,0,0,200,22,0,0,
    200,22,0,0,200,22,0,0,200,22,0,0,200,22,0,0,200,22,0,0,200,22,0,0,200,22,0,0,200,22,0,0,
    200,22,0,0,200,22,0,0,200,22,0,0,167,21,0,0,182,21,0,0,192,21,0,0,187,21,0,0,211,21,0,0,
    216,21,0,0,221,21,0,0,197,21,0,0,226,21,0,0,239,21,0,0,252,21,0,0,2,22,0,0,7,22,0,0,
    12,22,0,0,17,22,0,0,22,22,0,0,27,22,0,0,32,22,0,0,37,22,0,0,42,22,0,0,47,22,0,0,
    52,22,0,0,57,22,0,0,62,22,0,0,67,22,0,0,72,22,0,0,77,22,0,0,82,22,0,0,87,22,0,0,
    92,22,0,0,97,22,0,0,102,22,0,0,117,22,0,0,122,22,0,0,133,22,0,0,107,22,0,0,112,22,0,0,
    139,22,0,0,144,22,0,0,150,22,0,0,200,22,0,0,200,22,0,0,200,22,0,0,200,22,0,0,200,22,0,0,
    155,22,0,0,109,117,115,116,32,98,101,32,118,97,114,105,97,98,108,101,0,0,0,0,105,108,108,101,103,97,108,32,
    116,121,112,101,0,0,0,0,115,111,109,101,116,104,105,110,103,32,119,114,111,110,103,0,64,26,0,0,135,26,0,0,
    69,26,0,0,73,26,0,0,78,26,0,0,135,26,0,0,135,26,0,0,83,26,0,0,88,26,0,0,135,26,0,0,
    135,26,0,0,93,26,0,0,98,26,0,0,135,26,0,0,124,26,0,0,124,26,0,0,103,26,0,0,108,26,0,0,
    135,26,0,0,124,26,0,0,113,26,0,0,135,26,0,0,118,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,
    124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,
    124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,
    124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,
    124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,
    124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,124,26,0,0,75,24,0,0,
    94,24,0,0,135,24,0,0,140,24,0,0,159,24,0,0,170,24,0,0,124,26,0,0,209,24,0,0,58,25,0,0,
    63,25,0,0,135,26,0,0,68,25,0,0,85,25,0,0,96,25,0,0,135,26,0,0,135,26,0,0,107,25,0,0,
    126,25,0,0,144,25,0,0,191,25,0,0,209,25,0,0,222,25,0,0,5,26,0,0,32,26,0,0,188,26,0,0,
    136,26,0,0,232,0,0,0,4,1,0,0,22,1,0,0,240,3,0,0,236,1,0,0,112,2,0,0,132,3,0,0,
    246,2,0,0,52,3,0,0,12,3,0,0,144,3,0,0,189,3,0,0,174,4,0,0,141,21,0,0,22,5,0,0,
    28,6,0,0,109,6,0,0,143,7,0,0,183,6,0,0,51,7,0,0,255,6,0,0,155,7,0,0,201,8,0,0,
    5,9,0,0,130,9,0,0,28,9,0,0,7,10,0,0,203,9,0,0,138,10,0,0,229,10,0,0,10,11,0,0,
    42,11,0,0,77,11,0,0,106,11,0,0,176,11,0,0,227,11,0,0,55,12,0,0,108,12,0,0,164,12,0,0,
    222,12,0,0,175,13,0,0,12,14,0,0,66,17,0,0,104,17,0,0,126,17,0,0,108,18,0,0,17,19,0,0,
    75,19,0,0,15,21,0,0,38,21,0,0,99,21,0,0,120,21,0,0,47,24,0,0,212,22,0,0,83,23,0,0,
    213,23,0,0);

  begin with Image do begin
    Name := 'inConst'; Path := Name+'.pas';
    Pool := 575; Procs := 58; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 12; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 233;
    Imports[1].Target := 216;
    Imports[2].Target := 234;
    Imports[3].Target := 231;
    Imports[4].Target := 226;
    Imports[5].Target := 227;
  end end;

procedure Run207(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B232, B242, B245, B257;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      232: goto B232;
      242: goto B242;
      245: goto B245;
      257: goto B257;
    else D.Trap('invalid continuation') end;
  B232:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(245); goto B245 end else begin D.Step(242); goto B242 end;
  B242:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(2)] := v2;
    begin D.Step(245); goto B245 end;
  B245:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(1),10);
    D.Store(v6);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 257;
    D.IndirectCall();
    Exit;
  B257:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B260, B267, B277;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      260: goto B260;
      267: goto B267;
      277: goto B277;
    else D.Trap('invalid continuation') end;
  B260:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(277); goto B277 end else begin D.Step(267); goto B267 end;
  B267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 277;
    D.Enter(2,D.Frame^);
    Exit;
  B277:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B278, B287, B290, B293, B298, B301, B330, B334, B363, B367, B370, B431, B490;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      278: goto B278;
      287: goto B287;
      290: goto B290;
      293: goto B293;
      298: goto B298;
      301: goto B301;
      330: goto B330;
      334: goto B334;
      363: goto B363;
      367: goto B367;
      370: goto B370;
      431: goto B431;
      490: goto B490;
    else D.Trap('invalid continuation') end;
  B278:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(290); goto B290 end else begin D.Step(287); goto B287 end;
  B287:
    D.Trap('TRAP 72');
    Exit;
  B290:
    PC := 293;
    D.Invoke(D.Target(5),1);
    Exit;
  B293:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(367); goto B367 end else begin D.Step(298); goto B298 end;
  B298:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(334); goto B334 end else begin D.Step(301); goto B301 end;
  B301:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(5),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(Int64(v5)+0)] := 10;
    v6 := D.ExternalWord(D.Target(5),9);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.ExternalWord(D.Target(5),10);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Cardinal(v7) shl (2 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    D.ResultWord(v10);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    PC := 330;
    D.Invoke(D.Target(5),4);
    Exit;
  B330:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    begin D.Step(490); goto B490 end;
  B334:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(5),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(Int64(v5)+0)] := 5;
    v6 := D.ExternalWord(D.Target(5),9);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.ExternalWord(D.Target(5),10);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Cardinal(v7) shl (2 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    D.ResultWord(v10);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    PC := 363;
    D.Invoke(D.Target(5),4);
    Exit;
  B363:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    begin D.Step(490); goto B490 end;
  B367:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(431); goto B431 end else begin D.Step(370); goto B370 end;
  B370:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(5),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.ExternalWord(D.Target(5),9);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.ExternalWord(D.Target(5),10);
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := LongInt(Cardinal(v8) shl (2 and 31));
    v11 := LongInt(Int64(v7) + (v10));
    D.Words[D.Check(Int64(v11)+0)] := 11;
    v12 := D.ExternalWord(D.Target(5),11);
    v13 := D.Words[D.Global(3)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := D.ExternalWord(D.Target(5),12);
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := D.Check(Int64(v12)+Int64(v15)*7);
    D.Words[D.Check(D.Frame^+7)] := v17;
    v18 := LongInt(Int64(v17) + (4));
    v19 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v18)],v19);
    v20 := D.ExternalWord(D.Target(5),9);
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.ExternalWord(D.Target(5),10);
    if (v21<0) or (v21>v22) then D.Trap('range');
    v23 := LongInt(Cardinal(v21) shl (2 and 31));
    v24 := LongInt(Int64(v20) + (v23));
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Words[D.Check(Int64(v25)+4)];
    v27 := -(v26);
    D.Words[D.Check(Int64(v24)+1)] := v27;
    begin D.Step(490); goto B490 end;
  B431:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(5),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.ExternalWord(D.Target(5),9);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.ExternalWord(D.Target(5),10);
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := LongInt(Cardinal(v8) shl (2 and 31));
    v11 := LongInt(Int64(v7) + (v10));
    D.Words[D.Check(Int64(v11)+0)] := 7;
    v12 := D.ExternalWord(D.Target(5),11);
    v13 := D.Words[D.Global(3)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := D.ExternalWord(D.Target(5),12);
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := D.Check(Int64(v12)+Int64(v15)*7);
    D.Words[D.Check(D.Frame^+7)] := v17;
    v18 := LongInt(Int64(v17) + (4));
    v19 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v18)],v19);
    v20 := D.ExternalWord(D.Target(5),9);
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := D.ExternalWord(D.Target(5),10);
    if (v21<0) or (v21>v22) then D.Trap('range');
    v23 := LongInt(Cardinal(v21) shl (2 and 31));
    v24 := LongInt(Int64(v20) + (v23));
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Words[D.Check(Int64(v25)+4)];
    v27 := -(v26);
    D.Words[D.Check(Int64(v24)+2)] := v27;
    begin D.Step(490); goto B490 end;
  B490:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B492, B505, B515, B525, B528, B532, B533, B537, B538, B542, B543, B547, B548, B552, B553, B557, B563, B578, B593, B608, B612, B613, B623;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      492: goto B492;
      505: goto B505;
      515: goto B515;
      525: goto B525;
      528: goto B528;
      532: goto B532;
      533: goto B533;
      537: goto B537;
      538: goto B538;
      542: goto B542;
      543: goto B543;
      547: goto B547;
      548: goto B548;
      552: goto B552;
      553: goto B553;
      557: goto B557;
      563: goto B563;
      578: goto B578;
      593: goto B593;
      608: goto B608;
      612: goto B612;
      613: goto B613;
      623: goto B623;
    else D.Trap('invalid continuation') end;
  B492:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+17;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(515); goto B515 end else begin D.Step(505); goto B505 end;
  B505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 515;
    D.Enter(2,D.Frame^);
    Exit;
  B515:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(612); goto B612 end else begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B528:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 532;
    D.Enter(6,D.Frame^);
    Exit;
  B532:
    D.ReturnFrame();
    Exit;
  B533:
    v1 := D.Words[D.Check(D.Frame^+5)];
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
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 542;
    D.Enter(6,D.Frame^);
    Exit;
  B542:
    D.ReturnFrame();
    Exit;
  B543:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 547;
    D.Enter(6,D.Frame^);
    Exit;
  B547:
    D.ReturnFrame();
    Exit;
  B548:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 552;
    D.Enter(6,D.Frame^);
    Exit;
  B552:
    D.ReturnFrame();
    Exit;
  B553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B557:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B563:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),19);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B578:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),19);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B593:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),19);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B608:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B612:
    v1 := D.Argument();
    begin D.Step(613); goto B613 end;
  B613:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 623;
    D.Enter(2,D.Frame^);
    Exit;
  B623:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B624, B637, B647, B657, B660, B664, B665, B669, B670, B674, B675, B679, B680, B684, B685, B689, B696, B711, B726, B741, B746, B747, B757;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      624: goto B624;
      637: goto B637;
      647: goto B647;
      657: goto B657;
      660: goto B660;
      664: goto B664;
      665: goto B665;
      669: goto B669;
      670: goto B670;
      674: goto B674;
      675: goto B675;
      679: goto B679;
      680: goto B680;
      684: goto B684;
      685: goto B685;
      689: goto B689;
      696: goto B696;
      711: goto B711;
      726: goto B726;
      741: goto B741;
      746: goto B746;
      747: goto B747;
      757: goto B757;
    else D.Trap('invalid continuation') end;
  B624:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+88;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(647); goto B647 end else begin D.Step(637); goto B637 end;
  B637:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 647;
    D.Enter(2,D.Frame^);
    Exit;
  B647:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(746); goto B746 end else begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B660:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 664;
    D.Enter(7,D.Frame^);
    Exit;
  B664:
    D.ReturnFrame();
    Exit;
  B665:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 669;
    D.Enter(7,D.Frame^);
    Exit;
  B669:
    D.ReturnFrame();
    Exit;
  B670:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 674;
    D.Enter(7,D.Frame^);
    Exit;
  B674:
    D.ReturnFrame();
    Exit;
  B675:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 679;
    D.Enter(7,D.Frame^);
    Exit;
  B679:
    D.ReturnFrame();
    Exit;
  B680:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 684;
    D.Enter(7,D.Frame^);
    Exit;
  B684:
    D.ReturnFrame();
    Exit;
  B685:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(2);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B696:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),19);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B711:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),19);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B726:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),19);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 255;
    D.ReturnFrame();
    Exit;
  B746:
    v1 := D.Argument();
    begin D.Step(747); goto B747 end;
  B747:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+83;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 757;
    D.Enter(2,D.Frame^);
    Exit;
  B757:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B758, B768, B771, B776;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      758: goto B758;
      768: goto B768;
      771: goto B771;
      776: goto B776;
    else D.Trap('invalid continuation') end;
  B758:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 6);
    if v5=0 then begin D.Step(771); goto B771 end else begin D.Step(768); goto B768 end;
  B768:
    D.Trap('TRAP 72');
    Exit;
  B771:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 776;
    D.Enter(5,D.Frame^);
    Exit;
  B776:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B780, B784, B789, B795, B800, B802, B809, B814, B819;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      780: goto B780;
      784: goto B784;
      789: goto B789;
      795: goto B795;
      800: goto B800;
      802: goto B802;
      809: goto B809;
      814: goto B814;
      819: goto B819;
    else D.Trap('invalid continuation') end;
  B780:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(784); goto B784 end;
  B784:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(819); goto B819 end else begin D.Step(789); goto B789 end;
  B789:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(802); goto B802 end else begin D.Step(795); goto B795 end;
  B795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 800;
    D.Enter(9,v3);
    Exit;
  B800:
    begin D.Step(814); goto B814 end;
  B802:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 77);
    if v3=0 then begin D.Step(814); goto B814 end else begin D.Step(809); goto B809 end;
  B809:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 814;
    D.Enter(10,v3);
    Exit;
  B814:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(784); goto B784 end;
  B819:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B820, B834, B840, B849, B854, B861, B867, B873, B876, B884, B890, B896, B899;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      820: goto B820;
      834: goto B834;
      840: goto B840;
      849: goto B849;
      854: goto B854;
      861: goto B861;
      867: goto B867;
      873: goto B873;
      876: goto B876;
      884: goto B884;
      890: goto B890;
      896: goto B896;
      899: goto B899;
    else D.Trap('invalid continuation') end;
  B820:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(840); goto B840 end else begin D.Step(834); goto B834 end;
  B834:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 840;
    D.Enter(9,v4);
    Exit;
  B840:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(849); goto B849 end;
  B849:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(884); goto B884 end else begin D.Step(854); goto B854 end;
  B854:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 75);
    if v3=0 then begin D.Step(867); goto B867 end else begin D.Step(861); goto B861 end;
  B861:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 867;
    D.Enter(11,v4);
    Exit;
  B867:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(876); goto B876 end else begin D.Step(873); goto B873 end;
  B873:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(876); goto B876 end;
  B876:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(849); goto B849 end;
  B884:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 890;
    D.Enter(11,v4);
    Exit;
  B890:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(899); goto B899 end else begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(899); goto B899 end;
  B899:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B900, B911;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      900: goto B900;
      911: goto B911;
    else D.Trap('invalid continuation') end;
  B900:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 911;
    D.Enter(11,D.Frame^);
    Exit;
  B911:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B912, B950;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      912: goto B912;
      950: goto B950;
    else D.Trap('invalid continuation') end;
  B912:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(5),19);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(5),20);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*10);
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.ExternalWord(D.Target(5),19);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(5),20);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := D.Check(Int64(v10)+Int64(v12)*10);
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v9) - (v15));
    v17 := LongInt(Int64(v16) + (1));
    D.Words[D.Check(Int64(v3)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+6)];
    v20 := D.Check(D.Frame^+6);
    D.ResultWord(v19);
    D.ResultWord(v20);
    PC := 950;
    D.Enter(5,D.Frame^);
    Exit;
  B950:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) * (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B957, B1004, B1007;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      957: goto B957;
      1004: goto B1004;
      1007: goto B1007;
    else D.Trap('invalid continuation') end;
  B957:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(5),19);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(5),20);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*10);
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.ExternalWord(D.Target(5),19);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(5),20);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := D.Check(Int64(v10)+Int64(v12)*10);
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v9) - (v15));
    v17 := LongInt(Int64(v16) + (1));
    D.Words[D.Check(Int64(v3)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := LongInt(Int64(v19) + (7));
    v21 := SarLongInt(v20,3 and 31);
    D.Words[D.Check(Int64(v18)+0)] := v21;
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    v24 := Ord(v23 = 3);
    if v24=0 then begin D.Step(1007); goto B1007 end else begin D.Step(1004); goto B1004 end;
  B1004:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(1007); goto B1007 end;
  B1007:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1008, B1021, B1031, B1041, B1044, B1059, B1074, B1089, B1093, B1097, B1101, B1105, B1109, B1113, B1117, B1121, B1125, B1129, B1133, B1137, B1138, B1142, B1143, B1147, B1148, B1151, B1152, B1155, B1156, B1159, B1160, B1163, B1164, B1167, B1168, B1172, B1173, B1177, B1178, B1182, B1183, B1187, B1188, B1192, B1193, B1197;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1008: goto B1008;
      1021: goto B1021;
      1031: goto B1031;
      1041: goto B1041;
      1044: goto B1044;
      1059: goto B1059;
      1074: goto B1074;
      1089: goto B1089;
      1093: goto B1093;
      1097: goto B1097;
      1101: goto B1101;
      1105: goto B1105;
      1109: goto B1109;
      1113: goto B1113;
      1117: goto B1117;
      1121: goto B1121;
      1125: goto B1125;
      1129: goto B1129;
      1133: goto B1133;
      1137: goto B1137;
      1138: goto B1138;
      1142: goto B1142;
      1143: goto B1143;
      1147: goto B1147;
      1148: goto B1148;
      1151: goto B1151;
      1152: goto B1152;
      1155: goto B1155;
      1156: goto B1156;
      1159: goto B1159;
      1160: goto B1160;
      1163: goto B1163;
      1164: goto B1164;
      1167: goto B1167;
      1168: goto B1168;
      1172: goto B1172;
      1173: goto B1173;
      1177: goto B1177;
      1178: goto B1178;
      1182: goto B1182;
      1183: goto B1183;
      1187: goto B1187;
      1188: goto B1188;
      1192: goto B1192;
      1193: goto B1193;
      1197: goto B1197;
    else D.Trap('invalid continuation') end;
  B1008:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+154;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1031); goto B1031 end else begin D.Step(1021); goto B1021 end;
  B1021:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1031;
    D.Enter(2,D.Frame^);
    Exit;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=67));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1192); goto B1192 end else begin D.Step(1041); goto B1041 end;
  B1041:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1044:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),19);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B1059:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),19);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B1074:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),19);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  B1089:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B1093:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B1101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B1105:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B1109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B1113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    D.ReturnFrame();
    Exit;
  B1133:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1137;
    D.Enter(5,D.Frame^);
    Exit;
  B1137:
    D.ReturnFrame();
    Exit;
  B1138:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1142;
    D.Enter(5,D.Frame^);
    Exit;
  B1142:
    D.ReturnFrame();
    Exit;
  B1143:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1147;
    D.Enter(5,D.Frame^);
    Exit;
  B1147:
    D.ReturnFrame();
    Exit;
  B1148:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1151;
    D.Enter(8,D.Frame^);
    Exit;
  B1151:
    D.ReturnFrame();
    Exit;
  B1152:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1155;
    D.Enter(8,D.Frame^);
    Exit;
  B1155:
    D.ReturnFrame();
    Exit;
  B1156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1159;
    D.Enter(12,D.Frame^);
    Exit;
  B1159:
    D.ReturnFrame();
    Exit;
  B1160:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1163;
    D.Enter(12,D.Frame^);
    Exit;
  B1163:
    D.ReturnFrame();
    Exit;
  B1164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1167;
    D.Enter(13,D.Frame^);
    Exit;
  B1167:
    D.ReturnFrame();
    Exit;
  B1168:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1172;
    D.Enter(5,D.Frame^);
    Exit;
  B1172:
    D.ReturnFrame();
    Exit;
  B1173:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1177;
    D.Enter(5,D.Frame^);
    Exit;
  B1177:
    D.ReturnFrame();
    Exit;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1182;
    D.Enter(5,D.Frame^);
    Exit;
  B1182:
    D.ReturnFrame();
    Exit;
  B1183:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1187;
    D.Enter(5,D.Frame^);
    Exit;
  B1187:
    D.ReturnFrame();
    Exit;
  B1188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B1192:
    v1 := D.Argument();
    begin D.Step(1193); goto B1193 end;
  B1193:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1197;
    D.Enter(5,D.Frame^);
    Exit;
  B1197:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1198, B1206, B1209, B1213, B1215, B1222, B1232, B1237, B1240, B1245, B1251;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1198: goto B1198;
      1206: goto B1206;
      1209: goto B1209;
      1213: goto B1213;
      1215: goto B1215;
      1222: goto B1222;
      1232: goto B1232;
      1237: goto B1237;
      1240: goto B1240;
      1245: goto B1245;
      1251: goto B1251;
    else D.Trap('invalid continuation') end;
  B1198:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1206;
    D.Enter(5,D.Frame^);
    Exit;
  B1206:
    v1 := D.Words[D.Global(4)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1213); goto B1213 end end else begin D.Step(1209); goto B1209 end;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 16);
    D.ResultWord(v2);
    begin D.Step(1213); goto B1213 end;
  B1213:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1240); goto B1240 end else begin D.Step(1215); goto B1215 end;
  B1215:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(1232); goto B1232 end else begin D.Step(1222); goto B1222 end;
  B1222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+222;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(48);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1232;
    D.Enter(2,D.Frame^);
    Exit;
  B1232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1237;
    D.Enter(4,D.Frame^);
    Exit;
  B1237:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  B1240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 1245;
    D.Enter(4,D.Frame^);
    Exit;
  B1245:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ResultWord(1);
    PC := 1251;
    D.Invoke(D.Target(5),5);
    Exit;
  B1251:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(5),3);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(5),4);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*3);
    v6 := D.ExternalWord(D.Target(5),9);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.ExternalWord(D.Target(5),10);
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := LongInt(Cardinal(v8) shl (2 and 31));
    v11 := LongInt(Int64(v6) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(Int64(v5)+0)] := v12;
    v13 := D.ExternalWord(D.Target(5),3);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.ExternalWord(D.Target(5),4);
    if (v14<0) or (v14>v15) then D.Trap('range');
    v16 := D.Check(Int64(v13)+Int64(v14)*3);
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v16)+1)] := v17;
    v18 := D.ExternalWord(D.Target(5),3);
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.ExternalWord(D.Target(5),4);
    if (v19<0) or (v19>v20) then D.Trap('range');
    v21 := D.Check(Int64(v18)+Int64(v19)*3);
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    D.Words[D.Check(Int64(v21)+2)] := v23;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1302, B1309, B1316, B1324, B1336, B1363, B1368, B1410, B1417, B1418, B1425, B1430, B1469, B1470, B1477, B1485, B1490, B1549, B1552, B1553, B1563;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      1302: goto B1302;
      1309: goto B1309;
      1316: goto B1316;
      1324: goto B1324;
      1336: goto B1336;
      1363: goto B1363;
      1368: goto B1368;
      1410: goto B1410;
      1417: goto B1417;
      1418: goto B1418;
      1425: goto B1425;
      1430: goto B1430;
      1469: goto B1469;
      1470: goto B1470;
      1477: goto B1477;
      1485: goto B1485;
      1490: goto B1490;
      1549: goto B1549;
      1552: goto B1552;
      1553: goto B1553;
      1563: goto B1563;
    else D.Trap('invalid continuation') end;
  B1302:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 1309;
    D.Enter(15,D.Frame^);
    Exit;
  B1309:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(1418); goto B1418 end else begin D.Step(1316); goto B1316 end;
  B1316:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    PC := 1324;
    D.Invoke(D.Target(5),4);
    Exit;
  B1324:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1363); goto B1363 end else begin D.Step(1336); goto B1336 end;
  B1336:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.ExternalWord(D.Target(5),7);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v7) + (7));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Bytes[D.ByteIndex(v11,v9)];
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(1336); goto B1336 end else begin D.Step(1363); goto B1363 end;
  B1363:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1368;
    D.Invoke(D.Target(5),1);
    Exit;
  B1368:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(5),9);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(5),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v9)+0)] := 6;
    v10 := D.ExternalWord(D.Target(5),9);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(5),10);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := LongInt(Cardinal(v12) shl (2 and 31));
    v15 := LongInt(Int64(v10) + (v14));
    v16 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v15)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := LongInt(Int64(v18) + (7));
    v20 := LongInt(Int64(v19) + (1));
    D.ResultWord(v19);
    D.ResultWord(v20);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1410;
    D.Invoke(D.Target(2),10);
    Exit;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 1417;
    D.Invoke(D.Target(2),9);
    Exit;
  B1417:
    D.ReturnFrame();
    Exit;
  B1418:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(1470); goto B1470 end else begin D.Step(1425); goto B1425 end;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1430;
    D.Invoke(D.Target(5),1);
    Exit;
  B1430:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(5),9);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(5),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v9)+0)] := 3;
    v10 := D.ExternalWord(D.Target(5),9);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(5),10);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := LongInt(Cardinal(v12) shl (2 and 31));
    v15 := LongInt(Int64(v10) + (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+4)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    D.Words[D.Check(Int64(v15)+1)] := v18;
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := LongInt(Int64(v19) + (4));
    D.ResultWord(v20);
    D.ResultWord(9);
    PC := 1469;
    D.Invoke(D.Target(2),9);
    Exit;
  B1469:
    D.ReturnFrame();
    Exit;
  B1470:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(1553); goto B1553 end else begin D.Step(1477); goto B1477 end;
  B1477:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1553); goto B1553 end else begin D.Step(1485); goto B1485 end;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1490;
    D.Invoke(D.Target(5),1);
    Exit;
  B1490:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(5),9);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(5),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v9)+0)] := 5;
    v10 := D.ExternalWord(D.Target(5),9);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(5),10);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := LongInt(Cardinal(v12) shl (2 and 31));
    v15 := LongInt(Int64(v10) + (v14));
    v16 := D.ExternalWord(D.Target(5),11);
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+4)];
    v19 := D.Words[D.Check(Int64(v18)+6)];
    v20 := D.Words[D.Check(Int64(v19)+7)];
    v21 := D.ExternalWord(D.Target(5),12);
    if (v20<0) or (v20>v21) then D.Trap('range');
    v22 := D.Check(Int64(v16)+Int64(v20)*7);
    v23 := D.Words[D.Check(Int64(v22)+1)];
    D.Words[D.Check(Int64(v15)+2)] := v23;
    v24 := D.ExternalWord(D.Target(5),11);
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := D.Words[D.Check(Int64(v25)+7)];
    v27 := D.ExternalWord(D.Target(5),12);
    if (v26<0) or (v26>v27) then D.Trap('range');
    v28 := D.Check(Int64(v24)+Int64(v26)*7);
    v29 := D.Words[D.Check(Int64(v28)+1)];
    v30 := Ord(v29 < 0);
    if v30=0 then begin D.Step(1563); goto B1563 end else begin D.Step(1549); goto B1549 end;
  B1549:
    D.Trap('TRAP 72');
    Exit;
  B1552:
    D.ReturnFrame();
    Exit;
  B1553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+235;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1563;
    D.Enter(2,D.Frame^);
    Exit;
  B1563:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1564, B1570;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      1564: goto B1564;
      1570: goto B1570;
    else D.Trap('invalid continuation') end;
  B1564:
    D.SaveValues();
    D.Reserve(1);
    PC := 1570;
    D.Invoke(D.Target(5),6);
    Exit;
  B1570:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.ExternalWord(D.Target(5),19);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.ExternalWord(D.Target(5),20);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*10);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+8)] := v6;
    v7 := D.ExternalWord(D.Target(5),19);
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.ExternalWord(D.Target(5),20);
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Check(Int64(v7)+Int64(v8)*10);
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+9)] := v11;
    v12 := D.ExternalWord(D.Target(5),19);
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.ExternalWord(D.Target(5),20);
    if (v13<0) or (v13>v14) then D.Trap('range');
    v15 := D.Check(Int64(v12)+Int64(v13)*10);
    D.Words[D.Check(Int64(v15)+0)] := 3;
    v16 := D.ExternalWord(D.Target(5),19);
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.ExternalWord(D.Target(5),20);
    if (v17<0) or (v17>v18) then D.Trap('range');
    v19 := D.Check(Int64(v16)+Int64(v17)*10);
    v20 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v19)+1)] := v20;
    v21 := D.ExternalWord(D.Target(5),19);
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := D.ExternalWord(D.Target(5),20);
    if (v22<0) or (v22>v23) then D.Trap('range');
    v24 := D.Check(Int64(v21)+Int64(v22)*10);
    D.Words[D.Check(Int64(v24)+4)] := 3;
    v25 := D.ExternalWord(D.Target(5),19);
    v26 := D.Words[D.Check(D.Frame^+9)];
    v27 := D.ExternalWord(D.Target(5),20);
    if (v26<0) or (v26>v27) then D.Trap('range');
    v28 := D.Check(Int64(v25)+Int64(v26)*10);
    v29 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v28)+5)] := v29;
    v30 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v30);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1645, B1655, B1661, B1668, B1674, B1681, B1687, B1692, B1697, B1702, B1713, B1716;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1645: goto B1645;
      1655: goto B1655;
      1661: goto B1661;
      1668: goto B1668;
      1674: goto B1674;
      1681: goto B1681;
      1687: goto B1687;
      1692: goto B1692;
      1697: goto B1697;
      1702: goto B1702;
      1713: goto B1713;
      1716: goto B1716;
    else D.Trap('invalid continuation') end;
  B1645:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 11);
    if v5=0 then begin D.Step(1661); goto B1661 end else begin D.Step(1655); goto B1655 end;
  B1655:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B1661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 12);
    if v4=0 then begin D.Step(1674); goto B1674 end else begin D.Step(1668); goto B1668 end;
  B1668:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B1674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(1687); goto B1687 end else begin D.Step(1681); goto B1681 end;
  B1681:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B1687:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1692;
    D.Enter(6,D.Frame^);
    Exit;
  B1692:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1697;
    D.Enter(7,D.Frame^);
    Exit;
  B1697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1702;
    D.Enter(5,D.Frame^);
    Exit;
  B1702:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v6);
    PC := 1713;
    D.Invoke(D.Target(5),14);
    Exit;
  B1713:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1716;
    D.Enter(17,D.Frame^);
    Exit;
  B1716:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1719, B1729, B1732, B1737, B1787;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      1719: goto B1719;
      1729: goto B1729;
      1732: goto B1732;
      1737: goto B1737;
      1787: goto B1787;
    else D.Trap('invalid continuation') end;
  B1719:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 6);
    if v5=0 then begin D.Step(1732); goto B1732 end else begin D.Step(1729); goto B1729 end;
  B1729:
    D.Trap('TRAP 72');
    Exit;
  B1732:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1737;
    D.Invoke(D.Target(5),1);
    Exit;
  B1737:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(5),9);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(5),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v9)+0)] := 4;
    v10 := D.ExternalWord(D.Target(5),9);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(5),10);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := LongInt(Cardinal(v12) shl (2 and 31));
    v15 := LongInt(Int64(v10) + (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.Words[D.Check(Int64(v15)+2)] := v17;
    v18 := D.ExternalWord(D.Target(5),9);
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(Int64(v19)+7)];
    v21 := D.ExternalWord(D.Target(5),10);
    if (v20<0) or (v20>v21) then D.Trap('range');
    v22 := LongInt(Cardinal(v20) shl (2 and 31));
    v23 := LongInt(Int64(v18) + (v22));
    D.Words[D.Check(Int64(v23)+1)] := 0;
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := D.Words[D.Check(Int64(v24)+5)];
    v26 := D.Check(D.Frame^+6);
    D.ResultWord(v25);
    D.ResultWord(v26);
    PC := 1787;
    D.Enter(5,D.Frame^);
    Exit;
  B1787:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1791, B1795, B1800, B1806, B1811, B1813, B1820, B1825, B1827, B1837, B1842;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1791: goto B1791;
      1795: goto B1795;
      1800: goto B1800;
      1806: goto B1806;
      1811: goto B1811;
      1813: goto B1813;
      1820: goto B1820;
      1825: goto B1825;
      1827: goto B1827;
      1837: goto B1837;
      1842: goto B1842;
    else D.Trap('invalid continuation') end;
  B1791:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1795); goto B1795 end;
  B1795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1842); goto B1842 end else begin D.Step(1800); goto B1800 end;
  B1800:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1813); goto B1813 end else begin D.Step(1806); goto B1806 end;
  B1806:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1811;
    D.Enter(20,v3);
    Exit;
  B1811:
    begin D.Step(1837); goto B1837 end;
  B1813:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 77);
    if v3=0 then begin D.Step(1827); goto B1827 end else begin D.Step(1820); goto B1820 end;
  B1820:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1825;
    D.Enter(21,v3);
    Exit;
  B1825:
    begin D.Step(1837); goto B1837 end;
  B1827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1837;
    D.Enter(2,D.Frame^);
    Exit;
  B1837:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1795); goto B1795 end;
  B1842:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1843, B1857, B1863, B1872, B1877, B1884, B1890, B1892, B1902, B1908, B1911, B1919, B1925, B1931, B1934;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1843: goto B1843;
      1857: goto B1857;
      1863: goto B1863;
      1872: goto B1872;
      1877: goto B1877;
      1884: goto B1884;
      1890: goto B1890;
      1892: goto B1892;
      1902: goto B1902;
      1908: goto B1908;
      1911: goto B1911;
      1919: goto B1919;
      1925: goto B1925;
      1931: goto B1931;
      1934: goto B1934;
    else D.Trap('invalid continuation') end;
  B1843:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(1863); goto B1863 end else begin D.Step(1857); goto B1857 end;
  B1857:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1863;
    D.Enter(20,v4);
    Exit;
  B1863:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(1872); goto B1872 end;
  B1872:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1919); goto B1919 end else begin D.Step(1877); goto B1877 end;
  B1877:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 75);
    if v3=0 then begin D.Step(1892); goto B1892 end else begin D.Step(1884); goto B1884 end;
  B1884:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1890;
    D.Enter(22,v4);
    Exit;
  B1890:
    begin D.Step(1902); goto B1902 end;
  B1892:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1902;
    D.Enter(2,D.Frame^);
    Exit;
  B1902:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1911); goto B1911 end else begin D.Step(1908); goto B1908 end;
  B1908:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1911); goto B1911 end;
  B1911:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1872); goto B1872 end;
  B1919:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1925;
    D.Enter(22,v4);
    Exit;
  B1925:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1934); goto B1934 end else begin D.Step(1931); goto B1931 end;
  B1931:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1934); goto B1934 end;
  B1934:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1935, B1946;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1935: goto B1935;
      1946: goto B1946;
    else D.Trap('invalid continuation') end;
  B1935:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1946;
    D.Enter(22,D.Frame^);
    Exit;
  B1946:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1947, B1961, B1966, B1972, B1977, B1982, B1984, B1990, B1995, B2002, B2008, B2015, B2022, B2029, B2034, B2038, B2040, B2074, B2077, B2111, B2116, B2121, B2126, B2160, B2194, B2226, B2248;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1947: goto B1947;
      1961: goto B1961;
      1966: goto B1966;
      1972: goto B1972;
      1977: goto B1977;
      1982: goto B1982;
      1984: goto B1984;
      1990: goto B1990;
      1995: goto B1995;
      2002: goto B2002;
      2008: goto B2008;
      2015: goto B2015;
      2022: goto B2022;
      2029: goto B2029;
      2034: goto B2034;
      2038: goto B2038;
      2040: goto B2040;
      2074: goto B2074;
      2077: goto B2077;
      2111: goto B2111;
      2116: goto B2116;
      2121: goto B2121;
      2126: goto B2126;
      2160: goto B2160;
      2194: goto B2194;
      2226: goto B2226;
      2248: goto B2248;
    else D.Trap('invalid continuation') end;
  B1947:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1961); goto B1961 end;
  B1961:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1982); goto B1982 end else begin D.Step(1966); goto B1966 end;
  B1966:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(1977); goto B1977 end else begin D.Step(1972); goto B1972 end;
  B1972:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(1977); goto B1977 end;
  B1977:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1961); goto B1961 end;
  B1982:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1984); goto B1984 end;
  B1984:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2248); goto B2248 end else begin D.Step(1990); goto B1990 end;
  B1990:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1995;
    D.Invoke(D.Target(5),1);
    Exit;
  B1995:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2002); goto B2002 end;
  B2002:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2034); goto B2034 end else begin D.Step(2008); goto B2008 end;
  B2008:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    if v3=0 then begin D.Step(2022); goto B2022 end else begin D.Step(2015); goto B2015 end;
  B2015:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(2002); goto B2002 end;
  B2022:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    if v3=0 then begin D.Step(2034); goto B2034 end else begin D.Step(2029); goto B2029 end;
  B2029:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2002); goto B2002 end;
  B2034:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2038;
    D.Invoke(D.Target(5),11);
    Exit;
  B2038:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2074); goto B2074 end else begin D.Step(2040); goto B2040 end;
  B2040:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 14;
    v7 := D.ExternalWord(D.Target(5),9);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(5),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+2)] := v13;
    v14 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v14)],8);
    begin D.Step(2226); goto B2226 end;
  B2074:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(2111); goto B2111 end else begin D.Step(2077); goto B2077 end;
  B2077:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 15;
    v7 := D.ExternalWord(D.Target(5),9);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(5),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    v14 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v14)],4);
    begin D.Step(2226); goto B2226 end;
  B2111:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2116;
    D.Enter(5,D.Frame^);
    Exit;
  B2116:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 4);
    if v2=0 then begin D.Step(2194); goto B2194 end else begin D.Step(2121); goto B2121 end;
  B2121:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 2);
    if v2=0 then begin D.Step(2160); goto B2160 end else begin D.Step(2126); goto B2126 end;
  B2126:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 12;
    v7 := D.ExternalWord(D.Target(5),9);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(5),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+2)] := v13;
    v14 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v14)],2);
    begin D.Step(2226); goto B2226 end;
  B2160:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 13;
    v7 := D.ExternalWord(D.Target(5),9);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(5),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+2)] := v13;
    v14 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v14)],4);
    begin D.Step(2226); goto B2226 end;
  B2194:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(Int64(v6)+0)] := 15;
    v7 := D.ExternalWord(D.Target(5),9);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(5),10);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v7) + (v11));
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    v14 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v14)],4);
    begin D.Step(2226); goto B2226 end;
  B2226:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Global(4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v6)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Words[D.Check(D.Frame^+5)] := v10;
    begin D.Step(1984); goto B1984 end;
  B2248:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2249, B2261;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      2249: goto B2249;
      2261: goto B2261;
    else D.Trap('invalid continuation') end;
  B2249:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.SaveValues();
    PC := 2261;
    D.Invoke(D.Target(5),2);
    Exit;
  B2261:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(5),11);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(5),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*7);
    D.Words[D.Check(D.Frame^+5)] := v8;
    D.Words[D.Check(Int64(v8)+0)] := 0;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+4)] := 0;
    v10 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v11)+3)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v14)],1);
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Global(4)];
    v17 := LongInt(Int64(v16) + (1));
    D.Words[D.Check(Int64(v15)+2)] := v17;
    v18 := D.ExternalWord(D.Target(5),13);
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+7)];
    v21 := D.ExternalWord(D.Target(5),14);
    if (v20<0) or (v20>v21) then D.Trap('range');
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(Int64(v22)+0)];
    D.Words[D.Check(Int64(v18)+(v20))] := v23;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2309, B2317, B2327;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2309: goto B2309;
      2317: goto B2317;
      2327: goto B2327;
    else D.Trap('invalid continuation') end;
  B2309:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 2);
    if v5=0 then begin D.Step(2327); goto B2327 end else begin D.Step(2317); goto B2317 end;
  B2317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2327;
    D.Enter(2,D.Frame^);
    Exit;
  B2327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2332, B2341, B2348, B2355, B2361, B2368, B2373, B2379, B2386, B2394, B2401, B2408, B2413, B2420, B2427;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2332: goto B2332;
      2341: goto B2341;
      2348: goto B2348;
      2355: goto B2355;
      2361: goto B2361;
      2368: goto B2368;
      2373: goto B2373;
      2379: goto B2379;
      2386: goto B2386;
      2394: goto B2394;
      2401: goto B2401;
      2408: goto B2408;
      2413: goto B2413;
      2420: goto B2420;
      2427: goto B2427;
    else D.Trap('invalid continuation') end;
  B2332:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2348); goto B2348 end else begin D.Step(2341); goto B2341 end;
  B2341:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 1;
    D.ReturnFrame();
    Exit;
  B2348:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(128);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2368); goto B2368 end else begin D.Step(2355); goto B2355 end;
  B2355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(2368); goto B2368 end else begin D.Step(2361); goto B2361 end;
  B2361:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 1;
    D.ReturnFrame();
    Exit;
  B2368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2386); goto B2386 end else begin D.Step(2373); goto B2373 end;
  B2373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(2386); goto B2386 end else begin D.Step(2379); goto B2379 end;
  B2379:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B2386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(32768);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2408); goto B2408 end else begin D.Step(2394); goto B2394 end;
  B2394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 32767);
    if v2=0 then begin D.Step(2408); goto B2408 end else begin D.Step(2401); goto B2401 end;
  B2401:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 2;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 1;
    D.ReturnFrame();
    Exit;
  B2408:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2427); goto B2427 end else begin D.Step(2413); goto B2413 end;
  B2413:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 65535);
    if v2=0 then begin D.Step(2427); goto B2427 end else begin D.Step(2420); goto B2420 end;
  B2420:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 2;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    D.ReturnFrame();
    Exit;
  B2427:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 4;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2434, B2441, B2445, B2448, B2451, B2466, B2473, B2479, B2483, B2485, B2490, B2496, B2504;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2434: goto B2434;
      2441: goto B2441;
      2445: goto B2445;
      2448: goto B2448;
      2451: goto B2451;
      2466: goto B2466;
      2473: goto B2473;
      2479: goto B2479;
      2483: goto B2483;
      2485: goto B2485;
      2490: goto B2490;
      2496: goto B2496;
      2504: goto B2504;
    else D.Trap('invalid continuation') end;
  B2434:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 2441;
    D.Enter(15,D.Frame^);
    Exit;
  B2441:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2445;
    D.Enter(15,D.Frame^);
    Exit;
  B2445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2448;
    D.Enter(3,D.Frame^);
    Exit;
  B2448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2451;
    D.Enter(3,D.Frame^);
    Exit;
  B2451:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (5));
    D.ResultWord(v8);
    D.ResultWord(9);
    PC := 2466;
    D.Invoke(D.Target(2),9);
    Exit;
  B2466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 2473;
    D.Invoke(D.Target(2),9);
    Exit;
  B2473:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(2485); goto B2485 end else begin D.Step(2479); goto B2479 end;
  B2479:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2483;
    D.Enter(27,D.Frame^);
    Exit;
  B2483:
    begin D.Step(2496); goto B2496 end;
  B2485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2490;
    D.Invoke(D.Target(5),14);
    Exit;
  B2490:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2496;
    D.Enter(5,D.Frame^);
    Exit;
  B2496:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2504;
    D.Enter(17,D.Frame^);
    Exit;
  B2504:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2507, B2515, B2518, B2523, B2566;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      2507: goto B2507;
      2515: goto B2515;
      2518: goto B2518;
      2523: goto B2523;
      2566: goto B2566;
    else D.Trap('invalid continuation') end;
  B2507:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (4));
    D.ResultWord(v4);
    PC := 2515;
    D.Enter(15,D.Frame^);
    Exit;
  B2515:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2518;
    D.Enter(3,D.Frame^);
    Exit;
  B2518:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2523;
    D.Invoke(D.Target(5),1);
    Exit;
  B2523:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(5),9);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(5),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v9)+0)] := 3;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    D.Words[D.Check(Int64(v10)+0)] := v13;
    v14 := D.ExternalWord(D.Target(5),9);
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+7)];
    v17 := D.ExternalWord(D.Target(5),10);
    if (v16<0) or (v16>v17) then D.Trap('range');
    v18 := LongInt(Cardinal(v16) shl (2 and 31));
    v19 := LongInt(Int64(v14) + (v18));
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    D.Words[D.Check(Int64(v19)+1)] := v21;
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := LongInt(Int64(v22) + (4));
    D.ResultWord(v23);
    D.ResultWord(9);
    PC := 2566;
    D.Invoke(D.Target(2),9);
    Exit;
  B2566:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2567, B2584, B2589, B2595, B2599, B2601, B2611, B2616, B2621, B2623, B2628, B2630, B2635, B2640, B2649, B2656, B2662, B2666, B2674, B2681, B2685, B2687, B2695;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2567: goto B2567;
      2584: goto B2584;
      2589: goto B2589;
      2595: goto B2595;
      2599: goto B2599;
      2601: goto B2601;
      2611: goto B2611;
      2616: goto B2616;
      2621: goto B2621;
      2623: goto B2623;
      2628: goto B2628;
      2630: goto B2630;
      2635: goto B2635;
      2640: goto B2640;
      2649: goto B2649;
      2656: goto B2656;
      2662: goto B2662;
      2666: goto B2666;
      2674: goto B2674;
      2681: goto B2681;
      2685: goto B2685;
      2687: goto B2687;
      2695: goto B2695;
    else D.Trap('invalid continuation') end;
  B2567:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := -(2);
    v6 := LongInt(RorDWord(Cardinal(v5),1 and 31));
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(2584); goto B2584 end;
  B2584:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2635); goto B2635 end else begin D.Step(2589); goto B2589 end;
  B2589:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2599); goto B2599 end end else begin D.Step(2595); goto B2595 end;
  B2595:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(2599); goto B2599 end;
  B2599:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2611); goto B2611 end else begin D.Step(2601); goto B2601 end;
  B2601:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2611;
    D.Enter(2,D.Frame^);
    Exit;
  B2611:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2616;
    D.Enter(29,D.Frame^);
    Exit;
  B2616:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2623); goto B2623 end else begin D.Step(2621); goto B2621 end;
  B2621:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2623); goto B2623 end;
  B2623:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2630); goto B2630 end else begin D.Step(2628); goto B2628 end;
  B2628:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(2630); goto B2630 end;
  B2630:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(2584); goto B2584 end;
  B2635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2649); goto B2649 end else begin D.Step(2640); goto B2640 end;
  B2640:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(2687); goto B2687 end;
  B2649:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(128);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2666); goto B2666 end else begin D.Step(2656); goto B2656 end;
  B2656:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(2666); goto B2666 end else begin D.Step(2662); goto B2662 end;
  B2662:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(2687); goto B2687 end;
  B2666:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(32768);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2685); goto B2685 end else begin D.Step(2674); goto B2674 end;
  B2674:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 32767);
    if v2=0 then begin D.Step(2685); goto B2685 end else begin D.Step(2681); goto B2681 end;
  B2681:
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(2687); goto B2687 end;
  B2685:
    D.Words[D.Check(D.Frame^+8)] := 4;
    begin D.Step(2687); goto B2687 end;
  B2687:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 2695;
    D.Enter(17,D.Frame^);
    Exit;
  B2695:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2698, B2707, B2717, B2718, B2725, B2731, B2738, B2744, B2751, B2757, B2762, B2767, B2772, B2778, B2786;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2698: goto B2698;
      2707: goto B2707;
      2717: goto B2717;
      2718: goto B2718;
      2725: goto B2725;
      2731: goto B2731;
      2738: goto B2738;
      2744: goto B2744;
      2751: goto B2751;
      2757: goto B2757;
      2762: goto B2762;
      2767: goto B2767;
      2772: goto B2772;
      2778: goto B2778;
      2786: goto B2786;
    else D.Trap('invalid continuation') end;
  B2698:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(2718); goto B2718 end else begin D.Step(2707); goto B2707 end;
  B2707:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2717;
    D.Enter(2,D.Frame^);
    Exit;
  B2717:
    D.ReturnFrame();
    Exit;
  B2718:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 11);
    if v4=0 then begin D.Step(2731); goto B2731 end else begin D.Step(2725); goto B2725 end;
  B2725:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B2731:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 12);
    if v4=0 then begin D.Step(2744); goto B2744 end else begin D.Step(2738); goto B2738 end;
  B2738:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B2744:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 8);
    if v4=0 then begin D.Step(2757); goto B2757 end else begin D.Step(2751); goto B2751 end;
  B2751:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    D.ReturnFrame();
    Exit;
  B2757:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2762;
    D.Enter(6,D.Frame^);
    Exit;
  B2762:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2767;
    D.Enter(7,D.Frame^);
    Exit;
  B2767:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2772;
    D.Invoke(D.Target(5),14);
    Exit;
  B2772:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2778;
    D.Enter(5,D.Frame^);
    Exit;
  B2778:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2786;
    D.Enter(17,D.Frame^);
    Exit;
  B2786:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2789, B2796, B2802, B2807, B2814, B2821, B2824;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2789: goto B2789;
      2796: goto B2796;
      2802: goto B2802;
      2807: goto B2807;
      2814: goto B2814;
      2821: goto B2821;
      2824: goto B2824;
    else D.Trap('invalid continuation') end;
  B2789:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2807); goto B2807 end else begin D.Step(2796); goto B2796 end;
  B2796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <= 3);
    if v3=0 then begin D.Step(2807); goto B2807 end else begin D.Step(2802); goto B2802 end;
  B2802:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(2824); goto B2824 end;
  B2807:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 >= 29);
    if v3=0 then begin D.Step(2824); goto B2824 end else begin D.Step(2814); goto B2814 end;
  B2814:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <= 68);
    if v3=0 then begin D.Step(2824); goto B2824 end else begin D.Step(2821); goto B2821 end;
  B2821:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(2824); goto B2824 end;
  B2824:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2826, B2830, B2838, B2845, B2852, B2857;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2826: goto B2826;
      2830: goto B2830;
      2838: goto B2838;
      2845: goto B2845;
      2852: goto B2852;
      2857: goto B2857;
    else D.Trap('invalid continuation') end;
  B2826:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 2830;
    D.Enter(31,D.Frame^);
    Exit;
  B2830:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 22);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2857); goto B2857 end end else begin D.Step(2838); goto B2838 end;
  B2838:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 17);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2857); goto B2857 end end else begin D.Step(2845); goto B2845 end;
  B2845:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2857); goto B2857 end end else begin D.Step(2852); goto B2852 end;
  B2852:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 19);
    D.ResultWord(v3);
    begin D.Step(2857); goto B2857 end;
  B2857:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2858, B2865, B2867, B2871, B2872, B2877, B2884;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2858: goto B2858;
      2865: goto B2865;
      2867: goto B2867;
      2871: goto B2871;
      2872: goto B2872;
      2877: goto B2877;
      2884: goto B2884;
    else D.Trap('invalid continuation') end;
  B2858:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 2865;
    D.Enter(32,D.Frame^);
    Exit;
  B2865:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2872); goto B2872 end else begin D.Step(2867); goto B2867 end;
  B2867:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2871;
    D.Enter(15,D.Frame^);
    Exit;
  B2871:
    D.ReturnFrame();
    Exit;
  B2872:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2877;
    D.Enter(5,D.Frame^);
    Exit;
  B2877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 2884;
    D.Invoke(D.Target(2),9);
    Exit;
  B2884:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Check(Int64(v2)+7)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2893, B2898, B2900, B2904, B2905, B2911, B2918;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2893: goto B2893;
      2898: goto B2898;
      2900: goto B2900;
      2904: goto B2904;
      2905: goto B2905;
      2911: goto B2911;
      2918: goto B2918;
    else D.Trap('invalid continuation') end;
  B2893:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 2898;
    D.Enter(32,D.Frame^);
    Exit;
  B2898:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2905); goto B2905 end else begin D.Step(2900); goto B2900 end;
  B2900:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2904;
    D.Enter(15,D.Frame^);
    Exit;
  B2904:
    D.ReturnFrame();
    Exit;
  B2905:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (7));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2911;
    D.Enter(5,D.Frame^);
    Exit;
  B2911:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 2918;
    D.Invoke(D.Target(2),9);
    Exit;
  B2918:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2922, B2935, B2937, B2941, B2942, B2946, B2957, B2960, B2965, B2967, B2972, B2974, B2975, B2985;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2922: goto B2922;
      2935: goto B2935;
      2937: goto B2937;
      2941: goto B2941;
      2942: goto B2942;
      2946: goto B2946;
      2957: goto B2957;
      2960: goto B2960;
      2965: goto B2965;
      2967: goto B2967;
      2972: goto B2972;
      2974: goto B2974;
      2975: goto B2975;
      2985: goto B2985;
    else D.Trap('invalid continuation') end;
  B2922:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+245;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v4);
    PC := 2935;
    D.Enter(32,D.Frame^);
    Exit;
  B2935:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2942); goto B2942 end else begin D.Step(2937); goto B2937 end;
  B2937:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 2941;
    D.Enter(15,D.Frame^);
    Exit;
  B2941:
    D.ReturnFrame();
    Exit;
  B2942:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2946;
    D.Enter(31,D.Frame^);
    Exit;
  B2946:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2974); goto B2974 end else begin D.Step(2957); goto B2957 end;
  B2957:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2960:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2965;
    D.Enter(7,D.Frame^);
    Exit;
  B2965:
    begin D.Step(2985); goto B2985 end;
  B2967:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2972;
    D.Enter(7,D.Frame^);
    Exit;
  B2972:
    begin D.Step(2985); goto B2985 end;
  B2974:
    v1 := D.Argument();
    begin D.Step(2975); goto B2975 end;
  B2975:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+240;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2985;
    D.Enter(2,D.Frame^);
    Exit;
  B2985:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2992, B3005, B3016, B3019, B3024, B3026, B3031, B3033, B3034, B3036;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2992: goto B2992;
      3005: goto B3005;
      3016: goto B3016;
      3019: goto B3019;
      3024: goto B3024;
      3026: goto B3026;
      3031: goto B3031;
      3033: goto B3033;
      3034: goto B3034;
      3036: goto B3036;
    else D.Trap('invalid continuation') end;
  B2992:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+251;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v4);
    PC := 3005;
    D.Enter(31,D.Frame^);
    Exit;
  B3005:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3033); goto B3033 end else begin D.Step(3016); goto B3016 end;
  B3016:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3019:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3024;
    D.Enter(6,D.Frame^);
    Exit;
  B3024:
    begin D.Step(3036); goto B3036 end;
  B3026:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3031;
    D.Enter(6,D.Frame^);
    Exit;
  B3031:
    begin D.Step(3036); goto B3036 end;
  B3033:
    v1 := D.Argument();
    begin D.Step(3034); goto B3034 end;
  B3034:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3036); goto B3036 end;
  B3036:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3043, B3056, B3058, B3062, B3063, B3067, B3078, B3081, B3086, B3091, B3093, B3098, B3103, B3105, B3106, B3116;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3043: goto B3043;
      3056: goto B3056;
      3058: goto B3058;
      3062: goto B3062;
      3063: goto B3063;
      3067: goto B3067;
      3078: goto B3078;
      3081: goto B3081;
      3086: goto B3086;
      3091: goto B3091;
      3093: goto B3093;
      3098: goto B3098;
      3103: goto B3103;
      3105: goto B3105;
      3106: goto B3106;
      3116: goto B3116;
    else D.Trap('invalid continuation') end;
  B3043:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+262;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v4);
    PC := 3056;
    D.Enter(32,D.Frame^);
    Exit;
  B3056:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3063); goto B3063 end else begin D.Step(3058); goto B3058 end;
  B3058:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 3062;
    D.Enter(15,D.Frame^);
    Exit;
  B3062:
    D.ReturnFrame();
    Exit;
  B3063:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 3067;
    D.Enter(31,D.Frame^);
    Exit;
  B3067:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3105); goto B3105 end else begin D.Step(3078); goto B3078 end;
  B3078:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3081:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3086;
    D.Enter(7,D.Frame^);
    Exit;
  B3086:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3091;
    D.Enter(6,D.Frame^);
    Exit;
  B3091:
    begin D.Step(3116); goto B3116 end;
  B3093:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3098;
    D.Enter(7,D.Frame^);
    Exit;
  B3098:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3103;
    D.Enter(6,D.Frame^);
    Exit;
  B3103:
    begin D.Step(3116); goto B3116 end;
  B3105:
    v1 := D.Argument();
    begin D.Step(3106); goto B3106 end;
  B3106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+257;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3116;
    D.Enter(2,D.Frame^);
    Exit;
  B3116:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(Int64(v2)+7)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3127, B3138, B3145, B3146, B3151, B3156, B3159, B3167, B3174, B3176;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3127: goto B3127;
      3138: goto B3138;
      3145: goto B3145;
      3146: goto B3146;
      3151: goto B3151;
      3156: goto B3156;
      3159: goto B3159;
      3167: goto B3167;
      3174: goto B3174;
      3176: goto B3176;
    else D.Trap('invalid continuation') end;
  B3127:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+268;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    D.ResultWord(v4);
    PC := 3138;
    D.Enter(15,D.Frame^);
    Exit;
  B3138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3146); goto B3146 end else begin D.Step(3145); goto B3145 end;
  B3145:
    D.ReturnFrame();
    Exit;
  B3146:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3151;
    D.Invoke(D.Target(5),15);
    Exit;
  B3151:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3174); goto B3174 end else begin D.Step(3156); goto B3156 end;
  B3156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Abs(v3);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(3176); goto B3176 end;
  B3167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(3176); goto B3176 end;
  B3174:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B3176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3180, B3191, B3198, B3199, B3204, B3209, B3212, B3221, B3230, B3232;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3180: goto B3180;
      3191: goto B3191;
      3198: goto B3198;
      3199: goto B3199;
      3204: goto B3204;
      3209: goto B3209;
      3212: goto B3212;
      3221: goto B3221;
      3230: goto B3230;
      3232: goto B3232;
    else D.Trap('invalid continuation') end;
  B3180:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+270;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    D.ResultWord(v4);
    PC := 3191;
    D.Enter(15,D.Frame^);
    Exit;
  B3191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3199); goto B3199 end else begin D.Step(3198); goto B3198 end;
  B3198:
    D.ReturnFrame();
    Exit;
  B3199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3204;
    D.Invoke(D.Target(5),15);
    Exit;
  B3204:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3230); goto B3230 end else begin D.Step(3209); goto B3209 end;
  B3209:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := v3 and (1);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(3232); goto B3232 end;
  B3221:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := v3 and (1);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(3232); goto B3232 end;
  B3230:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B3232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3236, B3247, B3254, B3255, B3260, B3265, B3268, B3278, B3288, B3290;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3236: goto B3236;
      3247: goto B3247;
      3254: goto B3254;
      3255: goto B3255;
      3260: goto B3260;
      3265: goto B3265;
      3268: goto B3268;
      3278: goto B3278;
      3288: goto B3288;
      3290: goto B3290;
    else D.Trap('invalid continuation') end;
  B3236:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+272;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    D.ResultWord(v4);
    PC := 3247;
    D.Enter(15,D.Frame^);
    Exit;
  B3247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3255); goto B3255 end else begin D.Step(3254); goto B3254 end;
  B3254:
    D.ReturnFrame();
    Exit;
  B3255:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3260;
    D.Invoke(D.Target(5),15);
    Exit;
  B3260:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3288); goto B3288 end else begin D.Step(3265); goto B3265 end;
  B3265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3268:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := v3 and not (32);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(3290); goto B3290 end;
  B3278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := v3 and not (32);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(3290); goto B3290 end;
  B3288:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B3290:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B3294, B3313, B3317, B3324, B3325, B3332, B3333, B3339, B3344, B3347, B3357, B3360, B3371, B3382, B3393, B3404, B3415, B3426, B3430, B3432, B3442, B3445, B3456, B3467, B3479, B3491, B3492, B3495, B3497, B3498, B3499;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3294: goto B3294;
      3313: goto B3313;
      3317: goto B3317;
      3324: goto B3324;
      3325: goto B3325;
      3332: goto B3332;
      3333: goto B3333;
      3339: goto B3339;
      3344: goto B3344;
      3347: goto B3347;
      3357: goto B3357;
      3360: goto B3360;
      3371: goto B3371;
      3382: goto B3382;
      3393: goto B3393;
      3404: goto B3404;
      3415: goto B3415;
      3426: goto B3426;
      3430: goto B3430;
      3432: goto B3432;
      3442: goto B3442;
      3445: goto B3445;
      3456: goto B3456;
      3467: goto B3467;
      3479: goto B3479;
      3491: goto B3491;
      3492: goto B3492;
      3495: goto B3495;
      3497: goto B3497;
      3498: goto B3498;
      3499: goto B3499;
    else D.Trap('invalid continuation') end;
  B3294:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+274;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+278;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Pool()+284;
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (5));
    D.ResultWord(v6);
    PC := 3313;
    D.Enter(15,D.Frame^);
    Exit;
  B3313:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 3317;
    D.Enter(15,D.Frame^);
    Exit;
  B3317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3325); goto B3325 end else begin D.Step(3324); goto B3324 end;
  B3324:
    D.ReturnFrame();
    Exit;
  B3325:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3333); goto B3333 end else begin D.Step(3332); goto B3332 end;
  B3332:
    D.ReturnFrame();
    Exit;
  B3333:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 3339;
    D.Invoke(D.Target(5),15);
    Exit;
  B3339:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3497); goto B3497 end else begin D.Step(3344); goto B3344 end;
  B3344:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3347:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (45));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3426); goto B3426 end else begin D.Step(3357); goto B3357 end;
  B3357:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 = v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3499); goto B3499 end;
  B3371:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 <> v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3499); goto B3499 end;
  B3382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 < v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3499); goto B3499 end;
  B3393:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 <= v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3499); goto B3499 end;
  B3404:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 > v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3499); goto B3499 end;
  B3415:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 >= v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3499); goto B3499 end;
  B3426:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B3430:
    begin D.Step(3499); goto B3499 end;
  B3432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (45));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3491); goto B3491 end else begin D.Step(3442); goto B3442 end;
  B3442:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 = v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3499); goto B3499 end;
  B3456:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord(v3 <> v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(3499); goto B3499 end;
  B3467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 and not (v6);
    v8 := Ord(v7=0);
    D.Words[D.Check(Int64(v1)+7)] := v8;
    begin D.Step(3499); goto B3499 end;
  B3479:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 and not (v6);
    v8 := Ord(v7=0);
    D.Words[D.Check(Int64(v1)+7)] := v8;
    begin D.Step(3499); goto B3499 end;
  B3491:
    v1 := D.Argument();
    begin D.Step(3492); goto B3492 end;
  B3492:
    D.Trap('TRAP 69');
    Exit;
  B3495:
    begin D.Step(3499); goto B3499 end;
  B3497:
    v1 := D.Argument();
    begin D.Step(3498); goto B3498 end;
  B3498:
    D.ReturnFrame();
    Exit;
  B3499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B3503, B3513, B3520, B3525, B3528, B3533, B3550, B3562, B3581, B3595;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3503: goto B3503;
      3513: goto B3513;
      3520: goto B3520;
      3525: goto B3525;
      3528: goto B3528;
      3533: goto B3533;
      3550: goto B3550;
      3562: goto B3562;
      3581: goto B3581;
      3595: goto B3595;
    else D.Trap('invalid continuation') end;
  B3503:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(3520); goto B3520 end else begin D.Step(3513); goto B3513 end;
  B3513:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(RolDWord(Cardinal(v2),v3 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B3520:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (63);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3525); goto B3525 end;
  B3525:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(3595); goto B3595 end else begin D.Step(3528); goto B3528 end;
  B3528:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3562); goto B3562 end else begin D.Step(3533); goto B3533 end;
  B3533:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(256);
    v4 := v2 and not (v3);
    v5 := LongInt(RolDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord((Cardinal(8)<32) and Odd(Cardinal(v7) shr (8 and 31)));
    if v8=0 then begin D.Step(3525); goto B3525 end else begin D.Step(3550); goto B3550 end;
  B3550:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 or (1);
    v4 := v3 and not (256);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(3525); goto B3525 end;
  B3562:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and not (-65536);
    v4 := LongInt(RolDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord((Cardinal(16)<32) and Odd(Cardinal(v6) shr (16 and 31)));
    if v7=0 then begin D.Step(3525); goto B3525 end else begin D.Step(3581); goto B3581 end;
  B3581:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 or (1);
    v4 := v3 and not (65536);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(3525); goto B3525 end;
  B3595:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B3596, B3641, B3645, B3652, B3653, B3658, B3663, B3666, B3676, B3679, B3686, B3704, B3708, B3726, B3730, B3731, B3734, B3736, B3746, B3749, B3756, B3767, B3771, B3773, B3783, B3786, B3793, B3808, B3828, B3832, B3850, B3854, B3855, B3858, B3860, B3870, B3873, B3881, B3885, B3887, B3889, B3893, B3897, B3901, B3908, B3909, B3916, B3917, B3922, B3928, B3931, B3941, B3944, B3964, B3969, B3989, B3994, B4014, B4019, B4039, B4044, B4064, B4069, B4089, B4094, B4114, B4119, B4124, B4138, B4141, B4146, B4161, B4163, B4167, B4169, B4179, B4182, B4193, B4204, B4215, B4226, B4231, B4245, B4247, B4252, B4267, B4269, B4270, B4273, B4275, B4285, B4288, B4308, B4312, B4332, B4336;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      3596: goto B3596;
      3641: goto B3641;
      3645: goto B3645;
      3652: goto B3652;
      3653: goto B3653;
      3658: goto B3658;
      3663: goto B3663;
      3666: goto B3666;
      3676: goto B3676;
      3679: goto B3679;
      3686: goto B3686;
      3704: goto B3704;
      3708: goto B3708;
      3726: goto B3726;
      3730: goto B3730;
      3731: goto B3731;
      3734: goto B3734;
      3736: goto B3736;
      3746: goto B3746;
      3749: goto B3749;
      3756: goto B3756;
      3767: goto B3767;
      3771: goto B3771;
      3773: goto B3773;
      3783: goto B3783;
      3786: goto B3786;
      3793: goto B3793;
      3808: goto B3808;
      3828: goto B3828;
      3832: goto B3832;
      3850: goto B3850;
      3854: goto B3854;
      3855: goto B3855;
      3858: goto B3858;
      3860: goto B3860;
      3870: goto B3870;
      3873: goto B3873;
      3881: goto B3881;
      3885: goto B3885;
      3887: goto B3887;
      3889: goto B3889;
      3893: goto B3893;
      3897: goto B3897;
      3901: goto B3901;
      3908: goto B3908;
      3909: goto B3909;
      3916: goto B3916;
      3917: goto B3917;
      3922: goto B3922;
      3928: goto B3928;
      3931: goto B3931;
      3941: goto B3941;
      3944: goto B3944;
      3964: goto B3964;
      3969: goto B3969;
      3989: goto B3989;
      3994: goto B3994;
      4014: goto B4014;
      4019: goto B4019;
      4039: goto B4039;
      4044: goto B4044;
      4064: goto B4064;
      4069: goto B4069;
      4089: goto B4089;
      4094: goto B4094;
      4114: goto B4114;
      4119: goto B4119;
      4124: goto B4124;
      4138: goto B4138;
      4141: goto B4141;
      4146: goto B4146;
      4161: goto B4161;
      4163: goto B4163;
      4167: goto B4167;
      4169: goto B4169;
      4179: goto B4179;
      4182: goto B4182;
      4193: goto B4193;
      4204: goto B4204;
      4215: goto B4215;
      4226: goto B4226;
      4231: goto B4231;
      4245: goto B4245;
      4247: goto B4247;
      4252: goto B4252;
      4267: goto B4267;
      4269: goto B4269;
      4270: goto B4270;
      4273: goto B4273;
      4275: goto B4275;
      4285: goto B4285;
      4288: goto B4288;
      4308: goto B4308;
      4312: goto B4312;
      4332: goto B4332;
      4336: goto B4336;
    else D.Trap('invalid continuation') end;
  B3596:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+290;
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Pool()+295;
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Pool()+304;
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Pool()+313;
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Pool()+322;
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Pool()+327;
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Pool()+328;
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Pool()+342;
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Pool()+344;
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := Ord(v12 = 2147483520);
    if v13=0 then begin D.Step(3893); goto B3893 end else begin D.Step(3641); goto B3641 end;
  B3641:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 3645;
    D.Enter(15,D.Frame^);
    Exit;
  B3645:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3653); goto B3653 end else begin D.Step(3652); goto B3652 end;
  B3652:
    D.ReturnFrame();
    Exit;
  B3653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3658;
    D.Invoke(D.Target(5),15);
    Exit;
  B3658:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3887); goto B3887 end else begin D.Step(3663); goto B3663 end;
  B3663:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3666:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=12));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3730); goto B3730 end else begin D.Step(3676); goto B3676 end;
  B3676:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3679:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(3889); goto B3889 end;
  B3686:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (7));
    v8 := D.ExternalWord(D.Target(1),7);
    D.Store(v8);
    D.ResultWord(53);
    D.ResultWord(13);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 3704;
    D.IndirectCall();
    Exit;
  B3704:
    D.Release(1);
    begin D.Step(3889); goto B3889 end;
  B3708:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (7));
    v8 := D.ExternalWord(D.Target(1),7);
    D.Store(v8);
    D.ResultWord(64);
    D.ResultWord(14);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v7);
    PC := 3726;
    D.IndirectCall();
    Exit;
  B3726:
    D.Release(1);
    begin D.Step(3889); goto B3889 end;
  B3730:
    v1 := D.Argument();
    begin D.Step(3731); goto B3731 end;
  B3731:
    D.Trap('TRAP 69');
    Exit;
  B3734:
    begin D.Step(3889); goto B3889 end;
  B3736:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=1));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3767); goto B3767 end else begin D.Step(3746); goto B3746 end;
  B3746:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(3889); goto B3889 end;
  B3756:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := -(1);
    v5 := v4 and not (v3);
    D.Words[D.Check(Int64(v1)+7)] := v5;
    begin D.Step(3889); goto B3889 end;
  B3767:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B3771:
    begin D.Step(3889); goto B3889 end;
  B3773:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=13));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3854); goto B3854 end else begin D.Step(3783); goto B3783 end;
  B3783:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3786:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(3889); goto B3889 end;
  B3793:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Check(D.Frame^+5);
    v4 := D.ExternalWord(D.Target(1),7);
    D.Store(v4);
    D.ResultWord(65);
    D.ResultWord(14);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 3808;
    D.IndirectCall();
    Exit;
  B3808:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (7));
    v9 := D.ExternalWord(D.Target(1),7);
    D.Store(v9);
    D.ResultWord(53);
    D.ResultWord(14);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3828;
    D.IndirectCall();
    Exit;
  B3828:
    D.Release(1);
    begin D.Step(3889); goto B3889 end;
  B3832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (7));
    v8 := D.ExternalWord(D.Target(1),7);
    D.Store(v8);
    D.ResultWord(65);
    D.ResultWord(14);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v7);
    PC := 3850;
    D.IndirectCall();
    Exit;
  B3850:
    D.Release(1);
    begin D.Step(3889); goto B3889 end;
  B3854:
    v1 := D.Argument();
    begin D.Step(3855); goto B3855 end;
  B3855:
    D.Trap('TRAP 69');
    Exit;
  B3858:
    begin D.Step(3889); goto B3889 end;
  B3860:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (61));
    v4 := Ord((v3>=0) and (v3<=0));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3881); goto B3881 end else begin D.Step(3870); goto B3870 end;
  B3870:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3873:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    begin D.Step(3889); goto B3889 end;
  B3881:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B3885:
    begin D.Step(3889); goto B3889 end;
  B3887:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B3889:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  B3893:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 3897;
    D.Enter(15,D.Frame^);
    Exit;
  B3897:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 3901;
    D.Enter(15,D.Frame^);
    Exit;
  B3901:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3909); goto B3909 end else begin D.Step(3908); goto B3908 end;
  B3908:
    D.ReturnFrame();
    Exit;
  B3909:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(3917); goto B3917 end else begin D.Step(3916); goto B3916 end;
  B3916:
    D.ReturnFrame();
    Exit;
  B3917:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3922;
    D.Invoke(D.Target(5),15);
    Exit;
  B3922:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin PC := 4412; Exit end else begin D.Step(3928); goto B3928 end;
  B3928:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3931:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=8));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(4163); goto B4163 end else begin D.Step(3941); goto B3941 end;
  B3941:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3944:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 3964;
    D.IndirectCall();
    Exit;
  B3964:
    D.Release(1);
    begin PC := 4414; Exit end;
  B3969:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 3989;
    D.IndirectCall();
    Exit;
  B3989:
    D.Release(1);
    begin PC := 4414; Exit end;
  B3994:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 4014;
    D.IndirectCall();
    Exit;
  B4014:
    D.Release(1);
    begin PC := 4414; Exit end;
  B4019:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 4039;
    D.IndirectCall();
    Exit;
  B4039:
    D.Release(1);
    begin PC := 4414; Exit end;
  B4044:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 4064;
    D.IndirectCall();
    Exit;
  B4064:
    D.Release(1);
    begin PC := 4414; Exit end;
  B4069:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 4089;
    D.IndirectCall();
    Exit;
  B4089:
    D.Release(1);
    begin PC := 4414; Exit end;
  B4094:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 4114;
    D.IndirectCall();
    Exit;
  B4114:
    D.Release(1);
    begin PC := 4414; Exit end;
  B4119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4124;
    D.Enter(5,D.Frame^);
    Exit;
  B4124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (7));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 4138;
    D.Enter(42,D.Frame^);
    Exit;
  B4138:
    begin PC := 4414; Exit end;
  B4141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4146;
    D.Enter(5,D.Frame^);
    Exit;
  B4146:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (7));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := -(v8);
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4161;
    D.Enter(42,D.Frame^);
    Exit;
  B4161:
    begin PC := 4414; Exit end;
  B4163:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B4167:
    begin PC := 4414; Exit end;
  B4169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=8));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(4269); goto B4269 end else begin D.Step(4179); goto B4179 end;
  B4179:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4182:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 or (v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin PC := 4414; Exit end;
  B4193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 and not (v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin PC := 4414; Exit end;
  B4204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 and (v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin PC := 4414; Exit end;
  B4215:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := v3 xor (v6);
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin PC := 4414; Exit end;
  B4226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4231;
    D.Enter(5,D.Frame^);
    Exit;
  B4231:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (7));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 4245;
    D.Enter(42,D.Frame^);
    Exit;
  B4245:
    begin PC := 4414; Exit end;
  B4247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4252;
    D.Enter(5,D.Frame^);
    Exit;
  B4252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (7));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := -(v8);
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4267;
    D.Enter(42,D.Frame^);
    Exit;
  B4267:
    begin PC := 4414; Exit end;
  B4269:
    v1 := D.Argument();
    begin D.Step(4270); goto B4270 end;
  B4270:
    D.Trap('TRAP 69');
    Exit;
  B4273:
    begin PC := 4414; Exit end;
  B4275:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (52));
    v4 := Ord((v3>=0) and (v3<=8));
    D.ResultWord(v3);
    if v4=0 then begin PC := 4406; Exit end else begin D.Step(4285); goto B4285 end;
  B4285:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(14);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 4308;
    D.IndirectCall();
    Exit;
  B4308:
    D.Release(1);
    begin PC := 4414; Exit end;
  B4312:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(14);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 4332;
    D.IndirectCall();
    Exit;
  B4332:
    D.Release(1);
    begin PC := 4414; Exit end;
  B4336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(14);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 4356;
    D.IndirectCall();
    Exit;
  end;
  procedure Routine43_1;
  label B4356, B4360, B4380, B4384, B4395, B4406, B4407, B4410, B4412, B4413, B4414;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4356: goto B4356;
      4360: goto B4360;
      4380: goto B4380;
      4384: goto B4384;
      4395: goto B4395;
      4406: goto B4406;
      4407: goto B4407;
      4410: goto B4410;
      4412: goto B4412;
      4413: goto B4413;
      4414: goto B4414;
    else D.Trap('invalid continuation') end;
  B4356:
    D.Release(1);
    begin D.Step(4414); goto B4414 end;
  B4360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (7));
    v13 := D.ExternalWord(D.Target(1),7);
    D.Store(v13);
    D.ResultWord(v4);
    D.ResultWord(14);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 4380;
    D.IndirectCall();
    Exit;
  B4380:
    D.Release(1);
    begin D.Step(4414); goto B4414 end;
  B4384:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(RolDWord(Cardinal(v3),v6 and 31));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4414); goto B4414 end;
  B4395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(RorDWord(Cardinal(v3),v6 and 31));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    begin D.Step(4414); goto B4414 end;
  B4406:
    v1 := D.Argument();
    begin D.Step(4407); goto B4407 end;
  B4407:
    D.Trap('TRAP 69');
    Exit;
  B4410:
    begin D.Step(4414); goto B4414 end;
  B4412:
    v1 := D.Argument();
    begin D.Step(4413); goto B4413 end;
  B4413:
    D.ReturnFrame();
    Exit;
  B4414:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B4418, B4423, B4427, B4434, B4435, B4442, B4443;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4418: goto B4418;
      4423: goto B4423;
      4427: goto B4427;
      4434: goto B4434;
      4435: goto B4435;
      4442: goto B4442;
      4443: goto B4443;
    else D.Trap('invalid continuation') end;
  B4418:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 4423;
    D.Enter(15,D.Frame^);
    Exit;
  B4423:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 4427;
    D.Enter(15,D.Frame^);
    Exit;
  B4427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(4435); goto B4435 end else begin D.Step(4434); goto B4434 end;
  B4434:
    D.ReturnFrame();
    Exit;
  B4435:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(4443); goto B4443 end else begin D.Step(4442); goto B4442 end;
  B4442:
    D.ReturnFrame();
    Exit;
  B4443:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v6) shr (v3 and 31)));
    D.Words[D.Check(Int64(v1)+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B4456, B4461, B4468, B4469;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4456: goto B4456;
      4461: goto B4461;
      4468: goto B4468;
      4469: goto B4469;
    else D.Trap('invalid continuation') end;
  B4456:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 4461;
    D.Enter(15,D.Frame^);
    Exit;
  B4461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(4469); goto B4469 end else begin D.Step(4468); goto B4468 end;
  B4468:
    D.ReturnFrame();
    Exit;
  B4469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B4478, B4489, B4499, B4505, B4511, B4516, B4521, B4527, B4531, B4535, B4537, B4540, B4545, B4548, B4553, B4559, B4566, B4567, B4574, B4575, B4588, B4591, B4593, B4603, B4605, B4610, B4613, B4615, B4625, B4627, B4632, B4665, B4671, B4672, B4680, B4683, B4685, B4695, B4697, B4704, B4709;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4478: goto B4478;
      4489: goto B4489;
      4499: goto B4499;
      4505: goto B4505;
      4511: goto B4511;
      4516: goto B4516;
      4521: goto B4521;
      4527: goto B4527;
      4531: goto B4531;
      4535: goto B4535;
      4537: goto B4537;
      4540: goto B4540;
      4545: goto B4545;
      4548: goto B4548;
      4553: goto B4553;
      4559: goto B4559;
      4566: goto B4566;
      4567: goto B4567;
      4574: goto B4574;
      4575: goto B4575;
      4588: goto B4588;
      4591: goto B4591;
      4593: goto B4593;
      4603: goto B4603;
      4605: goto B4605;
      4610: goto B4610;
      4613: goto B4613;
      4615: goto B4615;
      4625: goto B4625;
      4627: goto B4627;
      4632: goto B4632;
      4665: goto B4665;
      4671: goto B4671;
      4672: goto B4672;
      4680: goto B4680;
      4683: goto B4683;
      4685: goto B4685;
      4695: goto B4695;
      4697: goto B4697;
      4704: goto B4704;
      4709: goto B4709;
    else D.Trap('invalid continuation') end;
  B4478:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 > 4);
    if v4=0 then begin D.Step(4499); goto B4499 end else begin D.Step(4489); goto B4489 end;
  B4489:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4499;
    D.Enter(2,D.Frame^);
    Exit;
  B4499:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4505;
    D.Enter(6,D.Frame^);
    Exit;
  B4505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4511;
    D.Enter(7,D.Frame^);
    Exit;
  B4511:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(4516); goto B4516 end;
  B4516:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4545); goto B4545 end else begin D.Step(4521); goto B4521 end;
  B4521:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(4537); goto B4537 end else begin D.Step(4527); goto B4527 end;
  B4527:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 4531;
    D.Enter(15,D.Frame^);
    Exit;
  B4531:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 4535;
    D.Enter(15,D.Frame^);
    Exit;
  B4535:
    begin D.Step(4540); goto B4540 end;
  B4537:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 4540;
    D.Enter(15,D.Frame^);
    Exit;
  B4540:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(4516); goto B4516 end;
  B4545:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(4548); goto B4548 end;
  B4548:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4709); goto B4709 end else begin D.Step(4553); goto B4553 end;
  B4553:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(4665); goto B4665 end else begin D.Step(4559); goto B4559 end;
  B4559:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(4567); goto B4567 end else begin D.Step(4566); goto B4566 end;
  B4566:
    D.ReturnFrame();
    Exit;
  B4567:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(4575); goto B4575 end else begin D.Step(4574); goto B4574 end;
  B4574:
    D.ReturnFrame();
    Exit;
  B4575:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v7 < v8);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(4591); goto B4591 end end else begin D.Step(4588); goto B4588 end;
  B4588:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(4591); goto B4591 end;
  B4591:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4605); goto B4605 end else begin D.Step(4593); goto B4593 end;
  B4593:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+357;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4603;
    D.Enter(2,D.Frame^);
    Exit;
  B4603:
    begin D.Step(4704); goto B4704 end;
  B4605:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4613); goto B4613 end end else begin D.Step(4610); goto B4610 end;
  B4610:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(4613); goto B4613 end;
  B4613:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4627); goto B4627 end else begin D.Step(4615); goto B4615 end;
  B4615:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+362;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4625;
    D.Enter(2,D.Frame^);
    Exit;
  B4625:
    begin D.Step(4704); goto B4704 end;
  B4627:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4704); goto B4704 end else begin D.Step(4632); goto B4632 end;
  B4632:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    if (v7<0) or (v7>31) then D.Trap('range');
    D.Store(v7);
    if (v4<0) or (v4>31) then D.Trap('range');
    v8 := LongInt(Int64(v7) - (v4));
    v9 := Ord(v8 >= 0);
    v10 := LongInt(RorDWord(Cardinal(v9),1 and 31));
    v11 := SarLongInt(v10,v8 and 31);
    v12 := D.Take();
    v13 := LongInt(Int64(31) - (v12));
    v14 := LongInt(RorDWord(Cardinal(v11),v13 and 31));
    v15 := v1 or (v14);
    D.Words[D.Check(D.Frame^+6)] := v15;
    begin D.Step(4704); goto B4704 end;
  B4665:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(4672); goto B4672 end else begin D.Step(4671); goto B4671 end;
  B4671:
    D.ReturnFrame();
    Exit;
  B4672:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4683); goto B4683 end end else begin D.Step(4680); goto B4680 end;
  B4680:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(4683); goto B4683 end;
  B4683:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4697); goto B4697 end else begin D.Step(4685); goto B4685 end;
  B4685:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+367;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4695;
    D.Enter(2,D.Frame^);
    Exit;
  B4695:
    begin D.Step(4704); goto B4704 end;
  B4697:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    if Cardinal(v4)>31 then D.Trap('set element');
    v5 := LongInt(Cardinal(1) shl v4);
    v6 := v1 or (v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(4704); goto B4704 end;
  B4704:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(4548); goto B4548 end;
  B4709:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B4716, B4727, B4732, B4735, B4741, B4747, B4749, B4754, B4758, B4759, B4774, B4785, B4790, B4796, B4807, B4832, B4834, B4845, B4868, B4877;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      4716: goto B4716;
      4727: goto B4727;
      4732: goto B4732;
      4735: goto B4735;
      4741: goto B4741;
      4747: goto B4747;
      4749: goto B4749;
      4754: goto B4754;
      4758: goto B4758;
      4759: goto B4759;
      4774: goto B4774;
      4785: goto B4785;
      4790: goto B4790;
      4796: goto B4796;
      4807: goto B4807;
      4832: goto B4832;
      4834: goto B4834;
      4845: goto B4845;
      4868: goto B4868;
      4877: goto B4877;
    else D.Trap('invalid continuation') end;
  B4716:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(4727); goto B4727 end;
  B4727:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4754); goto B4754 end else begin D.Step(4732); goto B4732 end;
  B4732:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 4735;
    D.Enter(15,D.Frame^);
    Exit;
  B4735:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(4749); goto B4749 end else begin D.Step(4741); goto B4741 end;
  B4741:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(4749); goto B4749 end else begin D.Step(4747); goto B4747 end;
  B4747:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(4749); goto B4749 end;
  B4749:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(4727); goto B4727 end;
  B4754:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4759); goto B4759 end else begin D.Step(4758); goto B4758 end;
  B4758:
    D.ReturnFrame();
    Exit;
  B4759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 4774;
    D.Invoke(D.Target(2),10);
    Exit;
  B4774:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Check(D.Frame^+8);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4785;
    D.Enter(5,D.Frame^);
    Exit;
  B4785:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4877); goto B4877 end else begin D.Step(4790); goto B4790 end;
  B4790:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4834); goto B4834 end else begin D.Step(4796); goto B4796 end;
  B4796:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4868); goto B4868 end else begin D.Step(4807); goto B4807 end;
  B4807:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Check(v2);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    D.Bytes[D.ByteIndex(v7,v5)] := Byte(v9);
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := LongInt(RorDWord(Cardinal(v11),8 and 31));
    D.Words[D.Check(Int64(v10)+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(4807); goto B4807 end else begin D.Step(4832); goto B4832 end;
  B4832:
    begin D.Step(4868); goto B4868 end;
  B4834:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4868); goto B4868 end else begin D.Step(4845); goto B4845 end;
  B4845:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Check(v2);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v8) + (7));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := D.Bytes[D.ByteIndex(v12,v10)];
    D.Bytes[D.ByteIndex(v7,v5)] := Byte(v13);
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+7)] := v15;
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(4845); goto B4845 end else begin D.Step(4868); goto B4868 end;
  B4868:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(4785); goto B4785 end;
  B4877:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B4881, B4889, B4894, B4895, B4902, B4906, B4907, B4915, B4921, B4923, B4927, B4928, B4938;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4881: goto B4881;
      4889: goto B4889;
      4894: goto B4894;
      4895: goto B4895;
      4902: goto B4902;
      4906: goto B4906;
      4907: goto B4907;
      4915: goto B4915;
      4921: goto B4921;
      4923: goto B4923;
      4927: goto B4927;
      4928: goto B4928;
      4938: goto B4938;
    else D.Trap('invalid continuation') end;
  B4881:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4889;
    D.Enter(5,D.Frame^);
    Exit;
  B4889:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(4895); goto B4895 end else begin D.Step(4894); goto B4894 end;
  B4894:
    D.ReturnFrame();
    Exit;
  B4895:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(4907); goto B4907 end else begin D.Step(4902); goto B4902 end;
  B4902:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4906;
    D.Enter(46,D.Frame^);
    Exit;
  B4906:
    D.ReturnFrame();
    Exit;
  B4907:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 16);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4921); goto B4921 end end else begin D.Step(4915); goto B4915 end;
  B4915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 21);
    D.ResultWord(v4);
    begin D.Step(4921); goto B4921 end;
  B4921:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4928); goto B4928 end else begin D.Step(4923); goto B4923 end;
  B4923:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4927;
    D.Enter(47,D.Frame^);
    Exit;
  B4927:
    D.ReturnFrame();
    Exit;
  B4928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4938;
    D.Enter(2,D.Frame^);
    Exit;
  B4938:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B4939, B4961, B4971, B4977, B4999, B5002, B5018, B5034, B5050, B5066, B5082, B5098, B5114, B5115, B5119, B5125, B5144, B5147, B5148, B5154, B5174, B5177, B5194, B5211, B5212, B5213, B5230, B5231, B5241, B5242, B5246, B5252, B5255, B5270, B5275, B5291, B5306, B5322, B5332, B5333, B5349, B5370, B5373, B5379, B5380, B5390;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4939: goto B4939;
      4961: goto B4961;
      4971: goto B4971;
      4977: goto B4977;
      4999: goto B4999;
      5002: goto B5002;
      5018: goto B5018;
      5034: goto B5034;
      5050: goto B5050;
      5066: goto B5066;
      5082: goto B5082;
      5098: goto B5098;
      5114: goto B5114;
      5115: goto B5115;
      5119: goto B5119;
      5125: goto B5125;
      5144: goto B5144;
      5147: goto B5147;
      5148: goto B5148;
      5154: goto B5154;
      5174: goto B5174;
      5177: goto B5177;
      5194: goto B5194;
      5211: goto B5211;
      5212: goto B5212;
      5213: goto B5213;
      5230: goto B5230;
      5231: goto B5231;
      5241: goto B5241;
      5242: goto B5242;
      5246: goto B5246;
      5252: goto B5252;
      5255: goto B5255;
      5270: goto B5270;
      5275: goto B5275;
      5291: goto B5291;
      5306: goto B5306;
      5322: goto B5322;
      5332: goto B5332;
      5333: goto B5333;
      5349: goto B5349;
      5370: goto B5370;
      5373: goto B5373;
      5379: goto B5379;
      5380: goto B5380;
      5390: goto B5390;
    else D.Trap('invalid continuation') end;
  B4939:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+377;
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Pool()+384;
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(4971); goto B4971 end else begin D.Step(4961); goto B4961 end;
  B4961:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4971;
    D.Enter(2,D.Frame^);
    Exit;
  B4971:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(5148); goto B5148 end else begin D.Step(4977); goto B4977 end;
  B4977:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (7));
    v9 := Ord((v8>=0) and (v8<=8));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(5114); goto B5114 end else begin D.Step(4999); goto B4999 end;
  B4999:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5002:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(5115); goto B5115 end;
  B5018:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(5115); goto B5115 end;
  B5034:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(5115); goto B5115 end;
  B5050:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(5115); goto B5115 end;
  B5066:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(5115); goto B5115 end;
  B5082:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(5115); goto B5115 end;
  B5098:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    begin D.Step(5115); goto B5115 end;
  B5114:
    v1 := D.Argument();
    begin D.Step(5115); goto B5115 end;
  B5115:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(5390); goto B5390 end else begin D.Step(5119); goto B5119 end;
  B5119:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(5390); goto B5390 end else begin D.Step(5125); goto B5125 end;
  B5125:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*7);
    D.Words[D.Check(Int64(v6)+6)] := 1;
    v7 := D.Words[D.Global(4)];
    v8 := Ord(v7 <= 1);
    if v8=0 then begin D.Step(5390); goto B5390 end else begin D.Step(5144); goto B5144 end;
  B5144:
    D.Trap('TRAP 72');
    Exit;
  B5147:
    D.ReturnFrame();
    Exit;
  B5148:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(5246); goto B5246 end else begin D.Step(5154); goto B5154 end;
  B5154:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (3));
    v9 := Ord((v8>=0) and (v8<=6));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(5230); goto B5230 end else begin D.Step(5174); goto B5174 end;
  B5174:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5177:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),9);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v1)+7)] := v8;
    begin D.Step(5242); goto B5242 end;
  B5194:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),9);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v1)+7)] := v8;
    begin D.Step(5242); goto B5242 end;
  B5211:
    D.ReturnFrame();
    Exit;
  B5212:
    D.ReturnFrame();
    Exit;
  B5213:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),9);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v1)+7)] := v8;
    begin D.Step(5242); goto B5242 end;
  B5230:
    v1 := D.Argument();
    begin D.Step(5231); goto B5231 end;
  B5231:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+372;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5241;
    D.Enter(2,D.Frame^);
    Exit;
  B5241:
    D.ReturnFrame();
    Exit;
  B5242:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  B5246:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(5373); goto B5373 end else begin D.Step(5252); goto B5252 end;
  B5252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5306); goto B5306 end else begin D.Step(5255); goto B5255 end;
  B5255:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(5306); goto B5306 end else begin D.Step(5270); goto B5270 end;
  B5270:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(5390); goto B5390 end else begin D.Step(5275); goto B5275 end;
  B5275:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 > 1);
    if v7=0 then begin D.Step(5390); goto B5390 end else begin D.Step(5291); goto B5291 end;
  B5291:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*7);
    D.Words[D.Check(Int64(v6)+6)] := 1;
    D.ReturnFrame();
    Exit;
  B5306:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 <> 1);
    if v7=0 then begin D.Step(5333); goto B5333 end else begin D.Step(5322); goto B5322 end;
  B5322:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5332;
    D.Enter(2,D.Frame^);
    Exit;
  B5332:
    D.ReturnFrame();
    Exit;
  B5333:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(5390); goto B5390 end else begin D.Step(5349); goto B5349 end;
  B5349:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(5),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    D.Words[D.Check(D.Frame^+11)] := v5;
    D.Words[D.Check(Int64(v5)+5)] := 1;
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v6);
    D.SaveValues();
    D.ResultWord(4);
    PC := 5370;
    D.Invoke(D.Target(5),4);
    Exit;
  B5370:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    D.ReturnFrame();
    Exit;
  B5373:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(5380); goto B5380 end else begin D.Step(5379); goto B5379 end;
  B5379:
    D.ReturnFrame();
    Exit;
  B5380:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5390;
    D.Enter(2,D.Frame^);
    Exit;
  B5390:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B5391, B5399, B5409, B5413;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5391: goto B5391;
      5399: goto B5399;
      5409: goto B5409;
      5413: goto B5413;
    else D.Trap('invalid continuation') end;
  B5391:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 73);
    if v4=0 then begin D.Step(5409); goto B5409 end else begin D.Step(5399); goto B5399 end;
  B5399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5409;
    D.Enter(2,D.Frame^);
    Exit;
  B5409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 5413;
    D.Enter(15,D.Frame^);
    Exit;
  B5413:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B5414, B5421, B5428, B5433, B5438, B5445, B5450, B5452, B5462, B5466, B5474;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5414: goto B5414;
      5421: goto B5421;
      5428: goto B5428;
      5433: goto B5433;
      5438: goto B5438;
      5445: goto B5445;
      5450: goto B5450;
      5452: goto B5452;
      5462: goto B5462;
      5466: goto B5466;
      5474: goto B5474;
    else D.Trap('invalid continuation') end;
  B5414:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5421;
    D.Enter(15,D.Frame^);
    Exit;
  B5421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(5474); goto B5474 end else begin D.Step(5428); goto B5428 end;
  B5428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5433;
    D.Enter(6,D.Frame^);
    Exit;
  B5433:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5438;
    D.Enter(7,D.Frame^);
    Exit;
  B5438:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(5450); goto B5450 end end else begin D.Step(5445); goto B5445 end;
  B5445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    D.ResultWord(v5);
    begin D.Step(5450); goto B5450 end;
  B5450:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5466); goto B5466 end else begin D.Step(5452); goto B5452 end;
  B5452:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+393;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5462;
    D.Enter(2,D.Frame^);
    Exit;
  B5462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    begin D.Step(5466); goto B5466 end;
  B5466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+7)] := v4;
    begin D.Step(5474); goto B5474 end;
  B5474:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B5475, B5480, B5487, B5495;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5475: goto B5475;
      5480: goto B5480;
      5487: goto B5487;
      5495: goto B5495;
    else D.Trap('invalid continuation') end;
  B5475:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5480;
    D.Enter(15,D.Frame^);
    Exit;
  B5480:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(5495); goto B5495 end else begin D.Step(5487); goto B5487 end;
  B5487:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+7)] := v4;
    begin D.Step(5495); goto B5495 end;
  B5495:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B5496, B5501, B5508, B5516;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5496: goto B5496;
      5501: goto B5501;
      5508: goto B5508;
      5516: goto B5516;
    else D.Trap('invalid continuation') end;
  B5496:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5501;
    D.Enter(15,D.Frame^);
    Exit;
  B5501:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(5516); goto B5516 end else begin D.Step(5508); goto B5508 end;
  B5508:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+7)] := v4;
    begin D.Step(5516); goto B5516 end;
  B5516:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B5517, B5540, B5543, B5548, B5552, B5558, B5562, B5563, B5567, B5568, B5572, B5573, B5577, B5578, B5587, B5591, B5592, B5596, B5597, B5601, B5602, B5610, B5615, B5623, B5628, B5633, B5634, B5638, B5639, B5643, B5644, B5648, B5649, B5653, B5654, B5658, B5659, B5663, B5664, B5668, B5669, B5673, B5674, B5678, B5679, B5683, B5684, B5688, B5689, B5693, B5694, B5698, B5699, B5703, B5704, B5708, B5709, B5713, B5714, B5718, B5719, B5723, B5724, B5728, B5729, B5733, B5734, B5738, B5739, B5743, B5744, B5748, B5749, B5753, B5754, B5759, B5764, B5765, B5770, B5771, B5775, B5776, B5781, B5782, B5786, B5787, B5795, B5801, B5803, B5808, B5812, B5817, B5820, B5825, B5830, B5831;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5517: goto B5517;
      5540: goto B5540;
      5543: goto B5543;
      5548: goto B5548;
      5552: goto B5552;
      5558: goto B5558;
      5562: goto B5562;
      5563: goto B5563;
      5567: goto B5567;
      5568: goto B5568;
      5572: goto B5572;
      5573: goto B5573;
      5577: goto B5577;
      5578: goto B5578;
      5587: goto B5587;
      5591: goto B5591;
      5592: goto B5592;
      5596: goto B5596;
      5597: goto B5597;
      5601: goto B5601;
      5602: goto B5602;
      5610: goto B5610;
      5615: goto B5615;
      5623: goto B5623;
      5628: goto B5628;
      5633: goto B5633;
      5634: goto B5634;
      5638: goto B5638;
      5639: goto B5639;
      5643: goto B5643;
      5644: goto B5644;
      5648: goto B5648;
      5649: goto B5649;
      5653: goto B5653;
      5654: goto B5654;
      5658: goto B5658;
      5659: goto B5659;
      5663: goto B5663;
      5664: goto B5664;
      5668: goto B5668;
      5669: goto B5669;
      5673: goto B5673;
      5674: goto B5674;
      5678: goto B5678;
      5679: goto B5679;
      5683: goto B5683;
      5684: goto B5684;
      5688: goto B5688;
      5689: goto B5689;
      5693: goto B5693;
      5694: goto B5694;
      5698: goto B5698;
      5699: goto B5699;
      5703: goto B5703;
      5704: goto B5704;
      5708: goto B5708;
      5709: goto B5709;
      5713: goto B5713;
      5714: goto B5714;
      5718: goto B5718;
      5719: goto B5719;
      5723: goto B5723;
      5724: goto B5724;
      5728: goto B5728;
      5729: goto B5729;
      5733: goto B5733;
      5734: goto B5734;
      5738: goto B5738;
      5739: goto B5739;
      5743: goto B5743;
      5744: goto B5744;
      5748: goto B5748;
      5749: goto B5749;
      5753: goto B5753;
      5754: goto B5754;
      5759: goto B5759;
      5764: goto B5764;
      5765: goto B5765;
      5770: goto B5770;
      5771: goto B5771;
      5775: goto B5775;
      5776: goto B5776;
      5781: goto B5781;
      5782: goto B5782;
      5786: goto B5786;
      5787: goto B5787;
      5795: goto B5795;
      5801: goto B5801;
      5803: goto B5803;
      5808: goto B5808;
      5812: goto B5812;
      5817: goto B5817;
      5820: goto B5820;
      5825: goto B5825;
      5830: goto B5830;
      5831: goto B5831;
    else D.Trap('invalid continuation') end;
  B5517:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+398;
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Global(2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord((v8>=0) and (v8<=74));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(5831); goto B5831 end else begin D.Step(5540); goto B5540 end;
  B5540:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5543:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5548;
    D.Enter(15,D.Frame^);
    Exit;
  B5548:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.ResultWord(v3);
    PC := 5552;
    D.Enter(3,D.Frame^);
    Exit;
  B5552:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B5558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5562;
    D.Enter(52,D.Frame^);
    Exit;
  B5562:
    D.ReturnFrame();
    Exit;
  B5563:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5567;
    D.Enter(53,D.Frame^);
    Exit;
  B5567:
    D.ReturnFrame();
    Exit;
  B5568:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5572;
    D.Enter(51,D.Frame^);
    Exit;
  B5572:
    D.ReturnFrame();
    Exit;
  B5573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5577;
    D.Enter(33,D.Frame^);
    Exit;
  B5577:
    D.ReturnFrame();
    Exit;
  B5578:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+7)] := 0;
    D.ReturnFrame();
    Exit;
  B5587:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5591;
    D.Enter(35,D.Frame^);
    Exit;
  B5591:
    D.ReturnFrame();
    Exit;
  B5592:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5596;
    D.Enter(36,D.Frame^);
    Exit;
  B5596:
    D.ReturnFrame();
    Exit;
  B5597:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5601;
    D.Enter(37,D.Frame^);
    Exit;
  B5601:
    D.ReturnFrame();
    Exit;
  B5602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (7));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 5610;
    D.Enter(6,D.Frame^);
    Exit;
  B5610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 1;
    D.ReturnFrame();
    Exit;
  B5615:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (7));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 5623;
    D.Enter(7,D.Frame^);
    Exit;
  B5623:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 1;
    D.ReturnFrame();
    Exit;
  B5628:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5633;
    D.Enter(15,D.Frame^);
    Exit;
  B5633:
    D.ReturnFrame();
    Exit;
  B5634:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5638;
    D.Enter(34,D.Frame^);
    Exit;
  B5638:
    D.ReturnFrame();
    Exit;
  B5639:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5643;
    D.Enter(34,D.Frame^);
    Exit;
  B5643:
    D.ReturnFrame();
    Exit;
  B5644:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5648;
    D.Enter(38,D.Frame^);
    Exit;
  B5648:
    D.ReturnFrame();
    Exit;
  B5649:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5653;
    D.Enter(39,D.Frame^);
    Exit;
  B5653:
    D.ReturnFrame();
    Exit;
  B5654:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5658;
    D.Enter(40,D.Frame^);
    Exit;
  B5658:
    D.ReturnFrame();
    Exit;
  B5659:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5663;
    D.Enter(41,D.Frame^);
    Exit;
  B5663:
    D.ReturnFrame();
    Exit;
  B5664:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5668;
    D.Enter(41,D.Frame^);
    Exit;
  B5668:
    D.ReturnFrame();
    Exit;
  B5669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5673;
    D.Enter(41,D.Frame^);
    Exit;
  B5673:
    D.ReturnFrame();
    Exit;
  B5674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5678;
    D.Enter(41,D.Frame^);
    Exit;
  B5678:
    D.ReturnFrame();
    Exit;
  B5679:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5683;
    D.Enter(41,D.Frame^);
    Exit;
  B5683:
    D.ReturnFrame();
    Exit;
  B5684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5688;
    D.Enter(41,D.Frame^);
    Exit;
  B5688:
    D.ReturnFrame();
    Exit;
  B5689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5693;
    D.Enter(44,D.Frame^);
    Exit;
  B5693:
    D.ReturnFrame();
    Exit;
  B5694:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5698;
    D.Enter(43,D.Frame^);
    Exit;
  B5698:
    D.ReturnFrame();
    Exit;
  B5699:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5703;
    D.Enter(43,D.Frame^);
    Exit;
  B5703:
    D.ReturnFrame();
    Exit;
  B5704:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5708;
    D.Enter(43,D.Frame^);
    Exit;
  B5708:
    D.ReturnFrame();
    Exit;
  B5709:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5713;
    D.Enter(43,D.Frame^);
    Exit;
  B5713:
    D.ReturnFrame();
    Exit;
  B5714:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5718;
    D.Enter(43,D.Frame^);
    Exit;
  B5718:
    D.ReturnFrame();
    Exit;
  B5719:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5723;
    D.Enter(43,D.Frame^);
    Exit;
  B5723:
    D.ReturnFrame();
    Exit;
  B5724:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5728;
    D.Enter(43,D.Frame^);
    Exit;
  B5728:
    D.ReturnFrame();
    Exit;
  B5729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5733;
    D.Enter(43,D.Frame^);
    Exit;
  B5733:
    D.ReturnFrame();
    Exit;
  B5734:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5738;
    D.Enter(43,D.Frame^);
    Exit;
  B5738:
    D.ReturnFrame();
    Exit;
  B5739:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5743;
    D.Enter(43,D.Frame^);
    Exit;
  B5743:
    D.ReturnFrame();
    Exit;
  B5744:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5748;
    D.Enter(43,D.Frame^);
    Exit;
  B5748:
    D.ReturnFrame();
    Exit;
  B5749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5753;
    D.Enter(43,D.Frame^);
    Exit;
  B5753:
    D.ReturnFrame();
    Exit;
  B5754:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5759;
    D.Enter(15,D.Frame^);
    Exit;
  B5759:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 5764;
    D.Enter(15,D.Frame^);
    Exit;
  B5764:
    D.ReturnFrame();
    Exit;
  B5765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5770;
    D.Enter(15,D.Frame^);
    Exit;
  B5770:
    D.ReturnFrame();
    Exit;
  B5771:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5775;
    D.Enter(45,D.Frame^);
    Exit;
  B5775:
    D.ReturnFrame();
    Exit;
  B5776:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5781;
    D.Enter(15,D.Frame^);
    Exit;
  B5781:
    D.ReturnFrame();
    Exit;
  B5782:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 5786;
    D.Enter(48,D.Frame^);
    Exit;
  B5786:
    D.ReturnFrame();
    Exit;
  B5787:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(5803); goto B5803 end else begin D.Step(5795); goto B5795 end;
  B5795:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 5801;
    D.Enter(49,D.Frame^);
    Exit;
  B5801:
    begin D.Step(5808); goto B5808 end;
  B5803:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 5808;
    D.Enter(15,D.Frame^);
    Exit;
  B5808:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(5812); goto B5812 end;
  B5812:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 5843; Exit end else begin D.Step(5817); goto B5817 end;
  B5817:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5820;
    D.Enter(50,D.Frame^);
    Exit;
  B5820:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5812); goto B5812 end;
  B5825:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5830;
    D.Enter(49,D.Frame^);
    Exit;
  B5830:
    D.ReturnFrame();
    Exit;
  B5831:
    v1 := D.Argument();
    begin PC := 5832; Exit end;
  end;
  procedure Routine15_1;
  label B5832, B5843;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5832: goto B5832;
      5843: goto B5843;
    else D.Trap('invalid continuation') end;
  B5832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5843;
    D.Enter(2,D.Frame^);
    Exit;
  B5843:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B5844, B5857, B5860, B5865, B5872, B5882, B5885, B5890, B5896, B5906, B5910, B5913, B5919, B5923, B5926, B5931, B5934, B5939, B5943, B5948, B5953, B5956, B5961, B5965, B5970;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5844: goto B5844;
      5857: goto B5857;
      5860: goto B5860;
      5865: goto B5865;
      5872: goto B5872;
      5882: goto B5882;
      5885: goto B5885;
      5890: goto B5890;
      5896: goto B5896;
      5906: goto B5906;
      5910: goto B5910;
      5913: goto B5913;
      5919: goto B5919;
      5923: goto B5923;
      5926: goto B5926;
      5931: goto B5931;
      5934: goto B5934;
      5939: goto B5939;
      5943: goto B5943;
      5948: goto B5948;
      5953: goto B5953;
      5956: goto B5956;
      5961: goto B5961;
      5965: goto B5965;
      5970: goto B5970;
    else D.Trap('invalid continuation') end;
  B5844:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 5857;
    D.Enter(15,D.Frame^);
    Exit;
  B5857:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5860); goto B5860 end;
  B5860:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5953); goto B5953 end else begin D.Step(5865); goto B5865 end;
  B5865:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 75);
    if v3=0 then begin D.Step(5882); goto B5882 end else begin D.Step(5872); goto B5872 end;
  B5872:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5882;
    D.Enter(2,D.Frame^);
    Exit;
  B5882:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(5885); goto B5885 end;
  B5885:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5931); goto B5931 end else begin D.Step(5890); goto B5890 end;
  B5890:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 11);
    if v3=0 then begin D.Step(5906); goto B5906 end else begin D.Step(5896); goto B5896 end;
  B5896:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5906;
    D.Enter(2,D.Frame^);
    Exit;
  B5906:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 5910;
    D.Enter(15,D.Frame^);
    Exit;
  B5910:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 5913;
    D.Enter(3,D.Frame^);
    Exit;
  B5913:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(5926); goto B5926 end else begin D.Step(5919); goto B5919 end;
  B5919:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 5923;
    D.Enter(15,D.Frame^);
    Exit;
  B5923:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5926;
    D.Enter(3,D.Frame^);
    Exit;
  B5926:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(5885); goto B5885 end;
  B5931:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5934); goto B5934 end;
  B5934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5948); goto B5948 end else begin D.Step(5939); goto B5939 end;
  B5939:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5943;
    D.Enter(54,D.Frame^);
    Exit;
  B5943:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5934); goto B5934 end;
  B5948:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(5860); goto B5860 end;
  B5953:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5956); goto B5956 end;
  B5956:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5970); goto B5970 end else begin D.Step(5961); goto B5961 end;
  B5961:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 5965;
    D.Enter(54,D.Frame^);
    Exit;
  B5965:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(5956); goto B5956 end;
  B5970:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B5971, B5984, B5996, B6003, B6009, B6014, B6023, B6028, B6033, B6037, B6042, B6049, B6053, B6055, B6062, B6066, B6068, B6078, B6083, B6086, B6091, B6095, B6100;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5971: goto B5971;
      5984: goto B5984;
      5996: goto B5996;
      6003: goto B6003;
      6009: goto B6009;
      6014: goto B6014;
      6023: goto B6023;
      6028: goto B6028;
      6033: goto B6033;
      6037: goto B6037;
      6042: goto B6042;
      6049: goto B6049;
      6053: goto B6053;
      6055: goto B6055;
      6062: goto B6062;
      6066: goto B6066;
      6068: goto B6068;
      6078: goto B6078;
      6083: goto B6083;
      6086: goto B6086;
      6091: goto B6091;
      6095: goto B6095;
      6100: goto B6100;
    else D.Trap('invalid continuation') end;
  B5971:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 3);
    if v6=0 then begin D.Step(5996); goto B5996 end else begin D.Step(5984); goto B5984 end;
  B5984:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Pool()+473;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 5996;
    D.Enter(2,D.Frame^);
    Exit;
  B5996:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 6003;
    D.Invoke(D.Target(5),15);
    Exit;
  B6003:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(6023); goto B6023 end else begin D.Step(6009); goto B6009 end;
  B6009:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(6023); goto B6023 end else begin D.Step(6014); goto B6014 end;
  B6014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+478;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6023;
    D.Enter(2,D.Frame^);
    Exit;
  B6023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6028;
    D.Enter(15,D.Frame^);
    Exit;
  B6028:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6033;
    D.Enter(15,D.Frame^);
    Exit;
  B6033:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(6037); goto B6037 end;
  B6037:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6083); goto B6083 end else begin D.Step(6042); goto B6042 end;
  B6042:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 79);
    if v3=0 then begin D.Step(6055); goto B6055 end else begin D.Step(6049); goto B6049 end;
  B6049:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 6053;
    D.Enter(15,D.Frame^);
    Exit;
  B6053:
    begin D.Step(6078); goto B6078 end;
  B6055:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 52);
    if v3=0 then begin D.Step(6068); goto B6068 end else begin D.Step(6062); goto B6062 end;
  B6062:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 6066;
    D.Enter(15,D.Frame^);
    Exit;
  B6066:
    begin D.Step(6078); goto B6078 end;
  B6068:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6078;
    D.Enter(2,D.Frame^);
    Exit;
  B6078:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(6037); goto B6037 end;
  B6083:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(6086); goto B6086 end;
  B6086:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6100); goto B6100 end else begin D.Step(6091); goto B6091 end;
  B6091:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 6095;
    D.Enter(54,D.Frame^);
    Exit;
  B6095:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(6086); goto B6086 end;
  B6100:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B6101, B6112, B6120, B6123, B6124, B6128, B6131, B6136, B6140, B6145, B6151, B6154, B6159, B6163, B6168, B6172, B6173, B6176, B6181, B6185, B6190;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6101: goto B6101;
      6112: goto B6112;
      6120: goto B6120;
      6123: goto B6123;
      6124: goto B6124;
      6128: goto B6128;
      6131: goto B6131;
      6136: goto B6136;
      6140: goto B6140;
      6145: goto B6145;
      6151: goto B6151;
      6154: goto B6154;
      6159: goto B6159;
      6163: goto B6163;
      6168: goto B6168;
      6172: goto B6172;
      6173: goto B6173;
      6176: goto B6176;
      6181: goto B6181;
      6185: goto B6185;
      6190: goto B6190;
    else D.Trap('invalid continuation') end;
  B6101:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(6145); goto B6145 end else begin D.Step(6112); goto B6112 end;
  B6112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 73);
    if v4=0 then begin D.Step(6124); goto B6124 end else begin D.Step(6120); goto B6120 end;
  B6120:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6123;
    D.Enter(56,D.Frame^);
    Exit;
  B6123:
    D.ReturnFrame();
    Exit;
  B6124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 6128;
    D.Enter(15,D.Frame^);
    Exit;
  B6128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6131); goto B6131 end;
  B6131:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6190); goto B6190 end else begin D.Step(6136); goto B6136 end;
  B6136:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6140;
    D.Enter(54,D.Frame^);
    Exit;
  B6140:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6131); goto B6131 end;
  B6145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(6173); goto B6173 end else begin D.Step(6151); goto B6151 end;
  B6151:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6154); goto B6154 end;
  B6154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6168); goto B6168 end else begin D.Step(6159); goto B6159 end;
  B6159:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6163;
    D.Enter(54,D.Frame^);
    Exit;
  B6163:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6154); goto B6154 end;
  B6168:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 6172;
    D.Enter(15,D.Frame^);
    Exit;
  B6172:
    D.ReturnFrame();
    Exit;
  B6173:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6176); goto B6176 end;
  B6176:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6190); goto B6190 end else begin D.Step(6181); goto B6181 end;
  B6181:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6185;
    D.Enter(54,D.Frame^);
    Exit;
  B6185:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6176); goto B6176 end;
  B6190:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B6191, B6216, B6219, B6223, B6229, B6233, B6238, B6257, B6262, B6266, B6271, B6279, B6283, B6284, B6288, B6294, B6298, B6303, B6308, B6313, B6314, B6322, B6328, B6330, B6335, B6339, B6345, B6348, B6353, B6358, B6366, B6379, B6388, B6396, B6402, B6406, B6412, B6416, B6421, B6425, B6430, B6434, B6439, B6443, B6449, B6453, B6458, B6462, B6463, B6467, B6468, B6475, B6480, B6485, B6490, B6495, B6496, B6501, B6506, B6507, B6512, B6520, B6525, B6526, B6531, B6538, B6543, B6544, B6549, B6557, B6568, B6575, B6585, B6591, B6596, B6603, B6608, B6609, B6616, B6621, B6622, B6630, B6636, B6638, B6643, B6648, B6655, B6660, B6661, B6669, B6675, B6677, B6682, B6687, B6688, B6696;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      6191: goto B6191;
      6216: goto B6216;
      6219: goto B6219;
      6223: goto B6223;
      6229: goto B6229;
      6233: goto B6233;
      6238: goto B6238;
      6257: goto B6257;
      6262: goto B6262;
      6266: goto B6266;
      6271: goto B6271;
      6279: goto B6279;
      6283: goto B6283;
      6284: goto B6284;
      6288: goto B6288;
      6294: goto B6294;
      6298: goto B6298;
      6303: goto B6303;
      6308: goto B6308;
      6313: goto B6313;
      6314: goto B6314;
      6322: goto B6322;
      6328: goto B6328;
      6330: goto B6330;
      6335: goto B6335;
      6339: goto B6339;
      6345: goto B6345;
      6348: goto B6348;
      6353: goto B6353;
      6358: goto B6358;
      6366: goto B6366;
      6379: goto B6379;
      6388: goto B6388;
      6396: goto B6396;
      6402: goto B6402;
      6406: goto B6406;
      6412: goto B6412;
      6416: goto B6416;
      6421: goto B6421;
      6425: goto B6425;
      6430: goto B6430;
      6434: goto B6434;
      6439: goto B6439;
      6443: goto B6443;
      6449: goto B6449;
      6453: goto B6453;
      6458: goto B6458;
      6462: goto B6462;
      6463: goto B6463;
      6467: goto B6467;
      6468: goto B6468;
      6475: goto B6475;
      6480: goto B6480;
      6485: goto B6485;
      6490: goto B6490;
      6495: goto B6495;
      6496: goto B6496;
      6501: goto B6501;
      6506: goto B6506;
      6507: goto B6507;
      6512: goto B6512;
      6520: goto B6520;
      6525: goto B6525;
      6526: goto B6526;
      6531: goto B6531;
      6538: goto B6538;
      6543: goto B6543;
      6544: goto B6544;
      6549: goto B6549;
      6557: goto B6557;
      6568: goto B6568;
      6575: goto B6575;
      6585: goto B6585;
      6591: goto B6591;
      6596: goto B6596;
      6603: goto B6603;
      6608: goto B6608;
      6609: goto B6609;
      6616: goto B6616;
      6621: goto B6621;
      6622: goto B6622;
      6630: goto B6630;
      6636: goto B6636;
      6638: goto B6638;
      6643: goto B6643;
      6648: goto B6648;
      6655: goto B6655;
      6660: goto B6660;
      6661: goto B6661;
      6669: goto B6669;
      6675: goto B6675;
      6677: goto B6677;
      6682: goto B6682;
      6687: goto B6687;
      6688: goto B6688;
      6696: goto B6696;
    else D.Trap('invalid continuation') end;
  B6191:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+486;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Global(2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v8) - (4));
    v10 := Ord((v9>=0) and (v9<=88));
    D.ResultWord(v9);
    if v10=0 then begin PC := 6779; Exit end else begin D.Step(6216); goto B6216 end;
  B6216:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6223); goto B6223 end;
  B6223:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 6791; Exit end else begin D.Step(6229); goto B6229 end;
  B6229:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6233;
    D.Enter(54,D.Frame^);
    Exit;
  B6233:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6223); goto B6223 end;
  B6238:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Global(3)] := v5;
    v6 := D.Global(4);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    D.Words[D.Check(D.Frame^+5)] := v12;
    begin D.Step(6257); goto B6257 end;
  B6257:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6271); goto B6271 end else begin D.Step(6262); goto B6262 end;
  B6262:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6266;
    D.Enter(54,D.Frame^);
    Exit;
  B6266:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6257); goto B6257 end;
  B6271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Global(3)] := v3;
    v4 := D.Global(4);
    Dec(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  B6279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6283;
    D.Enter(25,D.Frame^);
    Exit;
  B6283:
    D.ReturnFrame();
    Exit;
  B6284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6288); goto B6288 end;
  B6288:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 6791; Exit end else begin D.Step(6294); goto B6294 end;
  B6294:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6298;
    D.Enter(54,D.Frame^);
    Exit;
  B6298:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6288); goto B6288 end;
  B6303:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6308;
    D.Enter(15,D.Frame^);
    Exit;
  B6308:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6313;
    D.Enter(15,D.Frame^);
    Exit;
  B6313:
    D.ReturnFrame();
    Exit;
  B6314:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(6330); goto B6330 end else begin D.Step(6322); goto B6322 end;
  B6322:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 6328;
    D.Enter(49,D.Frame^);
    Exit;
  B6328:
    begin D.Step(6335); goto B6335 end;
  B6330:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6335;
    D.Enter(15,D.Frame^);
    Exit;
  B6335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6339); goto B6339 end;
  B6339:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 6791; Exit end else begin D.Step(6345); goto B6345 end;
  B6345:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 6348;
    D.Enter(50,D.Frame^);
    Exit;
  B6348:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6339); goto B6339 end;
  B6353:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 6358;
    D.Enter(15,D.Frame^);
    Exit;
  B6358:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(6421); goto B6421 end else begin D.Step(6366); goto B6366 end;
  B6366:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (4));
    D.ResultWord(v7);
    D.ResultWord(9);
    PC := 6379;
    D.Invoke(D.Target(2),9);
    Exit;
  B6379:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 72;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(6396); goto B6396 end else begin D.Step(6388); goto B6388 end;
  B6388:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
    begin D.Step(6402); goto B6402 end;
  B6396:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
    begin D.Step(6402); goto B6402 end;
  B6402:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6406); goto B6406 end;
  B6406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 6791; Exit end else begin D.Step(6412); goto B6412 end;
  B6412:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6416;
    D.Enter(54,D.Frame^);
    Exit;
  B6416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6406); goto B6406 end;
  B6421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6425); goto B6425 end;
  B6425:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6439); goto B6439 end else begin D.Step(6430); goto B6430 end;
  B6430:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6434;
    D.Enter(54,D.Frame^);
    Exit;
  B6434:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6425); goto B6425 end;
  B6439:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(6443); goto B6443 end;
  B6443:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin PC := 6791; Exit end else begin D.Step(6449); goto B6449 end;
  B6449:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6453;
    D.Enter(54,D.Frame^);
    Exit;
  B6453:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6443); goto B6443 end;
  B6458:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6462;
    D.Enter(55,D.Frame^);
    Exit;
  B6462:
    D.ReturnFrame();
    Exit;
  B6463:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6467;
    D.Enter(57,D.Frame^);
    Exit;
  B6467:
    D.ReturnFrame();
    Exit;
  B6468:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(6480); goto B6480 end else begin D.Step(6475); goto B6475 end;
  B6475:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 6480;
    D.Enter(15,D.Frame^);
    Exit;
  B6480:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+3)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B6485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6490;
    D.Enter(15,D.Frame^);
    Exit;
  B6490:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6495;
    D.Enter(15,D.Frame^);
    Exit;
  B6495:
    D.ReturnFrame();
    Exit;
  B6496:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6501;
    D.Enter(15,D.Frame^);
    Exit;
  B6501:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6506;
    D.Enter(15,D.Frame^);
    Exit;
  B6506:
    D.ReturnFrame();
    Exit;
  B6507:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6512;
    D.Enter(15,D.Frame^);
    Exit;
  B6512:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin PC := 6791; Exit end else begin D.Step(6520); goto B6520 end;
  B6520:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6525;
    D.Enter(15,D.Frame^);
    Exit;
  B6525:
    D.ReturnFrame();
    Exit;
  B6526:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6531;
    D.Enter(15,D.Frame^);
    Exit;
  B6531:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin PC := 6791; Exit end else begin D.Step(6538); goto B6538 end;
  B6538:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6543;
    D.Enter(15,D.Frame^);
    Exit;
  B6543:
    D.ReturnFrame();
    Exit;
  B6544:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6549;
    D.Enter(15,D.Frame^);
    Exit;
  B6549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 1);
    if v5=0 then begin D.Step(6568); goto B6568 end else begin D.Step(6557); goto B6557 end;
  B6557:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6568;
    D.Enter(2,D.Frame^);
    Exit;
  B6568:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(6585); goto B6585 end else begin D.Step(6575); goto B6575 end;
  B6575:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+482;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6585;
    D.Enter(2,D.Frame^);
    Exit;
  B6585:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+2)] := 84;
    D.ReturnFrame();
    Exit;
  B6591:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6596;
    D.Enter(15,D.Frame^);
    Exit;
  B6596:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin PC := 6791; Exit end else begin D.Step(6603); goto B6603 end;
  B6603:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6608;
    D.Enter(15,D.Frame^);
    Exit;
  B6608:
    D.ReturnFrame();
    Exit;
  B6609:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin PC := 6791; Exit end else begin D.Step(6616); goto B6616 end;
  B6616:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6621;
    D.Enter(15,D.Frame^);
    Exit;
  B6621:
    D.ReturnFrame();
    Exit;
  B6622:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(6638); goto B6638 end else begin D.Step(6630); goto B6630 end;
  B6630:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 6636;
    D.Enter(49,D.Frame^);
    Exit;
  B6636:
    begin D.Step(6643); goto B6643 end;
  B6638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 6643;
    D.Enter(15,D.Frame^);
    Exit;
  B6643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6648;
    D.Enter(15,D.Frame^);
    Exit;
  B6648:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin PC := 6791; Exit end else begin D.Step(6655); goto B6655 end;
  B6655:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6660;
    D.Enter(15,D.Frame^);
    Exit;
  B6660:
    D.ReturnFrame();
    Exit;
  B6661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(6677); goto B6677 end else begin D.Step(6669); goto B6669 end;
  B6669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 6675;
    D.Enter(49,D.Frame^);
    Exit;
  B6675:
    begin D.Step(6682); goto B6682 end;
  B6677:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 6682;
    D.Enter(15,D.Frame^);
    Exit;
  B6682:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6687;
    D.Enter(15,D.Frame^);
    Exit;
  B6687:
    D.ReturnFrame();
    Exit;
  B6688:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin PC := 6704; Exit end else begin D.Step(6696); goto B6696 end;
  B6696:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 6702;
    D.Enter(49,D.Frame^);
    Exit;
  end;
  procedure Routine54_1;
  label B6702, B6704, B6709, B6714, B6719, B6720, B6724, B6725, B6728, B6729, B6733, B6734, B6738, B6739, B6743, B6744, B6748, B6749, B6753, B6754, B6758, B6759, B6763, B6764, B6768, B6769, B6773, B6774, B6778, B6779, B6780, B6791;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      6702: goto B6702;
      6704: goto B6704;
      6709: goto B6709;
      6714: goto B6714;
      6719: goto B6719;
      6720: goto B6720;
      6724: goto B6724;
      6725: goto B6725;
      6728: goto B6728;
      6729: goto B6729;
      6733: goto B6733;
      6734: goto B6734;
      6738: goto B6738;
      6739: goto B6739;
      6743: goto B6743;
      6744: goto B6744;
      6748: goto B6748;
      6749: goto B6749;
      6753: goto B6753;
      6754: goto B6754;
      6758: goto B6758;
      6759: goto B6759;
      6763: goto B6763;
      6764: goto B6764;
      6768: goto B6768;
      6769: goto B6769;
      6773: goto B6773;
      6774: goto B6774;
      6778: goto B6778;
      6779: goto B6779;
      6780: goto B6780;
      6791: goto B6791;
    else D.Trap('invalid continuation') end;
  B6702:
    begin D.Step(6709); goto B6709 end;
  B6704:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 6709;
    D.Enter(15,D.Frame^);
    Exit;
  B6709:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 6714;
    D.Enter(15,D.Frame^);
    Exit;
  B6714:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    PC := 6719;
    D.Enter(15,D.Frame^);
    Exit;
  B6719:
    D.ReturnFrame();
    Exit;
  B6720:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6724;
    D.Enter(24,D.Frame^);
    Exit;
  B6724:
    D.ReturnFrame();
    Exit;
  B6725:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6728;
    D.Enter(14,D.Frame^);
    Exit;
  B6728:
    D.ReturnFrame();
    Exit;
  B6729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6733;
    D.Enter(16,D.Frame^);
    Exit;
  B6733:
    D.ReturnFrame();
    Exit;
  B6734:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6738;
    D.Enter(28,D.Frame^);
    Exit;
  B6738:
    D.ReturnFrame();
    Exit;
  B6739:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6743;
    D.Enter(26,D.Frame^);
    Exit;
  B6743:
    D.ReturnFrame();
    Exit;
  B6744:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6748;
    D.Enter(26,D.Frame^);
    Exit;
  B6748:
    D.ReturnFrame();
    Exit;
  B6749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6753;
    D.Enter(30,D.Frame^);
    Exit;
  B6753:
    D.ReturnFrame();
    Exit;
  B6754:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6758;
    D.Enter(18,D.Frame^);
    Exit;
  B6758:
    D.ReturnFrame();
    Exit;
  B6759:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6763;
    D.Enter(19,D.Frame^);
    Exit;
  B6763:
    D.ReturnFrame();
    Exit;
  B6764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6768;
    D.Enter(18,D.Frame^);
    Exit;
  B6768:
    D.ReturnFrame();
    Exit;
  B6769:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6773;
    D.Enter(19,D.Frame^);
    Exit;
  B6773:
    D.ReturnFrame();
    Exit;
  B6774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6778;
    D.Enter(23,D.Frame^);
    Exit;
  B6778:
    D.ReturnFrame();
    Exit;
  B6779:
    v1 := D.Argument();
    begin D.Step(6780); goto B6780 end;
  B6780:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6791;
    D.Enter(2,D.Frame^);
    Exit;
  B6791:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B6792, B6804, B6807, B6823, B6828, B6832, B6837;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6792: goto B6792;
      6804: goto B6804;
      6807: goto B6807;
      6823: goto B6823;
      6828: goto B6828;
      6832: goto B6832;
      6837: goto B6837;
    else D.Trap('invalid continuation') end;
  B6792:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 70);
    if v4=0 then begin D.Step(6807); goto B6807 end else begin D.Step(6804); goto B6804 end;
  B6804:
    D.Trap('TRAP 72');
    Exit;
  B6807:
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v4;
    v5 := D.Global(4);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(D.Frame^+5)] := v7;
    begin D.Step(6823); goto B6823 end;
  B6823:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(6837); goto B6837 end else begin D.Step(6828); goto B6828 end;
  B6828:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 6832;
    D.Enter(54,D.Frame^);
    Exit;
  B6832:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(6823); goto B6823 end;
  B6837:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Global(4);
    Dec(D.Words[D.Check(v3)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B6844;
  begin
    case PC of
      6844: goto B6844;
    else D.Trap('invalid continuation') end;
  B6844:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    232..257: Routine2;
    260..277: Routine3;
    278..490: Routine4;
    492..623: Routine6;
    624..757: Routine7;
    758..776: Routine9;
    780..819: Routine11;
    820..899: Routine10;
    900..911: Routine8;
    912..950: Routine12;
    957..1007: Routine13;
    1008..1197: Routine5;
    1198..1251: Routine14;
    1302..1563: Routine16;
    1564..1570: Routine17;
    1645..1716: Routine18;
    1719..1787: Routine20;
    1791..1842: Routine22;
    1843..1934: Routine21;
    1935..1946: Routine19;
    1947..2248: Routine23;
    2249..2261: Routine24;
    2309..2327: Routine25;
    2332..2427: Routine27;
    2434..2504: Routine26;
    2507..2566: Routine29;
    2567..2695: Routine28;
    2698..2786: Routine30;
    2789..2824: Routine31;
    2826..2857: Routine32;
    2858..2884: Routine33;
    2893..2918: Routine34;
    2922..2985: Routine35;
    2992..3036: Routine36;
    3043..3116: Routine37;
    3127..3176: Routine38;
    3180..3232: Routine39;
    3236..3290: Routine40;
    3294..3499: Routine41;
    3503..3595: Routine42;
    3596..4336: Routine43;
    4356..4414: Routine43_1;
    4418..4443: Routine44;
    4456..4469: Routine45;
    4478..4709: Routine46;
    4716..4877: Routine47;
    4881..4938: Routine48;
    4939..5390: Routine49;
    5391..5413: Routine50;
    5414..5474: Routine51;
    5475..5495: Routine52;
    5496..5516: Routine53;
    5517..5831: Routine15;
    5832..5843: Routine15_1;
    5844..5970: Routine55;
    5971..6100: Routine56;
    6101..6190: Routine57;
    6191..6696: Routine54;
    6702..6791: Routine54_1;
    6792..6837: Routine1;
    6844..6844: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

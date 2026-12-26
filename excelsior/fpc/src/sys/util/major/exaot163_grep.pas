unit ExAot163_grep;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/grep.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init163(var Image: TCodeModule);
procedure Run163(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init163(var Image: TCodeModule);
  const DataBytes: array[0..1699] of Byte = (
    103,114,101,112,0,0,0,0,111,112,101,110,0,0,0,0,99,108,111,115,101,0,0,0,115,101,101,107,40,48,44,48,
    41,0,0,0,114,101,97,100,0,0,0,0,119,114,105,116,101,0,0,0,34,37,115,34,32,37,37,115,92,110,0,0,
    34,37,115,34,92,110,37,42,99,94,32,37,37,115,92,110,0,0,0,0,95,95,95,95,95,95,95,95,95,95,95,95,
    95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,32,33,34,35,36,37,38,39,40,41,42,43,
    44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,
    76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,
    108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,95,95,95,95,95,95,95,95,95,95,95,95,95,
    95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,
    95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,192,193,194,195,196,197,198,199,200,201,202,203,
    204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,
    236,237,238,239,240,241,242,243,244,245,246,247,248,249,250,251,252,253,254,255,47,0,0,0,47,37,45,42,115,0,0,0,
    46,0,0,0,37,45,42,115,0,0,0,0,37,115,47,37,45,42,115,0,37,115,0,0,37,115,0,0,47,0,0,0,
    47,37,45,42,115,0,0,0,46,0,0,0,37,45,42,115,0,0,0,0,37,115,47,37,45,42,115,0,37,115,0,0,
    37,115,0,0,47,0,0,0,47,37,115,0,46,0,0,0,37,115,0,0,37,115,47,37,115,0,0,0,32,62,62,32,
    0,0,0,0,63,0,0,0,94,88,92,114,0,0,0,0,37,99,92,114,0,0,0,0,37,115,40,34,37,115,34,41,
    32,37,37,115,92,110,0,0,109,0,0,0,109,97,107,101,95,100,105,114,0,0,0,0,109,0,0,0,109,0,0,0,
    47,0,0,0,0,0,0,0,111,112,101,110,0,0,0,0,100,117,112,0,0,0,0,0,108,105,110,101,32,37,52,100,
    0,0,0,0,32,32,114,101,112,108,97,99,101,0,0,0,58,32,0,0,32,32,32,32,0,0,0,0,46,46,46,0,
    46,46,46,0,46,46,46,0,32,63,0,0,92,114,0,0,92,110,0,0,119,0,0,0,103,101,116,95,99,116,105,109,
    101,0,0,0,103,101,116,95,119,116,105,109,101,0,0,0,114,0,0,0,99,114,101,97,116,101,0,0,32,32,32,32,
    32,32,32,0,32,101,110,116,114,105,101,115,32,37,100,0,32,114,101,112,108,97,99,101,115,32,37,100,0,0,0,0,
    0,0,0,0,109,0,0,0,119,0,0,0,104,0,0,0,0,0,0,0,0,0,0,0,105,108,108,101,103,97,108,32,
    117,115,101,32,111,102,32,36,32,115,105,103,110,92,110,0,116,111,111,32,108,111,110,103,32,97,114,103,92,110,0,0,
    36,46,0,0,115,112,108,105,116,112,97,116,104,0,0,0,0,0,0,0,0,0,0,0,109,0,0,0,0,0,0,0,
    32,34,103,114,101,112,34,32,32,32,71,108,111,98,97,108,32,82,69,80,108,97,99,101,32,112,97,116,116,101,114,110,
    32,117,116,105,108,105,116,121,32,112,114,111,103,114,97,109,32,32,32,32,40,99,41,32,75,82,79,78,79,83,92,110,
    115,101,97,114,99,104,58,92,110,32,32,103,114,101,112,32,91,45,113,100,111,120,109,98,97,112,93,32,123,115,111,117,
    114,99,101,95,116,114,101,101,125,32,112,61,83,69,65,82,67,72,95,80,65,84,84,32,91,116,105,109,101,115,93,32,
    91,115,101,112,61,110,117,109,98,101,114,93,92,110,114,101,112,108,97,99,101,58,92,110,32,32,103,114,101,112,32,91,
    45,113,100,111,120,109,98,97,112,114,99,93,32,123,115,111,117,114,99,101,95,116,114,101,101,125,32,91,100,101,115,116,
    95,116,114,101,101,93,32,80,65,84,84,115,32,91,116,105,109,101,115,93,32,91,115,101,112,61,110,117,109,98,101,114,
    93,92,110,0,80,65,84,84,115,32,61,32,112,61,83,69,65,82,67,72,95,80,65,84,84,32,114,61,82,69,80,76,
    65,67,69,95,80,65,84,84,92,110,92,110,116,105,109,101,115,58,92,110,32,32,91,97,102,116,101,114,61,116,105,109,
    101,93,32,91,98,101,102,111,114,101,61,116,105,109,101,93,32,91,99,97,102,116,101,114,61,116,105,109,101,93,32,91,
    99,98,101,102,111,114,101,61,116,105,109,101,93,92,110,32,32,116,105,109,101,32,61,32,91,100,100,47,109,109,47,121,
    121,44,93,91,104,104,58,109,109,91,46,115,93,93,32,32,40,69,117,114,111,112,105,97,110,32,115,116,121,108,101,41,
    92,110,32,32,32,32,32,32,32,124,32,91,121,121,35,100,100,35,109,109,44,93,91,104,104,58,109,109,91,46,115,93,
    93,32,32,40,65,109,101,114,105,99,97,110,32,115,116,121,108,101,41,92,110,0,0,0,113,117,101,114,121,58,92,110,
    32,32,32,32,32,32,40,121,124,110,124,113,124,97,124,65,124,105,124,94,88,41,32,61,32,40,89,101,115,124,78,111,
    124,81,117,105,116,124,97,108,108,124,65,108,108,124,115,107,73,112,124,73,80,82,41,92,110,92,110,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,72,
    97,100,121,44,32,78,111,118,32,50,51,32,49,57,57,48,92,110,0,0,105,108,108,101,103,97,108,32,116,105,109,101,
    32,115,112,101,99,105,102,105,99,97,116,105,111,110,92,110,0,0,0,0,105,110,118,97,108,105,100,32,102,108,97,103,
    39,115,32,99,111,109,98,105,110,97,116,105,111,110,32,45,111,32,45,120,92,110,0,0,97,102,116,101,114,0,0,0,
    98,101,102,111,114,101,0,0,99,97,102,116,101,114,0,0,99,98,101,102,111,114,101,0,105,110,118,97,108,105,100,32,
    116,105,109,101,32,114,97,110,103,101,0,0,112,0,0,0,115,101,112,0,114,0,0,0,46,0,0,0,84,111,116,97,
    108,32,58,0,32,101,110,116,114,105,101,115,32,37,100,0,32,114,101,112,108,97,99,101,115,32,37,100,0,0,0,0,
    32,105,110,32,37,100,32,102,105,108,101,115,92,110,0,0,140,17,0,0,140,0,0,0,169,0,0,0,233,0,0,0,
    255,0,0,0,162,1,0,0,69,2,0,0,198,2,0,0,184,3,0,0,251,3,0,0,113,4,0,0,130,5,0,0,
    39,6,0,0,100,6,0,0,6,10,0,0,146,6,0,0,235,6,0,0,28,7,0,0,164,7,0,0,205,7,0,0,
    221,8,0,0,35,9,0,0,188,11,0,0,223,10,0,0,63,11,0,0,93,11,0,0,123,11,0,0,82,13,0,0,
    87,14,0,0,71,14,0,0,189,14,0,0,225,15,0,0,39,16,0,0,3,16,0,0,14,17,0,0,36,0,0,0,
    0,1,0,0,24,0,0,0,64,0,0,0,23,0,0,0,64,0,0,0,21,0,0,0,64,0,0,0,20,0,0,0,
    8,0,0,0);

  begin with Image do begin
    Name := 'grep'; Path := Name+'.pas';
    Pool := 380; Procs := 35; Code := Procs;
    Multi := 5; Extra := 456;
    Globals := 56; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 48;
    Imports[1].Target := 43;
    Imports[2].Target := 46;
    Imports[3].Target := 37;
    Imports[4].Target := 45;
    Imports[5].Target := 34;
    Imports[6].Target := 41;
    Imports[7].Target := 32;
    Imports[8].Target := 7;
    Imports[9].Target := 56;
    Imports[10].Target := 36;
    Imports[11].Target := 76;
    Imports[12].Target := 6;
  end end;

procedure Run163(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B140, B162, B168;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      140: goto B140;
      162: goto B162;
      168: goto B168;
    else D.Trap('invalid continuation') end;
  B140:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+13;
    v6 := D.Reserve(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v6);
    v7 := D.Take();
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 162;
    D.Invoke(D.Target(5),7);
    Exit;
  B162:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B168:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B169, B178, B179, B187, B193, B195, B226, B228, B232;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      169: goto B169;
      178: goto B178;
      179: goto B179;
      187: goto B187;
      193: goto B193;
      195: goto B195;
      226: goto B226;
      228: goto B228;
      232: goto B232;
    else D.Trap('invalid continuation') end;
  B169:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(2),4);
    if v3=0 then begin D.Step(179); goto B179 end else begin D.Step(178); goto B178 end;
  B178:
    D.ReturnFrame();
    Exit;
  B179:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := Ord(v1 <> 132);
    if v2=0 then begin D.Step(195); goto B195 end else begin D.Step(187); goto B187 end;
  B187:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 193;
    D.Enter(1,D.Frame^);
    Exit;
  B193:
    begin D.Step(228); goto B228 end;
  B195:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := D.Pool()+16;
    v3 := D.Reserve(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.ExternalWord(D.Target(2),3);
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v4)+1)] := v7;
    D.Words[D.Check(Int64(v4)+2)] := 32;
    D.RestoreValues(v4);
    D.ResultWord(2);
    PC := 226;
    D.Invoke(D.Target(5),7);
    Exit;
  B226:
    D.Release(3);
    begin D.Step(228); goto B228 end;
  B228:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B232:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B233, B239, B240, B250, B254;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      233: goto B233;
      239: goto B239;
      240: goto B240;
      250: goto B250;
      254: goto B254;
    else D.Trap('invalid continuation') end;
  B233:
    D.SaveValues();
    v1 := D.ExternalWord(D.Target(3),8);
    if v1=0 then begin D.Step(240); goto B240 end else begin D.Step(239); goto B239 end;
  B239:
    D.ReturnFrame();
    Exit;
  B240:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 250;
    D.Invoke(D.Target(5),7);
    Exit;
  B250:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B254:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B255, B273, B301, B305, B314, B342, B346, B378, B380, B386, B389, B401, B403, B415;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      255: goto B255;
      273: goto B273;
      301: goto B301;
      305: goto B305;
      314: goto B314;
      342: goto B342;
      346: goto B346;
      378: goto B378;
      380: goto B380;
      386: goto B386;
      389: goto B389;
      401: goto B401;
      403: goto B403;
      415: goto B415;
    else D.Trap('invalid continuation') end;
  B255:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(23)];
    v6 := D.Pool()+85;
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(305); goto B305 end else begin D.Step(273); goto B273 end;
  B273:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+86;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 301;
    D.Invoke(D.Target(8),4);
    Exit;
  B301:
    D.Release(4);
    begin D.Step(380); goto B380 end;
  B305:
    v1 := D.Words[D.Global(23)];
    v2 := D.Pool()+88;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(346); goto B346 end else begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+89;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 342;
    D.Invoke(D.Target(8),4);
    Exit;
  B342:
    D.Release(4);
    begin D.Step(380); goto B380 end;
  B346:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+91;
    D.ResultWord(v4);
    D.ResultWord(7);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 378;
    D.Invoke(D.Target(8),4);
    Exit;
  B378:
    D.Release(5);
    begin D.Step(380); goto B380 end;
  B380:
    v1 := D.ExternalWord(D.Target(7),6);
    D.ResultWord(v1);
    PC := 386;
    D.Invoke(D.Target(7),6);
    Exit;
  B386:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(403); goto B403 end else begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Pool()+93;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 401;
    D.Invoke(D.Target(5),5);
    Exit;
  B401:
    D.Release(1);
    begin D.Step(403); goto B403 end;
  B403:
    v1 := D.Pool()+94;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 415;
    D.Invoke(D.Target(7),12);
    Exit;
  B415:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B418, B436, B464, B468, B477, B505, B509, B541, B543, B549, B552, B564, B566, B578;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      418: goto B418;
      436: goto B436;
      464: goto B464;
      468: goto B468;
      477: goto B477;
      505: goto B505;
      509: goto B509;
      541: goto B541;
      543: goto B543;
      549: goto B549;
      552: goto B552;
      564: goto B564;
      566: goto B566;
      578: goto B578;
    else D.Trap('invalid continuation') end;
  B418:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(24)];
    v6 := D.Pool()+95;
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(468); goto B468 end else begin D.Step(436); goto B436 end;
  B436:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+96;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 464;
    D.Invoke(D.Target(8),4);
    Exit;
  B464:
    D.Release(4);
    begin D.Step(543); goto B543 end;
  B468:
    v1 := D.Words[D.Global(24)];
    v2 := D.Pool()+98;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(509); goto B509 end else begin D.Step(477); goto B477 end;
  B477:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+99;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 505;
    D.Invoke(D.Target(8),4);
    Exit;
  B505:
    D.Release(4);
    begin D.Step(543); goto B543 end;
  B509:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+101;
    D.ResultWord(v4);
    D.ResultWord(7);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 541;
    D.Invoke(D.Target(8),4);
    Exit;
  B541:
    D.Release(5);
    begin D.Step(543); goto B543 end;
  B543:
    v1 := D.ExternalWord(D.Target(7),6);
    D.ResultWord(v1);
    PC := 549;
    D.Invoke(D.Target(7),6);
    Exit;
  B549:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(566); goto B566 end else begin D.Step(552); goto B552 end;
  B552:
    v1 := D.Pool()+103;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 564;
    D.Invoke(D.Target(5),5);
    Exit;
  B564:
    D.Release(1);
    begin D.Step(566); goto B566 end;
  B566:
    v1 := D.Pool()+104;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 578;
    D.Invoke(D.Target(7),12);
    Exit;
  B578:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B581, B598, B623, B627, B636, B661, B665, B694, B696, B709;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      581: goto B581;
      598: goto B598;
      623: goto B623;
      627: goto B627;
      636: goto B636;
      661: goto B661;
      665: goto B665;
      694: goto B694;
      696: goto B696;
      709: goto B709;
    else D.Trap('invalid continuation') end;
  B581:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(23)];
    v5 := D.Pool()+105;
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(627); goto B627 end else begin D.Step(598); goto B598 end;
  B598:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+106;
    D.ResultWord(v4);
    D.ResultWord(3);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 623;
    D.Invoke(D.Target(8),4);
    Exit;
  B623:
    D.Release(3);
    begin D.Step(696); goto B696 end;
  B627:
    v1 := D.Words[D.Global(23)];
    v2 := D.Pool()+107;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(665); goto B665 end else begin D.Step(636); goto B636 end;
  B636:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+108;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 661;
    D.Invoke(D.Target(8),4);
    Exit;
  B661:
    D.Release(3);
    begin D.Step(696); goto B696 end;
  B665:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+109;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 694;
    D.Invoke(D.Target(8),4);
    Exit;
  B694:
    D.Release(4);
    begin D.Step(696); goto B696 end;
  B696:
    v1 := D.ExternalWord(D.Target(11),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(79);
    D.ResultWord(1);
    PC := 709;
    D.Invoke(D.Target(11),4);
    Exit;
  B709:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B710, B716, B722, B727, B729, B731, B733, B738, B743, B748, B750, B755, B758, B768, B773, B778, B783, B785, B790, B800, B805, B816, B822, B828, B834, B840, B844, B847, B851, B853, B859, B869, B871, B883, B885, B889, B895, B898, B904, B907, B913, B915, B921, B924, B930, B935, B941, B947, B951;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      710: goto B710;
      716: goto B716;
      722: goto B722;
      727: goto B727;
      729: goto B729;
      731: goto B731;
      733: goto B733;
      738: goto B738;
      743: goto B743;
      748: goto B748;
      750: goto B750;
      755: goto B755;
      758: goto B758;
      768: goto B768;
      773: goto B773;
      778: goto B778;
      783: goto B783;
      785: goto B785;
      790: goto B790;
      800: goto B800;
      805: goto B805;
      816: goto B816;
      822: goto B822;
      828: goto B828;
      834: goto B834;
      840: goto B840;
      844: goto B844;
      847: goto B847;
      851: goto B851;
      853: goto B853;
      859: goto B859;
      869: goto B869;
      871: goto B871;
      883: goto B883;
      885: goto B885;
      889: goto B889;
      895: goto B895;
      898: goto B898;
      904: goto B904;
      907: goto B907;
      913: goto B913;
      915: goto B915;
      921: goto B921;
      924: goto B924;
      930: goto B930;
      935: goto B935;
      941: goto B941;
      947: goto B947;
      951: goto B951;
    else D.Trap('invalid continuation') end;
  B710:
    D.SaveValues();
    D.Reserve(1);
    PC := 716;
    D.Invoke(D.Target(11),7);
    Exit;
  B716:
    v1 := D.Argument();
    D.Words[D.Global(18)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(729); goto B729 end end else begin D.Step(722); goto B722 end;
  B722:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(729); goto B729 end end else begin D.Step(727); goto B727 end;
  B727:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    begin D.Step(729); goto B729 end;
  B729:
    v1 := D.Argument();
    if v1=0 then begin D.Step(733); goto B733 end else begin D.Step(731); goto B731 end;
  B731:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B733:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 738;
    D.Invoke(D.Target(8),1);
    Exit;
  B738:
    v1 := D.Argument();
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(750); goto B750 end else begin D.Step(743); goto B743 end;
  B743:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 748;
    D.Enter(5,D.Frame^);
    Exit;
  B748:
    begin D.Step(755); goto B755 end;
  B750:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(32);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 755;
    D.Enter(5,D.Frame^);
    Exit;
  B755:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(790); goto B790 end else begin D.Step(758); goto B758 end;
  B758:
    v1 := D.Pool()+111;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 768;
    D.Invoke(D.Target(5),5);
    Exit;
  B768:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 773;
    D.Invoke(D.Target(8),1);
    Exit;
  B773:
    v1 := D.Argument();
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(785); goto B785 end else begin D.Step(778); goto B778 end;
  B778:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 783;
    D.Enter(4,D.Frame^);
    Exit;
  B783:
    begin D.Step(790); goto B790 end;
  B785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(32);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 790;
    D.Enter(4,D.Frame^);
    Exit;
  B790:
    v1 := D.Pool()+113;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 800;
    D.Invoke(D.Target(5),5);
    Exit;
  B800:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 805;
    D.Invoke(D.Target(1),1);
    Exit;
  B805:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 89);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(844); goto B844 end end else begin D.Step(816); goto B816 end;
  B816:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 78);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(844); goto B844 end end else begin D.Step(822); goto B822 end;
  B822:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 81);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(844); goto B844 end end else begin D.Step(828); goto B828 end;
  B828:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 65);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(844); goto B844 end end else begin D.Step(834); goto B834 end;
  B834:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 73);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(844); goto B844 end end else begin D.Step(840); goto B840 end;
  B840:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 24);
    D.ResultWord(v2);
    begin D.Step(844); goto B844 end;
  B844:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(853); goto B853 end else begin D.Step(847); goto B847 end;
  B847:
    D.ResultWord(1);
    PC := 851;
    D.Invoke(D.Target(1),7);
    Exit;
  B851:
    begin D.Step(800); goto B800 end;
  B853:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 24);
    if v2=0 then begin D.Step(871); goto B871 end else begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Pool()+114;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 869;
    D.Invoke(D.Target(5),5);
    Exit;
  B869:
    begin D.Step(885); goto B885 end;
  B871:
    v1 := D.Pool()+116;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 883;
    D.Invoke(D.Target(5),5);
    Exit;
  B883:
    D.Release(1);
    begin D.Step(885); goto B885 end;
  B885:
    D.ResultWord(0);
    PC := 889;
    D.Invoke(D.Target(5),13);
    Exit;
  B889:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 81);
    if v2=0 then begin D.Step(898); goto B898 end else begin D.Step(895); goto B895 end;
  B895:
    D.Finished^ := True;
    Exit;
  B898:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(907); goto B907 end else begin D.Step(904); goto B904 end;
  B904:
    D.Words[D.Global(26)] := 1;
    begin D.Step(907); goto B907 end;
  B907:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 65);
    if v2=0 then begin D.Step(915); goto B915 end else begin D.Step(913); goto B913 end;
  B913:
    D.Words[D.Global(2)] := 0;
    begin D.Step(915); goto B915 end;
  B915:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 97);
    if v2=0 then begin D.Step(924); goto B924 end else begin D.Step(921); goto B921 end;
  B921:
    D.Words[D.Global(25)] := 1;
    begin D.Step(924); goto B924 end;
  B924:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 24);
    if v2=0 then begin D.Step(935); goto B935 end else begin D.Step(930); goto B930 end;
  B930:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(18)] := 1;
    begin D.Step(935); goto B935 end;
  B935:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 89);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(951); goto B951 end end else begin D.Step(941); goto B941 end;
  B941:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 65);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(951); goto B951 end end else begin D.Step(947); goto B947 end;
  B947:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 24);
    D.ResultWord(v2);
    begin D.Step(951); goto B951 end;
  B951:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B952, B965, B983, B995, B1018;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      952: goto B952;
      965: goto B965;
      983: goto B983;
      995: goto B995;
      1018: goto B1018;
    else D.Trap('invalid continuation') end;
  B952:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Global(32);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v2,v3,2);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 255;
    begin D.Step(965); goto B965 end;
  B965:
    v1 := D.Words[D.Global(36)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(965); goto B965 end else begin D.Step(983); goto B983 end;
  B983:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Global(33)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1018); goto B1018 end else begin D.Step(995); goto B995 end;
  B995:
    v1 := D.Words[D.Global(36)];
    v2 := D.Words[D.Global(32)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(33)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v5))] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(995); goto B995 end else begin D.Step(1018); goto B1018 end;
  B1018:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1019, B1033, B1036, B1044, B1047, B1049, B1052, B1061, B1066, B1071, B1081, B1089, B1094, B1096, B1108, B1117, B1123, B1134;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1019: goto B1019;
      1033: goto B1033;
      1036: goto B1036;
      1044: goto B1044;
      1047: goto B1047;
      1049: goto B1049;
      1052: goto B1052;
      1061: goto B1061;
      1066: goto B1066;
      1071: goto B1071;
      1081: goto B1081;
      1089: goto B1089;
      1094: goto B1094;
      1096: goto B1096;
      1108: goto B1108;
      1117: goto B1117;
      1123: goto B1123;
      1134: goto B1134;
    else D.Trap('invalid continuation') end;
  B1019:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 >= 8196);
    if v5=0 then begin D.Step(1036); goto B1036 end else begin D.Step(1033); goto B1033 end;
  B1033:
    D.Trap('TRAP 72');
    Exit;
  B1036:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(33)];
    v3 := Ord(v2 <= 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1047); goto B1047 end end else begin D.Step(1044); goto B1044 end;
  B1044:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(1047); goto B1047 end;
  B1047:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1052); goto B1052 end else begin D.Step(1049); goto B1049 end;
  B1049:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1052:
    v1 := D.Words[D.Global(33)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(1061); goto B1061 end;
  B1061:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1134); goto B1134 end else begin D.Step(1066); goto B1066 end;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1089); goto B1089 end else begin D.Step(1071); goto B1071 end;
  B1071:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Global(32)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(1089); goto B1089 end else begin D.Step(1081); goto B1081 end;
  B1081:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1066); goto B1066 end;
  B1089:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1096); goto B1096 end else begin D.Step(1094); goto B1094 end;
  B1094:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1096:
    v1 := D.Words[D.Global(36)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1117); goto B1117 end else begin D.Step(1108); goto B1108 end;
  B1108:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(33)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(1123); goto B1123 end;
  B1117:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(1123); goto B1123 end;
  B1123:
    v1 := D.Words[D.Global(33)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(1061); goto B1061 end;
  B1134:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1137, B1156, B1160, B1165, B1172, B1182, B1201, B1213, B1219, B1224, B1227, B1240, B1248, B1256, B1270, B1272, B1277, B1284, B1289, B1295, B1297, B1305, B1319, B1334, B1350, B1359, B1364, B1370, B1375, B1389, B1395, B1409;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1137: goto B1137;
      1156: goto B1156;
      1160: goto B1160;
      1165: goto B1165;
      1172: goto B1172;
      1182: goto B1182;
      1201: goto B1201;
      1213: goto B1213;
      1219: goto B1219;
      1224: goto B1224;
      1227: goto B1227;
      1240: goto B1240;
      1248: goto B1248;
      1256: goto B1256;
      1270: goto B1270;
      1272: goto B1272;
      1277: goto B1277;
      1284: goto B1284;
      1289: goto B1289;
      1295: goto B1295;
      1297: goto B1297;
      1305: goto B1305;
      1319: goto B1319;
      1334: goto B1334;
      1350: goto B1350;
      1359: goto B1359;
      1364: goto B1364;
      1370: goto B1370;
      1375: goto B1375;
      1389: goto B1389;
      1395: goto B1395;
      1409: goto B1409;
    else D.Trap('invalid continuation') end;
  B1137:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(Int64(v4)+31);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(1160); goto B1160 end else begin D.Step(1156); goto B1156 end;
  B1156:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+31);
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(1160); goto B1160 end;
  B1160:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1165); goto B1165 end;
  B1165:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1172); goto B1172 end;
  B1172:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 47);
    if v5=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1182); goto B1182 end;
  B1182:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(1160); goto B1160 end;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1219); goto B1219 end end else begin D.Step(1213); goto B1213 end;
  B1213:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(1219); goto B1219 end;
  B1219:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1227); goto B1227 end else begin D.Step(1224); goto B1224 end;
  B1224:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1227); goto B1227 end;
  B1227:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Pool()+122;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1240;
    D.Invoke(D.Target(3),46);
    Exit;
  B1240:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1272); goto B1272 end else begin D.Step(1248); goto B1248 end;
  B1248:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := Ord(v1 <> 143);
    if v2=0 then begin D.Step(1272); goto B1272 end else begin D.Step(1256); goto B1256 end;
  B1256:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1270;
    D.Enter(3,D.Frame^);
    Exit;
  B1270:
    D.Release(2);
    begin D.Step(1272); goto B1272 end;
  B1272:
    v1 := D.ExternalWord(D.Target(3),8);
    if v1=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1277); goto B1277 end;
  B1277:
    D.ResultWord(2);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1284;
    D.Invoke(D.Target(3),22);
    Exit;
  B1284:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1370); goto B1370 end else begin D.Step(1289); goto B1289 end;
  B1289:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(162);
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1295;
    D.Enter(1,D.Frame^);
    Exit;
  B1295:
    begin D.Step(1370); goto B1370 end;
  B1297:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(0);
    PC := 1305;
    D.Invoke(D.Target(3),50);
    Exit;
  B1305:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+123;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1319;
    D.Enter(3,D.Frame^);
    Exit;
  B1319:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Pool()+126;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1334;
    D.Invoke(D.Target(3),46);
    Exit;
  B1334:
    D.Release(1);
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1350;
    D.Enter(3,D.Frame^);
    Exit;
  B1350:
    D.Release(2);
    D.ResultWord(2);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1359;
    D.Invoke(D.Target(3),22);
    Exit;
  B1359:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1370); goto B1370 end else begin D.Step(1364); goto B1364 end;
  B1364:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(162);
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1370;
    D.Enter(1,D.Frame^);
    Exit;
  B1370:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 1375;
    D.Invoke(D.Target(3),3);
    Exit;
  B1375:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+4;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1389;
    D.Enter(3,D.Frame^);
    Exit;
  B1389:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1409); goto B1409 end else begin D.Step(1395); goto B1395 end;
  B1395:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1409;
    D.Enter(10,D.Frame^);
    Exit;
  B1409:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1410, B1425, B1429, B1443, B1452, B1457, B1462, B1463, B1468, B1475, B1480, B1485, B1486, B1495, B1496, B1506, B1519, B1534, B1540, B1546, B1552, B1566, B1574;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1410: goto B1410;
      1425: goto B1425;
      1429: goto B1429;
      1443: goto B1443;
      1452: goto B1452;
      1457: goto B1457;
      1462: goto B1462;
      1463: goto B1463;
      1468: goto B1468;
      1475: goto B1475;
      1480: goto B1480;
      1485: goto B1485;
      1486: goto B1486;
      1495: goto B1495;
      1496: goto B1496;
      1506: goto B1506;
      1519: goto B1519;
      1534: goto B1534;
      1540: goto B1540;
      1546: goto B1546;
      1552: goto B1552;
      1566: goto B1566;
      1574: goto B1574;
    else D.Trap('invalid continuation') end;
  B1410:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+127;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1425;
    D.Invoke(D.Target(3),1);
    Exit;
  B1425:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1463); goto B1463 end else begin D.Step(1429); goto B1429 end;
  B1429:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1443;
    D.Enter(3,D.Frame^);
    Exit;
  B1443:
    D.Release(2);
    D.ResultWord(2);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1452;
    D.Invoke(D.Target(3),22);
    Exit;
  B1452:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1462); goto B1462 end else begin D.Step(1457); goto B1457 end;
  B1457:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(162);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1462;
    D.Enter(1,D.Frame^);
    Exit;
  B1462:
    D.ReturnFrame();
    Exit;
  B1463:
    v1 := D.ExternalWord(D.Target(3),8);
    if v1=0 then begin D.Step(1486); goto B1486 end else begin D.Step(1468); goto B1468 end;
  B1468:
    D.ResultWord(2);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1475;
    D.Invoke(D.Target(3),22);
    Exit;
  B1475:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1485); goto B1485 end else begin D.Step(1480); goto B1480 end;
  B1480:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(162);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1485;
    D.Enter(1,D.Frame^);
    Exit;
  B1485:
    D.ReturnFrame();
    Exit;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1496); goto B1496 end else begin D.Step(1495); goto B1495 end;
  B1495:
    D.ReturnFrame();
    Exit;
  B1496:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3 = 47);
    if v4=0 then begin D.Step(1540); goto B1540 end else begin D.Step(1506); goto B1506 end;
  B1506:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Pool()+128;
    v3 := D.Pool()+129;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1519;
    D.Invoke(D.Target(3),1);
    Exit;
  B1519:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+130;
    D.Store(v3);
    D.Store(47);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1534;
    D.Enter(3,D.Frame^);
    Exit;
  B1534:
    D.Release(2);
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(1546); goto B1546 end;
  B1540:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1546); goto B1546 end;
  B1546:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1552;
    D.Invoke(D.Target(3),13);
    Exit;
  B1552:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+132;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1566;
    D.Enter(3,D.Frame^);
    Exit;
  B1566:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1574;
    D.Enter(10,D.Frame^);
    Exit;
  B1574:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1575, B1587, B1599, B1612, B1621, B1628, B1635;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1575: goto B1575;
      1587: goto B1587;
      1599: goto B1599;
      1612: goto B1612;
      1621: goto B1621;
      1628: goto B1628;
      1635: goto B1635;
    else D.Trap('invalid continuation') end;
  B1575:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(22)];
    v4 := D.ExternalWord(D.Target(3),2);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1599); goto B1599 end else begin D.Step(1587); goto B1587 end;
  B1587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Global(21)];
    D.ForwardWords(v3,v4,64);
    D.ReturnFrame();
    Exit;
  B1599:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 1612;
    D.Invoke(D.Target(2),10);
    Exit;
  B1612:
    v1 := D.Words[D.Global(23)];
    v2 := D.Pool()+133;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1628); goto B1628 end else begin D.Step(1621); goto B1621 end;
  B1621:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(131);
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1628;
    D.Enter(1,D.Frame^);
    Exit;
  B1628:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 1635;
    D.Enter(11,D.Frame^);
    Exit;
  B1635:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1636, B1645, B1651, B1659, B1660, B1664, B1679;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1636: goto B1636;
      1645: goto B1645;
      1651: goto B1651;
      1659: goto B1659;
      1660: goto B1660;
      1664: goto B1664;
      1679: goto B1679;
    else D.Trap('invalid continuation') end;
  B1636:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(22)];
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1651); goto B1651 end else begin D.Step(1645); goto B1645 end;
  B1645:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1660); goto B1660 end else begin D.Step(1659); goto B1659 end;
  B1659:
    D.ReturnFrame();
    Exit;
  B1660:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1664;
    D.Invoke(D.Target(3),3);
    Exit;
  B1664:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+4;
    D.Store(v3);
    v4 := D.Words[D.Global(23)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1679;
    D.Enter(3,D.Frame^);
    Exit;
  B1679:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1682, B1694, B1697, B1704, B1705, B1711, B1714, B1721, B1727, B1743, B1752, B1754, B1762, B1770;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1682: goto B1682;
      1694: goto B1694;
      1697: goto B1697;
      1704: goto B1704;
      1705: goto B1705;
      1711: goto B1711;
      1714: goto B1714;
      1721: goto B1721;
      1727: goto B1727;
      1743: goto B1743;
      1752: goto B1752;
      1754: goto B1754;
      1762: goto B1762;
      1770: goto B1770;
    else D.Trap('invalid continuation') end;
  B1682:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Words[D.Global(38)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1697); goto B1697 end else begin D.Step(1694); goto B1694 end;
  B1694:
    D.Trap('TRAP 72');
    Exit;
  B1697:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1705); goto B1705 end else begin D.Step(1704); goto B1704 end;
  B1704:
    D.ReturnFrame();
    Exit;
  B1705:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(1714); goto B1714 end else begin D.Step(1711); goto B1711 end;
  B1711:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(1714); goto B1714 end;
  B1714:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(1770); goto B1770 end else begin D.Step(1721); goto B1721 end;
  B1721:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    D.Words[D.Check(Int64(v1)+17)] := v3;
    begin D.Step(1727); goto B1727 end;
  B1727:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+16)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+16)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := Ord(v6 >= v8);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(1752); goto B1752 end end else begin D.Step(1743); goto B1743 end;
  B1743:
    v1 := D.Words[D.Global(37)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := D.Words[D.Global(39)];
    v6 := Ord(v4 = v5);
    D.ResultWord(v6);
    begin D.Step(1752); goto B1752 end;
  B1752:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1727); goto B1727 end else begin D.Step(1754); goto B1754 end;
  B1754:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(1714); goto B1714 end else begin D.Step(1762); goto B1762 end;
  B1762:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+14)] := v4;
    begin D.Step(1714); goto B1714 end;
  B1770:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1771, B1787, B1791, B1802, B1817;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1771: goto B1771;
      1787: goto B1787;
      1791: goto B1791;
      1802: goto B1802;
      1817: goto B1817;
    else D.Trap('invalid continuation') end;
  B1771:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Global(38)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+9)] := 0;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := Ord(v6 > v8);
    if v9=0 then begin D.Step(1791); goto B1791 end else begin D.Step(1787); goto B1787 end;
  B1787:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+11)] := v3;
    begin D.Step(1791); goto B1791 end;
  B1791:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(37)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1802;
    D.Invoke(D.Target(3),30);
    Exit;
  B1802:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+9;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1817;
    D.Enter(3,D.Frame^);
    Exit;
  B1817:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1820, B1835, B1837, B1847, B1862, B1880, B1887, B1898, B1913, B1929, B1932, B1949, B1954;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1820: goto B1820;
      1835: goto B1835;
      1837: goto B1837;
      1847: goto B1847;
      1862: goto B1862;
      1880: goto B1880;
      1887: goto B1887;
      1898: goto B1898;
      1913: goto B1913;
      1929: goto B1929;
      1932: goto B1932;
      1949: goto B1949;
      1954: goto B1954;
    else D.Trap('invalid continuation') end;
  B1820:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := LongInt(Int64(v3) + (4096));
    D.Words[D.Check(Int64(v1)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := Ord(v6 >= v8);
    if v9=0 then begin D.Step(1837); goto B1837 end else begin D.Step(1835); goto B1835 end;
  B1835:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1837:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 1847;
    D.Invoke(D.Target(3),16);
    Exit;
  B1847:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+6;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1862;
    D.Enter(3,D.Frame^);
    Exit;
  B1862:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Global(38)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    v10 := LongInt(Int64(v7) - (v9));
    v11 := Ord(v5 > v10);
    if v11=0 then begin D.Step(1887); goto B1887 end else begin D.Step(1880); goto B1880 end;
  B1880:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+11)] := v6;
    begin D.Step(1887); goto B1887 end;
  B1887:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(37)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1898;
    D.Invoke(D.Target(3),30);
    Exit;
  B1898:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+9;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1913;
    D.Enter(3,D.Frame^);
    Exit;
  B1913:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := LongInt(Int64(v3) - (4096));
    D.Words[D.Check(Int64(v1)+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(1932); goto B1932 end else begin D.Step(1929); goto B1929 end;
  B1929:
    D.Trap('TRAP 72');
    Exit;
  B1932:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := LongInt(Int64(v3) - (4096));
    D.Words[D.Check(Int64(v1)+16)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+16)];
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(1954); goto B1954 end else begin D.Step(1949); goto B1949 end;
  B1949:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+16)] := v2;
    begin D.Step(1954); goto B1954 end;
  B1954:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1956, B1970, B1971, B1979, B1994;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1956: goto B1956;
      1970: goto B1970;
      1971: goto B1971;
      1979: goto B1979;
      1994: goto B1994;
    else D.Trap('invalid continuation') end;
  B1956:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := Ord(v7 <= 0);
    if v8=0 then begin D.Step(1971); goto B1971 end else begin D.Step(1970); goto B1970 end;
  B1970:
    D.ReturnFrame();
    Exit;
  B1971:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1979;
    D.Invoke(D.Target(3),33);
    Exit;
  B1979:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+11;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1994;
    D.Enter(3,D.Frame^);
    Exit;
  B1994:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1997, B2011, B2013, B2016, B2020, B2024, B2027, B2040, B2044, B2054, B2058, B2062, B2069, B2075, B2082, B2085, B2097, B2112, B2116, B2121, B2138, B2148, B2154, B2158, B2163, B2168, B2183, B2193, B2197, B2201, B2206, B2213, B2214, B2219, B2224, B2229, B2246, B2256, B2261, B2268;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1997: goto B1997;
      2011: goto B2011;
      2013: goto B2013;
      2016: goto B2016;
      2020: goto B2020;
      2024: goto B2024;
      2027: goto B2027;
      2040: goto B2040;
      2044: goto B2044;
      2054: goto B2054;
      2058: goto B2058;
      2062: goto B2062;
      2069: goto B2069;
      2075: goto B2075;
      2082: goto B2082;
      2085: goto B2085;
      2097: goto B2097;
      2112: goto B2112;
      2116: goto B2116;
      2121: goto B2121;
      2138: goto B2138;
      2148: goto B2148;
      2154: goto B2154;
      2158: goto B2158;
      2163: goto B2163;
      2168: goto B2168;
      2183: goto B2183;
      2193: goto B2193;
      2197: goto B2197;
      2201: goto B2201;
      2206: goto B2206;
      2213: goto B2213;
      2214: goto B2214;
      2219: goto B2219;
      2224: goto B2224;
      2229: goto B2229;
      2246: goto B2246;
      2256: goto B2256;
      2261: goto B2261;
      2268: goto B2268;
    else D.Trap('invalid continuation') end;
  B1997:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(2013); goto B2013 end else begin D.Step(2011); goto B2011 end;
  B2011:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(2013); goto B2013 end;
  B2013:
    v1 := D.Words[D.Global(8)];
    if v1=0 then begin D.Step(2075); goto B2075 end else begin D.Step(2016); goto B2016 end;
  B2016:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(2024); goto B2024 end else begin D.Step(2020); goto B2020 end;
  B2020:
    D.ResultWord(1);
    PC := 2024;
    D.Invoke(D.Target(5),29);
    Exit;
  B2024:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2044); goto B2044 end else begin D.Step(2027); goto B2027 end;
  B2027:
    v1 := D.Pool()+134;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2040;
    D.Invoke(D.Target(7),12);
    Exit;
  B2040:
    D.Release(1);
    begin D.Step(2054); goto B2054 end;
  B2044:
    v1 := D.Pool()+137;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2054;
    D.Invoke(D.Target(7),12);
    Exit;
  B2054:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(2062); goto B2062 end else begin D.Step(2058); goto B2058 end;
  B2058:
    D.ResultWord(0);
    PC := 2062;
    D.Invoke(D.Target(5),29);
    Exit;
  B2062:
    v1 := D.Pool()+140;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2069;
    D.Invoke(D.Target(7),3);
    Exit;
  B2069:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(2085); goto B2085 end;
  B2075:
    v1 := D.Pool()+141;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2082;
    D.Invoke(D.Target(7),3);
    Exit;
  B2082:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(2085); goto B2085 end;
  B2085:
    D.Words[D.Check(D.Frame^+11)] := 64;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := SarLongInt(v4,1 and 31);
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(2116); goto B2116 end else begin D.Step(2097); goto B2097 end;
  B2097:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := SarLongInt(v2,1 and 31);
    v4 := LongInt(Int64(v1) - (v3));
    v5 := LongInt(Int64(v4) + (3));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Pool()+143;
    D.ResultWord(v6);
    D.ResultWord(3);
    PC := 2112;
    D.Invoke(D.Target(7),3);
    Exit;
  B2112:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (3));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(2116); goto B2116 end;
  B2116:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2148); goto B2148 end else begin D.Step(2121); goto B2121 end;
  B2121:
    v1 := D.Pool()+21;
    v2 := D.Words[D.Global(37)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Global(38)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v5)];
    D.ResultWord(v6);
    PC := 2138;
    D.Invoke(D.Target(7),1);
    Exit;
  B2138:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    begin D.Step(2116); goto B2116 end;
  B2148:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(2158); goto B2158 end else begin D.Step(2154); goto B2154 end;
  B2154:
    D.ResultWord(1);
    PC := 2158;
    D.Invoke(D.Target(5),28);
    Exit;
  B2158:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2193); goto B2193 end else begin D.Step(2163); goto B2163 end;
  B2163:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 3);
    if v2=0 then begin D.Step(2193); goto B2193 end else begin D.Step(2168); goto B2168 end;
  B2168:
    v1 := D.Pool()+21;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v5)];
    D.ResultWord(v6);
    PC := 2183;
    D.Invoke(D.Target(7),1);
    Exit;
  B2183:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    begin D.Step(2158); goto B2158 end;
  B2193:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(2201); goto B2201 end else begin D.Step(2197); goto B2197 end;
  B2197:
    D.ResultWord(0);
    PC := 2201;
    D.Invoke(D.Target(5),28);
    Exit;
  B2201:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 3);
    if v2=0 then begin D.Step(2214); goto B2214 end else begin D.Step(2206); goto B2206 end;
  B2206:
    v1 := D.Pool()+144;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2213;
    D.Invoke(D.Target(7),3);
    Exit;
  B2213:
    D.ReturnFrame();
    Exit;
  B2214:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(33)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    begin D.Step(2219); goto B2219 end;
  B2219:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2256); goto B2256 end else begin D.Step(2224); goto B2224 end;
  B2224:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 3);
    if v2=0 then begin D.Step(2256); goto B2256 end else begin D.Step(2229); goto B2229 end;
  B2229:
    v1 := D.Pool()+21;
    v2 := D.Words[D.Global(37)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Global(38)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v5)];
    D.ResultWord(v6);
    PC := 2246;
    D.Invoke(D.Target(7),1);
    Exit;
  B2246:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    begin D.Step(2219); goto B2219 end;
  B2256:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 3);
    if v2=0 then begin D.Step(2268); goto B2268 end else begin D.Step(2261); goto B2261 end;
  B2261:
    v1 := D.Pool()+145;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2268;
    D.Invoke(D.Target(7),3);
    Exit;
  B2268:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2269, B2274, B2278, B2279, B2287, B2290, B2297, B2299, B2306, B2309, B2317, B2320, B2325, B2330;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2269: goto B2269;
      2274: goto B2274;
      2278: goto B2278;
      2279: goto B2279;
      2287: goto B2287;
      2290: goto B2290;
      2297: goto B2297;
      2299: goto B2299;
      2306: goto B2306;
      2309: goto B2309;
      2317: goto B2317;
      2320: goto B2320;
      2325: goto B2325;
      2330: goto B2330;
    else D.Trap('invalid continuation') end;
  B2269:
    D.SaveValues();
    v1 := D.Words[D.Global(18)];
    if v1=0 then begin D.Step(2279); goto B2279 end else begin D.Step(2274); goto B2274 end;
  B2274:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(2279); goto B2279 end else begin D.Step(2278); goto B2278 end;
  B2278:
    D.ReturnFrame();
    Exit;
  B2279:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := v2 and (7);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2309); goto B2309 end else begin D.Step(2287); goto B2287 end;
  B2287:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(2299); goto B2299 end else begin D.Step(2290); goto B2290 end;
  B2290:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(32);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2297;
    D.Enter(4,D.Frame^);
    Exit;
  B2297:
    begin D.Step(2306); goto B2306 end;
  B2299:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(32);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2306;
    D.Enter(5,D.Frame^);
    Exit;
  B2306:
    PC := 2309;
    D.Invoke(D.Target(7),4);
    Exit;
  B2309:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 2317;
    D.Enter(19,v5);
    Exit;
  B2317:
    PC := 2320;
    D.Invoke(D.Target(7),4);
    Exit;
  B2320:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2330); goto B2330 end else begin D.Step(2325); goto B2325 end;
  B2325:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+18)] := 1;
    D.ReturnFrame();
    Exit;
  B2330:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+18)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2339, B2347, B2349, B2352, B2359, B2364, B2366, B2370, B2380, B2382, B2392, B2403, B2413, B2418, B2424, B2427, B2429, B2435, B2439, B2445, B2449, B2455, B2463, B2469, B2479, B2485, B2493, B2499, B2508, B2512, B2514, B2524, B2528, B2531, B2535, B2539, B2543, B2554, B2564;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2339: goto B2339;
      2347: goto B2347;
      2349: goto B2349;
      2352: goto B2352;
      2359: goto B2359;
      2364: goto B2364;
      2366: goto B2366;
      2370: goto B2370;
      2380: goto B2380;
      2382: goto B2382;
      2392: goto B2392;
      2403: goto B2403;
      2413: goto B2413;
      2418: goto B2418;
      2424: goto B2424;
      2427: goto B2427;
      2429: goto B2429;
      2435: goto B2435;
      2439: goto B2439;
      2445: goto B2445;
      2449: goto B2449;
      2455: goto B2455;
      2463: goto B2463;
      2469: goto B2469;
      2479: goto B2479;
      2485: goto B2485;
      2493: goto B2493;
      2499: goto B2499;
      2508: goto B2508;
      2512: goto B2512;
      2514: goto B2514;
      2524: goto B2524;
      2528: goto B2528;
      2531: goto B2531;
      2535: goto B2535;
      2539: goto B2539;
      2543: goto B2543;
      2554: goto B2554;
      2564: goto B2564;
    else D.Trap('invalid continuation') end;
  B2339:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+20)];
    if v3=0 then begin D.Step(2349); goto B2349 end else begin D.Step(2347); goto B2347 end;
  B2347:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2349:
    PC := 2352;
    D.Invoke(D.Target(11),7);
    Exit;
  B2352:
    v1 := D.Argument();
    D.Words[D.Global(18)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+19)];
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2366); goto B2366 end end else begin D.Step(2359); goto B2359 end;
  B2359:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2366); goto B2366 end end else begin D.Step(2364); goto B2364 end;
  B2364:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    begin D.Step(2366); goto B2366 end;
  B2366:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(2382); goto B2382 end else begin D.Step(2370); goto B2370 end;
  B2370:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    v4 := D.Words[D.Global(35)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2380;
    D.Enter(20,v5);
    Exit;
  B2380:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(32)];
    v3 := D.Words[D.Global(33)];
    v4 := D.Words[D.Global(33)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2392;
    D.Enter(20,v5);
    Exit;
  B2392:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    v4 := D.Words[D.Global(35)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 2403;
    D.Enter(19,v5);
    Exit;
  B2403:
    v1 := D.Pool()+146;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2413;
    D.Invoke(D.Target(5),5);
    Exit;
  B2413:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 2418;
    D.Invoke(D.Target(1),1);
    Exit;
  B2418:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 113);
    if v2=0 then begin D.Step(2429); goto B2429 end else begin D.Step(2424); goto B2424 end;
  B2424:
    D.Finished^ := True;
    Exit;
  B2427:
    begin D.Step(2413); goto B2413 end;
  B2429:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 121);
    if v2=0 then begin D.Step(2439); goto B2439 end else begin D.Step(2435); goto B2435 end;
  B2435:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(2514); goto B2514 end;
  B2439:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 110);
    if v2=0 then begin D.Step(2449); goto B2449 end else begin D.Step(2445); goto B2445 end;
  B2445:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(2514); goto B2514 end;
  B2449:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 97);
    if v2=0 then begin D.Step(2463); goto B2463 end else begin D.Step(2455); goto B2455 end;
  B2455:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+19)] := 1;
    begin D.Step(2514); goto B2514 end;
  B2463:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 65);
    if v2=0 then begin D.Step(2479); goto B2479 end else begin D.Step(2469); goto B2469 end;
  B2469:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+19)] := 1;
    D.Words[D.Global(3)] := 0;
    begin D.Step(2514); goto B2514 end;
  B2479:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 105);
    if v2=0 then begin D.Step(2493); goto B2493 end else begin D.Step(2485); goto B2485 end;
  B2485:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+20)] := 1;
    begin D.Step(2514); goto B2514 end;
  B2493:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 24);
    if v2=0 then begin D.Step(2508); goto B2508 end else begin D.Step(2499); goto B2499 end;
  B2499:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(18)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(2514); goto B2514 end;
  B2508:
    D.ResultWord(1);
    PC := 2512;
    D.Invoke(D.Target(1),7);
    Exit;
  B2512:
    begin D.Step(2413); goto B2413 end;
  B2514:
    v1 := D.Pool()+147;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2524;
    D.Invoke(D.Target(5),5);
    Exit;
  B2524:
    D.ResultWord(0);
    PC := 2528;
    D.Invoke(D.Target(5),13);
    Exit;
  B2528:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2564); goto B2564 end else begin D.Step(2531); goto B2531 end;
  B2531:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(2564); goto B2564 end else begin D.Step(2535); goto B2535 end;
  B2535:
    D.ResultWord(1);
    PC := 2539;
    D.Invoke(D.Target(5),19);
    Exit;
  B2539:
    D.ResultWord(0);
    PC := 2543;
    D.Invoke(D.Target(5),13);
    Exit;
  B2543:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(34)];
    v3 := D.Words[D.Global(35)];
    v4 := D.Words[D.Global(35)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 2554;
    D.Enter(19,v5);
    Exit;
  B2554:
    v1 := D.Pool()+148;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2564;
    D.Invoke(D.Target(5),5);
    Exit;
  B2564:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2566, B2572, B2574, B2591, B2597, B2598, B2600, B2616, B2621, B2627, B2636, B2638, B2641, B2649, B2652, B2654, B2663, B2671, B2680, B2682, B2691, B2695, B2696, B2703, B2706, B2710, B2713, B2722, B2726, B2734, B2741, B2745, B2750, B2756, B2758, B2760, B2762;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2566: goto B2566;
      2572: goto B2572;
      2574: goto B2574;
      2591: goto B2591;
      2597: goto B2597;
      2598: goto B2598;
      2600: goto B2600;
      2616: goto B2616;
      2621: goto B2621;
      2627: goto B2627;
      2636: goto B2636;
      2638: goto B2638;
      2641: goto B2641;
      2649: goto B2649;
      2652: goto B2652;
      2654: goto B2654;
      2663: goto B2663;
      2671: goto B2671;
      2680: goto B2680;
      2682: goto B2682;
      2691: goto B2691;
      2695: goto B2695;
      2696: goto B2696;
      2703: goto B2703;
      2706: goto B2706;
      2710: goto B2710;
      2713: goto B2713;
      2722: goto B2722;
      2726: goto B2726;
      2734: goto B2734;
      2741: goto B2741;
      2745: goto B2745;
      2750: goto B2750;
      2756: goto B2756;
      2758: goto B2758;
      2760: goto B2760;
      2762: goto B2762;
    else D.Trap('invalid continuation') end;
  B2566:
    D.SaveValues();
    D.Reserve(11);
    v1 := D.Words[D.Global(3)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(2574); goto B2574 end end else begin D.Step(2572); goto B2572 end;
  B2572:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    begin D.Step(2574); goto B2574 end;
  B2574:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+19)] := v2;
    D.Words[D.Check(D.Frame^+20)] := 0;
    D.Words[D.Global(29)] := 0;
    D.Words[D.Global(27)] := 0;
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v3);
    PC := 2591;
    D.Invoke(D.Target(3),18);
    Exit;
  B2591:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2598); goto B2598 end else begin D.Step(2597); goto B2597 end;
  B2597:
    D.ReturnFrame();
    Exit;
  B2598:
    PC := 2600;
    D.Enter(16,D.Frame^);
    Exit;
  B2600:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+14)] := v1;
    D.Words[D.Check(D.Frame^+18)] := 0;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+16)] := v3;
    begin D.Step(2616); goto B2616 end;
  B2616:
    v1 := D.Words[D.Global(37)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2621;
    D.Enter(9,D.Frame^);
    Exit;
  B2621:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2703); goto B2703 end else begin D.Step(2627); goto B2627 end;
  B2627:
    v1 := D.Words[D.Global(27)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(27)] := v2;
    v3 := D.Words[D.Global(8)];
    if v3=0 then begin D.Step(2638); goto B2638 end else begin D.Step(2636); goto B2636 end;
  B2636:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2638;
    D.Enter(15,D.Frame^);
    Exit;
  B2638:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(2682); goto B2682 end else begin D.Step(2641); goto B2641 end;
  B2641:
    v1 := D.Words[D.Global(37)];
    v2 := D.Words[D.Global(38)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2649;
    D.Enter(18,D.Frame^);
    Exit;
  B2649:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2652;
    D.Enter(21,D.Frame^);
    Exit;
  B2652:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2671); goto B2671 end else begin D.Step(2654); goto B2654 end;
  B2654:
    v1 := D.Words[D.Global(34)];
    v2 := D.Words[D.Global(35)];
    v3 := D.Words[D.Global(35)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 2663;
    D.Enter(18,D.Frame^);
    Exit;
  B2663:
    v1 := D.Words[D.Global(29)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(29)] := v2;
    begin D.Step(2691); goto B2691 end;
  B2671:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Global(33)];
    v3 := D.Words[D.Global(33)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 2680;
    D.Enter(18,D.Frame^);
    Exit;
  B2680:
    begin D.Step(2691); goto B2691 end;
  B2682:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Global(32)];
    v3 := D.Words[D.Global(33)];
    v4 := D.Words[D.Global(33)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2691;
    D.Enter(20,D.Frame^);
    Exit;
  B2691:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2696); goto B2696 end else begin D.Step(2695); goto B2695 end;
  B2695:
    D.ReturnFrame();
    Exit;
  B2696:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Global(33)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(2745); goto B2745 end;
  B2703:
    v1 := D.Words[D.Global(8)];
    if v1=0 then begin D.Step(2710); goto B2710 end else begin D.Step(2706); goto B2706 end;
  B2706:
    D.ResultWord(4096);
    PC := 2710;
    D.Enter(15,D.Frame^);
    Exit;
  B2710:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(2734); goto B2734 end else begin D.Step(2713); goto B2713 end;
  B2713:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := Ord(v1 > 4096);
    if v2=0 then begin D.Step(2726); goto B2726 end else begin D.Step(2722); goto B2722 end;
  B2722:
    D.Words[D.Check(D.Frame^+15)] := 4096;
    begin D.Step(2726); goto B2726 end;
  B2726:
    v1 := D.Words[D.Global(37)];
    v2 := D.Words[D.Global(38)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2734;
    D.Enter(18,D.Frame^);
    Exit;
  B2734:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 4096);
    if v2=0 then begin D.Step(2745); goto B2745 end else begin D.Step(2741); goto B2741 end;
  B2741:
    D.Words[D.Check(D.Frame^+12)] := 4096;
    begin D.Step(2745); goto B2745 end;
  B2745:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2756); goto B2756 end end else begin D.Step(2750); goto B2750 end;
  B2750:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(33)];
    v5 := Ord(v3 < v4);
    D.ResultWord(v5);
    begin D.Step(2756); goto B2756 end;
  B2756:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2616); goto B2616 end else begin D.Step(2758); goto B2758 end;
  B2758:
    PC := 2760;
    D.Enter(17,D.Frame^);
    Exit;
  B2760:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2616); goto B2616 end else begin D.Step(2762); goto B2762 end;
  B2762:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Global(27)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Global(28)] := v3;
    v4 := D.Words[D.Global(30)];
    v5 := D.Words[D.Global(29)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Global(30)] := v6;
    v7 := D.Words[D.Global(31)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Global(31)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2783, B2794, B2795, B2815, B2823, B2831, B2846, B2848, B2854, B2860, B2867, B2871, B2878;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2783: goto B2783;
      2794: goto B2794;
      2795: goto B2795;
      2815: goto B2815;
      2823: goto B2823;
      2831: goto B2831;
      2846: goto B2846;
      2848: goto B2848;
      2854: goto B2854;
      2860: goto B2860;
      2867: goto B2867;
      2871: goto B2871;
      2878: goto B2878;
    else D.Trap('invalid continuation') end;
  B2783:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2795); goto B2795 end else begin D.Step(2794); goto B2794 end;
  B2794:
    D.ReturnFrame();
    Exit;
  B2795:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (9));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := D.Pool()+149;
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(1);
    PC := 2815;
    D.Invoke(D.Target(3),46);
    Exit;
  B2815:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2848); goto B2848 end else begin D.Step(2823); goto B2823 end;
  B2823:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := Ord(v1 <> 143);
    if v2=0 then begin D.Step(2848); goto B2848 end else begin D.Step(2831); goto B2831 end;
  B2831:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2846;
    D.Enter(3,D.Frame^);
    Exit;
  B2846:
    D.Release(2);
    begin D.Step(2848); goto B2848 end;
  B2848:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2860); goto B2860 end else begin D.Step(2854); goto B2854 end;
  B2854:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    D.ReturnFrame();
    Exit;
  B2860:
    D.ResultWord(2);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 2867;
    D.Invoke(D.Target(3),22);
    Exit;
  B2867:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    if v4=0 then begin D.Step(2878); goto B2878 end else begin D.Step(2871); goto B2871 end;
  B2871:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(160);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2878;
    D.Enter(1,D.Frame^);
    Exit;
  B2878:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2879, B2891, B2905;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2879: goto B2879;
      2891: goto B2891;
      2905: goto B2905;
    else D.Trap('invalid continuation') end;
  B2879:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(v5);
    PC := 2891;
    D.Invoke(D.Target(3),24);
    Exit;
  B2891:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+150;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2905;
    D.Enter(3,D.Frame^);
    Exit;
  B2905:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2909, B2921, B2935;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2909: goto B2909;
      2921: goto B2921;
      2935: goto B2935;
    else D.Trap('invalid continuation') end;
  B2909:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(v5);
    PC := 2921;
    D.Invoke(D.Target(3),24);
    Exit;
  B2921:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+153;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2935;
    D.Enter(3,D.Frame^);
    Exit;
  B2935:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2939, B2947, B2953, B2970, B2972, B2980, B2986, B3001, B3003;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2939: goto B2939;
      2947: goto B2947;
      2953: goto B2953;
      2970: goto B2970;
      2972: goto B2972;
      2980: goto B2980;
      2986: goto B2986;
      3001: goto B3001;
      3003: goto B3003;
    else D.Trap('invalid continuation') end;
  B2939:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(2972); goto B2972 end else begin D.Step(2947); goto B2947 end;
  B2947:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    PC := 2953;
    D.Invoke(D.Target(3),3);
    Exit;
  B2953:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+4;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2970;
    D.Enter(3,D.Frame^);
    Exit;
  B2970:
    D.Release(2);
    begin D.Step(2972); goto B2972 end;
  B2972:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3003); goto B3003 end else begin D.Step(2980); goto B2980 end;
  B2980:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 2986;
    D.Invoke(D.Target(3),3);
    Exit;
  B2986:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+4;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3001;
    D.Enter(3,D.Frame^);
    Exit;
  B3001:
    D.Release(2);
    begin D.Step(3003); goto B3003 end;
  B3003:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B3004, B3027, B3044, B3053, B3057, B3064, B3071, B3079, B3085, B3090, B3095, B3099, B3101, B3103, B3104, B3109, B3116, B3119, B3120, B3122, B3131, B3135, B3137, B3150, B3153, B3156, B3157, B3159, B3161, B3164, B3169, B3171, B3174, B3179, B3181, B3183, B3184, B3187, B3192, B3210, B3212, B3215, B3222, B3229, B3233, B3235, B3236, B3239, B3241, B3246, B3251, B3254, B3261, B3264, B3266, B3267, B3270, B3279, B3283, B3290, B3309, B3313, B3329, B3331, B3341, B3345, B3348, B3349, B3351, B3355, B3357, B3360, B3370, B3373, B3386, B3388, B3391, B3404, B3406, B3409;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3004: goto B3004;
      3027: goto B3027;
      3044: goto B3044;
      3053: goto B3053;
      3057: goto B3057;
      3064: goto B3064;
      3071: goto B3071;
      3079: goto B3079;
      3085: goto B3085;
      3090: goto B3090;
      3095: goto B3095;
      3099: goto B3099;
      3101: goto B3101;
      3103: goto B3103;
      3104: goto B3104;
      3109: goto B3109;
      3116: goto B3116;
      3119: goto B3119;
      3120: goto B3120;
      3122: goto B3122;
      3131: goto B3131;
      3135: goto B3135;
      3137: goto B3137;
      3150: goto B3150;
      3153: goto B3153;
      3156: goto B3156;
      3157: goto B3157;
      3159: goto B3159;
      3161: goto B3161;
      3164: goto B3164;
      3169: goto B3169;
      3171: goto B3171;
      3174: goto B3174;
      3179: goto B3179;
      3181: goto B3181;
      3183: goto B3183;
      3184: goto B3184;
      3187: goto B3187;
      3192: goto B3192;
      3210: goto B3210;
      3212: goto B3212;
      3215: goto B3215;
      3222: goto B3222;
      3229: goto B3229;
      3233: goto B3233;
      3235: goto B3235;
      3236: goto B3236;
      3239: goto B3239;
      3241: goto B3241;
      3246: goto B3246;
      3251: goto B3251;
      3254: goto B3254;
      3261: goto B3261;
      3264: goto B3264;
      3266: goto B3266;
      3267: goto B3267;
      3270: goto B3270;
      3279: goto B3279;
      3283: goto B3283;
      3290: goto B3290;
      3309: goto B3309;
      3313: goto B3313;
      3329: goto B3329;
      3331: goto B3331;
      3341: goto B3341;
      3345: goto B3345;
      3348: goto B3348;
      3349: goto B3349;
      3351: goto B3351;
      3355: goto B3355;
      3357: goto B3357;
      3360: goto B3360;
      3370: goto B3370;
      3373: goto B3373;
      3386: goto B3386;
      3388: goto B3388;
      3391: goto B3391;
      3404: goto B3404;
      3406: goto B3406;
      3409: goto B3409;
    else D.Trap('invalid continuation') end;
  B3004:
    D.SaveValues();
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^-4)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Pool()+156;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 3027;
    D.Invoke(D.Target(3),46);
    Exit;
  B3027:
    D.Release(1);
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3044;
    D.Enter(3,D.Frame^);
    Exit;
  B3044:
    D.Release(2);
    D.ResultWord(18);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3053;
    D.Invoke(D.Target(3),22);
    Exit;
  B3053:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    if v4=0 then begin D.Step(3064); goto B3064 end else begin D.Step(3057); goto B3057 end;
  B3057:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(142);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3064;
    D.Enter(1,D.Frame^);
    Exit;
  B3064:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3071;
    D.Enter(25,D.Frame^);
    Exit;
  B3071:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3079;
    D.Enter(24,D.Frame^);
    Exit;
  B3079:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Global(13)];
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3099); goto B3099 end end else begin D.Step(3085); goto B3085 end;
  B3085:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3099); goto B3099 end end else begin D.Step(3090); goto B3090 end;
  B3090:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3099); goto B3099 end end else begin D.Step(3095); goto B3095 end;
  B3095:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(16)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(3099); goto B3099 end;
  B3099:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3104); goto B3104 end else begin D.Step(3101); goto B3101 end;
  B3101:
    PC := 3103;
    D.Enter(26,D.Frame^);
    Exit;
  B3103:
    D.ReturnFrame();
    Exit;
  B3104:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3109;
    D.Enter(6,D.Frame^);
    Exit;
  B3109:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(9)];
    if v2=0 then begin D.Step(3246); goto B3246 end else begin D.Step(3116); goto B3116 end;
  B3116:
    v1 := D.Words[D.Global(4)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3120); goto B3120 end end else begin D.Step(3119); goto B3119 end;
  B3119:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    begin D.Step(3120); goto B3120 end;
  B3120:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3137); goto B3137 end else begin D.Step(3122); goto B3122 end;
  B3122:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3137); goto B3137 end else begin D.Step(3131); goto B3131 end;
  B3131:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3135;
    D.Enter(12,D.Frame^);
    Exit;
  B3135:
    begin D.Step(3150); goto B3150 end;
  B3137:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 3150;
    D.Invoke(D.Target(2),10);
    Exit;
  B3150:
    v1 := D.Words[D.Global(4)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3157); goto B3157 end end else begin D.Step(3153); goto B3153 end;
  B3153:
    v1 := D.Words[D.Global(5)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3157); goto B3157 end end else begin D.Step(3156); goto B3156 end;
  B3156:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    begin D.Step(3157); goto B3157 end;
  B3157:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3161); goto B3161 end else begin D.Step(3159); goto B3159 end;
  B3159:
    PC := 3161;
    D.Enter(23,D.Frame^);
    Exit;
  B3161:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(3169); goto B3169 end end else begin D.Step(3164); goto B3164 end;
  B3164:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(3169); goto B3169 end;
  B3169:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3179); goto B3179 end end else begin D.Step(3171); goto B3171 end;
  B3171:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(3184); goto B3184 end else begin D.Step(3174); goto B3174 end;
  B3174:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(3179); goto B3179 end;
  B3179:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3184); goto B3184 end else begin D.Step(3181); goto B3181 end;
  B3181:
    PC := 3183;
    D.Enter(26,D.Frame^);
    Exit;
  B3183:
    D.ReturnFrame();
    Exit;
  B3184:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(3212); goto B3212 end else begin D.Step(3187); goto B3187 end;
  B3187:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 3192;
    D.Invoke(D.Target(3),3);
    Exit;
  B3192:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Pool()+118;
    v3 := D.Reserve(0);
    v4 := D.Pool()+4;
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v5);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3210;
    D.Enter(3,D.Frame^);
    Exit;
  B3210:
    D.Release(2);
    begin D.Step(3212); goto B3212 end;
  B3212:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(3236); goto B3236 end else begin D.Step(3215); goto B3215 end;
  B3215:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(3236); goto B3236 end else begin D.Step(3222); goto B3222 end;
  B3222:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3229;
    D.Enter(25,D.Frame^);
    Exit;
  B3229:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <= v2);
    if v4=0 then begin D.Step(3236); goto B3236 end else begin D.Step(3233); goto B3233 end;
  B3233:
    PC := 3235;
    D.Enter(26,D.Frame^);
    Exit;
  B3235:
    D.ReturnFrame();
    Exit;
  B3236:
    PC := 3239;
    D.Invoke(D.Target(11),7);
    Exit;
  B3239:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3246); goto B3246 end else begin D.Step(3241); goto B3241 end;
  B3241:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(18)] := 1;
    begin D.Step(3246); goto B3246 end;
  B3246:
    v1 := D.Words[D.Global(25)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3267); goto B3267 end else begin D.Step(3251); goto B3251 end;
  B3251:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(3267); goto B3267 end else begin D.Step(3254); goto B3254 end;
  B3254:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3261;
    D.Enter(7,D.Frame^);
    Exit;
  B3261:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3267); goto B3267 end else begin D.Step(3264); goto B3264 end;
  B3264:
    PC := 3266;
    D.Enter(26,D.Frame^);
    Exit;
  B3266:
    D.ReturnFrame();
    Exit;
  B3267:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(3331); goto B3331 end else begin D.Step(3270); goto B3270 end;
  B3270:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3283); goto B3283 end else begin D.Step(3279); goto B3279 end;
  B3279:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3283;
    D.Enter(12,D.Frame^);
    Exit;
  B3283:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3331); goto B3331 end else begin D.Step(3290); goto B3290 end;
  B3290:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+9);
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v9);
    PC := 3309;
    D.Invoke(D.Target(3),18);
    Exit;
  B3309:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 3313;
    D.Invoke(D.Target(3),47);
    Exit;
  B3313:
    D.Release(2);
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+157;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3329;
    D.Enter(3,D.Frame^);
    Exit;
  B3329:
    D.Release(2);
    begin D.Step(3331); goto B3331 end;
  B3331:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3341;
    D.Enter(14,D.Frame^);
    Exit;
  B3341:
    D.Release(1);
    PC := 3345;
    D.Enter(26,D.Frame^);
    Exit;
  B3345:
    v1 := D.Words[D.Global(10)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3349); goto B3349 end end else begin D.Step(3348); goto B3348 end;
  B3348:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    begin D.Step(3349); goto B3349 end;
  B3349:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3409); goto B3409 end else begin D.Step(3351); goto B3351 end;
  B3351:
    v1 := D.Words[D.Global(18)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(3357); goto B3357 end end else begin D.Step(3355); goto B3355 end;
  B3355:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    begin D.Step(3357); goto B3357 end;
  B3357:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3409); goto B3409 end else begin D.Step(3360); goto B3360 end;
  B3360:
    v1 := D.Pool()+159;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3370;
    D.Invoke(D.Target(7),12);
    Exit;
  B3370:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(3388); goto B3388 end else begin D.Step(3373); goto B3373 end;
  B3373:
    v1 := D.Pool()+161;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(27)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3386;
    D.Invoke(D.Target(7),12);
    Exit;
  B3386:
    D.Release(1);
    begin D.Step(3388); goto B3388 end;
  B3388:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(3406); goto B3406 end else begin D.Step(3391); goto B3391 end;
  B3391:
    v1 := D.Pool()+164;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(29)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3404;
    D.Invoke(D.Target(7),12);
    Exit;
  B3404:
    D.Release(1);
    begin D.Step(3406); goto B3406 end;
  B3406:
    PC := 3409;
    D.Invoke(D.Target(7),4);
    Exit;
  B3409:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3410, B3433, B3436, B3441, B3443, B3446, B3455, B3479, B3488, B3495, B3508, B3514, B3518, B3523, B3533, B3535, B3539, B3550, B3559, B3568, B3577, B3579, B3591, B3599, B3606, B3615, B3634, B3638, B3641, B3644, B3646, B3649, B3654;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3410: goto B3410;
      3433: goto B3433;
      3436: goto B3436;
      3441: goto B3441;
      3443: goto B3443;
      3446: goto B3446;
      3455: goto B3455;
      3479: goto B3479;
      3488: goto B3488;
      3495: goto B3495;
      3508: goto B3508;
      3514: goto B3514;
      3518: goto B3518;
      3523: goto B3523;
      3533: goto B3533;
      3535: goto B3535;
      3539: goto B3539;
      3550: goto B3550;
      3559: goto B3559;
      3568: goto B3568;
      3577: goto B3577;
      3579: goto B3579;
      3591: goto B3591;
      3599: goto B3599;
      3606: goto B3606;
      3615: goto B3615;
      3634: goto B3634;
      3638: goto B3638;
      3641: goto B3641;
      3644: goto B3644;
      3646: goto B3646;
      3649: goto B3649;
      3654: goto B3654;
    else D.Trap('invalid continuation') end;
  B3410:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Global(19);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 3433;
    D.Invoke(D.Target(2),1);
    Exit;
  B3433:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3436;
    D.Enter(2,D.Frame^);
    Exit;
  B3436:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    PC := 3441;
    D.Invoke(D.Target(2),5);
    Exit;
  B3441:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3646); goto B3646 end else begin D.Step(3443); goto B3443 end;
  B3443:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3446;
    D.Enter(2,D.Frame^);
    Exit;
  B3446:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3455;
    D.Invoke(D.Target(2),7);
    Exit;
  B3455:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v2=0);
    D.Words[D.Global(25)] := v3;
    D.Words[D.Global(26)] := 0;
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Global(21)];
    v6 := D.Words[D.Global(23)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(255);
    D.ResultWord(v6);
    D.ResultWord(255);
    PC := 3479;
    D.Invoke(D.Target(2),10);
    Exit;
  B3479:
    v1 := D.Words[D.Global(23)];
    v2 := D.Pool()+168;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3495); goto B3495 end else begin D.Step(3488); goto B3488 end;
  B3488:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(131);
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3495;
    D.Enter(1,D.Frame^);
    Exit;
  B3495:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Global(23)];
    v3 := D.Pool()+169;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3508;
    D.Invoke(D.Target(3),1);
    Exit;
  B3508:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3518); goto B3518 end else begin D.Step(3514); goto B3514 end;
  B3514:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3518); goto B3518 end;
  B3518:
    v1 := D.Words[D.Global(26)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3638); goto B3638 end else begin D.Step(3523); goto B3523 end;
  B3523:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 3533;
    D.Invoke(D.Target(2),9);
    Exit;
  B3533:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3638); goto B3638 end else begin D.Step(3535); goto B3535 end;
  B3535:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 3539;
    D.Enter(2,D.Frame^);
    Exit;
  B3539:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+170;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := v4 and (2);
    if v5=0 then begin D.Step(3559); goto B3559 end else begin D.Step(3550); goto B3550 end;
  B3550:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+171;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 3559;
    D.Invoke(D.Target(8),2);
    Exit;
  B3559:
    v1 := D.Words[D.Global(20)];
    v2 := D.Pool()+172;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3579); goto B3579 end else begin D.Step(3568); goto B3568 end;
  B3568:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 3577;
    D.Invoke(D.Target(8),3);
    Exit;
  B3577:
    begin D.Step(3606); goto B3606 end;
  B3579:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 3591;
    D.Invoke(D.Target(2),10);
    Exit;
  B3591:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+173;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3606); goto B3606 end else begin D.Step(3599); goto B3599 end;
  B3599:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(131);
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 3606;
    D.Enter(1,D.Frame^);
    Exit;
  B3606:
    v1 := D.Reserve(4);
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v2);
    PC := 3615;
    D.Invoke(D.Target(2),6);
    Exit;
  B3615:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Argument();
    v5 := D.Check(D.Frame^+6);
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    D.Words[D.Check(Int64(v4)+2)] := 31;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(31);
    D.ResultWord(v8);
    D.ResultWord(3);
    PC := 3634;
    D.Enter(22,D.Frame^);
    Exit;
  B3634:
    D.Release(4);
    begin D.Step(3518); goto B3518 end;
  B3638:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3641;
    D.Enter(2,D.Frame^);
    Exit;
  B3641:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 3644;
    D.Enter(13,D.Frame^);
    Exit;
  B3644:
    begin D.Step(3436); goto B3436 end;
  B3646:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3649;
    D.Enter(2,D.Frame^);
    Exit;
  B3649:
    v1 := D.Global(19);
    D.ResultWord(v1);
    PC := 3654;
    D.Invoke(D.Target(2),16);
    Exit;
  B3654:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B3655, B3666, B3670;
  var v1, v2: LongInt;
  begin
    case PC of
      3655: goto B3655;
      3666: goto B3666;
      3670: goto B3670;
    else D.Trap('invalid continuation') end;
  B3655:
    v1 := D.Pool()+174;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3666;
    D.Invoke(D.Target(7),12);
    Exit;
  B3666:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3670:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3671, B3684, B3694, B3696, B3702, B3706, B3716, B3718, B3725, B3727, B3741, B3747, B3758, B3760, B3762, B3771;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3671: goto B3671;
      3684: goto B3684;
      3694: goto B3694;
      3696: goto B3696;
      3702: goto B3702;
      3706: goto B3706;
      3716: goto B3716;
      3718: goto B3718;
      3725: goto B3725;
      3727: goto B3727;
      3741: goto B3741;
      3747: goto B3747;
      3758: goto B3758;
      3760: goto B3760;
      3762: goto B3762;
      3771: goto B3771;
    else D.Trap('invalid continuation') end;
  B3671:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(3771); goto B3771 end else begin D.Step(3684); goto B3684 end;
  B3684:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3696); goto B3696 end else begin D.Step(3694); goto B3694 end;
  B3694:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3696:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 36);
    if v2=0 then begin D.Step(3762); goto B3762 end else begin D.Step(3702); goto B3702 end;
  B3702:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3716); goto B3716 end end else begin D.Step(3706); goto B3706 end;
  B3706:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 92);
    D.ResultWord(v6);
    begin D.Step(3716); goto B3716 end;
  B3716:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3762); goto B3762 end else begin D.Step(3718); goto B3718 end;
  B3718:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3727); goto B3727 end else begin D.Step(3725); goto B3725 end;
  B3725:
    PC := 3727;
    D.Enter(29,D.Frame^);
    Exit;
  B3727:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := Ord(v5 <> 64);
    if v6=0 then begin D.Step(3760); goto B3760 end else begin D.Step(3741); goto B3741 end;
  B3741:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(3760); goto B3760 end else begin D.Step(3747); goto B3747 end;
  B3747:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (48));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1023) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3760); goto B3760 end else begin D.Step(3758); goto B3758 end;
  B3758:
    PC := 3760;
    D.Enter(29,D.Frame^);
    Exit;
  B3760:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3762:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3684); goto B3684 end else begin D.Step(3771); goto B3771 end;
  B3771:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3773, B3788, B3797, B3807, B3811, B3819, B3824, B3835, B3839, B3849, B3859, B3870, B3885, B3896, B3901, B3907, B3914, B3923, B3926, B3929, B3939, B3961, B3962, B3966, B3967, B3982, B3990, B3992, B3994, B3995, B4011, B4019, B4020, B4026, B4030, B4035, B4059, B4064;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3773: goto B3773;
      3788: goto B3788;
      3797: goto B3797;
      3807: goto B3807;
      3811: goto B3811;
      3819: goto B3819;
      3824: goto B3824;
      3835: goto B3835;
      3839: goto B3839;
      3849: goto B3849;
      3859: goto B3859;
      3870: goto B3870;
      3885: goto B3885;
      3896: goto B3896;
      3901: goto B3901;
      3907: goto B3907;
      3914: goto B3914;
      3923: goto B3923;
      3926: goto B3926;
      3929: goto B3929;
      3939: goto B3939;
      3961: goto B3961;
      3962: goto B3962;
      3966: goto B3966;
      3967: goto B3967;
      3982: goto B3982;
      3990: goto B3990;
      3992: goto B3992;
      3994: goto B3994;
      3995: goto B3995;
      4011: goto B4011;
      4019: goto B4019;
      4020: goto B4020;
      4026: goto B4026;
      4030: goto B4030;
      4035: goto B4035;
      4059: goto B4059;
      4064: goto B4064;
    else D.Trap('invalid continuation') end;
  B3773:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3788;
    D.Invoke(D.Target(8),1);
    Exit;
  B3788:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := LongInt(Int64(v1) + (3));
    v3 := Ord(v2 >= 255);
    if v3=0 then begin D.Step(3811); goto B3811 end else begin D.Step(3797); goto B3797 end;
  B3797:
    v1 := D.Pool()+180;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3807;
    D.Invoke(D.Target(7),12);
    Exit;
  B3807:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3811:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3819;
    D.Invoke(D.Target(8),3);
    Exit;
  B3819:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3835); goto B3835 end end else begin D.Step(3824); goto B3824 end;
  B3824:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 47);
    D.ResultWord(v5);
    begin D.Step(3835); goto B3835 end;
  B3835:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(3849); goto B3849 end else begin D.Step(3839); goto B3839 end;
  B3839:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+184;
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 3849;
    D.Invoke(D.Target(8),2);
    Exit;
  B3849:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3859;
    D.Invoke(D.Target(8),3);
    Exit;
  B3859:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 3870;
    D.Invoke(D.Target(3),55);
    Exit;
  B3870:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Pool()+185;
    D.Store(v3);
    v4 := D.Words[D.Global(21)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3885;
    D.Enter(3,D.Frame^);
    Exit;
  B3885:
    D.Release(2);
    v1 := D.Words[D.Global(21)];
    v2 := D.Pool()+188;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3901); goto B3901 end else begin D.Step(3896); goto B3896 end;
  B3896:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v1)+0)] := 46;
    begin D.Step(3901); goto B3901 end;
  B3901:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3907;
    D.Enter(28,D.Frame^);
    Exit;
  B3907:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(20)];
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 3914;
    D.Enter(28,D.Frame^);
    Exit;
  B3914:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Global(22)] := v2;
    v3 := D.Words[D.Global(6)];
    if v3=0 then begin D.Step(3962); goto B3962 end else begin D.Step(3923); goto B3923 end;
  B3923:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(3961); goto B3961 end else begin D.Step(3926); goto B3926 end;
  B3926:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(3961); goto B3961 end else begin D.Step(3929); goto B3929 end;
  B3929:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3939;
    D.Invoke(D.Target(8),3);
    Exit;
  B3939:
    v1 := D.Words[D.Global(20)];
    v2 := D.Pool()+189;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(23)];
    v5 := D.Words[D.Global(21)];
    D.ForwardWords(v4,v5,64);
    v6 := D.Global(22);
    v7 := D.Words[D.Global(21)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 3961;
    D.Enter(11,D.Frame^);
    Exit;
  B3961:
    D.ReturnFrame();
    Exit;
  B3962:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3967); goto B3967 end else begin D.Step(3966); goto B3966 end;
  B3966:
    D.ReturnFrame();
    Exit;
  B3967:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(21)];
    D.ForwardWords(v1,v2,64);
    v3 := D.Global(22);
    v4 := D.Words[D.Global(21)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 3982;
    D.Enter(11,D.Frame^);
    Exit;
  B3982:
    v1 := D.Words[D.Global(22)];
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3992); goto B3992 end end else begin D.Step(3990); goto B3990 end;
  B3990:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(3992); goto B3992 end;
  B3992:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3995); goto B3995 end else begin D.Step(3994); goto B3994 end;
  B3994:
    D.ReturnFrame();
    Exit;
  B3995:
    v1 := D.Words[D.Global(22)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Global(20)];
    v4 := D.Pool()+190;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 4011;
    D.Invoke(D.Target(3),46);
    Exit;
  B4011:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4020); goto B4020 end else begin D.Step(4019); goto B4019 end;
  B4019:
    D.ReturnFrame();
    Exit;
  B4020:
    D.ResultWord(2);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4026;
    D.Invoke(D.Target(3),22);
    Exit;
  B4026:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    if v4=0 then begin D.Step(4059); goto B4059 end else begin D.Step(4030); goto B4030 end;
  B4030:
    v1 := D.Global(22);
    D.ResultWord(v1);
    PC := 4035;
    D.Invoke(D.Target(3),3);
    Exit;
  B4035:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(22)] := v1;
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v2,v3,64);
    v4 := D.Words[D.Global(20)];
    v5 := D.Pool()+191;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Global(23)];
    v8 := D.Words[D.Global(21)];
    D.ForwardWords(v7,v8,64);
    D.ReturnFrame();
    Exit;
  B4059:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 4064;
    D.Invoke(D.Target(3),3);
    Exit;
  B4064:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B4065, B4076, B4087, B4098;
  var v1, v2: LongInt;
  begin
    case PC of
      4065: goto B4065;
      4076: goto B4076;
      4087: goto B4087;
      4098: goto B4098;
    else D.Trap('invalid continuation') end;
  B4065:
    v1 := D.Pool()+192;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(227);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4076;
    D.Invoke(D.Target(7),12);
    Exit;
  B4076:
    v1 := D.Pool()+249;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(209);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4087;
    D.Invoke(D.Target(7),12);
    Exit;
  B4087:
    v1 := D.Pool()+302;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(122);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4098;
    D.Invoke(D.Target(7),12);
    Exit;
  B4098:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B4099, B4112, B4118, B4119, B4130, B4134;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4099: goto B4099;
      4112: goto B4112;
      4118: goto B4118;
      4119: goto B4119;
      4130: goto B4130;
      4134: goto B4134;
    else D.Trap('invalid continuation') end;
  B4099:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4112;
    D.Invoke(D.Target(12),11);
    Exit;
  B4112:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4119); goto B4119 end else begin D.Step(4118); goto B4118 end;
  B4118:
    D.ReturnFrame();
    Exit;
  B4119:
    v1 := D.Pool()+333;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4130;
    D.Invoke(D.Target(7),12);
    Exit;
  B4130:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4134:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B4135, B4155, B4164, B4173, B4181, B4189, B4197, B4205, B4214, B4222, B4230, B4234, B4237, B4248, B4252, B4261, B4263, B4268, B4270, B4272, B4281, B4283, B4288, B4290, B4295, B4304, B4306, B4311, B4313, B4315, B4324, B4326, B4331, B4333, B4339, B4345, B4348, B4350, B4361, B4365;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4135: goto B4135;
      4155: goto B4155;
      4164: goto B4164;
      4173: goto B4173;
      4181: goto B4181;
      4189: goto B4189;
      4197: goto B4197;
      4205: goto B4205;
      4214: goto B4214;
      4222: goto B4222;
      4230: goto B4230;
      4234: goto B4234;
      4237: goto B4237;
      4248: goto B4248;
      4252: goto B4252;
      4261: goto B4261;
      4263: goto B4263;
      4268: goto B4268;
      4270: goto B4270;
      4272: goto B4272;
      4281: goto B4281;
      4283: goto B4283;
      4288: goto B4288;
      4290: goto B4290;
      4295: goto B4295;
      4304: goto B4304;
      4306: goto B4306;
      4311: goto B4311;
      4313: goto B4313;
      4315: goto B4315;
      4324: goto B4324;
      4326: goto B4326;
      4331: goto B4331;
      4333: goto B4333;
      4339: goto B4339;
      4345: goto B4345;
      4348: goto B4348;
      4350: goto B4350;
      4361: goto B4361;
      4365: goto B4365;
    else D.Trap('invalid continuation') end;
  B4135:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.ResultWord(45);
    D.ResultWord(113);
    PC := 4155;
    D.Invoke(D.Target(9),3);
    Exit;
  B4155:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(2)] := v2;
    D.ResultWord(45);
    D.ResultWord(114);
    PC := 4164;
    D.Invoke(D.Target(9),3);
    Exit;
  B4164:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(3)] := v2;
    D.ResultWord(45);
    D.ResultWord(100);
    PC := 4173;
    D.Invoke(D.Target(9),3);
    Exit;
  B4173:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.ResultWord(45);
    D.ResultWord(111);
    PC := 4181;
    D.Invoke(D.Target(9),3);
    Exit;
  B4181:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    D.ResultWord(45);
    D.ResultWord(120);
    PC := 4189;
    D.Invoke(D.Target(9),3);
    Exit;
  B4189:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    D.ResultWord(45);
    D.ResultWord(109);
    PC := 4197;
    D.Invoke(D.Target(9),3);
    Exit;
  B4197:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    D.ResultWord(45);
    D.ResultWord(98);
    PC := 4205;
    D.Invoke(D.Target(9),3);
    Exit;
  B4205:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(8)] := v2;
    D.ResultWord(45);
    D.ResultWord(97);
    PC := 4214;
    D.Invoke(D.Target(9),3);
    Exit;
  B4214:
    v1 := D.Argument();
    D.Words[D.Global(12)] := v1;
    D.ResultWord(45);
    D.ResultWord(112);
    PC := 4222;
    D.Invoke(D.Target(9),3);
    Exit;
  B4222:
    v1 := D.Argument();
    D.Words[D.Global(10)] := v1;
    D.ResultWord(45);
    D.ResultWord(99);
    PC := 4230;
    D.Invoke(D.Target(9),3);
    Exit;
  B4230:
    v1 := D.Argument();
    D.Words[D.Global(11)] := v1;
    v2 := D.Words[D.Global(5)];
    if v2=0 then begin D.Step(4252); goto B4252 end else begin D.Step(4234); goto B4234 end;
  B4234:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(4252); goto B4252 end else begin D.Step(4237); goto B4237 end;
  B4237:
    v1 := D.Pool()+341;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4248;
    D.Invoke(D.Target(7),12);
    Exit;
  B4248:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4252:
    v1 := D.Pool()+350;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 4261;
    D.Invoke(D.Target(9),4);
    Exit;
  B4261:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4270); goto B4270 end else begin D.Step(4263); goto B4263 end;
  B4263:
    v1 := D.Global(13);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4268;
    D.Enter(33,D.Frame^);
    Exit;
  B4268:
    begin D.Step(4272); goto B4272 end;
  B4270:
    D.Words[D.Global(13)] := 0;
    begin D.Step(4272); goto B4272 end;
  B4272:
    v1 := D.Pool()+352;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 4281;
    D.Invoke(D.Target(9),4);
    Exit;
  B4281:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4290); goto B4290 end else begin D.Step(4283); goto B4283 end;
  B4283:
    v1 := D.Global(14);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4288;
    D.Enter(33,D.Frame^);
    Exit;
  B4288:
    begin D.Step(4295); goto B4295 end;
  B4290:
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Global(14)] := v2;
    begin D.Step(4295); goto B4295 end;
  B4295:
    v1 := D.Pool()+354;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 4304;
    D.Invoke(D.Target(9),4);
    Exit;
  B4304:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4313); goto B4313 end else begin D.Step(4306); goto B4306 end;
  B4306:
    v1 := D.Global(15);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4311;
    D.Enter(33,D.Frame^);
    Exit;
  B4311:
    begin D.Step(4315); goto B4315 end;
  B4313:
    D.Words[D.Global(15)] := 0;
    begin D.Step(4315); goto B4315 end;
  B4315:
    v1 := D.Pool()+356;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    PC := 4324;
    D.Invoke(D.Target(9),4);
    Exit;
  B4324:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4333); goto B4333 end else begin D.Step(4326); goto B4326 end;
  B4326:
    v1 := D.Global(16);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4331;
    D.Enter(33,D.Frame^);
    Exit;
  B4331:
    begin D.Step(4339); goto B4339 end;
  B4333:
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Global(16)] := v2;
    begin D.Step(4339); goto B4339 end;
  B4339:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4348); goto B4348 end end else begin D.Step(4345); goto B4345 end;
  B4345:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(4348); goto B4348 end;
  B4348:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4365); goto B4365 end else begin D.Step(4350); goto B4350 end;
  B4350:
    v1 := D.Pool()+358;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4361;
    D.Invoke(D.Target(7),12);
    Exit;
  B4361:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4365:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B4366, B4375, B4393, B4396, B4398, B4401, B4403, B4406, B4424, B4433, B4436, B4442, B4448, B4457, B4461, B4462, B4466, B4470, B4481, B4484, B4489, B4491;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4366: goto B4366;
      4375: goto B4375;
      4393: goto B4393;
      4396: goto B4396;
      4398: goto B4398;
      4401: goto B4401;
      4403: goto B4403;
      4406: goto B4406;
      4424: goto B4424;
      4433: goto B4433;
      4436: goto B4436;
      4442: goto B4442;
      4448: goto B4448;
      4457: goto B4457;
      4461: goto B4461;
      4462: goto B4462;
      4466: goto B4466;
      4470: goto B4470;
      4481: goto B4481;
      4484: goto B4484;
      4489: goto B4489;
      4491: goto B4491;
    else D.Trap('invalid continuation') end;
  B4366:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 4375;
    D.Enter(32,D.Frame^);
    Exit;
  B4375:
    D.Words[D.Global(31)] := 0;
    D.Words[D.Global(28)] := 0;
    D.Words[D.Global(30)] := 0;
    v1 := D.Pool()+363;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 4393;
    D.Invoke(D.Target(9),4);
    Exit;
  B4393:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4403); goto B4403 end else begin D.Step(4396); goto B4396 end;
  B4396:
    PC := 4398;
    D.Enter(31,D.Frame^);
    Exit;
  B4398:
    D.Finished^ := True;
    Exit;
  B4401:
    begin D.Step(4406); goto B4406 end;
  B4403:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4406;
    D.Enter(8,D.Frame^);
    Exit;
  B4406:
    v1 := D.Global(37);
    v2 := D.Global(38);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(33)];
    v5 := LongInt(Int64(4096) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 4424;
    D.Invoke(D.Target(10),3);
    Exit;
  B4424:
    v1 := D.Pool()+364;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 4433;
    D.Invoke(D.Target(9),5);
    Exit;
  B4433:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4442); goto B4442 end else begin D.Step(4436); goto B4436 end;
  B4436:
    D.Words[D.Global(39)] := 30;
    begin D.Step(4448); goto B4448 end;
  B4442:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (255);
    D.Words[D.Global(39)] := v2;
    begin D.Step(4448); goto B4448 end;
  B4448:
    v1 := D.Pool()+365;
    v2 := D.Global(34);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 4457;
    D.Invoke(D.Target(9),4);
    Exit;
  B4457:
    v1 := D.Argument();
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Global(11)];
    if v2=0 then begin D.ResultWord(0); begin D.Step(4462); goto B4462 end end else begin D.Step(4461); goto B4461 end;
  B4461:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    begin D.Step(4462); goto B4462 end;
  B4462:
    v1 := D.Argument();
    D.Words[D.Global(11)] := v1;
    v2 := D.Words[D.Global(9)];
    if v2=0 then begin D.Step(4470); goto B4470 end else begin D.Step(4466); goto B4466 end;
  B4466:
    D.Words[D.Global(12)] := 1;
    begin D.Step(4481); goto B4481 end;
  B4470:
    v1 := D.Global(34);
    v2 := D.Global(35);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    begin D.Step(4481); goto B4481 end;
  B4481:
    PC := 4484;
    D.Invoke(D.Target(11),7);
    Exit;
  B4484:
    v1 := D.Argument();
    D.Words[D.Global(18)] := v1;
    if v1=0 then begin D.Step(4491); goto B4491 end else begin D.Step(4489); goto B4489 end;
  B4489:
    D.Words[D.Global(2)] := 0;
    begin D.Step(4491); goto B4491 end;
  B4491:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4492, B4525, B4529, B4536, B4538, B4541, B4548, B4554, B4571, B4573, B4590, B4605, B4623, B4635, B4638, B4639, B4641, B4645, B4647, B4650, B4654, B4663, B4666, B4676, B4679, B4692, B4694, B4697, B4710, B4712, B4725, B4727;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4492: goto B4492;
      4525: goto B4525;
      4529: goto B4529;
      4536: goto B4536;
      4538: goto B4538;
      4541: goto B4541;
      4548: goto B4548;
      4554: goto B4554;
      4571: goto B4571;
      4573: goto B4573;
      4590: goto B4590;
      4605: goto B4605;
      4623: goto B4623;
      4635: goto B4635;
      4638: goto B4638;
      4639: goto B4639;
      4641: goto B4641;
      4645: goto B4645;
      4647: goto B4647;
      4650: goto B4650;
      4654: goto B4654;
      4663: goto B4663;
      4666: goto B4666;
      4676: goto B4676;
      4679: goto B4679;
      4692: goto B4692;
      4694: goto B4694;
      4697: goto B4697;
      4710: goto B4710;
      4712: goto B4712;
      4725: goto B4725;
      4727: goto B4727;
    else D.Trap('invalid continuation') end;
  B4492:
    D.Words[D.Global(19)] := 2147483520;
    D.Words[D.Global(22)] := 2147483520;
    D.Words[D.Global(32)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(33)] := v1;
    D.Words[D.Global(34)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(35)] := v2;
    D.Words[D.Global(37)] := 2147483520;
    v3 := -(1);
    D.Words[D.Global(38)] := v3;
    v4 := D.ExternalWord(D.Target(7),7);
    D.ResultWord(v4);
    PC := 4525;
    D.Invoke(D.Target(7),6);
    Exit;
  B4525:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    PC := 4529;
    D.Enter(34,D.Frame^);
    Exit;
  B4529:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4541); goto B4541 end else begin D.Step(4536); goto B4536 end;
  B4536:
    PC := 4538;
    D.Enter(31,D.Frame^);
    Exit;
  B4538:
    D.Finished^ := True;
    Exit;
  B4541:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(4573); goto B4573 end else begin D.Step(4548); goto B4548 end;
  B4548:
    v1 := D.Pool()+366;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4554;
    D.Enter(30,D.Frame^);
    Exit;
  B4554:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4571;
    D.Enter(27,D.Frame^);
    Exit;
  B4571:
    begin D.Step(4635); goto B4635 end;
  B4573:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    if (v2<0) or (v2>v2) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4590;
    D.Enter(30,D.Frame^);
    Exit;
  B4590:
    D.Words[D.Global(40)] := 0;
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(41)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4635); goto B4635 end else begin D.Step(4605); goto B4605 end;
  B4605:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.Words[D.Global(40)];
    v3 := D.ExternalWord(D.Target(9),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4623;
    D.Enter(27,D.Frame^);
    Exit;
  B4623:
    v1 := D.Words[D.Global(40)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(40)] := v2;
    v3 := D.Words[D.Global(41)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4605); goto B4605 end else begin D.Step(4635); goto B4635 end;
  B4635:
    v1 := D.Words[D.Global(10)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4639); goto B4639 end end else begin D.Step(4638); goto B4638 end;
  B4638:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    begin D.Step(4639); goto B4639 end;
  B4639:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4727); goto B4727 end else begin D.Step(4641); goto B4641 end;
  B4641:
    v1 := D.Words[D.Global(18)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(4647); goto B4647 end end else begin D.Step(4645); goto B4645 end;
  B4645:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    begin D.Step(4647); goto B4647 end;
  B4647:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4727); goto B4727 end else begin D.Step(4650); goto B4650 end;
  B4650:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(4666); goto B4666 end else begin D.Step(4654); goto B4654 end;
  B4654:
    v1 := D.ExternalWord(D.Target(5),5);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(60);
    PC := 4663;
    D.Invoke(D.Target(5),11);
    Exit;
  B4663:
    PC := 4666;
    D.Invoke(D.Target(5),3);
    Exit;
  B4666:
    v1 := D.Pool()+367;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4676;
    D.Invoke(D.Target(7),12);
    Exit;
  B4676:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(4694); goto B4694 end else begin D.Step(4679); goto B4679 end;
  B4679:
    v1 := D.Pool()+369;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(28)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4692;
    D.Invoke(D.Target(7),12);
    Exit;
  B4692:
    D.Release(1);
    begin D.Step(4694); goto B4694 end;
  B4694:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(4712); goto B4712 end else begin D.Step(4697); goto B4697 end;
  B4697:
    v1 := D.Pool()+372;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(30)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4710;
    D.Invoke(D.Target(7),12);
    Exit;
  B4710:
    D.Release(1);
    begin D.Step(4712); goto B4712 end;
  B4712:
    v1 := D.Pool()+376;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(31)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4725;
    D.Invoke(D.Target(7),12);
    Exit;
  B4725:
    D.Release(1);
    begin D.Step(4727); goto B4727 end;
  B4727:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    140..168: Routine1;
    169..232: Routine2;
    233..254: Routine3;
    255..415: Routine4;
    418..578: Routine5;
    581..709: Routine6;
    710..951: Routine7;
    952..1018: Routine8;
    1019..1134: Routine9;
    1137..1409: Routine10;
    1410..1574: Routine11;
    1575..1635: Routine12;
    1636..1679: Routine13;
    1682..1770: Routine15;
    1771..1817: Routine16;
    1820..1954: Routine17;
    1956..1994: Routine18;
    1997..2268: Routine19;
    2269..2330: Routine20;
    2339..2564: Routine21;
    2566..2762: Routine14;
    2783..2878: Routine23;
    2879..2905: Routine24;
    2909..2935: Routine25;
    2939..3003: Routine26;
    3004..3409: Routine22;
    3410..3654: Routine27;
    3655..3670: Routine29;
    3671..3771: Routine28;
    3773..4064: Routine30;
    4065..4098: Routine31;
    4099..4134: Routine33;
    4135..4365: Routine32;
    4366..4491: Routine34;
    4492..4727: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

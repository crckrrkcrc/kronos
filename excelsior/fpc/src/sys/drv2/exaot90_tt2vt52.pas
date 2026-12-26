unit ExAot90_TT2VT52;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv2/TT2VT52.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init90(var Image: TCodeModule);
procedure Run90(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init90(var Image: TCodeModule);
  const DataBytes: array[0..779] of Byte = (
    84,84,50,86,84,53,50,0,43,45,43,0,43,43,43,0,43,45,43,0,155,63,0,0,155,48,63,0,155,48,48,63,
    0,0,0,0,27,65,0,0,27,66,0,0,27,67,0,0,27,68,0,0,27,72,0,0,27,89,32,55,0,0,0,0,
    27,74,0,0,27,75,0,0,27,89,32,32,0,0,0,0,27,89,55,32,10,0,0,0,27,72,27,73,0,0,0,0,
    75,3,0,0,93,3,0,0,96,3,0,0,29,4,0,0,29,4,0,0,29,4,0,0,29,4,0,0,29,4,0,0,
    253,3,0,0,16,4,0,0,19,4,0,0,25,4,0,0,29,4,0,0,29,4,0,0,29,4,0,0,29,4,0,0,
    29,4,0,0,111,3,0,0,121,3,0,0,141,3,0,0,131,3,0,0,151,3,0,0,161,3,0,0,175,3,0,0,
    193,3,0,0,29,4,0,0,171,3,0,0,211,3,0,0,233,3,0,0,243,3,0,0,29,4,0,0,29,4,0,0,
    29,4,0,0,29,4,0,0,29,4,0,0,29,4,0,0,29,4,0,0,29,4,0,0,29,4,0,0,22,4,0,0,
    29,4,0,0,29,4,0,0,29,4,0,0,10,4,0,0,13,4,0,0,110,4,0,0,110,4,0,0,110,4,0,0,
    106,4,0,0,106,4,0,0,106,4,0,0,106,4,0,0,85,4,0,0,27,61,0,0,190,5,0,0,187,5,0,0,
    211,5,0,0,4,6,0,0,245,5,0,0,58,6,0,0,15,6,0,0,18,6,0,0,232,5,0,0,138,6,0,0,
    75,6,0,0,78,6,0,0,138,6,0,0,81,6,0,0,109,6,0,0,216,6,0,0,216,6,0,0,216,6,0,0,
    196,6,0,0,212,6,0,0,212,6,0,0,212,6,0,0,176,6,0,0,116,116,121,48,0,0,0,0,0,0,0,0,
    83,89,83,76,79,71,48,0,107,101,121,48,0,0,0,0,0,0,0,0,37,8,0,0,86,8,0,0,245,7,0,0,
    251,7,0,0,1,8,0,0,7,8,0,0,86,8,0,0,86,8,0,0,86,8,0,0,86,8,0,0,86,8,0,0,
    86,8,0,0,86,8,0,0,86,8,0,0,86,8,0,0,86,8,0,0,86,8,0,0,13,8,0,0,19,8,0,0,
    25,8,0,0,31,8,0,0,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,255,62,63,224,225,226,227,228,
    229,230,231,232,233,234,235,236,237,238,239,240,241,242,243,244,245,246,247,248,249,250,251,252,253,254,48,192,193,194,195,196,
    197,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,0,0,123,124,125,94,
    48,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,91,92,93,126,
    0,0,0,0,84,101,114,109,105,110,97,108,32,100,114,105,118,101,114,46,92,110,0,0,209,8,0,0,100,0,0,0,
    102,0,0,0,133,0,0,0,113,0,0,0,10,3,0,0,255,0,0,0,45,1,0,0,13,1,0,0,197,1,0,0,
    44,2,0,0,157,2,0,0,57,4,0,0,111,4,0,0,122,5,0,0,185,4,0,0,196,4,0,0,86,5,0,0,
    143,6,0,0,217,6,0,0,136,7,0,0,120,7,0,0,222,7,0,0,87,8,0,0,178,8,0,0,3,0,0,0,
    15,0,0,0,2,0,0,0,25,0,0,0);

  begin with Image do begin
    Name := 'TT2VT52'; Path := Name+'.pas';
    Pool := 166; Procs := 25; Code := Procs;
    Multi := 2; Extra := 40;
    Globals := 18; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 49;
    Imports[1].Target := 35;
    Imports[2].Target := 34;
    Imports[3].Target := 57;
    Imports[4].Target := 46;
    Imports[5].Target := 89;
    Imports[6].Target := 60;
    Imports[7].Target := 58;
    Imports[8].Target := 50;
    Imports[9].Target := 56;
  end end;

procedure Run90(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B100;
  var v1: LongInt;
  begin
    case PC of
      100: goto B100;
    else D.Trap('invalid continuation') end;
  B100:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B102, B107, B112;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      102: goto B102;
      107: goto B107;
      112: goto B112;
    else D.Trap('invalid continuation') end;
  B102:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=0 then begin D.Step(112); goto B112 end else begin D.Step(107); goto B107 end;
  B107:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 112;
    D.IndirectCall();
    Exit;
  B112:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B113;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      113: goto B113;
    else D.Trap('invalid continuation') end;
  B113:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Bytes[D.ByteIndex(v5,1)];
    D.Bytes[D.ByteIndex(v4,1)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Bytes[D.ByteIndex(v8,2)];
    D.Bytes[D.ByteIndex(v7,2)] := Byte(v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B133, B145, B170, B176, B195, B214, B233;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      133: goto B133;
      145: goto B145;
      170: goto B170;
      176: goto B176;
      195: goto B195;
      214: goto B214;
      233: goto B233;
    else D.Trap('invalid continuation') end;
  B133:
    D.Reserve(3);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(0);
    PC := 145;
    D.Invoke(D.Target(5),1);
    Exit;
  B145:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+6)] := 1;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    PC := 170;
    D.Invoke(D.Target(5),2);
    Exit;
  B170:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 176;
    D.Invoke(D.Target(9),5);
    Exit;
  B176:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 52;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 45;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Pool()+2;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 195;
    D.Enter(4,D.Frame^);
    Exit;
  B195:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 24;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 124;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Pool()+3;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 214;
    D.Enter(4,D.Frame^);
    Exit;
  B214:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := 80;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(2);
    D.Words[D.Check(Int64(v2)+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (5));
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Pool()+4;
    D.ResultWord(v6);
    D.ResultWord(2);
    D.ResultWord(v7);
    D.ResultWord(2);
    PC := 233;
    D.Enter(4,D.Frame^);
    Exit;
  B233:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+12)] := 1;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+16)] := 1;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+14)] := 1;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+23)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B255, B266;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      255: goto B255;
      266: goto B266;
    else D.Trap('invalid continuation') end;
  B255:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 266;
    D.Enter(5,D.Frame^);
    Exit;
  B266:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B269, B279, B290, B297, B299;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      269: goto B269;
      279: goto B279;
      290: goto B290;
      297: goto B297;
      299: goto B299;
    else D.Trap('invalid continuation') end;
  B269:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(299); goto B299 end else begin D.Step(279); goto B279 end;
  B279:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 290;
    D.Enter(6,v5);
    Exit;
  B290:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=0 then begin D.Step(299); goto B299 end else begin D.Step(297); goto B297 end;
  B297:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B299:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B301, B313, B315, B318, B325, B327, B330, B337, B339, B342, B351, B353, B356, B365, B367, B370, B379, B381, B384, B392, B394, B397, B405, B407, B410, B418, B420, B423, B432, B434, B437, B446, B448, B451;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      301: goto B301;
      313: goto B313;
      315: goto B315;
      318: goto B318;
      325: goto B325;
      327: goto B327;
      330: goto B330;
      337: goto B337;
      339: goto B339;
      342: goto B342;
      351: goto B351;
      353: goto B353;
      356: goto B356;
      365: goto B365;
      367: goto B367;
      370: goto B370;
      379: goto B379;
      381: goto B381;
      384: goto B384;
      392: goto B392;
      394: goto B394;
      397: goto B397;
      405: goto B405;
      407: goto B407;
      410: goto B410;
      418: goto B418;
      420: goto B420;
      423: goto B423;
      432: goto B432;
      434: goto B434;
      437: goto B437;
      446: goto B446;
      448: goto B448;
      451: goto B451;
    else D.Trap('invalid continuation') end;
  B301:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.ResultWord(43);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 313;
    D.Enter(8,D.Frame^);
    Exit;
  B313:
    v1 := D.Argument();
    if v1=0 then begin D.Step(318); goto B318 end else begin D.Step(315); goto B315 end;
  B315:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.ResultWord(42);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 325;
    D.Enter(8,D.Frame^);
    Exit;
  B325:
    v1 := D.Argument();
    if v1=0 then begin D.Step(330); goto B330 end else begin D.Step(327); goto B327 end;
  B327:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B330:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.ResultWord(44);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 337;
    D.Enter(8,D.Frame^);
    Exit;
  B337:
    v1 := D.Argument();
    if v1=0 then begin D.Step(342); goto B342 end else begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 351;
    D.Enter(8,D.Frame^);
    Exit;
  B351:
    v1 := D.Argument();
    if v1=0 then begin D.Step(356); goto B356 end else begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B356:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    D.ResultWord(37);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 365;
    D.Enter(8,D.Frame^);
    Exit;
  B365:
    v1 := D.Argument();
    if v1=0 then begin D.Step(370); goto B370 end else begin D.Step(367); goto B367 end;
  B367:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B370:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+24)];
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 379;
    D.Enter(8,D.Frame^);
    Exit;
  B379:
    v1 := D.Argument();
    if v1=0 then begin D.Step(384); goto B384 end else begin D.Step(381); goto B381 end;
  B381:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B384:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 392;
    D.Enter(8,D.Frame^);
    Exit;
  B392:
    v1 := D.Argument();
    if v1=0 then begin D.Step(397); goto B397 end else begin D.Step(394); goto B394 end;
  B394:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 405;
    D.Enter(8,D.Frame^);
    Exit;
  B405:
    v1 := D.Argument();
    if v1=0 then begin D.Step(410); goto B410 end else begin D.Step(407); goto B407 end;
  B407:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B410:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+21)];
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 418;
    D.Enter(8,D.Frame^);
    Exit;
  B418:
    v1 := D.Argument();
    if v1=0 then begin D.Step(423); goto B423 end else begin D.Step(420); goto B420 end;
  B420:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    D.ResultWord(39);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 432;
    D.Enter(8,D.Frame^);
    Exit;
  B432:
    v1 := D.Argument();
    if v1=0 then begin D.Step(437); goto B437 end else begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B437:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+23)];
    D.ResultWord(41);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 446;
    D.Enter(8,D.Frame^);
    Exit;
  B446:
    v1 := D.Argument();
    if v1=0 then begin D.Step(451); goto B451 end else begin D.Step(448); goto B448 end;
  B448:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B451:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B453, B460, B465, B467, B470, B476, B488, B494, B514, B544;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      453: goto B453;
      460: goto B460;
      465: goto B465;
      467: goto B467;
      470: goto B470;
      476: goto B476;
      488: goto B488;
      494: goto B494;
      514: goto B514;
      544: goto B544;
    else D.Trap('invalid continuation') end;
  B453:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 < 1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(465); goto B465 end end else begin D.Step(460); goto B460 end;
  B460:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 99);
    D.ResultWord(v3);
    begin D.Step(465); goto B465 end;
  B465:
    v1 := D.Argument();
    if v1=0 then begin D.Step(470); goto B470 end else begin D.Step(467); goto B467 end;
  B467:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    begin D.Step(470); goto B470 end;
  B470:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(488); goto B488 end else begin D.Step(476); goto B476 end;
  B476:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Pool()+5;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v5)+9)] := 2;
    begin D.Step(544); goto B544 end;
  B488:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 < 10);
    if v3=0 then begin D.Step(514); goto B514 end else begin D.Step(494); goto B494 end;
  B494:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Pool()+6;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v5)+9)] := 3;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+10)];
    v10 := D.Check(Int64(v9)+48);
    D.Bytes[D.ByteIndex(v7,1)] := Byte(v10);
    begin D.Step(544); goto B544 end;
  B514:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Pool()+7;
    D.ForwardWords(v2,v3,2);
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+9)] := 4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := KronosDivide(v8,10,kdDiv);
    v10 := D.Check(Int64(v9)+48);
    D.Bytes[D.ByteIndex(v6,1)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+10)];
    v15 := KronosDivide(v14,10,kdMod);
    v16 := D.Check(Int64(v15)+48);
    D.Bytes[D.ByteIndex(v12,2)] := Byte(v16);
    begin D.Step(544); goto B544 end;
  B544:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>47) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v5)] := Byte(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B556, B563, B568, B570, B573, B579, B593, B599, B619, B655;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      556: goto B556;
      563: goto B563;
      568: goto B568;
      570: goto B570;
      573: goto B573;
      579: goto B579;
      593: goto B593;
      599: goto B599;
      619: goto B619;
      655: goto B655;
    else D.Trap('invalid continuation') end;
  B556:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 < 1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(568); goto B568 end end else begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 99);
    D.ResultWord(v3);
    begin D.Step(568); goto B568 end;
  B568:
    v1 := D.Argument();
    if v1=0 then begin D.Step(573); goto B573 end else begin D.Step(570); goto B570 end;
  B570:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(593); goto B593 end else begin D.Step(579); goto B579 end;
  B579:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    if (v4<0) or (v4>47) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (9));
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  B593:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 < 10);
    if v3=0 then begin D.Step(619); goto B619 end else begin D.Step(599); goto B599 end;
  B599:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    if (v4<0) or (v4>47) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := KronosDivide(v6,10,kdMod);
    v8 := D.Check(Int64(v7)+48);
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (9));
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(655); goto B655 end;
  B619:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    if (v4<0) or (v4>47) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := KronosDivide(v6,10,kdDiv);
    v8 := D.Check(Int64(v7)+48);
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (9));
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+9)];
    if (v14<0) or (v14>47) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+10)];
    v17 := KronosDivide(v16,10,kdMod);
    v18 := D.Check(Int64(v17)+48);
    D.Bytes[D.ByteIndex(v12,v14)] := Byte(v18);
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := LongInt(Int64(v19) + (9));
    Inc(D.Words[D.Check(v20)],1);
    begin D.Step(655); goto B655 end;
  B655:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    if (v4<0) or (v4>47) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (9));
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B669, B696, B699, B711, B728, B738, B741, B759, B765, B774;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      669: goto B669;
      696: goto B696;
      699: goto B699;
      711: goto B711;
      728: goto B728;
      738: goto B738;
      741: goto B741;
      759: goto B759;
      765: goto B765;
      774: goto B774;
    else D.Trap('invalid continuation') end;
  B669:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.Words[D.Check(Int64(v4)+0)] := 4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+13)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    D.Words[D.Check(Int64(v8)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v11)+9)] := 48;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+9)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := Ord(v13 >= v14);
    if v15=0 then begin D.Step(699); goto B699 end else begin D.Step(696); goto B696 end;
  B696:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(699); goto B699 end;
  B699:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(728); goto B728 end else begin D.Step(711); goto B711 end;
  B711:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>47) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(711); goto B711 end else begin D.Step(728); goto B728 end;
  B728:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+9)] := 48;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(741); goto B741 end else begin D.Step(738); goto B738 end;
  B738:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.Words[D.Check(Int64(v4)+5)] := 0;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.Words[D.Check(Int64(v6)+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+13)];
    D.ResultWord(v10);
    PC := 759;
    D.Invoke(D.Target(5),2);
    Exit;
  B759:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(774); goto B774 end else begin D.Step(765); goto B765 end;
  B765:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    Dec(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(728); goto B728 end else begin D.Step(774); goto B774 end;
  B774:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B778, B810, B816, B823, B829, B839, B843, B848, B851, B861, B862, B864, B869, B872, B878, B879, B889, B899, B909, B919, B929, B939, B942, B943, B949, B951, B961, B967, B969, B979, B1001, B1011, B1021, B1027, B1034, B1037, B1040, B1043, B1046, B1049, B1052, B1053, B1056, B1078;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      778: goto B778;
      810: goto B810;
      816: goto B816;
      823: goto B823;
      829: goto B829;
      839: goto B839;
      843: goto B843;
      848: goto B848;
      851: goto B851;
      861: goto B861;
      862: goto B862;
      864: goto B864;
      869: goto B869;
      872: goto B872;
      878: goto B878;
      879: goto B879;
      889: goto B889;
      899: goto B899;
      909: goto B909;
      919: goto B919;
      929: goto B929;
      939: goto B939;
      942: goto B942;
      943: goto B943;
      949: goto B949;
      951: goto B951;
      961: goto B961;
      967: goto B967;
      969: goto B969;
      979: goto B979;
      1001: goto B1001;
      1011: goto B1011;
      1021: goto B1021;
      1027: goto B1027;
      1034: goto B1034;
      1037: goto B1037;
      1040: goto B1040;
      1043: goto B1043;
      1046: goto B1046;
      1049: goto B1049;
      1052: goto B1052;
      1053: goto B1053;
      1056: goto B1056;
      1078: goto B1078;
    else D.Trap('invalid continuation') end;
  B778:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+24;
    D.Words[D.Check(D.Frame^+18)] := v4;
    v5 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+13)] := v6;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    v7 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(816); goto B816 end else begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(816); goto B816 end;
  B816:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(829); goto B829 end else begin D.Step(823); goto B823 end;
  B823:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(829); goto B829 end;
  B829:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((v2>=0) and (v2<=44));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1052); goto B1052 end else begin D.Step(839); goto B839 end;
  B839:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B843:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(851); goto B851 end else begin D.Step(848); goto B848 end;
  B848:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B851:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B861:
    PC := 862;
    D.Enter(3,D.Frame^);
    Exit;
  B862:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B864:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(872); goto B872 end else begin D.Step(869); goto B869 end;
  B869:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B872:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 878;
    D.Enter(7,D.Frame^);
    Exit;
  B878:
    D.ReturnFrame();
    Exit;
  B879:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+9;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(1056); goto B1056 end;
  B889:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+10;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(1056); goto B1056 end;
  B899:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+11;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(1056); goto B1056 end;
  B909:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+12;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(1056); goto B1056 end;
  B919:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+13;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(1056); goto B1056 end;
  B929:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+14;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+9)] := 4;
    begin D.Step(1056); goto B1056 end;
  B939:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 942;
    D.Enter(11,D.Frame^);
    Exit;
  B942:
    D.ReturnFrame();
    Exit;
  B943:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(7) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(951); goto B951 end else begin D.Step(949); goto B949 end;
  B949:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(951); goto B951 end;
  B951:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+16;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(1056); goto B1056 end;
  B961:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(7) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(969); goto B969 end else begin D.Step(967); goto B967 end;
  B967:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(969); goto B969 end;
  B969:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+17;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(1056); goto B1056 end;
  B979:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+18;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Check(Int64(v4)+32);
    D.Bytes[D.ByteIndex(v3,2)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Check(Int64(v7)+32);
    D.Bytes[D.ByteIndex(v6,3)] := Byte(v8);
    D.Words[D.Check(D.Frame^+9)] := 4;
    begin D.Step(1056); goto B1056 end;
  B1001:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+20;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+9)] := 5;
    begin D.Step(1056); goto B1056 end;
  B1011:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+22;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+9)] := 4;
    begin D.Step(1056); goto B1056 end;
  B1021:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    PC := 1027;
    D.Invoke(D.Target(5),1);
    Exit;
  B1027:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+19)] := v2;
    begin D.Step(1056); goto B1056 end;
  B1034:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1037:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1040:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1043:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1046:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1049:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1052:
    v1 := D.Argument();
    begin D.Step(1053); goto B1053 end;
  B1053:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v4)+5)] := 0;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    PC := 1078;
    D.Invoke(D.Target(5),2);
    Exit;
  B1078:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1081, B1106, B1109, B1126, B1129, B1130, B1134;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1081: goto B1081;
      1106: goto B1106;
      1109: goto B1109;
      1126: goto B1126;
      1129: goto B1129;
      1130: goto B1130;
      1134: goto B1134;
    else D.Trap('invalid continuation') end;
  B1081:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+69;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := v6 and (255);
    v8 := Ord((v7>=0) and (v7<=7));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(1129); goto B1129 end else begin D.Step(1106); goto B1106 end;
  B1106:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := SarLongInt(v8,8 and 31);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1126;
    D.Enter(5,D.Frame^);
    Exit;
  B1126:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B1129:
    v1 := D.Argument();
    begin D.Step(1130); goto B1130 end;
  B1130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1134;
    D.Invoke(D.Target(5),2);
    Exit;
  B1134:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1135, B1171;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1135: goto B1135;
      1171: goto B1171;
    else D.Trap('invalid continuation') end;
  B1135:
    D.Reserve(3);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+77;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 4;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+5)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+6)] := 2;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    PC := 1171;
    D.Invoke(D.Target(5),2);
    Exit;
  B1171:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 14;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+7)] := 1;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+8)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+9)] := 0;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+10)] := 0;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+11)] := 0;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+13)] := 0;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v13)+14)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1209, B1218;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1209: goto B1209;
      1218: goto B1218;
    else D.Trap('invalid continuation') end;
  B1209:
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
    PC := 1218;
    D.Enter(14,D.Frame^);
    Exit;
  B1218:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1220, B1232, B1243, B1245, B1252, B1263, B1265, B1272, B1283, B1285, B1292, B1303, B1305, B1312, B1323, B1325, B1332, B1343, B1345, B1352, B1363, B1365;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1220: goto B1220;
      1232: goto B1232;
      1243: goto B1243;
      1245: goto B1245;
      1252: goto B1252;
      1263: goto B1263;
      1265: goto B1265;
      1272: goto B1272;
      1283: goto B1283;
      1285: goto B1285;
      1292: goto B1292;
      1303: goto B1303;
      1305: goto B1305;
      1312: goto B1312;
      1323: goto B1323;
      1325: goto B1325;
      1332: goto B1332;
      1343: goto B1343;
      1345: goto B1345;
      1352: goto B1352;
      1363: goto B1363;
      1365: goto B1365;
    else D.Trap('invalid continuation') end;
  B1220:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v4 <> v6);
    if v7=0 then begin D.Step(1245); goto B1245 end else begin D.Step(1232); goto B1232 end;
  B1232:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1243;
    D.Enter(15,v4);
    Exit;
  B1243:
    D.Release(1);
    begin D.Step(1245); goto B1245 end;
  B1245:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1265); goto B1265 end else begin D.Step(1252); goto B1252 end;
  B1252:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1263;
    D.Enter(15,v4);
    Exit;
  B1263:
    D.Release(1);
    begin D.Step(1265); goto B1265 end;
  B1265:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1285); goto B1285 end else begin D.Step(1272); goto B1272 end;
  B1272:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1283;
    D.Enter(15,v4);
    Exit;
  B1283:
    D.Release(1);
    begin D.Step(1285); goto B1285 end;
  B1285:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1305); goto B1305 end else begin D.Step(1292); goto B1292 end;
  B1292:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(11);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1303;
    D.Enter(15,v4);
    Exit;
  B1303:
    D.Release(1);
    begin D.Step(1305); goto B1305 end;
  B1305:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1312); goto B1312 end;
  B1312:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1323;
    D.Enter(15,v4);
    Exit;
  B1323:
    D.Release(1);
    begin D.Step(1325); goto B1325 end;
  B1325:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1345); goto B1345 end else begin D.Step(1332); goto B1332 end;
  B1332:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1343;
    D.Enter(15,v4);
    Exit;
  B1343:
    D.Release(1);
    begin D.Step(1345); goto B1345 end;
  B1345:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1365); goto B1365 end else begin D.Step(1352); goto B1352 end;
  B1352:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1363;
    D.Enter(15,v4);
    Exit;
  B1363:
    D.Release(1);
    begin D.Step(1365); goto B1365 end;
  B1365:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1366, B1401;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1366: goto B1366;
      1401: goto B1401;
    else D.Trap('invalid continuation') end;
  B1366:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    D.Words[D.Check(Int64(v5)+0)] := 4;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+14)];
    D.Words[D.Check(Int64(v9)+1)] := 0;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+14)];
    D.Words[D.Check(Int64(v11)+5)] := 0;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+14)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+8)];
    D.Words[D.Check(Int64(v13)+4)] := v15;
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+14)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v17)+6)] := v18;
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+14)];
    D.ResultWord(v20);
    PC := 1401;
    D.Invoke(D.Target(5),2);
    Exit;
  B1401:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1402, B1435, B1441, B1448, B1454, B1463, B1467, B1468, B1470, B1475, B1478, B1491, B1496, B1499, B1510, B1512, B1517, B1519, B1525, B1528, B1534, B1540, B1545, B1551, B1554, B1559, B1561, B1576, B1582, B1592, B1594, B1599, B1605, B1611, B1614, B1617, B1622, B1625, B1627, B1630, B1645, B1650, B1653, B1655, B1658, B1673, B1674, B1677;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1402: goto B1402;
      1435: goto B1435;
      1441: goto B1441;
      1448: goto B1448;
      1454: goto B1454;
      1463: goto B1463;
      1467: goto B1467;
      1468: goto B1468;
      1470: goto B1470;
      1475: goto B1475;
      1478: goto B1478;
      1491: goto B1491;
      1496: goto B1496;
      1499: goto B1499;
      1510: goto B1510;
      1512: goto B1512;
      1517: goto B1517;
      1519: goto B1519;
      1525: goto B1525;
      1528: goto B1528;
      1534: goto B1534;
      1540: goto B1540;
      1545: goto B1545;
      1551: goto B1551;
      1554: goto B1554;
      1559: goto B1559;
      1561: goto B1561;
      1576: goto B1576;
      1582: goto B1582;
      1592: goto B1592;
      1594: goto B1594;
      1599: goto B1599;
      1605: goto B1605;
      1611: goto B1611;
      1614: goto B1614;
      1617: goto B1617;
      1622: goto B1622;
      1625: goto B1625;
      1627: goto B1627;
      1630: goto B1630;
      1645: goto B1645;
      1650: goto B1650;
      1653: goto B1653;
      1655: goto B1655;
      1658: goto B1658;
      1673: goto B1673;
      1674: goto B1674;
      1677: goto B1677;
    else D.Trap('invalid continuation') end;
  B1402:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+78;
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v6 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+14)] := v6;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v7 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1435); goto B1435 end;
  B1435:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(1441); goto B1441 end;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1454); goto B1454 end else begin D.Step(1448); goto B1448 end;
  B1448:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(1454); goto B1454 end;
  B1454:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((v2>=0) and (v2<=14));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1673); goto B1673 end else begin D.Step(1463); goto B1463 end;
  B1463:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1467:
    PC := 1468;
    D.Enter(13,D.Frame^);
    Exit;
  B1468:
    begin D.Step(1677); goto B1677 end;
  B1470:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1478); goto B1478 end else begin D.Step(1475); goto B1475 end;
  B1475:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1478:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    begin D.Step(1677); goto B1677 end;
  B1491:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1496); goto B1496 end;
  B1496:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1499:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.ResultWord(v3);
    PC := 1510;
    D.Enter(16,D.Frame^);
    Exit;
  B1510:
    begin D.Step(1677); goto B1677 end;
  B1512:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1519); goto B1519 end else begin D.Step(1517); goto B1517 end;
  B1517:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1519); goto B1519 end;
  B1519:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    begin D.Step(1677); goto B1677 end;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1534); goto B1534 end else begin D.Step(1528); goto B1528 end;
  B1528:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    begin D.Step(1677); goto B1677 end;
  B1534:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    begin D.Step(1677); goto B1677 end;
  B1540:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1677); goto B1677 end else begin D.Step(1545); goto B1545 end;
  B1545:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(1677); goto B1677 end;
  B1551:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1554:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1561); goto B1561 end else begin D.Step(1559); goto B1559 end;
  B1559:
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(1561); goto B1561 end;
  B1561:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+18)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1677); goto B1677 end else begin D.Step(1576); goto B1576 end;
  B1576:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(1);
    PC := 1582;
    D.Enter(17,D.Frame^);
    Exit;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1576); goto B1576 end else begin D.Step(1592); goto B1592 end;
  B1592:
    begin D.Step(1677); goto B1677 end;
  B1594:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1605); goto B1605 end else begin D.Step(1599); goto B1599 end;
  B1599:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    begin D.Step(1677); goto B1677 end;
  B1605:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(1677); goto B1677 end;
  B1611:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1614:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1617:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1625); goto B1625 end end else begin D.Step(1622); goto B1622 end;
  B1622:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(1625); goto B1625 end;
  B1625:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1630); goto B1630 end else begin D.Step(1627); goto B1627 end;
  B1627:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1630:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.ExternalWord(D.Target(5),2);
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.ForwardWords(v4,v5,64);
    begin D.Step(1677); goto B1677 end;
  B1645:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1653); goto B1653 end end else begin D.Step(1650); goto B1650 end;
  B1650:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(1653); goto B1653 end;
  B1653:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1658); goto B1658 end else begin D.Step(1655); goto B1655 end;
  B1655:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1658:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.ExternalWord(D.Target(5),2);
    D.ForwardWords(v3,v4,64);
    begin D.Step(1677); goto B1677 end;
  B1673:
    v1 := D.Argument();
    begin D.Step(1674); goto B1674 end;
  B1674:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1677:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1679, B1709, B1712, B1729, B1732, B1739, B1742, B1746, B1747, B1748, B1752;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1679: goto B1679;
      1709: goto B1709;
      1712: goto B1712;
      1729: goto B1729;
      1732: goto B1732;
      1739: goto B1739;
      1742: goto B1742;
      1746: goto B1746;
      1747: goto B1747;
      1748: goto B1748;
      1752: goto B1752;
    else D.Trap('invalid continuation') end;
  B1679:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+93;
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := v7 and (255);
    v9 := Ord((v8>=0) and (v8<=7));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(1747); goto B1747 end else begin D.Step(1709); goto B1709 end;
  B1709:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1712:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := SarLongInt(v8,8 and 31);
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1729;
    D.Enter(14,D.Frame^);
    Exit;
  B1729:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B1732:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1742); goto B1742 end else begin D.Step(1739); goto B1739 end;
  B1739:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    begin D.Step(1742); goto B1742 end;
  B1742:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1746;
    D.Invoke(D.Target(5),2);
    Exit;
  B1746:
    D.ReturnFrame();
    Exit;
  B1747:
    v1 := D.Argument();
    begin D.Step(1748); goto B1748 end;
  B1748:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1752;
    D.Invoke(D.Target(5),2);
    Exit;
  B1752:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1753, B1769, B1773, B1777, B1810, B1816, B1820, B1851, B1857, B1861, B1894, B1900, B1904, B1910, B1911;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1753: goto B1753;
      1769: goto B1769;
      1773: goto B1773;
      1777: goto B1777;
      1810: goto B1810;
      1816: goto B1816;
      1820: goto B1820;
      1851: goto B1851;
      1857: goto B1857;
      1861: goto B1861;
      1894: goto B1894;
      1900: goto B1900;
      1904: goto B1904;
      1910: goto B1910;
      1911: goto B1911;
    else D.Trap('invalid continuation') end;
  B1753:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1769;
    D.Invoke(D.Target(5),5);
    Exit;
  B1769:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1777); goto B1777 end else begin D.Step(1773); goto B1773 end;
  B1773:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1777:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+101;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(48) + (v4));
    D.Bytes[D.ByteIndex(v3,3)] := Byte(v5);
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 7;
    v8 := D.Pool()+103;
    v9 := D.Token(0,12);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v9);
    PC := 1810;
    D.Invoke(D.Target(2),33);
    Exit;
  B1810:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1820); goto B1820 end else begin D.Step(1816); goto B1816 end;
  B1816:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1820:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+104;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(48) + (v4));
    D.Bytes[D.ByteIndex(v3,6)] := Byte(v5);
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Token(0,12);
    D.ResultWord(v8);
    D.ResultWord(7);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v9);
    PC := 1851;
    D.Invoke(D.Target(2),33);
    Exit;
  B1851:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1861); goto B1861 end else begin D.Step(1857); goto B1857 end;
  B1857:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1861:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+106;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(48) + (v4));
    D.Bytes[D.ByteIndex(v3,3)] := Byte(v5);
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 7;
    v8 := D.Pool()+108;
    v9 := D.Token(0,18);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v9);
    PC := 1894;
    D.Invoke(D.Target(2),33);
    Exit;
  B1894:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1904); goto B1904 end else begin D.Step(1900); goto B1900 end;
  B1900:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1904:
    v1 := D.Words[D.Global(3)];
    v2 := D.Token(0,1);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    PC := 1910;
    D.Enter(3,D.Frame^);
    Exit;
  B1910:
    PC := 1911;
    D.Enter(13,D.Frame^);
    Exit;
  B1911:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1912;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1912: goto B1912;
    else D.Trap('invalid continuation') end;
  B1912:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v4)+0)] := 65392;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v6)+0)] := 48;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1928, B1949, B1955, B1957, B1958, B1972, B1976, B1978, B1979, B1989, B1993, B1995, B1996, B2006, B2010, B2012, B2013;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1928: goto B1928;
      1949: goto B1949;
      1955: goto B1955;
      1957: goto B1957;
      1958: goto B1958;
      1972: goto B1972;
      1976: goto B1976;
      1978: goto B1978;
      1979: goto B1979;
      1989: goto B1989;
      1993: goto B1993;
      1995: goto B1995;
      1996: goto B1996;
      2006: goto B2006;
      2010: goto B2010;
      2012: goto B2012;
      2013: goto B2013;
    else D.Trap('invalid continuation') end;
  B1928:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.ExternalWord(D.Target(6),1);
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Check(D.Frame^+8);
    D.ResultWord(v6);
    D.ResultWord(4);
    D.ResultWord(v7);
    PC := 1949;
    D.Invoke(D.Target(6),1);
    Exit;
  B1949:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1958); goto B1958 end else begin D.Step(1955); goto B1955 end;
  B1955:
    PC := 1957;
    D.Enter(21,D.Frame^);
    Exit;
  B1957:
    D.ReturnFrame();
    Exit;
  B1958:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1972;
    D.Invoke(D.Target(8),15);
    Exit;
  B1972:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1979); goto B1979 end else begin D.Step(1976); goto B1976 end;
  B1976:
    PC := 1978;
    D.Enter(21,D.Frame^);
    Exit;
  B1978:
    D.ReturnFrame();
    Exit;
  B1979:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1989;
    D.Invoke(D.Target(8),15);
    Exit;
  B1989:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1996); goto B1996 end else begin D.Step(1993); goto B1993 end;
  B1993:
    PC := 1995;
    D.Enter(21,D.Frame^);
    Exit;
  B1995:
    D.ReturnFrame();
    Exit;
  B1996:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2006;
    D.Invoke(D.Target(8),15);
    Exit;
  B2006:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2013); goto B2013 end else begin D.Step(2010); goto B2010 end;
  B2010:
    PC := 2012;
    D.Enter(21,D.Frame^);
    Exit;
  B2012:
    D.ReturnFrame();
    Exit;
  B2013:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2014, B2023, B2034, B2037, B2042, B2043, B2048, B2049, B2054, B2055, B2060, B2061, B2066, B2067, B2072, B2073, B2078, B2079, B2084, B2085, B2088, B2101, B2108, B2109, B2115, B2120, B2121, B2127, B2132, B2133, B2134;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2014: goto B2014;
      2023: goto B2023;
      2034: goto B2034;
      2037: goto B2037;
      2042: goto B2042;
      2043: goto B2043;
      2048: goto B2048;
      2049: goto B2049;
      2054: goto B2054;
      2055: goto B2055;
      2060: goto B2060;
      2061: goto B2061;
      2066: goto B2066;
      2067: goto B2067;
      2072: goto B2072;
      2073: goto B2073;
      2078: goto B2078;
      2079: goto B2079;
      2084: goto B2084;
      2085: goto B2085;
      2088: goto B2088;
      2101: goto B2101;
      2108: goto B2108;
      2109: goto B2109;
      2115: goto B2115;
      2120: goto B2120;
      2121: goto B2121;
      2127: goto B2127;
      2132: goto B2132;
      2133: goto B2133;
      2134: goto B2134;
    else D.Trap('invalid continuation') end;
  B2014:
    D.Reserve(3);
    v1 := D.Pool()+109;
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 2023;
    D.Invoke(D.Target(5),3);
    Exit;
  B2023:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := LongInt(Int64(v1) - (63));
    v3 := Ord((v2>=0) and (v2<=20));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2133); goto B2133 end else begin D.Step(2034); goto B2034 end;
  B2034:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2037:
    D.ResultWord(128);
    PC := 2042;
    D.Invoke(D.Target(5),4);
    Exit;
  B2042:
    D.ReturnFrame();
    Exit;
  B2043:
    D.ResultWord(129);
    PC := 2048;
    D.Invoke(D.Target(5),4);
    Exit;
  B2048:
    D.ReturnFrame();
    Exit;
  B2049:
    D.ResultWord(130);
    PC := 2054;
    D.Invoke(D.Target(5),4);
    Exit;
  B2054:
    D.ReturnFrame();
    Exit;
  B2055:
    D.ResultWord(131);
    PC := 2060;
    D.Invoke(D.Target(5),4);
    Exit;
  B2060:
    D.ReturnFrame();
    Exit;
  B2061:
    D.ResultWord(144);
    PC := 2066;
    D.Invoke(D.Target(5),4);
    Exit;
  B2066:
    D.ReturnFrame();
    Exit;
  B2067:
    D.ResultWord(145);
    PC := 2072;
    D.Invoke(D.Target(5),4);
    Exit;
  B2072:
    D.ReturnFrame();
    Exit;
  B2073:
    D.ResultWord(146);
    PC := 2078;
    D.Invoke(D.Target(5),4);
    Exit;
  B2078:
    D.ReturnFrame();
    Exit;
  B2079:
    D.ResultWord(147);
    PC := 2084;
    D.Invoke(D.Target(5),4);
    Exit;
  B2084:
    D.ReturnFrame();
    Exit;
  B2085:
    PC := 2088;
    D.Invoke(D.Target(5),3);
    Exit;
  B2088:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := LongInt(Int64(v1) - (112));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1023) shr (v2 and 31)));
    if v3=0 then begin D.Step(2109); goto B2109 end else begin D.Step(2101); goto B2101 end;
  B2101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(148) + (v1));
    D.ResultWord(v2);
    PC := 2108;
    D.Invoke(D.Target(5),4);
    Exit;
  B2108:
    D.ReturnFrame();
    Exit;
  B2109:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 110);
    if v2=0 then begin D.Step(2121); goto B2121 end else begin D.Step(2115); goto B2115 end;
  B2115:
    D.ResultWord(132);
    PC := 2120;
    D.Invoke(D.Target(5),4);
    Exit;
  B2120:
    D.ReturnFrame();
    Exit;
  B2121:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 77);
    if v2=0 then begin D.Step(2134); goto B2134 end else begin D.Step(2127); goto B2127 end;
  B2127:
    D.ResultWord(133);
    PC := 2132;
    D.Invoke(D.Target(5),4);
    Exit;
  B2132:
    D.ReturnFrame();
    Exit;
  B2133:
    v1 := D.Argument();
    begin D.Step(2134); goto B2134 end;
  B2134:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2135, B2142, B2152, B2158, B2169, B2179, B2185, B2194, B2199, B2201, B2203, B2209, B2211, B2213, B2219, B2221, B2225;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2135: goto B2135;
      2142: goto B2142;
      2152: goto B2152;
      2158: goto B2158;
      2169: goto B2169;
      2179: goto B2179;
      2185: goto B2185;
      2194: goto B2194;
      2199: goto B2199;
      2201: goto B2201;
      2203: goto B2203;
      2209: goto B2209;
      2211: goto B2211;
      2213: goto B2213;
      2219: goto B2219;
      2221: goto B2221;
      2225: goto B2225;
    else D.Trap('invalid continuation') end;
  B2135:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=0 then begin D.Step(2169); goto B2169 end else begin D.Step(2142); goto B2142 end;
  B2142:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (45));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2194); goto B2194 end else begin D.Step(2152); goto B2152 end;
  B2152:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 82);
    if v2=0 then begin D.Step(2194); goto B2194 end else begin D.Step(2158); goto B2158 end;
  B2158:
    v1 := D.Pool()+130;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>82) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(2194); goto B2194 end;
  B2169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (91));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2194); goto B2194 end else begin D.Step(2179); goto B2179 end;
  B2179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 36);
    if v2=0 then begin D.Step(2194); goto B2194 end else begin D.Step(2185); goto B2185 end;
  B2185:
    v1 := D.Pool()+151;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>36) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(2194); goto B2194 end;
  B2194:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(2203); goto B2203 end else begin D.Step(2199); goto B2199 end;
  B2199:
    D.ResultWord(0);
    PC := 2201;
    D.Enter(2,D.Frame^);
    Exit;
  B2201:
    begin D.Step(2221); goto B2221 end;
  B2203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 21);
    if v2=0 then begin D.Step(2213); goto B2213 end else begin D.Step(2209); goto B2209 end;
  B2209:
    D.ResultWord(1);
    PC := 2211;
    D.Enter(2,D.Frame^);
    Exit;
  B2211:
    begin D.Step(2221); goto B2221 end;
  B2213:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 24);
    if v2=0 then begin D.Step(2221); goto B2221 end else begin D.Step(2219); goto B2219 end;
  B2219:
    D.ResultWord(2);
    PC := 2221;
    D.Enter(2,D.Frame^);
    Exit;
  B2221:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2225;
    D.Invoke(D.Target(5),4);
    Exit;
  B2225:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2226, B2228, B2231, B2236, B2240, B2242, B2248, B2250, B2252, B2255;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2226: goto B2226;
      2228: goto B2228;
      2231: goto B2231;
      2236: goto B2236;
      2240: goto B2240;
      2242: goto B2242;
      2248: goto B2248;
      2250: goto B2250;
      2252: goto B2252;
      2255: goto B2255;
    else D.Trap('invalid continuation') end;
  B2226:
    D.Reserve(1);
    begin D.Step(2228); goto B2228 end;
  B2228:
    PC := 2231;
    D.Invoke(D.Target(5),3);
    Exit;
  B2231:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    if v3=0 then begin D.Step(2242); goto B2242 end else begin D.Step(2236); goto B2236 end;
  B2236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2240;
    D.Invoke(D.Target(5),4);
    Exit;
  B2240:
    begin D.Step(2228); goto B2228 end;
  B2242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(2252); goto B2252 end else begin D.Step(2248); goto B2248 end;
  B2248:
    PC := 2250;
    D.Enter(22,D.Frame^);
    Exit;
  B2250:
    begin D.Step(2228); goto B2228 end;
  B2252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2255;
    D.Enter(23,D.Frame^);
    Exit;
  B2255:
    begin D.Step(2228); goto B2228 end;
  end;
  procedure Routine0;
  label B2257, B2265, B2270, B2281, B2284, B2290;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2257: goto B2257;
      2265: goto B2265;
      2270: goto B2270;
      2281: goto B2281;
      2284: goto B2284;
      2290: goto B2290;
    else D.Trap('invalid continuation') end;
  B2257:
    v1 := D.Global(4);
    v2 := D.Global(5);
    v3 := D.Global(6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2265;
    D.Enter(20,D.Frame^);
    Exit;
  B2265:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2270;
    D.Enter(19,D.Frame^);
    Exit;
  B2270:
    v1 := D.Pool()+161;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2281;
    D.Invoke(D.Target(10),1);
    Exit;
  B2281:
    PC := 2284;
    D.Invoke(D.Target(6),8);
    Exit;
  B2284:
    v1 := D.Token(0,24);
    D.ResultWord(v1);
    PC := 2290;
    D.Invoke(D.Target(5),8);
    Exit;
  B2290:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    100..100: Routine1;
    102..112: Routine2;
    113..113: Routine4;
    133..233: Routine3;
    255..266: Routine6;
    269..299: Routine8;
    301..451: Routine7;
    453..544: Routine9;
    556..655: Routine10;
    669..774: Routine11;
    778..1078: Routine5;
    1081..1134: Routine12;
    1135..1171: Routine13;
    1209..1218: Routine15;
    1220..1365: Routine16;
    1366..1401: Routine17;
    1402..1677: Routine14;
    1679..1752: Routine18;
    1753..1911: Routine19;
    1912..1912: Routine21;
    1928..2013: Routine20;
    2014..2134: Routine22;
    2135..2225: Routine23;
    2226..2255: Routine24;
    2257..2290: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

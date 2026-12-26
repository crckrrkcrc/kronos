unit ExAot174_pkr;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/pkr.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init174(var Image: TCodeModule);
procedure Run174(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init174(var Image: TCodeModule);
  const DataBytes: array[0..2375] of Byte = (
    112,107,114,0,94,88,0,0,37,99,0,0,74,97,110,32,70,101,98,32,77,97,114,32,65,112,114,32,77,97,121,32,
    74,117,110,32,74,117,108,32,65,117,103,32,83,101,112,32,79,99,116,32,78,111,118,32,68,101,99,32,0,0,0,0,
    92,110,34,37,115,34,32,37,37,115,32,34,37,115,34,92,110,0,0,0,92,110,34,37,115,34,92,110,37,42,99,94,
    32,37,37,115,92,110,0,0,92,110,34,37,115,34,32,37,37,115,32,34,37,115,34,92,110,0,0,0,92,110,37,37,
    115,32,34,37,115,34,92,110,0,0,0,0,92,110,37,37,115,32,34,37,115,34,92,110,0,0,0,0,92,110,34,37,
    115,34,32,37,37,115,32,34,37,115,34,92,110,0,0,0,37,115,92,114,0,0,0,0,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,0,0,73,110,115,101,114,116,32,97,114,99,104,105,118,101,32,100,105,115,107,0,114,119,99,0,114,119,0,0,
    73,110,115,101,114,116,32,97,114,99,104,105,118,101,32,100,105,115,107,0,73,110,115,101,114,116,32,97,114,99,104,105,
    118,101,32,100,105,115,107,32,35,37,100,32,111,102,32,91,48,46,46,37,100,93,32,100,105,115,107,115,0,0,0,0,
    114,119,99,0,85,110,115,105,117,116,97,98,108,101,32,100,105,115,107,32,115,105,122,101,44,32,109,117,115,116,32,98,
    101,32,37,100,0,0,0,0,114,119,0,0,37,115,32,34,37,115,34,32,37,100,32,111,102,32,91,48,46,46,37,100,
    93,32,37,100,37,37,32,32,32,0,0,0,37,115,32,34,37,115,34,32,37,100,37,37,32,32,32,0,114,119,0,0,
    119,114,105,116,116,105,110,103,0,0,0,0,118,101,114,105,102,105,110,103,0,0,0,0,68,105,115,107,32,35,37,100,
    32,111,102,32,91,48,46,46,37,100,93,32,117,112,100,97,116,101,100,92,110,0,0,0,92,110,84,104,105,115,32,100,
    105,115,107,32,99,97,110,96,116,32,98,101,32,117,112,100,97,116,101,100,46,32,84,114,121,32,97,110,111,116,104,101,
    114,32,111,110,101,92,110,0,73,110,115,101,114,116,32,97,114,99,104,105,118,101,32,100,105,115,107,0,73,110,115,101,
    114,116,32,97,114,99,104,105,118,101,32,100,105,115,107,32,35,37,100,32,111,102,32,91,48,46,46,37,100,93,32,100,
    105,115,107,115,0,0,0,0,114,119,99,0,114,119,0,0,37,115,32,34,37,115,34,32,37,100,32,111,102,32,91,48,
    46,46,37,100,93,32,37,100,37,37,32,32,32,0,0,0,37,115,32,34,37,115,34,32,37,100,37,37,32,32,32,0,
    114,119,0,0,0,0,0,0,114,119,0,0,114,101,97,100,105,110,103,0,68,105,115,107,32,35,37,100,32,111,102,32,
    91,48,46,46,37,100,93,32,114,101,115,116,111,114,101,100,92,110,0,0,105,108,108,101,103,97,108,32,99,104,97,114,
    97,99,116,101,114,32,34,37,99,34,32,105,110,32,97,114,99,105,118,101,32,110,97,109,101,32,34,37,115,34,92,110,
    0,0,0,0,37,115,46,112,107,114,0,0,119,0,0,0,97,114,99,104,105,118,101,32,34,37,115,34,32,97,108,114,
    101,97,100,121,32,101,120,105,115,116,46,32,82,101,119,114,105,116,101,63,32,0,0,0,92,110,0,0,92,110,0,0,
    0,0,0,0,114,119,0,0,114,119,0,0,0,0,0,0,114,119,0,0,68,42,73,42,82,0,0,0,114,0,0,0,
    32,32,32,32,32,32,32,32,0,0,0,0,37,50,100,44,37,48,51,100,44,37,48,51,100,32,0,0,37,46,42,115,
    37,51,100,44,37,48,51,100,32,0,0,0,37,46,42,115,37,48,51,100,32,0,0,0,116,111,111,32,108,111,110,103,
    32,112,97,116,104,32,110,97,109,101,92,110,34,37,115,34,92,110,0,0,47,0,0,0,47,37,115,0,37,115,47,37,
    115,0,0,0,37,45,42,115,32,63,0,0,92,110,0,0,92,110,0,0,92,114,0,0,114,0,0,0,0,0,0,0,
    37,45,42,115,32,37,115,0,37,45,42,115,32,37,115,0,92,110,0,0,32,115,116,111,114,101,100,0,32,37,100,37,
    37,0,0,0,37,115,92,110,0,0,0,0,37,115,47,32,32,84,32,79,32,84,32,65,32,76,32,37,115,32,98,121,
    116,101,115,32,105,110,32,37,100,32,102,105,108,101,115,0,37,115,92,110,0,0,0,0,65,114,99,104,105,118,101,32,
    34,37,115,34,32,37,115,32,98,121,116,101,115,32,105,110,32,37,100,32,102,105,108,101,115,0,0,0,92,110,37,115,
    92,110,0,0,110,111,32,115,117,99,104,32,97,114,99,104,105,118,101,32,34,37,115,34,92,110,0,0,0,0,0,0,
    114,119,0,0,68,42,73,42,82,0,0,0,32,32,32,32,32,32,32,100,105,114,32,0,37,115,32,37,115,92,110,0,
    119,114,0,0,92,110,99,97,110,96,116,32,111,112,101,110,32,114,111,111,116,32,34,47,34,32,102,111,114,32,114,47,
    119,92,110,0,47,0,0,0,114,119,0,0,119,114,0,0,119,114,0,0,119,104,0,0,119,0,0,0,114,119,0,0,
    37,115,47,92,110,0,0,0,37,115,47,32,32,32,32,32,63,0,0,0,37,115,32,37,42,115,63,0,0,0,0,0,
    92,110,0,0,92,110,0,0,92,114,0,0,0,0,0,0,37,45,42,115,0,0,0,0,37,45,42,115,0,0,0,0,
    92,110,98,97,100,32,97,114,99,104,105,118,101,32,115,116,114,117,99,116,117,114,101,32,34,37,115,34,92,110,0,0,
    37,115,0,0,37,115,92,110,0,0,0,0,105,108,108,101,103,97,108,32,116,105,109,101,32,115,112,101,99,105,102,105,
    99,97,116,105,111,110,92,110,0,0,0,0,97,102,116,101,114,0,0,0,98,101,102,111,114,101,0,0,100,101,103,101,
    110,101,114,97,116,101,100,32,116,105,109,101,32,114,97,110,103,101,0,0,32,32,34,112,107,114,34,32,32,112,97,99,
    107,105,110,103,32,38,32,97,114,99,104,105,118,105,110,103,32,117,116,105,108,105,116,121,32,112,114,111,103,114,97,109,
    32,40,99,41,32,75,82,79,78,79,83,92,110,117,115,97,103,101,58,92,110,32,32,32,112,107,114,32,91,45,104,109,
    108,114,84,113,93,32,97,114,99,104,105,118,101,95,110,97,109,101,32,123,91,64,93,102,105,108,101,115,95,116,114,101,
    101,95,115,112,101,99,125,32,46,46,46,46,32,91,116,105,109,101,115,93,92,110,92,110,0,0,0,0,102,108,97,103,
    115,58,92,110,32,32,32,45,104,32,32,32,112,114,105,110,116,32,116,104,105,115,32,116,101,120,116,92,110,32,32,32,
    45,108,32,32,32,108,105,115,116,32,32,101,120,105,115,116,105,110,103,32,97,114,99,104,105,118,101,92,110,32,32,32,
    45,109,32,32,32,115,109,97,108,108,32,109,101,109,111,114,121,32,109,111,100,101,108,32,99,111,109,112,114,101,115,115,
    105,111,110,92,110,32,32,32,45,84,32,32,32,114,101,115,116,111,114,101,32,119,105,116,104,32,116,114,101,101,32,115,
    116,114,117,99,116,117,114,101,92,110,32,32,32,45,114,32,32,32,114,101,108,97,116,105,111,110,97,108,32,112,97,116,
    104,115,32,115,116,111,114,105,110,103,92,110,32,32,32,45,113,32,32,32,110,111,116,32,32,32,113,117,101,114,121,92,
    110,0,0,0,116,105,109,101,115,58,92,110,32,32,32,32,91,97,102,116,101,114,61,116,105,109,101,93,32,91,98,101,
    102,111,114,101,61,116,105,109,101,93,92,110,32,32,32,32,116,105,109,101,32,61,32,91,100,100,47,109,109,47,121,121,
    44,93,91,104,104,58,109,109,91,46,115,93,93,92,110,32,32,32,32,32,32,32,32,32,124,32,91,121,121,35,100,100,
    35,109,109,44,93,91,104,104,58,109,109,91,46,115,93,93,92,110,0,0,102,105,108,101,115,58,92,110,32,32,32,32,
    64,102,105,108,101,32,32,110,111,116,101,115,32,116,104,97,116,32,102,105,108,101,115,95,116,114,101,101,95,115,112,101,
    99,32,119,105,108,108,32,98,101,32,114,101,97,100,92,110,32,32,32,32,32,32,32,32,32,32,32,102,114,111,109,32,
    114,101,100,105,114,101,99,116,105,111,110,32,102,105,108,101,32,40,111,110,101,32,115,112,101,99,105,109,101,110,116,32,
    112,101,114,32,108,105,110,101,41,92,110,32,32,32,32,105,102,32,121,111,117,114,32,102,105,108,101,95,116,114,101,101,
    95,115,112,101,99,32,115,116,97,114,116,115,32,34,64,34,32,114,101,112,101,97,116,32,105,116,32,116,119,105,99,101,
    32,34,64,64,34,92,110,92,110,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,76,101,111,112,111,108,100,44,32,74,117,110,32,50,49,32,57,49,92,110,
    0,0,0,0,114,0,0,0,114,0,0,0,0,0,0,0,81,24,0,0,192,0,0,0,100,1,0,0,174,1,0,0,
    206,1,0,0,235,1,0,0,4,2,0,0,42,2,0,0,99,2,0,0,133,2,0,0,185,2,0,0,244,2,0,0,
    18,4,0,0,191,3,0,0,234,5,0,0,4,7,0,0,177,6,0,0,246,7,0,0,79,8,0,0,204,8,0,0,
    170,9,0,0,149,9,0,0,64,10,0,0,41,10,0,0,121,10,0,0,18,11,0,0,36,11,0,0,53,11,0,0,
    72,11,0,0,94,11,0,0,120,11,0,0,138,11,0,0,167,11,0,0,23,12,0,0,99,14,0,0,84,15,0,0,
    126,15,0,0,94,16,0,0,177,17,0,0,95,18,0,0,218,18,0,0,23,19,0,0,30,20,0,0,224,20,0,0,
    43,21,0,0,173,23,0,0,136,23,0,0,36,24,0,0,27,0,0,0,64,0,0,0,25,0,0,0,64,0,0,0,
    19,0,0,0,14,0,0,0,18,0,0,0,64,0,0,0,17,0,0,0,64,0,0,0,6,0,0,0,32,0,0,0,
    5,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'pkr'; Path := Name+'.pas';
    Pool := 532; Procs := 48; Code := Procs;
    Multi := 7; Extra := 310;
    Globals := 43; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 6;
    Imports[1].Target := 45;
    Imports[2].Target := 34;
    Imports[3].Target := 77;
    Imports[4].Target := 46;
    Imports[5].Target := 37;
    Imports[6].Target := 41;
    Imports[7].Target := 56;
    Imports[8].Target := 7;
    Imports[9].Target := 43;
    Imports[10].Target := 36;
    Imports[11].Target := 76;
    Imports[12].Target := 58;
  end end;

procedure Run174(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B192, B198, B201, B203, B205, B209, B214, B225, B231, B237, B243, B249, B253, B256, B260, B262, B268, B278, B280, B292, B294, B300, B303, B309, B311, B317, B319, B325, B327, B333, B335, B339, B345, B351, B355;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      192: goto B192;
      198: goto B198;
      201: goto B201;
      203: goto B203;
      205: goto B205;
      209: goto B209;
      214: goto B214;
      225: goto B225;
      231: goto B231;
      237: goto B237;
      243: goto B243;
      249: goto B249;
      253: goto B253;
      256: goto B256;
      260: goto B260;
      262: goto B262;
      268: goto B268;
      278: goto B278;
      280: goto B280;
      292: goto B292;
      294: goto B294;
      300: goto B300;
      303: goto B303;
      309: goto B309;
      311: goto B311;
      317: goto B317;
      319: goto B319;
      325: goto B325;
      327: goto B327;
      333: goto B333;
      335: goto B335;
      339: goto B339;
      345: goto B345;
      351: goto B351;
      355: goto B355;
    else D.Trap('invalid continuation') end;
  B192:
    D.Reserve(2);
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(201); goto B201 end end else begin D.Step(198); goto B198 end;
  B198:
    PC := 201;
    D.Invoke(D.Target(9),7);
    Exit;
  B201:
    v1 := D.Argument();
    if v1=0 then begin D.Step(205); goto B205 end else begin D.Step(203); goto B203 end;
  B203:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B205:
    D.ResultWord(1);
    PC := 209;
    D.Invoke(D.Target(5),27);
    Exit;
  B209:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 214;
    D.Invoke(D.Target(13),1);
    Exit;
  B214:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 89);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(253); goto B253 end end else begin D.Step(225); goto B225 end;
  B225:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 78);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(253); goto B253 end end else begin D.Step(231); goto B231 end;
  B231:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 81);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(253); goto B253 end end else begin D.Step(237); goto B237 end;
  B237:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 24);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(253); goto B253 end end else begin D.Step(243); goto B243 end;
  B243:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 65);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(253); goto B253 end end else begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 73);
    D.ResultWord(v2);
    begin D.Step(253); goto B253 end;
  B253:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(262); goto B262 end else begin D.Step(256); goto B256 end;
  B256:
    D.ResultWord(1);
    PC := 260;
    D.Invoke(D.Target(13),7);
    Exit;
  B260:
    begin D.Step(209); goto B209 end;
  B262:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 24);
    if v2=0 then begin D.Step(280); goto B280 end else begin D.Step(268); goto B268 end;
  B268:
    v1 := D.Pool()+1;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 278;
    D.Invoke(D.Target(5),5);
    Exit;
  B278:
    begin D.Step(294); goto B294 end;
  B280:
    v1 := D.Pool()+2;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 292;
    D.Invoke(D.Target(5),5);
    Exit;
  B292:
    D.Release(1);
    begin D.Step(294); goto B294 end;
  B294:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 81);
    if v2=0 then begin D.Step(303); goto B303 end else begin D.Step(300); goto B300 end;
  B300:
    D.Finished^ := True;
    Exit;
  B303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 73);
    if v2=0 then begin D.Step(311); goto B311 end else begin D.Step(309); goto B309 end;
  B309:
    D.Words[D.Global(12)] := 1;
    begin D.Step(311); goto B311 end;
  B311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 65);
    if v2=0 then begin D.Step(319); goto B319 end else begin D.Step(317); goto B317 end;
  B317:
    D.Words[D.Global(11)] := 0;
    begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 97);
    if v2=0 then begin D.Step(327); goto B327 end else begin D.Step(325); goto B325 end;
  B325:
    D.Words[D.Global(13)] := 1;
    begin D.Step(327); goto B327 end;
  B327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 24);
    if v2=0 then begin D.Step(335); goto B335 end else begin D.Step(333); goto B333 end;
  B333:
    D.Words[D.Global(11)] := 0;
    begin D.Step(335); goto B335 end;
  B335:
    D.ResultWord(0);
    PC := 339;
    D.Invoke(D.Target(5),27);
    Exit;
  B339:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 89);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(355); goto B355 end end else begin D.Step(345); goto B345 end;
  B345:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 65);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(355); goto B355 end end else begin D.Step(351); goto B351 end;
  B351:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 24);
    D.ResultWord(v2);
    begin D.Step(355); goto B355 end;
  B355:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B356, B368, B393, B396, B427;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      356: goto B356;
      368: goto B368;
      393: goto B393;
      396: goto B396;
      427: goto B427;
    else D.Trap('invalid continuation') end;
  B356:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(2),5);
    v4 := Ord(v3 <> 132);
    if v4=0 then begin D.Step(396); goto B396 end else begin D.Step(368); goto B368 end;
  B368:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := D.Pool()+16;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.ExternalWord(D.Target(3),10);
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 393;
    D.Invoke(D.Target(5),7);
    Exit;
  B393:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B396:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := D.Pool()+21;
    v3 := D.Reserve(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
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
    PC := 427;
    D.Invoke(D.Target(5),7);
    Exit;
  B427:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B430, B459;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      430: goto B430;
      459: goto B459;
    else D.Trap('invalid continuation') end;
  B430:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(3),9);
    v4 := D.Pool()+26;
    v5 := D.Reserve(2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(17);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.ExternalWord(D.Target(3),10);
    D.Words[D.Check(Int64(v6)+1)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(1);
    PC := 459;
    D.Invoke(D.Target(5),7);
    Exit;
  B459:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B462, B484, B490;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      462: goto B462;
      484: goto B484;
      490: goto B490;
    else D.Trap('invalid continuation') end;
  B462:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+31;
    v6 := D.Reserve(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(12);
    D.SaveValues();
    D.Store(v6);
    v7 := D.Take();
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 484;
    D.Invoke(D.Target(5),7);
    Exit;
  B484:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B490:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B491, B513;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      491: goto B491;
      513: goto B513;
    else D.Trap('invalid continuation') end;
  B491:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+35;
    v6 := D.Reserve(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(12);
    D.SaveValues();
    D.Store(v6);
    v7 := D.Take();
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 513;
    D.Invoke(D.Target(5),7);
    Exit;
  B513:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B516, B547, B553;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      516: goto B516;
      547: goto B547;
      553: goto B553;
    else D.Trap('invalid continuation') end;
  B516:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(3),9);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+39;
    v5 := D.Reserve(2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(17);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.ExternalWord(D.Target(3),10);
    D.Words[D.Check(Int64(v6)+1)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(1);
    PC := 547;
    D.Invoke(D.Target(5),7);
    Exit;
  B547:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B553:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B554, B574, B579, B582, B594, B597, B610;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      554: goto B554;
      574: goto B574;
      579: goto B579;
      582: goto B582;
      594: goto B594;
      597: goto B597;
      610: goto B610;
    else D.Trap('invalid continuation') end;
  B554:
    D.SaveValues();
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 574;
    D.Invoke(D.Target(11),4);
    Exit;
  B574:
    D.Release(2);
    PC := 579;
    D.Invoke(D.Target(9),7);
    Exit;
  B579:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(597); goto B597 end else begin D.Step(582); goto B582 end;
  B582:
    v1 := D.Pool()+44;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 594;
    D.Invoke(D.Target(5),5);
    Exit;
  B594:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B597:
    v1 := D.ExternalWord(D.Target(9),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(1);
    PC := 610;
    D.Invoke(D.Target(9),4);
    Exit;
  B610:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B611, B624, B634, B640, B644;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      611: goto B611;
      624: goto B624;
      634: goto B634;
      640: goto B640;
      644: goto B644;
    else D.Trap('invalid continuation') end;
  B611:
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
    v7 := D.Global(2);
    D.ResultWord(v7);
    PC := 624;
    D.Invoke(D.Target(3),3);
    Exit;
  B624:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 634;
    D.Invoke(D.Target(3),1);
    Exit;
  B634:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(644); goto B644 end else begin D.Step(640); goto B640 end;
  B640:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 644;
    D.Enter(3,D.Frame^);
    Exit;
  B644:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B645, B673, B684, B690, B696;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      645: goto B645;
      673: goto B673;
      684: goto B684;
      690: goto B690;
      696: goto B696;
    else D.Trap('invalid continuation') end;
  B645:
    D.Reserve(1);
    v1 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v2)+0)] := 13;
    v3 := D.Words[D.Global(19)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v5)+6)] := 4096;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Global(19)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(13);
    PC := 673;
    D.Invoke(D.Target(3),69);
    Exit;
  B673:
    v1 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(19)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 684;
    D.Invoke(D.Target(3),69);
    Exit;
  B684:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(696); goto B696 end else begin D.Step(690); goto B690 end;
  B690:
    v1 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v1)+6)] := 1024;
    begin D.Step(696); goto B696 end;
  B696:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B697, B699, B704, B713, B718, B725, B726, B730, B734, B739, B748, B750, B755;
  var v1, v2: LongInt;
  begin
    case PC of
      697: goto B697;
      699: goto B699;
      704: goto B704;
      713: goto B713;
      718: goto B718;
      725: goto B725;
      726: goto B726;
      730: goto B730;
      734: goto B734;
      739: goto B739;
      748: goto B748;
      750: goto B750;
      755: goto B755;
    else D.Trap('invalid continuation') end;
  B697:
    D.Reserve(1);
    begin D.Step(699); goto B699 end;
  B699:
    D.ResultWord(1);
    D.ResultWord(3);
    PC := 704;
    D.Invoke(D.Target(4),7);
    Exit;
  B704:
    v1 := D.Pool()+65;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 713;
    D.Enter(7,D.Frame^);
    Exit;
  B713:
    v1 := D.Pool()+70;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 718;
    D.Enter(8,D.Frame^);
    Exit;
  B718:
    v1 := D.ExternalWord(D.Target(3),8);
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(730); goto B730 end else begin D.Step(725); goto B725 end;
  B725:
    PC := 726;
    D.Enter(9,D.Frame^);
    Exit;
  B726:
    v1 := D.ExternalWord(D.Target(3),8);
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(730); goto B730 end;
  B730:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(750); goto B750 end else begin D.Step(734); goto B734 end;
  B734:
    D.ResultWord(4);
    D.ResultWord(3);
    PC := 739;
    D.Invoke(D.Target(4),7);
    Exit;
  B739:
    v1 := D.Pool()+46;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(74);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 748;
    D.Enter(7,D.Frame^);
    Exit;
  B748:
    begin D.Step(699); goto B699 end;
  B750:
    v1 := D.Pool()+71;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 755;
    D.Enter(8,D.Frame^);
    Exit;
  B755:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B756, B776, B777, B782, B790, B821, B823, B828, B835, B840, B847, B848, B852, B855, B861, B865, B878, B882, B885, B893, B897, B900, B908, B912, B915, B920, B922, B929, B934, B937, B942, B951, B953, B958;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      756: goto B756;
      776: goto B776;
      777: goto B777;
      782: goto B782;
      790: goto B790;
      821: goto B821;
      823: goto B823;
      828: goto B828;
      835: goto B835;
      840: goto B840;
      847: goto B847;
      848: goto B848;
      852: goto B852;
      855: goto B855;
      861: goto B861;
      865: goto B865;
      878: goto B878;
      882: goto B882;
      885: goto B885;
      893: goto B893;
      897: goto B897;
      900: goto B900;
      908: goto B908;
      912: goto B912;
      915: goto B915;
      920: goto B920;
      922: goto B922;
      929: goto B929;
      934: goto B934;
      937: goto B937;
      942: goto B942;
      951: goto B951;
      953: goto B953;
      958: goto B958;
    else D.Trap('invalid continuation') end;
  B756:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+4)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Global(2)];
    D.ResultWord(v9);
    PC := 776;
    D.Invoke(D.Target(3),18);
    Exit;
  B776:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 1);
    if v2=0 then begin D.Step(790); goto B790 end else begin D.Step(782); goto B782 end;
  B782:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+72;
    D.ForwardWords(v1,v2,5);
    begin D.Step(823); goto B823 end;
  B790:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+77;
    D.ResultWord(v4);
    D.ResultWord(40);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(Int64(v5)+1)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 821;
    D.Invoke(D.Target(11),4);
    Exit;
  B821:
    D.Release(4);
    begin D.Step(823); goto B823 end;
  B823:
    D.ResultWord(1);
    D.ResultWord(3);
    PC := 828;
    D.Invoke(D.Target(4),7);
    Exit;
  B828:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 835;
    D.Enter(7,D.Frame^);
    Exit;
  B835:
    v1 := D.Pool()+88;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 840;
    D.Enter(8,D.Frame^);
    Exit;
  B840:
    v1 := D.ExternalWord(D.Target(3),8);
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(852); goto B852 end else begin D.Step(847); goto B847 end;
  B847:
    PC := 848;
    D.Enter(9,D.Frame^);
    Exit;
  B848:
    v1 := D.ExternalWord(D.Target(3),8);
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(852); goto B852 end;
  B852:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(882); goto B882 end else begin D.Step(855); goto B855 end;
  B855:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    PC := 861;
    D.Invoke(D.Target(3),18);
    Exit;
  B861:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(882); goto B882 end else begin D.Step(865); goto B865 end;
  B865:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Reserve(0);
    v3 := D.Pool()+89;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 878;
    D.Enter(7,D.Frame^);
    Exit;
  B878:
    D.Release(2);
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(882); goto B882 end;
  B882:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(897); goto B897 end else begin D.Step(885); goto B885 end;
  B885:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(4080);
    D.ResultWord(0);
    PC := 893;
    D.Invoke(D.Target(3),16);
    Exit;
  B893:
    v1 := D.ExternalWord(D.Target(3),8);
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(897); goto B897 end;
  B897:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(912); goto B912 end else begin D.Step(900); goto B900 end;
  B900:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 908;
    D.Invoke(D.Target(3),34);
    Exit;
  B908:
    v1 := D.ExternalWord(D.Target(3),8);
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(912); goto B912 end;
  B912:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(920); goto B920 end end else begin D.Step(915); goto B915 end;
  B915:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    D.ResultWord(v5);
    begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(934); goto B934 end end else begin D.Step(922); goto B922 end;
  B922:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(934); goto B934 end end else begin D.Step(929); goto B929 end;
  B929:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 <> v4);
    D.ResultWord(v5);
    begin D.Step(934); goto B934 end;
  B934:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(953); goto B953 end else begin D.Step(937); goto B937 end;
  B937:
    D.ResultWord(4);
    D.ResultWord(3);
    PC := 942;
    D.Invoke(D.Target(4),7);
    Exit;
  B942:
    v1 := D.Pool()+46;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(74);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 951;
    D.Enter(7,D.Frame^);
    Exit;
  B951:
    begin D.Step(777); goto B777 end;
  B953:
    v1 := D.Pool()+98;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 958;
    D.Enter(8,D.Frame^);
    Exit;
  B958:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B959, B969, B993, B1007, B1010, B1025, B1039;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      959: goto B959;
      969: goto B969;
      993: goto B993;
      1007: goto B1007;
      1010: goto B1010;
      1025: goto B1025;
      1039: goto B1039;
    else D.Trap('invalid continuation') end;
  B959:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v4 > 1);
    if v5=0 then begin D.Step(1010); goto B1010 end else begin D.Step(969); goto B969 end;
  B969:
    v1 := D.Pool()+99;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Global(6)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := LongInt(Int64(v8) - (1));
    D.Store(v9);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(v2);
    D.SaveValues();
    v10 := D.Words[D.Global(2)];
    D.ResultWord(v10);
    PC := 993;
    D.Invoke(D.Target(3),17);
    Exit;
  B993:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (4096));
    v4 := LongInt(Int64(v3) * (100));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v4,v6,kdDiv);
    D.Store(v7);
    D.ResultWord(4);
    PC := 1007;
    D.Enter(7,D.Frame^);
    Exit;
  B1007:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  B1010:
    v1 := D.Pool()+107;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Global(6)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.SaveValues();
    v5 := D.Words[D.Global(2)];
    D.ResultWord(v5);
    PC := 1025;
    D.Invoke(D.Target(3),17);
    Exit;
  B1025:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (4096));
    v4 := LongInt(Int64(v3) * (100));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v4,v6,kdDiv);
    D.Store(v7);
    D.ResultWord(2);
    PC := 1039;
    D.Enter(7,D.Frame^);
    Exit;
  B1039:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1042, B1061, B1067, B1071, B1077, B1083, B1089, B1093, B1094, B1098, B1114, B1131, B1135, B1138, B1145, B1147, B1176, B1187, B1193, B1197, B1205, B1213, B1217, B1219, B1227, B1235, B1239, B1244, B1247, B1254, B1260, B1262, B1272, B1278, B1282, B1292, B1300, B1304, B1309, B1315, B1318, B1324, B1330, B1334, B1336, B1342, B1347, B1350, B1357, B1363, B1365, B1375, B1381, B1385, B1387, B1392, B1398, B1401, B1404, B1407, B1412, B1421, B1436, B1438, B1451, B1462, B1473, B1479, B1483, B1486, B1495, B1500, B1505, B1513;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1042: goto B1042;
      1061: goto B1061;
      1067: goto B1067;
      1071: goto B1071;
      1077: goto B1077;
      1083: goto B1083;
      1089: goto B1089;
      1093: goto B1093;
      1094: goto B1094;
      1098: goto B1098;
      1114: goto B1114;
      1131: goto B1131;
      1135: goto B1135;
      1138: goto B1138;
      1145: goto B1145;
      1147: goto B1147;
      1176: goto B1176;
      1187: goto B1187;
      1193: goto B1193;
      1197: goto B1197;
      1205: goto B1205;
      1213: goto B1213;
      1217: goto B1217;
      1219: goto B1219;
      1227: goto B1227;
      1235: goto B1235;
      1239: goto B1239;
      1244: goto B1244;
      1247: goto B1247;
      1254: goto B1254;
      1260: goto B1260;
      1262: goto B1262;
      1272: goto B1272;
      1278: goto B1278;
      1282: goto B1282;
      1292: goto B1292;
      1300: goto B1300;
      1304: goto B1304;
      1309: goto B1309;
      1315: goto B1315;
      1318: goto B1318;
      1324: goto B1324;
      1330: goto B1330;
      1334: goto B1334;
      1336: goto B1336;
      1342: goto B1342;
      1347: goto B1347;
      1350: goto B1350;
      1357: goto B1357;
      1363: goto B1363;
      1365: goto B1365;
      1375: goto B1375;
      1381: goto B1381;
      1385: goto B1385;
      1387: goto B1387;
      1392: goto B1392;
      1398: goto B1398;
      1401: goto B1401;
      1404: goto B1404;
      1407: goto B1407;
      1412: goto B1412;
      1421: goto B1421;
      1436: goto B1436;
      1438: goto B1438;
      1451: goto B1451;
      1462: goto B1462;
      1473: goto B1473;
      1479: goto B1479;
      1483: goto B1483;
      1486: goto B1486;
      1495: goto B1495;
      1500: goto B1500;
      1505: goto B1505;
      1513: goto B1513;
    else D.Trap('invalid continuation') end;
  B1042:
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Global(2);
    v3 := D.Words[D.Global(6)];
    v4 := D.Pool()+111;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(127);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 1061;
    D.Invoke(D.Target(3),1);
    Exit;
  B1061:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1071); goto B1071 end else begin D.Step(1067); goto B1067 end;
  B1067:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1071;
    D.Enter(6,D.Frame^);
    Exit;
  B1071:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1077;
    D.Invoke(D.Target(3),28);
    Exit;
  B1077:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1083;
    D.Invoke(D.Target(3),16);
    Exit;
  B1083:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1093); goto B1093 end else begin D.Step(1089); goto B1089 end;
  B1089:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1093;
    D.Enter(6,D.Frame^);
    Exit;
  B1093:
    PC := 1094;
    D.Enter(10,D.Frame^);
    Exit;
  B1094:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1098;
    D.Invoke(D.Target(3),18);
    Exit;
  B1098:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (4096));
    v3 := LongInt(Int64(v2) - (16));
    v4 := LongInt(Int64(v3) - (5120));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Global(3)];
    D.ResultWord(v5);
    PC := 1114;
    D.Invoke(D.Target(3),18);
    Exit;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+10)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v7 := D.Check(D.Frame^+4);
    D.ResultWord(v7);
    D.ResultWord(4096);
    PC := 1131;
    D.Invoke(D.Target(8),1);
    Exit;
  B1131:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 1135;
    D.Invoke(D.Target(3),18);
    Exit;
  B1135:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(1138); goto B1138 end;
  B1138:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1147); goto B1147 end else begin D.Step(1145); goto B1145 end;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(1147); goto B1147 end;
  B1147:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(RolDWord(Cardinal(v6),8 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := LongInt(Int64(v8) + (11206656));
    v10 := LongInt(Int64(v9) + (117440512));
    D.Words[D.Check(Int64(v4)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    D.SaveValues();
    PC := 1176;
    D.Invoke(D.Target(4),1);
    Exit;
  B1176:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 1187;
    D.Invoke(D.Target(3),16);
    Exit;
  B1187:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1193); goto B1193 end;
  B1193:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1197;
    D.Enter(6,D.Frame^);
    Exit;
  B1197:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(4080);
    D.ResultWord(0);
    PC := 1205;
    D.Invoke(D.Target(3),16);
    Exit;
  B1205:
    v1 := D.ExternalWord(D.Target(3),8);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1219); goto B1219 end else begin D.Step(1213); goto B1213 end;
  B1213:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1217;
    D.Enter(3,D.Frame^);
    Exit;
  B1217:
    begin D.Step(1239); goto B1239 end;
  B1219:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 1227;
    D.Invoke(D.Target(3),35);
    Exit;
  B1227:
    v1 := D.ExternalWord(D.Target(3),8);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1239); goto B1239 end else begin D.Step(1235); goto B1235 end;
  B1235:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1239;
    D.Enter(3,D.Frame^);
    Exit;
  B1239:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1315); goto B1315 end else begin D.Step(1244); goto B1244 end;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1315); goto B1315 end else begin D.Step(1247); goto B1247 end;
  B1247:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 16384);
    if v2=0 then begin D.Step(1260); goto B1260 end else begin D.Step(1254); goto B1254 end;
  B1254:
    D.Words[D.Check(D.Frame^+13)] := 16384;
    begin D.Step(1262); goto B1262 end;
  B1260:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(1262); goto B1262 end;
  B1262:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4095);
    D.ResultWord(v3);
    PC := 1272;
    D.Invoke(D.Target(3),34);
    Exit;
  B1272:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1282); goto B1282 end else begin D.Step(1278); goto B1278 end;
  B1278:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1282;
    D.Enter(6,D.Frame^);
    Exit;
  B1282:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4095);
    D.ResultWord(v3);
    PC := 1292;
    D.Invoke(D.Target(3),35);
    Exit;
  B1292:
    v1 := D.ExternalWord(D.Target(3),8);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1304); goto B1304 end else begin D.Step(1300); goto B1300 end;
  B1300:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1304;
    D.Enter(3,D.Frame^);
    Exit;
  B1304:
    v1 := D.Pool()+112;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1309;
    D.Enter(13,D.Frame^);
    Exit;
  B1309:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Check(D.Frame^+13)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(1239); goto B1239 end;
  B1315:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1398); goto B1398 end else begin D.Step(1318); goto B1318 end;
  B1318:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1324;
    D.Invoke(D.Target(3),16);
    Exit;
  B1324:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1336); goto B1336 end else begin D.Step(1330); goto B1330 end;
  B1330:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1334;
    D.Enter(3,D.Frame^);
    Exit;
  B1334:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1336); goto B1336 end;
  B1336:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (4096));
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(1342); goto B1342 end;
  B1342:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1398); goto B1398 end else begin D.Step(1347); goto B1347 end;
  B1347:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1398); goto B1398 end else begin D.Step(1350); goto B1350 end;
  B1350:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 16384);
    if v2=0 then begin D.Step(1363); goto B1363 end else begin D.Step(1357); goto B1357 end;
  B1357:
    D.Words[D.Check(D.Frame^+13)] := 16384;
    begin D.Step(1365); goto B1365 end;
  B1363:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(1365); goto B1365 end;
  B1365:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4095);
    D.ResultWord(v3);
    PC := 1375;
    D.Invoke(D.Target(3),34);
    Exit;
  B1375:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1387); goto B1387 end else begin D.Step(1381); goto B1381 end;
  B1381:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1385;
    D.Enter(3,D.Frame^);
    Exit;
  B1385:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1387); goto B1387 end;
  B1387:
    v1 := D.Pool()+115;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1392;
    D.Enter(13,D.Frame^);
    Exit;
  B1392:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Check(D.Frame^+13)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(1342); goto B1342 end;
  B1398:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1451); goto B1451 end else begin D.Step(1401); goto B1401 end;
  B1401:
    PC := 1404;
    D.Invoke(D.Target(9),7);
    Exit;
  B1404:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1438); goto B1438 end else begin D.Step(1407); goto B1407 end;
  B1407:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(1438); goto B1438 end else begin D.Step(1412); goto B1412 end;
  B1412:
    v1 := D.Pool()+46;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(74);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1421;
    D.Enter(7,D.Frame^);
    Exit;
  B1421:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) - (1));
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1436;
    D.Enter(7,D.Frame^);
    Exit;
  B1436:
    D.Release(2);
    begin D.Step(1438); goto B1438 end;
  B1438:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+14);
    v4 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(1473); goto B1473 end;
  B1451:
    v1 := D.Pool()+46;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(74);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1462;
    D.Invoke(D.Target(5),5);
    Exit;
  B1462:
    v1 := D.Pool()+126;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(47);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1473;
    D.Invoke(D.Target(5),5);
    Exit;
  B1473:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1486); goto B1486 end else begin D.Step(1479); goto B1479 end;
  B1479:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1483;
    D.Enter(11,D.Frame^);
    Exit;
  B1483:
    begin D.Step(1138); goto B1138 end;
  B1486:
    v1 := D.Pool()+46;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(74);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1495;
    D.Enter(7,D.Frame^);
    Exit;
  B1495:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1500;
    D.Invoke(D.Target(3),3);
    Exit;
  B1500:
    v1 := D.Global(3);
    D.ResultWord(v1);
    PC := 1505;
    D.Invoke(D.Target(3),4);
    Exit;
  B1505:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(4096);
    PC := 1513;
    D.Invoke(D.Target(8),2);
    Exit;
  B1513:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1514, B1523, B1529, B1537, B1569, B1571, B1576, B1583, B1588, B1595, B1596, B1600, B1603, B1611, B1615, B1618, B1626, B1630, B1633, B1644, B1664, B1669, B1678, B1680, B1689, B1694, B1702, B1708, B1712;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1514: goto B1514;
      1523: goto B1523;
      1529: goto B1529;
      1537: goto B1537;
      1569: goto B1569;
      1571: goto B1571;
      1576: goto B1576;
      1583: goto B1583;
      1588: goto B1588;
      1595: goto B1595;
      1596: goto B1596;
      1600: goto B1600;
      1603: goto B1603;
      1611: goto B1611;
      1615: goto B1615;
      1618: goto B1618;
      1626: goto B1626;
      1630: goto B1630;
      1633: goto B1633;
      1644: goto B1644;
      1664: goto B1664;
      1669: goto B1669;
      1678: goto B1678;
      1680: goto B1680;
      1689: goto B1689;
      1694: goto B1694;
      1702: goto B1702;
      1708: goto B1708;
      1712: goto B1712;
    else D.Trap('invalid continuation') end;
  B1514:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(1523); goto B1523 end;
  B1523:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 1);
    if v3=0 then begin D.Step(1537); goto B1537 end else begin D.Step(1529); goto B1529 end;
  B1529:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+138;
    D.ForwardWords(v1,v2,5);
    begin D.Step(1571); goto B1571 end;
  B1537:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+143;
    D.ResultWord(v4);
    D.ResultWord(40);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(Int64(v5)+1)] := v9;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 1569;
    D.Invoke(D.Target(11),4);
    Exit;
  B1569:
    D.Release(4);
    begin D.Step(1571); goto B1571 end;
  B1571:
    D.ResultWord(1);
    D.ResultWord(3);
    PC := 1576;
    D.Invoke(D.Target(4),7);
    Exit;
  B1576:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1583;
    D.Enter(7,D.Frame^);
    Exit;
  B1583:
    v1 := D.Pool()+154;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1588;
    D.Enter(8,D.Frame^);
    Exit;
  B1588:
    v1 := D.ExternalWord(D.Target(3),8);
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(1600); goto B1600 end else begin D.Step(1595); goto B1595 end;
  B1595:
    PC := 1596;
    D.Enter(9,D.Frame^);
    Exit;
  B1596:
    v1 := D.ExternalWord(D.Target(3),8);
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1600); goto B1600 end;
  B1600:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(1615); goto B1615 end else begin D.Step(1603); goto B1603 end;
  B1603:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(4080);
    D.ResultWord(0);
    PC := 1611;
    D.Invoke(D.Target(3),16);
    Exit;
  B1611:
    v1 := D.ExternalWord(D.Target(3),8);
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1615); goto B1615 end;
  B1615:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(1630); goto B1630 end else begin D.Step(1618); goto B1618 end;
  B1618:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 1626;
    D.Invoke(D.Target(3),34);
    Exit;
  B1626:
    v1 := D.ExternalWord(D.Target(3),8);
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1630); goto B1630 end;
  B1630:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(1664); goto B1664 end else begin D.Step(1633); goto B1633 end;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := SarLongInt(v2,16 and 31);
    v4 := Ord(v3 = 1963);
    if v4=0 then begin D.Step(1664); goto B1664 end else begin D.Step(1644); goto B1644 end;
  B1644:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := v3 and (65535);
    v5 := SarLongInt(v4,8 and 31);
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := v7 and (255);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v8 = v9);
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(1680); goto B1680 end else begin D.Step(1664); goto B1664 end;
  B1664:
    D.ResultWord(4);
    D.ResultWord(3);
    PC := 1669;
    D.Invoke(D.Target(4),7);
    Exit;
  B1669:
    v1 := D.Pool()+46;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(74);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1678;
    D.Enter(7,D.Frame^);
    Exit;
  B1678:
    begin D.Step(1523); goto B1523 end;
  B1680:
    v1 := D.Pool()+46;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(74);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1689;
    D.Enter(7,D.Frame^);
    Exit;
  B1689:
    v1 := D.Pool()+155;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1694;
    D.Enter(8,D.Frame^);
    Exit;
  B1694:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(4096);
    D.ResultWord(0);
    PC := 1702;
    D.Invoke(D.Target(3),16);
    Exit;
  B1702:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1712); goto B1712 end else begin D.Step(1708); goto B1708 end;
  B1708:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1712;
    D.Enter(6,D.Frame^);
    Exit;
  B1712:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1713, B1723, B1747, B1761, B1764, B1779, B1793;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1713: goto B1713;
      1723: goto B1723;
      1747: goto B1747;
      1761: goto B1761;
      1764: goto B1764;
      1779: goto B1779;
      1793: goto B1793;
    else D.Trap('invalid continuation') end;
  B1713:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 > 1);
    if v5=0 then begin D.Step(1764); goto B1764 end else begin D.Step(1723); goto B1723 end;
  B1723:
    v1 := D.Pool()+156;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Global(6)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v8) - (1));
    D.Store(v9);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(v2);
    D.SaveValues();
    v10 := D.Words[D.Global(2)];
    D.ResultWord(v10);
    PC := 1747;
    D.Invoke(D.Target(3),17);
    Exit;
  B1747:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (4096));
    v4 := LongInt(Int64(v3) * (100));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v4,v6,kdDiv);
    D.Store(v7);
    D.ResultWord(4);
    PC := 1761;
    D.Enter(7,D.Frame^);
    Exit;
  B1761:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  B1764:
    v1 := D.Pool()+164;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Global(6)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.SaveValues();
    v5 := D.Words[D.Global(2)];
    D.ResultWord(v5);
    PC := 1779;
    D.Invoke(D.Target(3),17);
    Exit;
  B1779:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (4096));
    v4 := LongInt(Int64(v3) * (100));
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v4,v6,kdDiv);
    D.Store(v7);
    D.ResultWord(2);
    PC := 1793;
    D.Enter(7,D.Frame^);
    Exit;
  B1793:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1796, B1811, B1816, B1828, B1834, B1838, B1855, B1863, B1867, B1872, B1877, B1888, B1894, B1900, B1904, B1909, B1916, B1922, B1924, B1934, B1940, B1944, B1954, B1960, B1964, B1970, B1976, B1985, B1990, B2005, B2007, B2015, B2024, B2029, B2037;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1796: goto B1796;
      1811: goto B1811;
      1816: goto B1816;
      1828: goto B1828;
      1834: goto B1834;
      1838: goto B1838;
      1855: goto B1855;
      1863: goto B1863;
      1867: goto B1867;
      1872: goto B1872;
      1877: goto B1877;
      1888: goto B1888;
      1894: goto B1894;
      1900: goto B1900;
      1904: goto B1904;
      1909: goto B1909;
      1916: goto B1916;
      1922: goto B1922;
      1924: goto B1924;
      1934: goto B1934;
      1940: goto B1940;
      1944: goto B1944;
      1954: goto B1954;
      1960: goto B1960;
      1964: goto B1964;
      1970: goto B1970;
      1976: goto B1976;
      1985: goto B1985;
      1990: goto B1990;
      2005: goto B2005;
      2007: goto B2007;
      2015: goto B2015;
      2024: goto B2024;
      2029: goto B2029;
      2037: goto B2037;
    else D.Trap('invalid continuation') end;
  B1796:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 1811;
    D.Invoke(D.Target(8),1);
    Exit;
  B1811:
    v1 := D.Global(3);
    D.ResultWord(v1);
    PC := 1816;
    D.Invoke(D.Target(3),3);
    Exit;
  B1816:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(6)];
    v3 := D.Pool()+168;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 1828;
    D.Invoke(D.Target(3),1);
    Exit;
  B1828:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1838); goto B1838 end else begin D.Step(1834); goto B1834 end;
  B1834:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1838;
    D.Enter(6,D.Frame^);
    Exit;
  B1838:
    v1 := D.Global(3);
    D.Store(v1);
    v2 := D.Pool()+169;
    v3 := D.Pool()+170;
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(4096);
    PC := 1855;
    D.Invoke(D.Target(3),2);
    Exit;
  B1855:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1867); goto B1867 end else begin D.Step(1863); goto B1863 end;
  B1863:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1867;
    D.Enter(6,D.Frame^);
    Exit;
  B1867:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1872); goto B1872 end;
  B1872:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1877;
    D.Enter(14,D.Frame^);
    Exit;
  B1877:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(3)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Global(3)];
    D.ResultWord(v4);
    PC := 1888;
    D.Invoke(D.Target(3),17);
    Exit;
  B1888:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    PC := 1894;
    D.Invoke(D.Target(3),21);
    Exit;
  B1894:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1904); goto B1904 end else begin D.Step(1900); goto B1900 end;
  B1900:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1904;
    D.Enter(6,D.Frame^);
    Exit;
  B1904:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1976); goto B1976 end else begin D.Step(1909); goto B1909 end;
  B1909:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 16384);
    if v2=0 then begin D.Step(1922); goto B1922 end else begin D.Step(1916); goto B1916 end;
  B1916:
    D.Words[D.Check(D.Frame^+10)] := 16384;
    begin D.Step(1924); goto B1924 end;
  B1922:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1924); goto B1924 end;
  B1924:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4095);
    D.ResultWord(v3);
    PC := 1934;
    D.Invoke(D.Target(3),34);
    Exit;
  B1934:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1944); goto B1944 end else begin D.Step(1940); goto B1940 end;
  B1940:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1944;
    D.Enter(6,D.Frame^);
    Exit;
  B1944:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4095);
    D.ResultWord(v3);
    PC := 1954;
    D.Invoke(D.Target(3),35);
    Exit;
  B1954:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1964); goto B1964 end else begin D.Step(1960); goto B1960 end;
  B1960:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1964;
    D.Enter(6,D.Frame^);
    Exit;
  B1964:
    v1 := D.Pool()+171;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1970;
    D.Enter(16,D.Frame^);
    Exit;
  B1970:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(1904); goto B1904 end;
  B1976:
    v1 := D.Pool()+46;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(74);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1985;
    D.Enter(7,D.Frame^);
    Exit;
  B1985:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(2007); goto B2007 end else begin D.Step(1990); goto B1990 end;
  B1990:
    v1 := D.Pool()+173;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2005;
    D.Enter(7,D.Frame^);
    Exit;
  B2005:
    D.Release(2);
    begin D.Step(2007); goto B2007 end;
  B2007:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1872); goto B1872 end else begin D.Step(2015); goto B2015 end;
  B2015:
    v1 := D.Pool()+46;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(74);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2024;
    D.Enter(7,D.Frame^);
    Exit;
  B2024:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 2029;
    D.Invoke(D.Target(3),3);
    Exit;
  B2029:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(4096);
    PC := 2037;
    D.Invoke(D.Target(8),2);
    Exit;
  B2037:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2038, B2042, B2048, B2056, B2069, B2075, B2081, B2087, B2093, B2097, B2099, B2114, B2121, B2126;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2038: goto B2038;
      2042: goto B2042;
      2048: goto B2048;
      2056: goto B2056;
      2069: goto B2069;
      2075: goto B2075;
      2081: goto B2081;
      2087: goto B2087;
      2093: goto B2093;
      2097: goto B2097;
      2099: goto B2099;
      2114: goto B2114;
      2121: goto B2121;
      2126: goto B2126;
    else D.Trap('invalid continuation') end;
  B2038:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(2042); goto B2042 end;
  B2042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(2126); goto B2126 end else begin D.Step(2048); goto B2048 end;
  B2048:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2126); goto B2126 end else begin D.Step(2056); goto B2056 end;
  B2056:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 = 42);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2097); goto B2097 end end else begin D.Step(2069); goto B2069 end;
  B2069:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 63);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2097); goto B2097 end end else begin D.Step(2075); goto B2075 end;
  B2075:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 91);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2097); goto B2097 end end else begin D.Step(2081); goto B2081 end;
  B2081:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 93);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2097); goto B2097 end end else begin D.Step(2087); goto B2087 end;
  B2087:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 123);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2097); goto B2097 end end else begin D.Step(2093); goto B2093 end;
  B2093:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 125);
    D.ResultWord(v2);
    begin D.Step(2097); goto B2097 end;
  B2097:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2121); goto B2121 end else begin D.Step(2099); goto B2099 end;
  B2099:
    v1 := D.Pool()+181;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Global(6)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(44);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2114;
    D.Invoke(D.Target(5),5);
    Exit;
  B2114:
    D.Release(2);
    D.ResultWord(131);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2121:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2042); goto B2042 end;
  B2126:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2127, B2137, B2147, B2152, B2156, B2160, B2170, B2171, B2199, B2211, B2221, B2226, B2234, B2235, B2243, B2247;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2127: goto B2127;
      2137: goto B2137;
      2147: goto B2147;
      2152: goto B2152;
      2156: goto B2156;
      2160: goto B2160;
      2170: goto B2170;
      2171: goto B2171;
      2199: goto B2199;
      2211: goto B2211;
      2221: goto B2221;
      2226: goto B2226;
      2234: goto B2234;
      2235: goto B2235;
      2243: goto B2243;
      2247: goto B2247;
    else D.Trap('invalid continuation') end;
  B2127:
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
    PC := 2137;
    D.Enter(17,D.Frame^);
    Exit;
  B2137:
    v1 := D.Global(3);
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2147;
    D.Invoke(D.Target(3),1);
    Exit;
  B2147:
    v1 := D.ExternalWord(D.Target(3),8);
    if v1=0 then begin D.Step(2171); goto B2171 end else begin D.Step(2152); goto B2152 end;
  B2152:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 2156;
    D.Invoke(D.Target(3),22);
    Exit;
  B2156:
    v1 := D.Argument();
    v2 := v1 and (4);
    if v2=0 then begin D.Step(2171); goto B2171 end else begin D.Step(2160); goto B2160 end;
  B2160:
    D.Words[D.Global(9)] := 1;
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(4096);
    PC := 2170;
    D.Invoke(D.Target(3),28);
    Exit;
  B2170:
    D.ReturnFrame();
    Exit;
  B2171:
    D.Words[D.Global(9)] := 0;
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+193;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 2199;
    D.Invoke(D.Target(11),4);
    Exit;
  B2199:
    D.Release(3);
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2211;
    D.Invoke(D.Target(11),3);
    Exit;
  B2211:
    v1 := D.Global(3);
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2221;
    D.Invoke(D.Target(3),1);
    Exit;
  B2221:
    v1 := D.ExternalWord(D.Target(3),8);
    if v1=0 then begin D.Step(2235); goto B2235 end else begin D.Step(2226); goto B2226 end;
  B2226:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(4096);
    PC := 2234;
    D.Invoke(D.Target(3),28);
    Exit;
  B2234:
    D.ReturnFrame();
    Exit;
  B2235:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := Ord(v1 <> 143);
    if v2=0 then begin D.Step(2247); goto B2247 end else begin D.Step(2243); goto B2243 end;
  B2243:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 2247;
    D.Enter(6,D.Frame^);
    Exit;
  B2247:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2252, B2256, B2262, B2266, B2273, B2278, B2281, B2284, B2287, B2300, B2303, B2306, B2316, B2319, B2329, B2332, B2349, B2353, B2369, B2371, B2377, B2381, B2389, B2406, B2420, B2424, B2432, B2442, B2448, B2452;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2252: goto B2252;
      2256: goto B2256;
      2262: goto B2262;
      2266: goto B2266;
      2273: goto B2273;
      2278: goto B2278;
      2281: goto B2281;
      2284: goto B2284;
      2287: goto B2287;
      2300: goto B2300;
      2303: goto B2303;
      2306: goto B2306;
      2316: goto B2316;
      2319: goto B2319;
      2329: goto B2329;
      2332: goto B2332;
      2349: goto B2349;
      2353: goto B2353;
      2369: goto B2369;
      2371: goto B2371;
      2377: goto B2377;
      2381: goto B2381;
      2389: goto B2389;
      2406: goto B2406;
      2420: goto B2420;
      2424: goto B2424;
      2432: goto B2432;
      2442: goto B2442;
      2448: goto B2448;
      2452: goto B2452;
    else D.Trap('invalid continuation') end;
  B2252:
    D.Reserve(1);
    PC := 2256;
    D.Enter(17,D.Frame^);
    Exit;
  B2256:
    v1 := D.Pool()+195;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2262;
    D.Enter(18,D.Frame^);
    Exit;
  B2262:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2329); goto B2329 end else begin D.Step(2266); goto B2266 end;
  B2266:
    v1 := D.Words[D.Global(3)];
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2329); goto B2329 end else begin D.Step(2273); goto B2273 end;
  B2273:
    v1 := D.Global(3);
    D.ResultWord(v1);
    PC := 2278;
    D.Invoke(D.Target(3),3);
    Exit;
  B2278:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(2329); goto B2329 end else begin D.Step(2281); goto B2281 end;
  B2281:
    PC := 2284;
    D.Invoke(D.Target(9),7);
    Exit;
  B2284:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2329); goto B2329 end else begin D.Step(2287); goto B2287 end;
  B2287:
    v1 := D.Pool()+196;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2300;
    D.Invoke(D.Target(5),5);
    Exit;
  B2300:
    D.Release(1);
    PC := 2303;
    D.Enter(1,D.Frame^);
    Exit;
  B2303:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2319); goto B2319 end else begin D.Step(2306); goto B2306 end;
  B2306:
    v1 := D.Pool()+206;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2316;
    D.Invoke(D.Target(5),5);
    Exit;
  B2316:
    D.Finished^ := True;
    Exit;
  B2319:
    v1 := D.Pool()+207;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2329;
    D.Invoke(D.Target(5),5);
    Exit;
  B2329:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(2353); goto B2353 end else begin D.Step(2332); goto B2332 end;
  B2332:
    v1 := D.Global(3);
    D.Store(v1);
    v2 := D.Pool()+208;
    v3 := D.Pool()+209;
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(4096);
    PC := 2349;
    D.Invoke(D.Target(3),2);
    Exit;
  B2349:
    D.Release(1);
    begin D.Step(2371); goto B2371 end;
  B2353:
    v1 := D.Global(3);
    D.Store(v1);
    v2 := D.Words[D.Global(6)];
    v3 := D.Pool()+210;
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(4096);
    PC := 2369;
    D.Invoke(D.Target(3),2);
    Exit;
  B2369:
    D.Release(1);
    begin D.Step(2371); goto B2371 end;
  B2371:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2381); goto B2381 end else begin D.Step(2377); goto B2377 end;
  B2377:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 2381;
    D.Enter(6,D.Frame^);
    Exit;
  B2381:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(4096);
    PC := 2389;
    D.Invoke(D.Target(3),28);
    Exit;
  B2389:
    v1 := D.Global(4);
    D.Store(v1);
    v2 := D.Pool()+211;
    v3 := D.Pool()+212;
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(4096);
    PC := 2406;
    D.Invoke(D.Target(3),2);
    Exit;
  B2406:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+213;
    D.ForwardWords(v1,v2,2);
    v3 := D.ExternalWord(D.Target(3),8);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2424); goto B2424 end else begin D.Step(2420); goto B2420 end;
  B2420:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2424;
    D.Enter(6,D.Frame^);
    Exit;
  B2424:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 2432;
    D.Invoke(D.Target(3),28);
    Exit;
  B2432:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2442;
    D.Invoke(D.Target(3),31);
    Exit;
  B2442:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2452); goto B2452 end else begin D.Step(2448); goto B2448 end;
  B2448:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 2452;
    D.Enter(6,D.Frame^);
    Exit;
  B2452:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2453, B2459, B2473;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2453: goto B2453;
      2459: goto B2459;
      2473: goto B2473;
    else D.Trap('invalid continuation') end;
  B2453:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2473); goto B2473 end else begin D.Step(2459); goto B2459 end;
  B2459:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.ExternalWord(D.Target(3),9);
    D.Words[D.Check(Int64(v2)+22)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v6);
    D.ResultWord(31);
    PC := 2473;
    D.Enter(3,D.Frame^);
    Exit;
  B2473:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2474, B2489, B2538, B2540, B2548, B2550, B2558, B2560, B2568, B2570, B2578, B2580, B2586, B2590, B2596, B2600;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2474: goto B2474;
      2489: goto B2489;
      2538: goto B2538;
      2540: goto B2540;
      2548: goto B2548;
      2550: goto B2550;
      2558: goto B2558;
      2560: goto B2560;
      2568: goto B2568;
      2570: goto B2570;
      2578: goto B2578;
      2580: goto B2580;
      2586: goto B2586;
      2590: goto B2590;
      2596: goto B2596;
      2600: goto B2600;
    else D.Trap('invalid continuation') end;
  B2474:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(Int64(v3)+22)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 2489;
    D.Invoke(D.Target(4),1);
    Exit;
  B2489:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+16)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+11)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+16)];
    D.Words[D.Check(Int64(v5)+15)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+12)] := 0;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+21)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+13)] := 0;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+14)] := 0;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+17)] := 0;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v13)+19)] := 0;
    v14 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v14)+18)] := 0;
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v15)+20)] := 0;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := LongInt(Int64(v17) + (12));
    D.ResultWord(v16);
    D.ResultWord(4);
    D.ResultWord(v18);
    PC := 2538;
    D.Invoke(D.Target(3),24);
    Exit;
  B2538:
    PC := 2540;
    D.Enter(21,D.Frame^);
    Exit;
  B2540:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v3);
    PC := 2548;
    D.Invoke(D.Target(3),24);
    Exit;
  B2548:
    PC := 2550;
    D.Enter(21,D.Frame^);
    Exit;
  B2550:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (14));
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v3);
    PC := 2558;
    D.Invoke(D.Target(3),24);
    Exit;
  B2558:
    PC := 2560;
    D.Enter(21,D.Frame^);
    Exit;
  B2560:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (15));
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 2568;
    D.Invoke(D.Target(3),24);
    Exit;
  B2568:
    PC := 2570;
    D.Enter(21,D.Frame^);
    Exit;
  B2570:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 2578;
    D.Invoke(D.Target(3),24);
    Exit;
  B2578:
    PC := 2580;
    D.Enter(21,D.Frame^);
    Exit;
  B2580:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 2586;
    D.Invoke(D.Target(3),22);
    Exit;
  B2586:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+10)] := v2;
    PC := 2590;
    D.Enter(21,D.Frame^);
    Exit;
  B2590:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 2596;
    D.Invoke(D.Target(3),18);
    Exit;
  B2596:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+13)] := v2;
    PC := 2600;
    D.Enter(21,D.Frame^);
    Exit;
  B2600:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2601, B2607, B2623;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2601: goto B2601;
      2607: goto B2607;
      2623: goto B2623;
    else D.Trap('invalid continuation') end;
  B2601:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2623); goto B2623 end else begin D.Step(2607); goto B2607 end;
  B2607:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.ExternalWord(D.Target(3),9);
    D.Words[D.Check(Int64(v2)+22)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v6);
    D.ResultWord(31);
    PC := 2623;
    D.Enter(3,D.Frame^);
    Exit;
  B2623:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2624, B2647, B2655, B2669, B2670, B2675, B2680;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2624: goto B2624;
      2647: goto B2647;
      2655: goto B2655;
      2669: goto B2669;
      2670: goto B2670;
      2675: goto B2675;
      2680: goto B2680;
    else D.Trap('invalid continuation') end;
  B2624:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Check(D.Frame^+6);
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Pool()+215;
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(31);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 2647;
    D.Invoke(D.Target(3),46);
    Exit;
  B2647:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2670); goto B2670 end else begin D.Step(2655); goto B2655 end;
  B2655:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(3),9);
    D.Words[D.Check(Int64(v1)+22)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    D.ResultWord(31);
    PC := 2669;
    D.Enter(3,D.Frame^);
    Exit;
  B2669:
    D.ReturnFrame();
    Exit;
  B2670:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2675;
    D.Enter(20,D.Frame^);
    Exit;
  B2675:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 2680;
    D.Invoke(D.Target(3),3);
    Exit;
  B2680:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2681, B2695, B2743, B2746, B2753, B2796, B2799, B2831;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2681: goto B2681;
      2695: goto B2695;
      2743: goto B2743;
      2746: goto B2746;
      2753: goto B2753;
      2796: goto B2796;
      2799: goto B2799;
      2831: goto B2831;
    else D.Trap('invalid continuation') end;
  B2681:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 >= 1000000);
    if v5=0 then begin D.Step(2746); goto B2746 end else begin D.Step(2695); goto B2695 end;
  B2695:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+219;
    D.ResultWord(v5);
    D.ResultWord(14);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := KronosDivide(v7,1000000,kdDiv);
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := KronosDivide(v9,1000,kdDiv);
    v11 := KronosDivide(v10,1000,kdMod);
    D.Words[D.Check(Int64(v6)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := KronosDivide(v12,1000,kdMod);
    D.Words[D.Check(Int64(v6)+2)] := v13;
    D.RestoreValues(v6);
    D.ResultWord(2);
    PC := 2743;
    D.Invoke(D.Target(11),4);
    Exit;
  B2743:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  B2746:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 1000);
    if v2=0 then begin D.Step(2799); goto B2799 end else begin D.Step(2753); goto B2753 end;
  B2753:
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+223;
    D.ResultWord(v5);
    D.ResultWord(13);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+0)] := 3;
    v7 := D.Pool()+216;
    D.Words[D.Check(Int64(v6)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := KronosDivide(v8,1000,kdDiv);
    D.Words[D.Check(Int64(v6)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := KronosDivide(v10,1000,kdMod);
    D.Words[D.Check(Int64(v6)+3)] := v11;
    D.RestoreValues(v6);
    D.ResultWord(3);
    PC := 2796;
    D.Invoke(D.Target(11),4);
    Exit;
  B2796:
    D.Release(6);
    D.ReturnFrame();
    Exit;
  B2799:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+227;
    D.ResultWord(v5);
    D.ResultWord(9);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+0)] := 7;
    v7 := D.Pool()+216;
    D.Words[D.Check(Int64(v6)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+2)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(2);
    PC := 2831;
    D.Invoke(D.Target(11),4);
    Exit;
  B2831:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2834, B2841, B2847, B2851;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2834: goto B2834;
      2841: goto B2841;
      2847: goto B2847;
      2851: goto B2851;
    else D.Trap('invalid continuation') end;
  B2834:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2841;
    D.Invoke(D.Target(3),16);
    Exit;
  B2841:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2851); goto B2851 end else begin D.Step(2847); goto B2847 end;
  B2847:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2851;
    D.Enter(6,D.Frame^);
    Exit;
  B2851:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2852, B2858, B2864, B2868;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2852: goto B2852;
      2858: goto B2858;
      2864: goto B2864;
      2868: goto B2868;
    else D.Trap('invalid continuation') end;
  B2852:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2858;
    D.Invoke(D.Target(3),37);
    Exit;
  B2858:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2868); goto B2868 end else begin D.Step(2864); goto B2864 end;
  B2864:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2868;
    D.Enter(6,D.Frame^);
    Exit;
  B2868:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2869, B2877, B2883, B2887;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2869: goto B2869;
      2877: goto B2877;
      2883: goto B2883;
      2887: goto B2887;
    else D.Trap('invalid continuation') end;
  B2869:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2877;
    D.Invoke(D.Target(3),31);
    Exit;
  B2877:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2887); goto B2887 end else begin D.Step(2883); goto B2883 end;
  B2883:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2887;
    D.Enter(6,D.Frame^);
    Exit;
  B2887:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2888, B2899, B2905, B2909;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2888: goto B2888;
      2899: goto B2899;
      2905: goto B2905;
      2909: goto B2909;
    else D.Trap('invalid continuation') end;
  B2888:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 2899;
    D.Invoke(D.Target(3),39);
    Exit;
  B2899:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2909); goto B2909 end else begin D.Step(2905); goto B2905 end;
  B2905:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2909;
    D.Enter(6,D.Frame^);
    Exit;
  B2909:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2910, B2921, B2927, B2931, B2932;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2910: goto B2910;
      2921: goto B2921;
      2927: goto B2927;
      2931: goto B2931;
      2932: goto B2932;
    else D.Trap('invalid continuation') end;
  B2910:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Global(4)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2921;
    D.Invoke(D.Target(3),36);
    Exit;
  B2921:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2932); goto B2932 end else begin D.Step(2927); goto B2927 end;
  B2927:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2931;
    D.Enter(6,D.Frame^);
    Exit;
  B2931:
    D.ReturnFrame();
    Exit;
  B2932:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2936, B2943, B2949, B2953;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2936: goto B2936;
      2943: goto B2943;
      2949: goto B2949;
      2953: goto B2953;
    else D.Trap('invalid continuation') end;
  B2936:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2943;
    D.Invoke(D.Target(3),30);
    Exit;
  B2943:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2953); goto B2953 end else begin D.Step(2949); goto B2949 end;
  B2949:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2953;
    D.Enter(6,D.Frame^);
    Exit;
  B2953:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2954, B2965, B2971, B2975, B2976;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2954: goto B2954;
      2965: goto B2965;
      2971: goto B2971;
      2975: goto B2975;
      2976: goto B2976;
    else D.Trap('invalid continuation') end;
  B2954:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2965;
    D.Invoke(D.Target(3),30);
    Exit;
  B2965:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2976); goto B2976 end else begin D.Step(2971); goto B2971 end;
  B2971:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2975;
    D.Enter(6,D.Frame^);
    Exit;
  B2975:
    D.ReturnFrame();
    Exit;
  B2976:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2983, B2993, B3000, B3013, B3020, B3029, B3034, B3038, B3042, B3046, B3050, B3054, B3058, B3062, B3067, B3072, B3077, B3082, B3087, B3090, B3094;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2983: goto B2983;
      2993: goto B2993;
      3000: goto B3000;
      3013: goto B3013;
      3020: goto B3020;
      3029: goto B3029;
      3034: goto B3034;
      3038: goto B3038;
      3042: goto B3042;
      3046: goto B3046;
      3050: goto B3050;
      3054: goto B3054;
      3058: goto B3058;
      3062: goto B3062;
      3067: goto B3067;
      3072: goto B3072;
      3077: goto B3077;
      3082: goto B3082;
      3087: goto B3087;
      3090: goto B3090;
      3094: goto B3094;
    else D.Trap('invalid continuation') end;
  B2983:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2993;
    D.Invoke(D.Target(11),1);
    Exit;
  B2993:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 > 255);
    if v2=0 then begin D.Step(3020); goto B3020 end else begin D.Step(3000); goto B3000 end;
  B3000:
    v1 := D.Pool()+230;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3013;
    D.Invoke(D.Target(5),5);
    Exit;
  B3013:
    D.Release(1);
    D.ResultWord(165);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3020:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.ResultWord(1464626032);
    PC := 3029;
    D.Enter(27,D.Frame^);
    Exit;
  B3029:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    D.ResultWord(v2);
    PC := 3034;
    D.Enter(27,D.Frame^);
    Exit;
  B3034:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.ResultWord(v2);
    PC := 3038;
    D.Enter(27,D.Frame^);
    Exit;
  B3038:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    PC := 3042;
    D.Enter(27,D.Frame^);
    Exit;
  B3042:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.ResultWord(v2);
    PC := 3046;
    D.Enter(27,D.Frame^);
    Exit;
  B3046:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.ResultWord(v2);
    PC := 3050;
    D.Enter(27,D.Frame^);
    Exit;
  B3050:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.ResultWord(v2);
    PC := 3054;
    D.Enter(27,D.Frame^);
    Exit;
  B3054:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.ResultWord(v2);
    PC := 3058;
    D.Enter(27,D.Frame^);
    Exit;
  B3058:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    D.ResultWord(v2);
    PC := 3062;
    D.Enter(27,D.Frame^);
    Exit;
  B3062:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    D.ResultWord(v2);
    PC := 3067;
    D.Enter(27,D.Frame^);
    Exit;
  B3067:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    D.ResultWord(v2);
    PC := 3072;
    D.Enter(27,D.Frame^);
    Exit;
  B3072:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    PC := 3077;
    D.Enter(27,D.Frame^);
    Exit;
  B3077:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    D.ResultWord(v2);
    PC := 3082;
    D.Enter(27,D.Frame^);
    Exit;
  B3082:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.ResultWord(v2);
    PC := 3087;
    D.Enter(27,D.Frame^);
    Exit;
  B3087:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3090;
    D.Enter(26,D.Frame^);
    Exit;
  B3090:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3094;
    D.Enter(28,D.Frame^);
    Exit;
  B3094:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3095, B3128, B3146, B3155, B3189, B3193, B3231, B3233, B3237, B3240, B3243, B3248, B3263, B3266, B3270, B3280, B3281, B3285, B3295, B3297, B3307, B3311, B3316, B3326, B3337, B3343, B3348, B3355, B3365, B3388, B3396, B3401, B3411, B3425, B3436, B3439, B3442, B3460, B3479, B3483, B3517, B3519, B3526, B3533, B3539, B3549, B3557, B3567, B3571, B3589, B3593, B3622, B3630, B3632, B3635, B3637, B3650, B3652, B3664, B3666, B3671, B3682;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3095: goto B3095;
      3128: goto B3128;
      3146: goto B3146;
      3155: goto B3155;
      3189: goto B3189;
      3193: goto B3193;
      3231: goto B3231;
      3233: goto B3233;
      3237: goto B3237;
      3240: goto B3240;
      3243: goto B3243;
      3248: goto B3248;
      3263: goto B3263;
      3266: goto B3266;
      3270: goto B3270;
      3280: goto B3280;
      3281: goto B3281;
      3285: goto B3285;
      3295: goto B3295;
      3297: goto B3297;
      3307: goto B3307;
      3311: goto B3311;
      3316: goto B3316;
      3326: goto B3326;
      3337: goto B3337;
      3343: goto B3343;
      3348: goto B3348;
      3355: goto B3355;
      3365: goto B3365;
      3388: goto B3388;
      3396: goto B3396;
      3401: goto B3401;
      3411: goto B3411;
      3425: goto B3425;
      3436: goto B3436;
      3439: goto B3439;
      3442: goto B3442;
      3460: goto B3460;
      3479: goto B3479;
      3483: goto B3483;
      3517: goto B3517;
      3519: goto B3519;
      3526: goto B3526;
      3533: goto B3533;
      3539: goto B3539;
      3549: goto B3549;
      3557: goto B3557;
      3567: goto B3567;
      3571: goto B3571;
      3589: goto B3589;
      3593: goto B3593;
      3622: goto B3622;
      3630: goto B3630;
      3632: goto B3632;
      3635: goto B3635;
      3637: goto B3637;
      3650: goto B3650;
      3652: goto B3652;
      3664: goto B3664;
      3666: goto B3666;
      3671: goto B3671;
      3682: goto B3682;
    else D.Trap('invalid continuation') end;
  B3095:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Reserve(23);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Check(D.Frame^+4);
    D.ResultWord(v8);
    D.SaveValues();
    v9 := D.Words[D.Global(18)];
    D.ResultWord(v9);
    D.ResultWord(255);
    PC := 3128;
    D.Invoke(D.Target(11),1);
    Exit;
  B3128:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Argument();
    Inc(D.Words[D.Check(v4)],v3);
    D.Words[D.Global(12)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+16)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(3682); goto B3682 end else begin D.Step(3146); goto B3146 end;
  B3146:
    v1 := D.Words[D.Global(18)];
    v2 := D.Pool()+237;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3193); goto B3193 end else begin D.Step(3155); goto B3155 end;
  B3155:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+238;
    D.ResultWord(v4);
    D.ResultWord(3);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(v7))];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(Int64(v5)+0)] := v11;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3189;
    D.Invoke(D.Target(11),4);
    Exit;
  B3189:
    D.Release(3);
    begin D.Step(3233); goto B3233 end;
  B3193:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+239;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Check(v7);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Words[D.Check(Int64(v10)+(v8))];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(Int64(v5)+1)] := v12;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 3231;
    D.Invoke(D.Target(11),4);
    Exit;
  B3231:
    D.Release(4);
    begin D.Step(3233); goto B3233 end;
  B3233:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3243); goto B3243 end end else begin D.Step(3237); goto B3237 end;
  B3237:
    v1 := D.Words[D.Global(13)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3243); goto B3243 end end else begin D.Step(3240); goto B3240 end;
  B3240:
    PC := 3243;
    D.Invoke(D.Target(9),7);
    Exit;
  B3243:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3307); goto B3307 end else begin D.Step(3248); goto B3248 end;
  B3248:
    v1 := D.Pool()+241;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Global(17)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3263;
    D.Invoke(D.Target(5),5);
    Exit;
  B3263:
    D.Release(2);
    PC := 3266;
    D.Enter(1,D.Frame^);
    Exit;
  B3266:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Global(12)];
    if v2=0 then begin D.Step(3281); goto B3281 end else begin D.Step(3270); goto B3270 end;
  B3270:
    v1 := D.Pool()+243;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3280;
    D.Invoke(D.Target(5),5);
    Exit;
  B3280:
    D.ReturnFrame();
    Exit;
  B3281:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3297); goto B3297 end else begin D.Step(3285); goto B3285 end;
  B3285:
    v1 := D.Pool()+244;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3295;
    D.Invoke(D.Target(5),5);
    Exit;
  B3295:
    begin D.Step(3307); goto B3307 end;
  B3297:
    v1 := D.Pool()+245;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3307;
    D.Invoke(D.Target(5),5);
    Exit;
  B3307:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(3671); goto B3671 end else begin D.Step(3311); goto B3311 end;
  B3311:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3365); goto B3365 end else begin D.Step(3316); goto B3316 end;
  B3316:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3326;
    D.Invoke(D.Target(11),3);
    Exit;
  B3326:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 3337;
    D.Invoke(D.Target(3),55);
    Exit;
  B3337:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3348); goto B3348 end else begin D.Step(3343); goto B3343 end;
  B3343:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3348;
    D.Enter(6,D.Frame^);
    Exit;
  B3348:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+9)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3355;
    D.Enter(20,D.Frame^);
    Exit;
  B3355:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Global(18)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 3365;
    D.Enter(32,D.Frame^);
    Exit;
  B3365:
    v1 := D.Global(21);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v2);
    v3 := D.Check(D.Frame^+7);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Pool()+246;
    D.ResultWord(v3);
    D.ResultWord(v9);
    D.ResultWord(31);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 3388;
    D.Invoke(D.Target(3),46);
    Exit;
  B3388:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3401); goto B3401 end else begin D.Step(3396); goto B3396 end;
  B3396:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 3401;
    D.Enter(6,D.Frame^);
    Exit;
  B3401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Global(3)];
    D.ResultWord(v6);
    PC := 3411;
    D.Invoke(D.Target(3),17);
    Exit;
  B3411:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+21)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(v5))];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Global(17)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(255);
    PC := 3425;
    D.Enter(32,D.Frame^);
    Exit;
  B3425:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(63);
    PC := 3436;
    D.Enter(24,D.Frame^);
    Exit;
  B3436:
    PC := 3439;
    D.Invoke(D.Target(9),7);
    Exit;
  B3439:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3483); goto B3483 end else begin D.Step(3442); goto B3442 end;
  B3442:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+247;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3460;
    D.Invoke(D.Target(11),4);
    Exit;
  B3460:
    D.Release(2);
    v1 := D.Pool()+248;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Global(17)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 3479;
    D.Invoke(D.Target(5),5);
    Exit;
  B3479:
    D.Release(3);
    begin D.Step(3519); goto B3519 end;
  B3483:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+250;
    D.ResultWord(v4);
    D.ResultWord(7);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 3517;
    D.Invoke(D.Target(11),4);
    Exit;
  B3517:
    D.Release(5);
    begin D.Step(3519); goto B3519 end;
  B3519:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 3526;
    D.Invoke(D.Target(3),18);
    Exit;
  B3526:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Check(D.Frame^+15);
    v3 := D.Words[D.Global(10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3533;
    D.Invoke(D.Target(10),1);
    Exit;
  B3533:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3557); goto B3557 end else begin D.Step(3539); goto B3539 end;
  B3539:
    v1 := D.Pool()+252;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3549;
    D.Invoke(D.Target(5),5);
    Exit;
  B3549:
    v1 := D.ExternalWord(D.Target(10),3);
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3557;
    D.Enter(4,D.Frame^);
    Exit;
  B3557:
    v1 := D.Global(22);
    v2 := D.Words[D.Check(D.Frame^+15)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    PC := 3567;
    D.Invoke(D.Target(3),18);
    Exit;
  B3567:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 >= v2);
    if v4=0 then begin D.Step(3593); goto B3593 end else begin D.Step(3571); goto B3571 end;
  B3571:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+253;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3589;
    D.Invoke(D.Target(11),5);
    Exit;
  B3589:
    D.Release(2);
    begin D.Step(3632); goto B3632 end;
  B3593:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+255;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := LongInt(Int64(v6) * (100));
    D.ResultWord(v5);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    PC := 3622;
    D.Invoke(D.Target(3),18);
    Exit;
  B3622:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    if v2=0 then D.Trap('division by zero');
    v4 := KronosDivide(v3,v2,kdDiv);
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    v6 := D.Argument();
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 3630;
    D.Invoke(D.Target(11),5);
    Exit;
  B3630:
    D.Release(3);
    begin D.Step(3632); goto B3632 end;
  B3632:
    PC := 3635;
    D.Invoke(D.Target(9),7);
    Exit;
  B3635:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3652); goto B3652 end else begin D.Step(3637); goto B3637 end;
  B3637:
    v1 := D.ExternalWord(D.Target(9),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(1);
    PC := 3650;
    D.Invoke(D.Target(9),4);
    Exit;
  B3650:
    begin D.Step(3666); goto B3666 end;
  B3652:
    v1 := D.Pool()+257;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3664;
    D.Invoke(D.Target(5),5);
    Exit;
  B3664:
    D.Release(1);
    begin D.Step(3666); goto B3666 end;
  B3666:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3671;
    D.Invoke(D.Target(3),3);
    Exit;
  B3671:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3146); goto B3146 end else begin D.Step(3682); goto B3682 end;
  B3682:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B3683, B3714, B3719, B3722, B3726, B3734, B3741, B3749, B3757, B3776, B3782, B3784, B3792, B3797, B3800, B3809, B3813, B3814, B3826, B3837, B3844, B3878, B3883, B3885, B3898, B3900, B3912, B3914, B3923;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3683: goto B3683;
      3714: goto B3714;
      3719: goto B3719;
      3722: goto B3722;
      3726: goto B3726;
      3734: goto B3734;
      3741: goto B3741;
      3749: goto B3749;
      3757: goto B3757;
      3776: goto B3776;
      3782: goto B3782;
      3784: goto B3784;
      3792: goto B3792;
      3797: goto B3797;
      3800: goto B3800;
      3809: goto B3809;
      3813: goto B3813;
      3814: goto B3814;
      3826: goto B3826;
      3837: goto B3837;
      3844: goto B3844;
      3878: goto B3878;
      3883: goto B3883;
      3885: goto B3885;
      3898: goto B3898;
      3900: goto B3900;
      3912: goto B3912;
      3914: goto B3914;
      3923: goto B3923;
    else D.Trap('invalid continuation') end;
  B3683:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Check(D.Frame^+9);
    v8 := D.Check(D.Frame^+10);
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 3714;
    D.Invoke(D.Target(8),3);
    Exit;
  B3714:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3722); goto B3722 end else begin D.Step(3719); goto B3719 end;
  B3719:
    D.Trap('TRAP 72');
    Exit;
  B3722:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(3726); goto B3726 end;
  B3726:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3734;
    D.Enter(22,D.Frame^);
    Exit;
  B3734:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3784); goto B3784 end else begin D.Step(3741); goto B3741 end;
  B3741:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3784); goto B3784 end else begin D.Step(3749); goto B3749 end;
  B3749:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(3784); goto B3784 end else begin D.Step(3757); goto B3757 end;
  B3757:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v7);
    D.ResultWord(31);
    PC := 3776;
    D.Invoke(D.Target(11),1);
    Exit;
  B3776:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3784); goto B3784 end else begin D.Step(3782); goto B3782 end;
  B3782:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(3784); goto B3784 end;
  B3784:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3726); goto B3726 end else begin D.Step(3792); goto B3792 end;
  B3792:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3800); goto B3800 end else begin D.Step(3797); goto B3797 end;
  B3797:
    D.Trap('TRAP 72');
    Exit;
  B3800:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 3809;
    D.Invoke(D.Target(8),3);
    Exit;
  B3809:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3814); goto B3814 end else begin D.Step(3813); goto B3813 end;
  B3813:
    D.ReturnFrame();
    Exit;
  B3814:
    D.Words[D.Global(21)] := 0;
    D.Words[D.Global(22)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3826;
    D.Enter(33,D.Frame^);
    Exit;
  B3826:
    v1 := D.Global(20);
    v2 := D.Words[D.Global(21)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Global(21)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(3914); goto B3914 end else begin D.Step(3837); goto B3837 end;
  B3837:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 3844;
    D.Enter(24,D.Frame^);
    Exit;
  B3844:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+259;
    D.ResultWord(v4);
    D.ResultWord(35);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 3878;
    D.Invoke(D.Target(11),4);
    Exit;
  B3878:
    D.Release(5);
    PC := 3883;
    D.Invoke(D.Target(9),7);
    Exit;
  B3883:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3900); goto B3900 end else begin D.Step(3885); goto B3885 end;
  B3885:
    v1 := D.ExternalWord(D.Target(9),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(1);
    PC := 3898;
    D.Invoke(D.Target(9),4);
    Exit;
  B3898:
    begin D.Step(3914); goto B3914 end;
  B3900:
    v1 := D.Pool()+268;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3912;
    D.Invoke(D.Target(5),5);
    Exit;
  B3912:
    D.Release(1);
    begin D.Step(3914); goto B3914 end;
  B3914:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3923;
    D.Invoke(D.Target(8),3);
    Exit;
  B3923:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B3924, B3937, B3938, B3940, B3946, B3962;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3924: goto B3924;
      3937: goto B3937;
      3938: goto B3938;
      3940: goto B3940;
      3946: goto B3946;
      3962: goto B3962;
    else D.Trap('invalid continuation') end;
  B3924:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3938); goto B3938 end else begin D.Step(3937); goto B3937 end;
  B3937:
    D.ReturnFrame();
    Exit;
  B3938:
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(3940); goto B3940 end;
  B3940:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(3962); goto B3962 end else begin D.Step(3946); goto B3946 end;
  B3946:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v8;
    begin D.Step(3940); goto B3940 end;
  B3962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B3966, B3991, B3997, B4000, B4006, B4010, B4012, B4016, B4023, B4026, B4030, B4038, B4040, B4048, B4054, B4057, B4062, B4066, B4075, B4077, B4083, B4087, B4093, B4100, B4127, B4133, B4136, B4139, B4143, B4148, B4153, B4164, B4168, B4173, B4175, B4181, B4184, B4189;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3966: goto B3966;
      3991: goto B3991;
      3997: goto B3997;
      4000: goto B4000;
      4006: goto B4006;
      4010: goto B4010;
      4012: goto B4012;
      4016: goto B4016;
      4023: goto B4023;
      4026: goto B4026;
      4030: goto B4030;
      4038: goto B4038;
      4040: goto B4040;
      4048: goto B4048;
      4054: goto B4054;
      4057: goto B4057;
      4062: goto B4062;
      4066: goto B4066;
      4075: goto B4075;
      4077: goto B4077;
      4083: goto B4083;
      4087: goto B4087;
      4093: goto B4093;
      4100: goto B4100;
      4127: goto B4127;
      4133: goto B4133;
      4136: goto B4136;
      4139: goto B4139;
      4143: goto B4143;
      4148: goto B4148;
      4153: goto B4153;
      4164: goto B4164;
      4168: goto B4168;
      4173: goto B4173;
      4175: goto B4175;
      4181: goto B4181;
      4184: goto B4184;
      4189: goto B4189;
    else D.Trap('invalid continuation') end;
  B3966:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v4 := D.Check(D.Frame^+8);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 3991;
    D.Invoke(D.Target(2),1);
    Exit;
  B3991:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4006); goto B4006 end else begin D.Step(3997); goto B3997 end;
  B3997:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4000;
    D.Enter(2,D.Frame^);
    Exit;
  B4000:
    v1 := D.ExternalWord(D.Target(2),5);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4006:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4010;
    D.Invoke(D.Target(2),5);
    Exit;
  B4010:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4175); goto B4175 end else begin D.Step(4012); goto B4012 end;
  B4012:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4016;
    D.Invoke(D.Target(2),6);
    Exit;
  B4016:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(2),4);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4026); goto B4026 end else begin D.Step(4023); goto B4023 end;
  B4023:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4026;
    D.Enter(2,D.Frame^);
    Exit;
  B4026:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(4040); goto B4040 end else begin D.Step(4030); goto B4030 end;
  B4030:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 4038;
    D.Invoke(D.Target(2),7);
    Exit;
  B4038:
    begin D.Step(4057); goto B4057 end;
  B4040:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 4048;
    D.Invoke(D.Target(3),11);
    Exit;
  B4048:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4057); goto B4057 end else begin D.Step(4054); goto B4054 end;
  B4054:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4057;
    D.Enter(3,D.Frame^);
    Exit;
  B4057:
    v1 := D.ExternalWord(D.Target(2),4);
    if v1=0 then begin D.Step(4168); goto B4168 end else begin D.Step(4062); goto B4062 end;
  B4062:
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(4066); goto B4066 end;
  B4066:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 4075;
    D.Invoke(D.Target(2),9);
    Exit;
  B4075:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4127); goto B4127 end else begin D.Step(4077); goto B4077 end;
  B4077:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4087); goto B4087 end else begin D.Step(4083); goto B4083 end;
  B4083:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 4087;
    D.Enter(2,D.Frame^);
    Exit;
  B4087:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := 13 and (v1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4066); goto B4066 end else begin D.Step(4093); goto B4093 end;
  B4093:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 4100;
    D.Invoke(D.Target(8),1);
    Exit;
  B4100:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ForwardWords(v4,v5,8);
    v6 := D.Words[D.Check(D.Frame^+12)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+22)] := 0;
    v7 := D.Words[D.Check(D.Frame^+12)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v7)+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(4066); goto B4066 end;
  B4127:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4136); goto B4136 end else begin D.Step(4133); goto B4133 end;
  B4133:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4136;
    D.Enter(2,D.Frame^);
    Exit;
  B4136:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(4148); goto B4148 end else begin D.Step(4139); goto B4139 end;
  B4139:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 4143;
    D.Enter(35,D.Frame^);
    Exit;
  B4143:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4148;
    D.Enter(34,D.Frame^);
    Exit;
  B4148:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4006); goto B4006 end else begin D.Step(4153); goto B4153 end;
  B4153:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(23);
    PC := 4164;
    D.Invoke(D.Target(8),2);
    Exit;
  B4164:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(4148); goto B4148 end;
  B4168:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 4173;
    D.Enter(2,D.Frame^);
    Exit;
  B4173:
    begin D.Step(4006); goto B4006 end;
  B4175:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4184); goto B4184 end else begin D.Step(4181); goto B4181 end;
  B4181:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4184;
    D.Enter(2,D.Frame^);
    Exit;
  B4184:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 4189;
    D.Invoke(D.Target(2),16);
    Exit;
  B4189:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B4190, B4207, B4212, B4217, B4218, B4224, B4230, B4234, B4238, B4246, B4252, B4256, B4262, B4268, B4272, B4275, B4282, B4289, B4295, B4302, B4307, B4311, B4317, B4321, B4327, B4331, B4336, B4369, B4374, B4376, B4389, B4391, B4403, B4405, B4408, B4409, B4410, B4418, B4422, B4429, B4435, B4439, B4444, B4451, B4457, B4459, B4469, B4475, B4479, B4485, B4491, B4495, B4501, B4505, B4510, B4516, B4520, B4528;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4190: goto B4190;
      4207: goto B4207;
      4212: goto B4212;
      4217: goto B4217;
      4218: goto B4218;
      4224: goto B4224;
      4230: goto B4230;
      4234: goto B4234;
      4238: goto B4238;
      4246: goto B4246;
      4252: goto B4252;
      4256: goto B4256;
      4262: goto B4262;
      4268: goto B4268;
      4272: goto B4272;
      4275: goto B4275;
      4282: goto B4282;
      4289: goto B4289;
      4295: goto B4295;
      4302: goto B4302;
      4307: goto B4307;
      4311: goto B4311;
      4317: goto B4317;
      4321: goto B4321;
      4327: goto B4327;
      4331: goto B4331;
      4336: goto B4336;
      4369: goto B4369;
      4374: goto B4374;
      4376: goto B4376;
      4389: goto B4389;
      4391: goto B4391;
      4403: goto B4403;
      4405: goto B4405;
      4408: goto B4408;
      4409: goto B4409;
      4410: goto B4410;
      4418: goto B4418;
      4422: goto B4422;
      4429: goto B4429;
      4435: goto B4435;
      4439: goto B4439;
      4444: goto B4444;
      4451: goto B4451;
      4457: goto B4457;
      4459: goto B4459;
      4469: goto B4469;
      4475: goto B4475;
      4479: goto B4479;
      4485: goto B4485;
      4491: goto B4491;
      4495: goto B4495;
      4501: goto B4501;
      4505: goto B4505;
      4510: goto B4510;
      4516: goto B4516;
      4520: goto B4520;
      4528: goto B4528;
    else D.Trap('invalid continuation') end;
  B4190:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(20)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4218); goto B4218 end else begin D.Step(4207); goto B4207 end;
  B4207:
    v1 := D.Global(3);
    D.ResultWord(v1);
    PC := 4212;
    D.Invoke(D.Target(3),4);
    Exit;
  B4212:
    v1 := D.Global(4);
    D.ResultWord(v1);
    PC := 4217;
    D.Invoke(D.Target(3),4);
    Exit;
  B4217:
    D.ReturnFrame();
    Exit;
  B4218:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4224;
    D.Invoke(D.Target(3),16);
    Exit;
  B4224:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4234); goto B4234 end else begin D.Step(4230); goto B4230 end;
  B4230:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4234;
    D.Enter(6,D.Frame^);
    Exit;
  B4234:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 4238;
    D.Invoke(D.Target(3),18);
    Exit;
  B4238:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 4246;
    D.Invoke(D.Target(3),31);
    Exit;
  B4246:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4256); goto B4256 end else begin D.Step(4252); goto B4252 end;
  B4252:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4256;
    D.Enter(6,D.Frame^);
    Exit;
  B4256:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4262;
    D.Invoke(D.Target(3),16);
    Exit;
  B4262:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4272); goto B4272 end else begin D.Step(4268); goto B4268 end;
  B4268:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4272;
    D.Enter(6,D.Frame^);
    Exit;
  B4272:
    D.ResultWord(0);
    PC := 4275;
    D.Enter(25,D.Frame^);
    Exit;
  B4275:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    PC := 4282;
    D.Invoke(D.Target(3),18);
    Exit;
  B4282:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Global(10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4289;
    D.Invoke(D.Target(10),1);
    Exit;
  B4289:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4302); goto B4302 end else begin D.Step(4295); goto B4295 end;
  B4295:
    v1 := D.ExternalWord(D.Target(10),3);
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 4302;
    D.Enter(4,D.Frame^);
    Exit;
  B4302:
    v1 := D.Global(4);
    D.ResultWord(v1);
    PC := 4307;
    D.Invoke(D.Target(3),4);
    Exit;
  B4307:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 4311;
    D.Invoke(D.Target(3),5);
    Exit;
  B4311:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4321); goto B4321 end else begin D.Step(4317); goto B4317 end;
  B4317:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4321;
    D.Enter(6,D.Frame^);
    Exit;
  B4321:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4327;
    D.Invoke(D.Target(3),28);
    Exit;
  B4327:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 4331;
    D.Invoke(D.Target(3),18);
    Exit;
  B4331:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 4336;
    D.Enter(24,D.Frame^);
    Exit;
  B4336:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+270;
    D.ResultWord(v4);
    D.ResultWord(33);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 4369;
    D.Invoke(D.Target(11),4);
    Exit;
  B4369:
    D.Release(5);
    PC := 4374;
    D.Invoke(D.Target(9),7);
    Exit;
  B4374:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4391); goto B4391 end else begin D.Step(4376); goto B4376 end;
  B4376:
    v1 := D.ExternalWord(D.Target(9),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(1);
    PC := 4389;
    D.Invoke(D.Target(9),4);
    Exit;
  B4389:
    begin D.Step(4405); goto B4405 end;
  B4391:
    v1 := D.Pool()+279;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4403;
    D.Invoke(D.Target(5),5);
    Exit;
  B4403:
    D.Release(1);
    begin D.Step(4405); goto B4405 end;
  B4405:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(4410); goto B4410 end else begin D.Step(4408); goto B4408 end;
  B4408:
    PC := 4409;
    D.Enter(12,D.Frame^);
    Exit;
  B4409:
    D.ReturnFrame();
    Exit;
  B4410:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(4096);
    PC := 4418;
    D.Invoke(D.Target(8),1);
    Exit;
  B4418:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 4422;
    D.Invoke(D.Target(3),18);
    Exit;
  B4422:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4429;
    D.Invoke(D.Target(3),16);
    Exit;
  B4429:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4439); goto B4439 end else begin D.Step(4435); goto B4435 end;
  B4435:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4439;
    D.Enter(6,D.Frame^);
    Exit;
  B4439:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4485); goto B4485 end else begin D.Step(4444); goto B4444 end;
  B4444:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 16384);
    if v2=0 then begin D.Step(4457); goto B4457 end else begin D.Step(4451); goto B4451 end;
  B4451:
    D.Words[D.Check(D.Frame^+5)] := 16384;
    begin D.Step(4459); goto B4459 end;
  B4457:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(4459); goto B4459 end;
  B4459:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4095);
    D.ResultWord(v3);
    PC := 4469;
    D.Invoke(D.Target(3),34);
    Exit;
  B4469:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4479); goto B4479 end else begin D.Step(4475); goto B4475 end;
  B4475:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4479;
    D.Enter(6,D.Frame^);
    Exit;
  B4479:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(4439); goto B4439 end;
  B4485:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    PC := 4491;
    D.Invoke(D.Target(3),18);
    Exit;
  B4491:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4495;
    D.Invoke(D.Target(3),19);
    Exit;
  B4495:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4505); goto B4505 end else begin D.Step(4501); goto B4501 end;
  B4501:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4505;
    D.Enter(6,D.Frame^);
    Exit;
  B4505:
    v1 := D.Global(3);
    D.ResultWord(v1);
    PC := 4510;
    D.Invoke(D.Target(3),3);
    Exit;
  B4510:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4520); goto B4520 end else begin D.Step(4516); goto B4516 end;
  B4516:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4520;
    D.Enter(6,D.Frame^);
    Exit;
  B4520:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(4096);
    PC := 4528;
    D.Invoke(D.Target(8),2);
    Exit;
  B4528:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B4529, B4538, B4551, B4558, B4561, B4562, B4579, B4593, B4597, B4605, B4611, B4617, B4621, B4628, B4634, B4638, B4644, B4650, B4656, B4662, B4666, B4673, B4679, B4686, B4692, B4698, B4702;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4529: goto B4529;
      4538: goto B4538;
      4551: goto B4551;
      4558: goto B4558;
      4561: goto B4561;
      4562: goto B4562;
      4579: goto B4579;
      4593: goto B4593;
      4597: goto B4597;
      4605: goto B4605;
      4611: goto B4611;
      4617: goto B4617;
      4621: goto B4621;
      4628: goto B4628;
      4634: goto B4634;
      4638: goto B4638;
      4644: goto B4644;
      4650: goto B4650;
      4656: goto B4656;
      4662: goto B4662;
      4666: goto B4666;
      4673: goto B4673;
      4679: goto B4679;
      4686: goto B4686;
      4692: goto B4692;
      4698: goto B4698;
      4702: goto B4702;
    else D.Trap('invalid continuation') end;
  B4529:
    D.Reserve(2);
    v1 := D.Words[D.Global(3)];
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4558); goto B4558 end else begin D.Step(4538); goto B4538 end;
  B4538:
    v1 := D.Pool()+281;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4551;
    D.Invoke(D.Target(5),5);
    Exit;
  B4551:
    D.Release(1);
    D.ResultWord(143);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4558:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(4562); goto B4562 end else begin D.Step(4561); goto B4561 end;
  B4561:
    PC := 4562;
    D.Enter(15,D.Frame^);
    Exit;
  B4562:
    v1 := D.Global(4);
    D.Store(v1);
    v2 := D.Pool()+287;
    v3 := D.Pool()+288;
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(4096);
    PC := 4579;
    D.Invoke(D.Target(3),2);
    Exit;
  B4579:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+289;
    D.ForwardWords(v1,v2,2);
    v3 := D.ExternalWord(D.Target(3),8);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4597); goto B4597 end else begin D.Step(4593); goto B4593 end;
  B4593:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 4597;
    D.Enter(6,D.Frame^);
    Exit;
  B4597:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 4605;
    D.Invoke(D.Target(3),28);
    Exit;
  B4605:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4611;
    D.Invoke(D.Target(3),16);
    Exit;
  B4611:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4621); goto B4621 end else begin D.Step(4617); goto B4617 end;
  B4617:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4621;
    D.Enter(6,D.Frame^);
    Exit;
  B4621:
    v1 := D.Words[D.Global(3)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 4628;
    D.Invoke(D.Target(3),30);
    Exit;
  B4628:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4638); goto B4638 end else begin D.Step(4634); goto B4634 end;
  B4634:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4638;
    D.Enter(6,D.Frame^);
    Exit;
  B4638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(4650); goto B4650 end else begin D.Step(4644); goto B4644 end;
  B4644:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(135);
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4650;
    D.Enter(4,D.Frame^);
    Exit;
  B4650:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4656;
    D.Invoke(D.Target(3),16);
    Exit;
  B4656:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4666); goto B4666 end else begin D.Step(4662); goto B4662 end;
  B4662:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4666;
    D.Enter(6,D.Frame^);
    Exit;
  B4666:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4673;
    D.Invoke(D.Target(10),2);
    Exit;
  B4673:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4686); goto B4686 end else begin D.Step(4679); goto B4679 end;
  B4679:
    v1 := D.ExternalWord(D.Target(10),3);
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 4686;
    D.Enter(4,D.Frame^);
    Exit;
  B4686:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 4692;
    D.Invoke(D.Target(3),16);
    Exit;
  B4692:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4702); goto B4702 end else begin D.Step(4698); goto B4698 end;
  B4698:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4702;
    D.Enter(6,D.Frame^);
    Exit;
  B4702:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B4703, B4710, B4716, B4721, B4725, B4727, B4731, B4740, B4746, B4753, B4758, B4763, B4768, B4773, B4778, B4783, B4788, B4793, B4798, B4803, B4808, B4813, B4817, B4824;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4703: goto B4703;
      4710: goto B4710;
      4716: goto B4716;
      4721: goto B4721;
      4725: goto B4725;
      4727: goto B4727;
      4731: goto B4731;
      4740: goto B4740;
      4746: goto B4746;
      4753: goto B4753;
      4758: goto B4758;
      4763: goto B4763;
      4768: goto B4768;
      4773: goto B4773;
      4778: goto B4778;
      4783: goto B4783;
      4788: goto B4788;
      4793: goto B4793;
      4798: goto B4798;
      4803: goto B4803;
      4808: goto B4808;
      4813: goto B4813;
      4817: goto B4817;
      4824: goto B4824;
    else D.Trap('invalid continuation') end;
  B4703:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    PC := 4710;
    D.Invoke(D.Target(3),17);
    Exit;
  B4710:
    v1 := D.Argument();
    D.Words[D.Global(23)] := v1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    PC := 4716;
    D.Invoke(D.Target(3),17);
    Exit;
  B4716:
    D.SaveValues();
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 4721;
    D.Invoke(D.Target(3),18);
    Exit;
  B4721:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 >= v2);
    if v4=0 then begin D.Step(4727); goto B4727 end else begin D.Step(4725); goto B4725 end;
  B4725:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4727:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 4731;
    D.Enter(30,D.Frame^);
    Exit;
  B4731:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 1464626032);
    if v2=0 then begin D.Step(4746); goto B4746 end else begin D.Step(4740); goto B4740 end;
  B4740:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(135);
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4746;
    D.Enter(4,D.Frame^);
    Exit;
  B4746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(Int64(v1)+21);
    D.ResultWord(v2);
    PC := 4753;
    D.Enter(30,D.Frame^);
    Exit;
  B4753:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (13));
    D.ResultWord(v2);
    PC := 4758;
    D.Enter(30,D.Frame^);
    Exit;
  B4758:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    PC := 4763;
    D.Enter(30,D.Frame^);
    Exit;
  B4763:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (10));
    D.ResultWord(v2);
    PC := 4768;
    D.Enter(30,D.Frame^);
    Exit;
  B4768:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (11));
    D.ResultWord(v2);
    PC := 4773;
    D.Enter(30,D.Frame^);
    Exit;
  B4773:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(v2);
    PC := 4778;
    D.Enter(30,D.Frame^);
    Exit;
  B4778:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (14));
    D.ResultWord(v2);
    PC := 4783;
    D.Enter(30,D.Frame^);
    Exit;
  B4783:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (15));
    D.ResultWord(v2);
    PC := 4788;
    D.Enter(30,D.Frame^);
    Exit;
  B4788:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    PC := 4793;
    D.Enter(30,D.Frame^);
    Exit;
  B4793:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+17);
    D.ResultWord(v2);
    PC := 4798;
    D.Enter(30,D.Frame^);
    Exit;
  B4798:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    PC := 4803;
    D.Enter(30,D.Frame^);
    Exit;
  B4803:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+19);
    D.ResultWord(v2);
    PC := 4808;
    D.Enter(30,D.Frame^);
    Exit;
  B4808:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+20);
    D.ResultWord(v2);
    PC := 4813;
    D.Enter(30,D.Frame^);
    Exit;
  B4813:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 4817;
    D.Enter(29,D.Frame^);
    Exit;
  B4817:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    PC := 4824;
    D.Enter(31,D.Frame^);
    Exit;
  B4824:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B4826, B4838, B4841, B4844, B4846, B4852, B4860, B4867, B4882, B4886;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4826: goto B4826;
      4838: goto B4838;
      4841: goto B4841;
      4844: goto B4844;
      4846: goto B4846;
      4852: goto B4852;
      4860: goto B4860;
      4867: goto B4867;
      4882: goto B4882;
      4886: goto B4886;
    else D.Trap('invalid continuation') end;
  B4826:
    D.Reserve(2);
    v1 := D.Reserve(23);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 4838;
    D.Enter(38,D.Frame^);
    Exit;
  B4838:
    D.ResultWord(0);
    PC := 4841;
    D.Enter(25,D.Frame^);
    Exit;
  B4841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4844;
    D.Enter(39,D.Frame^);
    Exit;
  B4844:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4886); goto B4886 end else begin D.Step(4846); goto B4846 end;
  B4846:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(4860); goto B4860 end else begin D.Step(4852); goto B4852 end;
  B4852:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+291;
    D.ForwardWords(v1,v2,3);
    begin D.Step(4867); goto B4867 end;
  B4860:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(63);
    PC := 4867;
    D.Enter(24,D.Frame^);
    Exit;
  B4867:
    v1 := D.Pool()+294;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Global(17)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4882;
    D.Invoke(D.Target(7),12);
    Exit;
  B4882:
    D.Release(2);
    begin D.Step(4841); goto B4841 end;
  B4886:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4887, B4908, B4909, B4924, B4945, B4950, B4954, B4959, B4964, B4975, B4980, B4988, B4996, B4998, B5000, B5005, B5013, B5016, B5020, B5028, B5038, B5044, B5046, B5063, B5082, B5088, B5091, B5093, B5107, B5115, B5118, B5120, B5125, B5136, B5142, B5144, B5149;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4887: goto B4887;
      4908: goto B4908;
      4909: goto B4909;
      4924: goto B4924;
      4945: goto B4945;
      4950: goto B4950;
      4954: goto B4954;
      4959: goto B4959;
      4964: goto B4964;
      4975: goto B4975;
      4980: goto B4980;
      4988: goto B4988;
      4996: goto B4996;
      4998: goto B4998;
      5000: goto B5000;
      5005: goto B5005;
      5013: goto B5013;
      5016: goto B5016;
      5020: goto B5020;
      5028: goto B5028;
      5038: goto B5038;
      5044: goto B5044;
      5046: goto B5046;
      5063: goto B5063;
      5082: goto B5082;
      5088: goto B5088;
      5091: goto B5091;
      5093: goto B5093;
      5107: goto B5107;
      5115: goto B5115;
      5118: goto B5118;
      5120: goto B5120;
      5125: goto B5125;
      5136: goto B5136;
      5142: goto B5142;
      5144: goto B5144;
      5149: goto B5149;
    else D.Trap('invalid continuation') end;
  B4887:
    D.Reserve(7);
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
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v7 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 4908;
    D.Invoke(D.Target(11),1);
    Exit;
  B4908:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(4909); goto B4909 end;
  B4909:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    PC := 4924;
    D.Invoke(D.Target(11),9);
    Exit;
  B4924:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Pool()+296;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(255);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 4945;
    D.Invoke(D.Target(3),1);
    Exit;
  B4945:
    v1 := D.ExternalWord(D.Target(3),8);
    if v1=0 then begin D.Step(4959); goto B4959 end else begin D.Step(4950); goto B4950 end;
  B4950:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4954;
    D.Invoke(D.Target(3),22);
    Exit;
  B4954:
    v1 := D.Argument();
    v2 := v1 and (2);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5000); goto B5000 end else begin D.Step(4959); goto B4959 end;
  B4959:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(4980); goto B4980 end else begin D.Step(4964); goto B4964 end;
  B4964:
    v1 := D.Pool()+297;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4975;
    D.Invoke(D.Target(5),5);
    Exit;
  B4975:
    D.ResultWord(137);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4980:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 = 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4996); goto B4996 end end else begin D.Step(4988); goto B4988 end;
  B4988:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 47);
    D.ResultWord(v5);
    begin D.Step(4996); goto B4996 end;
  B4996:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4980); goto B4980 end else begin D.Step(4998); goto B4998 end;
  B4998:
    begin D.Step(4909); goto B4909 end;
  B5000:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(5016); goto B5016 end else begin D.Step(5005); goto B5005 end;
  B5005:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+305;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(5016); goto B5016 end else begin D.Step(5013); goto B5013 end;
  B5013:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(5016); goto B5016 end;
  B5016:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(5020); goto B5020 end;
  B5020:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(5044); goto B5044 end end else begin D.Step(5028); goto B5028 end;
  B5028:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 47);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(5044); goto B5044 end end else begin D.Step(5038); goto B5038 end;
  B5038:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(5044); goto B5044 end;
  B5044:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5020); goto B5020 end else begin D.Step(5046); goto B5046 end;
  B5046:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) - (v7));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 5063;
    D.Invoke(D.Target(11),9);
    Exit;
  B5063:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(0);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 5082;
    D.Invoke(D.Target(3),50);
    Exit;
  B5082:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5093); goto B5093 end else begin D.Step(5088); goto B5088 end;
  B5088:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5091;
    D.Enter(3,D.Frame^);
    Exit;
  B5091:
    begin D.Step(5144); goto B5144 end;
  B5093:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Pool()+306;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 5107;
    D.Invoke(D.Target(3),46);
    Exit;
  B5107:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5120); goto B5120 end else begin D.Step(5115); goto B5115 end;
  B5115:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5118;
    D.Enter(3,D.Frame^);
    Exit;
  B5118:
    begin D.Step(5144); goto B5144 end;
  B5120:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 5125;
    D.Invoke(D.Target(3),3);
    Exit;
  B5125:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(5142); goto B5142 end end else begin D.Step(5136); goto B5136 end;
  B5136:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(5142); goto B5142 end;
  B5142:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5016); goto B5016 end else begin D.Step(5144); goto B5144 end;
  B5144:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 5149;
    D.Invoke(D.Target(3),3);
    Exit;
  B5149:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B5150, B5169, B5175, B5187, B5193, B5199, B5205, B5210, B5211, B5223, B5229, B5234, B5235, B5244, B5250, B5255, B5256, B5267, B5273, B5278, B5279, B5283, B5289, B5295, B5310, B5314, B5329, B5331, B5337, B5342, B5343;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5150: goto B5150;
      5169: goto B5169;
      5175: goto B5175;
      5187: goto B5187;
      5193: goto B5193;
      5199: goto B5199;
      5205: goto B5205;
      5210: goto B5210;
      5211: goto B5211;
      5223: goto B5223;
      5229: goto B5229;
      5234: goto B5234;
      5235: goto B5235;
      5244: goto B5244;
      5250: goto B5250;
      5255: goto B5255;
      5256: goto B5256;
      5267: goto B5267;
      5273: goto B5273;
      5278: goto B5278;
      5279: goto B5279;
      5283: goto B5283;
      5289: goto B5289;
      5295: goto B5295;
      5310: goto B5310;
      5314: goto B5314;
      5329: goto B5329;
      5331: goto B5331;
      5337: goto B5337;
      5342: goto B5342;
      5343: goto B5343;
    else D.Trap('invalid continuation') end;
  B5150:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(14)];
    if v7=0 then begin D.Step(5289); goto B5289 end else begin D.Step(5169); goto B5169 end;
  B5169:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(5289); goto B5289 end else begin D.Step(5175); goto B5175 end;
  B5175:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Pool()+307;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 5187;
    D.Invoke(D.Target(3),1);
    Exit;
  B5187:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5235); goto B5235 end else begin D.Step(5193); goto B5193 end;
  B5193:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 5199;
    D.Enter(41,D.Frame^);
    Exit;
  B5199:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5211); goto B5211 end else begin D.Step(5205); goto B5205 end;
  B5205:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 5210;
    D.Enter(3,D.Frame^);
    Exit;
  B5210:
    D.ReturnFrame();
    Exit;
  B5211:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Pool()+308;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 5223;
    D.Invoke(D.Target(3),1);
    Exit;
  B5223:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5235); goto B5235 end else begin D.Step(5229); goto B5229 end;
  B5229:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 5234;
    D.Enter(3,D.Frame^);
    Exit;
  B5234:
    D.ReturnFrame();
    Exit;
  B5235:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 5244;
    D.Invoke(D.Target(3),45);
    Exit;
  B5244:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5256); goto B5256 end else begin D.Step(5250); goto B5250 end;
  B5250:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 5255;
    D.Enter(3,D.Frame^);
    Exit;
  B5255:
    D.ReturnFrame();
    Exit;
  B5256:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := v4 and (65535);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 5267;
    D.Invoke(D.Target(3),44);
    Exit;
  B5267:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5279); goto B5279 end else begin D.Step(5273); goto B5273 end;
  B5273:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 5278;
    D.Enter(3,D.Frame^);
    Exit;
  B5278:
    D.ReturnFrame();
    Exit;
  B5279:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5283;
    D.Invoke(D.Target(3),3);
    Exit;
  B5283:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B5289:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := v2 and (2);
    if v3=0 then begin D.Step(5314); goto B5314 end else begin D.Step(5295); goto B5295 end;
  B5295:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Global(17)];
    v3 := D.Pool()+309;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v5);
    PC := 5310;
    D.Invoke(D.Target(3),2);
    Exit;
  B5310:
    D.Release(1);
    begin D.Step(5331); goto B5331 end;
  B5314:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Global(17)];
    v3 := D.Pool()+310;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 5329;
    D.Invoke(D.Target(3),2);
    Exit;
  B5329:
    D.Release(1);
    begin D.Step(5331); goto B5331 end;
  B5331:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5343); goto B5343 end else begin D.Step(5337); goto B5337 end;
  B5337:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 5342;
    D.Enter(3,D.Frame^);
    Exit;
  B5342:
    D.ReturnFrame();
    Exit;
  B5343:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B5344, B5353, B5359, B5362, B5363, B5373, B5379, B5382, B5383, B5390, B5396, B5399, B5400, B5408, B5414, B5417, B5418;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5344: goto B5344;
      5353: goto B5353;
      5359: goto B5359;
      5362: goto B5362;
      5363: goto B5363;
      5373: goto B5373;
      5379: goto B5379;
      5382: goto B5382;
      5383: goto B5383;
      5390: goto B5390;
      5396: goto B5396;
      5399: goto B5399;
      5400: goto B5400;
      5408: goto B5408;
      5414: goto B5414;
      5417: goto B5417;
      5418: goto B5418;
    else D.Trap('invalid continuation') end;
  B5344:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5353;
    D.Invoke(D.Target(3),45);
    Exit;
  B5353:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5363); goto B5363 end else begin D.Step(5359); goto B5359 end;
  B5359:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5362;
    D.Enter(3,D.Frame^);
    Exit;
  B5362:
    D.ReturnFrame();
    Exit;
  B5363:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := v3 and (65535);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 5373;
    D.Invoke(D.Target(3),44);
    Exit;
  B5373:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5383); goto B5383 end else begin D.Step(5379); goto B5379 end;
  B5379:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5382;
    D.Enter(3,D.Frame^);
    Exit;
  B5382:
    D.ReturnFrame();
    Exit;
  B5383:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 5390;
    D.Invoke(D.Target(3),25);
    Exit;
  B5390:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5400); goto B5400 end else begin D.Step(5396); goto B5396 end;
  B5396:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5399;
    D.Enter(3,D.Frame^);
    Exit;
  B5399:
    D.ReturnFrame();
    Exit;
  B5400:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 5408;
    D.Invoke(D.Target(3),25);
    Exit;
  B5408:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5418); goto B5418 end else begin D.Step(5414); goto B5414 end;
  B5414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5417;
    D.Enter(3,D.Frame^);
    Exit;
  B5417:
    D.ReturnFrame();
    Exit;
  B5418:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B5419, B5441, B5444, B5447, B5450, B5460, B5467, B5476, B5479, B5485, B5498, B5503, B5506, B5510, B5516, B5523, B5530, B5536, B5538, B5544, B5552, B5557, B5559, B5563, B5566, B5579, B5585, B5588, B5592, B5604, B5616, B5620, B5623, B5626, B5631, B5634, B5647, B5651, B5669, B5680, B5682, B5683, B5687, B5697, B5698, B5702, B5712, B5714, B5724, B5727, B5731, B5734, B5737, B5740, B5744, B5746, B5750, B5754, B5763, B5771, B5774, B5777, B5795, B5812, B5816, B5845, B5847, B5855, B5861, B5865, B5872, B5878, B5886, B5891, B5894, B5900, B5914, B5921, B5924, B5932, B5937, B5943, B5948, B5951, B5957, B5982, B5987, B5990, B6002, B6007, B6020, B6023;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5419: goto B5419;
      5441: goto B5441;
      5444: goto B5444;
      5447: goto B5447;
      5450: goto B5450;
      5460: goto B5460;
      5467: goto B5467;
      5476: goto B5476;
      5479: goto B5479;
      5485: goto B5485;
      5498: goto B5498;
      5503: goto B5503;
      5506: goto B5506;
      5510: goto B5510;
      5516: goto B5516;
      5523: goto B5523;
      5530: goto B5530;
      5536: goto B5536;
      5538: goto B5538;
      5544: goto B5544;
      5552: goto B5552;
      5557: goto B5557;
      5559: goto B5559;
      5563: goto B5563;
      5566: goto B5566;
      5579: goto B5579;
      5585: goto B5585;
      5588: goto B5588;
      5592: goto B5592;
      5604: goto B5604;
      5616: goto B5616;
      5620: goto B5620;
      5623: goto B5623;
      5626: goto B5626;
      5631: goto B5631;
      5634: goto B5634;
      5647: goto B5647;
      5651: goto B5651;
      5669: goto B5669;
      5680: goto B5680;
      5682: goto B5682;
      5683: goto B5683;
      5687: goto B5687;
      5697: goto B5697;
      5698: goto B5698;
      5702: goto B5702;
      5712: goto B5712;
      5714: goto B5714;
      5724: goto B5724;
      5727: goto B5727;
      5731: goto B5731;
      5734: goto B5734;
      5737: goto B5737;
      5740: goto B5740;
      5744: goto B5744;
      5746: goto B5746;
      5750: goto B5750;
      5754: goto B5754;
      5763: goto B5763;
      5771: goto B5771;
      5774: goto B5774;
      5777: goto B5777;
      5795: goto B5795;
      5812: goto B5812;
      5816: goto B5816;
      5845: goto B5845;
      5847: goto B5847;
      5855: goto B5855;
      5861: goto B5861;
      5865: goto B5865;
      5872: goto B5872;
      5878: goto B5878;
      5886: goto B5886;
      5891: goto B5891;
      5894: goto B5894;
      5900: goto B5900;
      5914: goto B5914;
      5921: goto B5921;
      5924: goto B5924;
      5932: goto B5932;
      5937: goto B5937;
      5943: goto B5943;
      5948: goto B5948;
      5951: goto B5951;
      5957: goto B5957;
      5982: goto B5982;
      5987: goto B5987;
      5990: goto B5990;
      6002: goto B6002;
      6007: goto B6007;
      6020: goto B6020;
      6023: goto B6023;
    else D.Trap('invalid continuation') end;
  B5419:
    D.Reserve(10);
    v1 := D.Reserve(23);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(23);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+9)] := v4;
    PC := 5441;
    D.Enter(38,D.Frame^);
    Exit;
  B5441:
    D.ResultWord(0);
    PC := 5444;
    D.Enter(25,D.Frame^);
    Exit;
  B5444:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5447;
    D.Enter(39,D.Frame^);
    Exit;
  B5447:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6023); goto B6023 end else begin D.Step(5450); goto B5450 end;
  B5450:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    v4 := Ord(v3 <> 0);
    D.Words[D.Check(D.Frame^+10)] := v4;
    if v4=0 then begin D.Step(5479); goto B5479 end else begin D.Step(5460); goto B5460 end;
  B5460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5479); goto B5479 end else begin D.Step(5467); goto B5467 end;
  B5467:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 5476;
    D.Invoke(D.Target(11),1);
    Exit;
  B5476:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+11)] := v4;
    begin D.Step(5479); goto B5479 end;
  B5479:
    D.Words[D.Check(D.Frame^+12)] := 1;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5559); goto B5559 end else begin D.Step(5485); goto B5485 end;
  B5485:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Global(17)];
    v3 := D.Pool()+311;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 5498;
    D.Invoke(D.Target(3),1);
    Exit;
  B5498:
    v1 := D.ExternalWord(D.Target(3),8);
    if v1=0 then begin D.Step(5538); goto B5538 end else begin D.Step(5503); goto B5503 end;
  B5503:
    v1 := D.Words[D.Global(15)];
    if v1=0 then begin D.Step(5538); goto B5538 end else begin D.Step(5506); goto B5506 end;
  B5506:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5510;
    D.Enter(20,D.Frame^);
    Exit;
  B5510:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(5530); goto B5530 end end else begin D.Step(5516); goto B5516 end;
  B5516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := Ord(v2 <> v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(5530); goto B5530 end end else begin D.Step(5523); goto B5523 end;
  B5523:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    v5 := Ord(v2 <> v4);
    D.ResultWord(v5);
    begin D.Step(5530); goto B5530 end;
  B5530:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    PC := 5536;
    D.Invoke(D.Target(3),3);
    Exit;
  B5536:
    begin D.Step(5559); goto B5559 end;
  B5538:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5559); goto B5559 end else begin D.Step(5544); goto B5544 end;
  B5544:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := Ord(v1 <> 143);
    if v2=0 then begin D.Step(5559); goto B5559 end else begin D.Step(5552); goto B5552 end;
  B5552:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 5557;
    D.Enter(3,D.Frame^);
    Exit;
  B5557:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(5559); goto B5559 end;
  B5559:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5585); goto B5585 end else begin D.Step(5563); goto B5563 end;
  B5563:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(5585); goto B5585 end else begin D.Step(5566); goto B5566 end;
  B5566:
    v1 := D.Pool()+312;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(17)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5579;
    D.Invoke(D.Target(5),5);
    Exit;
  B5579:
    D.Release(1);
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(5750); goto B5750 end;
  B5585:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(5750); goto B5750 end else begin D.Step(5588); goto B5588 end;
  B5588:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5616); goto B5616 end else begin D.Step(5592); goto B5592 end;
  B5592:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 5604;
    D.Invoke(D.Target(3),55);
    Exit;
  B5604:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 5616;
    D.Invoke(D.Target(11),3);
    Exit;
  B5616:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5626); goto B5626 end end else begin D.Step(5620); goto B5620 end;
  B5620:
    v1 := D.Words[D.Global(13)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5626); goto B5626 end end else begin D.Step(5623); goto B5623 end;
  B5623:
    PC := 5626;
    D.Invoke(D.Target(9),7);
    Exit;
  B5626:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5724); goto B5724 end else begin D.Step(5631); goto B5631 end;
  B5631:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(5651); goto B5651 end else begin D.Step(5634); goto B5634 end;
  B5634:
    v1 := D.Pool()+314;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(17)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5647;
    D.Invoke(D.Target(5),5);
    Exit;
  B5647:
    D.Release(1);
    begin D.Step(5682); goto B5682 end;
  B5651:
    v1 := D.Pool()+317;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(17)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Global(17)];
    D.ResultWord(v5);
    D.ResultWord(255);
    PC := 5669;
    D.Invoke(D.Target(11),1);
    Exit;
  B5669:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Store(v4);
    v5 := D.Pool()+319;
    D.Store(v5);
    D.ResultWord(2);
    PC := 5680;
    D.Invoke(D.Target(5),5);
    Exit;
  B5680:
    D.Release(3);
    begin D.Step(5682); goto B5682 end;
  B5682:
    PC := 5683;
    D.Enter(1,D.Frame^);
    Exit;
  B5683:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Global(12)];
    if v2=0 then begin D.Step(5698); goto B5698 end else begin D.Step(5687); goto B5687 end;
  B5687:
    v1 := D.Pool()+320;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5697;
    D.Invoke(D.Target(5),5);
    Exit;
  B5697:
    D.ReturnFrame();
    Exit;
  B5698:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5714); goto B5714 end else begin D.Step(5702); goto B5702 end;
  B5702:
    v1 := D.Pool()+321;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5712;
    D.Invoke(D.Target(5),5);
    Exit;
  B5712:
    begin D.Step(5724); goto B5724 end;
  B5714:
    v1 := D.Pool()+322;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5724;
    D.Invoke(D.Target(5),5);
    Exit;
  B5724:
    v1 := D.Words[D.Global(14)];
    if v1=0 then begin D.Step(5750); goto B5750 end else begin D.Step(5727); goto B5727 end;
  B5727:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5750); goto B5750 end else begin D.Step(5731); goto B5731 end;
  B5731:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(5750); goto B5750 end else begin D.Step(5734); goto B5734 end;
  B5734:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5737;
    D.Enter(39,D.Frame^);
    Exit;
  B5737:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5744); goto B5744 end end else begin D.Step(5740); goto B5740 end;
  B5740:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := v2 and (2);
    D.ResultWord(v3);
    begin D.Step(5744); goto B5744 end;
  B5744:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5734); goto B5734 end else begin D.Step(5746); goto B5746 end;
  B5746:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 5750;
    D.Enter(25,D.Frame^);
    Exit;
  B5750:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(5444); goto B5444 end else begin D.Step(5754); goto B5754 end;
  B5754:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 5763;
    D.Enter(42,D.Frame^);
    Exit;
  B5763:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(5444); goto B5444 end else begin D.Step(5771); goto B5771 end;
  B5771:
    PC := 5774;
    D.Invoke(D.Target(9),7);
    Exit;
  B5774:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5816); goto B5816 end else begin D.Step(5777); goto B5777 end;
  B5777:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+323;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 5795;
    D.Invoke(D.Target(11),4);
    Exit;
  B5795:
    D.Release(2);
    v1 := D.Pool()+324;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v3);
    v4 := D.Words[D.Global(17)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 5812;
    D.Invoke(D.Target(5),5);
    Exit;
  B5812:
    D.Release(2);
    begin D.Step(5847); goto B5847 end;
  B5816:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+326;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 5845;
    D.Invoke(D.Target(11),4);
    Exit;
  B5845:
    D.Release(4);
    begin D.Step(5847); goto B5847 end;
  B5847:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+21)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 5855;
    D.Invoke(D.Target(3),16);
    Exit;
  B5855:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5865); goto B5865 end else begin D.Step(5861); goto B5861 end;
  B5861:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 5865;
    D.Enter(6,D.Frame^);
    Exit;
  B5865:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5872;
    D.Invoke(D.Target(10),2);
    Exit;
  B5872:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5894); goto B5894 end else begin D.Step(5878); goto B5878 end;
  B5878:
    v1 := D.ExternalWord(D.Target(10),3);
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 5886;
    D.Enter(5,D.Frame^);
    Exit;
  B5886:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5891;
    D.Invoke(D.Target(3),4);
    Exit;
  B5891:
    begin D.Step(5444); goto B5444 end;
  B5894:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(5924); goto B5924 end else begin D.Step(5900); goto B5900 end;
  B5900:
    v1 := D.Pool()+328;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(17)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5914;
    D.Invoke(D.Target(5),5);
    Exit;
  B5914:
    D.Release(1);
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5921;
    D.Invoke(D.Target(3),4);
    Exit;
  B5921:
    begin D.Step(5444); goto B5444 end;
  B5924:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 5932;
    D.Enter(43,D.Frame^);
    Exit;
  B5932:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5937;
    D.Invoke(D.Target(3),3);
    Exit;
  B5937:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5951); goto B5951 end else begin D.Step(5943); goto B5943 end;
  B5943:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 5948;
    D.Enter(3,D.Frame^);
    Exit;
  B5948:
    begin D.Step(5444); goto B5444 end;
  B5951:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    PC := 5957;
    D.Enter(24,D.Frame^);
    Exit;
  B5957:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+336;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 5982;
    D.Invoke(D.Target(11),5);
    Exit;
  B5982:
    D.Release(3);
    PC := 5987;
    D.Invoke(D.Target(9),7);
    Exit;
  B5987:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6007); goto B6007 end else begin D.Step(5990); goto B5990 end;
  B5990:
    v1 := D.Pool()+337;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6002;
    D.Invoke(D.Target(5),5);
    Exit;
  B6002:
    D.Release(1);
    begin D.Step(5444); goto B5444 end;
  B6007:
    v1 := D.ExternalWord(D.Target(9),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(1);
    PC := 6020;
    D.Invoke(D.Target(9),4);
    Exit;
  B6020:
    begin D.Step(5444); goto B5444 end;
  B6023:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B6024, B6037, B6043, B6044, B6055, B6060;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      6024: goto B6024;
      6037: goto B6037;
      6043: goto B6043;
      6044: goto B6044;
      6055: goto B6055;
      6060: goto B6060;
    else D.Trap('invalid continuation') end;
  B6024:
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
    PC := 6037;
    D.Invoke(D.Target(4),11);
    Exit;
  B6037:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6044); goto B6044 end else begin D.Step(6043); goto B6043 end;
  B6043:
    D.ReturnFrame();
    Exit;
  B6044:
    v1 := D.Pool()+339;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6055;
    D.Invoke(D.Target(7),12);
    Exit;
  B6055:
    D.ResultWord(132);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B6060:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B6061, B6079, B6088, B6097, B6105, B6113, B6124, B6126, B6131, B6133, B6135, B6144, B6146, B6151, B6153, B6158, B6163, B6174, B6179;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6061: goto B6061;
      6079: goto B6079;
      6088: goto B6088;
      6097: goto B6097;
      6105: goto B6105;
      6113: goto B6113;
      6124: goto B6124;
      6126: goto B6126;
      6131: goto B6131;
      6133: goto B6133;
      6135: goto B6135;
      6144: goto B6144;
      6146: goto B6146;
      6151: goto B6151;
      6153: goto B6153;
      6158: goto B6158;
      6163: goto B6163;
      6174: goto B6174;
      6179: goto B6179;
    else D.Trap('invalid continuation') end;
  B6061:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(12)] := 0;
    D.ResultWord(45);
    D.ResultWord(109);
    PC := 6079;
    D.Invoke(D.Target(12),3);
    Exit;
  B6079:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(10)] := v2;
    D.ResultWord(45);
    D.ResultWord(113);
    PC := 6088;
    D.Invoke(D.Target(12),3);
    Exit;
  B6088:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(11)] := v2;
    D.ResultWord(45);
    D.ResultWord(84);
    PC := 6097;
    D.Invoke(D.Target(12),3);
    Exit;
  B6097:
    v1 := D.Argument();
    D.Words[D.Global(14)] := v1;
    D.ResultWord(45);
    D.ResultWord(98);
    PC := 6105;
    D.Invoke(D.Target(12),3);
    Exit;
  B6105:
    v1 := D.Argument();
    D.Words[D.Global(15)] := v1;
    D.ResultWord(45);
    D.ResultWord(114);
    PC := 6113;
    D.Invoke(D.Target(12),3);
    Exit;
  B6113:
    v1 := D.Argument();
    D.Words[D.Global(16)] := v1;
    v2 := D.Pool()+347;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    PC := 6124;
    D.Invoke(D.Target(12),4);
    Exit;
  B6124:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6133); goto B6133 end else begin D.Step(6126); goto B6126 end;
  B6126:
    v1 := D.Global(7);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 6131;
    D.Enter(46,D.Frame^);
    Exit;
  B6131:
    begin D.Step(6135); goto B6135 end;
  B6133:
    D.Words[D.Global(7)] := 0;
    begin D.Step(6135); goto B6135 end;
  B6135:
    v1 := D.Pool()+349;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 6144;
    D.Invoke(D.Target(12),4);
    Exit;
  B6144:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6153); goto B6153 end else begin D.Step(6146); goto B6146 end;
  B6146:
    v1 := D.Global(8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 6151;
    D.Enter(46,D.Frame^);
    Exit;
  B6151:
    begin D.Step(6158); goto B6158 end;
  B6153:
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Global(8)] := v2;
    begin D.Step(6158); goto B6158 end;
  B6158:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(6179); goto B6179 end else begin D.Step(6163); goto B6163 end;
  B6163:
    v1 := D.Pool()+351;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6174;
    D.Invoke(D.Target(7),12);
    Exit;
  B6174:
    D.ResultWord(132);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B6179:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B6180, B6191, B6202, B6213, B6224;
  var v1, v2: LongInt;
  begin
    case PC of
      6180: goto B6180;
      6191: goto B6191;
      6202: goto B6202;
      6213: goto B6213;
      6224: goto B6224;
    else D.Trap('invalid continuation') end;
  B6180:
    v1 := D.Pool()+357;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(132);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6191;
    D.Invoke(D.Target(7),12);
    Exit;
  B6191:
    v1 := D.Pool()+391;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(197);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6202;
    D.Invoke(D.Target(7),12);
    Exit;
  B6202:
    v1 := D.Pool()+441;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(110);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6213;
    D.Invoke(D.Target(7),12);
    Exit;
  B6213:
    v1 := D.Pool()+469;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(236);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6224;
    D.Invoke(D.Target(7),12);
    Exit;
  B6224:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B6225, B6241, B6243, B6245, B6248, B6252, B6254, B6261, B6263, B6266, B6288, B6294, B6300, B6307, B6309, B6311, B6314, B6316, B6319, B6324, B6338, B6356, B6377, B6398, B6446, B6452, B6460, B6462, B6480, B6501, B6549, B6555, B6570, B6576, B6581, B6586, B6592, B6596, B6606, B6612, B6617, B6626, B6632, B6634, B6639, B6641, B6660, B6673, B6675;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      6225: goto B6225;
      6241: goto B6241;
      6243: goto B6243;
      6245: goto B6245;
      6248: goto B6248;
      6252: goto B6252;
      6254: goto B6254;
      6261: goto B6261;
      6263: goto B6263;
      6266: goto B6266;
      6288: goto B6288;
      6294: goto B6294;
      6300: goto B6300;
      6307: goto B6307;
      6309: goto B6309;
      6311: goto B6311;
      6314: goto B6314;
      6316: goto B6316;
      6319: goto B6319;
      6324: goto B6324;
      6338: goto B6338;
      6356: goto B6356;
      6377: goto B6377;
      6398: goto B6398;
      6446: goto B6446;
      6452: goto B6452;
      6460: goto B6460;
      6462: goto B6462;
      6480: goto B6480;
      6501: goto B6501;
      6549: goto B6549;
      6555: goto B6555;
      6570: goto B6570;
      6576: goto B6576;
      6581: goto B6581;
      6586: goto B6586;
      6592: goto B6592;
      6596: goto B6596;
      6606: goto B6606;
      6612: goto B6612;
      6617: goto B6617;
      6626: goto B6626;
      6632: goto B6632;
      6634: goto B6634;
      6639: goto B6639;
      6641: goto B6641;
      6660: goto B6660;
      6673: goto B6673;
      6675: goto B6675;
    else D.Trap('invalid continuation') end;
  B6225:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(26)] := 2147483520;
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 6241;
    D.Invoke(D.Target(12),3);
    Exit;
  B6241:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6248); goto B6248 end else begin D.Step(6243); goto B6243 end;
  B6243:
    PC := 6245;
    D.Enter(47,D.Frame^);
    Exit;
  B6245:
    D.Finished^ := True;
    Exit;
  B6248:
    D.ResultWord(0);
    PC := 6252;
    D.Invoke(D.Target(5),27);
    Exit;
  B6252:
    PC := 6254;
    D.Enter(45,D.Frame^);
    Exit;
  B6254:
    v1 := D.ExternalWord(D.Target(12),3);
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(6266); goto B6266 end else begin D.Step(6261); goto B6261 end;
  B6261:
    PC := 6263;
    D.Enter(47,D.Frame^);
    Exit;
  B6263:
    D.Finished^ := True;
    Exit;
  B6266:
    v1 := D.Words[D.Global(6)];
    v2 := D.ExternalWord(D.Target(12),2);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.ExternalWord(D.Target(12),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6288;
    D.Invoke(D.Target(11),3);
    Exit;
  B6288:
    v1 := D.ExternalWord(D.Target(12),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6319); goto B6319 end else begin D.Step(6294); goto B6294 end;
  B6294:
    v1 := D.Pool()+529;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 6300;
    D.Enter(18,D.Frame^);
    Exit;
  B6300:
    D.ResultWord(45);
    D.ResultWord(108);
    PC := 6307;
    D.Invoke(D.Target(12),3);
    Exit;
  B6307:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6314); goto B6314 end else begin D.Step(6309); goto B6309 end;
  B6309:
    PC := 6311;
    D.Enter(40,D.Frame^);
    Exit;
  B6311:
    begin D.Step(6675); goto B6675 end;
  B6314:
    PC := 6316;
    D.Enter(44,D.Frame^);
    Exit;
  B6316:
    begin D.Step(6675); goto B6675 end;
  B6319:
    D.Words[D.Global(20)] := 0;
    PC := 6324;
    D.Enter(19,D.Frame^);
    Exit;
  B6324:
    D.Words[D.Global(24)] := 1;
    v1 := D.ExternalWord(D.Target(12),3);
    D.Words[D.Global(28)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(6673); goto B6673 end else begin D.Step(6338); goto B6338 end;
  B6338:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(24)];
    v3 := D.ExternalWord(D.Target(12),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(6462); goto B6462 end else begin D.Step(6356); goto B6356 end;
  B6356:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(24)];
    v3 := D.ExternalWord(D.Target(12),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Check(v5);
    if (0<0) or (0>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Bytes[D.ByteIndex(v7,0)];
    v9 := Ord(v8 = 64);
    if v9=0 then begin D.Step(6462); goto B6462 end else begin D.Step(6377); goto B6377 end;
  B6377:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(24)];
    v3 := D.ExternalWord(D.Target(12),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Check(v5);
    if (1<0) or (1>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Bytes[D.ByteIndex(v7,1)];
    v9 := Ord(v8 = 64);
    if v9=0 then begin D.Step(6462); goto B6462 end else begin D.Step(6398); goto B6398 end;
  B6398:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(25)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.ExternalWord(D.Target(12),2);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Global(24)];
    v5 := D.ExternalWord(D.Target(12),3);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v4));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(1);
    D.SaveValues();
    v10 := D.ExternalWord(D.Target(12),2);
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Global(24)];
    v12 := D.ExternalWord(D.Target(12),3);
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := LongInt(Int64(v11) + (v11));
    v14 := LongInt(Int64(v10) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v14)+1)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 6446;
    D.Invoke(D.Target(11),1);
    Exit;
  B6446:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 6452;
    D.Invoke(D.Target(11),9);
    Exit;
  B6452:
    D.Release(2);
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 6460;
    D.Enter(36,D.Frame^);
    Exit;
  B6460:
    begin D.Step(6660); goto B6660 end;
  B6462:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(24)];
    v3 := D.ExternalWord(D.Target(12),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(6641); goto B6641 end else begin D.Step(6480); goto B6480 end;
  B6480:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(24)];
    v3 := D.ExternalWord(D.Target(12),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Check(v5);
    if (0<0) or (0>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Bytes[D.ByteIndex(v7,0)];
    v9 := Ord(v8 = 64);
    if v9=0 then begin D.Step(6641); goto B6641 end else begin D.Step(6501); goto B6501 end;
  B6501:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(27)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.ExternalWord(D.Target(12),2);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Global(24)];
    v5 := D.ExternalWord(D.Target(12),3);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v4));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(1);
    D.SaveValues();
    v10 := D.ExternalWord(D.Target(12),2);
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Global(24)];
    v12 := D.ExternalWord(D.Target(12),3);
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := LongInt(Int64(v11) + (v11));
    v14 := LongInt(Int64(v10) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v14)+1)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 6549;
    D.Invoke(D.Target(11),1);
    Exit;
  B6549:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 6555;
    D.Invoke(D.Target(11),9);
    Exit;
  B6555:
    D.Release(2);
    v1 := D.Global(26);
    v2 := D.Words[D.Global(27)];
    v3 := D.Pool()+530;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 6570;
    D.Invoke(D.Target(3),1);
    Exit;
  B6570:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6581); goto B6581 end else begin D.Step(6576); goto B6576 end;
  B6576:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 6581;
    D.Enter(6,D.Frame^);
    Exit;
  B6581:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    PC := 6586;
    D.Invoke(D.Target(3),17);
    Exit;
  B6586:
    D.SaveValues();
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    PC := 6592;
    D.Invoke(D.Target(3),18);
    Exit;
  B6592:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    if v4=0 then begin D.Step(6634); goto B6634 end else begin D.Step(6596); goto B6596 end;
  B6596:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 6606;
    D.Invoke(D.Target(3),38);
    Exit;
  B6606:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6617); goto B6617 end else begin D.Step(6612); goto B6612 end;
  B6612:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 6617;
    D.Enter(6,D.Frame^);
    Exit;
  B6617:
    v1 := D.Words[D.Global(25)];
    v2 := D.Pool()+531;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(6581); goto B6581 end else begin D.Step(6626); goto B6626 end;
  B6626:
    v1 := D.Words[D.Global(25)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 6632;
    D.Enter(36,D.Frame^);
    Exit;
  B6632:
    begin D.Step(6581); goto B6581 end;
  B6634:
    v1 := D.Global(26);
    D.ResultWord(v1);
    PC := 6639;
    D.Invoke(D.Target(3),3);
    Exit;
  B6639:
    begin D.Step(6660); goto B6660 end;
  B6641:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(24)];
    v3 := D.ExternalWord(D.Target(12),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 6660;
    D.Enter(36,D.Frame^);
    Exit;
  B6660:
    v1 := D.Words[D.Global(24)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(24)] := v2;
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6338); goto B6338 end else begin D.Step(6673); goto B6673 end;
  B6673:
    PC := 6675;
    D.Enter(37,D.Frame^);
    Exit;
  B6675:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    192..355: Routine1;
    356..427: Routine2;
    430..459: Routine3;
    462..490: Routine4;
    491..513: Routine5;
    516..553: Routine6;
    554..610: Routine7;
    611..644: Routine8;
    645..696: Routine9;
    697..755: Routine10;
    756..958: Routine11;
    959..1039: Routine13;
    1042..1513: Routine12;
    1514..1712: Routine14;
    1713..1793: Routine16;
    1796..2037: Routine15;
    2038..2126: Routine17;
    2127..2247: Routine18;
    2252..2452: Routine19;
    2453..2473: Routine21;
    2474..2600: Routine20;
    2601..2623: Routine23;
    2624..2680: Routine22;
    2681..2831: Routine24;
    2834..2851: Routine25;
    2852..2868: Routine26;
    2869..2887: Routine27;
    2888..2909: Routine28;
    2910..2932: Routine29;
    2936..2953: Routine30;
    2954..2976: Routine31;
    2983..3094: Routine32;
    3095..3682: Routine33;
    3683..3923: Routine34;
    3924..3962: Routine35;
    3966..4189: Routine36;
    4190..4528: Routine37;
    4529..4702: Routine38;
    4703..4824: Routine39;
    4826..4886: Routine40;
    4887..5149: Routine41;
    5150..5343: Routine42;
    5344..5418: Routine43;
    5419..6023: Routine44;
    6024..6060: Routine46;
    6061..6179: Routine45;
    6180..6224: Routine47;
    6225..6675: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

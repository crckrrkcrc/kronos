unit ExAot210_inExpr;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/inExpr.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init210(var Image: TCodeModule);
procedure Run210(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init210(var Image: TCodeModule);
  const DataBytes: array[0..1303] of Byte = (
    105,110,69,120,112,114,0,0,101,114,114,111,114,32,105,110,32,99,111,109,112,105,108,101,114,0,0,0,105,108,108,101,
    103,97,108,32,116,121,112,101,0,0,0,0,135,2,0,0,157,2,0,0,222,2,0,0,179,2,0,0,21,2,0,0,
    43,2,0,0,108,2,0,0,65,2,0,0,113,3,0,0,113,3,0,0,153,3,0,0,153,3,0,0,153,3,0,0,
    153,3,0,0,153,3,0,0,153,3,0,0,153,3,0,0,82,3,0,0,54,3,0,0,68,4,0,0,68,4,0,0,
    108,4,0,0,108,4,0,0,108,4,0,0,108,4,0,0,108,4,0,0,108,4,0,0,180,3,0,0,198,3,0,0,
    216,3,0,0,14,4,0,0,102,5,0,0,102,5,0,0,136,5,0,0,136,5,0,0,136,5,0,0,136,5,0,0,
    136,5,0,0,136,5,0,0,250,4,0,0,3,5,0,0,12,5,0,0,57,5,0,0,217,4,0,0,222,4,0,0,
    227,4,0,0,232,4,0,0,233,5,0,0,247,5,0,0,6,6,0,0,6,6,0,0,6,6,0,0,6,6,0,0,
    6,6,0,0,6,6,0,0,197,5,0,0,215,5,0,0,210,5,0,0,228,5,0,0,62,6,0,0,66,6,0,0,
    70,6,0,0,74,6,0,0,102,6,0,0,111,6,0,0,115,6,0,0,119,6,0,0,106,6,0,0,123,6,0,0,
    133,6,0,0,128,6,0,0,225,8,0,0,232,8,0,0,197,8,0,0,204,8,0,0,211,8,0,0,218,8,0,0,
    239,8,0,0,159,8,0,0,246,8,0,0,178,8,0,0,246,8,0,0,246,8,0,0,246,8,0,0,246,8,0,0,
    246,8,0,0,246,8,0,0,153,8,0,0,46,9,0,0,24,10,0,0,15,10,0,0,201,9,0,0,182,9,0,0,
    100,9,0,0,115,9,0,0,178,9,0,0,130,9,0,0,58,10,0,0,73,10,0,0,160,10,0,0,120,10,0,0,
    131,10,0,0,160,10,0,0,160,10,0,0,88,10,0,0,201,10,0,0,216,10,0,0,22,11,0,0,7,11,0,0,
    83,11,0,0,140,11,0,0,140,11,0,0,231,10,0,0,99,109,117,108,52,0,0,0,14,12,0,0,30,12,0,0,
    75,12,0,0,60,12,0,0,136,12,0,0,105,113,117,111,116,52,0,0,99,100,105,118,52,0,0,0,218,13,0,0,
    248,13,0,0,66,14,0,0,22,14,0,0,37,14,0,0,97,14,0,0,113,14,0,0,105,114,101,109,52,0,0,0,
    105,109,111,100,49,0,0,0,105,109,111,100,50,0,0,0,105,109,111,100,52,0,0,0,155,15,0,0,165,15,0,0,
    186,15,0,0,175,15,0,0,99,109,111,100,52,0,0,0,120,16,0,0,150,16,0,0,212,16,0,0,224,16,0,0,
    105,108,108,101,103,97,108,32,116,121,112,101,32,99,111,110,118,101,114,115,105,111,110,0,105,108,108,101,103,97,108,32,
    116,121,112,101,32,99,111,110,118,101,114,115,105,111,110,0,105,108,108,101,103,97,108,32,116,121,112,101,32,99,111,110,
    118,101,114,115,105,111,110,0,105,108,108,101,103,97,108,32,116,121,112,101,32,99,111,110,118,101,114,115,105,111,110,0,
    125,19,0,0,108,20,0,0,99,20,0,0,99,20,0,0,80,20,0,0,179,19,0,0,219,19,0,0,76,20,0,0,
    3,20,0,0,131,20,0,0,143,20,0,0,155,20,0,0,167,20,0,0,179,20,0,0,189,20,0,0,196,20,0,0,
    184,20,0,0,67,23,0,0,10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,
    10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,
    10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,
    10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,57,23,0,0,162,23,0,0,
    62,23,0,0,231,23,0,0,224,23,0,0,238,23,0,0,3,24,0,0,210,23,0,0,217,23,0,0,203,23,0,0,
    245,23,0,0,252,23,0,0,147,23,0,0,137,23,0,0,132,23,0,0,191,23,0,0,197,23,0,0,167,23,0,0,
    173,23,0,0,179,23,0,0,185,23,0,0,152,23,0,0,80,23,0,0,75,23,0,0,85,23,0,0,90,23,0,0,
    117,23,0,0,100,23,0,0,95,23,0,0,105,23,0,0,111,23,0,0,157,23,0,0,10,24,0,0,10,24,0,0,
    127,23,0,0,122,23,0,0,142,23,0,0,10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,10,24,0,0,
    10,24,0,0,10,24,0,0,49,23,0,0,16,24,0,0,128,8,0,0,4,23,0,0,44,1,0,0,196,0,0,0,
    236,0,0,0,20,1,0,0,61,1,0,0,84,1,0,0,157,1,0,0,225,1,0,0,230,2,0,0,31,3,0,0,
    157,3,0,0,112,4,0,0,120,4,0,0,140,5,0,0,14,6,0,0,80,6,0,0,143,6,0,0,207,6,0,0,
    236,6,0,0,16,9,0,0,25,10,0,0,170,10,0,0,150,11,0,0,240,11,0,0,203,12,0,0,68,13,0,0,
    197,13,0,0,76,14,0,0,154,14,0,0,39,15,0,0,206,15,0,0,99,16,0,0,191,16,0,0,9,17,0,0,
    56,17,0,0,202,17,0,0,19,18,0,0,211,18,0,0,23,19,0,0,95,19,0,0,109,20,0,0,208,20,0,0,
    152,22,0,0,177,22,0,0,203,22,0,0,226,22,0,0,4,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'inExpr'; Path := Name+'.pas';
    Pool := 275; Procs := 49; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 15; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 209;
    Imports[1].Target := 208;
    Imports[2].Target := 211;
    Imports[3].Target := 206;
    Imports[4].Target := 216;
    Imports[5].Target := 232;
    Imports[6].Target := 212;
    Imports[7].Target := 233;
    Imports[8].Target := 227;
  end end;

procedure Run210(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B196, B206, B212, B218, B221, B233;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      196: goto B196;
      206: goto B206;
      212: goto B212;
      218: goto B218;
      221: goto B221;
      233: goto B233;
    else D.Trap('invalid continuation') end;
  B196:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(221); goto B221 end else begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(221); goto B221 end else begin D.Step(212); goto B212 end;
  B212:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(221); goto B221 end else begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(3)] := v2;
    begin D.Step(221); goto B221 end;
  B221:
    v1 := D.Words[D.Global(3)];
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
    PC := 233;
    D.IndirectCall();
    Exit;
  B233:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B236, B245, B253, B255, B260, B265, B274;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      236: goto B236;
      245: goto B245;
      253: goto B253;
      255: goto B255;
      260: goto B260;
      265: goto B265;
      274: goto B274;
    else D.Trap('invalid continuation') end;
  B236:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 30;
    begin D.Step(245); goto B245 end;
  B245:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if Cardinal(v1)>31 then D.Trap('set element');
    v2 := LongInt(Cardinal(1) shl v1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(255); goto B255 end else begin D.Step(253); goto B253 end;
  B253:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B255:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(265); goto B265 end else begin D.Step(260); goto B260 end;
  B260:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B265:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(245); goto B245 end else begin D.Step(274); goto B274 end;
  B274:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B276, B288, B289, B299;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      276: goto B276;
      288: goto B288;
      289: goto B289;
      299: goto B299;
    else D.Trap('invalid continuation') end;
  B276:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(776) shr (v4 and 31)));
    if v5=0 then begin D.Step(289); goto B289 end else begin D.Step(288); goto B288 end;
  B288:
    D.ReturnFrame();
    Exit;
  B289:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 299;
    D.Enter(4,D.Frame^);
    Exit;
  B299:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B300, B311, B314;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      300: goto B300;
      311: goto B311;
      314: goto B314;
    else D.Trap('invalid continuation') end;
  B300:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 311;
    D.Invoke(D.Target(8),10);
    Exit;
  B311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 314;
    D.Enter(6,D.Frame^);
    Exit;
  B314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B317, B326, B330, B333, B339;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      317: goto B317;
      326: goto B326;
      330: goto B330;
      333: goto B333;
      339: goto B339;
    else D.Trap('invalid continuation') end;
  B317:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 326;
    D.Enter(2,D.Frame^);
    Exit;
  B326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(339); goto B339 end else begin D.Step(330); goto B330 end;
  B330:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 333;
    D.Enter(3,D.Frame^);
    Exit;
  B333:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 339;
    D.Invoke(D.Target(6),18);
    Exit;
  B339:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B340, B351, B354, B359, B360, B367, B376, B379, B385, B386, B390, B393, B399, B405, B408;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      340: goto B340;
      351: goto B351;
      354: goto B354;
      359: goto B359;
      360: goto B360;
      367: goto B367;
      376: goto B376;
      379: goto B379;
      385: goto B385;
      386: goto B386;
      390: goto B390;
      393: goto B393;
      399: goto B399;
      405: goto B405;
      408: goto B408;
    else D.Trap('invalid continuation') end;
  B340:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 351;
    D.Enter(2,D.Frame^);
    Exit;
  B351:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 354;
    D.Enter(2,D.Frame^);
    Exit;
  B354:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(360); goto B360 end else begin D.Step(359); goto B359 end;
  B359:
    D.ReturnFrame();
    Exit;
  B360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(386); goto B386 end else begin D.Step(367); goto B367 end;
  B367:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(386); goto B386 end else begin D.Step(376); goto B376 end;
  B376:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 379;
    D.Enter(3,D.Frame^);
    Exit;
  B379:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 385;
    D.Invoke(D.Target(6),18);
    Exit;
  B385:
    D.ReturnFrame();
    Exit;
  B386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(399); goto B399 end else begin D.Step(390); goto B390 end;
  B390:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 393;
    D.Enter(3,D.Frame^);
    Exit;
  B393:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 399;
    D.Invoke(D.Target(6),18);
    Exit;
  B399:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(408); goto B408 end else begin D.Step(405); goto B405 end;
  B405:
    PC := 408;
    D.Invoke(D.Target(6),10);
    Exit;
  B408:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B413, B424, B432, B435, B438, B444, B449, B452, B455, B460, B461, B466, B471, B475, B477, B480;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      413: goto B413;
      424: goto B424;
      432: goto B432;
      435: goto B435;
      438: goto B438;
      444: goto B444;
      449: goto B449;
      452: goto B452;
      455: goto B455;
      460: goto B460;
      461: goto B461;
      466: goto B466;
      471: goto B471;
      475: goto B475;
      477: goto B477;
      480: goto B480;
    else D.Trap('invalid continuation') end;
  B413:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 424;
    D.Enter(3,D.Frame^);
    Exit;
  B424:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(435); goto B435 end else begin D.Step(432); goto B432 end;
  B432:
    D.Trap('TRAP 72');
    Exit;
  B435:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 438;
    D.Enter(2,D.Frame^);
    Exit;
  B438:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(452); goto B452 end else begin D.Step(444); goto B444 end;
  B444:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 449;
    D.Invoke(D.Target(6),18);
    Exit;
  B449:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 455;
    D.Enter(2,D.Frame^);
    Exit;
  B455:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(461); goto B461 end else begin D.Step(460); goto B460 end;
  B460:
    D.ReturnFrame();
    Exit;
  B461:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 466;
    D.Invoke(D.Target(6),18);
    Exit;
  B466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(475); goto B475 end end else begin D.Step(471); goto B471 end;
  B471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(475); goto B475 end;
  B475:
    v1 := D.Argument();
    if v1=0 then begin D.Step(480); goto B480 end else begin D.Step(477); goto B477 end;
  B477:
    PC := 480;
    D.Invoke(D.Target(6),10);
    Exit;
  B480:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B481, B495, B511, B530, B533, B538, B543, B548, B553, B555, B560, B565, B570, B575, B577, B582, B587, B592, B597, B602, B607, B612, B617, B619, B620, B623, B625, B644, B647, B652, B657, B662, B667, B669, B674, B679, B684, B689, B691, B696, B701, B706, B711, B716, B721, B726, B731, B733, B734, B737;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      481: goto B481;
      495: goto B495;
      511: goto B511;
      530: goto B530;
      533: goto B533;
      538: goto B538;
      543: goto B543;
      548: goto B548;
      553: goto B553;
      555: goto B555;
      560: goto B560;
      565: goto B565;
      570: goto B570;
      575: goto B575;
      577: goto B577;
      582: goto B582;
      587: goto B587;
      592: goto B592;
      597: goto B597;
      602: goto B602;
      607: goto B607;
      612: goto B612;
      617: goto B617;
      619: goto B619;
      620: goto B620;
      623: goto B623;
      625: goto B625;
      644: goto B644;
      647: goto B647;
      652: goto B652;
      657: goto B657;
      662: goto B662;
      667: goto B667;
      669: goto B669;
      674: goto B674;
      679: goto B679;
      684: goto B684;
      689: goto B689;
      691: goto B691;
      696: goto B696;
      701: goto B701;
      706: goto B706;
      711: goto B711;
      716: goto B716;
      721: goto B721;
      726: goto B726;
      731: goto B731;
      733: goto B733;
      734: goto B734;
      737: goto B737;
    else D.Trap('invalid continuation') end;
  B481:
    D.Reserve(2);
    v1 := D.Pool()+11;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+15;
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.ResultWord(2);
    PC := 495;
    D.Invoke(D.Target(6),1);
    Exit;
  B495:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(625); goto B625 end else begin D.Step(511); goto B511 end;
  B511:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(619); goto B619 end else begin D.Step(530); goto B530 end;
  B530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B533:
    D.ResultWord(246);
    PC := 538;
    D.Invoke(D.Target(4),1);
    Exit;
  B538:
    D.ResultWord(208);
    PC := 543;
    D.Invoke(D.Target(4),1);
    Exit;
  B543:
    D.ResultWord(34);
    PC := 548;
    D.Invoke(D.Target(4),1);
    Exit;
  B548:
    D.ResultWord(200);
    PC := 553;
    D.Invoke(D.Target(4),1);
    Exit;
  B553:
    begin D.Step(737); goto B737 end;
  B555:
    D.ResultWord(247);
    PC := 560;
    D.Invoke(D.Target(4),1);
    Exit;
  B560:
    D.ResultWord(208);
    PC := 565;
    D.Invoke(D.Target(4),1);
    Exit;
  B565:
    D.ResultWord(35);
    PC := 570;
    D.Invoke(D.Target(4),1);
    Exit;
  B570:
    D.ResultWord(200);
    PC := 575;
    D.Invoke(D.Target(4),1);
    Exit;
  B575:
    begin D.Step(737); goto B737 end;
  B577:
    D.ResultWord(247);
    PC := 582;
    D.Invoke(D.Target(4),1);
    Exit;
  B582:
    D.ResultWord(208);
    PC := 587;
    D.Invoke(D.Target(4),1);
    Exit;
  B587:
    D.ResultWord(35);
    PC := 592;
    D.Invoke(D.Target(4),1);
    Exit;
  B592:
    D.ResultWord(200);
    PC := 597;
    D.Invoke(D.Target(4),1);
    Exit;
  B597:
    D.ResultWord(247);
    PC := 602;
    D.Invoke(D.Target(4),1);
    Exit;
  B602:
    D.ResultWord(210);
    PC := 607;
    D.Invoke(D.Target(4),1);
    Exit;
  B607:
    D.ResultWord(35);
    PC := 612;
    D.Invoke(D.Target(4),1);
    Exit;
  B612:
    D.ResultWord(218);
    PC := 617;
    D.Invoke(D.Target(4),1);
    Exit;
  B617:
    begin D.Step(737); goto B737 end;
  B619:
    v1 := D.Argument();
    begin D.Step(620); goto B620 end;
  B620:
    D.Trap('TRAP 69');
    Exit;
  B623:
    begin D.Step(737); goto B737 end;
  B625:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(733); goto B733 end else begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B647:
    D.ResultWord(246);
    PC := 652;
    D.Invoke(D.Target(4),1);
    Exit;
  B652:
    D.ResultWord(209);
    PC := 657;
    D.Invoke(D.Target(4),1);
    Exit;
  B657:
    D.ResultWord(34);
    PC := 662;
    D.Invoke(D.Target(4),1);
    Exit;
  B662:
    D.ResultWord(193);
    PC := 667;
    D.Invoke(D.Target(4),1);
    Exit;
  B667:
    begin D.Step(737); goto B737 end;
  B669:
    D.ResultWord(247);
    PC := 674;
    D.Invoke(D.Target(4),1);
    Exit;
  B674:
    D.ResultWord(209);
    PC := 679;
    D.Invoke(D.Target(4),1);
    Exit;
  B679:
    D.ResultWord(35);
    PC := 684;
    D.Invoke(D.Target(4),1);
    Exit;
  B684:
    D.ResultWord(193);
    PC := 689;
    D.Invoke(D.Target(4),1);
    Exit;
  B689:
    begin D.Step(737); goto B737 end;
  B691:
    D.ResultWord(247);
    PC := 696;
    D.Invoke(D.Target(4),1);
    Exit;
  B696:
    D.ResultWord(209);
    PC := 701;
    D.Invoke(D.Target(4),1);
    Exit;
  B701:
    D.ResultWord(35);
    PC := 706;
    D.Invoke(D.Target(4),1);
    Exit;
  B706:
    D.ResultWord(193);
    PC := 711;
    D.Invoke(D.Target(4),1);
    Exit;
  B711:
    D.ResultWord(247);
    PC := 716;
    D.Invoke(D.Target(4),1);
    Exit;
  B716:
    D.ResultWord(211);
    PC := 721;
    D.Invoke(D.Target(4),1);
    Exit;
  B721:
    D.ResultWord(35);
    PC := 726;
    D.Invoke(D.Target(4),1);
    Exit;
  B726:
    D.ResultWord(211);
    PC := 731;
    D.Invoke(D.Target(4),1);
    Exit;
  B731:
    begin D.Step(737); goto B737 end;
  B733:
    v1 := D.Argument();
    begin D.Step(734); goto B734 end;
  B734:
    D.Trap('TRAP 69');
    Exit;
  B737:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B742, B758, B774, B778, B783, B785, B789, B794;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      742: goto B742;
      758: goto B758;
      774: goto B774;
      778: goto B778;
      783: goto B783;
      785: goto B785;
      789: goto B789;
      794: goto B794;
    else D.Trap('invalid continuation') end;
  B742:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 > 2);
    if v5=0 then begin D.Step(794); goto B794 end else begin D.Step(758); goto B758 end;
  B758:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(785); goto B785 end else begin D.Step(774); goto B774 end;
  B774:
    D.ResultWord(11);
    PC := 778;
    D.Invoke(D.Target(4),1);
    Exit;
  B778:
    D.ResultWord(194);
    PC := 783;
    D.Invoke(D.Target(4),1);
    Exit;
  B783:
    begin D.Step(794); goto B794 end;
  B785:
    D.ResultWord(11);
    PC := 789;
    D.Invoke(D.Target(4),1);
    Exit;
  B789:
    D.ResultWord(203);
    PC := 794;
    D.Invoke(D.Target(4),1);
    Exit;
  B794:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B799, B819, B822, B828, B844, B845, B846, B850, B856, B872, B875, B876, B877, B881, B887, B903, B908, B909, B910, B915, B920, B921, B924;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      799: goto B799;
      819: goto B819;
      822: goto B822;
      828: goto B828;
      844: goto B844;
      845: goto B845;
      846: goto B846;
      850: goto B850;
      856: goto B856;
      872: goto B872;
      875: goto B875;
      876: goto B876;
      877: goto B877;
      881: goto B881;
      887: goto B887;
      903: goto B903;
      908: goto B908;
      909: goto B909;
      910: goto B910;
      915: goto B915;
      920: goto B920;
      921: goto B921;
      924: goto B924;
    else D.Trap('invalid continuation') end;
  B799:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+19;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (4));
    v8 := Ord((v7>=0) and (v7<=10));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(920); goto B920 end else begin D.Step(819); goto B819 end;
  B819:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B822:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 828;
    D.Enter(9,D.Frame^);
    Exit;
  B828:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 844;
    D.Invoke(D.Target(6),18);
    Exit;
  B844:
    PC := 845;
    D.Enter(10,D.Frame^);
    Exit;
  B845:
    PC := 846;
    D.Enter(11,D.Frame^);
    Exit;
  B846:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B850:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 856;
    D.Enter(9,D.Frame^);
    Exit;
  B856:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 872;
    D.Invoke(D.Target(6),18);
    Exit;
  B872:
    PC := 875;
    D.Invoke(D.Target(6),10);
    Exit;
  B875:
    PC := 876;
    D.Enter(10,D.Frame^);
    Exit;
  B876:
    PC := 877;
    D.Enter(11,D.Frame^);
    Exit;
  B877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B881:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 887;
    D.Enter(8,D.Frame^);
    Exit;
  B887:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(910); goto B910 end else begin D.Step(903); goto B903 end;
  B903:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 908;
    D.Invoke(D.Target(6),6);
    Exit;
  B908:
    PC := 909;
    D.Enter(11,D.Frame^);
    Exit;
  B909:
    D.ReturnFrame();
    Exit;
  B910:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 915;
    D.Invoke(D.Target(6),6);
    Exit;
  B915:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B920:
    v1 := D.Argument();
    begin D.Step(921); goto B921 end;
  B921:
    D.Trap('TRAP 69');
    Exit;
  B924:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B925, B945, B948, B954, B959, B962, B966, B972, B977, B980, B984, B990, B1006, B1011, B1014, B1021, B1026, B1031, B1034, B1037, B1038, B1044, B1060, B1065, B1068, B1075, B1080, B1085, B1088, B1091, B1092, B1098, B1114, B1119, B1120, B1121, B1126, B1131, B1132, B1135;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      925: goto B925;
      945: goto B945;
      948: goto B948;
      954: goto B954;
      959: goto B959;
      962: goto B962;
      966: goto B966;
      972: goto B972;
      977: goto B977;
      980: goto B980;
      984: goto B984;
      990: goto B990;
      1006: goto B1006;
      1011: goto B1011;
      1014: goto B1014;
      1021: goto B1021;
      1026: goto B1026;
      1031: goto B1031;
      1034: goto B1034;
      1037: goto B1037;
      1038: goto B1038;
      1044: goto B1044;
      1060: goto B1060;
      1065: goto B1065;
      1068: goto B1068;
      1075: goto B1075;
      1080: goto B1080;
      1085: goto B1085;
      1088: goto B1088;
      1091: goto B1091;
      1092: goto B1092;
      1098: goto B1098;
      1114: goto B1114;
      1119: goto B1119;
      1120: goto B1120;
      1121: goto B1121;
      1126: goto B1126;
      1131: goto B1131;
      1132: goto B1132;
      1135: goto B1135;
    else D.Trap('invalid continuation') end;
  B925:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+30;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (4));
    v8 := Ord((v7>=0) and (v7<=11));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(1131); goto B1131 end else begin D.Step(945); goto B945 end;
  B945:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B948:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 954;
    D.Enter(9,D.Frame^);
    Exit;
  B954:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 959;
    D.Invoke(D.Target(6),6);
    Exit;
  B959:
    PC := 962;
    D.Invoke(D.Target(6),11);
    Exit;
  B962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B966:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 972;
    D.Enter(9,D.Frame^);
    Exit;
  B972:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 977;
    D.Invoke(D.Target(6),6);
    Exit;
  B977:
    PC := 980;
    D.Invoke(D.Target(6),11);
    Exit;
  B980:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B984:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 990;
    D.Enter(9,D.Frame^);
    Exit;
  B990:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1026); goto B1026 end else begin D.Step(1006); goto B1006 end;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1011;
    D.Invoke(D.Target(6),18);
    Exit;
  B1011:
    PC := 1014;
    D.Invoke(D.Target(6),10);
    Exit;
  B1014:
    v1 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1021;
    D.Invoke(D.Target(6),6);
    Exit;
  B1021:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(1034); goto B1034 end;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1031;
    D.Invoke(D.Target(6),6);
    Exit;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    begin D.Step(1034); goto B1034 end;
  B1034:
    PC := 1037;
    D.Invoke(D.Target(6),11);
    Exit;
  B1037:
    D.ReturnFrame();
    Exit;
  B1038:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1044;
    D.Enter(9,D.Frame^);
    Exit;
  B1044:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1080); goto B1080 end else begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1065;
    D.Invoke(D.Target(6),18);
    Exit;
  B1065:
    PC := 1068;
    D.Invoke(D.Target(6),10);
    Exit;
  B1068:
    v1 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1075;
    D.Invoke(D.Target(6),6);
    Exit;
  B1075:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(1088); goto B1088 end;
  B1080:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1085;
    D.Invoke(D.Target(6),6);
    Exit;
  B1085:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    begin D.Step(1088); goto B1088 end;
  B1088:
    PC := 1091;
    D.Invoke(D.Target(6),11);
    Exit;
  B1091:
    D.ReturnFrame();
    Exit;
  B1092:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1098;
    D.Enter(8,D.Frame^);
    Exit;
  B1098:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1121); goto B1121 end else begin D.Step(1114); goto B1114 end;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 1119;
    D.Invoke(D.Target(6),6);
    Exit;
  B1119:
    PC := 1120;
    D.Enter(11,D.Frame^);
    Exit;
  B1120:
    D.ReturnFrame();
    Exit;
  B1121:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1126;
    D.Invoke(D.Target(6),6);
    Exit;
  B1126:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1131:
    v1 := D.Argument();
    begin D.Step(1132); goto B1132 end;
  B1132:
    D.Trap('TRAP 69');
    Exit;
  B1135:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1136, B1143;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1136: goto B1136;
      1143: goto B1143;
    else D.Trap('invalid continuation') end;
  B1136:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1143;
    D.Enter(13,D.Frame^);
    Exit;
  B1143:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1144, B1166, B1170, B1174, B1181, B1190, B1194, B1200, B1202, B1206, B1210, B1216, B1222, B1225, B1238, B1241, B1246, B1251, B1256, B1261, B1262, B1271, B1274, B1279, B1282, B1283, B1288, B1291, B1292, B1308, B1313, B1316, B1323, B1328, B1333, B1336, B1337, B1353, B1358, B1361, B1368, B1373, B1378, B1381, B1382, B1398, B1403, B1404, B1405, B1410, B1415, B1416, B1419;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1144: goto B1144;
      1166: goto B1166;
      1170: goto B1170;
      1174: goto B1174;
      1181: goto B1181;
      1190: goto B1190;
      1194: goto B1194;
      1200: goto B1200;
      1202: goto B1202;
      1206: goto B1206;
      1210: goto B1210;
      1216: goto B1216;
      1222: goto B1222;
      1225: goto B1225;
      1238: goto B1238;
      1241: goto B1241;
      1246: goto B1246;
      1251: goto B1251;
      1256: goto B1256;
      1261: goto B1261;
      1262: goto B1262;
      1271: goto B1271;
      1274: goto B1274;
      1279: goto B1279;
      1282: goto B1282;
      1283: goto B1283;
      1288: goto B1288;
      1291: goto B1291;
      1292: goto B1292;
      1308: goto B1308;
      1313: goto B1313;
      1316: goto B1316;
      1323: goto B1323;
      1328: goto B1328;
      1333: goto B1333;
      1336: goto B1336;
      1337: goto B1337;
      1353: goto B1353;
      1358: goto B1358;
      1361: goto B1361;
      1368: goto B1368;
      1373: goto B1373;
      1378: goto B1378;
      1381: goto B1381;
      1382: goto B1382;
      1398: goto B1398;
      1403: goto B1403;
      1404: goto B1404;
      1405: goto B1405;
      1410: goto B1410;
      1415: goto B1415;
      1416: goto B1416;
      1419: goto B1419;
    else D.Trap('invalid continuation') end;
  B1144:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+42;
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Pool()+54;
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1166;
    D.Enter(2,D.Frame^);
    Exit;
  B1166:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1170;
    D.Enter(2,D.Frame^);
    Exit;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1262); goto B1262 end else begin D.Step(1174); goto B1174 end;
  B1174:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1202); goto B1202 end else begin D.Step(1181); goto B1181 end;
  B1181:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1202); goto B1202 end else begin D.Step(1190); goto B1190 end;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1194;
    D.Enter(3,D.Frame^);
    Exit;
  B1194:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1200;
    D.Invoke(D.Target(6),18);
    Exit;
  B1200:
    begin D.Step(1262); goto B1262 end;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1216); goto B1216 end else begin D.Step(1206); goto B1206 end;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1210;
    D.Enter(3,D.Frame^);
    Exit;
  B1210:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1216;
    D.Invoke(D.Target(6),18);
    Exit;
  B1216:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1222); goto B1222 end;
  B1222:
    PC := 1225;
    D.Invoke(D.Target(6),10);
    Exit;
  B1225:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) - (12));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1261); goto B1261 end else begin D.Step(1238); goto B1238 end;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    begin D.Step(1262); goto B1262 end;
  B1246:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 14;
    begin D.Step(1262); goto B1262 end;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    begin D.Step(1262); goto B1262 end;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 12;
    begin D.Step(1262); goto B1262 end;
  B1261:
    v1 := D.Argument();
    begin D.Step(1262); goto B1262 end;
  B1262:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := Ord((v3>=0) and (v3<=11));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1415); goto B1415 end else begin D.Step(1271); goto B1271 end;
  B1271:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1274:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1279;
    D.Invoke(D.Target(6),6);
    Exit;
  B1279:
    PC := 1282;
    D.Invoke(D.Target(6),11);
    Exit;
  B1282:
    D.ReturnFrame();
    Exit;
  B1283:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1288;
    D.Invoke(D.Target(6),6);
    Exit;
  B1288:
    PC := 1291;
    D.Invoke(D.Target(6),11);
    Exit;
  B1291:
    D.ReturnFrame();
    Exit;
  B1292:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1328); goto B1328 end else begin D.Step(1308); goto B1308 end;
  B1308:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1313;
    D.Invoke(D.Target(6),18);
    Exit;
  B1313:
    PC := 1316;
    D.Invoke(D.Target(6),10);
    Exit;
  B1316:
    v1 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1323;
    D.Invoke(D.Target(6),6);
    Exit;
  B1323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    begin D.Step(1333); goto B1333 end;
  B1328:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1333;
    D.Invoke(D.Target(6),6);
    Exit;
  B1333:
    PC := 1336;
    D.Invoke(D.Target(6),11);
    Exit;
  B1336:
    D.ReturnFrame();
    Exit;
  B1337:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1373); goto B1373 end else begin D.Step(1353); goto B1353 end;
  B1353:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1358;
    D.Invoke(D.Target(6),18);
    Exit;
  B1358:
    PC := 1361;
    D.Invoke(D.Target(6),10);
    Exit;
  B1361:
    v1 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1368;
    D.Invoke(D.Target(6),6);
    Exit;
  B1368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 12;
    begin D.Step(1378); goto B1378 end;
  B1373:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1378;
    D.Invoke(D.Target(6),6);
    Exit;
  B1378:
    PC := 1381;
    D.Invoke(D.Target(6),11);
    Exit;
  B1381:
    D.ReturnFrame();
    Exit;
  B1382:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1405); goto B1405 end else begin D.Step(1398); goto B1398 end;
  B1398:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 1403;
    D.Invoke(D.Target(6),6);
    Exit;
  B1403:
    PC := 1404;
    D.Enter(11,D.Frame^);
    Exit;
  B1404:
    D.ReturnFrame();
    Exit;
  B1405:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1410;
    D.Invoke(D.Target(6),6);
    Exit;
  B1410:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1415:
    v1 := D.Argument();
    begin D.Step(1416); goto B1416 end;
  B1416:
    D.Trap('TRAP 69');
    Exit;
  B1419:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1420, B1435, B1440, B1446, B1450, B1456, B1465, B1474, B1477, B1485, B1490, B1495, B1503, B1508, B1513, B1522, B1527, B1536, B1541, B1542, B1545;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1420: goto B1420;
      1435: goto B1435;
      1440: goto B1440;
      1446: goto B1446;
      1450: goto B1450;
      1456: goto B1456;
      1465: goto B1465;
      1474: goto B1474;
      1477: goto B1477;
      1485: goto B1485;
      1490: goto B1490;
      1495: goto B1495;
      1503: goto B1503;
      1508: goto B1508;
      1513: goto B1513;
      1522: goto B1522;
      1527: goto B1527;
      1536: goto B1536;
      1541: goto B1541;
      1542: goto B1542;
      1545: goto B1545;
    else D.Trap('invalid continuation') end;
  B1420:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+58;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v7);
    PC := 1435;
    D.Enter(3,D.Frame^);
    Exit;
  B1435:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1440;
    D.Enter(2,D.Frame^);
    Exit;
  B1440:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1446;
    D.Invoke(D.Target(7),1);
    Exit;
  B1446:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1450;
    D.Enter(2,D.Frame^);
    Exit;
  B1450:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1456;
    D.Invoke(D.Target(7),1);
    Exit;
  B1456:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 65;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 1465;
    D.Invoke(D.Target(6),6);
    Exit;
  B1465:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := Ord((v3>=0) and (v3<=11));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1541); goto B1541 end else begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1477:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 1485;
    D.Invoke(D.Target(6),6);
    Exit;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(1545); goto B1545 end;
  B1490:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    begin D.Step(1545); goto B1545 end;
  B1495:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 1503;
    D.Invoke(D.Target(6),6);
    Exit;
  B1503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    begin D.Step(1545); goto B1545 end;
  B1508:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(1545); goto B1545 end;
  B1513:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 64;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 1522;
    D.Invoke(D.Target(6),6);
    Exit;
  B1522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(1545); goto B1545 end;
  B1527:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 64;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 1536;
    D.Invoke(D.Target(6),6);
    Exit;
  B1536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    begin D.Step(1545); goto B1545 end;
  B1541:
    v1 := D.Argument();
    begin D.Step(1542); goto B1542 end;
  B1542:
    D.Trap('TRAP 69');
    Exit;
  B1545:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1550, B1567, B1572, B1578, B1583, B1586, B1595, B1598, B1602, B1606, B1610, B1614;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1550: goto B1550;
      1567: goto B1567;
      1572: goto B1572;
      1578: goto B1578;
      1583: goto B1583;
      1586: goto B1586;
      1595: goto B1595;
      1598: goto B1598;
      1602: goto B1602;
      1606: goto B1606;
      1610: goto B1610;
      1614: goto B1614;
    else D.Trap('invalid continuation') end;
  B1550:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+70;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1567;
    D.Invoke(D.Target(8),13);
    Exit;
  B1567:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1572;
    D.Invoke(D.Target(6),18);
    Exit;
  B1572:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1578;
    D.Invoke(D.Target(8),13);
    Exit;
  B1578:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1583;
    D.Invoke(D.Target(6),18);
    Exit;
  B1583:
    PC := 1586;
    D.Invoke(D.Target(6),29);
    Exit;
  B1586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (12));
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1614); goto B1614 end else begin D.Step(1595); goto B1595 end;
  B1595:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B1602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B1606:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B1610:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    D.ReturnFrame();
    Exit;
  B1614:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1616, B1630, B1635, B1638, B1641, B1642, B1646, B1647, B1650, B1651, B1654, B1655, B1658, B1659, B1663, B1664, B1667, B1668, B1669, B1678;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1616: goto B1616;
      1630: goto B1630;
      1635: goto B1635;
      1638: goto B1638;
      1641: goto B1641;
      1642: goto B1642;
      1646: goto B1646;
      1647: goto B1647;
      1650: goto B1650;
      1651: goto B1651;
      1654: goto B1654;
      1655: goto B1655;
      1658: goto B1658;
      1659: goto B1659;
      1663: goto B1663;
      1664: goto B1664;
      1667: goto B1667;
      1668: goto B1668;
      1669: goto B1669;
      1678: goto B1678;
    else D.Trap('invalid continuation') end;
  B1616:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+74;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 1630;
    D.Invoke(D.Target(5),15);
    Exit;
  B1630:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1668); goto B1668 end else begin D.Step(1635); goto B1635 end;
  B1635:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1638:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1641;
    D.Enter(15,D.Frame^);
    Exit;
  B1641:
    D.ReturnFrame();
    Exit;
  B1642:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1646;
    D.Enter(16,D.Frame^);
    Exit;
  B1646:
    D.ReturnFrame();
    Exit;
  B1647:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1650;
    D.Enter(13,D.Frame^);
    Exit;
  B1650:
    D.ReturnFrame();
    Exit;
  B1651:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1654;
    D.Enter(13,D.Frame^);
    Exit;
  B1654:
    D.ReturnFrame();
    Exit;
  B1655:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1658;
    D.Enter(12,D.Frame^);
    Exit;
  B1658:
    D.ReturnFrame();
    Exit;
  B1659:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1663;
    D.Enter(17,D.Frame^);
    Exit;
  B1663:
    D.ReturnFrame();
    Exit;
  B1664:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1667;
    D.Enter(14,D.Frame^);
    Exit;
  B1667:
    D.ReturnFrame();
    Exit;
  B1668:
    v1 := D.Argument();
    begin D.Step(1669); goto B1669 end;
  B1669:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1678;
    D.Enter(4,D.Frame^);
    Exit;
  B1678:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1679, B1689, B1697, B1704, B1708, B1715, B1723;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1679: goto B1679;
      1689: goto B1689;
      1697: goto B1697;
      1704: goto B1704;
      1708: goto B1708;
      1715: goto B1715;
      1723: goto B1723;
    else D.Trap('invalid continuation') end;
  B1679:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1689;
    D.Enter(18,D.Frame^);
    Exit;
  B1689:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1697;
    D.Invoke(D.Target(6),18);
    Exit;
  B1697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(112) + (v1));
    D.ResultWord(v2);
    PC := 1704;
    D.Invoke(D.Target(4),1);
    Exit;
  B1704:
    D.ResultWord(0);
    PC := 1708;
    D.Invoke(D.Target(4),1);
    Exit;
  B1708:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 1715;
    D.Invoke(D.Target(6),11);
    Exit;
  B1715:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1723;
    D.Invoke(D.Target(6),18);
    Exit;
  B1723:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.ExternalWord(D.Target(4),3);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(4),4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1743, B1749;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1743: goto B1743;
      1749: goto B1749;
    else D.Trap('invalid continuation') end;
  B1743:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1749;
    D.Enter(18,D.Frame^);
    Exit;
  B1749:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.ExternalWord(D.Target(3),2);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.ExternalWord(D.Target(3),2);
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>15) then D.Trap('range');
    D.Words[D.Check(Int64(v6)+8)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1772, B1790, B1794, B1800, B1806, B1809, B1815, B1820, B1825, B1834, B1845, B1853, B1857, B1866, B1874, B1878, B1887, B1891, B1893, B1898, B1907, B1912, B1921, B1925, B1930, B1933, B1940, B1945, B1957, B1971, B1976, B2006, B2020, B2028, B2032, B2045, B2062, B2076, B2080, B2085, B2091, B2094, B2099, B2101, B2106, B2111, B2116, B2132, B2136, B2141, B2143, B2147, B2152, B2155;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1772: goto B1772;
      1790: goto B1790;
      1794: goto B1794;
      1800: goto B1800;
      1806: goto B1806;
      1809: goto B1809;
      1815: goto B1815;
      1820: goto B1820;
      1825: goto B1825;
      1834: goto B1834;
      1845: goto B1845;
      1853: goto B1853;
      1857: goto B1857;
      1866: goto B1866;
      1874: goto B1874;
      1878: goto B1878;
      1887: goto B1887;
      1891: goto B1891;
      1893: goto B1893;
      1898: goto B1898;
      1907: goto B1907;
      1912: goto B1912;
      1921: goto B1921;
      1925: goto B1925;
      1930: goto B1930;
      1933: goto B1933;
      1940: goto B1940;
      1945: goto B1945;
      1957: goto B1957;
      1971: goto B1971;
      1976: goto B1976;
      2006: goto B2006;
      2020: goto B2020;
      2028: goto B2028;
      2032: goto B2032;
      2045: goto B2045;
      2062: goto B2062;
      2076: goto B2076;
      2080: goto B2080;
      2085: goto B2085;
      2091: goto B2091;
      2094: goto B2094;
      2099: goto B2099;
      2101: goto B2101;
      2106: goto B2106;
      2111: goto B2111;
      2116: goto B2116;
      2132: goto B2132;
      2136: goto B2136;
      2141: goto B2141;
      2143: goto B2143;
      2147: goto B2147;
      2152: goto B2152;
      2155: goto B2155;
    else D.Trap('invalid continuation') end;
  B1772:
    D.Reserve(11);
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
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1790;
    D.Enter(2,D.Frame^);
    Exit;
  B1790:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1794;
    D.Enter(2,D.Frame^);
    Exit;
  B1794:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(1809); goto B1809 end else begin D.Step(1800); goto B1800 end;
  B1800:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(1809); goto B1809 end else begin D.Step(1806); goto B1806 end;
  B1806:
    PC := 1809;
    D.Invoke(D.Target(6),10);
    Exit;
  B1809:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1815;
    D.Invoke(D.Target(5),14);
    Exit;
  B1815:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 1820;
    D.Enter(3,D.Frame^);
    Exit;
  B1820:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 1825;
    D.Enter(3,D.Frame^);
    Exit;
  B1825:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 15);
    if v6=0 then begin D.Step(1845); goto B1845 end else begin D.Step(1834); goto B1834 end;
  B1834:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1845;
    D.Enter(4,D.Frame^);
    Exit;
  B1845:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1853;
    D.Invoke(D.Target(8),5);
    Exit;
  B1853:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1857;
    D.Enter(6,D.Frame^);
    Exit;
  B1857:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(1907); goto B1907 end else begin D.Step(1866); goto B1866 end;
  B1866:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1874;
    D.Invoke(D.Target(8),6);
    Exit;
  B1874:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1878;
    D.Enter(6,D.Frame^);
    Exit;
  B1878:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 < v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1891); goto B1891 end end else begin D.Step(1887); goto B1887 end;
  B1887:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v4);
    begin D.Step(1891); goto B1891 end;
  B1891:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1898); goto B1898 end else begin D.Step(1893); goto B1893 end;
  B1893:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    begin D.Step(2080); goto B2080 end;
  B1898:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) - (v3));
    if Cardinal(v4)>31 then D.Trap('set element');
    v5 := LongInt(Cardinal(1) shl v4);
    D.Words[D.Check(Int64(v1)+1)] := v5;
    begin D.Step(2080); goto B2080 end;
  B1907:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1912;
    D.Invoke(D.Target(6),18);
    Exit;
  B1912:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(5) shr (v3 and 31)));
    if v4=0 then begin D.Step(1925); goto B1925 end else begin D.Step(1921); goto B1921 end;
  B1921:
    D.ResultWord(2);
    PC := 1925;
    D.Invoke(D.Target(6),1);
    Exit;
  B1925:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1930;
    D.Invoke(D.Target(6),6);
    Exit;
  B1930:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(1940); goto B1940 end else begin D.Step(1933); goto B1933 end;
  B1933:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+8)] := 13;
    begin D.Step(1945); goto B1945 end;
  B1940:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+8)] := 3;
    begin D.Step(1945); goto B1945 end;
  B1945:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.ExternalWord(D.Target(3),2);
    D.ResultWord(v3);
    D.SaveValues();
    PC := 1957;
    D.Invoke(D.Target(3),1);
    Exit;
  B1957:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v4)+0)] := 2;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v6);
    PC := 1971;
    D.Invoke(D.Target(3),3);
    Exit;
  B1971:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2020); goto B2020 end else begin D.Step(1976); goto B1976 end;
  B1976:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 2;
    v4 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v4)+8)] := 4;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.ExternalWord(D.Target(3),2);
    D.ResultWord(v7);
    D.SaveValues();
    PC := 2006;
    D.Invoke(D.Target(3),1);
    Exit;
  B2006:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v4)+0)] := 2;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v6);
    PC := 2020;
    D.Invoke(D.Target(3),3);
    Exit;
  B2020:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2028;
    D.Invoke(D.Target(8),6);
    Exit;
  B2028:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2032;
    D.Enter(6,D.Frame^);
    Exit;
  B2032:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(Int64(v3)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(6);
    D.ResultWord(v7);
    PC := 2045;
    D.Invoke(D.Target(6),6);
    Exit;
  B2045:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+8)] := 6;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.ExternalWord(D.Target(3),2);
    D.ResultWord(v4);
    D.SaveValues();
    PC := 2062;
    D.Invoke(D.Target(3),1);
    Exit;
  B2062:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v4)+0)] := 2;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v6);
    PC := 2076;
    D.Invoke(D.Target(3),3);
    Exit;
  B2076:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2080;
    D.Invoke(D.Target(8),17);
    Exit;
  B2080:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2101); goto B2101 end else begin D.Step(2085); goto B2085 end;
  B2085:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2094); goto B2094 end else begin D.Step(2091); goto B2091 end;
  B2091:
    PC := 2094;
    D.Invoke(D.Target(6),10);
    Exit;
  B2094:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(5);
    D.ResultWord(v1);
    PC := 2099;
    D.Invoke(D.Target(6),6);
    Exit;
  B2099:
    begin D.Step(2111); goto B2111 end;
  B2101:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2106;
    D.Invoke(D.Target(6),18);
    Exit;
  B2106:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(5);
    D.ResultWord(v1);
    PC := 2111;
    D.Invoke(D.Target(6),6);
    Exit;
  B2111:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 2);
    if v2=0 then begin D.Step(2152); goto B2152 end else begin D.Step(2116); goto B2116 end;
  B2116:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(2143); goto B2143 end else begin D.Step(2132); goto B2132 end;
  B2132:
    D.ResultWord(11);
    PC := 2136;
    D.Invoke(D.Target(4),1);
    Exit;
  B2136:
    D.ResultWord(194);
    PC := 2141;
    D.Invoke(D.Target(4),1);
    Exit;
  B2141:
    begin D.Step(2152); goto B2152 end;
  B2143:
    D.ResultWord(11);
    PC := 2147;
    D.Invoke(D.Target(4),1);
    Exit;
  B2147:
    D.ResultWord(203);
    PC := 2152;
    D.Invoke(D.Target(4),1);
    Exit;
  B2152:
    PC := 2155;
    D.Invoke(D.Target(6),11);
    Exit;
  B2155:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+8)] := 5;
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B2176, B2198, B2201, B2206, B2207, B2210, B2216, B2220, B2225, B2226, B2229, B2235, B2239, B2244, B2245, B2251, B2252, B2258, B2259, B2265, B2266, B2272, B2273, B2279, B2280, B2286, B2287, B2292, B2293, B2294, B2296, B2299;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2176: goto B2176;
      2198: goto B2198;
      2201: goto B2201;
      2206: goto B2206;
      2207: goto B2207;
      2210: goto B2210;
      2216: goto B2216;
      2220: goto B2220;
      2225: goto B2225;
      2226: goto B2226;
      2229: goto B2229;
      2235: goto B2235;
      2239: goto B2239;
      2244: goto B2244;
      2245: goto B2245;
      2251: goto B2251;
      2252: goto B2252;
      2258: goto B2258;
      2259: goto B2259;
      2265: goto B2265;
      2266: goto B2266;
      2272: goto B2272;
      2273: goto B2273;
      2279: goto B2279;
      2280: goto B2280;
      2286: goto B2286;
      2287: goto B2287;
      2292: goto B2292;
      2293: goto B2293;
      2294: goto B2294;
      2296: goto B2296;
      2299: goto B2299;
    else D.Trap('invalid continuation') end;
  B2176:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+82;
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (45));
    v8 := Ord((v7>=0) and (v7<=16));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(2293); goto B2293 end else begin D.Step(2198); goto B2198 end;
  B2198:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2201:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2206;
    D.Enter(1,D.Frame^);
    Exit;
  B2206:
    D.ReturnFrame();
    Exit;
  B2207:
    PC := 2210;
    D.Invoke(D.Target(3),1);
    Exit;
  B2210:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2216;
    D.Enter(1,D.Frame^);
    Exit;
  B2216:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2220;
    D.Invoke(D.Target(3),3);
    Exit;
  B2220:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2225;
    D.Enter(1,D.Frame^);
    Exit;
  B2225:
    D.ReturnFrame();
    Exit;
  B2226:
    PC := 2229;
    D.Invoke(D.Target(3),1);
    Exit;
  B2229:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2235;
    D.Enter(1,D.Frame^);
    Exit;
  B2235:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2239;
    D.Invoke(D.Target(3),3);
    Exit;
  B2239:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2244;
    D.Enter(1,D.Frame^);
    Exit;
  B2244:
    D.ReturnFrame();
    Exit;
  B2245:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2251;
    D.Enter(20,D.Frame^);
    Exit;
  B2251:
    D.ReturnFrame();
    Exit;
  B2252:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2258;
    D.Enter(20,D.Frame^);
    Exit;
  B2258:
    D.ReturnFrame();
    Exit;
  B2259:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2265;
    D.Enter(20,D.Frame^);
    Exit;
  B2265:
    D.ReturnFrame();
    Exit;
  B2266:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2272;
    D.Enter(20,D.Frame^);
    Exit;
  B2272:
    D.ReturnFrame();
    Exit;
  B2273:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2279;
    D.Enter(20,D.Frame^);
    Exit;
  B2279:
    D.ReturnFrame();
    Exit;
  B2280:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2286;
    D.Enter(20,D.Frame^);
    Exit;
  B2286:
    D.ReturnFrame();
    Exit;
  B2287:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2292;
    D.Enter(21,D.Frame^);
    Exit;
  B2292:
    D.ReturnFrame();
    Exit;
  B2293:
    v1 := D.Argument();
    begin D.Step(2294); goto B2294 end;
  B2294:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2296;
    D.Enter(7,D.Frame^);
    Exit;
  B2296:
    PC := 2299;
    D.Invoke(D.Target(6),15);
    Exit;
  B2299:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+8)] := 5;
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2320, B2336, B2341, B2346, B2349, B2350, B2354, B2360, B2367, B2383, B2389, B2393, B2401, B2404, B2409, B2418, B2419, B2424, B2433, B2434, B2439, B2448, B2453, B2462, B2467, B2476, B2480, B2481, B2482, B2485, B2486, B2490, B2497, B2501, B2505, B2508, B2514, B2521, B2524, B2534, B2537, B2573, B2574, B2575, B2584;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2320: goto B2320;
      2336: goto B2336;
      2341: goto B2341;
      2346: goto B2346;
      2349: goto B2349;
      2350: goto B2350;
      2354: goto B2354;
      2360: goto B2360;
      2367: goto B2367;
      2383: goto B2383;
      2389: goto B2389;
      2393: goto B2393;
      2401: goto B2401;
      2404: goto B2404;
      2409: goto B2409;
      2418: goto B2418;
      2419: goto B2419;
      2424: goto B2424;
      2433: goto B2433;
      2434: goto B2434;
      2439: goto B2439;
      2448: goto B2448;
      2453: goto B2453;
      2462: goto B2462;
      2467: goto B2467;
      2476: goto B2476;
      2480: goto B2480;
      2481: goto B2481;
      2482: goto B2482;
      2485: goto B2485;
      2486: goto B2486;
      2490: goto B2490;
      2497: goto B2497;
      2501: goto B2501;
      2505: goto B2505;
      2508: goto B2508;
      2514: goto B2514;
      2521: goto B2521;
      2524: goto B2524;
      2534: goto B2534;
      2537: goto B2537;
      2573: goto B2573;
      2574: goto B2574;
      2575: goto B2575;
      2584: goto B2584;
    else D.Trap('invalid continuation') end;
  B2320:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+99;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Pool()+104;
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2336;
    D.Enter(2,D.Frame^);
    Exit;
  B2336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2341;
    D.Invoke(D.Target(5),15);
    Exit;
  B2341:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2574); goto B2574 end else begin D.Step(2346); goto B2346 end;
  B2346:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2349:
    D.ReturnFrame();
    Exit;
  B2350:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2354;
    D.Enter(3,D.Frame^);
    Exit;
  B2354:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2360;
    D.Invoke(D.Target(6),18);
    Exit;
  B2360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(1);
    PC := 2367;
    D.Invoke(D.Target(6),1);
    Exit;
  B2367:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(2389); goto B2389 end else begin D.Step(2383); goto B2383 end;
  B2383:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(2393); goto B2393 end;
  B2389:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(2393); goto B2393 end;
  B2393:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2481); goto B2481 end else begin D.Step(2401); goto B2401 end;
  B2401:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2404:
    D.ResultWord(246);
    PC := 2409;
    D.Invoke(D.Target(4),1);
    Exit;
  B2409:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 2418;
    D.Invoke(D.Target(4),1);
    Exit;
  B2418:
    D.ReturnFrame();
    Exit;
  B2419:
    D.ResultWord(247);
    PC := 2424;
    D.Invoke(D.Target(4),1);
    Exit;
  B2424:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 2433;
    D.Invoke(D.Target(4),1);
    Exit;
  B2433:
    D.ReturnFrame();
    Exit;
  B2434:
    D.ResultWord(247);
    PC := 2439;
    D.Invoke(D.Target(4),1);
    Exit;
  B2439:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 2448;
    D.Invoke(D.Target(4),1);
    Exit;
  B2448:
    D.ResultWord(247);
    PC := 2453;
    D.Invoke(D.Target(4),1);
    Exit;
  B2453:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 2462;
    D.Invoke(D.Target(4),1);
    Exit;
  B2462:
    D.ResultWord(131);
    PC := 2467;
    D.Invoke(D.Target(4),1);
    Exit;
  B2467:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 2476;
    D.Invoke(D.Target(4),1);
    Exit;
  B2476:
    D.ResultWord(0);
    PC := 2480;
    D.Invoke(D.Target(4),1);
    Exit;
  B2480:
    D.ReturnFrame();
    Exit;
  B2481:
    v1 := D.Argument();
    begin D.Step(2482); goto B2482 end;
  B2482:
    D.Trap('TRAP 69');
    Exit;
  B2485:
    D.ReturnFrame();
    Exit;
  B2486:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2490;
    D.Enter(3,D.Frame^);
    Exit;
  B2490:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2497;
    D.Invoke(D.Target(7),1);
    Exit;
  B2497:
    D.ResultWord(1);
    PC := 2501;
    D.Invoke(D.Target(7),3);
    Exit;
  B2501:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B2505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2508;
    D.Enter(3,D.Frame^);
    Exit;
  B2508:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2514;
    D.Invoke(D.Target(6),18);
    Exit;
  B2514:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2521;
    D.Invoke(D.Target(8),5);
    Exit;
  B2521:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2524;
    D.Enter(6,D.Frame^);
    Exit;
  B2524:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2534;
    D.Invoke(D.Target(8),6);
    Exit;
  B2534:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2537;
    D.Enter(6,D.Frame^);
    Exit;
  B2537:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>31) then D.Trap('range');
    D.Store(v6);
    v7 := LongInt(Int64(v6) - (0));
    v8 := Ord(v7 >= 0);
    v9 := LongInt(RorDWord(Cardinal(v8),1 and 31));
    v10 := SarLongInt(v9,v7 and 31);
    v11 := D.Take();
    v12 := LongInt(Int64(31) - (v11));
    v13 := LongInt(RorDWord(Cardinal(v10),v12 and 31));
    D.Words[D.Check(Int64(v5)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+0)] := 0;
    v15 := D.Words[D.Global(4)];
    D.ResultWord(4);
    D.ResultWord(v15);
    PC := 2573;
    D.Invoke(D.Target(6),6);
    Exit;
  B2573:
    D.ReturnFrame();
    Exit;
  B2574:
    v1 := D.Argument();
    begin D.Step(2575); goto B2575 end;
  B2575:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2584;
    D.Enter(4,D.Frame^);
    Exit;
  B2584:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2585, B2599, B2603, B2604, B2610, B2615, B2618, B2624, B2629, B2633, B2639, B2644, B2648, B2654, B2656, B2666, B2672, B2676, B2680, B2683, B2686, B2687, B2691, B2694, B2699, B2705, B2709, B2715, B2719, B2720, B2729;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2585: goto B2585;
      2599: goto B2599;
      2603: goto B2603;
      2604: goto B2604;
      2610: goto B2610;
      2615: goto B2615;
      2618: goto B2618;
      2624: goto B2624;
      2629: goto B2629;
      2633: goto B2633;
      2639: goto B2639;
      2644: goto B2644;
      2648: goto B2648;
      2654: goto B2654;
      2656: goto B2656;
      2666: goto B2666;
      2672: goto B2672;
      2676: goto B2676;
      2680: goto B2680;
      2683: goto B2683;
      2686: goto B2686;
      2687: goto B2687;
      2691: goto B2691;
      2694: goto B2694;
      2699: goto B2699;
      2705: goto B2705;
      2709: goto B2709;
      2715: goto B2715;
      2719: goto B2719;
      2720: goto B2720;
      2729: goto B2729;
    else D.Trap('invalid continuation') end;
  B2585:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+108;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(2604); goto B2604 end else begin D.Step(2599); goto B2599 end;
  B2599:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2603;
    D.Enter(22,D.Frame^);
    Exit;
  B2603:
    D.ReturnFrame();
    Exit;
  B2604:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2610;
    D.Invoke(D.Target(5),15);
    Exit;
  B2610:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2719); goto B2719 end else begin D.Step(2615); goto B2615 end;
  B2615:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2618:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2624;
    D.Enter(9,D.Frame^);
    Exit;
  B2624:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2629;
    D.Invoke(D.Target(6),6);
    Exit;
  B2629:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2633:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2639;
    D.Enter(9,D.Frame^);
    Exit;
  B2639:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2644;
    D.Invoke(D.Target(6),6);
    Exit;
  B2644:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2648:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2654;
    D.Invoke(D.Target(5),15);
    Exit;
  B2654:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2666); goto B2666 end else begin D.Step(2656); goto B2656 end;
  B2656:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2666;
    D.Enter(4,D.Frame^);
    Exit;
  B2666:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2672;
    D.Enter(9,D.Frame^);
    Exit;
  B2672:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2676;
    D.Invoke(D.Target(6),23);
    Exit;
  B2676:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2680:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2683;
    D.Enter(7,D.Frame^);
    Exit;
  B2683:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2686;
    D.Enter(7,D.Frame^);
    Exit;
  B2686:
    PC := 2687;
    D.Enter(10,D.Frame^);
    Exit;
  B2687:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2691:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2694;
    D.Enter(3,D.Frame^);
    Exit;
  B2694:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2699;
    D.Enter(2,D.Frame^);
    Exit;
  B2699:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2705;
    D.Invoke(D.Target(7),1);
    Exit;
  B2705:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2709;
    D.Enter(2,D.Frame^);
    Exit;
  B2709:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2715;
    D.Invoke(D.Target(7),1);
    Exit;
  B2715:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B2719:
    v1 := D.Argument();
    begin D.Step(2720); goto B2720 end;
  B2720:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2729;
    D.Enter(4,D.Frame^);
    Exit;
  B2729:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2730, B2753, B2758, B2761, B2767, B2772, B2776, B2782, B2787, B2791, B2797, B2799, B2809, B2815, B2819, B2823, B2829, B2834, B2838, B2841, B2845, B2849, B2854, B2858, B2866, B2869, B2878, B2886, B2895, B2899, B2902, B2907, B2911, B2917, B2923, B2925, B2931, B2937, B2939, B2945, B2951, B2955, B2956, B2965;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2730: goto B2730;
      2753: goto B2753;
      2758: goto B2758;
      2761: goto B2761;
      2767: goto B2767;
      2772: goto B2772;
      2776: goto B2776;
      2782: goto B2782;
      2787: goto B2787;
      2791: goto B2791;
      2797: goto B2797;
      2799: goto B2799;
      2809: goto B2809;
      2815: goto B2815;
      2819: goto B2819;
      2823: goto B2823;
      2829: goto B2829;
      2834: goto B2834;
      2838: goto B2838;
      2841: goto B2841;
      2845: goto B2845;
      2849: goto B2849;
      2854: goto B2854;
      2858: goto B2858;
      2866: goto B2866;
      2869: goto B2869;
      2878: goto B2878;
      2886: goto B2886;
      2895: goto B2895;
      2899: goto B2899;
      2902: goto B2902;
      2907: goto B2907;
      2911: goto B2911;
      2917: goto B2917;
      2923: goto B2923;
      2925: goto B2925;
      2931: goto B2931;
      2937: goto B2937;
      2939: goto B2939;
      2945: goto B2945;
      2951: goto B2951;
      2955: goto B2955;
      2956: goto B2956;
      2965: goto B2965;
    else D.Trap('invalid continuation') end;
  B2730:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+116;
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v7);
    PC := 2753;
    D.Invoke(D.Target(5),15);
    Exit;
  B2753:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2955); goto B2955 end else begin D.Step(2758); goto B2758 end;
  B2758:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2761:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2767;
    D.Enter(8,D.Frame^);
    Exit;
  B2767:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 2772;
    D.Invoke(D.Target(6),6);
    Exit;
  B2772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2776:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2782;
    D.Enter(8,D.Frame^);
    Exit;
  B2782:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 2787;
    D.Invoke(D.Target(6),6);
    Exit;
  B2787:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2791:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2797;
    D.Invoke(D.Target(5),15);
    Exit;
  B2797:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2809); goto B2809 end else begin D.Step(2799); goto B2799 end;
  B2799:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2809;
    D.Enter(4,D.Frame^);
    Exit;
  B2809:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2815;
    D.Enter(9,D.Frame^);
    Exit;
  B2815:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2819;
    D.Invoke(D.Target(6),22);
    Exit;
  B2819:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2823:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2829;
    D.Enter(8,D.Frame^);
    Exit;
  B2829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(3);
    D.ResultWord(v1);
    PC := 2834;
    D.Invoke(D.Target(6),6);
    Exit;
  B2834:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2838:
    PC := 2841;
    D.Invoke(D.Target(3),1);
    Exit;
  B2841:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 2845;
    D.Invoke(D.Target(3),1);
    Exit;
  B2845:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 2849;
    D.Invoke(D.Target(3),1);
    Exit;
  B2849:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2854;
    D.Enter(1,D.Frame^);
    Exit;
  B2854:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2858;
    D.Invoke(D.Target(3),3);
    Exit;
  B2858:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2866;
    D.Invoke(D.Target(6),18);
    Exit;
  B2866:
    PC := 2869;
    D.Invoke(D.Target(6),11);
    Exit;
  B2869:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 2878;
    D.Invoke(D.Target(3),3);
    Exit;
  B2878:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2886;
    D.Invoke(D.Target(6),18);
    Exit;
  B2886:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 2895;
    D.Invoke(D.Target(3),3);
    Exit;
  B2895:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2899:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2902;
    D.Enter(3,D.Frame^);
    Exit;
  B2902:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2907;
    D.Enter(2,D.Frame^);
    Exit;
  B2907:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2911;
    D.Enter(2,D.Frame^);
    Exit;
  B2911:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2925); goto B2925 end else begin D.Step(2917); goto B2917 end;
  B2917:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2923;
    D.Invoke(D.Target(7),1);
    Exit;
  B2923:
    begin D.Step(2951); goto B2951 end;
  B2925:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2939); goto B2939 end else begin D.Step(2931); goto B2931 end;
  B2931:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2937;
    D.Invoke(D.Target(7),1);
    Exit;
  B2937:
    begin D.Step(2951); goto B2951 end;
  B2939:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2945;
    D.Invoke(D.Target(7),1);
    Exit;
  B2945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2951;
    D.Invoke(D.Target(7),1);
    Exit;
  B2951:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B2955:
    v1 := D.Argument();
    begin D.Step(2956); goto B2956 end;
  B2956:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2965;
    D.Enter(4,D.Frame^);
    Exit;
  B2965:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2966, B2983, B2986, B2994, B2996, B3000, B3016, B3021, B3026, B3028, B3033, B3038;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2966: goto B2966;
      2983: goto B2983;
      2986: goto B2986;
      2994: goto B2994;
      2996: goto B2996;
      3000: goto B3000;
      3016: goto B3016;
      3021: goto B3021;
      3026: goto B3026;
      3028: goto B3028;
      3033: goto B3033;
      3038: goto B3038;
    else D.Trap('invalid continuation') end;
  B2966:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := Ord(v5 = 4);
    if v6=0 then begin D.Step(2996); goto B2996 end else begin D.Step(2983); goto B2983 end;
  B2983:
    PC := 2986;
    D.Invoke(D.Target(6),13);
    Exit;
  B2986:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+124;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 2994;
    D.Invoke(D.Target(9),1);
    Exit;
  B2994:
    begin D.Step(3038); goto B3038 end;
  B2996:
    D.ResultWord(2);
    PC := 3000;
    D.Invoke(D.Target(6),1);
    Exit;
  B3000:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(3028); goto B3028 end else begin D.Step(3016); goto B3016 end;
  B3016:
    D.ResultWord(247);
    PC := 3021;
    D.Invoke(D.Target(4),1);
    Exit;
  B3021:
    D.ResultWord(225);
    PC := 3026;
    D.Invoke(D.Target(4),1);
    Exit;
  B3026:
    begin D.Step(3038); goto B3038 end;
  B3028:
    D.ResultWord(246);
    PC := 3033;
    D.Invoke(D.Target(4),1);
    Exit;
  B3033:
    D.ResultWord(225);
    PC := 3038;
    D.Invoke(D.Target(4),1);
    Exit;
  B3038:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3056, B3078, B3083, B3086, B3092, B3098, B3102, B3108, B3124, B3128, B3132, B3138, B3143, B3147, B3150, B3154, B3158, B3163, B3167, B3175, B3178, B3187, B3195, B3204, B3208, B3211, B3216, B3220, B3226, B3232, B3234, B3240, B3246, B3248, B3254, B3260, B3264, B3274;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3056: goto B3056;
      3078: goto B3078;
      3083: goto B3083;
      3086: goto B3086;
      3092: goto B3092;
      3098: goto B3098;
      3102: goto B3102;
      3108: goto B3108;
      3124: goto B3124;
      3128: goto B3128;
      3132: goto B3132;
      3138: goto B3138;
      3143: goto B3143;
      3147: goto B3147;
      3150: goto B3150;
      3154: goto B3154;
      3158: goto B3158;
      3163: goto B3163;
      3167: goto B3167;
      3175: goto B3175;
      3178: goto B3178;
      3187: goto B3187;
      3195: goto B3195;
      3204: goto B3204;
      3208: goto B3208;
      3211: goto B3211;
      3216: goto B3216;
      3220: goto B3220;
      3226: goto B3226;
      3232: goto B3232;
      3234: goto B3234;
      3240: goto B3240;
      3246: goto B3246;
      3248: goto B3248;
      3254: goto B3254;
      3260: goto B3260;
      3264: goto B3264;
      3274: goto B3274;
    else D.Trap('invalid continuation') end;
  B3056:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+126;
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 3078;
    D.Invoke(D.Target(5),15);
    Exit;
  B3078:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3264); goto B3264 end else begin D.Step(3083); goto B3083 end;
  B3083:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3086:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3092;
    D.Enter(8,D.Frame^);
    Exit;
  B3092:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3098;
    D.Invoke(D.Target(6),25);
    Exit;
  B3098:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3102:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3108;
    D.Enter(8,D.Frame^);
    Exit;
  B3108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3124;
    D.Invoke(D.Target(6),18);
    Exit;
  B3124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3128;
    D.Enter(25,D.Frame^);
    Exit;
  B3128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3132:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3138;
    D.Enter(8,D.Frame^);
    Exit;
  B3138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(5);
    D.ResultWord(v1);
    PC := 3143;
    D.Invoke(D.Target(6),6);
    Exit;
  B3143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3147:
    PC := 3150;
    D.Invoke(D.Target(3),1);
    Exit;
  B3150:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 3154;
    D.Invoke(D.Target(3),1);
    Exit;
  B3154:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 3158;
    D.Invoke(D.Target(3),1);
    Exit;
  B3158:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3163;
    D.Enter(1,D.Frame^);
    Exit;
  B3163:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3167;
    D.Invoke(D.Target(3),3);
    Exit;
  B3167:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3175;
    D.Invoke(D.Target(6),18);
    Exit;
  B3175:
    PC := 3178;
    D.Invoke(D.Target(6),11);
    Exit;
  B3178:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 3187;
    D.Invoke(D.Target(3),3);
    Exit;
  B3187:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3195;
    D.Invoke(D.Target(6),18);
    Exit;
  B3195:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 3204;
    D.Invoke(D.Target(3),3);
    Exit;
  B3204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3208:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3211;
    D.Enter(3,D.Frame^);
    Exit;
  B3211:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3216;
    D.Enter(2,D.Frame^);
    Exit;
  B3216:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3220;
    D.Enter(2,D.Frame^);
    Exit;
  B3220:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3234); goto B3234 end else begin D.Step(3226); goto B3226 end;
  B3226:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3232;
    D.Invoke(D.Target(7),1);
    Exit;
  B3232:
    begin D.Step(3260); goto B3260 end;
  B3234:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3248); goto B3248 end else begin D.Step(3240); goto B3240 end;
  B3240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3246;
    D.Invoke(D.Target(7),1);
    Exit;
  B3246:
    begin D.Step(3260); goto B3260 end;
  B3248:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3254;
    D.Invoke(D.Target(7),1);
    Exit;
  B3254:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3260;
    D.Invoke(D.Target(7),1);
    Exit;
  B3260:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B3264:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3274;
    D.Enter(4,D.Frame^);
    Exit;
  B3274:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3275, B3292, B3295, B3303, B3305, B3309, B3325, B3330, B3346, B3351, B3356, B3361, B3363, B3368, B3373, B3378;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3275: goto B3275;
      3292: goto B3292;
      3295: goto B3295;
      3303: goto B3303;
      3305: goto B3305;
      3309: goto B3309;
      3325: goto B3325;
      3330: goto B3330;
      3346: goto B3346;
      3351: goto B3351;
      3356: goto B3356;
      3361: goto B3361;
      3363: goto B3363;
      3368: goto B3368;
      3373: goto B3373;
      3378: goto B3378;
    else D.Trap('invalid continuation') end;
  B3275:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := Ord(v5 = 4);
    if v6=0 then begin D.Step(3305); goto B3305 end else begin D.Step(3292); goto B3292 end;
  B3292:
    PC := 3295;
    D.Invoke(D.Target(6),13);
    Exit;
  B3295:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+131;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 3303;
    D.Invoke(D.Target(9),1);
    Exit;
  B3303:
    begin D.Step(3378); goto B3378 end;
  B3305:
    D.ResultWord(2);
    PC := 3309;
    D.Invoke(D.Target(6),1);
    Exit;
  B3309:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3330); goto B3330 end else begin D.Step(3325); goto B3325 end;
  B3325:
    D.ResultWord(145);
    PC := 3330;
    D.Invoke(D.Target(4),1);
    Exit;
  B3330:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(3363); goto B3363 end else begin D.Step(3346); goto B3346 end;
  B3346:
    D.ResultWord(153);
    PC := 3351;
    D.Invoke(D.Target(4),1);
    Exit;
  B3351:
    D.ResultWord(247);
    PC := 3356;
    D.Invoke(D.Target(4),1);
    Exit;
  B3356:
    D.ResultWord(249);
    PC := 3361;
    D.Invoke(D.Target(4),1);
    Exit;
  B3361:
    begin D.Step(3378); goto B3378 end;
  B3363:
    D.ResultWord(152);
    PC := 3368;
    D.Invoke(D.Target(4),1);
    Exit;
  B3368:
    D.ResultWord(246);
    PC := 3373;
    D.Invoke(D.Target(4),1);
    Exit;
  B3373:
    D.ResultWord(249);
    PC := 3378;
    D.Invoke(D.Target(4),1);
    Exit;
  B3378:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3396, B3413, B3416, B3424, B3426, B3430, B3446, B3451, B3467, B3472, B3476, B3481, B3486, B3488, B3493, B3497, B3502, B3507;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3396: goto B3396;
      3413: goto B3413;
      3416: goto B3416;
      3424: goto B3424;
      3426: goto B3426;
      3430: goto B3430;
      3446: goto B3446;
      3451: goto B3451;
      3467: goto B3467;
      3472: goto B3472;
      3476: goto B3476;
      3481: goto B3481;
      3486: goto B3486;
      3488: goto B3488;
      3493: goto B3493;
      3497: goto B3497;
      3502: goto B3502;
      3507: goto B3507;
    else D.Trap('invalid continuation') end;
  B3396:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := Ord(v5 = 4);
    if v6=0 then begin D.Step(3426); goto B3426 end else begin D.Step(3413); goto B3413 end;
  B3413:
    PC := 3416;
    D.Invoke(D.Target(6),13);
    Exit;
  B3416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+133;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 3424;
    D.Invoke(D.Target(9),1);
    Exit;
  B3424:
    begin D.Step(3507); goto B3507 end;
  B3426:
    D.ResultWord(2);
    PC := 3430;
    D.Invoke(D.Target(6),1);
    Exit;
  B3430:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3451); goto B3451 end else begin D.Step(3446); goto B3446 end;
  B3446:
    D.ResultWord(145);
    PC := 3451;
    D.Invoke(D.Target(4),1);
    Exit;
  B3451:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(3488); goto B3488 end else begin D.Step(3467); goto B3467 end;
  B3467:
    D.ResultWord(186);
    PC := 3472;
    D.Invoke(D.Target(4),1);
    Exit;
  B3472:
    D.ResultWord(0);
    PC := 3476;
    D.Invoke(D.Target(4),2);
    Exit;
  B3476:
    D.ResultWord(247);
    PC := 3481;
    D.Invoke(D.Target(4),1);
    Exit;
  B3481:
    D.ResultWord(241);
    PC := 3486;
    D.Invoke(D.Target(4),1);
    Exit;
  B3486:
    begin D.Step(3507); goto B3507 end;
  B3488:
    D.ResultWord(180);
    PC := 3493;
    D.Invoke(D.Target(4),1);
    Exit;
  B3493:
    D.ResultWord(0);
    PC := 3497;
    D.Invoke(D.Target(4),1);
    Exit;
  B3497:
    D.ResultWord(246);
    PC := 3502;
    D.Invoke(D.Target(4),1);
    Exit;
  B3502:
    D.ResultWord(241);
    PC := 3507;
    D.Invoke(D.Target(4),1);
    Exit;
  B3507:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B3525, B3538, B3543, B3546, B3552, B3568, B3572, B3576, B3582, B3598, B3602, B3606, B3612, B3617, B3621, B3624, B3629, B3635, B3639, B3645, B3649, B3650, B3659;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3525: goto B3525;
      3538: goto B3538;
      3543: goto B3543;
      3546: goto B3546;
      3552: goto B3552;
      3568: goto B3568;
      3572: goto B3572;
      3576: goto B3576;
      3582: goto B3582;
      3598: goto B3598;
      3602: goto B3602;
      3606: goto B3606;
      3612: goto B3612;
      3617: goto B3617;
      3621: goto B3621;
      3624: goto B3624;
      3629: goto B3629;
      3635: goto B3635;
      3639: goto B3639;
      3645: goto B3645;
      3649: goto B3649;
      3650: goto B3650;
      3659: goto B3659;
    else D.Trap('invalid continuation') end;
  B3525:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+135;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 3538;
    D.Invoke(D.Target(5),15);
    Exit;
  B3538:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3649); goto B3649 end else begin D.Step(3543); goto B3543 end;
  B3543:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3546:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3552;
    D.Enter(9,D.Frame^);
    Exit;
  B3552:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3568;
    D.Invoke(D.Target(6),18);
    Exit;
  B3568:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3572;
    D.Enter(27,D.Frame^);
    Exit;
  B3572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3576:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3582;
    D.Enter(9,D.Frame^);
    Exit;
  B3582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3598;
    D.Invoke(D.Target(6),18);
    Exit;
  B3598:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3602;
    D.Enter(28,D.Frame^);
    Exit;
  B3602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3606:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3612;
    D.Enter(8,D.Frame^);
    Exit;
  B3612:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 3617;
    D.Invoke(D.Target(6),6);
    Exit;
  B3617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3621:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3624;
    D.Enter(3,D.Frame^);
    Exit;
  B3624:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3629;
    D.Enter(2,D.Frame^);
    Exit;
  B3629:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3635;
    D.Invoke(D.Target(7),1);
    Exit;
  B3635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3639;
    D.Enter(2,D.Frame^);
    Exit;
  B3639:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3645;
    D.Invoke(D.Target(7),1);
    Exit;
  B3645:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B3649:
    v1 := D.Argument();
    begin D.Step(3650); goto B3650 end;
  B3650:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3659;
    D.Enter(4,D.Frame^);
    Exit;
  B3659:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3660, B3673, B3678, B3681, B3687, B3693, B3697, B3703, B3719, B3723, B3727, B3737;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3660: goto B3660;
      3673: goto B3673;
      3678: goto B3678;
      3681: goto B3681;
      3687: goto B3687;
      3693: goto B3693;
      3697: goto B3697;
      3703: goto B3703;
      3719: goto B3719;
      3723: goto B3723;
      3727: goto B3727;
      3737: goto B3737;
    else D.Trap('invalid continuation') end;
  B3660:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+140;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 3673;
    D.Invoke(D.Target(5),15);
    Exit;
  B3673:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3727); goto B3727 end else begin D.Step(3678); goto B3678 end;
  B3678:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3681:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3687;
    D.Enter(9,D.Frame^);
    Exit;
  B3687:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3693;
    D.Invoke(D.Target(6),26);
    Exit;
  B3693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3703;
    D.Enter(9,D.Frame^);
    Exit;
  B3703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3719;
    D.Invoke(D.Target(6),18);
    Exit;
  B3719:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3723;
    D.Enter(28,D.Frame^);
    Exit;
  B3723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3727:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3737;
    D.Enter(4,D.Frame^);
    Exit;
  B3737:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3738, B3755, B3758, B3766, B3768, B3772, B3788, B3793, B3809, B3814, B3819, B3824, B3829, B3834, B3836, B3841, B3846, B3851, B3856, B3861;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3738: goto B3738;
      3755: goto B3755;
      3758: goto B3758;
      3766: goto B3766;
      3768: goto B3768;
      3772: goto B3772;
      3788: goto B3788;
      3793: goto B3793;
      3809: goto B3809;
      3814: goto B3814;
      3819: goto B3819;
      3824: goto B3824;
      3829: goto B3829;
      3834: goto B3834;
      3836: goto B3836;
      3841: goto B3841;
      3846: goto B3846;
      3851: goto B3851;
      3856: goto B3856;
      3861: goto B3861;
    else D.Trap('invalid continuation') end;
  B3738:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := Ord(v5 = 4);
    if v6=0 then begin D.Step(3768); goto B3768 end else begin D.Step(3755); goto B3755 end;
  B3755:
    PC := 3758;
    D.Invoke(D.Target(6),13);
    Exit;
  B3758:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+142;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 3766;
    D.Invoke(D.Target(9),1);
    Exit;
  B3766:
    begin D.Step(3861); goto B3861 end;
  B3768:
    D.ResultWord(2);
    PC := 3772;
    D.Invoke(D.Target(6),1);
    Exit;
  B3772:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3793); goto B3793 end else begin D.Step(3788); goto B3788 end;
  B3788:
    D.ResultWord(145);
    PC := 3793;
    D.Invoke(D.Target(4),1);
    Exit;
  B3793:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(3836); goto B3836 end else begin D.Step(3809); goto B3809 end;
  B3809:
    D.ResultWord(153);
    PC := 3814;
    D.Invoke(D.Target(4),1);
    Exit;
  B3814:
    D.ResultWord(247);
    PC := 3819;
    D.Invoke(D.Target(4),1);
    Exit;
  B3819:
    D.ResultWord(249);
    PC := 3824;
    D.Invoke(D.Target(4),1);
    Exit;
  B3824:
    D.ResultWord(139);
    PC := 3829;
    D.Invoke(D.Target(4),1);
    Exit;
  B3829:
    D.ResultWord(194);
    PC := 3834;
    D.Invoke(D.Target(4),1);
    Exit;
  B3834:
    begin D.Step(3861); goto B3861 end;
  B3836:
    D.ResultWord(152);
    PC := 3841;
    D.Invoke(D.Target(4),1);
    Exit;
  B3841:
    D.ResultWord(246);
    PC := 3846;
    D.Invoke(D.Target(4),1);
    Exit;
  B3846:
    D.ResultWord(249);
    PC := 3851;
    D.Invoke(D.Target(4),1);
    Exit;
  B3851:
    D.ResultWord(138);
    PC := 3856;
    D.Invoke(D.Target(4),1);
    Exit;
  B3856:
    D.ResultWord(196);
    PC := 3861;
    D.Invoke(D.Target(4),1);
    Exit;
  B3861:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3879, B3895, B3900, B3902, B3906, B3917, B3950, B3954, B3957, B3973, B3992, B3995, B4003, B4005, B4013, B4015, B4023, B4025, B4026, B4029;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3879: goto B3879;
      3895: goto B3895;
      3900: goto B3900;
      3902: goto B3902;
      3906: goto B3906;
      3917: goto B3917;
      3950: goto B3950;
      3954: goto B3954;
      3957: goto B3957;
      3973: goto B3973;
      3992: goto B3992;
      3995: goto B3995;
      4003: goto B4003;
      4005: goto B4005;
      4013: goto B4013;
      4015: goto B4015;
      4023: goto B4023;
      4025: goto B4025;
      4026: goto B4026;
      4029: goto B4029;
    else D.Trap('invalid continuation') end;
  B3879:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+150;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord((Cardinal(v5)<32) and Odd(Cardinal(776) shr (v5 and 31)));
    if v6=0 then begin D.Step(3954); goto B3954 end else begin D.Step(3895); goto B3895 end;
  B3895:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3900;
    D.Enter(5,D.Frame^);
    Exit;
  B3900:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3954); goto B3954 end else begin D.Step(3902); goto B3902 end;
  B3902:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3917); goto B3917 end else begin D.Step(3906); goto B3906 end;
  B3906:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B3917:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Store(v3);
    v4 := LongInt(Int64(v3) - (0));
    v5 := Ord(v4 >= 0);
    v6 := LongInt(RorDWord(Cardinal(v5),1 and 31));
    v7 := SarLongInt(v6,v4 and 31);
    v8 := D.Take();
    v9 := LongInt(Int64(31) - (v8));
    v10 := LongInt(RorDWord(Cardinal(v7),v9 and 31));
    D.Words[D.Check(Int64(v1)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+0)] := 3;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(5);
    D.ResultWord(v12);
    PC := 3950;
    D.Invoke(D.Target(6),6);
    Exit;
  B3950:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3954:
    PC := 3957;
    D.Invoke(D.Target(6),13);
    Exit;
  B3957:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3973;
    D.Invoke(D.Target(6),24);
    Exit;
  B3973:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(4025); goto B4025 end else begin D.Step(3992); goto B3992 end;
  B3992:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3995:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+144;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 4003;
    D.Invoke(D.Target(9),1);
    Exit;
  B4003:
    begin D.Step(4029); goto B4029 end;
  B4005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+146;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 4013;
    D.Invoke(D.Target(9),1);
    Exit;
  B4013:
    begin D.Step(4029); goto B4029 end;
  B4015:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+148;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 4023;
    D.Invoke(D.Target(9),1);
    Exit;
  B4023:
    begin D.Step(4029); goto B4029 end;
  B4025:
    v1 := D.Argument();
    begin D.Step(4026); goto B4026 end;
  B4026:
    D.Trap('TRAP 69');
    Exit;
  B4029:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 1;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B4046, B4063, B4066, B4074, B4076, B4080, B4096, B4101, B4117, B4122, B4126, B4131, B4136, B4141, B4146, B4148, B4153, B4157, B4162, B4167, B4172, B4177;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4046: goto B4046;
      4063: goto B4063;
      4066: goto B4066;
      4074: goto B4074;
      4076: goto B4076;
      4080: goto B4080;
      4096: goto B4096;
      4101: goto B4101;
      4117: goto B4117;
      4122: goto B4122;
      4126: goto B4126;
      4131: goto B4131;
      4136: goto B4136;
      4141: goto B4141;
      4146: goto B4146;
      4148: goto B4148;
      4153: goto B4153;
      4157: goto B4157;
      4162: goto B4162;
      4167: goto B4167;
      4172: goto B4172;
      4177: goto B4177;
    else D.Trap('invalid continuation') end;
  B4046:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := Ord(v5 = 4);
    if v6=0 then begin D.Step(4076); goto B4076 end else begin D.Step(4063); goto B4063 end;
  B4063:
    PC := 4066;
    D.Invoke(D.Target(6),13);
    Exit;
  B4066:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+154;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 4074;
    D.Invoke(D.Target(9),1);
    Exit;
  B4074:
    begin D.Step(4177); goto B4177 end;
  B4076:
    D.ResultWord(2);
    PC := 4080;
    D.Invoke(D.Target(6),1);
    Exit;
  B4080:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(4101); goto B4101 end else begin D.Step(4096); goto B4096 end;
  B4096:
    D.ResultWord(145);
    PC := 4101;
    D.Invoke(D.Target(4),1);
    Exit;
  B4101:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(4148); goto B4148 end else begin D.Step(4117); goto B4117 end;
  B4117:
    D.ResultWord(186);
    PC := 4122;
    D.Invoke(D.Target(4),1);
    Exit;
  B4122:
    D.ResultWord(0);
    PC := 4126;
    D.Invoke(D.Target(4),2);
    Exit;
  B4126:
    D.ResultWord(247);
    PC := 4131;
    D.Invoke(D.Target(4),1);
    Exit;
  B4131:
    D.ResultWord(241);
    PC := 4136;
    D.Invoke(D.Target(4),1);
    Exit;
  B4136:
    D.ResultWord(139);
    PC := 4141;
    D.Invoke(D.Target(4),1);
    Exit;
  B4141:
    D.ResultWord(194);
    PC := 4146;
    D.Invoke(D.Target(4),1);
    Exit;
  B4146:
    begin D.Step(4177); goto B4177 end;
  B4148:
    D.ResultWord(180);
    PC := 4153;
    D.Invoke(D.Target(4),1);
    Exit;
  B4153:
    D.ResultWord(0);
    PC := 4157;
    D.Invoke(D.Target(4),1);
    Exit;
  B4157:
    D.ResultWord(246);
    PC := 4162;
    D.Invoke(D.Target(4),1);
    Exit;
  B4162:
    D.ResultWord(241);
    PC := 4167;
    D.Invoke(D.Target(4),1);
    Exit;
  B4167:
    D.ResultWord(138);
    PC := 4172;
    D.Invoke(D.Target(4),1);
    Exit;
  B4172:
    D.ResultWord(196);
    PC := 4177;
    D.Invoke(D.Target(4),1);
    Exit;
  B4177:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B4195, B4208, B4213, B4216, B4222, B4238, B4242, B4246, B4252, B4268, B4272, B4276, B4286;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4195: goto B4195;
      4208: goto B4208;
      4213: goto B4213;
      4216: goto B4216;
      4222: goto B4222;
      4238: goto B4238;
      4242: goto B4242;
      4246: goto B4246;
      4252: goto B4252;
      4268: goto B4268;
      4272: goto B4272;
      4276: goto B4276;
      4286: goto B4286;
    else D.Trap('invalid continuation') end;
  B4195:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+156;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 4208;
    D.Invoke(D.Target(5),15);
    Exit;
  B4208:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4276); goto B4276 end else begin D.Step(4213); goto B4213 end;
  B4213:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4216:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4222;
    D.Enter(9,D.Frame^);
    Exit;
  B4222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4238;
    D.Invoke(D.Target(6),18);
    Exit;
  B4238:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 4242;
    D.Enter(31,D.Frame^);
    Exit;
  B4242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4252;
    D.Enter(9,D.Frame^);
    Exit;
  B4252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4268;
    D.Invoke(D.Target(6),18);
    Exit;
  B4268:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 4272;
    D.Enter(33,D.Frame^);
    Exit;
  B4272:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4276:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4286;
    D.Enter(4,D.Frame^);
    Exit;
  B4286:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B4287, B4300, B4305, B4308, B4314, B4319, B4320, B4326, B4342, B4346, B4350, B4360;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4287: goto B4287;
      4300: goto B4300;
      4305: goto B4305;
      4308: goto B4308;
      4314: goto B4314;
      4319: goto B4319;
      4320: goto B4320;
      4326: goto B4326;
      4342: goto B4342;
      4346: goto B4346;
      4350: goto B4350;
      4360: goto B4360;
    else D.Trap('invalid continuation') end;
  B4287:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+158;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 4300;
    D.Invoke(D.Target(5),15);
    Exit;
  B4300:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4350); goto B4350 end else begin D.Step(4305); goto B4305 end;
  B4305:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4308:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4314;
    D.Enter(9,D.Frame^);
    Exit;
  B4314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4319;
    D.Enter(32,D.Frame^);
    Exit;
  B4319:
    D.ReturnFrame();
    Exit;
  B4320:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4326;
    D.Enter(9,D.Frame^);
    Exit;
  B4326:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4342;
    D.Invoke(D.Target(6),18);
    Exit;
  B4342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 4346;
    D.Enter(33,D.Frame^);
    Exit;
  B4346:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4350:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4360;
    D.Enter(4,D.Frame^);
    Exit;
  B4360:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B4361, B4372, B4380, B4390, B4395, B4407;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4361: goto B4361;
      4372: goto B4372;
      4380: goto B4380;
      4390: goto B4390;
      4395: goto B4395;
      4407: goto B4407;
    else D.Trap('invalid continuation') end;
  B4361:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4372;
    D.Invoke(D.Target(8),11);
    Exit;
  B4372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(4390); goto B4390 end else begin D.Step(4380); goto B4380 end;
  B4380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B4390:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4395;
    D.Invoke(D.Target(6),18);
    Exit;
  B4395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := 8;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Global(4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4407;
    D.Invoke(D.Target(6),25);
    Exit;
  B4407:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B4408, B4422, B4429, B4435, B4444, B4449, B4460, B4466, B4469, B4479, B4480, B4486, B4492, B4499, B4505, B4515, B4516, B4521, B4536, B4543, B4553;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4408: goto B4408;
      4422: goto B4422;
      4429: goto B4429;
      4435: goto B4435;
      4444: goto B4444;
      4449: goto B4449;
      4460: goto B4460;
      4466: goto B4466;
      4469: goto B4469;
      4479: goto B4479;
      4480: goto B4480;
      4486: goto B4486;
      4492: goto B4492;
      4499: goto B4499;
      4505: goto B4505;
      4515: goto B4515;
      4516: goto B4516;
      4521: goto B4521;
      4536: goto B4536;
      4543: goto B4543;
      4553: goto B4553;
    else D.Trap('invalid continuation') end;
  B4408:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4422;
    D.Enter(2,D.Frame^);
    Exit;
  B4422:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4429;
    D.Invoke(D.Target(8),11);
    Exit;
  B4429:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4435;
    D.Invoke(D.Target(5),15);
    Exit;
  B4435:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4444;
    D.Invoke(D.Target(8),11);
    Exit;
  B4444:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4449;
    D.Invoke(D.Target(5),15);
    Exit;
  B4449:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(776) shr (v3 and 31)));
    if v4=0 then begin D.ResultWord(0); begin D.Step(4466); goto B4466 end end else begin D.Step(4460); goto B4460 end;
  B4460:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    D.ResultWord(v3);
    begin D.Step(4466); goto B4466 end;
  B4466:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4480); goto B4480 end else begin D.Step(4469); goto B4469 end;
  B4469:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+160;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4479;
    D.Enter(4,D.Frame^);
    Exit;
  B4479:
    D.ReturnFrame();
    Exit;
  B4480:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(143) shr (v1 and 31)));
    if v2=0 then begin D.Step(4536); goto B4536 end else begin D.Step(4486); goto B4486 end;
  B4486:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(143) shr (v1 and 31)));
    if v2=0 then begin D.Step(4536); goto B4536 end else begin D.Step(4492); goto B4492 end;
  B4492:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(4516); goto B4516 end else begin D.Step(4499); goto B4499 end;
  B4499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4505;
    D.Invoke(D.Target(6),18);
    Exit;
  B4505:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v4=0);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4515;
    D.Invoke(D.Target(6),17);
    Exit;
  B4515:
    D.ReturnFrame();
    Exit;
  B4516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4553); goto B4553 end else begin D.Step(4521); goto B4521 end;
  B4521:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v1)+(v3))] := v5;
    D.ReturnFrame();
    Exit;
  B4536:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(4553); goto B4553 end else begin D.Step(4543); goto B4543 end;
  B4543:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+166;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4553;
    D.Enter(4,D.Frame^);
    Exit;
  B4553:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B4554, B4568, B4575, B4581, B4589, B4595, B4598, B4608, B4609, B4616, B4626;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4554: goto B4554;
      4568: goto B4568;
      4575: goto B4575;
      4581: goto B4581;
      4589: goto B4589;
      4595: goto B4595;
      4598: goto B4598;
      4608: goto B4608;
      4609: goto B4609;
      4616: goto B4616;
      4626: goto B4626;
    else D.Trap('invalid continuation') end;
  B4554:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4568;
    D.Enter(2,D.Frame^);
    Exit;
  B4568:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4575;
    D.Invoke(D.Target(8),11);
    Exit;
  B4575:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4581;
    D.Invoke(D.Target(8),11);
    Exit;
  B4581:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.ResultWord(0); begin D.Step(4595); goto B4595 end end else begin D.Step(4589); goto B4589 end;
  B4589:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    D.ResultWord(v3);
    begin D.Step(4595); goto B4595 end;
  B4595:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4609); goto B4609 end else begin D.Step(4598); goto B4598 end;
  B4598:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+172;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4608;
    D.Enter(4,D.Frame^);
    Exit;
  B4608:
    D.ReturnFrame();
    Exit;
  B4609:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(4626); goto B4626 end else begin D.Step(4616); goto B4616 end;
  B4616:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+178;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4626;
    D.Enter(4,D.Frame^);
    Exit;
  B4626:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B4627, B4635, B4654, B4663, B4666, B4671, B4674, B4678, B4683, B4685, B4690, B4698, B4707, B4712, B4715, B4719, B4724, B4726, B4731, B4735, B4737, B4742, B4746, B4751, B4753, B4758, B4766, B4773, B4777, B4782, B4784, B4789, B4793, B4814, B4818;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4627: goto B4627;
      4635: goto B4635;
      4654: goto B4654;
      4663: goto B4663;
      4666: goto B4666;
      4671: goto B4671;
      4674: goto B4674;
      4678: goto B4678;
      4683: goto B4683;
      4685: goto B4685;
      4690: goto B4690;
      4698: goto B4698;
      4707: goto B4707;
      4712: goto B4712;
      4715: goto B4715;
      4719: goto B4719;
      4724: goto B4724;
      4726: goto B4726;
      4731: goto B4731;
      4735: goto B4735;
      4737: goto B4737;
      4742: goto B4742;
      4746: goto B4746;
      4751: goto B4751;
      4753: goto B4753;
      4758: goto B4758;
      4766: goto B4766;
      4773: goto B4773;
      4777: goto B4777;
      4782: goto B4782;
      4784: goto B4784;
      4789: goto B4789;
      4793: goto B4793;
      4814: goto B4814;
      4818: goto B4818;
    else D.Trap('invalid continuation') end;
  B4627:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4635;
    D.Enter(2,D.Frame^);
    Exit;
  B4635:
    v1 := D.ExternalWord(D.Target(5),19);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*10);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 4654;
    D.Invoke(D.Target(6),18);
    Exit;
  B4654:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(4737); goto B4737 end else begin D.Step(4663); goto B4663 end;
  B4663:
    PC := 4666;
    D.Invoke(D.Target(6),12);
    Exit;
  B4666:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 4671;
    D.Invoke(D.Target(6),6);
    Exit;
  B4671:
    PC := 4674;
    D.Invoke(D.Target(6),11);
    Exit;
  B4674:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(4685); goto B4685 end else begin D.Step(4678); goto B4678 end;
  B4678:
    D.ResultWord(124);
    PC := 4683;
    D.Invoke(D.Target(4),1);
    Exit;
  B4683:
    begin D.Step(4690); goto B4690 end;
  B4685:
    D.ResultWord(114);
    PC := 4690;
    D.Invoke(D.Target(4),1);
    Exit;
  B4690:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(0);
    PC := 4698;
    D.Invoke(D.Target(4),1);
    Exit;
  B4698:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    PC := 4707;
    D.Invoke(D.Target(6),12);
    Exit;
  B4707:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 4712;
    D.Invoke(D.Target(6),6);
    Exit;
  B4712:
    PC := 4715;
    D.Invoke(D.Target(6),11);
    Exit;
  B4715:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(4726); goto B4726 end else begin D.Step(4719); goto B4719 end;
  B4719:
    D.ResultWord(124);
    PC := 4724;
    D.Invoke(D.Target(4),1);
    Exit;
  B4724:
    begin D.Step(4731); goto B4731 end;
  B4726:
    D.ResultWord(114);
    PC := 4731;
    D.Invoke(D.Target(4),1);
    Exit;
  B4731:
    D.ResultWord(2);
    PC := 4735;
    D.Invoke(D.Target(4),1);
    Exit;
  B4735:
    begin D.Step(4793); goto B4793 end;
  B4737:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 4742;
    D.Invoke(D.Target(6),6);
    Exit;
  B4742:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(4753); goto B4753 end else begin D.Step(4746); goto B4746 end;
  B4746:
    D.ResultWord(124);
    PC := 4751;
    D.Invoke(D.Target(4),1);
    Exit;
  B4751:
    begin D.Step(4758); goto B4758 end;
  B4753:
    D.ResultWord(114);
    PC := 4758;
    D.Invoke(D.Target(4),1);
    Exit;
  B4758:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(0);
    PC := 4766;
    D.Invoke(D.Target(4),1);
    Exit;
  B4766:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 4773;
    D.Invoke(D.Target(6),6);
    Exit;
  B4773:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(4784); goto B4784 end else begin D.Step(4777); goto B4777 end;
  B4777:
    D.ResultWord(126);
    PC := 4782;
    D.Invoke(D.Target(4),1);
    Exit;
  B4782:
    begin D.Step(4789); goto B4789 end;
  B4784:
    D.ResultWord(118);
    PC := 4789;
    D.Invoke(D.Target(4),1);
    Exit;
  B4789:
    D.ResultWord(2);
    PC := 4793;
    D.Invoke(D.Target(4),1);
    Exit;
  B4793:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(4),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.ExternalWord(D.Target(4),4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    D.ResultWord(205);
    PC := 4814;
    D.Invoke(D.Target(4),1);
    Exit;
  B4814:
    D.ResultWord(4);
    PC := 4818;
    D.Invoke(D.Target(4),1);
    Exit;
  B4818:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B4819, B4827, B4832, B4835, B4843, B4848, B4852, B4859, B4867;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4819: goto B4819;
      4827: goto B4827;
      4832: goto B4832;
      4835: goto B4835;
      4843: goto B4843;
      4848: goto B4848;
      4852: goto B4852;
      4859: goto B4859;
      4867: goto B4867;
    else D.Trap('invalid continuation') end;
  B4819:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4827;
    D.Enter(2,D.Frame^);
    Exit;
  B4827:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4832;
    D.Invoke(D.Target(6),18);
    Exit;
  B4832:
    PC := 4835;
    D.Invoke(D.Target(6),15);
    Exit;
  B4835:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4843;
    D.Invoke(D.Target(6),18);
    Exit;
  B4843:
    D.ResultWord(116);
    PC := 4848;
    D.Invoke(D.Target(4),1);
    Exit;
  B4848:
    D.ResultWord(0);
    PC := 4852;
    D.Invoke(D.Target(4),1);
    Exit;
  B4852:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 4859;
    D.Invoke(D.Target(6),11);
    Exit;
  B4859:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4867;
    D.Invoke(D.Target(6),18);
    Exit;
  B4867:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.ExternalWord(D.Target(4),3);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(4),4);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4887, B4900, B4904, B4908, B4914, B4918, B4926, B4929, B4938, B4946, B4955;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4887: goto B4887;
      4900: goto B4900;
      4904: goto B4904;
      4908: goto B4908;
      4914: goto B4914;
      4918: goto B4918;
      4926: goto B4926;
      4929: goto B4929;
      4938: goto B4938;
      4946: goto B4946;
      4955: goto B4955;
    else D.Trap('invalid continuation') end;
  B4887:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 4900;
    D.Invoke(D.Target(3),1);
    Exit;
  B4900:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 4904;
    D.Invoke(D.Target(3),1);
    Exit;
  B4904:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 4908;
    D.Invoke(D.Target(3),1);
    Exit;
  B4908:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4914;
    D.Enter(21,D.Frame^);
    Exit;
  B4914:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4918;
    D.Invoke(D.Target(3),3);
    Exit;
  B4918:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4926;
    D.Invoke(D.Target(6),18);
    Exit;
  B4926:
    PC := 4929;
    D.Invoke(D.Target(6),11);
    Exit;
  B4929:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 4938;
    D.Invoke(D.Target(3),3);
    Exit;
  B4938:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4946;
    D.Invoke(D.Target(6),18);
    Exit;
  B4946:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 4955;
    D.Invoke(D.Target(3),3);
    Exit;
  B4955:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4959, B4975, B4980, B4985, B4988, B4989, B4993, B4999, B5006, B5022, B5028, B5032, B5040, B5043, B5048, B5059, B5064, B5068, B5073, B5082, B5083, B5088, B5099, B5104, B5108, B5113, B5122, B5123, B5128, B5139, B5144, B5148, B5153, B5162, B5167, B5176, B5181, B5190, B5194, B5195, B5196, B5199, B5200, B5203, B5210, B5214, B5218, B5219, B5228;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4959: goto B4959;
      4975: goto B4975;
      4980: goto B4980;
      4985: goto B4985;
      4988: goto B4988;
      4989: goto B4989;
      4993: goto B4993;
      4999: goto B4999;
      5006: goto B5006;
      5022: goto B5022;
      5028: goto B5028;
      5032: goto B5032;
      5040: goto B5040;
      5043: goto B5043;
      5048: goto B5048;
      5059: goto B5059;
      5064: goto B5064;
      5068: goto B5068;
      5073: goto B5073;
      5082: goto B5082;
      5083: goto B5083;
      5088: goto B5088;
      5099: goto B5099;
      5104: goto B5104;
      5108: goto B5108;
      5113: goto B5113;
      5122: goto B5122;
      5123: goto B5123;
      5128: goto B5128;
      5139: goto B5139;
      5144: goto B5144;
      5148: goto B5148;
      5153: goto B5153;
      5162: goto B5162;
      5167: goto B5167;
      5176: goto B5176;
      5181: goto B5181;
      5190: goto B5190;
      5194: goto B5194;
      5195: goto B5195;
      5196: goto B5196;
      5199: goto B5199;
      5200: goto B5200;
      5203: goto B5203;
      5210: goto B5210;
      5214: goto B5214;
      5218: goto B5218;
      5219: goto B5219;
      5228: goto B5228;
    else D.Trap('invalid continuation') end;
  B4959:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+184;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Pool()+189;
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4975;
    D.Enter(2,D.Frame^);
    Exit;
  B4975:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4980;
    D.Invoke(D.Target(5),15);
    Exit;
  B4980:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(5218); goto B5218 end else begin D.Step(4985); goto B4985 end;
  B4985:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4988:
    D.ReturnFrame();
    Exit;
  B4989:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4993;
    D.Enter(3,D.Frame^);
    Exit;
  B4993:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4999;
    D.Invoke(D.Target(6),18);
    Exit;
  B4999:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(1);
    PC := 5006;
    D.Invoke(D.Target(6),1);
    Exit;
  B5006:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5028); goto B5028 end else begin D.Step(5022); goto B5022 end;
  B5022:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(5032); goto B5032 end;
  B5028:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(5032); goto B5032 end;
  B5032:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5195); goto B5195 end else begin D.Step(5040); goto B5040 end;
  B5040:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5043:
    D.ResultWord(34);
    PC := 5048;
    D.Invoke(D.Target(4),1);
    Exit;
  B5048:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 5059;
    D.Invoke(D.Target(4),1);
    Exit;
  B5059:
    D.ResultWord(121);
    PC := 5064;
    D.Invoke(D.Target(4),1);
    Exit;
  B5064:
    D.ResultWord(2);
    PC := 5068;
    D.Invoke(D.Target(4),1);
    Exit;
  B5068:
    D.ResultWord(246);
    PC := 5073;
    D.Invoke(D.Target(4),1);
    Exit;
  B5073:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5082;
    D.Invoke(D.Target(4),1);
    Exit;
  B5082:
    D.ReturnFrame();
    Exit;
  B5083:
    D.ResultWord(35);
    PC := 5088;
    D.Invoke(D.Target(4),1);
    Exit;
  B5088:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 5099;
    D.Invoke(D.Target(4),1);
    Exit;
  B5099:
    D.ResultWord(121);
    PC := 5104;
    D.Invoke(D.Target(4),1);
    Exit;
  B5104:
    D.ResultWord(2);
    PC := 5108;
    D.Invoke(D.Target(4),1);
    Exit;
  B5108:
    D.ResultWord(247);
    PC := 5113;
    D.Invoke(D.Target(4),1);
    Exit;
  B5113:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5122;
    D.Invoke(D.Target(4),1);
    Exit;
  B5122:
    D.ReturnFrame();
    Exit;
  B5123:
    D.ResultWord(35);
    PC := 5128;
    D.Invoke(D.Target(4),1);
    Exit;
  B5128:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 5139;
    D.Invoke(D.Target(4),1);
    Exit;
  B5139:
    D.ResultWord(121);
    PC := 5144;
    D.Invoke(D.Target(4),1);
    Exit;
  B5144:
    D.ResultWord(7);
    PC := 5148;
    D.Invoke(D.Target(4),1);
    Exit;
  B5148:
    D.ResultWord(247);
    PC := 5153;
    D.Invoke(D.Target(4),1);
    Exit;
  B5153:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5162;
    D.Invoke(D.Target(4),1);
    Exit;
  B5162:
    D.ResultWord(247);
    PC := 5167;
    D.Invoke(D.Target(4),1);
    Exit;
  B5167:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5176;
    D.Invoke(D.Target(4),1);
    Exit;
  B5176:
    D.ResultWord(131);
    PC := 5181;
    D.Invoke(D.Target(4),1);
    Exit;
  B5181:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5190;
    D.Invoke(D.Target(4),1);
    Exit;
  B5190:
    D.ResultWord(0);
    PC := 5194;
    D.Invoke(D.Target(4),1);
    Exit;
  B5194:
    D.ReturnFrame();
    Exit;
  B5195:
    v1 := D.Argument();
    begin D.Step(5196); goto B5196 end;
  B5196:
    D.Trap('TRAP 69');
    Exit;
  B5199:
    D.ReturnFrame();
    Exit;
  B5200:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5203;
    D.Enter(3,D.Frame^);
    Exit;
  B5203:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5210;
    D.Invoke(D.Target(7),1);
    Exit;
  B5210:
    D.ResultWord(0);
    PC := 5214;
    D.Invoke(D.Target(7),3);
    Exit;
  B5214:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B5218:
    v1 := D.Argument();
    begin D.Step(5219); goto B5219 end;
  B5219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5228;
    D.Enter(4,D.Frame^);
    Exit;
  B5228:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B5229, B5243, B5248, B5251, B5254, B5259, B5263, B5266, B5271, B5275, B5278, B5283, B5287, B5290, B5295, B5299, B5303, B5304, B5308, B5309, B5315, B5316, B5322, B5323, B5327;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5229: goto B5229;
      5243: goto B5243;
      5248: goto B5248;
      5251: goto B5251;
      5254: goto B5254;
      5259: goto B5259;
      5263: goto B5263;
      5266: goto B5266;
      5271: goto B5271;
      5275: goto B5275;
      5278: goto B5278;
      5283: goto B5283;
      5287: goto B5287;
      5290: goto B5290;
      5295: goto B5295;
      5299: goto B5299;
      5303: goto B5303;
      5304: goto B5304;
      5308: goto B5308;
      5309: goto B5309;
      5315: goto B5315;
      5316: goto B5316;
      5322: goto B5322;
      5323: goto B5323;
      5327: goto B5327;
    else D.Trap('invalid continuation') end;
  B5229:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+193;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 5243;
    D.Invoke(D.Target(5),15);
    Exit;
  B5243:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(5323); goto B5323 end else begin D.Step(5248); goto B5248 end;
  B5248:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5251:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5254;
    D.Enter(7,D.Frame^);
    Exit;
  B5254:
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 5259;
    D.Invoke(D.Target(6),17);
    Exit;
  B5259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5263:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5266;
    D.Enter(7,D.Frame^);
    Exit;
  B5266:
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 5271;
    D.Invoke(D.Target(6),17);
    Exit;
  B5271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5275:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5278;
    D.Enter(7,D.Frame^);
    Exit;
  B5278:
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 5283;
    D.Invoke(D.Target(6),17);
    Exit;
  B5283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5287:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5290;
    D.Enter(7,D.Frame^);
    Exit;
  B5290:
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 5295;
    D.Invoke(D.Target(6),17);
    Exit;
  B5295:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5299:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5303;
    D.Enter(2,D.Frame^);
    Exit;
  B5303:
    D.ReturnFrame();
    Exit;
  B5304:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5308;
    D.Enter(2,D.Frame^);
    Exit;
  B5308:
    D.ReturnFrame();
    Exit;
  B5309:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5315;
    D.Invoke(D.Target(8),13);
    Exit;
  B5315:
    D.ReturnFrame();
    Exit;
  B5316:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5322;
    D.Invoke(D.Target(8),13);
    Exit;
  B5322:
    D.ReturnFrame();
    Exit;
  B5323:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B5327:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B5328, B5337, B5342, B5347, B5353, B5357, B5365, B5368, B5373, B5384, B5391, B5407, B5412, B5414, B5419, B5424, B5431, B5437, B5453, B5459, B5463, B5475, B5480, B5489, B5494, B5503, B5508, B5517, B5521, B5530, B5534, B5539, B5543, B5559, B5567, B5573, B5582, B5585, B5590, B5599, B5604, B5613, B5618, B5623, B5627, B5632, B5641, B5646, B5655, B5660, B5669, B5673, B5678, B5687, B5692, B5697, B5703, B5706, B5710, B5726, B5731, B5736, B5741, B5743, B5748, B5751, B5756, B5758, B5763, B5780;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5328: goto B5328;
      5337: goto B5337;
      5342: goto B5342;
      5347: goto B5347;
      5353: goto B5353;
      5357: goto B5357;
      5365: goto B5365;
      5368: goto B5368;
      5373: goto B5373;
      5384: goto B5384;
      5391: goto B5391;
      5407: goto B5407;
      5412: goto B5412;
      5414: goto B5414;
      5419: goto B5419;
      5424: goto B5424;
      5431: goto B5431;
      5437: goto B5437;
      5453: goto B5453;
      5459: goto B5459;
      5463: goto B5463;
      5475: goto B5475;
      5480: goto B5480;
      5489: goto B5489;
      5494: goto B5494;
      5503: goto B5503;
      5508: goto B5508;
      5517: goto B5517;
      5521: goto B5521;
      5530: goto B5530;
      5534: goto B5534;
      5539: goto B5539;
      5543: goto B5543;
      5559: goto B5559;
      5567: goto B5567;
      5573: goto B5573;
      5582: goto B5582;
      5585: goto B5585;
      5590: goto B5590;
      5599: goto B5599;
      5604: goto B5604;
      5613: goto B5613;
      5618: goto B5618;
      5623: goto B5623;
      5627: goto B5627;
      5632: goto B5632;
      5641: goto B5641;
      5646: goto B5646;
      5655: goto B5655;
      5660: goto B5660;
      5669: goto B5669;
      5673: goto B5673;
      5678: goto B5678;
      5687: goto B5687;
      5692: goto B5692;
      5697: goto B5697;
      5703: goto B5703;
      5706: goto B5706;
      5710: goto B5710;
      5726: goto B5726;
      5731: goto B5731;
      5736: goto B5736;
      5741: goto B5741;
      5743: goto B5743;
      5748: goto B5748;
      5751: goto B5751;
      5756: goto B5756;
      5758: goto B5758;
      5763: goto B5763;
      5780: goto B5780;
    else D.Trap('invalid continuation') end;
  B5328:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 5337;
    D.Enter(3,D.Frame^);
    Exit;
  B5337:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5342;
    D.Enter(2,D.Frame^);
    Exit;
  B5342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5347;
    D.Invoke(D.Target(6),18);
    Exit;
  B5347:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(5703); goto B5703 end else begin D.Step(5353); goto B5353 end;
  B5353:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5357;
    D.Enter(2,D.Frame^);
    Exit;
  B5357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(5534); goto B5534 end else begin D.Step(5365); goto B5365 end;
  B5365:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5373); goto B5373 end else begin D.Step(5368); goto B5368 end;
  B5368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(5373); goto B5373 end;
  B5373:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := v2 and (31);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ResultWord(1);
    PC := 5384;
    D.Invoke(D.Target(6),1);
    Exit;
  B5384:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 16);
    if v3=0 then begin D.Step(5431); goto B5431 end else begin D.Step(5391); goto B5391 end;
  B5391:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5414); goto B5414 end else begin D.Step(5407); goto B5407 end;
  B5407:
    D.ResultWord(146);
    PC := 5412;
    D.Invoke(D.Target(4),1);
    Exit;
  B5412:
    begin D.Step(5424); goto B5424 end;
  B5414:
    D.ResultWord(135);
    PC := 5419;
    D.Invoke(D.Target(4),1);
    Exit;
  B5419:
    D.ResultWord(203);
    PC := 5424;
    D.Invoke(D.Target(4),1);
    Exit;
  B5424:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (16));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(5431); goto B5431 end;
  B5431:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 3);
    if v3=0 then begin D.Step(5534); goto B5534 end else begin D.Step(5437); goto B5437 end;
  B5437:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5459); goto B5459 end else begin D.Step(5453); goto B5453 end;
  B5453:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(5463); goto B5463 end;
  B5459:
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(5463); goto B5463 end;
  B5463:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5530); goto B5530 end else begin D.Step(5475); goto B5475 end;
  B5475:
    D.ResultWord(209);
    PC := 5480;
    D.Invoke(D.Target(4),1);
    Exit;
  B5480:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 5489;
    D.Invoke(D.Target(4),1);
    Exit;
  B5489:
    D.ResultWord(209);
    PC := 5494;
    D.Invoke(D.Target(4),1);
    Exit;
  B5494:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 5503;
    D.Invoke(D.Target(4),1);
    Exit;
  B5503:
    D.ResultWord(128);
    PC := 5508;
    D.Invoke(D.Target(4),1);
    Exit;
  B5508:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 5517;
    D.Invoke(D.Target(4),1);
    Exit;
  B5517:
    D.ResultWord(0);
    PC := 5521;
    D.Invoke(D.Target(4),1);
    Exit;
  B5521:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5475); goto B5475 end else begin D.Step(5530); goto B5530 end;
  B5530:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5534:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5539;
    D.Invoke(D.Target(6),18);
    Exit;
  B5539:
    D.ResultWord(2);
    PC := 5543;
    D.Invoke(D.Target(6),1);
    Exit;
  B5543:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5567); goto B5567 end else begin D.Step(5559); goto B5559 end;
  B5559:
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 3;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(5573); goto B5573 end;
  B5567:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 2;
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(5573); goto B5573 end;
  B5573:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5627); goto B5627 end else begin D.Step(5582); goto B5582 end;
  B5582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5599); goto B5599 end else begin D.Step(5585); goto B5585 end;
  B5585:
    D.ResultWord(246);
    PC := 5590;
    D.Invoke(D.Target(4),1);
    Exit;
  B5590:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5599;
    D.Invoke(D.Target(4),1);
    Exit;
  B5599:
    D.ResultWord(128);
    PC := 5604;
    D.Invoke(D.Target(4),1);
    Exit;
  B5604:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 5613;
    D.Invoke(D.Target(4),1);
    Exit;
  B5613:
    D.ResultWord(31);
    PC := 5618;
    D.Invoke(D.Target(4),1);
    Exit;
  B5618:
    D.ResultWord(116);
    PC := 5623;
    D.Invoke(D.Target(4),1);
    Exit;
  B5623:
    D.ResultWord(11);
    PC := 5627;
    D.Invoke(D.Target(4),1);
    Exit;
  B5627:
    D.ResultWord(209);
    PC := 5632;
    D.Invoke(D.Target(4),1);
    Exit;
  B5632:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 5641;
    D.Invoke(D.Target(4),1);
    Exit;
  B5641:
    D.ResultWord(209);
    PC := 5646;
    D.Invoke(D.Target(4),1);
    Exit;
  B5646:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 5655;
    D.Invoke(D.Target(4),1);
    Exit;
  B5655:
    D.ResultWord(128);
    PC := 5660;
    D.Invoke(D.Target(4),1);
    Exit;
  B5660:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 5669;
    D.Invoke(D.Target(4),1);
    Exit;
  B5669:
    D.ResultWord(0);
    PC := 5673;
    D.Invoke(D.Target(4),1);
    Exit;
  B5673:
    D.ResultWord(254);
    PC := 5678;
    D.Invoke(D.Target(4),1);
    Exit;
  B5678:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := LongInt(Int64(v2) + (8));
    D.ResultWord(v3);
    PC := 5687;
    D.Invoke(D.Target(4),1);
    Exit;
  B5687:
    D.ResultWord(117);
    PC := 5692;
    D.Invoke(D.Target(4),1);
    Exit;
  B5692:
    v1 := -(11);
    D.ResultWord(v1);
    PC := 5697;
    D.Invoke(D.Target(4),1);
    Exit;
  B5697:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(5780); goto B5780 end;
  B5703:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5706;
    D.Enter(7,D.Frame^);
    Exit;
  B5706:
    D.ResultWord(2);
    PC := 5710;
    D.Invoke(D.Target(6),1);
    Exit;
  B5710:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5731); goto B5731 end else begin D.Step(5726); goto B5726 end;
  B5726:
    D.ResultWord(145);
    PC := 5731;
    D.Invoke(D.Target(4),1);
    Exit;
  B5731:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(5743); goto B5743 end else begin D.Step(5736); goto B5736 end;
  B5736:
    D.ResultWord(210);
    PC := 5741;
    D.Invoke(D.Target(4),1);
    Exit;
  B5741:
    begin D.Step(5748); goto B5748 end;
  B5743:
    D.ResultWord(211);
    PC := 5748;
    D.Invoke(D.Target(4),1);
    Exit;
  B5748:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5758); goto B5758 end else begin D.Step(5751); goto B5751 end;
  B5751:
    D.ResultWord(200);
    PC := 5756;
    D.Invoke(D.Target(4),1);
    Exit;
  B5756:
    begin D.Step(5763); goto B5763 end;
  B5758:
    D.ResultWord(192);
    PC := 5763;
    D.Invoke(D.Target(4),1);
    Exit;
  B5763:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    begin D.Step(5780); goto B5780 end;
  B5780:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B5784, B5792, B5797, B5808;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5784: goto B5784;
      5792: goto B5792;
      5797: goto B5797;
      5808: goto B5808;
    else D.Trap('invalid continuation') end;
  B5784:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5792;
    D.Enter(2,D.Frame^);
    Exit;
  B5792:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5797;
    D.Invoke(D.Target(6),18);
    Exit;
  B5797:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := 1;
    v3 := D.Words[D.Global(4)];
    D.ResultWord(5);
    D.ResultWord(v3);
    PC := 5808;
    D.Invoke(D.Target(6),6);
    Exit;
  B5808:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B5809, B5817, B5822, B5834;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5809: goto B5809;
      5817: goto B5817;
      5822: goto B5822;
      5834: goto B5834;
    else D.Trap('invalid continuation') end;
  B5809:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5817;
    D.Enter(2,D.Frame^);
    Exit;
  B5817:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5822;
    D.Invoke(D.Target(6),18);
    Exit;
  B5822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := 223;
    v3 := D.Words[D.Global(4)];
    D.ResultWord(5);
    D.ResultWord(v3);
    PC := 5834;
    D.Invoke(D.Target(6),6);
    Exit;
  B5834:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B5835, B5843, B5848, B5854;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5835: goto B5835;
      5843: goto B5843;
      5848: goto B5848;
      5854: goto B5854;
    else D.Trap('invalid continuation') end;
  B5835:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 5843;
    D.Enter(3,D.Frame^);
    Exit;
  B5843:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5848;
    D.Enter(2,D.Frame^);
    Exit;
  B5848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5854;
    D.Invoke(D.Target(7),2);
    Exit;
  B5854:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B5858, B5866, B5871, B5877, B5880, B5886, B5891;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5858: goto B5858;
      5866: goto B5866;
      5871: goto B5871;
      5877: goto B5877;
      5880: goto B5880;
      5886: goto B5886;
      5891: goto B5891;
    else D.Trap('invalid continuation') end;
  B5858:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 5866;
    D.Enter(3,D.Frame^);
    Exit;
  B5866:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5871;
    D.Enter(2,D.Frame^);
    Exit;
  B5871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5877;
    D.Invoke(D.Target(7),1);
    Exit;
  B5877:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5880;
    D.Enter(3,D.Frame^);
    Exit;
  B5880:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5886;
    D.Invoke(D.Target(8),2);
    Exit;
  B5886:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5891;
    D.Invoke(D.Target(7),5);
    Exit;
  B5891:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B5892, B5905, B5915, B5921, B5924, B5934, B5937, B5941, B5945, B5949, B5950, B5954, B5955, B5963, B5967, B5968, B5972, B5973, B5977, B5978, B5982, B5983, B5987, B5988, B5992, B5993, B5998, B5999, B6004, B6005, B6009, B6010, B6014, B6015, B6019, B6020, B6024, B6025, B6029, B6030, B6034, B6035, B6039, B6040, B6044, B6045, B6049, B6050, B6054, B6055, B6060, B6061, B6066, B6067, B6072, B6073, B6078, B6079, B6084, B6085, B6090, B6091, B6097, B6098, B6104, B6105, B6111, B6112, B6118, B6119, B6125, B6126, B6132, B6133, B6139, B6140, B6146, B6147, B6152, B6153, B6154, B6159;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5892: goto B5892;
      5905: goto B5905;
      5915: goto B5915;
      5921: goto B5921;
      5924: goto B5924;
      5934: goto B5934;
      5937: goto B5937;
      5941: goto B5941;
      5945: goto B5945;
      5949: goto B5949;
      5950: goto B5950;
      5954: goto B5954;
      5955: goto B5955;
      5963: goto B5963;
      5967: goto B5967;
      5968: goto B5968;
      5972: goto B5972;
      5973: goto B5973;
      5977: goto B5977;
      5978: goto B5978;
      5982: goto B5982;
      5983: goto B5983;
      5987: goto B5987;
      5988: goto B5988;
      5992: goto B5992;
      5993: goto B5993;
      5998: goto B5998;
      5999: goto B5999;
      6004: goto B6004;
      6005: goto B6005;
      6009: goto B6009;
      6010: goto B6010;
      6014: goto B6014;
      6015: goto B6015;
      6019: goto B6019;
      6020: goto B6020;
      6024: goto B6024;
      6025: goto B6025;
      6029: goto B6029;
      6030: goto B6030;
      6034: goto B6034;
      6035: goto B6035;
      6039: goto B6039;
      6040: goto B6040;
      6044: goto B6044;
      6045: goto B6045;
      6049: goto B6049;
      6050: goto B6050;
      6054: goto B6054;
      6055: goto B6055;
      6060: goto B6060;
      6061: goto B6061;
      6066: goto B6066;
      6067: goto B6067;
      6072: goto B6072;
      6073: goto B6073;
      6078: goto B6078;
      6079: goto B6079;
      6084: goto B6084;
      6085: goto B6085;
      6090: goto B6090;
      6091: goto B6091;
      6097: goto B6097;
      6098: goto B6098;
      6104: goto B6104;
      6105: goto B6105;
      6111: goto B6111;
      6112: goto B6112;
      6118: goto B6118;
      6119: goto B6119;
      6125: goto B6125;
      6126: goto B6126;
      6132: goto B6132;
      6133: goto B6133;
      6139: goto B6139;
      6140: goto B6140;
      6146: goto B6146;
      6147: goto B6147;
      6152: goto B6152;
      6153: goto B6153;
      6154: goto B6154;
      6159: goto B6159;
    else D.Trap('invalid continuation') end;
  B5892:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+201;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(5915); goto B5915 end else begin D.Step(5905); goto B5905 end;
  B5905:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5915;
    D.Enter(4,D.Frame^);
    Exit;
  B5915:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(5924); goto B5924 end else begin D.Step(5921); goto B5921 end;
  B5921:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(3)] := v2;
    begin D.Step(5924); goto B5924 end;
  B5924:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=73));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(6153); goto B6153 end else begin D.Step(5934); goto B5934 end;
  B5934:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5937:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 5941;
    D.IndirectCall();
    Exit;
  B5941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5945:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5949;
    D.Enter(38,D.Frame^);
    Exit;
  B5949:
    D.ReturnFrame();
    Exit;
  B5950:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5954;
    D.Enter(37,D.Frame^);
    Exit;
  B5954:
    D.ReturnFrame();
    Exit;
  B5955:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.ReturnFrame();
    Exit;
  B5963:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5967;
    D.Enter(23,D.Frame^);
    Exit;
  B5967:
    D.ReturnFrame();
    Exit;
  B5968:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5972;
    D.Enter(24,D.Frame^);
    Exit;
  B5972:
    D.ReturnFrame();
    Exit;
  B5973:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5977;
    D.Enter(26,D.Frame^);
    Exit;
  B5977:
    D.ReturnFrame();
    Exit;
  B5978:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5982;
    D.Enter(29,D.Frame^);
    Exit;
  B5982:
    D.ReturnFrame();
    Exit;
  B5983:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5987;
    D.Enter(34,D.Frame^);
    Exit;
  B5987:
    D.ReturnFrame();
    Exit;
  B5988:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5992;
    D.Enter(35,D.Frame^);
    Exit;
  B5992:
    D.ReturnFrame();
    Exit;
  B5993:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5998;
    D.Enter(44,D.Frame^);
    Exit;
  B5998:
    D.ReturnFrame();
    Exit;
  B5999:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 6004;
    D.Enter(44,D.Frame^);
    Exit;
  B6004:
    D.ReturnFrame();
    Exit;
  B6005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6009;
    D.Enter(30,D.Frame^);
    Exit;
  B6009:
    D.ReturnFrame();
    Exit;
  B6010:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6014;
    D.Enter(47,D.Frame^);
    Exit;
  B6014:
    D.ReturnFrame();
    Exit;
  B6015:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6019;
    D.Enter(48,D.Frame^);
    Exit;
  B6019:
    D.ReturnFrame();
    Exit;
  B6020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6024;
    D.Enter(46,D.Frame^);
    Exit;
  B6024:
    D.ReturnFrame();
    Exit;
  B6025:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6029;
    D.Enter(45,D.Frame^);
    Exit;
  B6029:
    D.ReturnFrame();
    Exit;
  B6030:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6034;
    D.Enter(43,D.Frame^);
    Exit;
  B6034:
    D.ReturnFrame();
    Exit;
  B6035:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6039;
    D.Enter(42,D.Frame^);
    Exit;
  B6039:
    D.ReturnFrame();
    Exit;
  B6040:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6044;
    D.Enter(41,D.Frame^);
    Exit;
  B6044:
    D.ReturnFrame();
    Exit;
  B6045:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6049;
    D.Enter(40,D.Frame^);
    Exit;
  B6049:
    D.ReturnFrame();
    Exit;
  B6050:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6054;
    D.Enter(39,D.Frame^);
    Exit;
  B6054:
    D.ReturnFrame();
    Exit;
  B6055:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 6060;
    D.Enter(19,D.Frame^);
    Exit;
  B6060:
    D.ReturnFrame();
    Exit;
  B6061:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 6066;
    D.Enter(19,D.Frame^);
    Exit;
  B6066:
    D.ReturnFrame();
    Exit;
  B6067:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 6072;
    D.Enter(19,D.Frame^);
    Exit;
  B6072:
    D.ReturnFrame();
    Exit;
  B6073:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    PC := 6078;
    D.Enter(19,D.Frame^);
    Exit;
  B6078:
    D.ReturnFrame();
    Exit;
  B6079:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 6084;
    D.Enter(19,D.Frame^);
    Exit;
  B6084:
    D.ReturnFrame();
    Exit;
  B6085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 6090;
    D.Enter(19,D.Frame^);
    Exit;
  B6090:
    D.ReturnFrame();
    Exit;
  B6091:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6097;
    D.Invoke(D.Target(8),13);
    Exit;
  B6097:
    D.ReturnFrame();
    Exit;
  B6098:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6104;
    D.Invoke(D.Target(8),5);
    Exit;
  B6104:
    D.ReturnFrame();
    Exit;
  B6105:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6111;
    D.Invoke(D.Target(8),6);
    Exit;
  B6111:
    D.ReturnFrame();
    Exit;
  B6112:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6118;
    D.Invoke(D.Target(8),7);
    Exit;
  B6118:
    D.ReturnFrame();
    Exit;
  B6119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6125;
    D.Invoke(D.Target(8),8);
    Exit;
  B6125:
    D.ReturnFrame();
    Exit;
  B6126:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6132;
    D.Invoke(D.Target(8),9);
    Exit;
  B6132:
    D.ReturnFrame();
    Exit;
  B6133:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6139;
    D.Invoke(D.Target(8),11);
    Exit;
  B6139:
    D.ReturnFrame();
    Exit;
  B6140:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6146;
    D.Invoke(D.Target(8),11);
    Exit;
  B6146:
    D.ReturnFrame();
    Exit;
  B6147:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6152;
    D.Enter(36,D.Frame^);
    Exit;
  B6152:
    D.ReturnFrame();
    Exit;
  B6153:
    v1 := D.Argument();
    begin D.Step(6154); goto B6154 end;
  B6154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6159;
    D.Invoke(D.Target(8),19);
    Exit;
  B6159:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B6160;
  var v1, v2: LongInt;
  begin
    case PC of
      6160: goto B6160;
    else D.Trap('invalid continuation') end;
  B6160:
    D.Words[D.Global(3)] := 0;
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Token(0,2);
    D.Words[D.ExternalAddress(D.Target(8),2)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    196..233: Routine4;
    236..274: Routine5;
    276..299: Routine6;
    300..314: Routine3;
    317..339: Routine7;
    340..408: Routine8;
    413..480: Routine9;
    481..737: Routine10;
    742..794: Routine11;
    799..924: Routine12;
    925..1135: Routine13;
    1136..1143: Routine14;
    1144..1419: Routine15;
    1420..1545: Routine16;
    1550..1614: Routine17;
    1616..1678: Routine18;
    1679..1723: Routine19;
    1743..1749: Routine20;
    1772..2155: Routine21;
    2176..2299: Routine1;
    2320..2584: Routine22;
    2585..2729: Routine23;
    2730..2965: Routine24;
    2966..3038: Routine25;
    3056..3274: Routine26;
    3275..3378: Routine27;
    3396..3507: Routine28;
    3525..3659: Routine29;
    3660..3737: Routine30;
    3738..3861: Routine31;
    3879..4029: Routine32;
    4046..4177: Routine33;
    4195..4286: Routine34;
    4287..4360: Routine35;
    4361..4407: Routine36;
    4408..4553: Routine37;
    4554..4626: Routine38;
    4627..4818: Routine39;
    4819..4867: Routine40;
    4887..4955: Routine41;
    4959..5228: Routine42;
    5229..5327: Routine43;
    5328..5780: Routine44;
    5784..5808: Routine45;
    5809..5834: Routine46;
    5835..5854: Routine47;
    5858..5891: Routine48;
    5892..6159: Routine2;
    6160..6160: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot5_exeCut;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib/exeCut.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init5(var Image: TCodeModule);
procedure Run5(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init5(var Image: TCodeModule);
  const DataBytes: array[0..1135] of Byte = (
    101,120,101,67,117,116,0,0,0,0,0,0,46,92,110,35,37,115,0,0,98,114,97,99,107,101,116,32,34,125,34,32,
    109,105,115,115,101,100,0,0,110,111,116,32,112,97,114,101,100,32,100,101,108,105,109,105,116,101,114,0,105,108,108,101,
    103,97,108,32,101,120,116,101,110,115,105,111,110,0,0,0,98,97,115,101,32,110,117,109,98,101,114,32,97,98,115,101,
    110,116,32,111,114,32,105,108,108,101,103,97,108,0,0,0,116,111,111,32,108,111,110,103,32,110,97,109,101,0,0,0,
    101,109,112,116,121,32,116,97,115,107,32,110,97,109,101,0,97,98,115,101,110,116,32,111,114,32,105,108,108,101,103,97,
    108,32,34,83,72,69,76,76,34,32,115,116,114,105,110,103,0,0,0,0,0,0,0,0,81,2,0,0,88,2,0,0,
    95,2,0,0,102,2,0,0,109,2,0,0,116,2,0,0,123,2,0,0,167,2,0,0,172,2,0,0,181,2,0,0,
    99,104,97,110,103,101,95,100,105,114,40,34,37,115,34,41,0,0,0,0,114,0,0,0,111,112,101,110,40,34,37,115,
    34,41,0,0,112,117,116,32,67,68,32,110,97,109,101,32,116,111,32,101,110,118,105,114,111,110,109,101,110,116,0,0,
    99,97,110,39,116,32,117,112,100,97,116,101,32,34,37,115,34,32,105,110,32,84,65,83,75,83,0,0,99,97,110,39,
    116,32,99,104,97,110,103,101,32,112,97,116,104,115,58,32,37,115,0,0,99,97,110,39,116,32,99,108,111,115,101,32,
    112,97,116,104,115,32,69,84,67,0,0,0,111,112,101,110,95,109,115,103,40,34,37,115,34,41,0,0,0,0,0,0,
    99,97,110,39,116,32,112,117,116,32,105,110,32,101,110,118,105,114,111,110,109,101,110,116,32,34,37,115,34,0,0,0,
    99,108,111,115,101,40,37,100,41,0,0,0,99,97,110,39,116,32,112,117,116,32,104,105,115,116,111,114,121,0,0,0,
    119,97,105,116,32,105,115,32,98,114,111,107,101,110,0,0,53,8,0,0,141,8,0,0,89,8,0,0,78,8,0,0,
    71,8,0,0,116,97,115,107,95,99,108,111,115,101,40,37,100,41,0,0,225,8,0,0,232,8,0,0,239,8,0,0,
    115,116,111,112,0,0,0,0,107,105,108,108,0,0,0,0,119,97,105,116,0,0,0,0,45,114,111,0,0,0,0,0,
    34,37,115,34,32,91,37,115,93,32,109,111,117,110,116,101,100,32,97,116,32,34,37,115,34,92,110,0,99,97,110,39,
    116,32,109,111,117,110,116,32,34,37,115,34,32,97,116,32,34,37,115,34,0,0,0,0,99,97,110,39,116,32,117,110,
    109,111,117,110,116,32,34,37,115,34,0,0,109,111,117,110,116,0,0,0,117,110,109,111,117,110,116,0,32,37,115,0,
    47,0,0,0,0,0,0,0,99,104,97,110,103,101,95,100,105,114,40,34,37,115,34,41,0,0,0,0,0,0,0,0,
    0,0,0,0,47,37,115,0,60,37,115,46,115,104,32,37,115,0,0,0,46,115,104,0,46,99,111,100,0,0,0,0,
    0,0,0,0,102,105,110,100,40,34,37,115,46,99,111,100,34,41,0,0,37,115,46,115,104,0,0,0,120,0,0,0,
    34,37,115,46,99,111,100,34,32,111,114,32,34,37,115,46,64,34,32,111,114,32,34,37,115,46,115,104,34,0,0,0,
    37,100,0,0,112,117,116,95,101,110,118,40,34,37,115,34,41,0,0,0,112,117,116,95,101,110,118,40,34,37,115,34,
    41,0,0,0,37,100,0,0,112,117,116,95,101,110,118,40,34,37,115,34,41,0,0,0,111,112,101,110,95,98,97,115,
    101,40,37,100,41,0,0,0,99,114,101,97,116,101,40,34,37,115,34,41,0,0,0,0,48,0,0,0,37,100,0,0,
    114,117,110,40,37,100,41,0,0,0,0,0,37,100,0,0,37,100,0,0,46,0,0,0,0,0,0,0,181,21,0,0,
    64,20,0,0,218,2,0,0,247,2,0,0,236,0,0,0,249,0,0,0,4,1,0,0,15,1,0,0,25,1,0,0,
    102,1,0,0,133,1,0,0,168,1,0,0,209,1,0,0,25,2,0,0,58,2,0,0,138,2,0,0,144,2,0,0,
    146,2,0,0,188,2,0,0,202,2,0,0,251,2,0,0,26,4,0,0,156,4,0,0,178,4,0,0,225,4,0,0,
    29,5,0,0,233,5,0,0,173,5,0,0,202,5,0,0,98,6,0,0,232,7,0,0,149,7,0,0,39,9,0,0,
    165,8,0,0,160,10,0,0,149,9,0,0,209,9,0,0,100,10,0,0,142,18,0,0,64,11,0,0,250,10,0,0,
    211,12,0,0,88,13,0,0,160,13,0,0,132,15,0,0,208,13,0,0,63,14,0,0,192,14,0,0,86,16,0,0,
    167,17,0,0,152,17,0,0,39,18,0,0,88,18,0,0,231,18,0,0,228,19,0,0,92,20,0,0,95,20,0,0,
    23,21,0,0,75,21,0,0,3,0,0,0,32,0,0,0);

  begin with Image do begin
    Name := 'exeCut'; Path := Name+'.pas';
    Pool := 223; Procs := 59; Code := Procs;
    Multi := 1; Extra := 32;
    Globals := 27; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 48;
    Imports[2].Target := 56;
    Imports[3].Target := 6;
    Imports[4].Target := 39;
    Imports[5].Target := 59;
    Imports[6].Target := 42;
    Imports[7].Target := 46;
    Imports[8].Target := 38;
    Imports[9].Target := 34;
    Imports[10].Target := 36;
  end end;

procedure Run5(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B236, B242, B248;
  var v1, v2: LongInt;
  begin
    case PC of
      236: goto B236;
      242: goto B242;
      248: goto B248;
    else D.Trap('invalid continuation') end;
  B236:
    v1 := D.ExternalWord(D.Target(11),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(248); goto B248 end else begin D.Step(242); goto B242 end;
  B242:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(11),3);
    D.Words[D.Global(4)] := v1;
    begin D.Step(248); goto B248 end;
  B248:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B249, B258, B259;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      249: goto B249;
      258: goto B258;
      259: goto B259;
    else D.Trap('invalid continuation') end;
  B249:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 258;
    D.Invoke(D.Target(11),4);
    Exit;
  B258:
    PC := 259;
    D.Enter(4,D.Frame^);
    Exit;
  B259:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B260, B269, B270;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      260: goto B260;
      269: goto B269;
      270: goto B270;
    else D.Trap('invalid continuation') end;
  B260:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 269;
    D.Invoke(D.Target(11),5);
    Exit;
  B269:
    PC := 270;
    D.Enter(4,D.Frame^);
    Exit;
  B270:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B271, B279, B280;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      271: goto B271;
      279: goto B279;
      280: goto B280;
    else D.Trap('invalid continuation') end;
  B271:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 279;
    D.Invoke(D.Target(11),6);
    Exit;
  B279:
    PC := 280;
    D.Enter(4,D.Frame^);
    Exit;
  B280:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B281, B287, B289, B291, B297, B306, B311, B326, B328, B338, B343, B349, B357;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      281: goto B281;
      287: goto B287;
      289: goto B289;
      291: goto B291;
      297: goto B297;
      306: goto B306;
      311: goto B311;
      326: goto B326;
      328: goto B328;
      338: goto B338;
      343: goto B343;
      349: goto B349;
      357: goto B357;
    else D.Trap('invalid continuation') end;
  B281:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(289); goto B289 end else begin D.Step(287); goto B287 end;
  B287:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B289:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(338); goto B338 end else begin D.Step(297); goto B297 end;
  B297:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(338); goto B338 end else begin D.Step(306); goto B306 end;
  B306:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(338); goto B338 end else begin D.Step(311); goto B311 end;
  B311:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^-2)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    v9 := Ord(v4 <> v8);
    if v9=0 then begin D.Step(328); goto B328 end else begin D.Step(326); goto B326 end;
  B326:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B328:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(291); goto B291 end;
  B338:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(357); goto B357 end end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(357); goto B357 end end else begin D.Step(349); goto B349 end;
  B349:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(357); goto B357 end;
  B357:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B358, B363, B369, B380, B388;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      358: goto B358;
      363: goto B363;
      369: goto B369;
      380: goto B380;
      388: goto B388;
    else D.Trap('invalid continuation') end;
  B358:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(388); goto B388 end else begin D.Step(369); goto B369 end;
  B369:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 32);
    if v6=0 then begin D.Step(388); goto B388 end else begin D.Step(380); goto B380 end;
  B380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(363); goto B363 end;
  B388:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B389, B394, B399, B409, B416, B422;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      389: goto B389;
      394: goto B394;
      399: goto B399;
      409: goto B409;
      416: goto B416;
      422: goto B422;
    else D.Trap('invalid continuation') end;
  B389:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(394); goto B394 end;
  B394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(422); goto B422 end else begin D.Step(399); goto B399 end;
  B399:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    if v5=0 then begin D.Step(422); goto B422 end else begin D.Step(409); goto B409 end;
  B409:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(422); goto B422 end else begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(394); goto B394 end;
  B422:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B424, B444, B449, B461, B463;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      424: goto B424;
      444: goto B444;
      449: goto B449;
      461: goto B461;
      463: goto B463;
    else D.Trap('invalid continuation') end;
  B424:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.ExternalWord(D.Target(5),6);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Check(D.Frame^+7);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 444;
    D.Invoke(D.Target(5),21);
    Exit;
  B444:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(463); goto B463 end else begin D.Step(449); goto B449 end;
  B449:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 461;
    D.Invoke(D.Target(2),15);
    Exit;
  B461:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B463:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B465, B471, B473, B494, B506, B533, B535;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      465: goto B465;
      471: goto B471;
      473: goto B473;
      494: goto B494;
      506: goto B506;
      533: goto B533;
      535: goto B535;
    else D.Trap('invalid continuation') end;
  B465:
    D.SaveValues();
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(473); goto B473 end else begin D.Step(471); goto B471 end;
  B471:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B473:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 494;
    D.Invoke(D.Target(2),4);
    Exit;
  B494:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(5),4);
    v2 := D.Pool()+2;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(535); goto B535 end else begin D.Step(506); goto B506 end;
  B506:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+3;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 533;
    D.Invoke(D.Target(2),5);
    Exit;
  B533:
    D.Release(3);
    begin D.Step(535); goto B535 end;
  B535:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B537, B543, B545, B566;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      537: goto B537;
      543: goto B543;
      545: goto B545;
      566: goto B566;
    else D.Trap('invalid continuation') end;
  B537:
    D.SaveValues();
    v1 := D.ExternalWord(D.Target(1),8);
    if v1=0 then begin D.Step(545); goto B545 end else begin D.Step(543); goto B543 end;
  B543:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B545:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 566;
    D.Invoke(D.Target(2),4);
    Exit;
  B566:
    D.Release(2);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B570, B590, B593, B600, B607, B614, B621, B628, B635, B642;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      570: goto B570;
      590: goto B590;
      593: goto B593;
      600: goto B600;
      607: goto B607;
      614: goto B614;
      621: goto B621;
      628: goto B628;
      635: goto B635;
      642: goto B642;
    else D.Trap('invalid continuation') end;
  B570:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+46;
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(4)] := 133;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord((v4>=0) and (v4<=6));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(642); goto B642 end else begin D.Step(590); goto B590 end;
  B590:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B593:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+5;
    D.ForwardWords(v1,v2,5);
    D.ReturnFrame();
    Exit;
  B600:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+10;
    D.ForwardWords(v1,v2,5);
    D.ReturnFrame();
    Exit;
  B607:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+15;
    D.ForwardWords(v1,v2,5);
    D.ReturnFrame();
    Exit;
  B614:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+20;
    D.ForwardWords(v1,v2,8);
    D.ReturnFrame();
    Exit;
  B621:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+28;
    D.ForwardWords(v1,v2,4);
    D.ReturnFrame();
    Exit;
  B628:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+32;
    D.ForwardWords(v1,v2,4);
    D.ReturnFrame();
    Exit;
  B635:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+36;
    D.ForwardWords(v1,v2,9);
    D.ReturnFrame();
    Exit;
  B642:
    v1 := D.Argument();
    v2 := D.Words[D.Global(3)];
    v3 := D.Pool()+45;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B650;
  begin
    case PC of
      650: goto B650;
    else D.Trap('invalid continuation') end;
  B650:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(4)] := 128;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B656;
  var v1: LongInt;
  begin
    case PC of
      656: goto B656;
    else D.Trap('invalid continuation') end;
  B656:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B658, B670, B676, B679, B683, B684, B688, B693, B697, B698, B699;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      658: goto B658;
      670: goto B670;
      676: goto B676;
      679: goto B679;
      683: goto B683;
      684: goto B684;
      688: goto B688;
      693: goto B693;
      697: goto B697;
      698: goto B698;
      699: goto B699;
    else D.Trap('invalid continuation') end;
  B658:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+53;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(8)];
    v5 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v4) shr (v3 and 31)));
    if v5=0 then begin D.Step(699); goto B699 end else begin D.Step(670); goto B670 end;
  B670:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(698); goto B698 end else begin D.Step(676); goto B676 end;
  B676:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B679:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 683;
    D.Invoke(D.Target(7),6);
    Exit;
  B683:
    D.ReturnFrame();
    Exit;
  B684:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 688;
    D.Invoke(D.Target(7),6);
    Exit;
  B688:
    v1 := D.Words[D.Global(6)];
    v2 := v1 or (8);
    D.Words[D.Global(6)] := v2;
    D.ReturnFrame();
    Exit;
  B693:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    PC := 697;
    D.Invoke(D.Target(7),6);
    Exit;
  B697:
    D.ReturnFrame();
    Exit;
  B698:
    v1 := D.Argument();
    begin D.Step(699); goto B699 end;
  B699:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B700, B707, B713;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      700: goto B700;
      707: goto B707;
      713: goto B713;
    else D.Trap('invalid continuation') end;
  B700:
    v1 := D.Words[D.Global(11)];
    v2 := D.Token(0,16);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(713); goto B713 end else begin D.Step(707); goto B707 end;
  B707:
    v1 := D.Token(0,17);
    D.ResultWord(v1);
    PC := 713;
    D.Invoke(D.Target(8),10);
    Exit;
  B713:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B714, B721, B725, B729;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      714: goto B714;
      721: goto B721;
      725: goto B725;
      729: goto B729;
    else D.Trap('invalid continuation') end;
  B714:
    v1 := D.Words[D.Global(11)];
    v2 := D.Token(0,16);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(729); goto B729 end else begin D.Step(721); goto B721 end;
  B721:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 725;
    D.Invoke(D.Target(8),10);
    Exit;
  B725:
    v1 := D.Token(0,16);
    D.Words[D.Global(11)] := v1;
    begin D.Step(729); goto B729 end;
  B729:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B730, B734, B741, B744, B749, B755, B756, B758;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      730: goto B730;
      734: goto B734;
      741: goto B741;
      744: goto B744;
      749: goto B749;
      755: goto B755;
      756: goto B756;
      758: goto B758;
    else D.Trap('invalid continuation') end;
  B730:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(756); goto B756 end else begin D.Step(734); goto B734 end;
  B734:
    v1 := D.Words[D.Global(11)];
    v2 := D.Token(0,16);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(749); goto B749 end else begin D.Step(741); goto B741 end;
  B741:
    PC := 744;
    D.Invoke(D.Target(8),21);
    Exit;
  B744:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Global(11)] := v2;
    begin D.Step(749); goto B749 end;
  B749:
    v1 := D.Token(0,17);
    D.ResultWord(v1);
    PC := 755;
    D.Invoke(D.Target(8),10);
    Exit;
  B755:
    D.ReturnFrame();
    Exit;
  B756:
    PC := 758;
    D.Enter(19,D.Frame^);
    Exit;
  B758:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B759;
  var v1, v2: LongInt;
  begin
    case PC of
      759: goto B759;
    else D.Trap('invalid continuation') end;
  B759:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(8)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B763, B770, B773, B779, B786, B795, B797, B799, B803, B810, B820, B833, B846, B859, B867, B876, B878, B885, B896, B898, B900, B906, B921, B923, B940, B949, B951, B953, B966, B977, B979, B1009, B1016, B1027, B1029, B1031, B1033, B1042, B1048;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      763: goto B763;
      770: goto B770;
      773: goto B773;
      779: goto B779;
      786: goto B786;
      795: goto B795;
      797: goto B797;
      799: goto B799;
      803: goto B803;
      810: goto B810;
      820: goto B820;
      833: goto B833;
      846: goto B846;
      859: goto B859;
      867: goto B867;
      876: goto B876;
      878: goto B878;
      885: goto B885;
      896: goto B896;
      898: goto B898;
      900: goto B900;
      906: goto B906;
      921: goto B921;
      923: goto B923;
      940: goto B940;
      949: goto B949;
      951: goto B951;
      953: goto B953;
      966: goto B966;
      977: goto B977;
      979: goto B979;
      1009: goto B1009;
      1016: goto B1016;
      1027: goto B1027;
      1029: goto B1029;
      1031: goto B1031;
      1033: goto B1033;
      1042: goto B1042;
      1048: goto B1048;
    else D.Trap('invalid continuation') end;
  B763:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(773); goto B773 end else begin D.Step(770); goto B770 end;
  B770:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 779;
    D.Enter(9,D.Frame^);
    Exit;
  B779:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := Ord(v2 >= v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(795); goto B795 end end else begin D.Step(786); goto B786 end;
  B786:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5=0);
    D.ResultWord(v6);
    begin D.Step(795); goto B795 end;
  B795:
    v1 := D.Argument();
    if v1=0 then begin D.Step(799); goto B799 end else begin D.Step(797); goto B797 end;
  B797:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B799:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(803); goto B803 end;
  B803:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(867); goto B867 end else begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    if v5=0 then begin D.Step(867); goto B867 end else begin D.Step(820); goto B820 end;
  B820:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 123);
    if v6=0 then begin D.Step(867); goto B867 end else begin D.Step(833); goto B833 end;
  B833:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 61);
    if v6=0 then begin D.Step(867); goto B867 end else begin D.Step(846); goto B846 end;
  B846:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 32);
    if v6=0 then begin D.Step(867); goto B867 end else begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(803); goto B803 end;
  B867:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := Ord(v5 <= 0);
    if v6=0 then begin D.Step(878); goto B878 end else begin D.Step(876); goto B876 end;
  B876:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B878:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(896); goto B896 end end else begin D.Step(885); goto B885 end;
  B885:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 61);
    D.ResultWord(v6);
    begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Argument();
    if v1=0 then begin D.Step(900); goto B900 end else begin D.Step(898); goto B898 end;
  B898:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B900:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(923); goto B923 end else begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^-2)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v4)];
    v7 := Ord(v6 = 92);
    if v7=0 then begin D.Step(923); goto B923 end else begin D.Step(921); goto B921 end;
  B921:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B923:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^-2)];
    v11 := Ord(v9 > v10);
    if v11<>0 then begin D.ResultWord(1); begin D.Step(949); goto B949 end end else begin D.Step(940); goto B940 end;
  B940:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5=0);
    D.ResultWord(v6);
    begin D.Step(949); goto B949 end;
  B949:
    v1 := D.Argument();
    if v1=0 then begin D.Step(953); goto B953 end else begin D.Step(951); goto B951 end;
  B951:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B953:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 39);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(977); goto B977 end end else begin D.Step(966); goto B966 end;
  B966:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 34);
    D.ResultWord(v6);
    begin D.Step(977); goto B977 end;
  B977:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1033); goto B1033 end else begin D.Step(979); goto B979 end;
  B979:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^-1)];
    v14 := D.Words[D.Check(D.Frame^-2)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v17);
    PC := 1009;
    D.Invoke(D.Target(2),13);
    Exit;
  B1009:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1027); goto B1027 end end else begin D.Step(1016); goto B1016 end;
  B1016:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v5 <> v7);
    D.ResultWord(v8);
    begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1048); goto B1048 end else begin D.Step(1029); goto B1029 end;
  B1029:
    D.ResultWord(2);
    PC := 1031;
    D.Enter(14,D.Frame^);
    Exit;
  B1031:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1033:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1042;
    D.Enter(10,D.Frame^);
    Exit;
  B1042:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    begin D.Step(1048); goto B1048 end;
  B1048:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1050, B1070, B1075, B1088, B1095, B1104, B1106, B1117, B1129, B1136, B1143, B1148, B1152, B1167, B1178, B1179;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1050: goto B1050;
      1070: goto B1070;
      1075: goto B1075;
      1088: goto B1088;
      1095: goto B1095;
      1104: goto B1104;
      1106: goto B1106;
      1117: goto B1117;
      1129: goto B1129;
      1136: goto B1136;
      1143: goto B1143;
      1148: goto B1148;
      1152: goto B1152;
      1167: goto B1167;
      1178: goto B1178;
      1179: goto B1179;
    else D.Trap('invalid continuation') end;
  B1050:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.ExternalWord(D.Target(5),6);
    v7 := Ord(v5 = v6);
    D.Words[D.Check(D.Frame^+9)] := v7;
    if v7=0 then begin D.Step(1106); goto B1106 end else begin D.Step(1070); goto B1070 end;
  B1070:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1075;
    D.Invoke(D.Target(1),58);
    Exit;
  B1075:
    v1 := D.Pool()+56;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(1),10);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1088;
    D.Enter(13,D.Frame^);
    Exit;
  B1088:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1148); goto B1148 end else begin D.Step(1095); goto B1095 end;
  B1095:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 1104;
    D.Invoke(D.Target(1),11);
    Exit;
  B1104:
    begin D.Step(1148); goto B1148 end;
  B1106:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+61;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1117;
    D.Invoke(D.Target(1),1);
    Exit;
  B1117:
    v1 := D.Pool()+62;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(1),10);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1129;
    D.Enter(13,D.Frame^);
    Exit;
  B1129:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1143); goto B1143 end else begin D.Step(1136); goto B1136 end;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 1143;
    D.Invoke(D.Target(1),11);
    Exit;
  B1143:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 1148;
    D.Invoke(D.Target(1),4);
    Exit;
  B1148:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1179); goto B1179 end else begin D.Step(1152); goto B1152 end;
  B1152:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v4);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 1167;
    D.Invoke(D.Target(5),20);
    Exit;
  B1167:
    D.Release(1);
    v1 := D.Pool()+65;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1178;
    D.Enter(12,D.Frame^);
    Exit;
  B1178:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1179); goto B1179 end;
  B1179:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1180, B1187, B1198;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1180: goto B1180;
      1187: goto B1187;
      1198: goto B1198;
    else D.Trap('invalid continuation') end;
  B1180:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 1187;
    D.Invoke(D.Target(5),1);
    Exit;
  B1187:
    v1 := D.Pool()+72;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1198;
    D.Enter(12,D.Frame^);
    Exit;
  B1198:
    D.Release(1);
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1202, B1215, B1226, B1230, B1231, B1236, B1245;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1202: goto B1202;
      1215: goto B1215;
      1226: goto B1226;
      1230: goto B1230;
      1231: goto B1231;
      1236: goto B1236;
      1245: goto B1245;
    else D.Trap('invalid continuation') end;
  B1202:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1215;
    D.Invoke(D.Target(1),60);
    Exit;
  B1215:
    v1 := D.Pool()+79;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1226;
    D.Enter(13,D.Frame^);
    Exit;
  B1226:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(1231); goto B1231 end else begin D.Step(1230); goto B1230 end;
  B1230:
    D.ReturnFrame();
    Exit;
  B1231:
    v1 := D.Global(7);
    D.ResultWord(v1);
    PC := 1236;
    D.Invoke(D.Target(1),61);
    Exit;
  B1236:
    v1 := D.Pool()+85;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1245;
    D.Enter(13,D.Frame^);
    Exit;
  B1245:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1249, B1262, B1268, B1299, B1303, B1307;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1249: goto B1249;
      1262: goto B1262;
      1268: goto B1268;
      1299: goto B1299;
      1303: goto B1303;
      1307: goto B1307;
    else D.Trap('invalid continuation') end;
  B1249:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1262;
    D.Invoke(D.Target(3),1);
    Exit;
  B1262:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1303); goto B1303 end else begin D.Step(1268); goto B1268 end;
  B1268:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Global(4)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 127;
    v5 := D.Pool()+91;
    D.ResultWord(v5);
    D.ResultWord(14);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 1299;
    D.Invoke(D.Target(2),4);
    Exit;
  B1299:
    D.Release(3);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1303:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1307;
    D.Invoke(D.Target(3),7);
    Exit;
  B1307:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1309, B1320, B1326, B1327, B1337, B1341, B1343, B1344, B1352, B1363, B1367, B1374, B1382, B1412, B1415, B1423, B1433, B1437, B1438, B1448, B1452;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1309: goto B1309;
      1320: goto B1320;
      1326: goto B1326;
      1327: goto B1327;
      1337: goto B1337;
      1341: goto B1341;
      1343: goto B1343;
      1344: goto B1344;
      1352: goto B1352;
      1363: goto B1363;
      1367: goto B1367;
      1374: goto B1374;
      1382: goto B1382;
      1412: goto B1412;
      1415: goto B1415;
      1423: goto B1423;
      1433: goto B1433;
      1437: goto B1437;
      1438: goto B1438;
      1448: goto B1448;
      1452: goto B1452;
    else D.Trap('invalid continuation') end;
  B1309:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := LongInt(Int64(v2) + (4));
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1327); goto B1327 end else begin D.Step(1320); goto B1320 end;
  B1320:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1326;
    D.Enter(21,D.Frame^);
    Exit;
  B1326:
    D.ReturnFrame();
    Exit;
  B1327:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := D.Check(Int64(v2)+24);
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1344); goto B1344 end else begin D.Step(1337); goto B1337 end;
  B1337:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1341;
    D.Enter(24,D.Frame^);
    Exit;
  B1341:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1344); goto B1344 end else begin D.Step(1343); goto B1343 end;
  B1343:
    D.ReturnFrame();
    Exit;
  B1344:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+95;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1367); goto B1367 end else begin D.Step(1352); goto B1352 end;
  B1352:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1363;
    D.Invoke(D.Target(5),20);
    Exit;
  B1363:
    D.Release(1);
    begin D.Step(1374); goto B1374 end;
  B1367:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1374;
    D.Invoke(D.Target(5),24);
    Exit;
  B1374:
    v1 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1415); goto B1415 end else begin D.Step(1382); goto B1382 end;
  B1382:
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(4)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 127;
    v5 := D.Pool()+96;
    D.ResultWord(v5);
    D.ResultWord(29);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 1412;
    D.Invoke(D.Target(2),4);
    Exit;
  B1412:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B1415:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.ExternalWord(D.Target(5),6);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1452); goto B1452 end else begin D.Step(1423); goto B1423 end;
  B1423:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := LongInt(Int64(v2) + (10));
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1438); goto B1438 end else begin D.Step(1433); goto B1433 end;
  B1433:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1437;
    D.Enter(22,D.Frame^);
    Exit;
  B1437:
    D.ReturnFrame();
    Exit;
  B1438:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := LongInt(Int64(v2) + (9));
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1452); goto B1452 end else begin D.Step(1448); goto B1448 end;
  B1448:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1452;
    D.Enter(23,D.Frame^);
    Exit;
  B1452:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1453;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1453: goto B1453;
    else D.Trap('invalid continuation') end;
  B1453:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (11));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (12));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (13));
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    v11 := D.Words[D.Global(2)];
    v12 := Ord(v11=0);
    D.ResultWord(v12);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1482, B1488, B1497, B1503, B1512;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1482: goto B1482;
      1488: goto B1488;
      1497: goto B1497;
      1503: goto B1503;
      1512: goto B1512;
    else D.Trap('invalid continuation') end;
  B1482:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1497); goto B1497 end else begin D.Step(1488); goto B1488 end;
  B1488:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (11));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1497;
    D.Enter(7,D.Frame^);
    Exit;
  B1497:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1512); goto B1512 end else begin D.Step(1503); goto B1503 end;
  B1503:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (13));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1512;
    D.Enter(7,D.Frame^);
    Exit;
  B1512:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1513, B1528, B1530, B1531, B1548, B1552, B1554, B1555, B1573, B1592, B1596, B1598, B1599, B1617, B1629, B1633;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1513: goto B1513;
      1528: goto B1528;
      1530: goto B1530;
      1531: goto B1531;
      1548: goto B1548;
      1552: goto B1552;
      1554: goto B1554;
      1555: goto B1555;
      1573: goto B1573;
      1592: goto B1592;
      1596: goto B1596;
      1598: goto B1598;
      1599: goto B1599;
      1617: goto B1617;
      1629: goto B1629;
      1633: goto B1633;
    else D.Trap('invalid continuation') end;
  B1513:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v2;
    PC := 1528;
    D.Enter(27,D.Frame^);
    Exit;
  B1528:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1531); goto B1531 end else begin D.Step(1530); goto B1530 end;
  B1530:
    D.ReturnFrame();
    Exit;
  B1531:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+11);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 1548;
    D.Enter(7,D.Frame^);
    Exit;
  B1548:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1555); goto B1555 end else begin D.Step(1552); goto B1552 end;
  B1552:
    PC := 1554;
    D.Enter(28,D.Frame^);
    Exit;
  B1554:
    D.ReturnFrame();
    Exit;
  B1555:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v7) - (v8));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 1573;
    D.Invoke(D.Target(2),9);
    Exit;
  B1573:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Check(D.Frame^+12);
    v5 := D.Check(D.Frame^+13);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 1592;
    D.Enter(7,D.Frame^);
    Exit;
  B1592:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1599); goto B1599 end else begin D.Step(1596); goto B1596 end;
  B1596:
    PC := 1598;
    D.Enter(28,D.Frame^);
    Exit;
  B1598:
    D.ReturnFrame();
    Exit;
  B1599:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) - (v8));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 1617;
    D.Invoke(D.Target(2),9);
    Exit;
  B1617:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1629;
    D.Enter(25,D.Frame^);
    Exit;
  B1629:
    D.Release(1);
    PC := 1633;
    D.Enter(28,D.Frame^);
    Exit;
  B1633:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1634, B1668, B1673, B1677, B1679, B1684, B1692, B1696, B1706, B1711, B1721, B1723, B1726, B1739, B1744, B1754, B1767, B1774, B1787, B1790, B1793, B1796, B1803, B1816, B1820, B1822, B1843, B1851, B1859, B1861, B1863, B1866, B1875, B1879, B1882, B1886, B1890, B1895, B1913, B1918, B1923, B1933, B1936, B1938;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1634: goto B1634;
      1668: goto B1668;
      1673: goto B1673;
      1677: goto B1677;
      1679: goto B1679;
      1684: goto B1684;
      1692: goto B1692;
      1696: goto B1696;
      1706: goto B1706;
      1711: goto B1711;
      1721: goto B1721;
      1723: goto B1723;
      1726: goto B1726;
      1739: goto B1739;
      1744: goto B1744;
      1754: goto B1754;
      1767: goto B1767;
      1774: goto B1774;
      1787: goto B1787;
      1790: goto B1790;
      1793: goto B1793;
      1796: goto B1796;
      1803: goto B1803;
      1816: goto B1816;
      1820: goto B1820;
      1822: goto B1822;
      1843: goto B1843;
      1851: goto B1851;
      1859: goto B1859;
      1861: goto B1861;
      1863: goto B1863;
      1866: goto B1866;
      1875: goto B1875;
      1879: goto B1879;
      1882: goto B1882;
      1886: goto B1886;
      1890: goto B1890;
      1895: goto B1895;
      1913: goto B1913;
      1918: goto B1918;
      1923: goto B1923;
      1933: goto B1933;
      1936: goto B1936;
      1938: goto B1938;
    else D.Trap('invalid continuation') end;
  B1634:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+16)] := v3;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Check(D.Frame^+6);
    v8 := D.Check(D.Frame^+7);
    v9 := D.Check(D.Frame^+8);
    v10 := D.Check(D.Frame^+9);
    v11 := D.Check(D.Frame^+18);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1668;
    D.Enter(20,D.Frame^);
    Exit;
  B1668:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(1938); goto B1938 end else begin D.Step(1673); goto B1673 end;
  B1673:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1679); goto B1679 end else begin D.Step(1677); goto B1677 end;
  B1677:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1679:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1692); goto B1692 end end else begin D.Step(1684); goto B1684 end;
  B1684:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    D.ResultWord(v5);
    begin D.Step(1692); goto B1692 end;
  B1692:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1721); goto B1721 end end else begin D.Step(1696); goto B1696 end;
  B1696:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 92);
    if v5=0 then begin D.Step(1726); goto B1726 end else begin D.Step(1706); goto B1706 end;
  B1706:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1726); goto B1726 end else begin D.Step(1711); goto B1711 end;
  B1711:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 46);
    D.ResultWord(v6);
    begin D.Step(1721); goto B1721 end;
  B1721:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1726); goto B1726 end else begin D.Step(1723); goto B1723 end;
  B1723:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1726); goto B1726 end;
  B1726:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(46);
    PC := 1739;
    D.Invoke(D.Target(2),13);
    Exit;
  B1739:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1886); goto B1886 end else begin D.Step(1744); goto B1744 end;
  B1744:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    if v5=0 then begin D.Step(1886); goto B1886 end else begin D.Step(1754); goto B1754 end;
  B1754:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+18)] := v4;
    v5 := Ord(v4 >= 48);
    if v5=0 then begin D.Step(1796); goto B1796 end else begin D.Step(1767); goto B1767 end;
  B1767:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(1796); goto B1796 end else begin D.Step(1774); goto B1774 end;
  B1774:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Check(D.Frame^+12);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+14);
    v6 := D.Check(D.Frame^+11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1787;
    D.Invoke(D.Target(2),15);
    Exit;
  B1787:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(1793); goto B1793 end end else begin D.Step(1790); goto B1790 end;
  B1790:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(1793); goto B1793 end;
  B1793:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1863); goto B1863 end;
  B1796:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 36);
    if v2=0 then begin D.Step(1861); goto B1861 end else begin D.Step(1803); goto B1803 end;
  B1803:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Check(D.Frame^+16);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 1816;
    D.Enter(7,D.Frame^);
    Exit;
  B1816:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1822); goto B1822 end else begin D.Step(1820); goto B1820 end;
  B1820:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1822:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 1843;
    D.Invoke(D.Target(2),9);
    Exit;
  B1843:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1851;
    D.Enter(11,D.Frame^);
    Exit;
  B1851:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Check(D.Frame^+15);
    v3 := D.Check(D.Frame^+16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1859;
    D.Enter(7,D.Frame^);
    Exit;
  B1859:
    begin D.Step(1863); goto B1863 end;
  B1861:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(1863); goto B1863 end;
  B1863:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(1879); goto B1879 end else begin D.Step(1866); goto B1866 end;
  B1866:
    v1 := D.Check(D.Frame^+17);
    v2 := D.ExternalWord(D.Target(5),7);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1875;
    D.Invoke(D.Target(5),5);
    Exit;
  B1875:
    v1 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1879); goto B1879 end;
  B1879:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(1886); goto B1886 end else begin D.Step(1882); goto B1882 end;
  B1882:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1886); goto B1886 end;
  B1886:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1895); goto B1895 end else begin D.Step(1890); goto B1890 end;
  B1890:
    v1 := D.ExternalWord(D.Target(5),6);
    D.Words[D.Check(D.Frame^+17)] := v1;
    begin D.Step(1895); goto B1895 end;
  B1895:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1913;
    D.Enter(26,D.Frame^);
    Exit;
  B1913:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(1936); goto B1936 end else begin D.Step(1918); goto B1918 end;
  B1918:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 1923;
    D.Invoke(D.Target(5),6);
    Exit;
  B1923:
    v1 := D.Pool()+104;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1933;
    D.Enter(12,D.Frame^);
    Exit;
  B1933:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1936); goto B1936 end;
  B1936:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1938:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1941, B1957, B1973, B1981, B2000, B2002, B2010, B2018, B2019;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1941: goto B1941;
      1957: goto B1957;
      1973: goto B1973;
      1981: goto B1981;
      2000: goto B2000;
      2002: goto B2002;
      2010: goto B2010;
      2018: goto B2018;
      2019: goto B2019;
    else D.Trap('invalid continuation') end;
  B1941:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Global(12)];
    v7 := D.Words[D.Global(13)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1957;
    D.Invoke(D.Target(5),16);
    Exit;
  B1957:
    v1 := D.ExternalWord(D.Target(5),6);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := D.Check(Int64(v2)+40);
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Global(13)];
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 1973;
    D.Invoke(D.Target(5),20);
    Exit;
  B1973:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2002); goto B2002 end else begin D.Step(1981); goto B1981 end;
  B1981:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 127;
    v3 := D.Pool()+107;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2000;
    D.Invoke(D.Target(2),4);
    Exit;
  B2000:
    D.Release(2);
    begin D.Step(2002); goto B2002 end;
  B2002:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 77);
    if v4=0 then begin D.Step(2019); goto B2019 end else begin D.Step(2010); goto B2010 end;
  B2010:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v4);
    PC := 2018;
    D.Invoke(D.Target(5),14);
    Exit;
  B2018:
    D.ReturnFrame();
    Exit;
  B2019:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2024, B2043, B2054, B2062, B2074, B2089, B2092, B2098, B2101, B2103, B2112, B2117, B2119, B2124, B2126, B2131, B2137, B2142, B2148, B2152, B2154, B2159, B2164, B2167, B2169, B2187, B2189, B2196, B2204, B2212;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2024: goto B2024;
      2043: goto B2043;
      2054: goto B2054;
      2062: goto B2062;
      2074: goto B2074;
      2089: goto B2089;
      2092: goto B2092;
      2098: goto B2098;
      2101: goto B2101;
      2103: goto B2103;
      2112: goto B2112;
      2117: goto B2117;
      2119: goto B2119;
      2124: goto B2124;
      2126: goto B2126;
      2131: goto B2131;
      2137: goto B2137;
      2142: goto B2142;
      2148: goto B2148;
      2152: goto B2152;
      2154: goto B2154;
      2159: goto B2159;
      2164: goto B2164;
      2167: goto B2167;
      2169: goto B2169;
      2187: goto B2187;
      2189: goto B2189;
      2196: goto B2196;
      2204: goto B2204;
      2212: goto B2212;
    else D.Trap('invalid continuation') end;
  B2024:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Pool()+116;
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v3 := D.Check(D.Frame^+12);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 2043;
    D.Invoke(D.Target(5),9);
    Exit;
  B2043:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 2054;
    D.Invoke(D.Target(5),9);
    Exit;
  B2054:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 2062;
    D.Invoke(D.Target(5),9);
    Exit;
  B2062:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    begin D.Step(2074); goto B2074 end;
  B2074:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Check(D.Frame^+9);
    v6 := -(1);
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 2089;
    D.Invoke(D.Target(7),10);
    Exit;
  B2089:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2154); goto B2154 end else begin D.Step(2092); goto B2092 end;
  B2092:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2148); goto B2148 end else begin D.Step(2098); goto B2098 end;
  B2098:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2101:
    PC := 2103;
    D.Enter(31,D.Frame^);
    Exit;
  B2103:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.ExternalWord(D.Target(7),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2189); goto B2189 end else begin D.Step(2112); goto B2112 end;
  B2112:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2117;
    D.Invoke(D.Target(5),8);
    Exit;
  B2117:
    begin D.Step(2074); goto B2074 end;
  B2119:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2124;
    D.Invoke(D.Target(5),8);
    Exit;
  B2124:
    begin D.Step(2074); goto B2074 end;
  B2126:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2131;
    D.Invoke(D.Target(5),8);
    Exit;
  B2131:
    v1 := D.Words[D.Global(6)];
    v2 := v1 or (1);
    D.Words[D.Global(6)] := v2;
    begin D.Step(2189); goto B2189 end;
  B2137:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2142;
    D.Invoke(D.Target(5),8);
    Exit;
  B2142:
    v1 := D.Words[D.Global(6)];
    v2 := v1 or (1);
    D.Words[D.Global(6)] := v2;
    begin D.Step(2189); goto B2189 end;
  B2148:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2152:
    begin D.Step(2074); goto B2074 end;
  B2154:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(2074); goto B2074 end else begin D.Step(2159); goto B2159 end;
  B2159:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 4);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2167); goto B2167 end end else begin D.Step(2164); goto B2164 end;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 3);
    D.ResultWord(v2);
    begin D.Step(2167); goto B2167 end;
  B2167:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2189); goto B2189 end else begin D.Step(2169); goto B2169 end;
  B2169:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 127;
    v3 := D.Pool()+112;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2187;
    D.Invoke(D.Target(2),4);
    Exit;
  B2187:
    D.Release(2);
    begin D.Step(2189); goto B2189 end;
  B2189:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2196;
    D.Invoke(D.Target(5),10);
    Exit;
  B2196:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 2204;
    D.Invoke(D.Target(5),10);
    Exit;
  B2204:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 2212;
    D.Invoke(D.Target(5),10);
    Exit;
  B2212:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2213, B2240, B2245, B2246, B2259, B2264, B2270, B2273, B2278, B2280, B2285, B2287, B2295, B2297, B2301, B2306, B2317, B2321, B2322, B2337, B2342;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2213: goto B2213;
      2240: goto B2240;
      2245: goto B2245;
      2246: goto B2246;
      2259: goto B2259;
      2264: goto B2264;
      2270: goto B2270;
      2273: goto B2273;
      2278: goto B2278;
      2280: goto B2280;
      2285: goto B2285;
      2287: goto B2287;
      2295: goto B2295;
      2297: goto B2297;
      2301: goto B2301;
      2306: goto B2306;
      2317: goto B2317;
      2321: goto B2321;
      2322: goto B2322;
      2337: goto B2337;
      2342: goto B2342;
    else D.Trap('invalid continuation') end;
  B2213:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+125;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := D.Check(D.Frame^+6);
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := LongInt(Int64(v12) + (10));
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 2240;
    D.Invoke(D.Target(2),15);
    Exit;
  B2240:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2246); goto B2246 end else begin D.Step(2245); goto B2245 end;
  B2245:
    D.ReturnFrame();
    Exit;
  B2246:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Check(D.Frame^+5);
    v4 := D.ExternalWord(D.Target(5),7);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 2259;
    D.Invoke(D.Target(5),5);
    Exit;
  B2259:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(2322); goto B2322 end else begin D.Step(2264); goto B2264 end;
  B2264:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2297); goto B2297 end else begin D.Step(2270); goto B2270 end;
  B2270:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2273:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2278;
    D.Invoke(D.Target(5),8);
    Exit;
  B2278:
    begin D.Step(2301); goto B2301 end;
  B2280:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2285;
    D.Invoke(D.Target(5),8);
    Exit;
  B2285:
    begin D.Step(2301); goto B2301 end;
  B2287:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2295;
    D.Enter(30,D.Frame^);
    Exit;
  B2295:
    begin D.Step(2301); goto B2301 end;
  B2297:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2301:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 2306;
    D.Invoke(D.Target(5),6);
    Exit;
  B2306:
    v1 := D.Pool()+121;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2317;
    D.Enter(12,D.Frame^);
    Exit;
  B2317:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2322); goto B2322 end else begin D.Step(2321); goto B2321 end;
  B2321:
    D.ReturnFrame();
    Exit;
  B2322:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Check(D.Frame^+6);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (10));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 2337;
    D.Invoke(D.Target(2),15);
    Exit;
  B2337:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2246); goto B2246 end else begin D.Step(2342); goto B2342 end;
  B2342:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2343, B2354, B2359, B2365, B2367, B2369, B2373, B2394, B2398, B2401, B2403, B2417, B2421, B2424, B2426, B2440, B2444, B2447, B2449, B2451;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2343: goto B2343;
      2354: goto B2354;
      2359: goto B2359;
      2365: goto B2365;
      2367: goto B2367;
      2369: goto B2369;
      2373: goto B2373;
      2394: goto B2394;
      2398: goto B2398;
      2401: goto B2401;
      2403: goto B2403;
      2417: goto B2417;
      2421: goto B2421;
      2424: goto B2424;
      2426: goto B2426;
      2440: goto B2440;
      2444: goto B2444;
      2447: goto B2447;
      2449: goto B2449;
      2451: goto B2451;
    else D.Trap('invalid continuation') end;
  B2343:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2354;
    D.Enter(9,D.Frame^);
    Exit;
  B2354:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2365); goto B2365 end end else begin D.Step(2359); goto B2359 end;
  B2359:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(2365); goto B2365 end;
  B2365:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2369); goto B2369 end else begin D.Step(2367); goto B2367 end;
  B2367:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2369:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2373;
    D.Enter(10,D.Frame^);
    Exit;
  B2373:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Pool()+128;
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 4;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2394;
    D.Enter(8,D.Frame^);
    Exit;
  B2394:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2403); goto B2403 end else begin D.Step(2398); goto B2398 end;
  B2398:
    D.ResultWord(1);
    PC := 2401;
    D.Enter(33,D.Frame^);
    Exit;
  B2401:
    begin D.Step(2451); goto B2451 end;
  B2403:
    v1 := D.Reserve(2);
    v2 := D.Pool()+130;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2417;
    D.Enter(8,D.Frame^);
    Exit;
  B2417:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2426); goto B2426 end else begin D.Step(2421); goto B2421 end;
  B2421:
    D.ResultWord(0);
    PC := 2424;
    D.Enter(33,D.Frame^);
    Exit;
  B2424:
    begin D.Step(2451); goto B2451 end;
  B2426:
    v1 := D.Reserve(2);
    v2 := D.Pool()+132;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2440;
    D.Enter(8,D.Frame^);
    Exit;
  B2440:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2449); goto B2449 end else begin D.Step(2444); goto B2444 end;
  B2444:
    D.ResultWord(2);
    PC := 2447;
    D.Enter(33,D.Frame^);
    Exit;
  B2447:
    begin D.Step(2451); goto B2451 end;
  B2449:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2451:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2453, B2467, B2470, B2478, B2487, B2510;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2453: goto B2453;
      2467: goto B2467;
      2470: goto B2470;
      2478: goto B2478;
      2487: goto B2487;
      2510: goto B2510;
    else D.Trap('invalid continuation') end;
  B2453:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v3)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v7 < 0);
    if v8=0 then begin D.Step(2470); goto B2470 end else begin D.Step(2467); goto B2467 end;
  B2467:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    begin D.Step(2470); goto B2470 end;
  B2470:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (6));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 2478;
    D.Enter(9,D.Frame^);
    Exit;
  B2478:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2487;
    D.Enter(10,D.Frame^);
    Exit;
  B2487:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    v17 := LongInt(Int64(v14) - (v16));
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v17);
    PC := 2510;
    D.Invoke(D.Target(2),9);
    Exit;
  B2510:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2513, B2536, B2542, B2547, B2580, B2587, B2619, B2622, B2657;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2513: goto B2513;
      2536: goto B2536;
      2542: goto B2542;
      2547: goto B2547;
      2580: goto B2580;
      2587: goto B2587;
      2619: goto B2619;
      2622: goto B2622;
      2657: goto B2657;
    else D.Trap('invalid continuation') end;
  B2513:
    D.Reserve(6);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    D.ResultWord(79);
    PC := 2536;
    D.Enter(35,v5);
    Exit;
  B2536:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2542;
    D.Enter(35,v2);
    Exit;
  B2542:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2547;
    D.Enter(35,v2);
    Exit;
  B2547:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+134;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Reserve(4);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 79;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+3)] := v8;
    D.Words[D.Check(Int64(v6)+2)] := 79;
    v9 := D.Pool()+135;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(v10);
    D.ResultWord(79);
    D.ResultWord(v11);
    PC := 2580;
    D.Invoke(D.Target(1),14);
    Exit;
  B2580:
    D.Release(4);
    v1 := D.ExternalWord(D.Target(1),8);
    if v1=0 then begin D.Step(2622); goto B2622 end else begin D.Step(2587); goto B2587 end;
  B2587:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+136;
    D.ResultWord(v4);
    D.ResultWord(27);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 2619;
    D.Invoke(D.Target(2),4);
    Exit;
  B2619:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  B2622:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(4)] := v1;
    v2 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 127;
    v5 := D.Pool()+143;
    D.ResultWord(v5);
    D.ResultWord(24);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(1);
    PC := 2657;
    D.Invoke(D.Target(2),4);
    Exit;
  B2657:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2660, B2672, B2679, B2685, B2717, B2719;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2660: goto B2660;
      2672: goto B2672;
      2679: goto B2679;
      2685: goto B2685;
      2717: goto B2717;
      2719: goto B2719;
    else D.Trap('invalid continuation') end;
  B2660:
    D.Reserve(2);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2672;
    D.Enter(35,v2);
    Exit;
  B2672:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(1);
    PC := 2679;
    D.Invoke(D.Target(1),15);
    Exit;
  B2679:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2719); goto B2719 end else begin D.Step(2685); goto B2685 end;
  B2685:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(4)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 127;
    v5 := D.Pool()+150;
    D.ResultWord(v5);
    D.ResultWord(18);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 2717;
    D.Invoke(D.Target(2),4);
    Exit;
  B2717:
    D.Release(3);
    begin D.Step(2719); goto B2719 end;
  B2719:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2720, B2731, B2736, B2742, B2744, B2746, B2750, B2756, B2758, B2774, B2778, B2780, B2782, B2798, B2802, B2804, B2806, B2808;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2720: goto B2720;
      2731: goto B2731;
      2736: goto B2736;
      2742: goto B2742;
      2744: goto B2744;
      2746: goto B2746;
      2750: goto B2750;
      2756: goto B2756;
      2758: goto B2758;
      2774: goto B2774;
      2778: goto B2778;
      2780: goto B2780;
      2782: goto B2782;
      2798: goto B2798;
      2802: goto B2802;
      2804: goto B2804;
      2806: goto B2806;
      2808: goto B2808;
    else D.Trap('invalid continuation') end;
  B2720:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2731;
    D.Enter(9,D.Frame^);
    Exit;
  B2731:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2742); goto B2742 end end else begin D.Step(2736); goto B2736 end;
  B2736:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(2742); goto B2742 end;
  B2742:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2746); goto B2746 end else begin D.Step(2744); goto B2744 end;
  B2744:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2746:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2750;
    D.Enter(10,D.Frame^);
    Exit;
  B2750:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2758); goto B2758 end else begin D.Step(2756); goto B2756 end;
  B2756:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2758:
    v1 := D.Reserve(2);
    v2 := D.Pool()+155;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2774;
    D.Enter(8,D.Frame^);
    Exit;
  B2774:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2782); goto B2782 end else begin D.Step(2778); goto B2778 end;
  B2778:
    PC := 2780;
    D.Enter(36,D.Frame^);
    Exit;
  B2780:
    begin D.Step(2808); goto B2808 end;
  B2782:
    v1 := D.Reserve(2);
    v2 := D.Pool()+157;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2798;
    D.Enter(8,D.Frame^);
    Exit;
  B2798:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2806); goto B2806 end else begin D.Step(2802); goto B2802 end;
  B2802:
    PC := 2804;
    D.Enter(37,D.Frame^);
    Exit;
  B2804:
    begin D.Step(2808); goto B2808 end;
  B2806:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2808:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B2810, B2817, B2823, B2843, B2847, B2851, B2853, B2859, B2863, B2869, B2872, B2878;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2810: goto B2810;
      2817: goto B2817;
      2823: goto B2823;
      2843: goto B2843;
      2847: goto B2847;
      2851: goto B2851;
      2853: goto B2853;
      2859: goto B2859;
      2863: goto B2863;
      2869: goto B2869;
      2872: goto B2872;
      2878: goto B2878;
    else D.Trap('invalid continuation') end;
  B2810:
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(2817); goto B2817 end;
  B2817:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(2878); goto B2878 end else begin D.Step(2823); goto B2823 end;
  B2823:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Check(D.Frame^+4);
    v7 := D.Check(D.Frame^+5);
    v8 := D.Check(D.Frame^+6);
    v9 := D.Check(D.Frame^+8);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2843;
    D.Enter(20,D.Frame^);
    Exit;
  B2843:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2878); goto B2878 end else begin D.Step(2847); goto B2847 end;
  B2847:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2853); goto B2853 end else begin D.Step(2851); goto B2851 end;
  B2851:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2853:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(1);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2863); goto B2863 end else begin D.Step(2859); goto B2859 end;
  B2859:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2863); goto B2863 end;
  B2863:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(2872); goto B2872 end else begin D.Step(2869); goto B2869 end;
  B2869:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2872); goto B2872 end;
  B2872:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2817); goto B2817 end;
  B2878:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B2880, B2895, B2900, B2908, B2910, B2924, B2929, B2942, B2946, B2948, B2958, B2965, B2967, B2976, B2987, B2992, B3000, B3002, B3004, B3006, B3010, B3024, B3033, B3035, B3041, B3058, B3062, B3064, B3083, B3094, B3099, B3117, B3122, B3130, B3141, B3154, B3158, B3160, B3181, B3188, B3217, B3221, B3235, B3240, B3253, B3257, B3259, B3269, B3274, B3281;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2880: goto B2880;
      2895: goto B2895;
      2900: goto B2900;
      2908: goto B2908;
      2910: goto B2910;
      2924: goto B2924;
      2929: goto B2929;
      2942: goto B2942;
      2946: goto B2946;
      2948: goto B2948;
      2958: goto B2958;
      2965: goto B2965;
      2967: goto B2967;
      2976: goto B2976;
      2987: goto B2987;
      2992: goto B2992;
      3000: goto B3000;
      3002: goto B3002;
      3004: goto B3004;
      3006: goto B3006;
      3010: goto B3010;
      3024: goto B3024;
      3033: goto B3033;
      3035: goto B3035;
      3041: goto B3041;
      3058: goto B3058;
      3062: goto B3062;
      3064: goto B3064;
      3083: goto B3083;
      3094: goto B3094;
      3099: goto B3099;
      3117: goto B3117;
      3122: goto B3122;
      3130: goto B3130;
      3141: goto B3141;
      3154: goto B3154;
      3158: goto B3158;
      3160: goto B3160;
      3181: goto B3181;
      3188: goto B3188;
      3217: goto B3217;
      3221: goto B3221;
      3235: goto B3235;
      3240: goto B3240;
      3253: goto B3253;
      3257: goto B3257;
      3259: goto B3259;
      3269: goto B3269;
      3274: goto B3274;
      3281: goto B3281;
    else D.Trap('invalid continuation') end;
  B2880:
    D.SaveValues();
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2895;
    D.Enter(9,D.Frame^);
    Exit;
  B2895:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2908); goto B2908 end end else begin D.Step(2900); goto B2900 end;
  B2900:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 123);
    D.ResultWord(v5);
    begin D.Step(2908); goto B2908 end;
  B2908:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2967); goto B2967 end else begin D.Step(2910); goto B2910 end;
  B2910:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := D.Check(Int64(v2)+42);
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(v4);
    PC := 2924;
    D.Invoke(D.Target(5),21);
    Exit;
  B2924:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(2958); goto B2958 end else begin D.Step(2929); goto B2929 end;
  B2929:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 2942;
    D.Enter(7,D.Frame^);
    Exit;
  B2942:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2948); goto B2948 end else begin D.Step(2946); goto B2946 end;
  B2946:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2948:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2958;
    D.Invoke(D.Target(2),3);
    Exit;
  B2958:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 2965;
    D.Invoke(D.Target(2),7);
    Exit;
  B2965:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2967:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2976;
    D.Enter(9,D.Frame^);
    Exit;
  B2976:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(125);
    PC := 2987;
    D.Invoke(D.Target(2),13);
    Exit;
  B2987:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3000); goto B3000 end end else begin D.Step(2992); goto B2992 end;
  B2992:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 125);
    D.ResultWord(v5);
    begin D.Step(3000); goto B3000 end;
  B3000:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3006); goto B3006 end else begin D.Step(3002); goto B3002 end;
  B3002:
    D.ResultWord(1);
    PC := 3004;
    D.Enter(14,D.Frame^);
    Exit;
  B3004:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3006:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(3010); goto B3010 end;
  B3010:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    v7 := Ord(v6 <> 32);
    if v7=0 then begin D.Step(3010); goto B3010 end else begin D.Step(3024); goto B3024 end;
  B3024:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(3269); goto B3269 end else begin D.Step(3033); goto B3033 end;
  B3033:
    PC := 3035;
    D.Enter(40,D.Frame^);
    Exit;
  B3035:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3094); goto B3094 end else begin D.Step(3041); goto B3041 end;
  B3041:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 3058;
    D.Enter(7,D.Frame^);
    Exit;
  B3058:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3064); goto B3064 end else begin D.Step(3062); goto B3062 end;
  B3062:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3064:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v2)+1)];
    D.Store(v4);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v5 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3083;
    D.Invoke(D.Target(2),9);
    Exit;
  B3083:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(D.Frame^+9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3094;
    D.Enter(9,D.Frame^);
    Exit;
  B3094:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3221); goto B3221 end else begin D.Step(3099); goto B3099 end;
  B3099:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.ExternalWord(D.Target(5),6);
    v5 := D.ExternalWord(D.Target(4),1);
    v6 := D.Check(Int64(v5)+42);
    v7 := D.Check(D.Frame^+12);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(5);
    D.ResultWord(v7);
    PC := 3117;
    D.Invoke(D.Target(5),21);
    Exit;
  B3117:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(3130); goto B3130 end else begin D.Step(3122); goto B3122 end;
  B3122:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(3141); goto B3141 end;
  B3130:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    begin D.Step(3141); goto B3141 end;
  B3141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 3154;
    D.Enter(7,D.Frame^);
    Exit;
  B3154:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3160); goto B3160 end else begin D.Step(3158); goto B3158 end;
  B3158:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3160:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v2)+1)];
    D.Store(v4);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v5 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v9) - (v10));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 3181;
    D.Invoke(D.Target(2),9);
    Exit;
  B3181:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(3269); goto B3269 end else begin D.Step(3188); goto B3188 end;
  B3188:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v3)+1)];
    D.Store(v5);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v6 := D.Take();
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Pool()+159;
    D.ResultWord(v7);
    D.ResultWord(3);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 3217;
    D.Invoke(D.Target(2),5);
    Exit;
  B3217:
    D.Release(3);
    begin D.Step(3269); goto B3269 end;
  B3221:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := D.Check(Int64(v2)+42);
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(v4);
    PC := 3235;
    D.Invoke(D.Target(5),21);
    Exit;
  B3235:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(3269); goto B3269 end else begin D.Step(3240); goto B3240 end;
  B3240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 3253;
    D.Enter(7,D.Frame^);
    Exit;
  B3253:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3259); goto B3259 end else begin D.Step(3257); goto B3257 end;
  B3257:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v1)+1)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3269;
    D.Invoke(D.Target(2),3);
    Exit;
  B3269:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3274;
    D.Enter(9,D.Frame^);
    Exit;
  B3274:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 3281;
    D.Invoke(D.Target(2),7);
    Exit;
  B3281:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B3283, B3291, B3293, B3305, B3314, B3316, B3322, B3333, B3339, B3350, B3356, B3368, B3380, B3389, B3391, B3399, B3408;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3283: goto B3283;
      3291: goto B3291;
      3293: goto B3293;
      3305: goto B3305;
      3314: goto B3314;
      3316: goto B3316;
      3322: goto B3322;
      3333: goto B3333;
      3339: goto B3339;
      3350: goto B3350;
      3356: goto B3356;
      3368: goto B3368;
      3380: goto B3380;
      3389: goto B3389;
      3391: goto B3391;
      3399: goto B3399;
      3408: goto B3408;
    else D.Trap('invalid continuation') end;
  B3283:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3291;
    D.Invoke(D.Target(2),1);
    Exit;
  B3291:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(3293); goto B3293 end;
  B3293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 < 0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(3314); goto B3314 end end else begin D.Step(3305); goto B3305 end;
  B3305:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 32);
    D.ResultWord(v6);
    begin D.Step(3314); goto B3314 end;
  B3314:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3293); goto B3293 end else begin D.Step(3316); goto B3316 end;
  B3316:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(3399); goto B3399 end else begin D.Step(3322); goto B3322 end;
  B3322:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 38);
    if v6=0 then begin D.Step(3399); goto B3399 end else begin D.Step(3333); goto B3333 end;
  B3333:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    D.ResultWord(v1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3350); goto B3350 end end else begin D.Step(3339); goto B3339 end;
  B3339:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v4)];
    v7 := Ord(v6 <> 92);
    D.ResultWord(v7);
    begin D.Step(3350); goto B3350 end;
  B3350:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+0)] := v1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3368); goto B3368 end else begin D.Step(3356); goto B3356 end;
  B3356:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(38);
    begin D.Step(3408); goto B3408 end;
  B3368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 < 0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(3389); goto B3389 end end else begin D.Step(3380); goto B3380 end;
  B3380:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 32);
    D.ResultWord(v6);
    begin D.Step(3389); goto B3389 end;
  B3389:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3368); goto B3368 end else begin D.Step(3391); goto B3391 end;
  B3391:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(3408); goto B3408 end;
  B3399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    begin D.Step(3408); goto B3408 end;
  B3408:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B3416, B3425, B3435, B3450, B3454, B3456, B3477, B3479;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3416: goto B3416;
      3425: goto B3425;
      3435: goto B3435;
      3450: goto B3450;
      3454: goto B3454;
      3456: goto B3456;
      3477: goto B3477;
      3479: goto B3479;
    else D.Trap('invalid continuation') end;
  B3416:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3425;
    D.Enter(10,D.Frame^);
    Exit;
  B3425:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(3479); goto B3479 end else begin D.Step(3435); goto B3435 end;
  B3435:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 3450;
    D.Enter(7,D.Frame^);
    Exit;
  B3450:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3456); goto B3456 end else begin D.Step(3454); goto B3454 end;
  B3454:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3456:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v2)+1)];
    D.Store(v4);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v5 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v9) - (v10));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 3477;
    D.Invoke(D.Target(2),9);
    Exit;
  B3477:
    D.Release(2);
    begin D.Step(3479); goto B3479 end;
  B3479:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B3488, B3499, B3513, B3518, B3523, B3525, B3532, B3535;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3488: goto B3488;
      3499: goto B3499;
      3513: goto B3513;
      3518: goto B3518;
      3523: goto B3523;
      3525: goto B3525;
      3532: goto B3532;
      3535: goto B3535;
    else D.Trap('invalid continuation') end;
  B3488:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    if v3=0 then begin D.Step(3535); goto B3535 end else begin D.Step(3499); goto B3499 end;
  B3499:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v4);
    PC := 3513;
    D.Invoke(D.Target(5),21);
    Exit;
  B3513:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(3525); goto B3525 end else begin D.Step(3518); goto B3518 end;
  B3518:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3523;
    D.Invoke(D.Target(1),58);
    Exit;
  B3523:
    begin D.Step(3532); goto B3532 end;
  B3525:
    v1 := D.Pool()+160;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3532;
    D.Invoke(D.Target(1),58);
    Exit;
  B3532:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+14)] := 0;
    begin D.Step(3535); goto B3535 end;
  B3535:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B3536, B3539, B3544, B3551, B3561, B3566, B3571, B3579, B3581, B3588, B3605, B3612, B3618, B3620, B3621, B3626, B3637, B3641, B3642;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3536: goto B3536;
      3539: goto B3539;
      3544: goto B3544;
      3551: goto B3551;
      3561: goto B3561;
      3566: goto B3566;
      3571: goto B3571;
      3579: goto B3579;
      3581: goto B3581;
      3588: goto B3588;
      3605: goto B3605;
      3612: goto B3612;
      3618: goto B3618;
      3620: goto B3620;
      3621: goto B3621;
      3626: goto B3626;
      3637: goto B3637;
      3641: goto B3641;
      3642: goto B3642;
    else D.Trap('invalid continuation') end;
  B3536:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(3539); goto B3539 end;
  B3539:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3566); goto B3566 end else begin D.Step(3544); goto B3544 end;
  B3544:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(3566); goto B3566 end else begin D.Step(3551); goto B3551 end;
  B3551:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 47);
    if v5=0 then begin D.Step(3566); goto B3566 end else begin D.Step(3561); goto B3561 end;
  B3561:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3539); goto B3539 end;
  B3566:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3579); goto B3579 end end else begin D.Step(3571); goto B3571 end;
  B3571:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 47);
    D.ResultWord(v5);
    begin D.Step(3579); goto B3579 end;
  B3579:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3605); goto B3605 end else begin D.Step(3581); goto B3581 end;
  B3581:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3588;
    D.Invoke(D.Target(2),3);
    Exit;
  B3588:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+161;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    D.Words[D.Check(Int64(v7)+14)] := 0;
    D.ReturnFrame();
    Exit;
  B3605:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3612;
    D.Invoke(D.Target(1),55);
    Exit;
  B3612:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3618;
    D.Enter(13,D.Frame^);
    Exit;
  B3618:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3621); goto B3621 end else begin D.Step(3620); goto B3620 end;
  B3620:
    D.ReturnFrame();
    Exit;
  B3621:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3626;
    D.Invoke(D.Target(1),58);
    Exit;
  B3626:
    v1 := D.Pool()+162;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3637;
    D.Enter(13,D.Frame^);
    Exit;
  B3637:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(3642); goto B3642 end else begin D.Step(3641); goto B3641 end;
  B3641:
    D.ReturnFrame();
    Exit;
  B3642:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    D.Words[D.Check(Int64(v2)+14)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B3647, B3660, B3666, B3675, B3687, B3689, B3695, B3707, B3708, B3716, B3720, B3722, B3727, B3751, B3757, B3765;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3647: goto B3647;
      3660: goto B3660;
      3666: goto B3666;
      3675: goto B3675;
      3687: goto B3687;
      3689: goto B3689;
      3695: goto B3695;
      3707: goto B3707;
      3708: goto B3708;
      3716: goto B3716;
      3720: goto B3720;
      3722: goto B3722;
      3727: goto B3727;
      3751: goto B3751;
      3757: goto B3757;
      3765: goto B3765;
    else D.Trap('invalid continuation') end;
  B3647:
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Pool()+167;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3660); goto B3660 end;
  B3660:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 31);
    if v2=0 then begin D.Step(3695); goto B3695 end else begin D.Step(3666); goto B3666 end;
  B3666:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if v4=0 then begin D.Step(3695); goto B3695 end else begin D.Step(3675); goto B3675 end;
  B3675:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4 = 46);
    if v5=0 then begin D.Step(3689); goto B3689 end else begin D.Step(3687); goto B3687 end;
  B3687:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(3689); goto B3689 end;
  B3689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(3660); goto B3660 end;
  B3695:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(3708); goto B3708 end else begin D.Step(3707); goto B3707 end;
  B3707:
    D.ReturnFrame();
    Exit;
  B3708:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 > 31);
    if v4=0 then begin D.Step(3720); goto B3720 end else begin D.Step(3716); goto B3716 end;
  B3716:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+31);
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(3720); goto B3720 end;
  B3720:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(3722); goto B3722 end;
  B3722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3751); goto B3751 end else begin D.Step(3727); goto B3727 end;
  B3727:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+5)] := v11;
    begin D.Step(3722); goto B3722 end;
  B3751:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 31);
    if v2=0 then begin D.Step(3765); goto B3765 end else begin D.Step(3757); goto B3757 end;
  B3757:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    begin D.Step(3765); goto B3765 end;
  B3765:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    if (v5<0) or (v5>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v5)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B3776, B3797, B3803, B3807, B3809, B3811, B3812, B3830, B3837, B3839, B3850, B3852, B3879, B3881, B3886, B3890, B3919, B3925, B3929, B3930, B3962, B3971;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      3776: goto B3776;
      3797: goto B3797;
      3803: goto B3803;
      3807: goto B3807;
      3809: goto B3809;
      3811: goto B3811;
      3812: goto B3812;
      3830: goto B3830;
      3837: goto B3837;
      3839: goto B3839;
      3850: goto B3850;
      3852: goto B3852;
      3879: goto B3879;
      3881: goto B3881;
      3886: goto B3886;
      3890: goto B3890;
      3919: goto B3919;
      3925: goto B3925;
      3929: goto B3929;
      3930: goto B3930;
      3962: goto B3962;
      3971: goto B3971;
    else D.Trap('invalid continuation') end;
  B3776:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(5),6);
    v3 := D.ExternalWord(D.Target(4),1);
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(v5);
    PC := 3797;
    D.Invoke(D.Target(5),21);
    Exit;
  B3797:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(3807); goto B3807 end end else begin D.Step(3803); goto B3803 end;
  B3803:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(3807); goto B3807 end;
  B3807:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3812); goto B3812 end else begin D.Step(3809); goto B3809 end;
  B3809:
    D.ResultWord(7);
    PC := 3811;
    D.Enter(14,D.Frame^);
    Exit;
  B3811:
    D.ReturnFrame();
    Exit;
  B3812:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := LongInt(Int64(v4) + (4));
    v8 := SarLongInt(v7,2 and 31);
    D.ForwardWords(v2,v3,v8);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    v11 := D.Words[D.Check(Int64(v10)+14)];
    v12 := Ord(v11=0);
    if v12<>0 then begin D.ResultWord(1); begin D.Step(3837); goto B3837 end end else begin D.Step(3830); goto B3830 end;
  B3830:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Pool()+168;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    D.ResultWord(v6);
    begin D.Step(3837); goto B3837 end;
  B3837:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3852); goto B3852 end else begin D.Step(3839); goto B3839 end;
  B3839:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(31);
    PC := 3850;
    D.Invoke(D.Target(2),3);
    Exit;
  B3850:
    begin D.Step(3881); goto B3881 end;
  B3852:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(Int64(v2)+0)] := v6;
    v7 := D.Pool()+169;
    D.ResultWord(v7);
    D.ResultWord(3);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 3879;
    D.Invoke(D.Target(2),5);
    Exit;
  B3879:
    D.Release(3);
    begin D.Step(3881); goto B3881 end;
  B3881:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    if v3=0 then begin D.Step(3890); goto B3890 end else begin D.Step(3886); goto B3886 end;
  B3886:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    PC := 3890;
    D.Enter(43,v2);
    Exit;
  B3890:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := LongInt(Int64(v3) + (12));
    D.ForwardWords(v1,v4,2);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    v7 := LongInt(Int64(v6) + (12));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(v8)];
    v10 := LongInt(Int64(v9) + (13));
    v11 := -(1);
    D.Words[D.Check(Int64(v10)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.SaveValues();
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+8)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+7)];
    D.ResultWord(v14);
    D.ResultWord(v16);
    PC := 3919;
    D.Invoke(D.Target(2),1);
    Exit;
  B3919:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := LongInt(Int64(v4) + (6));
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 3925;
    D.Enter(7,D.Frame^);
    Exit;
  B3925:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3930); goto B3930 end else begin D.Step(3929); goto B3929 end;
  B3929:
    D.ReturnFrame();
    Exit;
  B3930:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.Words[D.Check(Int64(v2)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    v8 := D.Words[D.Check(Int64(v7)+13)];
    D.Words[D.Check(Int64(v2)+0)] := v8;
    v9 := D.Pool()+170;
    D.ResultWord(v9);
    D.ResultWord(9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+1)] := v13;
    D.RestoreValues(v10);
    D.ResultWord(1);
    PC := 3962;
    D.Invoke(D.Target(2),4);
    Exit;
  B3962:
    D.Release(4);
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3971;
    D.Enter(7,D.Frame^);
    Exit;
  B3971:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B3972, B3990, B3994, B3996, B3998, B4006, B4008, B4010, B4018, B4026, B4028, B4036, B4045, B4050, B4058, B4060, B4068, B4078, B4081, B4105, B4120, B4127, B4132, B4134, B4136, B4168, B4177, B4179;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3972: goto B3972;
      3990: goto B3990;
      3994: goto B3994;
      3996: goto B3996;
      3998: goto B3998;
      4006: goto B4006;
      4008: goto B4008;
      4010: goto B4010;
      4018: goto B4018;
      4026: goto B4026;
      4028: goto B4028;
      4036: goto B4036;
      4045: goto B4045;
      4050: goto B4050;
      4058: goto B4058;
      4060: goto B4060;
      4068: goto B4068;
      4078: goto B4078;
      4081: goto B4081;
      4105: goto B4105;
      4120: goto B4120;
      4127: goto B4127;
      4132: goto B4132;
      4134: goto B4134;
      4136: goto B4136;
      4168: goto B4168;
      4177: goto B4177;
      4179: goto B4179;
    else D.Trap('invalid continuation') end;
  B3972:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(31);
    PC := 3990;
    D.Enter(45,D.Frame^);
    Exit;
  B3990:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3996); goto B3996 end else begin D.Step(3994); goto B3994 end;
  B3994:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3996:
    PC := 3998;
    D.Enter(46,D.Frame^);
    Exit;
  B3998:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+173;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4010); goto B4010 end else begin D.Step(4006); goto B4006 end;
  B4006:
    PC := 4008;
    D.Enter(47,D.Frame^);
    Exit;
  B4008:
    begin D.Step(4179); goto B4179 end;
  B4010:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+174;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4028); goto B4028 end else begin D.Step(4018); goto B4018 end;
  B4018:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 4026;
    D.Invoke(D.Target(2),3);
    Exit;
  B4026:
    begin D.Step(4179); goto B4179 end;
  B4028:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+176;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4177); goto B4177 end else begin D.Step(4036); goto B4036 end;
  B4036:
    v1 := D.ExternalWord(D.Target(5),7);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 4045;
    D.Invoke(D.Target(5),18);
    Exit;
  B4045:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(4060); goto B4060 end else begin D.Step(4050); goto B4050 end;
  B4050:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 4058;
    D.Invoke(D.Target(2),3);
    Exit;
  B4058:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4060:
    v1 := D.ExternalWord(D.Target(5),3);
    v2 := Ord(v1 <> 143);
    if v2=0 then begin D.Step(4081); goto B4081 end else begin D.Step(4068); goto B4068 end;
  B4068:
    v1 := D.Pool()+177;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4078;
    D.Enter(12,D.Frame^);
    Exit;
  B4078:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B4081:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+181;
    D.ResultWord(v5);
    D.ResultWord(5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 4105;
    D.Invoke(D.Target(2),4);
    Exit;
  B4105:
    D.Release(3);
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+11);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Pool()+183;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 4120;
    D.Invoke(D.Target(1),63);
    Exit;
  B4120:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),8);
    if v1=0 then begin D.Step(4136); goto B4136 end else begin D.Step(4127); goto B4127 end;
  B4127:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 4132;
    D.Invoke(D.Target(1),3);
    Exit;
  B4132:
    PC := 4134;
    D.Enter(47,D.Frame^);
    Exit;
  B4134:
    begin D.Step(4179); goto B4179 end;
  B4136:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+184;
    D.ResultWord(v4);
    D.ResultWord(29);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 4168;
    D.Invoke(D.Target(2),4);
    Exit;
  B4168:
    D.Release(5);
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(4)] := 143;
    begin D.Step(4179); goto B4179 end;
  B4177:
    D.ResultWord(3);
    PC := 4179;
    D.Enter(14,D.Frame^);
    Exit;
  B4179:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B4182, B4203, B4210, B4236, B4252, B4268, B4272, B4273, B4285, B4291, B4305, B4321, B4325, B4326, B4352, B4368, B4384, B4388, B4389, B4391, B4396, B4415, B4419, B4423, B4424, B4429, B4437, B4442, B4450, B4452, B4455, B4473, B4479, B4480, B4485, B4495, B4499, B4503;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4182: goto B4182;
      4203: goto B4203;
      4210: goto B4210;
      4236: goto B4236;
      4252: goto B4252;
      4268: goto B4268;
      4272: goto B4272;
      4273: goto B4273;
      4285: goto B4285;
      4291: goto B4291;
      4305: goto B4305;
      4321: goto B4321;
      4325: goto B4325;
      4326: goto B4326;
      4352: goto B4352;
      4368: goto B4368;
      4384: goto B4384;
      4388: goto B4388;
      4389: goto B4389;
      4391: goto B4391;
      4396: goto B4396;
      4415: goto B4415;
      4419: goto B4419;
      4423: goto B4423;
      4424: goto B4424;
      4429: goto B4429;
      4437: goto B4437;
      4442: goto B4442;
      4450: goto B4450;
      4452: goto B4452;
      4455: goto B4455;
      4473: goto B4473;
      4479: goto B4479;
      4480: goto B4480;
      4485: goto B4485;
      4495: goto B4495;
      4499: goto B4499;
      4503: goto B4503;
    else D.Trap('invalid continuation') end;
  B4182:
    D.SaveValues();
    D.Reserve(10);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.ExternalWord(D.Target(4),1);
    v5 := D.Check(Int64(v4)+36);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(5);
    PC := 4203;
    D.Invoke(D.Target(5),24);
    Exit;
  B4203:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 4210;
    D.Invoke(D.Target(5),14);
    Exit;
  B4210:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 7;
    v4 := D.Pool()+192;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 4236;
    D.Invoke(D.Target(2),4);
    Exit;
  B4236:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := D.Check(Int64(v2)+46);
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 4252;
    D.Invoke(D.Target(5),20);
    Exit;
  B4252:
    D.Release(1);
    v1 := D.Pool()+193;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(4),1);
    v4 := D.Check(Int64(v3)+46);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4268;
    D.Enter(12,D.Frame^);
    Exit;
  B4268:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(4273); goto B4273 end else begin D.Step(4272); goto B4272 end;
  B4272:
    D.ReturnFrame();
    Exit;
  B4273:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := D.Check(Int64(v2)+44);
    v4 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 4285;
    D.Invoke(D.Target(5),21);
    Exit;
  B4285:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4326); goto B4326 end else begin D.Step(4291); goto B4291 end;
  B4291:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := D.Check(Int64(v2)+44);
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 4305;
    D.Invoke(D.Target(5),20);
    Exit;
  B4305:
    D.Release(1);
    v1 := D.Pool()+197;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(4),1);
    v4 := D.Check(Int64(v3)+44);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4321;
    D.Enter(12,D.Frame^);
    Exit;
  B4321:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(4326); goto B4326 end else begin D.Step(4325); goto B4325 end;
  B4325:
    D.ReturnFrame();
    Exit;
  B4326:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 7;
    v4 := D.Pool()+201;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 4352;
    D.Invoke(D.Target(2),4);
    Exit;
  B4352:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := D.Check(Int64(v2)+49);
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 4368;
    D.Invoke(D.Target(5),20);
    Exit;
  B4368:
    D.Release(1);
    v1 := D.Pool()+202;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(4),1);
    v4 := D.Check(Int64(v3)+49);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4384;
    D.Enter(12,D.Frame^);
    Exit;
  B4384:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(4389); goto B4389 end else begin D.Step(4388); goto B4388 end;
  B4388:
    D.ReturnFrame();
    Exit;
  B4389:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(4391); goto B4391 end;
  B4391:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4503); goto B4503 end else begin D.Step(4396); goto B4396 end;
  B4396:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+8);
    v5 := D.Check(D.Frame^+9);
    v6 := D.Check(D.Frame^+10);
    v7 := D.Check(D.Frame^+11);
    v8 := D.Check(D.Frame^+16);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4415;
    D.Enter(20,D.Frame^);
    Exit;
  B4415:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(4503); goto B4503 end else begin D.Step(4419); goto B4419 end;
  B4419:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4424); goto B4424 end else begin D.Step(4423); goto B4423 end;
  B4423:
    D.ReturnFrame();
    Exit;
  B4424:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(4437); goto B4437 end end else begin D.Step(4429); goto B4429 end;
  B4429:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    D.ResultWord(v5);
    begin D.Step(4437); goto B4437 end;
  B4437:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4450); goto B4450 end end else begin D.Step(4442); goto B4442 end;
  B4442:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 92);
    D.ResultWord(v5);
    begin D.Step(4450); goto B4450 end;
  B4450:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4455); goto B4455 end else begin D.Step(4452); goto B4452 end;
  B4452:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4455); goto B4455 end;
  B4455:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 4473;
    D.Enter(26,D.Frame^);
    Exit;
  B4473:
    D.Release(3);
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4480); goto B4480 end else begin D.Step(4479); goto B4479 end;
  B4479:
    D.ReturnFrame();
    Exit;
  B4480:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4499); goto B4499 end else begin D.Step(4485); goto B4485 end;
  B4485:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(4499); goto B4499 end else begin D.Step(4495); goto B4495 end;
  B4495:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(4499); goto B4499 end;
  B4499:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(4391); goto B4391 end;
  B4503:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine50;
  label B4504, B4512, B4518;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4504: goto B4504;
      4512: goto B4512;
      4518: goto B4518;
    else D.Trap('invalid continuation') end;
  B4504:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.ExternalWord(D.Target(5),5);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(4518); goto B4518 end else begin D.Step(4512); goto B4512 end;
  B4512:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 4518;
    D.Invoke(D.Target(5),6);
    Exit;
  B4518:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine49;
  label B4519, B4532, B4535, B4537, B4538, B4547, B4557, B4561, B4562, B4571, B4574, B4576, B4606, B4619, B4623, B4625, B4626, B4635, B4646;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      4519: goto B4519;
      4532: goto B4532;
      4535: goto B4535;
      4537: goto B4537;
      4538: goto B4538;
      4547: goto B4547;
      4557: goto B4557;
      4561: goto B4561;
      4562: goto B4562;
      4571: goto B4571;
      4574: goto B4574;
      4576: goto B4576;
      4606: goto B4606;
      4619: goto B4619;
      4623: goto B4623;
      4625: goto B4625;
      4626: goto B4626;
      4635: goto B4635;
      4646: goto B4646;
    else D.Trap('invalid continuation') end;
  B4519:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.ExternalWord(D.Target(4),1);
    v2 := D.Check(Int64(v1)+44);
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 4532;
    D.Enter(11,D.Frame^);
    Exit;
  B4532:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4538); goto B4538 end else begin D.Step(4535); goto B4535 end;
  B4535:
    D.ResultWord(4);
    PC := 4537;
    D.Enter(14,D.Frame^);
    Exit;
  B4537:
    D.ReturnFrame();
    Exit;
  B4538:
    v1 := D.Check(D.Frame^+6);
    v2 := D.ExternalWord(D.Target(5),7);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4547;
    D.Invoke(D.Target(5),5);
    Exit;
  B4547:
    v1 := D.Pool()+206;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4557;
    D.Enter(12,D.Frame^);
    Exit;
  B4557:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(4562); goto B4562 end else begin D.Step(4561); goto B4561 end;
  B4561:
    D.ReturnFrame();
    Exit;
  B4562:
    v1 := D.ExternalWord(D.Target(4),1);
    v2 := D.Check(Int64(v1)+25);
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 4571;
    D.Enter(11,D.Frame^);
    Exit;
  B4571:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4576); goto B4576 end else begin D.Step(4574); goto B4574 end;
  B4574:
    D.Words[D.Check(D.Frame^+4)] := 4;
    begin D.Step(4576); goto B4576 end;
  B4576:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    D.Words[D.Check(Int64(v1)+3)] := v6;
    D.Words[D.Check(Int64(v1)+2)] := 31;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+11)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Cardinal(v11) shl (8 and 31));
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+12)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+13)];
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(v16);
    PC := 4606;
    D.Invoke(D.Target(5),2);
    Exit;
  B4606:
    D.Release(4);
    v1 := D.Pool()+210;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4619;
    D.Enter(12,D.Frame^);
    Exit;
  B4619:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(4626); goto B4626 end else begin D.Step(4623); goto B4623 end;
  B4623:
    PC := 4625;
    D.Enter(50,D.Frame^);
    Exit;
  B4625:
    D.ReturnFrame();
    Exit;
  B4626:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Global(5);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v4);
    PC := 4635;
    D.Invoke(D.Target(5),14);
    Exit;
  B4635:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 4646;
    D.Enter(48,v9);
    Exit;
  B4646:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine51;
  label B4647, B4653, B4662, B4668, B4677, B4683, B4692, B4695;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4647: goto B4647;
      4653: goto B4653;
      4662: goto B4662;
      4668: goto B4668;
      4677: goto B4677;
      4683: goto B4683;
      4692: goto B4692;
      4695: goto B4695;
    else D.Trap('invalid continuation') end;
  B4647:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4662); goto B4662 end else begin D.Step(4653); goto B4653 end;
  B4653:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (11));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 4662;
    D.Enter(7,D.Frame^);
    Exit;
  B4662:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4677); goto B4677 end else begin D.Step(4668); goto B4668 end;
  B4668:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (9));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 4677;
    D.Enter(7,D.Frame^);
    Exit;
  B4677:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4692); goto B4692 end else begin D.Step(4683); goto B4683 end;
  B4683:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (13));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 4692;
    D.Enter(7,D.Frame^);
    Exit;
  B4692:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 4695;
    D.Enter(43,v1);
    Exit;
  B4695:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine52;
  label B4696, B4713, B4715, B4732, B4734;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4696: goto B4696;
      4713: goto B4713;
      4715: goto B4715;
      4732: goto B4732;
      4734: goto B4734;
    else D.Trap('invalid continuation') end;
  B4696:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (11));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v6 := D.Words[D.Global(2)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(4715); goto B4715 end else begin D.Step(4713); goto B4713 end;
  B4713:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4715:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (9));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v6 := D.Words[D.Global(2)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(4734); goto B4734 end else begin D.Step(4732); goto B4732 end;
  B4732:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4734:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (13));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v6 := D.Words[D.Global(2)];
    v7 := Ord(v6=0);
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B4750, B4775, B4777, B4785, B4787, B4789, B4790, B4797, B4802, B4804, B4806, B4807, B4815, B4817, B4819, B4820, B4829, B4831, B4833, B4834, B4836, B4838;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4750: goto B4750;
      4775: goto B4775;
      4777: goto B4777;
      4785: goto B4785;
      4787: goto B4787;
      4789: goto B4789;
      4790: goto B4790;
      4797: goto B4797;
      4802: goto B4802;
      4804: goto B4804;
      4806: goto B4806;
      4807: goto B4807;
      4815: goto B4815;
      4817: goto B4817;
      4819: goto B4819;
      4820: goto B4820;
      4829: goto B4829;
      4831: goto B4831;
      4833: goto B4833;
      4834: goto B4834;
      4836: goto B4836;
      4838: goto B4838;
    else D.Trap('invalid continuation') end;
  B4750:
    D.SaveValues();
    D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+15)] := v4;
    D.Words[D.Check(D.Frame^+14)] := 0;
    PC := 4775;
    D.Enter(52,D.Frame^);
    Exit;
  B4775:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(4785); goto B4785 end end else begin D.Step(4777); goto B4777 end;
  B4777:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4785;
    D.Enter(39,D.Frame^);
    Exit;
  B4785:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4790); goto B4790 end else begin D.Step(4787); goto B4787 end;
  B4787:
    PC := 4789;
    D.Enter(51,D.Frame^);
    Exit;
  B4789:
    D.ReturnFrame();
    Exit;
  B4790:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4797;
    D.Enter(41,D.Frame^);
    Exit;
  B4797:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4807); goto B4807 end else begin D.Step(4802); goto B4802 end;
  B4802:
    D.ResultWord(6);
    PC := 4804;
    D.Enter(14,D.Frame^);
    Exit;
  B4804:
    PC := 4806;
    D.Enter(51,D.Frame^);
    Exit;
  B4806:
    D.ReturnFrame();
    Exit;
  B4807:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4815;
    D.Enter(42,D.Frame^);
    Exit;
  B4815:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4820); goto B4820 end else begin D.Step(4817); goto B4817 end;
  B4817:
    PC := 4819;
    D.Enter(51,D.Frame^);
    Exit;
  B4819:
    D.ReturnFrame();
    Exit;
  B4820:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    PC := 4829;
    D.Enter(44,D.Frame^);
    Exit;
  B4829:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4834); goto B4834 end else begin D.Step(4831); goto B4831 end;
  B4831:
    PC := 4833;
    D.Enter(51,D.Frame^);
    Exit;
  B4833:
    D.ReturnFrame();
    Exit;
  B4834:
    PC := 4836;
    D.Enter(49,D.Frame^);
    Exit;
  B4836:
    PC := 4838;
    D.Enter(51,D.Frame^);
    Exit;
  B4838:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine53;
  label B4839, B4867, B4872, B4878, B4889, B4893, B4895, B4902, B4926, B4944, B4951, B4955, B4956, B4959, B4963, B4965, B4969, B4979, B4983, B4985, B4988, B4997, B4999, B5008, B5012, B5016, B5018, B5030, B5035, B5044, B5046, B5051, B5057, B5065, B5071, B5079, B5085, B5090;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4839: goto B4839;
      4867: goto B4867;
      4872: goto B4872;
      4878: goto B4878;
      4889: goto B4889;
      4893: goto B4893;
      4895: goto B4895;
      4902: goto B4902;
      4926: goto B4926;
      4944: goto B4944;
      4951: goto B4951;
      4955: goto B4955;
      4956: goto B4956;
      4959: goto B4959;
      4963: goto B4963;
      4965: goto B4965;
      4969: goto B4969;
      4979: goto B4979;
      4983: goto B4983;
      4985: goto B4985;
      4988: goto B4988;
      4997: goto B4997;
      4999: goto B4999;
      5008: goto B5008;
      5012: goto B5012;
      5016: goto B5016;
      5018: goto B5018;
      5030: goto B5030;
      5035: goto B5035;
      5044: goto B5044;
      5046: goto B5046;
      5051: goto B5051;
      5057: goto B5057;
      5065: goto B5065;
      5071: goto B5071;
      5079: goto B5079;
      5085: goto B5085;
      5090: goto B5090;
    else D.Trap('invalid continuation') end;
  B4839:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.ExternalWord(D.Target(5),6);
    v6 := D.ExternalWord(D.Target(4),1);
    v7 := D.Check(Int64(v6)+51);
    v8 := D.Check(D.Frame^+11);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(7);
    D.ResultWord(v8);
    PC := 4867;
    D.Invoke(D.Target(5),21);
    Exit;
  B4867:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.ResultWord(0); begin D.Step(4878); goto B4878 end end else begin D.Step(4872); goto B4872 end;
  B4872:
    v1 := D.Pool()+214;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(4878); goto B4878 end;
  B4878:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+13)] := 1;
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4889;
    D.Enter(38,D.Frame^);
    Exit;
  B4889:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4895); goto B4895 end else begin D.Step(4893); goto B4893 end;
  B4893:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4895:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 4902;
    D.Invoke(D.Target(5),14);
    Exit;
  B4902:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 7;
    v4 := D.Pool()+215;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 4926;
    D.Invoke(D.Target(2),4);
    Exit;
  B4926:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(5),6);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := D.Check(Int64(v2)+48);
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 4944;
    D.Invoke(D.Target(5),20);
    Exit;
  B4944:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(4);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4956); goto B4956 end end else begin D.Step(4951); goto B4951 end;
  B4951:
    D.SaveValues();
    PC := 4955;
    D.Invoke(D.Target(4),7);
    Exit;
  B4955:
    v1 := D.Argument();
    D.RestoreValues(v1);
    begin D.Step(4956); goto B4956 end;
  B4956:
    PC := 4959;
    D.Invoke(D.Target(5),15);
    Exit;
  B4959:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4965); goto B4965 end else begin D.Step(4963); goto B4963 end;
  B4963:
    PC := 4965;
    D.Enter(18,D.Frame^);
    Exit;
  B4965:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4969;
    D.Invoke(D.Target(5),3);
    Exit;
  B4969:
    v1 := D.Pool()+216;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4979;
    D.Enter(12,D.Frame^);
    Exit;
  B4979:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(4985); goto B4985 end else begin D.Step(4983); goto B4983 end;
  B4983:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4985:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(4999); goto B4999 end else begin D.Step(4988); goto B4988 end;
  B4988:
    v1 := D.Words[D.Global(6)];
    v2 := v1 or (1);
    D.Words[D.Global(6)] := v2;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    PC := 4997;
    D.Invoke(D.Target(5),6);
    Exit;
  B4997:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4999:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+7);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 5008;
    D.Enter(30,D.Frame^);
    Exit;
  B5008:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5016); goto B5016 end end else begin D.Step(5012); goto B5012 end;
  B5012:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 71);
    D.ResultWord(v2);
    begin D.Step(5016); goto B5016 end;
  B5016:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5046); goto B5046 end else begin D.Step(5018); goto B5018 end;
  B5018:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := D.Check(Int64(v2)+36);
    v4 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(5);
    D.ResultWord(v4);
    PC := 5030;
    D.Invoke(D.Target(5),21);
    Exit;
  B5030:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(5085); goto B5085 end else begin D.Step(5035); goto B5035 end;
  B5035:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5044;
    D.Invoke(D.Target(2),3);
    Exit;
  B5044:
    begin D.Step(5085); goto B5085 end;
  B5046:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5085); goto B5085 end else begin D.Step(5051); goto B5051 end;
  B5051:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 77);
    if v2=0 then begin D.Step(5065); goto B5065 end else begin D.Step(5057); goto B5057 end;
  B5057:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := v2 or (2);
    D.Words[D.Global(6)] := v3;
    begin D.Step(5085); goto B5085 end;
  B5065:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 80);
    if v2=0 then begin D.Step(5079); goto B5079 end else begin D.Step(5071); goto B5071 end;
  B5071:
    v1 := D.Words[D.Global(6)];
    v2 := v1 or (2);
    D.Words[D.Global(6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(4)] := v3;
    begin D.Step(5085); goto B5085 end;
  B5079:
    v1 := D.Words[D.Global(6)];
    v2 := v1 or (4);
    D.Words[D.Global(6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(4)] := v3;
    begin D.Step(5085); goto B5085 end;
  B5085:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 5090;
    D.Invoke(D.Target(5),6);
    Exit;
  B5090:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine54;
  label B5092, B5101, B5106, B5112, B5114, B5116, B5120, B5122, B5124, B5128, B5130, B5132, B5142, B5146, B5148, B5150, B5155, B5165, B5172, B5179, B5183;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5092: goto B5092;
      5101: goto B5101;
      5106: goto B5106;
      5112: goto B5112;
      5114: goto B5114;
      5116: goto B5116;
      5120: goto B5120;
      5122: goto B5122;
      5124: goto B5124;
      5128: goto B5128;
      5130: goto B5130;
      5132: goto B5132;
      5142: goto B5142;
      5146: goto B5146;
      5148: goto B5148;
      5150: goto B5150;
      5155: goto B5155;
      5165: goto B5165;
      5172: goto B5172;
      5179: goto B5179;
      5183: goto B5183;
    else D.Trap('invalid continuation') end;
  B5092:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5101;
    D.Enter(9,D.Frame^);
    Exit;
  B5101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5112); goto B5112 end end else begin D.Step(5106); goto B5106 end;
  B5106:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(13)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(5112); goto B5112 end;
  B5112:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5116); goto B5116 end else begin D.Step(5114); goto B5114 end;
  B5114:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5116:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5120;
    D.Enter(34,D.Frame^);
    Exit;
  B5120:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5124); goto B5124 end else begin D.Step(5122); goto B5122 end;
  B5122:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5124:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5128;
    D.Enter(29,D.Frame^);
    Exit;
  B5128:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5132); goto B5132 end else begin D.Step(5130); goto B5130 end;
  B5130:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5132:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(13)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 92);
    if v5=0 then begin D.Step(5150); goto B5150 end else begin D.Step(5142); goto B5142 end;
  B5142:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5146;
    D.Enter(32,D.Frame^);
    Exit;
  B5146:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5179); goto B5179 end else begin D.Step(5148); goto B5148 end;
  B5148:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(5179); goto B5179 end else begin D.Step(5155); goto B5155 end;
  B5155:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(13)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    if v5=0 then begin D.Step(5179); goto B5179 end else begin D.Step(5165); goto B5165 end;
  B5165:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(13)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(5179); goto B5179 end else begin D.Step(5172); goto B5172 end;
  B5172:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(13)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    begin D.Step(5179); goto B5179 end;
  B5179:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5183;
    D.Enter(53,D.Frame^);
    Exit;
  B5183:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B5184, B5190, B5207, B5209, B5211;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5184: goto B5184;
      5190: goto B5190;
      5207: goto B5207;
      5209: goto B5209;
      5211: goto B5211;
    else D.Trap('invalid continuation') end;
  B5184:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 5190;
    D.Enter(18,D.Frame^);
    Exit;
  B5190:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+218;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Global(13)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5207;
    D.Invoke(D.Target(2),3);
    Exit;
  B5207:
    PC := 5209;
    D.Enter(54,D.Frame^);
    Exit;
  B5209:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5207); goto B5207 end else begin D.Step(5211); goto B5211 end;
  B5211:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine55;
  label B5212, B5214;
  begin
    case PC of
      5212: goto B5212;
      5214: goto B5214;
    else D.Trap('invalid continuation') end;
  B5212:
    PC := 5214;
    D.Enter(19,D.Frame^);
    Exit;
  B5214:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine56;
  label B5215, B5231, B5256, B5275, B5291, B5296, B5309, B5311, B5313, B5317, B5334, B5336, B5344, B5350, B5352, B5377, B5396;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5215: goto B5215;
      5231: goto B5231;
      5256: goto B5256;
      5275: goto B5275;
      5291: goto B5291;
      5296: goto B5296;
      5309: goto B5309;
      5311: goto B5311;
      5313: goto B5313;
      5317: goto B5317;
      5334: goto B5334;
      5336: goto B5336;
      5344: goto B5344;
      5350: goto B5350;
      5352: goto B5352;
      5377: goto B5377;
      5396: goto B5396;
    else D.Trap('invalid continuation') end;
  B5215:
    D.Reserve(7);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    PC := 5231;
    D.Invoke(D.Target(5),7);
    Exit;
  B5231:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+219;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 5256;
    D.Invoke(D.Target(2),4);
    Exit;
  B5256:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(5),6);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := D.Check(Int64(v2)+46);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(79);
    D.ResultWord(1);
    PC := 5275;
    D.Invoke(D.Target(5),20);
    Exit;
  B5275:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := D.Check(Int64(v2)+44);
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 5291;
    D.Invoke(D.Target(5),21);
    Exit;
  B5291:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(5311); goto B5311 end else begin D.Step(5296); goto B5296 end;
  B5296:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5309;
    D.Invoke(D.Target(2),15);
    Exit;
  B5309:
    begin D.Step(5313); goto B5313 end;
  B5311:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(5313); goto B5313 end;
  B5313:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5336); goto B5336 end else begin D.Step(5317); goto B5317 end;
  B5317:
    v1 := D.ExternalWord(D.Target(5),6);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := D.Check(Int64(v2)+44);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(79);
    D.ResultWord(1);
    PC := 5334;
    D.Invoke(D.Target(5),20);
    Exit;
  B5334:
    D.Release(1);
    begin D.Step(5336); goto B5336 end;
  B5336:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5344;
    D.Invoke(D.Target(5),13);
    Exit;
  B5344:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5352); goto B5352 end else begin D.Step(5350); goto B5350 end;
  B5350:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(5352); goto B5352 end;
  B5352:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+220;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 5377;
    D.Invoke(D.Target(2),4);
    Exit;
  B5377:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(5),6);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := D.Check(Int64(v2)+49);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    D.ResultWord(79);
    D.ResultWord(1);
    PC := 5396;
    D.Invoke(D.Target(5),20);
    Exit;
  B5396:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine57;
  label B5399, B5405, B5420, B5425, B5429, B5431, B5437, B5442;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5399: goto B5399;
      5405: goto B5405;
      5420: goto B5420;
      5425: goto B5425;
      5429: goto B5429;
      5431: goto B5431;
      5437: goto B5437;
      5442: goto B5442;
    else D.Trap('invalid continuation') end;
  B5399:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 528;
    begin D.Step(5405); goto B5405 end;
  B5405:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (16));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Global(12);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := SarLongInt(v5,2 and 31);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 5420;
    D.Invoke(D.Target(11),4);
    Exit;
  B5420:
    v1 := D.ExternalWord(D.Target(11),2);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5429); goto B5429 end end else begin D.Step(5425); goto B5425 end;
  B5425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 80);
    D.ResultWord(v2);
    begin D.Step(5429); goto B5429 end;
  B5429:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5405); goto B5405 end else begin D.Step(5431); goto B5431 end;
  B5431:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 80);
    if v2=0 then begin D.Step(5442); goto B5442 end else begin D.Step(5437); goto B5437 end;
  B5437:
    D.ResultWord(78);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B5442:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Words[D.Global(13)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine58;
  label B5451, B5455, B5457, B5465, B5469, B5474, B5482, B5486, B5491, B5502, B5508, B5517, B5523, B5529, B5539;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5451: goto B5451;
      5455: goto B5455;
      5457: goto B5457;
      5465: goto B5465;
      5469: goto B5469;
      5474: goto B5474;
      5482: goto B5482;
      5486: goto B5486;
      5491: goto B5491;
      5502: goto B5502;
      5508: goto B5508;
      5517: goto B5517;
      5523: goto B5523;
      5529: goto B5529;
      5539: goto B5539;
    else D.Trap('invalid continuation') end;
  B5451:
    D.Reserve(1);
    PC := 5455;
    D.Enter(57,D.Frame^);
    Exit;
  B5455:
    PC := 5457;
    D.Enter(56,D.Frame^);
    Exit;
  B5457:
    v1 := D.Global(9);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 5465;
    D.Invoke(D.Target(7),1);
    Exit;
  B5465:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5474); goto B5474 end else begin D.Step(5469); goto B5469 end;
  B5469:
    D.ResultWord(128);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B5474:
    v1 := D.Global(10);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 5482;
    D.Invoke(D.Target(7),1);
    Exit;
  B5482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5491); goto B5491 end else begin D.Step(5486); goto B5486 end;
  B5486:
    D.ResultWord(128);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B5491:
    v1 := D.Global(7);
    v2 := D.ExternalWord(D.Target(4),1);
    v3 := LongInt(Int64(v2) + (9));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 5502;
    D.Invoke(D.Target(1),62);
    Exit;
  B5502:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5529); goto B5529 end else begin D.Step(5508); goto B5508 end;
  B5508:
    v1 := D.Global(7);
    v2 := D.Pool()+221;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 5517;
    D.Invoke(D.Target(1),60);
    Exit;
  B5517:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5529); goto B5529 end else begin D.Step(5523); goto B5523 end;
  B5523:
    v1 := D.ExternalWord(D.Target(1),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B5529:
    v1 := D.Token(0,16);
    D.Words[D.Global(11)] := v1;
    v2 := D.Token(0,55);
    D.ResultWord(v2);
    PC := 5539;
    D.Invoke(D.Target(4),6);
    Exit;
  B5539:
    D.Words[D.Global(8)] := 5;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 1;
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+222;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := -(1);
    D.Words[D.Global(5)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B5557, B5570;
  var v1: LongInt;
  begin
    case PC of
      5557: goto B5557;
      5570: goto B5570;
    else D.Trap('invalid continuation') end;
  B5557:
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(13)] := v1;
    PC := 5570;
    D.Enter(58,D.Frame^);
    Exit;
  B5570:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    236..248: Routine4;
    249..259: Routine5;
    260..270: Routine6;
    271..280: Routine7;
    281..357: Routine8;
    358..388: Routine9;
    389..422: Routine10;
    424..463: Routine11;
    465..535: Routine12;
    537..566: Routine13;
    570..642: Routine14;
    650..650: Routine15;
    656..656: Routine16;
    658..699: Routine17;
    700..713: Routine18;
    714..729: Routine19;
    730..758: Routine2;
    759..759: Routine3;
    763..1048: Routine20;
    1050..1179: Routine21;
    1180..1198: Routine22;
    1202..1245: Routine23;
    1249..1307: Routine24;
    1309..1452: Routine25;
    1453..1453: Routine27;
    1482..1512: Routine28;
    1513..1633: Routine26;
    1634..1938: Routine29;
    1941..2019: Routine31;
    2024..2212: Routine30;
    2213..2342: Routine33;
    2343..2451: Routine32;
    2453..2510: Routine35;
    2513..2657: Routine36;
    2660..2719: Routine37;
    2720..2808: Routine34;
    2810..2878: Routine40;
    2880..3281: Routine39;
    3283..3408: Routine41;
    3416..3479: Routine42;
    3488..3535: Routine43;
    3536..3642: Routine45;
    3647..3765: Routine46;
    3776..3971: Routine47;
    3972..4179: Routine44;
    4182..4503: Routine48;
    4504..4518: Routine50;
    4519..4646: Routine49;
    4647..4695: Routine51;
    4696..4734: Routine52;
    4750..4838: Routine38;
    4839..5090: Routine53;
    5092..5183: Routine54;
    5184..5211: Routine1;
    5212..5214: Routine55;
    5215..5396: Routine56;
    5399..5442: Routine57;
    5451..5539: Routine58;
    5557..5570: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

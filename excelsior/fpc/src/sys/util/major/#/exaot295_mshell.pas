unit ExAot295_mshell;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from #/mshell.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init295(var Image: TCodeModule);
procedure Run295(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init295(var Image: TCodeModule);
  const DataBytes: array[0..1667] of Byte = (
    109,115,104,101,108,108,0,0,32,37,37,115,92,110,0,0,32,37,37,115,92,110,0,0,120,0,0,0,108,111,111,107,
    117,112,40,34,37,115,34,41,0,0,0,0,114,0,0,0,99,104,109,111,100,101,40,34,37,115,34,41,0,0,0,0,
    0,0,0,0,92,110,35,101,114,114,111,114,32,105,110,32,108,105,110,101,32,37,100,92,110,0,0,0,116,111,111,32,
    108,111,110,103,32,115,116,114,105,110,103,32,105,110,32,102,105,108,101,92,110,0,0,0,103,101,116,95,99,104,40,34,
    37,115,34,41,0,0,0,0,73,70,32,0,69,76,83,69,32,0,0,0,87,72,73,76,69,32,0,0,82,69,80,69,
    65,84,32,0,76,79,79,80,32,0,0,0,72,65,76,84,32,0,0,0,61,32,0,0,62,32,0,0,60,32,0,0,
    40,32,0,0,37,100,32,0,115,104,101,108,108,32,99,111,109,109,97,110,100,32,0,0,84,72,69,78,32,0,0,0,
    69,78,68,32,0,0,0,0,68,79,32,0,85,78,84,73,76,32,0,0,69,88,73,84,32,0,0,0,69,78,68,32,
    79,70,32,70,73,76,69,0,35,32,0,0,62,61,32,0,60,61,32,0,41,32,0,0,34,37,115,34,0,0,0,0,
    98,111,111,108,101,97,110,32,101,120,112,114,101,115,115,105,111,110,0,0,36,42,32,0,85,32,78,32,75,32,78,32,
    79,32,87,32,78,0,0,0,211,2,0,0,91,3,0,0,222,2,0,0,102,3,0,0,233,2,0,0,113,3,0,0,
    244,2,0,0,124,3,0,0,255,2,0,0,135,3,0,0,10,3,0,0,146,3,0,0,21,3,0,0,157,3,0,0,
    32,3,0,0,168,3,0,0,43,3,0,0,179,3,0,0,54,3,0,0,190,3,0,0,65,3,0,0,201,3,0,0,
    80,3,0,0,228,3,0,0,240,3,0,0,240,3,0,0,240,3,0,0,240,3,0,0,240,3,0,0,240,3,0,0,
    240,3,0,0,240,3,0,0,216,3,0,0,92,110,35,101,114,114,111,114,32,97,116,32,37,100,46,37,100,92,110,0,
    92,110,0,0,92,110,35,101,114,114,111,114,32,97,116,32,37,100,46,37,100,92,110,0,35,117,110,101,120,112,101,99,
    116,101,100,32,115,121,109,98,111,108,58,32,0,0,0,0,92,110,0,0,92,110,35,101,114,114,111,114,32,97,116,32,
    37,100,46,37,100,92,110,0,35,115,121,109,98,111,108,32,34,0,0,0,34,32,119,97,115,32,101,120,112,101,99,116,
    101,100,92,110,0,0,0,0,92,110,0,0,0,0,0,0,35,32,0,0,45,45,32,105,108,108,101,103,97,108,32,110,
    117,109,98,101,114,0,0,0,92,110,0,0,91,121,47,110,93,63,0,0,37,99,92,110,0,0,0,0,35,99,108,111,
    115,101,32,100,101,108,105,109,105,116,101,114,32,111,102,32,115,116,114,105,110,103,32,109,105,115,115,101,100,0,0,0,
    35,0,0,0,63,0,0,0,63,32,0,0,42,0,0,0,35,116,111,111,32,108,111,110,103,32,97,114,103,117,109,101,
    110,116,32,34,36,37,100,34,0,0,0,0,0,0,0,0,0,0,0,0,35,116,111,111,32,108,111,110,103,32,115,116,
    114,105,110,103,32,69,110,118,105,114,111,110,109,101,110,116,46,34,37,115,34,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,37,115,92,110,0,0,0,0,35,105,108,108,101,103,97,108,32,110,117,109,98,101,114,0,73,70,0,0,
    84,72,69,78,0,0,0,0,69,76,83,69,0,0,0,0,69,78,68,0,87,72,73,76,69,0,0,0,68,79,0,0,
    82,69,80,69,65,84,0,0,85,78,84,73,76,0,0,0,76,79,79,80,0,0,0,0,69,88,73,84,0,0,0,0,
    72,65,76,84,0,0,0,0,103,101,116,95,115,121,40,0,41,92,110,0,27,9,0,0,217,8,0,0,67,9,0,0,
    67,9,0,0,67,9,0,0,27,9,0,0,203,8,0,0,208,8,0,0,67,9,0,0,67,9,0,0,67,9,0,0,
    67,9,0,0,67,9,0,0,67,9,0,0,34,9,0,0,34,9,0,0,34,9,0,0,34,9,0,0,34,9,0,0,
    34,9,0,0,34,9,0,0,34,9,0,0,34,9,0,0,34,9,0,0,67,9,0,0,67,9,0,0,251,8,0,0,
    213,8,0,0,221,8,0,0,112,117,115,104,40,0,0,0,44,32,34,37,99,34,41,92,110,0,0,0,112,111,112,40,
    0,0,0,0,44,32,34,37,99,34,41,92,110,0,0,0,76,11,0,0,90,11,0,0,104,11,0,0,111,11,0,0,
    83,11,0,0,97,11,0,0,144,11,0,0,156,11,0,0,168,11,0,0,174,11,0,0,150,11,0,0,162,11,0,0,
    0,0,0,0,37,115,92,110,0,0,0,0,35,99,111,109,112,97,114,105,110,103,32,111,112,101,114,97,116,105,111,110,
    32,109,105,115,115,101,100,0,114,101,97,100,40,34,37,115,34,41,0,0,40,13,0,0,113,13,0,0,113,13,0,0,
    113,13,0,0,62,13,0,0,113,13,0,0,84,13,0,0,69,88,73,84,32,111,117,116,32,111,102,32,76,79,79,80,
    0,0,0,0,214,14,0,0,85,15,0,0,226,14,0,0,4,15,0,0,8,15,0,0,85,15,0,0,40,15,0,0,
    60,15,0,0,20,15,0,0,76,15,0,0,80,15,0,0,249,14,0,0,85,15,0,0,85,15,0,0,85,15,0,0,
    85,15,0,0,85,15,0,0,85,15,0,0,230,14,0,0,243,14,0,0,85,15,0,0,85,15,0,0,210,14,0,0,
    0,0,0,0,99,108,111,115,101,40,34,37,115,34,41,0,0,0,0,0,0,0,0,0,32,32,34,109,115,104,101,108,
    108,34,32,45,32,99,111,109,109,97,110,100,32,102,105,108,101,115,32,105,110,116,101,114,112,114,101,116,105,110,103,32,
    117,116,105,108,105,116,121,32,40,99,41,32,75,82,79,78,79,83,92,110,117,115,97,103,101,58,92,110,32,32,32,109,
    115,104,101,108,108,32,60,99,111,109,109,97,110,100,95,102,105,108,101,95,110,97,109,101,32,123,32,97,114,103,117,109,
    101,110,116,32,125,92,110,92,110,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,72,97,100,121,44,32,79,99,116,32,49,55,32,49,57,57,48,46,92,110,0,0,0,0,99,16,0,0,
    176,0,0,0,253,0,0,0,28,1,0,0,67,1,0,0,97,1,0,0,106,1,0,0,128,1,0,0,132,1,0,0,
    200,1,0,0,91,2,0,0,44,2,0,0,193,2,0,0,251,3,0,0,33,4,0,0,77,4,0,0,127,4,0,0,
    174,4,0,0,250,4,0,0,64,5,0,0,179,5,0,0,29,7,0,0,235,6,0,0,76,8,0,0,201,10,0,0,
    13,11,0,0,58,11,0,0,124,11,0,0,186,11,0,0,164,14,0,0,232,11,0,0,255,11,0,0,36,12,0,0,
    211,12,0,0,126,13,0,0,160,13,0,0,221,13,0,0,54,14,0,0,70,14,0,0,94,15,0,0,117,15,0,0,
    242,15,0,0,33,16,0,0,87,16,0,0,15,0,0,0,64,0,0,0,4,0,0,0,4,0,0,0,3,0,0,0,
    64,0,0,0);

  begin with Image do begin
    Name := 'mshell'; Path := Name+'.pas';
    Pool := 367; Procs := 44; Code := Procs;
    Multi := 3; Extra := 132;
    Globals := 29; SetLength(Imports,12);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 32;
    Imports[2].Target := 8;
    Imports[3].Target := 45;
    Imports[4].Target := 34;
    Imports[5].Target := 6;
    Imports[6].Target := 7;
    Imports[7].Target := 0;
    Imports[8].Target := 46;
    Imports[9].Target := 36;
    Imports[10].Target := 5;
    Imports[11].Target := 3;
  end end;

procedure Run295(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B176, B182, B184, B186, B192, B201, B206, B221, B223, B233, B238, B244, B252;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      176: goto B176;
      182: goto B182;
      184: goto B184;
      186: goto B186;
      192: goto B192;
      201: goto B201;
      206: goto B206;
      221: goto B221;
      223: goto B223;
      233: goto B233;
      238: goto B238;
      244: goto B244;
      252: goto B252;
    else D.Trap('invalid continuation') end;
  B176:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(184); goto B184 end else begin D.Step(182); goto B182 end;
  B182:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B184:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(186); goto B186 end;
  B186:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(233); goto B233 end else begin D.Step(192); goto B192 end;
  B192:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(233); goto B233 end else begin D.Step(201); goto B201 end;
  B201:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(233); goto B233 end else begin D.Step(206); goto B206 end;
  B206:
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
    if v9=0 then begin D.Step(223); goto B223 end else begin D.Step(221); goto B221 end;
  B221:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B223:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(186); goto B186 end;
  B233:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(252); goto B252 end end else begin D.Step(238); goto B238 end;
  B238:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(252); goto B252 end end else begin D.Step(244); goto B244 end;
  B244:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(252); goto B252 end;
  B252:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B253, B258, B264, B275, B283;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      253: goto B253;
      258: goto B258;
      264: goto B264;
      275: goto B275;
      283: goto B283;
    else D.Trap('invalid continuation') end;
  B253:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(258); goto B258 end;
  B258:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(283); goto B283 end else begin D.Step(264); goto B264 end;
  B264:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 32);
    if v6=0 then begin D.Step(283); goto B283 end else begin D.Step(275); goto B275 end;
  B275:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(258); goto B258 end;
  B283:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B284, B289, B295, B306, B314, B322;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      284: goto B284;
      289: goto B289;
      295: goto B295;
      306: goto B306;
      314: goto B314;
      322: goto B322;
    else D.Trap('invalid continuation') end;
  B284:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(289); goto B289 end;
  B289:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(322); goto B322 end else begin D.Step(295); goto B295 end;
  B295:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 32);
    if v6=0 then begin D.Step(322); goto B322 end else begin D.Step(306); goto B306 end;
  B306:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    if v5=0 then begin D.Step(322); goto B322 end else begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(289); goto B289 end;
  B322:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B323, B329, B331, B338, B351;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      323: goto B323;
      329: goto B329;
      331: goto B331;
      338: goto B338;
      351: goto B351;
    else D.Trap('invalid continuation') end;
  B323:
    D.SaveValues();
    v1 := D.ExternalWord(D.Target(3),8);
    if v1=0 then begin D.Step(331); goto B331 end else begin D.Step(329); goto B329 end;
  B329:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B331:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 338;
    D.Invoke(D.Target(6),5);
    Exit;
  B338:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 351;
    D.Invoke(D.Target(6),7);
    Exit;
  B351:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B353, B359;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      353: goto B353;
      359: goto B359;
    else D.Trap('invalid continuation') end;
  B353:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 359;
    D.Enter(4,D.Frame^);
    Exit;
  B359:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B362, B367, B369, B382;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      362: goto B362;
      367: goto B367;
      369: goto B369;
      382: goto B382;
    else D.Trap('invalid continuation') end;
  B362:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(369); goto B369 end else begin D.Step(367); goto B367 end;
  B367:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B369:
    v1 := D.ExternalWord(D.Target(12),3);
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 382;
    D.Invoke(D.Target(6),7);
    Exit;
  B382:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B384, B385;
  var v1: LongInt;
  begin
    case PC of
      384: goto B384;
      385: goto B385;
    else D.Trap('invalid continuation') end;
  B384:
    PC := 385;
    D.Enter(6,D.Frame^);
    Exit;
  B385:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B388, B396, B401, B402, B417, B418, B420, B421, B432, B450;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      388: goto B388;
      396: goto B396;
      401: goto B401;
      402: goto B402;
      417: goto B417;
      418: goto B418;
      420: goto B420;
      421: goto B421;
      432: goto B432;
      450: goto B450;
    else D.Trap('invalid continuation') end;
  B388:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(402); goto B402 end else begin D.Step(396); goto B396 end;
  B396:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 401;
    D.Invoke(D.Target(8),1);
    Exit;
  B401:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(402); goto B402 end;
  B402:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 417;
    D.Invoke(D.Target(12),6);
    Exit;
  B417:
    PC := 418;
    D.Enter(7,D.Frame^);
    Exit;
  B418:
    v1 := D.Argument();
    if v1=0 then begin D.Step(421); goto B421 end else begin D.Step(420); goto B420 end;
  B420:
    D.ReturnFrame();
    Exit;
  B421:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(450); goto B450 end else begin D.Step(432); goto B432 end;
  B432:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v4,v2)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(432); goto B432 end else begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    D.Bytes[D.ByteIndex(v4,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B456, B477, B489, B493, B495, B498, B516, B529, B533, B535, B539;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      456: goto B456;
      477: goto B477;
      489: goto B489;
      493: goto B493;
      495: goto B495;
      498: goto B498;
      516: goto B516;
      529: goto B529;
      533: goto B533;
      535: goto B535;
      539: goto B539;
    else D.Trap('invalid continuation') end;
  B456:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.ExternalWord(D.Target(2),7);
    D.Store(v3);
    v4 := D.Global(6);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Pool()+6;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 477;
    D.Invoke(D.Target(3),63);
    Exit;
  B477:
    D.Release(1);
    v1 := D.Pool()+7;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 489;
    D.Enter(5,D.Frame^);
    Exit;
  B489:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(495); goto B495 end else begin D.Step(493); goto B493 end;
  B493:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B495:
    PC := 498;
    D.Invoke(D.Target(5),33);
    Exit;
  B498:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := v4 or (128);
    D.Words[D.Check(Int64(v3)+3)] := v5;
    v6 := D.Words[D.Global(6)];
    v7 := D.Pool()+11;
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 516;
    D.Invoke(D.Target(3),10);
    Exit;
  B516:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Pool()+12;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 529;
    D.Enter(5,D.Frame^);
    Exit;
  B529:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(535); goto B535 end else begin D.Step(533); goto B533 end;
  B533:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B535:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 539;
    D.Invoke(D.Target(3),18);
    Exit;
  B539:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Pool()+16;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(11)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B556, B563, B576, B589, B591;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      556: goto B556;
      563: goto B563;
      576: goto B576;
      589: goto B589;
      591: goto B591;
    else D.Trap('invalid continuation') end;
  B556:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(591); goto B591 end else begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Pool()+17;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(11)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 576;
    D.Invoke(D.Target(6),5);
    Exit;
  B576:
    D.Release(1);
    v1 := D.Pool()+23;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 589;
    D.Invoke(D.Target(6),5);
    Exit;
  B589:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B591:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Global(8);
    Inc(D.Words[D.Check(v4)],1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B603, B609, B615, B617, B619, B625, B637, B641, B645, B649, B655, B660, B662, B664, B667, B669, B677, B686, B688;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      603: goto B603;
      609: goto B609;
      615: goto B615;
      617: goto B617;
      619: goto B619;
      625: goto B625;
      637: goto B637;
      641: goto B641;
      645: goto B645;
      649: goto B649;
      655: goto B655;
      660: goto B660;
      662: goto B662;
      664: goto B664;
      667: goto B667;
      669: goto B669;
      677: goto B677;
      686: goto B686;
      688: goto B688;
    else D.Trap('invalid continuation') end;
  B603:
    D.Reserve(1);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 609;
    D.Invoke(D.Target(3),17);
    Exit;
  B609:
    v1 := D.Argument();
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(617); goto B617 end else begin D.Step(615); goto B615 end;
  B615:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B617:
    D.Words[D.Global(8)] := 0;
    begin D.Step(619); goto B619 end;
  B619:
    v1 := D.Words[D.Global(6)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 625;
    D.Invoke(D.Target(3),36);
    Exit;
  B625:
    v1 := D.Pool()+30;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(3),10);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 637;
    D.Enter(5,D.Frame^);
    Exit;
  B637:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(662); goto B662 end end else begin D.Step(641); goto B641 end;
  B641:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 645;
    D.Invoke(D.Target(3),17);
    Exit;
  B645:
    v1 := D.Words[D.Global(7)];
    v2 := D.Argument();
    v3 := Ord(v2 >= v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(662); goto B662 end end else begin D.Step(649); goto B649 end;
  B649:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 30);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(662); goto B662 end end else begin D.Step(655); goto B655 end;
  B655:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 10);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(662); goto B662 end end else begin D.Step(660); goto B660 end;
  B660:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 662;
    D.Enter(11,D.Frame^);
    Exit;
  B662:
    v1 := D.Argument();
    if v1=0 then begin D.Step(619); goto B619 end else begin D.Step(664); goto B664 end;
  B664:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(669); goto B669 end else begin D.Step(667); goto B667 end;
  B667:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B669:
    v1 := D.Global(8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(686); goto B686 end end else begin D.Step(677); goto B677 end;
  B677:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    D.ResultWord(v4);
    begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Argument();
    if v1=0 then begin D.Step(669); goto B669 end else begin D.Step(688); goto B688 end;
  B688:
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(8)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    v4 := D.Global(11);
    Inc(D.Words[D.Check(v4)],1);
    D.Words[D.Global(8)] := 0;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B705, B720, B723, B733, B734, B744, B745, B755, B756, B766, B767, B777, B778, B788, B789, B799, B800, B810, B811, B821, B822, B832, B833, B845, B848, B858, B859, B869, B870, B880, B881, B891, B892, B902, B903, B913, B914, B924, B925, B935, B936, B946, B947, B957, B958, B968, B969, B981, B984, B995, B996, B1006, B1007, B1008, B1018;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      705: goto B705;
      720: goto B720;
      723: goto B723;
      733: goto B733;
      734: goto B734;
      744: goto B744;
      745: goto B745;
      755: goto B755;
      756: goto B756;
      766: goto B766;
      767: goto B767;
      777: goto B777;
      778: goto B778;
      788: goto B788;
      789: goto B789;
      799: goto B799;
      800: goto B800;
      810: goto B810;
      811: goto B811;
      821: goto B821;
      822: goto B822;
      832: goto B832;
      833: goto B833;
      845: goto B845;
      848: goto B848;
      858: goto B858;
      859: goto B859;
      869: goto B869;
      870: goto B870;
      880: goto B880;
      881: goto B881;
      891: goto B891;
      892: goto B892;
      902: goto B902;
      903: goto B903;
      913: goto B913;
      914: goto B914;
      924: goto B924;
      925: goto B925;
      935: goto B935;
      936: goto B936;
      946: goto B946;
      947: goto B947;
      957: goto B957;
      958: goto B958;
      968: goto B968;
      969: goto B969;
      981: goto B981;
      984: goto B984;
      995: goto B995;
      996: goto B996;
      1006: goto B1006;
      1007: goto B1007;
      1008: goto B1008;
      1018: goto B1018;
    else D.Trap('invalid continuation') end;
  B705:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+82;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=32));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1007); goto B1007 end else begin D.Step(720); goto B720 end;
  B720:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B723:
    v1 := D.Pool()+34;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 733;
    D.Invoke(D.Target(6),5);
    Exit;
  B733:
    D.ReturnFrame();
    Exit;
  B734:
    v1 := D.Pool()+35;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 744;
    D.Invoke(D.Target(6),5);
    Exit;
  B744:
    D.ReturnFrame();
    Exit;
  B745:
    v1 := D.Pool()+37;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 755;
    D.Invoke(D.Target(6),5);
    Exit;
  B755:
    D.ReturnFrame();
    Exit;
  B756:
    v1 := D.Pool()+39;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 766;
    D.Invoke(D.Target(6),5);
    Exit;
  B766:
    D.ReturnFrame();
    Exit;
  B767:
    v1 := D.Pool()+41;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 777;
    D.Invoke(D.Target(6),5);
    Exit;
  B777:
    D.ReturnFrame();
    Exit;
  B778:
    v1 := D.Pool()+43;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 788;
    D.Invoke(D.Target(6),5);
    Exit;
  B788:
    D.ReturnFrame();
    Exit;
  B789:
    v1 := D.Pool()+45;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 799;
    D.Invoke(D.Target(6),5);
    Exit;
  B799:
    D.ReturnFrame();
    Exit;
  B800:
    v1 := D.Pool()+46;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 810;
    D.Invoke(D.Target(6),5);
    Exit;
  B810:
    D.ReturnFrame();
    Exit;
  B811:
    v1 := D.Pool()+47;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 821;
    D.Invoke(D.Target(6),5);
    Exit;
  B821:
    D.ReturnFrame();
    Exit;
  B822:
    v1 := D.Pool()+48;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 832;
    D.Invoke(D.Target(6),5);
    Exit;
  B832:
    D.ReturnFrame();
    Exit;
  B833:
    v1 := D.Pool()+49;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(14)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 845;
    D.Invoke(D.Target(6),5);
    Exit;
  B845:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B848:
    v1 := D.Pool()+50;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 858;
    D.Invoke(D.Target(6),5);
    Exit;
  B858:
    D.ReturnFrame();
    Exit;
  B859:
    v1 := D.Pool()+54;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 869;
    D.Invoke(D.Target(6),5);
    Exit;
  B869:
    D.ReturnFrame();
    Exit;
  B870:
    v1 := D.Pool()+56;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 880;
    D.Invoke(D.Target(6),5);
    Exit;
  B880:
    D.ReturnFrame();
    Exit;
  B881:
    v1 := D.Pool()+58;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 891;
    D.Invoke(D.Target(6),5);
    Exit;
  B891:
    D.ReturnFrame();
    Exit;
  B892:
    v1 := D.Pool()+59;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 902;
    D.Invoke(D.Target(6),5);
    Exit;
  B902:
    D.ReturnFrame();
    Exit;
  B903:
    v1 := D.Pool()+61;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 913;
    D.Invoke(D.Target(6),5);
    Exit;
  B913:
    D.ReturnFrame();
    Exit;
  B914:
    v1 := D.Pool()+63;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 924;
    D.Invoke(D.Target(6),5);
    Exit;
  B924:
    D.ReturnFrame();
    Exit;
  B925:
    v1 := D.Pool()+66;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 935;
    D.Invoke(D.Target(6),5);
    Exit;
  B935:
    D.ReturnFrame();
    Exit;
  B936:
    v1 := D.Pool()+67;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 946;
    D.Invoke(D.Target(6),5);
    Exit;
  B946:
    D.ReturnFrame();
    Exit;
  B947:
    v1 := D.Pool()+68;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 957;
    D.Invoke(D.Target(6),5);
    Exit;
  B957:
    D.ReturnFrame();
    Exit;
  B958:
    v1 := D.Pool()+69;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 968;
    D.Invoke(D.Target(6),5);
    Exit;
  B968:
    D.ReturnFrame();
    Exit;
  B969:
    v1 := D.Pool()+70;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(15)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 981;
    D.Invoke(D.Target(6),5);
    Exit;
  B981:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B984:
    v1 := D.Pool()+72;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 995;
    D.Invoke(D.Target(6),5);
    Exit;
  B995:
    D.ReturnFrame();
    Exit;
  B996:
    v1 := D.Pool()+77;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1006;
    D.Invoke(D.Target(6),5);
    Exit;
  B1006:
    D.ReturnFrame();
    Exit;
  B1007:
    v1 := D.Argument();
    begin D.Step(1008); goto B1008 end;
  B1008:
    v1 := D.Pool()+78;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1018;
    D.Invoke(D.Target(6),5);
    Exit;
  B1018:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1019, B1035, B1044, B1054;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1019: goto B1019;
      1035: goto B1035;
      1044: goto B1044;
      1054: goto B1054;
    else D.Trap('invalid continuation') end;
  B1019:
    D.SaveValues();
    v1 := D.Pool()+115;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(11)];
    D.Store(v3);
    v4 := D.Words[D.Global(10)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1035;
    D.Invoke(D.Target(6),5);
    Exit;
  B1035:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1044;
    D.Invoke(D.Target(6),5);
    Exit;
  B1044:
    v1 := D.Pool()+120;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1054;
    D.Invoke(D.Target(6),5);
    Exit;
  B1054:
    D.Words[D.Global(5)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1057, B1073, B1086, B1088, B1098;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1057: goto B1057;
      1073: goto B1073;
      1086: goto B1086;
      1088: goto B1088;
      1098: goto B1098;
    else D.Trap('invalid continuation') end;
  B1057:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Pool()+121;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Global(11)];
    D.Store(v4);
    v5 := D.Words[D.Global(10)];
    D.Store(v5);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1073;
    D.Invoke(D.Target(6),5);
    Exit;
  B1073:
    D.Release(2);
    v1 := D.Pool()+126;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1086;
    D.Invoke(D.Target(6),5);
    Exit;
  B1086:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1088;
    D.Enter(12,D.Frame^);
    Exit;
  B1088:
    v1 := D.Pool()+132;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1098;
    D.Invoke(D.Target(6),5);
    Exit;
  B1098:
    D.Words[D.Global(5)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1101, B1107, B1122, B1134, B1136, B1147, B1149;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1101: goto B1101;
      1107: goto B1107;
      1122: goto B1122;
      1134: goto B1134;
      1136: goto B1136;
      1147: goto B1147;
      1149: goto B1149;
    else D.Trap('invalid continuation') end;
  B1101:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(13)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1149); goto B1149 end else begin D.Step(1107); goto B1107 end;
  B1107:
    v1 := D.Pool()+133;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(11)];
    D.Store(v3);
    v4 := D.Words[D.Global(10)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1122;
    D.Invoke(D.Target(6),5);
    Exit;
  B1122:
    D.Release(2);
    v1 := D.Pool()+138;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1134;
    D.Invoke(D.Target(6),5);
    Exit;
  B1134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1136;
    D.Enter(12,D.Frame^);
    Exit;
  B1136:
    v1 := D.Pool()+141;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1147;
    D.Invoke(D.Target(6),5);
    Exit;
  B1147:
    D.Words[D.Global(5)] := 1;
    begin D.Step(1149); goto B1149 end;
  B1149:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1151, B1156, B1172, B1184, B1185;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1151: goto B1151;
      1156: goto B1156;
      1172: goto B1172;
      1184: goto B1184;
      1185: goto B1185;
    else D.Trap('invalid continuation') end;
  B1151:
    D.SaveValues();
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(1185); goto B1185 end else begin D.Step(1156); goto B1156 end;
  B1156:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(2)];
    v7 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 1172;
    D.Invoke(D.Target(10),1);
    Exit;
  B1172:
    D.Release(2);
    v1 := D.Pool()+146;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1184;
    D.Invoke(D.Target(6),5);
    Exit;
  B1184:
    D.ReturnFrame();
    Exit;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+147;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1198, B1207, B1226, B1242, B1246, B1257, B1267, B1270, B1271;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1198: goto B1198;
      1207: goto B1207;
      1226: goto B1226;
      1242: goto B1242;
      1246: goto B1246;
      1257: goto B1257;
      1267: goto B1267;
      1270: goto B1270;
      1271: goto B1271;
    else D.Trap('invalid continuation') end;
  B1198:
    D.Reserve(3);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if v3=0 then begin D.Step(1271); goto B1271 end else begin D.Step(1207); goto B1207 end;
  B1207:
    v1 := D.Reserve(2);
    v2 := D.Pool()+148;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(2)];
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 1226;
    D.Invoke(D.Target(10),1);
    Exit;
  B1226:
    D.Release(2);
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Global(14);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1242;
    D.Invoke(D.Target(8),15);
    Exit;
  B1242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1257); goto B1257 end else begin D.Step(1246); goto B1246 end;
  B1246:
    v1 := D.Pool()+149;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1257;
    D.Invoke(D.Target(6),5);
    Exit;
  B1257:
    v1 := D.Pool()+154;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1267;
    D.Invoke(D.Target(6),5);
    Exit;
  B1267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1207); goto B1207 end else begin D.Step(1270); goto B1270 end;
  B1270:
    D.ReturnFrame();
    Exit;
  B1271:
    D.Words[D.Global(14)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1274, B1281, B1284, B1294, B1299, B1310, B1314, B1316, B1328, B1332, B1336, B1338;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1274: goto B1274;
      1281: goto B1281;
      1284: goto B1284;
      1294: goto B1294;
      1299: goto B1299;
      1310: goto B1310;
      1314: goto B1314;
      1316: goto B1316;
      1328: goto B1328;
      1332: goto B1332;
      1336: goto B1336;
      1338: goto B1338;
    else D.Trap('invalid continuation') end;
  B1274:
    D.Reserve(1);
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1284); goto B1284 end else begin D.Step(1281); goto B1281 end;
  B1281:
    D.Words[D.Global(14)] := 0;
    D.ReturnFrame();
    Exit;
  B1284:
    v1 := D.Pool()+155;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1294;
    D.Invoke(D.Target(6),5);
    Exit;
  B1294:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1299;
    D.Invoke(D.Target(7),1);
    Exit;
  B1299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2 = 89);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1314); goto B1314 end end else begin D.Step(1310); goto B1310 end;
  B1310:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 78);
    D.ResultWord(v2);
    begin D.Step(1314); goto B1314 end;
  B1314:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1332); goto B1332 end else begin D.Step(1316); goto B1316 end;
  B1316:
    v1 := D.Pool()+157;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1328;
    D.Invoke(D.Target(6),5);
    Exit;
  B1328:
    D.Release(1);
    begin D.Step(1338); goto B1338 end;
  B1332:
    D.ResultWord(1);
    PC := 1336;
    D.Invoke(D.Target(7),7);
    Exit;
  B1336:
    begin D.Step(1294); goto B1294 end;
  B1338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 89);
    D.Words[D.Global(14)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1344, B1359, B1365, B1375, B1383, B1389, B1392, B1412, B1418, B1426, B1428, B1437, B1438, B1444, B1451;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1344: goto B1344;
      1359: goto B1359;
      1365: goto B1365;
      1375: goto B1375;
      1383: goto B1383;
      1389: goto B1389;
      1392: goto B1392;
      1412: goto B1412;
      1418: goto B1418;
      1426: goto B1426;
      1428: goto B1428;
      1437: goto B1437;
      1438: goto B1438;
      1444: goto B1444;
      1451: goto B1451;
    else D.Trap('invalid continuation') end;
  B1344:
    D.Reserve(3);
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(8)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1359); goto B1359 end;
  B1359:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1412); goto B1412 end else begin D.Step(1365); goto B1365 end;
  B1365:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1412); goto B1412 end else begin D.Step(1375); goto B1375 end;
  B1375:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1412); goto B1412 end else begin D.Step(1383); goto B1383 end;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 255);
    if v2=0 then begin D.Step(1392); goto B1392 end else begin D.Step(1389); goto B1389 end;
  B1389:
    D.Trap('TRAP 72');
    Exit;
  B1392:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1359); goto B1359 end;
  B1412:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 255);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1426); goto B1426 end end else begin D.Step(1418); goto B1418 end;
  B1418:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(1426); goto B1426 end;
  B1426:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1438); goto B1438 end else begin D.Step(1428); goto B1428 end;
  B1428:
    v1 := D.Pool()+159;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1437;
    D.Enter(13,D.Frame^);
    Exit;
  B1437:
    D.ReturnFrame();
    Exit;
  B1438:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1451); goto B1451 end else begin D.Step(1444); goto B1444 end;
  B1444:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(1451); goto B1451 end;
  B1451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(8)] := v2;
    D.Words[D.Global(13)] := 21;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1459, B1472, B1478, B1489, B1497, B1503, B1506, B1526, B1532, B1539, B1545, B1553, B1559, B1561, B1569, B1571, B1575, B1583, B1592, B1596, B1604, B1606, B1610, B1616, B1624, B1632, B1646, B1663, B1674, B1686, B1707, B1711, B1719, B1724, B1730, B1747, B1751, B1759, B1761, B1767;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1459: goto B1459;
      1472: goto B1472;
      1478: goto B1478;
      1489: goto B1489;
      1497: goto B1497;
      1503: goto B1503;
      1506: goto B1506;
      1526: goto B1526;
      1532: goto B1532;
      1539: goto B1539;
      1545: goto B1545;
      1553: goto B1553;
      1559: goto B1559;
      1561: goto B1561;
      1569: goto B1569;
      1571: goto B1571;
      1575: goto B1575;
      1583: goto B1583;
      1592: goto B1592;
      1596: goto B1596;
      1604: goto B1604;
      1606: goto B1606;
      1610: goto B1610;
      1616: goto B1616;
      1624: goto B1624;
      1632: goto B1632;
      1646: goto B1646;
      1663: goto B1663;
      1674: goto B1674;
      1686: goto B1686;
      1707: goto B1707;
      1711: goto B1711;
      1719: goto B1719;
      1724: goto B1724;
      1730: goto B1730;
      1747: goto B1747;
      1751: goto B1751;
      1759: goto B1759;
      1761: goto B1761;
      1767: goto B1767;
    else D.Trap('invalid continuation') end;
  B1459:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1472); goto B1472 end;
  B1472:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1526); goto B1526 end else begin D.Step(1478); goto B1478 end;
  B1478:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(1526); goto B1526 end else begin D.Step(1489); goto B1489 end;
  B1489:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1526); goto B1526 end else begin D.Step(1497); goto B1497 end;
  B1497:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 255);
    if v2=0 then begin D.Step(1506); goto B1506 end else begin D.Step(1503); goto B1503 end;
  B1503:
    D.Trap('TRAP 72');
    Exit;
  B1506:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1472); goto B1472 end;
  B1526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1539); goto B1539 end else begin D.Step(1532); goto B1532 end;
  B1532:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(1539); goto B1539 end;
  B1539:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1559); goto B1559 end else begin D.Step(1545); goto B1545 end;
  B1545:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1559); goto B1559 end else begin D.Step(1553); goto B1553 end;
  B1553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(8)] := v2;
    begin D.Step(1561); goto B1561 end;
  B1559:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(8)] := v1;
    begin D.Step(1561); goto B1561 end;
  B1561:
    v1 := D.Words[D.Global(15)];
    v2 := D.Pool()+168;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1575); goto B1575 end else begin D.Step(1569); goto B1569 end;
  B1569:
    PC := 1571;
    D.Enter(17,D.Frame^);
    Exit;
  B1571:
    D.Words[D.Global(13)] := 20;
    D.ReturnFrame();
    Exit;
  B1575:
    v1 := D.Words[D.Global(15)];
    v2 := D.Pool()+169;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1596); goto B1596 end else begin D.Step(1583); goto B1583 end;
  B1583:
    v1 := D.Pool()+170;
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 1592;
    D.Enter(16,D.Frame^);
    Exit;
  B1592:
    D.Words[D.Global(13)] := 21;
    D.ReturnFrame();
    Exit;
  B1596:
    v1 := D.Words[D.Global(15)];
    v2 := D.Pool()+171;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1610); goto B1610 end else begin D.Step(1604); goto B1604 end;
  B1604:
    PC := 1606;
    D.Enter(18,D.Frame^);
    Exit;
  B1606:
    D.Words[D.Global(13)] := 23;
    D.ReturnFrame();
    Exit;
  B1610:
    v1 := D.Words[D.Global(15)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1711); goto B1711 end else begin D.Step(1616); goto B1616 end;
  B1616:
    v1 := D.Words[D.Global(15)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 >= 49);
    if v3=0 then begin D.Step(1711); goto B1711 end else begin D.Step(1624); goto B1624 end;
  B1624:
    v1 := D.Words[D.Global(15)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <= 57);
    if v3=0 then begin D.Step(1711); goto B1711 end else begin D.Step(1632); goto B1632 end;
  B1632:
    v1 := D.Words[D.Global(15)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := LongInt(Int64(v2) - (48));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(9),3);
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(1711); goto B1711 end else begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(9),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 > 255);
    if v7=0 then begin D.Step(1686); goto B1686 end else begin D.Step(1663); goto B1663 end;
  B1663:
    v1 := D.Pool()+172;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1674;
    D.Enter(13,D.Frame^);
    Exit;
  B1674:
    D.Release(1);
    v1 := D.Words[D.Global(15)];
    v2 := D.Pool()+179;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Global(13)] := 21;
    D.ReturnFrame();
    Exit;
  B1686:
    v1 := D.Words[D.Global(15)];
    v2 := D.ExternalWord(D.Target(9),2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(9),3);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1707;
    D.Invoke(D.Target(8),3);
    Exit;
  B1707:
    D.Words[D.Global(13)] := 21;
    D.ReturnFrame();
    Exit;
  B1711:
    v1 := D.Words[D.Global(15)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    PC := 1719;
    D.Invoke(D.Target(4),1);
    Exit;
  B1719:
    v1 := D.ExternalWord(D.Target(4),3);
    if v1=0 then begin D.Step(1761); goto B1761 end else begin D.Step(1724); goto B1724 end;
  B1724:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 255);
    if v2=0 then begin D.Step(1751); goto B1751 end else begin D.Step(1730); goto B1730 end;
  B1730:
    v1 := D.Words[D.Global(15)];
    v2 := D.Pool()+180;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Pool()+181;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Global(15)];
    D.Store(v6);
    D.ResultWord(v4);
    D.ResultWord(33);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 1747;
    D.Enter(13,D.Frame^);
    Exit;
  B1747:
    D.Release(1);
    begin D.Step(1767); goto B1767 end;
  B1751:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1759;
    D.Invoke(D.Target(8),3);
    Exit;
  B1759:
    begin D.Step(1767); goto B1767 end;
  B1761:
    v1 := D.Words[D.Global(15)];
    v2 := D.Pool()+190;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1767); goto B1767 end;
  B1767:
    D.Words[D.Global(13)] := 21;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1771, B1777, B1782, B1789, B1796, B1799, B1820;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1771: goto B1771;
      1777: goto B1777;
      1782: goto B1782;
      1789: goto B1789;
      1796: goto B1796;
      1799: goto B1799;
      1820: goto B1820;
    else D.Trap('invalid continuation') end;
  B1771:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1777); goto B1777 end;
  B1777:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1820); goto B1820 end else begin D.Step(1782); goto B1782 end;
  B1782:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1820); goto B1820 end else begin D.Step(1789); goto B1789 end;
  B1789:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(1799); goto B1799 end else begin D.Step(1796); goto B1796 end;
  B1796:
    D.Trap('TRAP 72');
    Exit;
  B1799:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    v8 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (5));
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(1777); goto B1777 end;
  B1820:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1821, B1834, B1840, B1848, B1859, B1869, B1875, B1878, B1891, B1897, B1913, B1919, B1925, B1928, B1931, B1939, B1945, B1951, B1968, B1979, B1996, B2013, B2015, B2026, B2041, B2046, B2048, B2054, B2060, B2070, B2075, B2081, B2088, B2094, B2102, B2112, B2118, B2120;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1821: goto B1821;
      1834: goto B1834;
      1840: goto B1840;
      1848: goto B1848;
      1859: goto B1859;
      1869: goto B1869;
      1875: goto B1875;
      1878: goto B1878;
      1891: goto B1891;
      1897: goto B1897;
      1913: goto B1913;
      1919: goto B1919;
      1925: goto B1925;
      1928: goto B1928;
      1931: goto B1931;
      1939: goto B1939;
      1945: goto B1945;
      1951: goto B1951;
      1968: goto B1968;
      1979: goto B1979;
      1996: goto B1996;
      2013: goto B2013;
      2015: goto B2015;
      2026: goto B2026;
      2041: goto B2041;
      2046: goto B2046;
      2048: goto B2048;
      2054: goto B2054;
      2060: goto B2060;
      2070: goto B2070;
      2075: goto B2075;
      2081: goto B2081;
      2088: goto B2088;
      2094: goto B2094;
      2102: goto B2102;
      2112: goto B2112;
      2118: goto B2118;
      2120: goto B2120;
    else D.Trap('invalid continuation') end;
  B1821:
    D.Reserve(6);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1834); goto B1834 end;
  B1834:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(2075); goto B2075 end else begin D.Step(1840); goto B1840 end;
  B1840:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2075); goto B2075 end else begin D.Step(1848); goto B1848 end;
  B1848:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 59);
    if v4=0 then begin D.Step(2075); goto B2075 end else begin D.Step(1859); goto B1859 end;
  B1859:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(2075); goto B2075 end else begin D.Step(1869); goto B1869 end;
  B1869:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 255);
    if v2=0 then begin D.Step(1878); goto B1878 end else begin D.Step(1875); goto B1875 end;
  B1875:
    D.Trap('TRAP 72');
    Exit;
  B1878:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 = 92);
    if v4=0 then begin D.Step(1939); goto B1939 end else begin D.Step(1891); goto B1891 end;
  B1891:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(1939); goto B1939 end else begin D.Step(1897); goto B1897 end;
  B1897:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 = 36);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1928); goto B1928 end end else begin D.Step(1913); goto B1913 end;
  B1913:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 59);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1928); goto B1928 end end else begin D.Step(1919); goto B1919 end;
  B1919:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 92);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1928); goto B1928 end end else begin D.Step(1925); goto B1925 end;
  B1925:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(1928); goto B1928 end;
  B1928:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2054); goto B2054 end else begin D.Step(1931); goto B1931 end;
  B1931:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+7)] := 92;
    begin D.Step(2054); goto B2054 end;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 36);
    if v2=0 then begin D.Step(2054); goto B2054 end else begin D.Step(1945); goto B1945 end;
  B1945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(2054); goto B2054 end else begin D.Step(1951); goto B1951 end;
  B1951:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := Ord(v5 >= 49);
    if v6=0 then begin D.Step(2015); goto B2015 end else begin D.Step(1968); goto B1968 end;
  B1968:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 57);
    if v4=0 then begin D.Step(2015); goto B2015 end else begin D.Step(1979); goto B1979 end;
  B1979:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := LongInt(Int64(v3) - (48));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.ExternalWord(D.Target(9),3);
    v6 := Ord(v4 <= v5);
    if v6=0 then begin D.Step(2054); goto B2054 end else begin D.Step(1996); goto B1996 end;
  B1996:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(9),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2013;
    D.Enter(22,D.Frame^);
    Exit;
  B2013:
    begin D.Step(2054); goto B2054 end;
  B2015:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 63);
    if v4=0 then begin D.Step(2048); goto B2048 end else begin D.Step(2026); goto B2026 end;
  B2026:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(79);
    PC := 2041;
    D.Enter(16,D.Frame^);
    Exit;
  B2041:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2046;
    D.Enter(22,D.Frame^);
    Exit;
  B2046:
    begin D.Step(2054); goto B2054 end;
  B2048:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+7)] := 36;
    begin D.Step(2054); goto B2054 end;
  B2054:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(1);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2070); goto B2070 end else begin D.Step(2060); goto B2060 end;
  B2060:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(2070); goto B2070 end;
  B2070:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1834); goto B1834 end;
  B2075:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(2088); goto B2088 end else begin D.Step(2081); goto B2081 end;
  B2081:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(2088); goto B2088 end;
  B2088:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(2118); goto B2118 end else begin D.Step(2094); goto B2094 end;
  B2094:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2118); goto B2118 end else begin D.Step(2102); goto B2102 end;
  B2102:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(2118); goto B2118 end else begin D.Step(2112); goto B2112 end;
  B2112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(8)] := v2;
    begin D.Step(2120); goto B2120 end;
  B2118:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(8)] := v1;
    begin D.Step(2120); goto B2120 end;
  B2120:
    D.Words[D.Global(13)] := 22;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2124, B2130, B2138, B2144, B2151, B2153, B2154, B2157, B2169, B2172, B2173, B2181, B2188, B2200, B2208, B2220, B2222, B2229, B2248, B2251, B2256, B2261, B2265, B2269, B2275, B2288, B2295, B2299, B2305, B2318, B2326, B2331, B2333, B2338, B2350, B2353, B2361, B2369, B2370, B2371, B2373, B2376, B2380, B2387, B2398, B2400, B2401, B2403, B2409, B2420, B2428, B2439, B2450, B2455, B2476, B2480, B2484, B2499, B2503, B2507, B2522, B2526, B2530, B2545, B2549, B2553, B2568, B2572, B2576, B2591, B2595, B2599, B2614, B2618, B2622, B2637, B2641, B2645, B2660, B2664, B2668, B2683, B2687, B2691, B2706, B2710, B2714, B2716, B2719, B2729, B2737, B2748, B2752, B2754, B2755, B2759;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2124: goto B2124;
      2130: goto B2130;
      2138: goto B2138;
      2144: goto B2144;
      2151: goto B2151;
      2153: goto B2153;
      2154: goto B2154;
      2157: goto B2157;
      2169: goto B2169;
      2172: goto B2172;
      2173: goto B2173;
      2181: goto B2181;
      2188: goto B2188;
      2200: goto B2200;
      2208: goto B2208;
      2220: goto B2220;
      2222: goto B2222;
      2229: goto B2229;
      2248: goto B2248;
      2251: goto B2251;
      2256: goto B2256;
      2261: goto B2261;
      2265: goto B2265;
      2269: goto B2269;
      2275: goto B2275;
      2288: goto B2288;
      2295: goto B2295;
      2299: goto B2299;
      2305: goto B2305;
      2318: goto B2318;
      2326: goto B2326;
      2331: goto B2331;
      2333: goto B2333;
      2338: goto B2338;
      2350: goto B2350;
      2353: goto B2353;
      2361: goto B2361;
      2369: goto B2369;
      2370: goto B2370;
      2371: goto B2371;
      2373: goto B2373;
      2376: goto B2376;
      2380: goto B2380;
      2387: goto B2387;
      2398: goto B2398;
      2400: goto B2400;
      2401: goto B2401;
      2403: goto B2403;
      2409: goto B2409;
      2420: goto B2420;
      2428: goto B2428;
      2439: goto B2439;
      2450: goto B2450;
      2455: goto B2455;
      2476: goto B2476;
      2480: goto B2480;
      2484: goto B2484;
      2499: goto B2499;
      2503: goto B2503;
      2507: goto B2507;
      2522: goto B2522;
      2526: goto B2526;
      2530: goto B2530;
      2545: goto B2545;
      2549: goto B2549;
      2553: goto B2553;
      2568: goto B2568;
      2572: goto B2572;
      2576: goto B2576;
      2591: goto B2591;
      2595: goto B2595;
      2599: goto B2599;
      2614: goto B2614;
      2618: goto B2618;
      2622: goto B2622;
      2637: goto B2637;
      2641: goto B2641;
      2645: goto B2645;
      2660: goto B2660;
      2664: goto B2664;
      2668: goto B2668;
      2683: goto B2683;
      2687: goto B2687;
      2691: goto B2691;
      2706: goto B2706;
      2710: goto B2710;
      2714: goto B2714;
      2716: goto B2716;
      2719: goto B2719;
      2729: goto B2729;
      2737: goto B2737;
      2748: goto B2748;
      2752: goto B2752;
      2754: goto B2754;
      2755: goto B2755;
      2759: goto B2759;
    else D.Trap('invalid continuation') end;
  B2124:
    D.Reserve(4);
    v1 := D.Pool()+221;
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(2130); goto B2130 end;
  B2130:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := D.Global(8);
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    PC := 2138;
    D.Enter(2,D.Frame^);
    Exit;
  B2138:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 > 255);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2151); goto B2151 end end else begin D.Step(2144); goto B2144 end;
  B2144:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(2151); goto B2151 end;
  B2151:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2229); goto B2229 end else begin D.Step(2153); goto B2153 end;
  B2153:
    PC := 2154;
    D.Enter(10,D.Frame^);
    Exit;
  B2154:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2169); goto B2169 end else begin D.Step(2157); goto B2157 end;
  B2157:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+191;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(13)] := 11;
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(2169); goto B2169 end;
  B2169:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(2173); goto B2173 end else begin D.Step(2172); goto B2172 end;
  B2172:
    D.ReturnFrame();
    Exit;
  B2173:
    D.Words[D.Global(8)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := D.Global(8);
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    PC := 2181;
    D.Enter(2,D.Frame^);
    Exit;
  B2181:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(2755); goto B2755 end else begin D.Step(2188); goto B2188 end;
  B2188:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 37);
    if v4=0 then begin D.Step(2755); goto B2755 end else begin D.Step(2200); goto B2200 end;
  B2200:
    v1 := D.Words[D.Global(4)];
    v2 := D.Pool()+192;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(2222); goto B2222 end else begin D.Step(2208); goto B2208 end;
  B2208:
    v1 := D.Pool()+193;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2220;
    D.Invoke(D.Target(6),5);
    Exit;
  B2220:
    D.Release(1);
    begin D.Step(2222); goto B2222 end;
  B2222:
    D.Words[D.Global(8)] := 256;
    begin D.Step(2755); goto B2755 end;
  B2229:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(10)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(8)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := LongInt(Int64(v4) - (34));
    v6 := Ord((v5>=0) and (v5<=28));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(2370); goto B2370 end else begin D.Step(2248); goto B2248 end;
  B2248:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2251:
    D.Words[D.Global(13)] := 18;
    begin D.Step(2373); goto B2373 end;
  B2256:
    D.Words[D.Global(13)] := 19;
    begin D.Step(2373); goto B2373 end;
  B2261:
    D.Words[D.Global(13)] := 12;
    begin D.Step(2373); goto B2373 end;
  B2265:
    D.Words[D.Global(13)] := 13;
    begin D.Step(2373); goto B2373 end;
  B2269:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(2295); goto B2295 end else begin D.Step(2275); goto B2275 end;
  B2275:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 61);
    if v5=0 then begin D.Step(2295); goto B2295 end else begin D.Step(2288); goto B2288 end;
  B2288:
    D.Words[D.Global(13)] := 15;
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2373); goto B2373 end;
  B2295:
    D.Words[D.Global(13)] := 14;
    begin D.Step(2373); goto B2373 end;
  B2299:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(2326); goto B2326 end else begin D.Step(2305); goto B2305 end;
  B2305:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 61);
    if v5=0 then begin D.Step(2326); goto B2326 end else begin D.Step(2318); goto B2318 end;
  B2318:
    D.Words[D.Global(13)] := 17;
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2373); goto B2373 end;
  B2326:
    D.Words[D.Global(13)] := 16;
    begin D.Step(2373); goto B2373 end;
  B2331:
    PC := 2333;
    D.Enter(19,D.Frame^);
    Exit;
  B2333:
    v1 := D.Global(8);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2373); goto B2373 end;
  B2338:
    v1 := D.Global(14);
    v2 := D.Words[D.Global(3)];
    v3 := D.Global(8);
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2350;
    D.Invoke(D.Target(8),15);
    Exit;
  B2350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2361); goto B2361 end else begin D.Step(2353); goto B2353 end;
  B2353:
    v1 := D.Global(8);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Global(13)] := 20;
    begin D.Step(2373); goto B2373 end;
  B2361:
    v1 := D.Pool()+195;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2369;
    D.Enter(13,D.Frame^);
    Exit;
  B2369:
    D.ReturnFrame();
    Exit;
  B2370:
    v1 := D.Argument();
    begin D.Step(2371); goto B2371 end;
  B2371:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(2373); goto B2373 end;
  B2373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2380); goto B2380 end else begin D.Step(2376); goto B2376 end;
  B2376:
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B2380:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(2401); goto B2401 end else begin D.Step(2387); goto B2387 end;
  B2387:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 36);
    if v4=0 then begin D.Step(2401); goto B2401 end else begin D.Step(2398); goto B2398 end;
  B2398:
    PC := 2400;
    D.Enter(20,D.Frame^);
    Exit;
  B2400:
    D.ReturnFrame();
    Exit;
  B2401:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2403); goto B2403 end;
  B2403:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(2455); goto B2455 end else begin D.Step(2409); goto B2409 end;
  B2409:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(2455); goto B2455 end else begin D.Step(2420); goto B2420 end;
  B2420:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2455); goto B2455 end else begin D.Step(2428); goto B2428 end;
  B2428:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 59);
    if v4=0 then begin D.Step(2455); goto B2455 end else begin D.Step(2439); goto B2439 end;
  B2439:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(2455); goto B2455 end else begin D.Step(2450); goto B2450 end;
  B2450:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2403); goto B2403 end;
  B2455:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+4)] := 1;
    v3 := D.Reserve(2);
    v4 := D.Pool()+199;
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 2;
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(255);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2476;
    D.Enter(1,D.Frame^);
    Exit;
  B2476:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2484); goto B2484 end else begin D.Step(2480); goto B2480 end;
  B2480:
    D.Words[D.Global(13)] := 0;
    begin D.Step(2716); goto B2716 end;
  B2484:
    v1 := D.Reserve(2);
    v2 := D.Pool()+200;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2499;
    D.Enter(1,D.Frame^);
    Exit;
  B2499:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2507); goto B2507 end else begin D.Step(2503); goto B2503 end;
  B2503:
    D.Words[D.Global(13)] := 1;
    begin D.Step(2716); goto B2716 end;
  B2507:
    v1 := D.Reserve(2);
    v2 := D.Pool()+202;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2522;
    D.Enter(1,D.Frame^);
    Exit;
  B2522:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2530); goto B2530 end else begin D.Step(2526); goto B2526 end;
  B2526:
    D.Words[D.Global(13)] := 2;
    begin D.Step(2716); goto B2716 end;
  B2530:
    v1 := D.Reserve(2);
    v2 := D.Pool()+204;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2545;
    D.Enter(1,D.Frame^);
    Exit;
  B2545:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2553); goto B2553 end else begin D.Step(2549); goto B2549 end;
  B2549:
    D.Words[D.Global(13)] := 3;
    begin D.Step(2716); goto B2716 end;
  B2553:
    v1 := D.Reserve(2);
    v2 := D.Pool()+205;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2568;
    D.Enter(1,D.Frame^);
    Exit;
  B2568:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2576); goto B2576 end else begin D.Step(2572); goto B2572 end;
  B2572:
    D.Words[D.Global(13)] := 4;
    begin D.Step(2716); goto B2716 end;
  B2576:
    v1 := D.Reserve(2);
    v2 := D.Pool()+207;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2591;
    D.Enter(1,D.Frame^);
    Exit;
  B2591:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2599); goto B2599 end else begin D.Step(2595); goto B2595 end;
  B2595:
    D.Words[D.Global(13)] := 5;
    begin D.Step(2716); goto B2716 end;
  B2599:
    v1 := D.Reserve(2);
    v2 := D.Pool()+208;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2614;
    D.Enter(1,D.Frame^);
    Exit;
  B2614:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2622); goto B2622 end else begin D.Step(2618); goto B2618 end;
  B2618:
    D.Words[D.Global(13)] := 6;
    begin D.Step(2716); goto B2716 end;
  B2622:
    v1 := D.Reserve(2);
    v2 := D.Pool()+210;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2637;
    D.Enter(1,D.Frame^);
    Exit;
  B2637:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2645); goto B2645 end else begin D.Step(2641); goto B2641 end;
  B2641:
    D.Words[D.Global(13)] := 7;
    begin D.Step(2716); goto B2716 end;
  B2645:
    v1 := D.Reserve(2);
    v2 := D.Pool()+212;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2660;
    D.Enter(1,D.Frame^);
    Exit;
  B2660:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2668); goto B2668 end else begin D.Step(2664); goto B2664 end;
  B2664:
    D.Words[D.Global(13)] := 8;
    begin D.Step(2716); goto B2716 end;
  B2668:
    v1 := D.Reserve(2);
    v2 := D.Pool()+214;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2683;
    D.Enter(1,D.Frame^);
    Exit;
  B2683:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2691); goto B2691 end else begin D.Step(2687); goto B2687 end;
  B2687:
    D.Words[D.Global(13)] := 9;
    begin D.Step(2716); goto B2716 end;
  B2691:
    v1 := D.Reserve(2);
    v2 := D.Pool()+216;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2706;
    D.Enter(1,D.Frame^);
    Exit;
  B2706:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2714); goto B2714 end else begin D.Step(2710); goto B2710 end;
  B2710:
    D.Words[D.Global(13)] := 10;
    begin D.Step(2716); goto B2716 end;
  B2714:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(2716); goto B2716 end;
  B2716:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2752); goto B2752 end else begin D.Step(2719); goto B2719 end;
  B2719:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(8)] := v2;
    v3 := Ord(v2 < 255);
    if v3=0 then begin PC := 2760; Exit end else begin D.Step(2729); goto B2729 end;
  B2729:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin PC := 2760; Exit end else begin D.Step(2737); goto B2737 end;
  B2737:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin PC := 2760; Exit end else begin D.Step(2748); goto B2748 end;
  B2748:
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B2752:
    PC := 2754;
    D.Enter(21,D.Frame^);
    Exit;
  B2754:
    D.ReturnFrame();
    Exit;
  B2755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2130); goto B2130 end else begin D.Step(2759); goto B2759 end;
  B2759:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23_1;
  label B2760;
  begin
    case PC of
      2760: goto B2760;
    else D.Trap('invalid continuation') end;
  B2760:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2761, B2772, B2775, B2781, B2782, B2784, B2786, B2812, B2815;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2761: goto B2761;
      2772: goto B2772;
      2775: goto B2775;
      2781: goto B2781;
      2782: goto B2782;
      2784: goto B2784;
      2786: goto B2786;
      2812: goto B2812;
      2815: goto B2815;
    else D.Trap('invalid continuation') end;
  B2761:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(2775); goto B2775 end else begin D.Step(2772); goto B2772 end;
  B2772:
    D.Trap('TRAP 72');
    Exit;
  B2775:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 2781;
    D.Invoke(D.Target(12),4);
    Exit;
  B2781:
    PC := 2782;
    D.Enter(7,D.Frame^);
    Exit;
  B2782:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2786); goto B2786 end else begin D.Step(2784); goto B2784 end;
  B2784:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2786:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(Int64(v3)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v10)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Global(12)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    D.Words[D.Check(Int64(v12)+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := -(1);
    v17 := Ord(v15 <> v16);
    if v17=0 then begin D.Step(2815); goto B2815 end else begin D.Step(2812); goto B2812 end;
  B2812:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(2815); goto B2815 end;
  B2815:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+4)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v4)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(12)] := v6;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2829, B2838, B2842, B2845, B2848, B2857, B2861, B2867, B2868, B2870, B2873;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2829: goto B2829;
      2838: goto B2838;
      2842: goto B2842;
      2845: goto B2845;
      2848: goto B2848;
      2857: goto B2857;
      2861: goto B2861;
      2867: goto B2867;
      2868: goto B2868;
      2870: goto B2870;
      2873: goto B2873;
    else D.Trap('invalid continuation') end;
  B2829:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2842); goto B2842 end end else begin D.Step(2838); goto B2838 end;
  B2838:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(2842); goto B2842 end;
  B2842:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2848); goto B2848 end else begin D.Step(2845); goto B2845 end;
  B2845:
    D.Trap('TRAP 72');
    Exit;
  B2848:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Global(12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    if v4=0 then begin D.Step(2861); goto B2861 end else begin D.Step(2857); goto B2857 end;
  B2857:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin D.Step(2861); goto B2861 end;
  B2861:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 2867;
    D.Invoke(D.Target(12),5);
    Exit;
  B2867:
    PC := 2868;
    D.Enter(7,D.Frame^);
    Exit;
  B2868:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2873); goto B2873 end else begin D.Step(2870); goto B2870 end;
  B2870:
    D.Trap('TRAP 72');
    Exit;
  B2873:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2874, B2889, B2892, B2899, B2906, B2913, B2920, B2927, B2934, B2938;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2874: goto B2874;
      2889: goto B2889;
      2892: goto B2892;
      2899: goto B2899;
      2906: goto B2906;
      2913: goto B2913;
      2920: goto B2920;
      2927: goto B2927;
      2934: goto B2934;
      2938: goto B2938;
    else D.Trap('invalid continuation') end;
  B2874:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Pool()+260;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) - (12));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2934); goto B2934 end else begin D.Step(2889); goto B2889 end;
  B2889:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2892:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(2938); goto B2938 end;
  B2899:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 < v4);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(2938); goto B2938 end;
  B2906:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(2938); goto B2938 end;
  B2913:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <= v4);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(2938); goto B2938 end;
  B2920:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 > v4);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(2938); goto B2938 end;
  B2927:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 >= v4);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(2938); goto B2938 end;
  B2934:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B2938:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2940, B2957, B2960, B2966, B2972, B2978, B2984, B2990, B2996, B3000;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2940: goto B2940;
      2957: goto B2957;
      2960: goto B2960;
      2966: goto B2966;
      2972: goto B2972;
      2978: goto B2978;
      2984: goto B2984;
      2990: goto B2990;
      2996: goto B2996;
      3000: goto B3000;
    else D.Trap('invalid continuation') end;
  B2940:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+266;
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) - (12));
    v7 := Ord((v6>=0) and (v6<=5));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(2996); goto B2996 end else begin D.Step(2957); goto B2957 end;
  B2957:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2960:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3000); goto B3000 end;
  B2966:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3000); goto B3000 end;
  B2972:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3000); goto B3000 end;
  B2978:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3000); goto B3000 end;
  B2984:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3000); goto B3000 end;
  B2990:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3000); goto B3000 end;
  B2996:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B3000:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3002, B3011, B3019, B3023, B3035, B3037, B3044;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3002: goto B3002;
      3011: goto B3011;
      3019: goto B3019;
      3023: goto B3023;
      3035: goto B3035;
      3037: goto B3037;
      3044: goto B3044;
    else D.Trap('invalid continuation') end;
  B3002:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 3011;
    D.Invoke(D.Target(1),2);
    Exit;
  B3011:
    v1 := D.Words[D.Global(4)];
    v2 := D.Pool()+272;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3037); goto B3037 end else begin D.Step(3019); goto B3019 end;
  B3019:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(3037); goto B3037 end else begin D.Step(3023); goto B3023 end;
  B3023:
    v1 := D.Pool()+273;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3035;
    D.Invoke(D.Target(6),5);
    Exit;
  B3035:
    D.Release(1);
    begin D.Step(3037); goto B3037 end;
  B3037:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 3044;
    D.Invoke(D.Target(1),3);
    Exit;
  B3044:
    v1 := D.ExternalWord(D.Target(1),4);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3048, B3058, B3067, B3069;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3048: goto B3048;
      3058: goto B3058;
      3067: goto B3067;
      3069: goto B3069;
    else D.Trap('invalid continuation') end;
  B3048:
    v1 := D.Words[D.Global(13)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(258048) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3069); goto B3069 end else begin D.Step(3058); goto B3058 end;
  B3058:
    v1 := D.Pool()+275;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3067;
    D.Enter(13,D.Frame^);
    Exit;
  B3067:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3069:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3071, B3078, B3079, B3092, B3096, B3098, B3106;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3071: goto B3071;
      3078: goto B3078;
      3079: goto B3079;
      3092: goto B3092;
      3096: goto B3096;
      3098: goto B3098;
      3106: goto B3106;
    else D.Trap('invalid continuation') end;
  B3071:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 3078;
    D.Invoke(D.Target(3),16);
    Exit;
  B3078:
    PC := 3079;
    D.Enter(10,D.Frame^);
    Exit;
  B3079:
    v1 := D.Argument();
    v2 := D.Pool()+282;
    v3 := D.Reserve(0);
    v4 := D.ExternalWord(D.Target(3),10);
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 3092;
    D.Enter(5,D.Frame^);
    Exit;
  B3092:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(3098); goto B3098 end else begin D.Step(3096); goto B3096 end;
  B3096:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3098:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(11)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Global(8)] := v4;
    PC := 3106;
    D.Enter(23,D.Frame^);
    Exit;
  B3106:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3108, B3121, B3124, B3126, B3129, B3130, B3136, B3144, B3146, B3149, B3152, B3154, B3155, B3160, B3163, B3165, B3166, B3177, B3188, B3189, B3191, B3194, B3199, B3205, B3210, B3213, B3216, B3218, B3219, B3224, B3227, B3229, B3230, B3239, B3241, B3242, B3248, B3257, B3259, B3260, B3266, B3274, B3276, B3280, B3282;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3108: goto B3108;
      3121: goto B3121;
      3124: goto B3124;
      3126: goto B3126;
      3129: goto B3129;
      3130: goto B3130;
      3136: goto B3136;
      3144: goto B3144;
      3146: goto B3146;
      3149: goto B3149;
      3152: goto B3152;
      3154: goto B3154;
      3155: goto B3155;
      3160: goto B3160;
      3163: goto B3163;
      3165: goto B3165;
      3166: goto B3166;
      3177: goto B3177;
      3188: goto B3188;
      3189: goto B3189;
      3191: goto B3191;
      3194: goto B3194;
      3199: goto B3199;
      3205: goto B3205;
      3210: goto B3210;
      3213: goto B3213;
      3216: goto B3216;
      3218: goto B3218;
      3219: goto B3219;
      3224: goto B3224;
      3227: goto B3227;
      3229: goto B3229;
      3230: goto B3230;
      3239: goto B3239;
      3241: goto B3241;
      3242: goto B3242;
      3248: goto B3248;
      3257: goto B3257;
      3259: goto B3259;
      3260: goto B3260;
      3266: goto B3266;
      3274: goto B3274;
      3276: goto B3276;
      3280: goto B3280;
      3282: goto B3282;
    else D.Trap('invalid continuation') end;
  B3108:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := -(1);
    D.ResultWord(32);
    D.ResultWord(v2);
    PC := 3121;
    D.Enter(24,D.Frame^);
    Exit;
  B3121:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3126); goto B3126 end else begin D.Step(3124); goto B3124 end;
  B3124:
    PC := 3126;
    D.Enter(23,D.Frame^);
    Exit;
  B3126:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(3130); goto B3130 end else begin D.Step(3129); goto B3129 end;
  B3129:
    D.ReturnFrame();
    Exit;
  B3130:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 21);
    if v2=0 then begin D.Step(3199); goto B3199 end else begin D.Step(3136); goto B3136 end;
  B3136:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Global(15)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 3144;
    D.Enter(8,D.Frame^);
    Exit;
  B3144:
    PC := 3146;
    D.Enter(23,D.Frame^);
    Exit;
  B3146:
    v1 := D.Words[D.Global(5)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3152); goto B3152 end end else begin D.Step(3149); goto B3149 end;
  B3149:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3152;
    D.Enter(30,v1);
    Exit;
  B3152:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3155); goto B3155 end else begin D.Step(3154); goto B3154 end;
  B3154:
    D.ReturnFrame();
    Exit;
  B3155:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    PC := 3160;
    D.Enter(23,D.Frame^);
    Exit;
  B3160:
    D.ResultWord(21);
    PC := 3163;
    D.Enter(15,D.Frame^);
    Exit;
  B3163:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3166); goto B3166 end else begin D.Step(3165); goto B3165 end;
  B3165:
    D.ReturnFrame();
    Exit;
  B3166:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(15)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(255);
    PC := 3177;
    D.Enter(26,D.Frame^);
    Exit;
  B3177:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    v4 := D.Check(D.Frame^+4);
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 3188;
    D.Invoke(D.Target(12),6);
    Exit;
  B3188:
    PC := 3189;
    D.Enter(7,D.Frame^);
    Exit;
  B3189:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3194); goto B3194 end else begin D.Step(3191); goto B3191 end;
  B3191:
    D.Trap('TRAP 72');
    Exit;
  B3194:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    begin D.Step(3276); goto B3276 end;
  B3199:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 20);
    if v2=0 then begin D.Step(3242); goto B3242 end else begin D.Step(3205); goto B3205 end;
  B3205:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    PC := 3210;
    D.Enter(23,D.Frame^);
    Exit;
  B3210:
    v1 := D.Words[D.Global(5)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3216); goto B3216 end end else begin D.Step(3213); goto B3213 end;
  B3213:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3216;
    D.Enter(30,v1);
    Exit;
  B3216:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3219); goto B3219 end else begin D.Step(3218); goto B3218 end;
  B3218:
    D.ReturnFrame();
    Exit;
  B3219:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    PC := 3224;
    D.Enter(23,D.Frame^);
    Exit;
  B3224:
    D.ResultWord(18);
    PC := 3227;
    D.Enter(15,D.Frame^);
    Exit;
  B3227:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3230); goto B3230 end else begin D.Step(3229); goto B3229 end;
  B3229:
    D.ReturnFrame();
    Exit;
  B3230:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    D.ResultWord(22);
    D.ResultWord(41);
    PC := 3239;
    D.Enter(24,D.Frame^);
    Exit;
  B3239:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3276); goto B3276 end else begin D.Step(3241); goto B3241 end;
  B3241:
    D.ReturnFrame();
    Exit;
  B3242:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 18);
    if v2=0 then begin D.Step(3260); goto B3260 end else begin D.Step(3248); goto B3248 end;
  B3248:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+10)] := 2;
    D.ResultWord(22);
    D.ResultWord(41);
    PC := 3257;
    D.Enter(24,D.Frame^);
    Exit;
  B3257:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3276); goto B3276 end else begin D.Step(3259); goto B3259 end;
  B3259:
    D.ReturnFrame();
    Exit;
  B3260:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 23);
    if v2=0 then begin D.Step(3274); goto B3274 end else begin D.Step(3266); goto B3266 end;
  B3266:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v3)+10)] := 0;
    begin D.Step(3276); goto B3276 end;
  B3274:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 3276;
    D.Enter(14,D.Frame^);
    Exit;
  B3276:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3282); goto B3282 end else begin D.Step(3280); goto B3280 end;
  B3280:
    PC := 3282;
    D.Enter(23,D.Frame^);
    Exit;
  B3282:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3283, B3295, B3305, B3309, B3315, B3318, B3320, B3321, B3326, B3329, B3332, B3334, B3335, B3344, B3348, B3353, B3365, B3368, B3370, B3372, B3378, B3380, B3381, B3386, B3387, B3390, B3392, B3394, B3400, B3402, B3403, B3408, B3409, B3412, B3416, B3420, B3423, B3425, B3431, B3433, B3434, B3436, B3440, B3441, B3444, B3447, B3451, B3453;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3283: goto B3283;
      3295: goto B3295;
      3305: goto B3305;
      3309: goto B3309;
      3315: goto B3315;
      3318: goto B3318;
      3320: goto B3320;
      3321: goto B3321;
      3326: goto B3326;
      3329: goto B3329;
      3332: goto B3332;
      3334: goto B3334;
      3335: goto B3335;
      3344: goto B3344;
      3348: goto B3348;
      3353: goto B3353;
      3365: goto B3365;
      3368: goto B3368;
      3370: goto B3370;
      3372: goto B3372;
      3378: goto B3378;
      3380: goto B3380;
      3381: goto B3381;
      3386: goto B3386;
      3387: goto B3387;
      3390: goto B3390;
      3392: goto B3392;
      3394: goto B3394;
      3400: goto B3400;
      3402: goto B3402;
      3403: goto B3403;
      3408: goto B3408;
      3409: goto B3409;
      3412: goto B3412;
      3416: goto B3416;
      3420: goto B3420;
      3423: goto B3423;
      3425: goto B3425;
      3431: goto B3431;
      3433: goto B3433;
      3434: goto B3434;
      3436: goto B3436;
      3440: goto B3440;
      3441: goto B3441;
      3444: goto B3444;
      3447: goto B3447;
      3451: goto B3451;
      3453: goto B3453;
    else D.Trap('invalid continuation') end;
  B3283:
    D.Reserve(4);
    v1 := D.Pool()+285;
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(3309); goto B3309 end else begin D.Step(3295); goto B3295 end;
  B3295:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Global(12)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 3305;
    D.Enter(27,D.Frame^);
    Exit;
  B3305:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    begin D.Step(3348); goto B3348 end;
  B3309:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3348); goto B3348 end else begin D.Step(3315); goto B3315 end;
  B3315:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3318;
    D.Enter(30,v1);
    Exit;
  B3318:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3321); goto B3321 end else begin D.Step(3320); goto B3320 end;
  B3320:
    D.ReturnFrame();
    Exit;
  B3321:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    PC := 3326;
    D.Enter(23,D.Frame^);
    Exit;
  B3326:
    v1 := D.Words[D.Global(5)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3332); goto B3332 end end else begin D.Step(3329); goto B3329 end;
  B3329:
    D.ResultWord(20);
    PC := 3332;
    D.Enter(15,D.Frame^);
    Exit;
  B3332:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3335); goto B3335 end else begin D.Step(3334); goto B3334 end;
  B3334:
    D.ReturnFrame();
    Exit;
  B3335:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Global(14)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3344;
    D.Enter(27,D.Frame^);
    Exit;
  B3344:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    PC := 3348;
    D.Enter(23,D.Frame^);
    Exit;
  B3348:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    PC := 3353;
    D.Enter(25,D.Frame^);
    Exit;
  B3353:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 1;
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord((v4>=0) and (v4<=6));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(3440); goto B3440 end else begin D.Step(3365); goto B3365 end;
  B3365:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3368:
    D.ResultWord(1);
    PC := 3370;
    D.Enter(15,D.Frame^);
    Exit;
  B3370:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3378); goto B3378 end end else begin D.Step(3372); goto B3372 end;
  B3372:
    v1 := -(1);
    D.ResultWord(22);
    D.ResultWord(v1);
    PC := 3378;
    D.Enter(24,D.Frame^);
    Exit;
  B3378:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3381); goto B3381 end else begin D.Step(3380); goto B3380 end;
  B3380:
    D.ReturnFrame();
    Exit;
  B3381:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3387); goto B3387 end end else begin D.Step(3386); goto B3386 end;
  B3386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    begin D.Step(3387); goto B3387 end;
  B3387:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+3)] := v1;
    begin D.Step(3444); goto B3444 end;
  B3390:
    D.ResultWord(5);
    PC := 3392;
    D.Enter(15,D.Frame^);
    Exit;
  B3392:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3400); goto B3400 end end else begin D.Step(3394); goto B3394 end;
  B3394:
    v1 := -(1);
    D.ResultWord(22);
    D.ResultWord(v1);
    PC := 3400;
    D.Enter(24,D.Frame^);
    Exit;
  B3400:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3403); goto B3403 end else begin D.Step(3402); goto B3402 end;
  B3402:
    D.ReturnFrame();
    Exit;
  B3403:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3409); goto B3409 end end else begin D.Step(3408); goto B3408 end;
  B3408:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    begin D.Step(3409); goto B3409 end;
  B3409:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+3)] := v1;
    begin D.Step(3444); goto B3444 end;
  B3412:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(3434); goto B3434 end else begin D.Step(3416); goto B3416 end;
  B3416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3434); goto B3434 end else begin D.Step(3420); goto B3420 end;
  B3420:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3423;
    D.Enter(31,v1);
    Exit;
  B3423:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3431); goto B3431 end end else begin D.Step(3425); goto B3425 end;
  B3425:
    v1 := -(1);
    D.ResultWord(22);
    D.ResultWord(v1);
    PC := 3431;
    D.Enter(24,D.Frame^);
    Exit;
  B3431:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3444); goto B3444 end else begin D.Step(3433); goto B3433 end;
  B3433:
    D.ReturnFrame();
    Exit;
  B3434:
    PC := 3436;
    D.Enter(25,D.Frame^);
    Exit;
  B3436:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3444); goto B3444 end;
  B3440:
    v1 := D.Argument();
    begin D.Step(3441); goto B3441 end;
  B3441:
    D.Trap('TRAP 72');
    Exit;
  B3444:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(3453); goto B3453 end else begin D.Step(3447); goto B3447 end;
  B3447:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3453); goto B3453 end else begin D.Step(3451); goto B3451 end;
  B3451:
    PC := 3453;
    D.Enter(23,D.Frame^);
    Exit;
  B3453:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B3454, B3458, B3462, B3464, B3465, B3474, B3476, B3477, B3482, B3484, B3487;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3454: goto B3454;
      3458: goto B3458;
      3462: goto B3462;
      3464: goto B3464;
      3465: goto B3465;
      3474: goto B3474;
      3476: goto B3476;
      3477: goto B3477;
      3482: goto B3482;
      3484: goto B3484;
      3487: goto B3487;
    else D.Trap('invalid continuation') end;
  B3454:
    D.Reserve(1);
    PC := 3458;
    D.Enter(25,D.Frame^);
    Exit;
  B3458:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(3465); goto B3465 end else begin D.Step(3462); goto B3462 end;
  B3462:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 3464;
    D.Enter(14,D.Frame^);
    Exit;
  B3464:
    D.ReturnFrame();
    Exit;
  B3465:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := -(1);
    D.ResultWord(22);
    D.ResultWord(v3);
    PC := 3474;
    D.Enter(24,D.Frame^);
    Exit;
  B3474:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3477); goto B3477 end else begin D.Step(3476); goto B3476 end;
  B3476:
    D.ReturnFrame();
    Exit;
  B3477:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3484); goto B3484 end end else begin D.Step(3482); goto B3482 end;
  B3482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(3484); goto B3484 end;
  B3484:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+3)] := v1;
    PC := 3487;
    D.Enter(23,D.Frame^);
    Exit;
  B3487:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B3488, B3500, B3505, B3511, B3514, B3517, B3522, B3527, B3536, B3537, B3540, B3546, B3548;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3488: goto B3488;
      3500: goto B3500;
      3505: goto B3505;
      3511: goto B3511;
      3514: goto B3514;
      3517: goto B3517;
      3522: goto B3522;
      3527: goto B3527;
      3536: goto B3536;
      3537: goto B3537;
      3540: goto B3540;
      3546: goto B3546;
      3548: goto B3548;
    else D.Trap('invalid continuation') end;
  B3488:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(3500); goto B3500 end;
  B3500:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3522); goto B3522 end else begin D.Step(3505); goto B3505 end;
  B3505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(3522); goto B3522 end else begin D.Step(3511); goto B3511 end;
  B3511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3517); goto B3517 end else begin D.Step(3514); goto B3514 end;
  B3514:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(3517); goto B3517 end;
  B3517:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3500); goto B3500 end;
  B3522:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3537); goto B3537 end else begin D.Step(3527); goto B3527 end;
  B3527:
    v1 := D.Pool()+292;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3536;
    D.Enter(13,D.Frame^);
    Exit;
  B3536:
    D.ReturnFrame();
    Exit;
  B3537:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3546); goto B3546 end else begin D.Step(3540); goto B3540 end;
  B3540:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+9)] := 9;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    begin D.Step(3546); goto B3546 end;
  B3546:
    PC := 3548;
    D.Enter(23,D.Frame^);
    Exit;
  B3548:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B3549, B3556, B3558, B3563, B3565, B3567, B3568, B3574, B3578, B3582, B3585, B3588, B3591, B3592, B3594, B3596, B3597, B3603, B3607, B3613, B3616, B3618, B3624, B3627, B3629, B3630, B3632, B3634, B3635, B3637;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3549: goto B3549;
      3556: goto B3556;
      3558: goto B3558;
      3563: goto B3563;
      3565: goto B3565;
      3567: goto B3567;
      3568: goto B3568;
      3574: goto B3574;
      3578: goto B3578;
      3582: goto B3582;
      3585: goto B3585;
      3588: goto B3588;
      3591: goto B3591;
      3592: goto B3592;
      3594: goto B3594;
      3596: goto B3596;
      3597: goto B3597;
      3603: goto B3603;
      3607: goto B3607;
      3613: goto B3613;
      3616: goto B3616;
      3618: goto B3618;
      3624: goto B3624;
      3627: goto B3627;
      3629: goto B3629;
      3630: goto B3630;
      3632: goto B3632;
      3634: goto B3634;
      3635: goto B3635;
      3637: goto B3637;
    else D.Trap('invalid continuation') end;
  B3549:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 22);
    if v3=0 then begin D.Step(3558); goto B3558 end else begin D.Step(3556); goto B3556 end;
  B3556:
    PC := 3558;
    D.Enter(25,D.Frame^);
    Exit;
  B3558:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3568); goto B3568 end else begin D.Step(3563); goto B3563 end;
  B3563:
    PC := 3565;
    D.Enter(25,D.Frame^);
    Exit;
  B3565:
    PC := 3567;
    D.Enter(23,D.Frame^);
    Exit;
  B3567:
    D.ReturnFrame();
    Exit;
  B3568:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(3597); goto B3597 end else begin D.Step(3574); goto B3574 end;
  B3574:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(3592); goto B3592 end else begin D.Step(3578); goto B3578 end;
  B3578:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(3592); goto B3592 end else begin D.Step(3582); goto B3582 end;
  B3582:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3585;
    D.Enter(31,v1);
    Exit;
  B3585:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3637); goto B3637 end else begin D.Step(3588); goto B3588 end;
  B3588:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3591;
    D.Enter(32,v1);
    Exit;
  B3591:
    D.ReturnFrame();
    Exit;
  B3592:
    PC := 3594;
    D.Enter(25,D.Frame^);
    Exit;
  B3594:
    PC := 3596;
    D.Enter(23,D.Frame^);
    Exit;
  B3596:
    D.ReturnFrame();
    Exit;
  B3597:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(3635); goto B3635 end else begin D.Step(3603); goto B3603 end;
  B3603:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(3630); goto B3630 end else begin D.Step(3607); goto B3607 end;
  B3607:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 <> 9);
    if v3=0 then begin D.Step(3630); goto B3630 end else begin D.Step(3613); goto B3613 end;
  B3613:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3616;
    D.Enter(31,v1);
    Exit;
  B3616:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3624); goto B3624 end end else begin D.Step(3618); goto B3618 end;
  B3618:
    v1 := -(1);
    D.ResultWord(22);
    D.ResultWord(v1);
    PC := 3624;
    D.Enter(24,D.Frame^);
    Exit;
  B3624:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3637); goto B3637 end else begin D.Step(3627); goto B3627 end;
  B3627:
    PC := 3629;
    D.Enter(23,D.Frame^);
    Exit;
  B3629:
    D.ReturnFrame();
    Exit;
  B3630:
    PC := 3632;
    D.Enter(25,D.Frame^);
    Exit;
  B3632:
    PC := 3634;
    D.Enter(23,D.Frame^);
    Exit;
  B3634:
    D.ReturnFrame();
    Exit;
  B3635:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 3637;
    D.Enter(14,D.Frame^);
    Exit;
  B3637:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3638, B3642, B3649, B3651, B3653;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3638: goto B3638;
      3642: goto B3642;
      3649: goto B3649;
      3651: goto B3651;
      3653: goto B3653;
    else D.Trap('invalid continuation') end;
  B3638:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(3651); goto B3651 end else begin D.Step(3642); goto B3642 end;
  B3642:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3649;
    D.Enter(28,D.Frame^);
    Exit;
  B3649:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    begin D.Step(3651); goto B3651 end;
  B3651:
    PC := 3653;
    D.Enter(23,D.Frame^);
    Exit;
  B3653:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3654, B3660, B3665, B3666, B3672, B3674, B3677, B3678, B3684, B3688, B3691, B3694, B3696, B3697, B3699, B3701, B3707, B3709, B3710, B3714, B3721, B3724, B3730, B3738, B3747;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3654: goto B3654;
      3660: goto B3660;
      3665: goto B3665;
      3666: goto B3666;
      3672: goto B3672;
      3674: goto B3674;
      3677: goto B3677;
      3678: goto B3678;
      3684: goto B3684;
      3688: goto B3688;
      3691: goto B3691;
      3694: goto B3694;
      3696: goto B3696;
      3697: goto B3697;
      3699: goto B3699;
      3701: goto B3701;
      3707: goto B3707;
      3709: goto B3709;
      3710: goto B3710;
      3714: goto B3714;
      3721: goto B3721;
      3724: goto B3724;
      3730: goto B3730;
      3738: goto B3738;
      3747: goto B3747;
    else D.Trap('invalid continuation') end;
  B3654:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 3660;
    D.Enter(23,D.Frame^);
    Exit;
  B3660:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(3666); goto B3666 end else begin D.Step(3665); goto B3665 end;
  B3665:
    D.ReturnFrame();
    Exit;
  B3666:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 18);
    if v2=0 then begin D.Step(3710); goto B3710 end else begin D.Step(3672); goto B3672 end;
  B3672:
    PC := 3674;
    D.Enter(23,D.Frame^);
    Exit;
  B3674:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(3678); goto B3678 end else begin D.Step(3677); goto B3677 end;
  B3677:
    D.ReturnFrame();
    Exit;
  B3678:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 20);
    if v2=0 then begin D.Step(3701); goto B3701 end else begin D.Step(3684); goto B3684 end;
  B3684:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 3688;
    D.Enter(23,D.Frame^);
    Exit;
  B3688:
    v1 := D.Words[D.Global(5)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3694); goto B3694 end end else begin D.Step(3691); goto B3691 end;
  B3691:
    D.ResultWord(19);
    PC := 3694;
    D.Enter(15,D.Frame^);
    Exit;
  B3694:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3697); goto B3697 end else begin D.Step(3696); goto B3696 end;
  B3696:
    D.ReturnFrame();
    Exit;
  B3697:
    PC := 3699;
    D.Enter(23,D.Frame^);
    Exit;
  B3699:
    begin D.Step(3710); goto B3710 end;
  B3701:
    D.ResultWord(22);
    D.ResultWord(41);
    PC := 3707;
    D.Enter(24,D.Frame^);
    Exit;
  B3707:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3710); goto B3710 end else begin D.Step(3709); goto B3709 end;
  B3709:
    D.ReturnFrame();
    Exit;
  B3710:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(3747); goto B3747 end else begin D.Step(3714); goto B3714 end;
  B3714:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3724); goto B3724 end else begin D.Step(3721); goto B3721 end;
  B3721:
    D.Trap('TRAP 72');
    Exit;
  B3724:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(3738); goto B3738 end else begin D.Step(3730); goto B3730 end;
  B3730:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(3724); goto B3724 end;
  B3738:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+9)] := 10;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    begin D.Step(3747); goto B3747 end;
  B3747:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B3748, B3754, B3759, B3762, B3765, B3766, B3773, B3775, B3777, B3784, B3791, B3794, B3796, B3798, B3803, B3806, B3808, B3810, B3812, B3814, B3820, B3823, B3825, B3827, B3829, B3831, B3833, B3839, B3840, B3842, B3844, B3846, B3848, B3853, B3856, B3858, B3860, B3865, B3867, B3873, B3876, B3878, B3880, B3885, B3887, B3893, B3896, B3898, B3900, B3902, B3908, B3910, B3912, B3914, B3916, B3918, B3920, B3922, B3924, B3925, B3927, B3929, B3932;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3748: goto B3748;
      3754: goto B3754;
      3759: goto B3759;
      3762: goto B3762;
      3765: goto B3765;
      3766: goto B3766;
      3773: goto B3773;
      3775: goto B3775;
      3777: goto B3777;
      3784: goto B3784;
      3791: goto B3791;
      3794: goto B3794;
      3796: goto B3796;
      3798: goto B3798;
      3803: goto B3803;
      3806: goto B3806;
      3808: goto B3808;
      3810: goto B3810;
      3812: goto B3812;
      3814: goto B3814;
      3820: goto B3820;
      3823: goto B3823;
      3825: goto B3825;
      3827: goto B3827;
      3829: goto B3829;
      3831: goto B3831;
      3833: goto B3833;
      3839: goto B3839;
      3840: goto B3840;
      3842: goto B3842;
      3844: goto B3844;
      3846: goto B3846;
      3848: goto B3848;
      3853: goto B3853;
      3856: goto B3856;
      3858: goto B3858;
      3860: goto B3860;
      3865: goto B3865;
      3867: goto B3867;
      3873: goto B3873;
      3876: goto B3876;
      3878: goto B3878;
      3880: goto B3880;
      3885: goto B3885;
      3887: goto B3887;
      3893: goto B3893;
      3896: goto B3896;
      3898: goto B3898;
      3900: goto B3900;
      3902: goto B3902;
      3908: goto B3908;
      3910: goto B3910;
      3912: goto B3912;
      3914: goto B3914;
      3916: goto B3916;
      3918: goto B3918;
      3920: goto B3920;
      3922: goto B3922;
      3924: goto B3924;
      3925: goto B3925;
      3927: goto B3927;
      3929: goto B3929;
      3932: goto B3932;
    else D.Trap('invalid continuation') end;
  B3748:
    D.Reserve(1);
    v1 := D.Pool()+297;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3754); goto B3754 end;
  B3754:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3762); goto B3762 end else begin D.Step(3759); goto B3759 end;
  B3759:
    D.Trap('TRAP 72');
    Exit;
  B3762:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(3766); goto B3766 end else begin D.Step(3765); goto B3765 end;
  B3765:
    D.ReturnFrame();
    Exit;
  B3766:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(3777); goto B3777 end else begin D.Step(3773); goto B3773 end;
  B3773:
    PC := 3775;
    D.Enter(33,D.Frame^);
    Exit;
  B3775:
    begin D.Step(3754); goto B3754 end;
  B3777:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 22);
    if v3=0 then begin D.Step(3929); goto B3929 end else begin D.Step(3784); goto B3784 end;
  B3784:
    v1 := D.Words[D.Global(13)];
    v2 := Ord((v1>=0) and (v1<=22));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3924); goto B3924 end else begin D.Step(3791); goto B3791 end;
  B3791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3794:
    PC := 3796;
    D.Enter(37,D.Frame^);
    Exit;
  B3796:
    begin D.Step(3754); goto B3754 end;
  B3798:
    v1 := -(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 3803;
    D.Enter(24,D.Frame^);
    Exit;
  B3803:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3754); goto B3754 end else begin D.Step(3806); goto B3806 end;
  B3806:
    PC := 3808;
    D.Enter(32,D.Frame^);
    Exit;
  B3808:
    begin D.Step(3754); goto B3754 end;
  B3810:
    PC := 3812;
    D.Enter(34,D.Frame^);
    Exit;
  B3812:
    begin D.Step(3754); goto B3754 end;
  B3814:
    D.ResultWord(22);
    D.ResultWord(41);
    PC := 3820;
    D.Enter(24,D.Frame^);
    Exit;
  B3820:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3754); goto B3754 end else begin D.Step(3823); goto B3823 end;
  B3823:
    PC := 3825;
    D.Enter(23,D.Frame^);
    Exit;
  B3825:
    begin D.Step(3754); goto B3754 end;
  B3827:
    PC := 3829;
    D.Enter(25,D.Frame^);
    Exit;
  B3829:
    PC := 3831;
    D.Enter(23,D.Frame^);
    Exit;
  B3831:
    begin D.Step(3754); goto B3754 end;
  B3833:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3840); goto B3840 end else begin D.Step(3839); goto B3839 end;
  B3839:
    D.ReturnFrame();
    Exit;
  B3840:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 3842;
    D.Enter(14,D.Frame^);
    Exit;
  B3842:
    begin D.Step(3754); goto B3754 end;
  B3844:
    PC := 3846;
    D.Enter(36,D.Frame^);
    Exit;
  B3846:
    begin D.Step(3754); goto B3754 end;
  B3848:
    v1 := -(1);
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 3853;
    D.Enter(24,D.Frame^);
    Exit;
  B3853:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3754); goto B3754 end else begin D.Step(3856); goto B3856 end;
  B3856:
    PC := 3858;
    D.Enter(32,D.Frame^);
    Exit;
  B3858:
    begin D.Step(3754); goto B3754 end;
  B3860:
    v1 := -(1);
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 3865;
    D.Enter(24,D.Frame^);
    Exit;
  B3865:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3873); goto B3873 end end else begin D.Step(3867); goto B3867 end;
  B3867:
    v1 := -(1);
    D.ResultWord(22);
    D.ResultWord(v1);
    PC := 3873;
    D.Enter(24,D.Frame^);
    Exit;
  B3873:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3754); goto B3754 end else begin D.Step(3876); goto B3876 end;
  B3876:
    PC := 3878;
    D.Enter(23,D.Frame^);
    Exit;
  B3878:
    begin D.Step(3754); goto B3754 end;
  B3880:
    v1 := -(1);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 3885;
    D.Enter(24,D.Frame^);
    Exit;
  B3885:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3893); goto B3893 end end else begin D.Step(3887); goto B3887 end;
  B3887:
    v1 := -(1);
    D.ResultWord(22);
    D.ResultWord(v1);
    PC := 3893;
    D.Enter(24,D.Frame^);
    Exit;
  B3893:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3754); goto B3754 end else begin D.Step(3896); goto B3896 end;
  B3896:
    PC := 3898;
    D.Enter(23,D.Frame^);
    Exit;
  B3898:
    begin D.Step(3754); goto B3754 end;
  B3900:
    PC := 3902;
    D.Enter(25,D.Frame^);
    Exit;
  B3902:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 <> 6);
    if v3=0 then begin D.Step(3912); goto B3912 end else begin D.Step(3908); goto B3908 end;
  B3908:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 3910;
    D.Enter(14,D.Frame^);
    Exit;
  B3910:
    begin D.Step(3754); goto B3754 end;
  B3912:
    PC := 3914;
    D.Enter(32,D.Frame^);
    Exit;
  B3914:
    begin D.Step(3754); goto B3754 end;
  B3916:
    PC := 3918;
    D.Enter(35,D.Frame^);
    Exit;
  B3918:
    begin D.Step(3754); goto B3754 end;
  B3920:
    PC := 3922;
    D.Enter(38,D.Frame^);
    Exit;
  B3922:
    begin D.Step(3754); goto B3754 end;
  B3924:
    v1 := D.Argument();
    begin D.Step(3925); goto B3925 end;
  B3925:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 3927;
    D.Enter(14,D.Frame^);
    Exit;
  B3927:
    begin D.Step(3754); goto B3754 end;
  B3929:
    D.Trap('TRAP 72');
    Exit;
  B3932:
    begin D.Step(3754); goto B3754 end;
  end;
  procedure Routine39;
  label B3934, B3938, B3943, B3954, B3956;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3934: goto B3934;
      3938: goto B3938;
      3943: goto B3943;
      3954: goto B3954;
      3956: goto B3956;
    else D.Trap('invalid continuation') end;
  B3934:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    begin D.Step(3938); goto B3938 end;
  B3938:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3956); goto B3956 end else begin D.Step(3943); goto B3943 end;
  B3943:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Global(12)] := v2;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(11);
    PC := 3954;
    D.Invoke(D.Target(12),5);
    Exit;
  B3954:
    begin D.Step(3938); goto B3938 end;
  B3956:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3957, B3964, B3966, B3969, B3975, B3976, B3978, B3981, B4024, B4035, B4037, B4040, B4042, B4045, B4051, B4056, B4058, B4060, B4065, B4077;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      3957: goto B3957;
      3964: goto B3964;
      3966: goto B3966;
      3969: goto B3969;
      3975: goto B3975;
      3976: goto B3976;
      3978: goto B3978;
      3981: goto B3981;
      4024: goto B4024;
      4035: goto B4035;
      4037: goto B4037;
      4040: goto B4040;
      4042: goto B4042;
      4045: goto B4045;
      4051: goto B4051;
      4056: goto B4056;
      4058: goto B4058;
      4060: goto B4060;
      4065: goto B4065;
      4077: goto B4077;
    else D.Trap('invalid continuation') end;
  B3957:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3964;
    D.Enter(9,D.Frame^);
    Exit;
  B3964:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3969); goto B3969 end else begin D.Step(3966); goto B3966 end;
  B3966:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3969:
    v1 := D.Global(12);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 3975;
    D.Invoke(D.Target(12),4);
    Exit;
  B3975:
    PC := 3976;
    D.Enter(7,D.Frame^);
    Exit;
  B3976:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3981); goto B3981 end else begin D.Step(3978); goto B3978 end;
  B3978:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3981:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+5)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+8)] := 1;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+3)] := 1;
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v12)+4)] := 0;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := -(1);
    D.Words[D.Check(Int64(v13)+9)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v15)+7)] := 22;
    v16 := D.Words[D.Global(4)];
    D.ResultWord(v16);
    D.ResultWord(15);
    PC := 4024;
    D.Invoke(D.Target(1),2);
    Exit;
  B4024:
    v1 := -(1);
    D.Words[D.Global(13)] := v1;
    v2 := D.Words[D.Global(15)];
    v3 := D.Pool()+320;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    PC := 4035;
    D.Enter(23,D.Frame^);
    Exit;
  B4035:
    PC := 4037;
    D.Enter(29,D.Frame^);
    Exit;
  B4037:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(4045); goto B4045 end else begin D.Step(4040); goto B4040 end;
  B4040:
    PC := 4042;
    D.Enter(39,D.Frame^);
    Exit;
  B4042:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4045:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(4056); goto B4056 end else begin D.Step(4051); goto B4051 end;
  B4051:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(4058); goto B4058 end;
  B4056:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(4058); goto B4058 end;
  B4058:
    PC := 4060;
    D.Enter(39,D.Frame^);
    Exit;
  B4060:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 4065;
    D.Invoke(D.Target(3),3);
    Exit;
  B4065:
    v1 := D.Pool()+321;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(3),10);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4077;
    D.Enter(5,D.Frame^);
    Exit;
  B4077:
    D.Release(1);
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4082, B4107, B4111, B4118, B4124, B4128;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4082: goto B4082;
      4107: goto B4107;
      4111: goto B4111;
      4118: goto B4118;
      4124: goto B4124;
      4128: goto B4128;
    else D.Trap('invalid continuation') end;
  B4082:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 255;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(1);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 4107;
    D.Invoke(D.Target(8),1);
    Exit;
  B4107:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4111;
    D.Invoke(D.Target(8),9);
    Exit;
  B4111:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 4118;
    D.Enter(40,D.Frame^);
    Exit;
  B4118:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4128); goto B4128 end else begin D.Step(4124); goto B4124 end;
  B4124:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4128:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4129, B4139, B4150, B4155, B4180, B4182;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4129: goto B4129;
      4139: goto B4139;
      4150: goto B4150;
      4155: goto B4155;
      4180: goto B4180;
      4182: goto B4182;
    else D.Trap('invalid continuation') end;
  B4129:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 4139;
    D.Invoke(D.Target(9),6);
    Exit;
  B4139:
    v1 := D.ExternalWord(D.Target(4),1);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 4150;
    D.Invoke(D.Target(4),1);
    Exit;
  B4150:
    v1 := D.ExternalWord(D.Target(4),3);
    if v1=0 then begin D.Step(4182); goto B4182 end else begin D.Step(4155); goto B4155 end;
  B4155:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Check(Int64(v1)+3)] := 1;
    v4 := D.Pool()+324;
    v5 := D.Pool()+325;
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 4180;
    D.Invoke(D.Target(9),7);
    Exit;
  B4180:
    D.Release(4);
    begin D.Step(4182); goto B4182 end;
  B4182:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B4183, B4194;
  var v1, v2: LongInt;
  begin
    case PC of
      4183: goto B4183;
      4194: goto B4194;
    else D.Trap('invalid continuation') end;
  B4183:
    v1 := D.Pool()+326;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(160);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4194;
    D.Invoke(D.Target(6),5);
    Exit;
  B4194:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4195, B4212, B4214, B4221, B4238, B4240, B4242, B4245, B4262;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4195: goto B4195;
      4212: goto B4212;
      4214: goto B4214;
      4221: goto B4221;
      4238: goto B4238;
      4240: goto B4240;
      4242: goto B4242;
      4245: goto B4245;
      4262: goto B4262;
    else D.Trap('invalid continuation') end;
  B4195:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(12)] := 2147483520;
    v1 := D.Global(2);
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 4212;
    D.Invoke(D.Target(10),3);
    Exit;
  B4212:
    PC := 4214;
    D.Enter(42,D.Frame^);
    Exit;
  B4214:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4238); goto B4238 end end else begin D.Step(4221); goto B4221 end;
  B4221:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Check(v4);
    if (0<0) or (0>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Bytes[D.ByteIndex(v6,0)];
    v8 := Ord(v7 <> 60);
    D.ResultWord(v8);
    begin D.Step(4238); goto B4238 end;
  B4238:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4245); goto B4245 end else begin D.Step(4240); goto B4240 end;
  B4240:
    PC := 4242;
    D.Enter(43,D.Frame^);
    Exit;
  B4242:
    D.Finished^ := True;
    Exit;
  B4245:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4262;
    D.Enter(41,D.Frame^);
    Exit;
  B4262:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    176..252: Routine1;
    253..283: Routine2;
    284..322: Routine3;
    323..351: Routine4;
    353..359: Routine5;
    362..382: Routine6;
    384..385: Routine7;
    388..450: Routine8;
    456..539: Routine9;
    556..591: Routine11;
    603..688: Routine10;
    705..1018: Routine12;
    1019..1054: Routine13;
    1057..1098: Routine14;
    1101..1149: Routine15;
    1151..1185: Routine16;
    1198..1271: Routine17;
    1274..1338: Routine18;
    1344..1451: Routine19;
    1459..1767: Routine20;
    1771..1820: Routine22;
    1821..2120: Routine21;
    2124..2759: Routine23;
    2760..2760: Routine23_1;
    2761..2815: Routine24;
    2829..2873: Routine25;
    2874..2938: Routine26;
    2940..3000: Routine27;
    3002..3044: Routine28;
    3048..3069: Routine30;
    3071..3106: Routine31;
    3108..3282: Routine32;
    3283..3453: Routine33;
    3454..3487: Routine34;
    3488..3548: Routine35;
    3549..3637: Routine36;
    3638..3653: Routine37;
    3654..3747: Routine38;
    3748..3932: Routine29;
    3934..3956: Routine39;
    3957..4077: Routine40;
    4082..4128: Routine41;
    4129..4182: Routine42;
    4183..4194: Routine43;
    4195..4262: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

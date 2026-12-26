unit ExAot172_mshell;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/mshell.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init172(var Image: TCodeModule);
procedure Run172(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init172(var Image: TCodeModule);
  const DataBytes: array[0..1663] of Byte = (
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
    79,32,87,32,78,0,0,0,3,3,0,0,139,3,0,0,14,3,0,0,150,3,0,0,25,3,0,0,161,3,0,0,
    36,3,0,0,172,3,0,0,47,3,0,0,183,3,0,0,58,3,0,0,194,3,0,0,69,3,0,0,205,3,0,0,
    80,3,0,0,216,3,0,0,91,3,0,0,227,3,0,0,102,3,0,0,238,3,0,0,113,3,0,0,249,3,0,0,
    128,3,0,0,20,4,0,0,32,4,0,0,32,4,0,0,32,4,0,0,32,4,0,0,32,4,0,0,32,4,0,0,
    32,4,0,0,32,4,0,0,8,4,0,0,92,110,35,101,114,114,111,114,32,97,116,32,37,100,46,37,100,92,110,0,
    92,110,0,0,92,110,35,101,114,114,111,114,32,97,116,32,37,100,46,37,100,92,110,0,35,117,110,101,120,112,101,99,
    116,101,100,32,115,121,109,98,111,108,58,32,0,0,0,0,92,110,0,0,92,110,35,101,114,114,111,114,32,97,116,32,
    37,100,46,37,100,92,110,0,35,115,121,109,98,111,108,32,34,0,0,0,34,32,119,97,115,32,101,120,112,101,99,116,
    101,100,92,110,0,0,0,0,92,110,0,0,0,0,0,0,35,32,0,0,45,45,32,105,108,108,101,103,97,108,32,110,
    117,109,98,101,114,0,0,0,92,110,0,0,91,121,47,110,93,63,0,0,37,99,92,110,0,0,0,0,35,99,108,111,
    115,101,32,100,101,108,105,109,105,116,101,114,32,111,102,32,115,116,114,105,110,103,32,109,105,115,115,101,100,0,0,0,
    35,0,0,0,63,0,0,0,63,32,0,0,42,0,0,0,35,116,111,111,32,108,111,110,103,32,97,114,103,117,109,101,
    110,116,32,34,36,37,100,34,0,0,0,0,0,0,0,0,0,0,0,0,35,116,111,111,32,108,111,110,103,32,115,116,
    114,105,110,103,32,69,110,118,105,114,111,110,109,101,110,116,46,34,37,115,34,0,0,0,0,0,0,0,0,0,0,0,
    37,115,92,110,0,0,0,0,35,105,108,108,101,103,97,108,32,110,117,109,98,101,114,0,73,70,0,0,84,72,69,78,
    0,0,0,0,69,76,83,69,0,0,0,0,69,78,68,0,87,72,73,76,69,0,0,0,68,79,0,0,82,69,80,69,
    65,84,0,0,85,78,84,73,76,0,0,0,76,79,79,80,0,0,0,0,69,88,73,84,0,0,0,0,72,65,76,84,
    0,0,0,0,103,101,116,95,115,121,40,0,41,92,110,0,72,9,0,0,6,9,0,0,112,9,0,0,112,9,0,0,
    112,9,0,0,72,9,0,0,248,8,0,0,253,8,0,0,112,9,0,0,112,9,0,0,112,9,0,0,112,9,0,0,
    112,9,0,0,112,9,0,0,79,9,0,0,79,9,0,0,79,9,0,0,79,9,0,0,79,9,0,0,79,9,0,0,
    79,9,0,0,79,9,0,0,79,9,0,0,79,9,0,0,112,9,0,0,112,9,0,0,40,9,0,0,2,9,0,0,
    10,9,0,0,112,117,115,104,40,0,0,0,44,32,34,37,99,34,41,92,110,0,0,0,112,111,112,40,0,0,0,0,
    44,32,34,37,99,34,41,92,110,0,0,0,121,11,0,0,135,11,0,0,149,11,0,0,156,11,0,0,128,11,0,0,
    142,11,0,0,189,11,0,0,201,11,0,0,213,11,0,0,219,11,0,0,195,11,0,0,207,11,0,0,37,115,92,110,
    0,0,0,0,35,99,111,109,112,97,114,105,110,103,32,111,112,101,114,97,116,105,111,110,32,109,105,115,115,101,100,0,
    114,101,97,100,40,34,37,115,34,41,0,0,85,13,0,0,160,13,0,0,160,13,0,0,160,13,0,0,108,13,0,0,
    160,13,0,0,131,13,0,0,69,88,73,84,32,111,117,116,32,111,102,32,76,79,79,80,0,0,0,0,6,15,0,0,
    133,15,0,0,18,15,0,0,52,15,0,0,56,15,0,0,133,15,0,0,88,15,0,0,108,15,0,0,68,15,0,0,
    124,15,0,0,128,15,0,0,41,15,0,0,133,15,0,0,133,15,0,0,133,15,0,0,133,15,0,0,133,15,0,0,
    133,15,0,0,22,15,0,0,35,15,0,0,133,15,0,0,133,15,0,0,2,15,0,0,0,0,0,0,99,108,111,115,
    101,40,34,37,115,34,41,0,0,0,0,0,0,0,0,0,32,32,34,109,115,104,101,108,108,34,32,45,32,99,111,109,
    109,97,110,100,32,102,105,108,101,115,32,105,110,116,101,114,112,114,101,116,105,110,103,32,117,116,105,108,105,116,121,32,
    40,99,41,32,75,82,79,78,79,83,92,110,117,115,97,103,101,58,92,110,32,32,32,109,115,104,101,108,108,32,60,99,
    111,109,109,97,110,100,95,102,105,108,101,95,110,97,109,101,32,123,32,97,114,103,117,109,101,110,116,32,125,92,110,92,
    110,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,72,97,100,121,
    44,32,79,99,116,32,49,55,32,49,57,57,48,46,92,110,0,0,0,0,147,16,0,0,180,0,0,0,1,1,0,0,
    32,1,0,0,71,1,0,0,115,1,0,0,145,1,0,0,154,1,0,0,176,1,0,0,180,1,0,0,248,1,0,0,
    139,2,0,0,92,2,0,0,241,2,0,0,43,4,0,0,81,4,0,0,125,4,0,0,175,4,0,0,222,4,0,0,
    42,5,0,0,112,5,0,0,227,5,0,0,77,7,0,0,27,7,0,0,124,8,0,0,246,10,0,0,58,11,0,0,
    103,11,0,0,169,11,0,0,231,11,0,0,212,14,0,0,18,12,0,0,41,12,0,0,78,12,0,0,255,12,0,0,
    173,13,0,0,207,13,0,0,12,14,0,0,101,14,0,0,117,14,0,0,142,15,0,0,165,15,0,0,34,16,0,0,
    81,16,0,0,135,16,0,0,15,0,0,0,64,0,0,0,4,0,0,0,2,0,0,0,3,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'mshell'; Path := Name+'.pas';
    Pool := 365; Procs := 45; Code := Procs;
    Multi := 3; Extra := 130;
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
    Imports[10].Target := 4;
    Imports[11].Target := 3;
  end end;

procedure Run172(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B180, B186, B188, B190, B196, B205, B210, B225, B227, B237, B242, B248, B256;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      180: goto B180;
      186: goto B186;
      188: goto B188;
      190: goto B190;
      196: goto B196;
      205: goto B205;
      210: goto B210;
      225: goto B225;
      227: goto B227;
      237: goto B237;
      242: goto B242;
      248: goto B248;
      256: goto B256;
    else D.Trap('invalid continuation') end;
  B180:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(188); goto B188 end else begin D.Step(186); goto B186 end;
  B186:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B188:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(190); goto B190 end;
  B190:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(237); goto B237 end else begin D.Step(196); goto B196 end;
  B196:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(237); goto B237 end else begin D.Step(205); goto B205 end;
  B205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(237); goto B237 end else begin D.Step(210); goto B210 end;
  B210:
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
    if v9=0 then begin D.Step(227); goto B227 end else begin D.Step(225); goto B225 end;
  B225:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B227:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(190); goto B190 end;
  B237:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(256); goto B256 end end else begin D.Step(242); goto B242 end;
  B242:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(256); goto B256 end end else begin D.Step(248); goto B248 end;
  B248:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(256); goto B256 end;
  B256:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B257, B262, B268, B279, B287;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      257: goto B257;
      262: goto B262;
      268: goto B268;
      279: goto B279;
      287: goto B287;
    else D.Trap('invalid continuation') end;
  B257:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(262); goto B262 end;
  B262:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(287); goto B287 end else begin D.Step(268); goto B268 end;
  B268:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 32);
    if v6=0 then begin D.Step(287); goto B287 end else begin D.Step(279); goto B279 end;
  B279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(262); goto B262 end;
  B287:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B288, B293, B299, B310, B318, B326;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      288: goto B288;
      293: goto B293;
      299: goto B299;
      310: goto B310;
      318: goto B318;
      326: goto B326;
    else D.Trap('invalid continuation') end;
  B288:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(293); goto B293 end;
  B293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(326); goto B326 end else begin D.Step(299); goto B299 end;
  B299:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <> 32);
    if v6=0 then begin D.Step(326); goto B326 end else begin D.Step(310); goto B310 end;
  B310:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    if v5=0 then begin D.Step(326); goto B326 end else begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(293); goto B293 end;
  B326:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B327, B332, B337, B344, B353, B358, B363, B370;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      327: goto B327;
      332: goto B332;
      337: goto B337;
      344: goto B344;
      353: goto B353;
      358: goto B358;
      363: goto B363;
      370: goto B370;
    else D.Trap('invalid continuation') end;
  B327:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(332); goto B332 end;
  B332:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 7);
    if v2=0 then begin D.Step(358); goto B358 end else begin D.Step(337); goto B337 end;
  B337:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(358); goto B358 end else begin D.Step(344); goto B344 end;
  B344:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(358); goto B358 end else begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(332); goto B332 end;
  B358:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 7);
    if v2=0 then begin D.ResultWord(0); begin D.Step(370); goto B370 end end else begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(370); goto B370 end;
  B370:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B371, B377, B379, B386, B399;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      371: goto B371;
      377: goto B377;
      379: goto B379;
      386: goto B386;
      399: goto B399;
    else D.Trap('invalid continuation') end;
  B371:
    D.SaveValues();
    v1 := D.ExternalWord(D.Target(3),8);
    if v1=0 then begin D.Step(379); goto B379 end else begin D.Step(377); goto B377 end;
  B377:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B379:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 386;
    D.Invoke(D.Target(6),5);
    Exit;
  B386:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 399;
    D.Invoke(D.Target(6),7);
    Exit;
  B399:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B401, B407;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      401: goto B401;
      407: goto B407;
    else D.Trap('invalid continuation') end;
  B401:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 407;
    D.Enter(5,D.Frame^);
    Exit;
  B407:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B410, B415, B417, B430;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      410: goto B410;
      415: goto B415;
      417: goto B417;
      430: goto B430;
    else D.Trap('invalid continuation') end;
  B410:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(417); goto B417 end else begin D.Step(415); goto B415 end;
  B415:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B417:
    v1 := D.ExternalWord(D.Target(12),3);
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 430;
    D.Invoke(D.Target(6),7);
    Exit;
  B430:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B432, B433;
  var v1: LongInt;
  begin
    case PC of
      432: goto B432;
      433: goto B433;
    else D.Trap('invalid continuation') end;
  B432:
    PC := 433;
    D.Enter(7,D.Frame^);
    Exit;
  B433:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B436, B444, B449, B450, B465, B466, B468, B469, B480, B498;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      436: goto B436;
      444: goto B444;
      449: goto B449;
      450: goto B450;
      465: goto B465;
      466: goto B466;
      468: goto B468;
      469: goto B469;
      480: goto B480;
      498: goto B498;
    else D.Trap('invalid continuation') end;
  B436:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(450); goto B450 end else begin D.Step(444); goto B444 end;
  B444:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 449;
    D.Invoke(D.Target(8),1);
    Exit;
  B449:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(450); goto B450 end;
  B450:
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
    PC := 465;
    D.Invoke(D.Target(12),6);
    Exit;
  B465:
    PC := 466;
    D.Enter(8,D.Frame^);
    Exit;
  B466:
    v1 := D.Argument();
    if v1=0 then begin D.Step(469); goto B469 end else begin D.Step(468); goto B468 end;
  B468:
    D.ReturnFrame();
    Exit;
  B469:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(498); goto B498 end else begin D.Step(480); goto B480 end;
  B480:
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
    if v12=0 then begin D.Step(480); goto B480 end else begin D.Step(498); goto B498 end;
  B498:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    D.Bytes[D.ByteIndex(v4,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B504, B525, B537, B541, B543, B546, B564, B577, B581, B583, B587;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      504: goto B504;
      525: goto B525;
      537: goto B537;
      541: goto B541;
      543: goto B543;
      546: goto B546;
      564: goto B564;
      577: goto B577;
      581: goto B581;
      583: goto B583;
      587: goto B587;
    else D.Trap('invalid continuation') end;
  B504:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.ExternalWord(D.Target(2),10);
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
    PC := 525;
    D.Invoke(D.Target(3),63);
    Exit;
  B525:
    D.Release(1);
    v1 := D.Pool()+7;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 537;
    D.Enter(6,D.Frame^);
    Exit;
  B537:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(543); goto B543 end else begin D.Step(541); goto B541 end;
  B541:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B543:
    PC := 546;
    D.Invoke(D.Target(5),33);
    Exit;
  B546:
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
    PC := 564;
    D.Invoke(D.Target(3),10);
    Exit;
  B564:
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
    PC := 577;
    D.Enter(6,D.Frame^);
    Exit;
  B577:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(583); goto B583 end else begin D.Step(581); goto B581 end;
  B581:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B583:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 587;
    D.Invoke(D.Target(3),18);
    Exit;
  B587:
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
  procedure Routine12;
  label B604, B611, B624, B637, B639;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      604: goto B604;
      611: goto B611;
      624: goto B624;
      637: goto B637;
      639: goto B639;
    else D.Trap('invalid continuation') end;
  B604:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(639); goto B639 end else begin D.Step(611); goto B611 end;
  B611:
    v1 := D.Pool()+17;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(11)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 624;
    D.Invoke(D.Target(6),5);
    Exit;
  B624:
    D.Release(1);
    v1 := D.Pool()+23;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 637;
    D.Invoke(D.Target(6),5);
    Exit;
  B637:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B639:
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
  procedure Routine11;
  label B651, B657, B663, B665, B667, B673, B685, B689, B693, B697, B703, B708, B710, B712, B715, B717, B725, B734, B736;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      651: goto B651;
      657: goto B657;
      663: goto B663;
      665: goto B665;
      667: goto B667;
      673: goto B673;
      685: goto B685;
      689: goto B689;
      693: goto B693;
      697: goto B697;
      703: goto B703;
      708: goto B708;
      710: goto B710;
      712: goto B712;
      715: goto B715;
      717: goto B717;
      725: goto B725;
      734: goto B734;
      736: goto B736;
    else D.Trap('invalid continuation') end;
  B651:
    D.Reserve(1);
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 657;
    D.Invoke(D.Target(3),17);
    Exit;
  B657:
    v1 := D.Argument();
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(665); goto B665 end else begin D.Step(663); goto B663 end;
  B663:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B665:
    D.Words[D.Global(8)] := 0;
    begin D.Step(667); goto B667 end;
  B667:
    v1 := D.Words[D.Global(6)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 673;
    D.Invoke(D.Target(3),36);
    Exit;
  B673:
    v1 := D.Pool()+30;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(3),10);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 685;
    D.Enter(6,D.Frame^);
    Exit;
  B685:
    D.Release(1);
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(710); goto B710 end end else begin D.Step(689); goto B689 end;
  B689:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 693;
    D.Invoke(D.Target(3),17);
    Exit;
  B693:
    v1 := D.Words[D.Global(7)];
    v2 := D.Argument();
    v3 := Ord(v2 >= v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(710); goto B710 end end else begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 30);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(710); goto B710 end end else begin D.Step(703); goto B703 end;
  B703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 10);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(710); goto B710 end end else begin D.Step(708); goto B708 end;
  B708:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 710;
    D.Enter(12,D.Frame^);
    Exit;
  B710:
    v1 := D.Argument();
    if v1=0 then begin D.Step(667); goto B667 end else begin D.Step(712); goto B712 end;
  B712:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(717); goto B717 end else begin D.Step(715); goto B715 end;
  B715:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B717:
    v1 := D.Global(8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(734); goto B734 end end else begin D.Step(725); goto B725 end;
  B725:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    D.ResultWord(v4);
    begin D.Step(734); goto B734 end;
  B734:
    v1 := D.Argument();
    if v1=0 then begin D.Step(717); goto B717 end else begin D.Step(736); goto B736 end;
  B736:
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
  procedure Routine13;
  label B753, B768, B771, B781, B782, B792, B793, B803, B804, B814, B815, B825, B826, B836, B837, B847, B848, B858, B859, B869, B870, B880, B881, B893, B896, B906, B907, B917, B918, B928, B929, B939, B940, B950, B951, B961, B962, B972, B973, B983, B984, B994, B995, B1005, B1006, B1016, B1017, B1029, B1032, B1043, B1044, B1054, B1055, B1056, B1066;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      753: goto B753;
      768: goto B768;
      771: goto B771;
      781: goto B781;
      782: goto B782;
      792: goto B792;
      793: goto B793;
      803: goto B803;
      804: goto B804;
      814: goto B814;
      815: goto B815;
      825: goto B825;
      826: goto B826;
      836: goto B836;
      837: goto B837;
      847: goto B847;
      848: goto B848;
      858: goto B858;
      859: goto B859;
      869: goto B869;
      870: goto B870;
      880: goto B880;
      881: goto B881;
      893: goto B893;
      896: goto B896;
      906: goto B906;
      907: goto B907;
      917: goto B917;
      918: goto B918;
      928: goto B928;
      929: goto B929;
      939: goto B939;
      940: goto B940;
      950: goto B950;
      951: goto B951;
      961: goto B961;
      962: goto B962;
      972: goto B972;
      973: goto B973;
      983: goto B983;
      984: goto B984;
      994: goto B994;
      995: goto B995;
      1005: goto B1005;
      1006: goto B1006;
      1016: goto B1016;
      1017: goto B1017;
      1029: goto B1029;
      1032: goto B1032;
      1043: goto B1043;
      1044: goto B1044;
      1054: goto B1054;
      1055: goto B1055;
      1056: goto B1056;
      1066: goto B1066;
    else D.Trap('invalid continuation') end;
  B753:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+82;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=32));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1055); goto B1055 end else begin D.Step(768); goto B768 end;
  B768:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B771:
    v1 := D.Pool()+34;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 781;
    D.Invoke(D.Target(6),5);
    Exit;
  B781:
    D.ReturnFrame();
    Exit;
  B782:
    v1 := D.Pool()+35;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 792;
    D.Invoke(D.Target(6),5);
    Exit;
  B792:
    D.ReturnFrame();
    Exit;
  B793:
    v1 := D.Pool()+37;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 803;
    D.Invoke(D.Target(6),5);
    Exit;
  B803:
    D.ReturnFrame();
    Exit;
  B804:
    v1 := D.Pool()+39;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 814;
    D.Invoke(D.Target(6),5);
    Exit;
  B814:
    D.ReturnFrame();
    Exit;
  B815:
    v1 := D.Pool()+41;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 825;
    D.Invoke(D.Target(6),5);
    Exit;
  B825:
    D.ReturnFrame();
    Exit;
  B826:
    v1 := D.Pool()+43;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 836;
    D.Invoke(D.Target(6),5);
    Exit;
  B836:
    D.ReturnFrame();
    Exit;
  B837:
    v1 := D.Pool()+45;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 847;
    D.Invoke(D.Target(6),5);
    Exit;
  B847:
    D.ReturnFrame();
    Exit;
  B848:
    v1 := D.Pool()+46;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 858;
    D.Invoke(D.Target(6),5);
    Exit;
  B858:
    D.ReturnFrame();
    Exit;
  B859:
    v1 := D.Pool()+47;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 869;
    D.Invoke(D.Target(6),5);
    Exit;
  B869:
    D.ReturnFrame();
    Exit;
  B870:
    v1 := D.Pool()+48;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 880;
    D.Invoke(D.Target(6),5);
    Exit;
  B880:
    D.ReturnFrame();
    Exit;
  B881:
    v1 := D.Pool()+49;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(14)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 893;
    D.Invoke(D.Target(6),5);
    Exit;
  B893:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B896:
    v1 := D.Pool()+50;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 906;
    D.Invoke(D.Target(6),5);
    Exit;
  B906:
    D.ReturnFrame();
    Exit;
  B907:
    v1 := D.Pool()+54;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 917;
    D.Invoke(D.Target(6),5);
    Exit;
  B917:
    D.ReturnFrame();
    Exit;
  B918:
    v1 := D.Pool()+56;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 928;
    D.Invoke(D.Target(6),5);
    Exit;
  B928:
    D.ReturnFrame();
    Exit;
  B929:
    v1 := D.Pool()+58;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 939;
    D.Invoke(D.Target(6),5);
    Exit;
  B939:
    D.ReturnFrame();
    Exit;
  B940:
    v1 := D.Pool()+59;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 950;
    D.Invoke(D.Target(6),5);
    Exit;
  B950:
    D.ReturnFrame();
    Exit;
  B951:
    v1 := D.Pool()+61;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 961;
    D.Invoke(D.Target(6),5);
    Exit;
  B961:
    D.ReturnFrame();
    Exit;
  B962:
    v1 := D.Pool()+63;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 972;
    D.Invoke(D.Target(6),5);
    Exit;
  B972:
    D.ReturnFrame();
    Exit;
  B973:
    v1 := D.Pool()+66;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 983;
    D.Invoke(D.Target(6),5);
    Exit;
  B983:
    D.ReturnFrame();
    Exit;
  B984:
    v1 := D.Pool()+67;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 994;
    D.Invoke(D.Target(6),5);
    Exit;
  B994:
    D.ReturnFrame();
    Exit;
  B995:
    v1 := D.Pool()+68;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1005;
    D.Invoke(D.Target(6),5);
    Exit;
  B1005:
    D.ReturnFrame();
    Exit;
  B1006:
    v1 := D.Pool()+69;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1016;
    D.Invoke(D.Target(6),5);
    Exit;
  B1016:
    D.ReturnFrame();
    Exit;
  B1017:
    v1 := D.Pool()+70;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(15)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1029;
    D.Invoke(D.Target(6),5);
    Exit;
  B1029:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1032:
    v1 := D.Pool()+72;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1043;
    D.Invoke(D.Target(6),5);
    Exit;
  B1043:
    D.ReturnFrame();
    Exit;
  B1044:
    v1 := D.Pool()+77;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1054;
    D.Invoke(D.Target(6),5);
    Exit;
  B1054:
    D.ReturnFrame();
    Exit;
  B1055:
    v1 := D.Argument();
    begin D.Step(1056); goto B1056 end;
  B1056:
    v1 := D.Pool()+78;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1066;
    D.Invoke(D.Target(6),5);
    Exit;
  B1066:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1067, B1083, B1092, B1102;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1067: goto B1067;
      1083: goto B1083;
      1092: goto B1092;
      1102: goto B1102;
    else D.Trap('invalid continuation') end;
  B1067:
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
    PC := 1083;
    D.Invoke(D.Target(6),5);
    Exit;
  B1083:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1092;
    D.Invoke(D.Target(6),5);
    Exit;
  B1092:
    v1 := D.Pool()+120;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1102;
    D.Invoke(D.Target(6),5);
    Exit;
  B1102:
    D.Words[D.Global(5)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1105, B1121, B1134, B1136, B1146;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1105: goto B1105;
      1121: goto B1121;
      1134: goto B1134;
      1136: goto B1136;
      1146: goto B1146;
    else D.Trap('invalid continuation') end;
  B1105:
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
    PC := 1121;
    D.Invoke(D.Target(6),5);
    Exit;
  B1121:
    D.Release(2);
    v1 := D.Pool()+126;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1134;
    D.Invoke(D.Target(6),5);
    Exit;
  B1134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1136;
    D.Enter(13,D.Frame^);
    Exit;
  B1136:
    v1 := D.Pool()+132;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1146;
    D.Invoke(D.Target(6),5);
    Exit;
  B1146:
    D.Words[D.Global(5)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1149, B1155, B1170, B1182, B1184, B1195, B1197;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1149: goto B1149;
      1155: goto B1155;
      1170: goto B1170;
      1182: goto B1182;
      1184: goto B1184;
      1195: goto B1195;
      1197: goto B1197;
    else D.Trap('invalid continuation') end;
  B1149:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(13)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1155); goto B1155 end;
  B1155:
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
    PC := 1170;
    D.Invoke(D.Target(6),5);
    Exit;
  B1170:
    D.Release(2);
    v1 := D.Pool()+138;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1182;
    D.Invoke(D.Target(6),5);
    Exit;
  B1182:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1184;
    D.Enter(13,D.Frame^);
    Exit;
  B1184:
    v1 := D.Pool()+141;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1195;
    D.Invoke(D.Target(6),5);
    Exit;
  B1195:
    D.Words[D.Global(5)] := 1;
    begin D.Step(1197); goto B1197 end;
  B1197:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1199, B1204, B1220, B1232, B1233;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1199: goto B1199;
      1204: goto B1204;
      1220: goto B1220;
      1232: goto B1232;
      1233: goto B1233;
    else D.Trap('invalid continuation') end;
  B1199:
    D.SaveValues();
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(1233); goto B1233 end else begin D.Step(1204); goto B1204 end;
  B1204:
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
    PC := 1220;
    D.Invoke(D.Target(10),1);
    Exit;
  B1220:
    D.Release(2);
    v1 := D.Pool()+146;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1232;
    D.Invoke(D.Target(6),5);
    Exit;
  B1232:
    D.ReturnFrame();
    Exit;
  B1233:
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
  procedure Routine18;
  label B1246, B1255, B1274, B1290, B1294, B1305, B1315, B1318, B1319;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1246: goto B1246;
      1255: goto B1255;
      1274: goto B1274;
      1290: goto B1290;
      1294: goto B1294;
      1305: goto B1305;
      1315: goto B1315;
      1318: goto B1318;
      1319: goto B1319;
    else D.Trap('invalid continuation') end;
  B1246:
    D.Reserve(3);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    if v3=0 then begin D.Step(1319); goto B1319 end else begin D.Step(1255); goto B1255 end;
  B1255:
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
    PC := 1274;
    D.Invoke(D.Target(10),1);
    Exit;
  B1274:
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
    PC := 1290;
    D.Invoke(D.Target(8),15);
    Exit;
  B1290:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1305); goto B1305 end else begin D.Step(1294); goto B1294 end;
  B1294:
    v1 := D.Pool()+149;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1305;
    D.Invoke(D.Target(6),5);
    Exit;
  B1305:
    v1 := D.Pool()+154;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1315;
    D.Invoke(D.Target(6),5);
    Exit;
  B1315:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1255); goto B1255 end else begin D.Step(1318); goto B1318 end;
  B1318:
    D.ReturnFrame();
    Exit;
  B1319:
    D.Words[D.Global(14)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1322, B1329, B1332, B1342, B1347, B1358, B1362, B1364, B1376, B1380, B1384, B1386;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1322: goto B1322;
      1329: goto B1329;
      1332: goto B1332;
      1342: goto B1342;
      1347: goto B1347;
      1358: goto B1358;
      1362: goto B1362;
      1364: goto B1364;
      1376: goto B1376;
      1380: goto B1380;
      1384: goto B1384;
      1386: goto B1386;
    else D.Trap('invalid continuation') end;
  B1322:
    D.Reserve(1);
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1332); goto B1332 end else begin D.Step(1329); goto B1329 end;
  B1329:
    D.Words[D.Global(14)] := 0;
    D.ReturnFrame();
    Exit;
  B1332:
    v1 := D.Pool()+155;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1342;
    D.Invoke(D.Target(6),5);
    Exit;
  B1342:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1347;
    D.Invoke(D.Target(7),1);
    Exit;
  B1347:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2 = 89);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1362); goto B1362 end end else begin D.Step(1358); goto B1358 end;
  B1358:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 78);
    D.ResultWord(v2);
    begin D.Step(1362); goto B1362 end;
  B1362:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1380); goto B1380 end else begin D.Step(1364); goto B1364 end;
  B1364:
    v1 := D.Pool()+157;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1376;
    D.Invoke(D.Target(6),5);
    Exit;
  B1376:
    D.Release(1);
    begin D.Step(1386); goto B1386 end;
  B1380:
    D.ResultWord(1);
    PC := 1384;
    D.Invoke(D.Target(7),7);
    Exit;
  B1384:
    begin D.Step(1342); goto B1342 end;
  B1386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 89);
    D.Words[D.Global(14)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1392, B1407, B1413, B1423, B1431, B1437, B1440, B1460, B1466, B1474, B1476, B1485, B1486, B1492, B1499;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1392: goto B1392;
      1407: goto B1407;
      1413: goto B1413;
      1423: goto B1423;
      1431: goto B1431;
      1437: goto B1437;
      1440: goto B1440;
      1460: goto B1460;
      1466: goto B1466;
      1474: goto B1474;
      1476: goto B1476;
      1485: goto B1485;
      1486: goto B1486;
      1492: goto B1492;
      1499: goto B1499;
    else D.Trap('invalid continuation') end;
  B1392:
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
    begin D.Step(1407); goto B1407 end;
  B1407:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1460); goto B1460 end else begin D.Step(1413); goto B1413 end;
  B1413:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1460); goto B1460 end else begin D.Step(1423); goto B1423 end;
  B1423:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1460); goto B1460 end else begin D.Step(1431); goto B1431 end;
  B1431:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 255);
    if v2=0 then begin D.Step(1440); goto B1440 end else begin D.Step(1437); goto B1437 end;
  B1437:
    D.Trap('TRAP 72');
    Exit;
  B1440:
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
    begin D.Step(1407); goto B1407 end;
  B1460:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 255);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1474); goto B1474 end end else begin D.Step(1466); goto B1466 end;
  B1466:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1486); goto B1486 end else begin D.Step(1476); goto B1476 end;
  B1476:
    v1 := D.Pool()+159;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1485;
    D.Enter(14,D.Frame^);
    Exit;
  B1485:
    D.ReturnFrame();
    Exit;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1492); goto B1492 end;
  B1492:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(1499); goto B1499 end;
  B1499:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(8)] := v2;
    D.Words[D.Global(13)] := 21;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1507, B1520, B1526, B1537, B1545, B1551, B1554, B1574, B1580, B1587, B1593, B1601, B1607, B1609, B1617, B1619, B1623, B1631, B1640, B1644, B1652, B1654, B1658, B1664, B1672, B1680, B1694, B1711, B1722, B1734, B1755, B1759, B1767, B1772, B1778, B1795, B1799, B1807, B1809, B1815;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1507: goto B1507;
      1520: goto B1520;
      1526: goto B1526;
      1537: goto B1537;
      1545: goto B1545;
      1551: goto B1551;
      1554: goto B1554;
      1574: goto B1574;
      1580: goto B1580;
      1587: goto B1587;
      1593: goto B1593;
      1601: goto B1601;
      1607: goto B1607;
      1609: goto B1609;
      1617: goto B1617;
      1619: goto B1619;
      1623: goto B1623;
      1631: goto B1631;
      1640: goto B1640;
      1644: goto B1644;
      1652: goto B1652;
      1654: goto B1654;
      1658: goto B1658;
      1664: goto B1664;
      1672: goto B1672;
      1680: goto B1680;
      1694: goto B1694;
      1711: goto B1711;
      1722: goto B1722;
      1734: goto B1734;
      1755: goto B1755;
      1759: goto B1759;
      1767: goto B1767;
      1772: goto B1772;
      1778: goto B1778;
      1795: goto B1795;
      1799: goto B1799;
      1807: goto B1807;
      1809: goto B1809;
      1815: goto B1815;
    else D.Trap('invalid continuation') end;
  B1507:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1520); goto B1520 end;
  B1520:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1574); goto B1574 end else begin D.Step(1526); goto B1526 end;
  B1526:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(1574); goto B1574 end else begin D.Step(1537); goto B1537 end;
  B1537:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1574); goto B1574 end else begin D.Step(1545); goto B1545 end;
  B1545:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 255);
    if v2=0 then begin D.Step(1554); goto B1554 end else begin D.Step(1551); goto B1551 end;
  B1551:
    D.Trap('TRAP 72');
    Exit;
  B1554:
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
    begin D.Step(1520); goto B1520 end;
  B1574:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1587); goto B1587 end else begin D.Step(1580); goto B1580 end;
  B1580:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(1587); goto B1587 end;
  B1587:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1607); goto B1607 end else begin D.Step(1593); goto B1593 end;
  B1593:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1607); goto B1607 end else begin D.Step(1601); goto B1601 end;
  B1601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(8)] := v2;
    begin D.Step(1609); goto B1609 end;
  B1607:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(8)] := v1;
    begin D.Step(1609); goto B1609 end;
  B1609:
    v1 := D.Words[D.Global(15)];
    v2 := D.Pool()+168;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1623); goto B1623 end else begin D.Step(1617); goto B1617 end;
  B1617:
    PC := 1619;
    D.Enter(18,D.Frame^);
    Exit;
  B1619:
    D.Words[D.Global(13)] := 20;
    D.ReturnFrame();
    Exit;
  B1623:
    v1 := D.Words[D.Global(15)];
    v2 := D.Pool()+169;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1644); goto B1644 end else begin D.Step(1631); goto B1631 end;
  B1631:
    v1 := D.Pool()+170;
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 1640;
    D.Enter(17,D.Frame^);
    Exit;
  B1640:
    D.Words[D.Global(13)] := 21;
    D.ReturnFrame();
    Exit;
  B1644:
    v1 := D.Words[D.Global(15)];
    v2 := D.Pool()+171;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1658); goto B1658 end else begin D.Step(1652); goto B1652 end;
  B1652:
    PC := 1654;
    D.Enter(19,D.Frame^);
    Exit;
  B1654:
    D.Words[D.Global(13)] := 23;
    D.ReturnFrame();
    Exit;
  B1658:
    v1 := D.Words[D.Global(15)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1759); goto B1759 end else begin D.Step(1664); goto B1664 end;
  B1664:
    v1 := D.Words[D.Global(15)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 >= 49);
    if v3=0 then begin D.Step(1759); goto B1759 end else begin D.Step(1672); goto B1672 end;
  B1672:
    v1 := D.Words[D.Global(15)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <= 57);
    if v3=0 then begin D.Step(1759); goto B1759 end else begin D.Step(1680); goto B1680 end;
  B1680:
    v1 := D.Words[D.Global(15)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := LongInt(Int64(v2) - (48));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(9),3);
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(1759); goto B1759 end else begin D.Step(1694); goto B1694 end;
  B1694:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(9),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 > 255);
    if v7=0 then begin D.Step(1734); goto B1734 end else begin D.Step(1711); goto B1711 end;
  B1711:
    v1 := D.Pool()+172;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1722;
    D.Enter(14,D.Frame^);
    Exit;
  B1722:
    D.Release(1);
    v1 := D.Words[D.Global(15)];
    v2 := D.Pool()+179;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Global(13)] := 21;
    D.ReturnFrame();
    Exit;
  B1734:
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
    PC := 1755;
    D.Invoke(D.Target(8),3);
    Exit;
  B1755:
    D.Words[D.Global(13)] := 21;
    D.ReturnFrame();
    Exit;
  B1759:
    v1 := D.Words[D.Global(15)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    PC := 1767;
    D.Invoke(D.Target(4),1);
    Exit;
  B1767:
    v1 := D.ExternalWord(D.Target(4),3);
    if v1=0 then begin D.Step(1809); goto B1809 end else begin D.Step(1772); goto B1772 end;
  B1772:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 255);
    if v2=0 then begin D.Step(1799); goto B1799 end else begin D.Step(1778); goto B1778 end;
  B1778:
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
    PC := 1795;
    D.Enter(14,D.Frame^);
    Exit;
  B1795:
    D.Release(1);
    begin D.Step(1815); goto B1815 end;
  B1799:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1807;
    D.Invoke(D.Target(8),3);
    Exit;
  B1807:
    begin D.Step(1815); goto B1815 end;
  B1809:
    v1 := D.Words[D.Global(15)];
    v2 := D.Pool()+190;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1815); goto B1815 end;
  B1815:
    D.Words[D.Global(13)] := 21;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1819, B1825, B1830, B1837, B1844, B1847, B1868;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1819: goto B1819;
      1825: goto B1825;
      1830: goto B1830;
      1837: goto B1837;
      1844: goto B1844;
      1847: goto B1847;
      1868: goto B1868;
    else D.Trap('invalid continuation') end;
  B1819:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1825); goto B1825 end;
  B1825:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1868); goto B1868 end else begin D.Step(1830); goto B1830 end;
  B1830:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1868); goto B1868 end else begin D.Step(1837); goto B1837 end;
  B1837:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(1847); goto B1847 end else begin D.Step(1844); goto B1844 end;
  B1844:
    D.Trap('TRAP 72');
    Exit;
  B1847:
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
    begin D.Step(1825); goto B1825 end;
  B1868:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1869, B1882, B1888, B1896, B1907, B1917, B1923, B1926, B1939, B1945, B1961, B1967, B1973, B1976, B1979, B1987, B1993, B1999, B2016, B2027, B2044, B2061, B2063, B2074, B2089, B2094, B2096, B2102, B2108, B2118, B2123, B2129, B2136, B2142, B2150, B2160, B2166, B2168;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1869: goto B1869;
      1882: goto B1882;
      1888: goto B1888;
      1896: goto B1896;
      1907: goto B1907;
      1917: goto B1917;
      1923: goto B1923;
      1926: goto B1926;
      1939: goto B1939;
      1945: goto B1945;
      1961: goto B1961;
      1967: goto B1967;
      1973: goto B1973;
      1976: goto B1976;
      1979: goto B1979;
      1987: goto B1987;
      1993: goto B1993;
      1999: goto B1999;
      2016: goto B2016;
      2027: goto B2027;
      2044: goto B2044;
      2061: goto B2061;
      2063: goto B2063;
      2074: goto B2074;
      2089: goto B2089;
      2094: goto B2094;
      2096: goto B2096;
      2102: goto B2102;
      2108: goto B2108;
      2118: goto B2118;
      2123: goto B2123;
      2129: goto B2129;
      2136: goto B2136;
      2142: goto B2142;
      2150: goto B2150;
      2160: goto B2160;
      2166: goto B2166;
      2168: goto B2168;
    else D.Trap('invalid continuation') end;
  B1869:
    D.Reserve(6);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1882); goto B1882 end;
  B1882:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(2123); goto B2123 end else begin D.Step(1888); goto B1888 end;
  B1888:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2123); goto B2123 end else begin D.Step(1896); goto B1896 end;
  B1896:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 59);
    if v4=0 then begin D.Step(2123); goto B2123 end else begin D.Step(1907); goto B1907 end;
  B1907:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(2123); goto B2123 end else begin D.Step(1917); goto B1917 end;
  B1917:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 255);
    if v2=0 then begin D.Step(1926); goto B1926 end else begin D.Step(1923); goto B1923 end;
  B1923:
    D.Trap('TRAP 72');
    Exit;
  B1926:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 = 92);
    if v4=0 then begin D.Step(1987); goto B1987 end else begin D.Step(1939); goto B1939 end;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(1987); goto B1987 end else begin D.Step(1945); goto B1945 end;
  B1945:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 = 36);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1976); goto B1976 end end else begin D.Step(1961); goto B1961 end;
  B1961:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 59);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1976); goto B1976 end end else begin D.Step(1967); goto B1967 end;
  B1967:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 92);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1976); goto B1976 end end else begin D.Step(1973); goto B1973 end;
  B1973:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(1976); goto B1976 end;
  B1976:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2102); goto B2102 end else begin D.Step(1979); goto B1979 end;
  B1979:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+7)] := 92;
    begin D.Step(2102); goto B2102 end;
  B1987:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 36);
    if v2=0 then begin D.Step(2102); goto B2102 end else begin D.Step(1993); goto B1993 end;
  B1993:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(2102); goto B2102 end else begin D.Step(1999); goto B1999 end;
  B1999:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := Ord(v5 >= 49);
    if v6=0 then begin D.Step(2063); goto B2063 end else begin D.Step(2016); goto B2016 end;
  B2016:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 57);
    if v4=0 then begin D.Step(2063); goto B2063 end else begin D.Step(2027); goto B2027 end;
  B2027:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := LongInt(Int64(v3) - (48));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.ExternalWord(D.Target(9),3);
    v6 := Ord(v4 <= v5);
    if v6=0 then begin D.Step(2102); goto B2102 end else begin D.Step(2044); goto B2044 end;
  B2044:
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
    PC := 2061;
    D.Enter(23,D.Frame^);
    Exit;
  B2061:
    begin D.Step(2102); goto B2102 end;
  B2063:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 63);
    if v4=0 then begin D.Step(2096); goto B2096 end else begin D.Step(2074); goto B2074 end;
  B2074:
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
    PC := 2089;
    D.Enter(17,D.Frame^);
    Exit;
  B2089:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2094;
    D.Enter(23,D.Frame^);
    Exit;
  B2094:
    begin D.Step(2102); goto B2102 end;
  B2096:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+7)] := 36;
    begin D.Step(2102); goto B2102 end;
  B2102:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(1);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2118); goto B2118 end else begin D.Step(2108); goto B2108 end;
  B2108:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(2118); goto B2118 end;
  B2118:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1882); goto B1882 end;
  B2123:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(2136); goto B2136 end else begin D.Step(2129); goto B2129 end;
  B2129:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(2136); goto B2136 end;
  B2136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2142); goto B2142 end;
  B2142:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2150); goto B2150 end;
  B2150:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2160); goto B2160 end;
  B2160:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(8)] := v2;
    begin D.Step(2168); goto B2168 end;
  B2166:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(8)] := v1;
    begin D.Step(2168); goto B2168 end;
  B2168:
    D.Words[D.Global(13)] := 22;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2172, B2178, B2186, B2192, B2199, B2201, B2202, B2205, B2217, B2220, B2221, B2229, B2236, B2248, B2251, B2253, B2265, B2267, B2274, B2293, B2296, B2301, B2306, B2310, B2314, B2320, B2333, B2340, B2344, B2350, B2363, B2371, B2376, B2378, B2383, B2395, B2398, B2406, B2414, B2415, B2416, B2418, B2421, B2425, B2432, B2443, B2445, B2446, B2448, B2454, B2465, B2473, B2484, B2495, B2500, B2521, B2525, B2529, B2544, B2548, B2552, B2567, B2571, B2575, B2590, B2594, B2598, B2613, B2617, B2621, B2636, B2640, B2644, B2659, B2663, B2667, B2682, B2686, B2690, B2705, B2709, B2713, B2728, B2732, B2736, B2751, B2755, B2759, B2761, B2764, B2774, B2782, B2793, B2797, B2799, B2800;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2172: goto B2172;
      2178: goto B2178;
      2186: goto B2186;
      2192: goto B2192;
      2199: goto B2199;
      2201: goto B2201;
      2202: goto B2202;
      2205: goto B2205;
      2217: goto B2217;
      2220: goto B2220;
      2221: goto B2221;
      2229: goto B2229;
      2236: goto B2236;
      2248: goto B2248;
      2251: goto B2251;
      2253: goto B2253;
      2265: goto B2265;
      2267: goto B2267;
      2274: goto B2274;
      2293: goto B2293;
      2296: goto B2296;
      2301: goto B2301;
      2306: goto B2306;
      2310: goto B2310;
      2314: goto B2314;
      2320: goto B2320;
      2333: goto B2333;
      2340: goto B2340;
      2344: goto B2344;
      2350: goto B2350;
      2363: goto B2363;
      2371: goto B2371;
      2376: goto B2376;
      2378: goto B2378;
      2383: goto B2383;
      2395: goto B2395;
      2398: goto B2398;
      2406: goto B2406;
      2414: goto B2414;
      2415: goto B2415;
      2416: goto B2416;
      2418: goto B2418;
      2421: goto B2421;
      2425: goto B2425;
      2432: goto B2432;
      2443: goto B2443;
      2445: goto B2445;
      2446: goto B2446;
      2448: goto B2448;
      2454: goto B2454;
      2465: goto B2465;
      2473: goto B2473;
      2484: goto B2484;
      2495: goto B2495;
      2500: goto B2500;
      2521: goto B2521;
      2525: goto B2525;
      2529: goto B2529;
      2544: goto B2544;
      2548: goto B2548;
      2552: goto B2552;
      2567: goto B2567;
      2571: goto B2571;
      2575: goto B2575;
      2590: goto B2590;
      2594: goto B2594;
      2598: goto B2598;
      2613: goto B2613;
      2617: goto B2617;
      2621: goto B2621;
      2636: goto B2636;
      2640: goto B2640;
      2644: goto B2644;
      2659: goto B2659;
      2663: goto B2663;
      2667: goto B2667;
      2682: goto B2682;
      2686: goto B2686;
      2690: goto B2690;
      2705: goto B2705;
      2709: goto B2709;
      2713: goto B2713;
      2728: goto B2728;
      2732: goto B2732;
      2736: goto B2736;
      2751: goto B2751;
      2755: goto B2755;
      2759: goto B2759;
      2761: goto B2761;
      2764: goto B2764;
      2774: goto B2774;
      2782: goto B2782;
      2793: goto B2793;
      2797: goto B2797;
      2799: goto B2799;
      2800: goto B2800;
    else D.Trap('invalid continuation') end;
  B2172:
    D.Reserve(4);
    v1 := D.Pool()+220;
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(2178); goto B2178 end;
  B2178:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := D.Global(8);
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    PC := 2186;
    D.Enter(2,D.Frame^);
    Exit;
  B2186:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 > 255);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2199); goto B2199 end end else begin D.Step(2192); goto B2192 end;
  B2192:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(2199); goto B2199 end;
  B2199:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2274); goto B2274 end else begin D.Step(2201); goto B2201 end;
  B2201:
    PC := 2202;
    D.Enter(11,D.Frame^);
    Exit;
  B2202:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2217); goto B2217 end else begin D.Step(2205); goto B2205 end;
  B2205:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+191;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(13)] := 11;
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(2217); goto B2217 end;
  B2217:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(2221); goto B2221 end else begin D.Step(2220); goto B2220 end;
  B2220:
    D.ReturnFrame();
    Exit;
  B2221:
    D.Words[D.Global(8)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := D.Global(8);
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    PC := 2229;
    D.Enter(2,D.Frame^);
    Exit;
  B2229:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(2800); goto B2800 end else begin D.Step(2236); goto B2236 end;
  B2236:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 37);
    if v4=0 then begin D.Step(2800); goto B2800 end else begin D.Step(2248); goto B2248 end;
  B2248:
    D.ResultWord(64);
    PC := 2251;
    D.Enter(4,D.Frame^);
    Exit;
  B2251:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2267); goto B2267 end else begin D.Step(2253); goto B2253 end;
  B2253:
    v1 := D.Pool()+192;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2265;
    D.Invoke(D.Target(6),5);
    Exit;
  B2265:
    D.Release(1);
    begin D.Step(2267); goto B2267 end;
  B2267:
    D.Words[D.Global(8)] := 256;
    begin D.Step(2800); goto B2800 end;
  B2274:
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
    if v6=0 then begin D.Step(2415); goto B2415 end else begin D.Step(2293); goto B2293 end;
  B2293:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2296:
    D.Words[D.Global(13)] := 18;
    begin D.Step(2418); goto B2418 end;
  B2301:
    D.Words[D.Global(13)] := 19;
    begin D.Step(2418); goto B2418 end;
  B2306:
    D.Words[D.Global(13)] := 12;
    begin D.Step(2418); goto B2418 end;
  B2310:
    D.Words[D.Global(13)] := 13;
    begin D.Step(2418); goto B2418 end;
  B2314:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(2340); goto B2340 end else begin D.Step(2320); goto B2320 end;
  B2320:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 61);
    if v5=0 then begin D.Step(2340); goto B2340 end else begin D.Step(2333); goto B2333 end;
  B2333:
    D.Words[D.Global(13)] := 15;
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2418); goto B2418 end;
  B2340:
    D.Words[D.Global(13)] := 14;
    begin D.Step(2418); goto B2418 end;
  B2344:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(2371); goto B2371 end else begin D.Step(2350); goto B2350 end;
  B2350:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 61);
    if v5=0 then begin D.Step(2371); goto B2371 end else begin D.Step(2363); goto B2363 end;
  B2363:
    D.Words[D.Global(13)] := 17;
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2418); goto B2418 end;
  B2371:
    D.Words[D.Global(13)] := 16;
    begin D.Step(2418); goto B2418 end;
  B2376:
    PC := 2378;
    D.Enter(20,D.Frame^);
    Exit;
  B2378:
    v1 := D.Global(8);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2418); goto B2418 end;
  B2383:
    v1 := D.Global(14);
    v2 := D.Words[D.Global(3)];
    v3 := D.Global(8);
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2395;
    D.Invoke(D.Target(8),15);
    Exit;
  B2395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2406); goto B2406 end else begin D.Step(2398); goto B2398 end;
  B2398:
    v1 := D.Global(8);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Global(13)] := 20;
    begin D.Step(2418); goto B2418 end;
  B2406:
    v1 := D.Pool()+194;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2414;
    D.Enter(14,D.Frame^);
    Exit;
  B2414:
    D.ReturnFrame();
    Exit;
  B2415:
    v1 := D.Argument();
    begin D.Step(2416); goto B2416 end;
  B2416:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(2418); goto B2418 end;
  B2418:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2425); goto B2425 end else begin D.Step(2421); goto B2421 end;
  B2421:
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B2425:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(2446); goto B2446 end else begin D.Step(2432); goto B2432 end;
  B2432:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 36);
    if v4=0 then begin D.Step(2446); goto B2446 end else begin D.Step(2443); goto B2443 end;
  B2443:
    PC := 2445;
    D.Enter(21,D.Frame^);
    Exit;
  B2445:
    D.ReturnFrame();
    Exit;
  B2446:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(2448); goto B2448 end;
  B2448:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(2500); goto B2500 end else begin D.Step(2454); goto B2454 end;
  B2454:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(2500); goto B2500 end else begin D.Step(2465); goto B2465 end;
  B2465:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2500); goto B2500 end else begin D.Step(2473); goto B2473 end;
  B2473:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 59);
    if v4=0 then begin D.Step(2500); goto B2500 end else begin D.Step(2484); goto B2484 end;
  B2484:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(2500); goto B2500 end else begin D.Step(2495); goto B2495 end;
  B2495:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2448); goto B2448 end;
  B2500:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+4)] := 1;
    v3 := D.Reserve(2);
    v4 := D.Pool()+198;
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 2;
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(255);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2521;
    D.Enter(1,D.Frame^);
    Exit;
  B2521:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2529); goto B2529 end else begin D.Step(2525); goto B2525 end;
  B2525:
    D.Words[D.Global(13)] := 0;
    begin D.Step(2761); goto B2761 end;
  B2529:
    v1 := D.Reserve(2);
    v2 := D.Pool()+199;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2544;
    D.Enter(1,D.Frame^);
    Exit;
  B2544:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2552); goto B2552 end else begin D.Step(2548); goto B2548 end;
  B2548:
    D.Words[D.Global(13)] := 1;
    begin D.Step(2761); goto B2761 end;
  B2552:
    v1 := D.Reserve(2);
    v2 := D.Pool()+201;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2567;
    D.Enter(1,D.Frame^);
    Exit;
  B2567:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2575); goto B2575 end else begin D.Step(2571); goto B2571 end;
  B2571:
    D.Words[D.Global(13)] := 2;
    begin D.Step(2761); goto B2761 end;
  B2575:
    v1 := D.Reserve(2);
    v2 := D.Pool()+203;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2590;
    D.Enter(1,D.Frame^);
    Exit;
  B2590:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2598); goto B2598 end else begin D.Step(2594); goto B2594 end;
  B2594:
    D.Words[D.Global(13)] := 3;
    begin D.Step(2761); goto B2761 end;
  B2598:
    v1 := D.Reserve(2);
    v2 := D.Pool()+204;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2613;
    D.Enter(1,D.Frame^);
    Exit;
  B2613:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2621); goto B2621 end else begin D.Step(2617); goto B2617 end;
  B2617:
    D.Words[D.Global(13)] := 4;
    begin D.Step(2761); goto B2761 end;
  B2621:
    v1 := D.Reserve(2);
    v2 := D.Pool()+206;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2636;
    D.Enter(1,D.Frame^);
    Exit;
  B2636:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2644); goto B2644 end else begin D.Step(2640); goto B2640 end;
  B2640:
    D.Words[D.Global(13)] := 5;
    begin D.Step(2761); goto B2761 end;
  B2644:
    v1 := D.Reserve(2);
    v2 := D.Pool()+207;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2659;
    D.Enter(1,D.Frame^);
    Exit;
  B2659:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2667); goto B2667 end else begin D.Step(2663); goto B2663 end;
  B2663:
    D.Words[D.Global(13)] := 6;
    begin D.Step(2761); goto B2761 end;
  B2667:
    v1 := D.Reserve(2);
    v2 := D.Pool()+209;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2682;
    D.Enter(1,D.Frame^);
    Exit;
  B2682:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2690); goto B2690 end else begin D.Step(2686); goto B2686 end;
  B2686:
    D.Words[D.Global(13)] := 7;
    begin D.Step(2761); goto B2761 end;
  B2690:
    v1 := D.Reserve(2);
    v2 := D.Pool()+211;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2705;
    D.Enter(1,D.Frame^);
    Exit;
  B2705:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2713); goto B2713 end else begin D.Step(2709); goto B2709 end;
  B2709:
    D.Words[D.Global(13)] := 8;
    begin D.Step(2761); goto B2761 end;
  B2713:
    v1 := D.Reserve(2);
    v2 := D.Pool()+213;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2728;
    D.Enter(1,D.Frame^);
    Exit;
  B2728:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2736); goto B2736 end else begin D.Step(2732); goto B2732 end;
  B2732:
    D.Words[D.Global(13)] := 9;
    begin D.Step(2761); goto B2761 end;
  B2736:
    v1 := D.Reserve(2);
    v2 := D.Pool()+215;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2751;
    D.Enter(1,D.Frame^);
    Exit;
  B2751:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2759); goto B2759 end else begin D.Step(2755); goto B2755 end;
  B2755:
    D.Words[D.Global(13)] := 10;
    begin D.Step(2761); goto B2761 end;
  B2759:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(2761); goto B2761 end;
  B2761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2797); goto B2797 end else begin D.Step(2764); goto B2764 end;
  B2764:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(8)] := v2;
    v3 := Ord(v2 < 255);
    if v3=0 then begin PC := 2805; Exit end else begin D.Step(2774); goto B2774 end;
  B2774:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin PC := 2805; Exit end else begin D.Step(2782); goto B2782 end;
  B2782:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin PC := 2805; Exit end else begin D.Step(2793); goto B2793 end;
  B2793:
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B2797:
    PC := 2799;
    D.Enter(22,D.Frame^);
    Exit;
  B2799:
    D.ReturnFrame();
    Exit;
  B2800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2178); goto B2178 end else begin PC := 2804; Exit end;
  end;
  procedure Routine24_1;
  label B2804, B2805;
  begin
    case PC of
      2804: goto B2804;
      2805: goto B2805;
    else D.Trap('invalid continuation') end;
  B2804:
    D.ReturnFrame();
    Exit;
  B2805:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2806, B2817, B2820, B2826, B2827, B2829, B2831, B2857, B2860;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2806: goto B2806;
      2817: goto B2817;
      2820: goto B2820;
      2826: goto B2826;
      2827: goto B2827;
      2829: goto B2829;
      2831: goto B2831;
      2857: goto B2857;
      2860: goto B2860;
    else D.Trap('invalid continuation') end;
  B2806:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(2820); goto B2820 end else begin D.Step(2817); goto B2817 end;
  B2817:
    D.Trap('TRAP 72');
    Exit;
  B2820:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 2826;
    D.Invoke(D.Target(12),4);
    Exit;
  B2826:
    PC := 2827;
    D.Enter(8,D.Frame^);
    Exit;
  B2827:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2831); goto B2831 end else begin D.Step(2829); goto B2829 end;
  B2829:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2831:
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
    if v17=0 then begin D.Step(2860); goto B2860 end else begin D.Step(2857); goto B2857 end;
  B2857:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(2860); goto B2860 end;
  B2860:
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
  procedure Routine26;
  label B2874, B2883, B2887, B2890, B2893, B2902, B2906, B2912, B2913, B2915, B2918;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2874: goto B2874;
      2883: goto B2883;
      2887: goto B2887;
      2890: goto B2890;
      2893: goto B2893;
      2902: goto B2902;
      2906: goto B2906;
      2912: goto B2912;
      2913: goto B2913;
      2915: goto B2915;
      2918: goto B2918;
    else D.Trap('invalid continuation') end;
  B2874:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2887); goto B2887 end end else begin D.Step(2883); goto B2883 end;
  B2883:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(2887); goto B2887 end;
  B2887:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2893); goto B2893 end else begin D.Step(2890); goto B2890 end;
  B2890:
    D.Trap('TRAP 72');
    Exit;
  B2893:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Global(12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    if v4=0 then begin D.Step(2906); goto B2906 end else begin D.Step(2902); goto B2902 end;
  B2902:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    begin D.Step(2906); goto B2906 end;
  B2906:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 2912;
    D.Invoke(D.Target(12),5);
    Exit;
  B2912:
    PC := 2913;
    D.Enter(8,D.Frame^);
    Exit;
  B2913:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2918); goto B2918 end else begin D.Step(2915); goto B2915 end;
  B2915:
    D.Trap('TRAP 72');
    Exit;
  B2918:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2919, B2934, B2937, B2944, B2951, B2958, B2965, B2972, B2979, B2983;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2919: goto B2919;
      2934: goto B2934;
      2937: goto B2937;
      2944: goto B2944;
      2951: goto B2951;
      2958: goto B2958;
      2965: goto B2965;
      2972: goto B2972;
      2979: goto B2979;
      2983: goto B2983;
    else D.Trap('invalid continuation') end;
  B2919:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Pool()+259;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) - (12));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2979); goto B2979 end else begin D.Step(2934); goto B2934 end;
  B2934:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2937:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(2983); goto B2983 end;
  B2944:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 < v4);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(2983); goto B2983 end;
  B2951:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(2983); goto B2983 end;
  B2958:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <= v4);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(2983); goto B2983 end;
  B2965:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 > v4);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(2983); goto B2983 end;
  B2972:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 >= v4);
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(2983); goto B2983 end;
  B2979:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B2983:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2985, B3002, B3005, B3011, B3017, B3023, B3029, B3035, B3041, B3045;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2985: goto B2985;
      3002: goto B3002;
      3005: goto B3005;
      3011: goto B3011;
      3017: goto B3017;
      3023: goto B3023;
      3029: goto B3029;
      3035: goto B3035;
      3041: goto B3041;
      3045: goto B3045;
    else D.Trap('invalid continuation') end;
  B2985:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+265;
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) - (12));
    v7 := Ord((v6>=0) and (v6<=5));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(3041); goto B3041 end else begin D.Step(3002); goto B3002 end;
  B3002:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3045); goto B3045 end;
  B3011:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3045); goto B3045 end;
  B3017:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3045); goto B3045 end;
  B3023:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3045); goto B3045 end;
  B3029:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3045); goto B3045 end;
  B3035:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(3045); goto B3045 end;
  B3041:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B3045:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B3047, B3056, B3059, B3061, B3065, B3077, B3079, B3086;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3047: goto B3047;
      3056: goto B3056;
      3059: goto B3059;
      3061: goto B3061;
      3065: goto B3065;
      3077: goto B3077;
      3079: goto B3079;
      3086: goto B3086;
    else D.Trap('invalid continuation') end;
  B3047:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 3056;
    D.Invoke(D.Target(1),2);
    Exit;
  B3056:
    D.ResultWord(64);
    PC := 3059;
    D.Enter(4,D.Frame^);
    Exit;
  B3059:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3079); goto B3079 end else begin D.Step(3061); goto B3061 end;
  B3061:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(3079); goto B3079 end else begin D.Step(3065); goto B3065 end;
  B3065:
    v1 := D.Pool()+271;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3077;
    D.Invoke(D.Target(6),5);
    Exit;
  B3077:
    D.Release(1);
    begin D.Step(3079); goto B3079 end;
  B3079:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 3086;
    D.Invoke(D.Target(1),3);
    Exit;
  B3086:
    v1 := D.ExternalWord(D.Target(1),4);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3090, B3100, B3109, B3111;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3090: goto B3090;
      3100: goto B3100;
      3109: goto B3109;
      3111: goto B3111;
    else D.Trap('invalid continuation') end;
  B3090:
    v1 := D.Words[D.Global(13)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(258048) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3111); goto B3111 end else begin D.Step(3100); goto B3100 end;
  B3100:
    v1 := D.Pool()+273;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3109;
    D.Enter(14,D.Frame^);
    Exit;
  B3109:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3111:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3113, B3120, B3121, B3134, B3138, B3140, B3148;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3113: goto B3113;
      3120: goto B3120;
      3121: goto B3121;
      3134: goto B3134;
      3138: goto B3138;
      3140: goto B3140;
      3148: goto B3148;
    else D.Trap('invalid continuation') end;
  B3113:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 3120;
    D.Invoke(D.Target(3),16);
    Exit;
  B3120:
    PC := 3121;
    D.Enter(11,D.Frame^);
    Exit;
  B3121:
    v1 := D.Argument();
    v2 := D.Pool()+280;
    v3 := D.Reserve(0);
    v4 := D.ExternalWord(D.Target(3),10);
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 3134;
    D.Enter(6,D.Frame^);
    Exit;
  B3134:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(3140); goto B3140 end else begin D.Step(3138); goto B3138 end;
  B3138:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3140:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Global(11)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Global(8)] := v4;
    PC := 3148;
    D.Enter(24,D.Frame^);
    Exit;
  B3148:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3150, B3163, B3166, B3168, B3171, B3172, B3178, B3186, B3188, B3191, B3194, B3196, B3197, B3202, B3206, B3208, B3209, B3220, B3231, B3232, B3234, B3237, B3242, B3248, B3253, B3256, B3259, B3261, B3262, B3267, B3271, B3273, B3274, B3283, B3285, B3286, B3292, B3301, B3303, B3304, B3310, B3318, B3320, B3324, B3326;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3150: goto B3150;
      3163: goto B3163;
      3166: goto B3166;
      3168: goto B3168;
      3171: goto B3171;
      3172: goto B3172;
      3178: goto B3178;
      3186: goto B3186;
      3188: goto B3188;
      3191: goto B3191;
      3194: goto B3194;
      3196: goto B3196;
      3197: goto B3197;
      3202: goto B3202;
      3206: goto B3206;
      3208: goto B3208;
      3209: goto B3209;
      3220: goto B3220;
      3231: goto B3231;
      3232: goto B3232;
      3234: goto B3234;
      3237: goto B3237;
      3242: goto B3242;
      3248: goto B3248;
      3253: goto B3253;
      3256: goto B3256;
      3259: goto B3259;
      3261: goto B3261;
      3262: goto B3262;
      3267: goto B3267;
      3271: goto B3271;
      3273: goto B3273;
      3274: goto B3274;
      3283: goto B3283;
      3285: goto B3285;
      3286: goto B3286;
      3292: goto B3292;
      3301: goto B3301;
      3303: goto B3303;
      3304: goto B3304;
      3310: goto B3310;
      3318: goto B3318;
      3320: goto B3320;
      3324: goto B3324;
      3326: goto B3326;
    else D.Trap('invalid continuation') end;
  B3150:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := -(1);
    D.ResultWord(32);
    D.ResultWord(v2);
    PC := 3163;
    D.Enter(25,D.Frame^);
    Exit;
  B3163:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3168); goto B3168 end else begin D.Step(3166); goto B3166 end;
  B3166:
    PC := 3168;
    D.Enter(24,D.Frame^);
    Exit;
  B3168:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(3172); goto B3172 end else begin D.Step(3171); goto B3171 end;
  B3171:
    D.ReturnFrame();
    Exit;
  B3172:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 21);
    if v2=0 then begin D.Step(3242); goto B3242 end else begin D.Step(3178); goto B3178 end;
  B3178:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Global(15)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 3186;
    D.Enter(9,D.Frame^);
    Exit;
  B3186:
    PC := 3188;
    D.Enter(24,D.Frame^);
    Exit;
  B3188:
    v1 := D.Words[D.Global(5)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3194); goto B3194 end end else begin D.Step(3191); goto B3191 end;
  B3191:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3194;
    D.Enter(31,v1);
    Exit;
  B3194:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3197); goto B3197 end else begin D.Step(3196); goto B3196 end;
  B3196:
    D.ReturnFrame();
    Exit;
  B3197:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    PC := 3202;
    D.Enter(24,D.Frame^);
    Exit;
  B3202:
    D.ResultWord(21);
    PC := 3206;
    D.Enter(16,D.Frame^);
    Exit;
  B3206:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3209); goto B3209 end else begin D.Step(3208); goto B3208 end;
  B3208:
    D.ReturnFrame();
    Exit;
  B3209:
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
    PC := 3220;
    D.Enter(27,D.Frame^);
    Exit;
  B3220:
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
    PC := 3231;
    D.Invoke(D.Target(12),6);
    Exit;
  B3231:
    PC := 3232;
    D.Enter(8,D.Frame^);
    Exit;
  B3232:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3237); goto B3237 end else begin D.Step(3234); goto B3234 end;
  B3234:
    D.Trap('TRAP 72');
    Exit;
  B3237:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    begin D.Step(3320); goto B3320 end;
  B3242:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 20);
    if v2=0 then begin D.Step(3286); goto B3286 end else begin D.Step(3248); goto B3248 end;
  B3248:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    PC := 3253;
    D.Enter(24,D.Frame^);
    Exit;
  B3253:
    v1 := D.Words[D.Global(5)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3259); goto B3259 end end else begin D.Step(3256); goto B3256 end;
  B3256:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3259;
    D.Enter(31,v1);
    Exit;
  B3259:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3262); goto B3262 end else begin D.Step(3261); goto B3261 end;
  B3261:
    D.ReturnFrame();
    Exit;
  B3262:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    PC := 3267;
    D.Enter(24,D.Frame^);
    Exit;
  B3267:
    D.ResultWord(18);
    PC := 3271;
    D.Enter(16,D.Frame^);
    Exit;
  B3271:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3274); goto B3274 end else begin D.Step(3273); goto B3273 end;
  B3273:
    D.ReturnFrame();
    Exit;
  B3274:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    D.ResultWord(22);
    D.ResultWord(41);
    PC := 3283;
    D.Enter(25,D.Frame^);
    Exit;
  B3283:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3320); goto B3320 end else begin D.Step(3285); goto B3285 end;
  B3285:
    D.ReturnFrame();
    Exit;
  B3286:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 18);
    if v2=0 then begin D.Step(3304); goto B3304 end else begin D.Step(3292); goto B3292 end;
  B3292:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+10)] := 2;
    D.ResultWord(22);
    D.ResultWord(41);
    PC := 3301;
    D.Enter(25,D.Frame^);
    Exit;
  B3301:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3320); goto B3320 end else begin D.Step(3303); goto B3303 end;
  B3303:
    D.ReturnFrame();
    Exit;
  B3304:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 23);
    if v2=0 then begin D.Step(3318); goto B3318 end else begin D.Step(3310); goto B3310 end;
  B3310:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v3)+10)] := 0;
    begin D.Step(3320); goto B3320 end;
  B3318:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 3320;
    D.Enter(15,D.Frame^);
    Exit;
  B3320:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3326); goto B3326 end else begin D.Step(3324); goto B3324 end;
  B3324:
    PC := 3326;
    D.Enter(24,D.Frame^);
    Exit;
  B3326:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B3327, B3339, B3349, B3353, B3359, B3362, B3364, B3365, B3370, B3373, B3377, B3379, B3380, B3389, B3393, B3398, B3410, B3413, B3416, B3418, B3424, B3426, B3427, B3432, B3433, B3436, B3439, B3441, B3447, B3449, B3450, B3455, B3456, B3459, B3463, B3467, B3470, B3472, B3478, B3480, B3481, B3483, B3487, B3488, B3491, B3494, B3498, B3500;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3327: goto B3327;
      3339: goto B3339;
      3349: goto B3349;
      3353: goto B3353;
      3359: goto B3359;
      3362: goto B3362;
      3364: goto B3364;
      3365: goto B3365;
      3370: goto B3370;
      3373: goto B3373;
      3377: goto B3377;
      3379: goto B3379;
      3380: goto B3380;
      3389: goto B3389;
      3393: goto B3393;
      3398: goto B3398;
      3410: goto B3410;
      3413: goto B3413;
      3416: goto B3416;
      3418: goto B3418;
      3424: goto B3424;
      3426: goto B3426;
      3427: goto B3427;
      3432: goto B3432;
      3433: goto B3433;
      3436: goto B3436;
      3439: goto B3439;
      3441: goto B3441;
      3447: goto B3447;
      3449: goto B3449;
      3450: goto B3450;
      3455: goto B3455;
      3456: goto B3456;
      3459: goto B3459;
      3463: goto B3463;
      3467: goto B3467;
      3470: goto B3470;
      3472: goto B3472;
      3478: goto B3478;
      3480: goto B3480;
      3481: goto B3481;
      3483: goto B3483;
      3487: goto B3487;
      3488: goto B3488;
      3491: goto B3491;
      3494: goto B3494;
      3498: goto B3498;
      3500: goto B3500;
    else D.Trap('invalid continuation') end;
  B3327:
    D.Reserve(4);
    v1 := D.Pool()+283;
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(3353); goto B3353 end else begin D.Step(3339); goto B3339 end;
  B3339:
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
    PC := 3349;
    D.Enter(28,D.Frame^);
    Exit;
  B3349:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    begin D.Step(3393); goto B3393 end;
  B3353:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3393); goto B3393 end else begin D.Step(3359); goto B3359 end;
  B3359:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3362;
    D.Enter(31,v1);
    Exit;
  B3362:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3365); goto B3365 end else begin D.Step(3364); goto B3364 end;
  B3364:
    D.ReturnFrame();
    Exit;
  B3365:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    PC := 3370;
    D.Enter(24,D.Frame^);
    Exit;
  B3370:
    v1 := D.Words[D.Global(5)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3377); goto B3377 end end else begin D.Step(3373); goto B3373 end;
  B3373:
    D.ResultWord(20);
    PC := 3377;
    D.Enter(16,D.Frame^);
    Exit;
  B3377:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3380); goto B3380 end else begin D.Step(3379); goto B3379 end;
  B3379:
    D.ReturnFrame();
    Exit;
  B3380:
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
    PC := 3389;
    D.Enter(28,D.Frame^);
    Exit;
  B3389:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    PC := 3393;
    D.Enter(24,D.Frame^);
    Exit;
  B3393:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    PC := 3398;
    D.Enter(26,D.Frame^);
    Exit;
  B3398:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 1;
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord((v4>=0) and (v4<=6));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(3487); goto B3487 end else begin D.Step(3410); goto B3410 end;
  B3410:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3413:
    D.ResultWord(1);
    PC := 3416;
    D.Enter(16,D.Frame^);
    Exit;
  B3416:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3424); goto B3424 end end else begin D.Step(3418); goto B3418 end;
  B3418:
    v1 := -(1);
    D.ResultWord(22);
    D.ResultWord(v1);
    PC := 3424;
    D.Enter(25,D.Frame^);
    Exit;
  B3424:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3427); goto B3427 end else begin D.Step(3426); goto B3426 end;
  B3426:
    D.ReturnFrame();
    Exit;
  B3427:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3433); goto B3433 end end else begin D.Step(3432); goto B3432 end;
  B3432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    begin D.Step(3433); goto B3433 end;
  B3433:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+3)] := v1;
    begin D.Step(3491); goto B3491 end;
  B3436:
    D.ResultWord(5);
    PC := 3439;
    D.Enter(16,D.Frame^);
    Exit;
  B3439:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3447); goto B3447 end end else begin D.Step(3441); goto B3441 end;
  B3441:
    v1 := -(1);
    D.ResultWord(22);
    D.ResultWord(v1);
    PC := 3447;
    D.Enter(25,D.Frame^);
    Exit;
  B3447:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3450); goto B3450 end else begin D.Step(3449); goto B3449 end;
  B3449:
    D.ReturnFrame();
    Exit;
  B3450:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3456); goto B3456 end end else begin D.Step(3455); goto B3455 end;
  B3455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    begin D.Step(3456); goto B3456 end;
  B3456:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+3)] := v1;
    begin D.Step(3491); goto B3491 end;
  B3459:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(3481); goto B3481 end else begin D.Step(3463); goto B3463 end;
  B3463:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3481); goto B3481 end else begin D.Step(3467); goto B3467 end;
  B3467:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3470;
    D.Enter(32,v1);
    Exit;
  B3470:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3478); goto B3478 end end else begin D.Step(3472); goto B3472 end;
  B3472:
    v1 := -(1);
    D.ResultWord(22);
    D.ResultWord(v1);
    PC := 3478;
    D.Enter(25,D.Frame^);
    Exit;
  B3478:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3491); goto B3491 end else begin D.Step(3480); goto B3480 end;
  B3480:
    D.ReturnFrame();
    Exit;
  B3481:
    PC := 3483;
    D.Enter(26,D.Frame^);
    Exit;
  B3483:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3491); goto B3491 end;
  B3487:
    v1 := D.Argument();
    begin D.Step(3488); goto B3488 end;
  B3488:
    D.Trap('TRAP 72');
    Exit;
  B3491:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(3500); goto B3500 end else begin D.Step(3494); goto B3494 end;
  B3494:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3500); goto B3500 end else begin D.Step(3498); goto B3498 end;
  B3498:
    PC := 3500;
    D.Enter(24,D.Frame^);
    Exit;
  B3500:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B3501, B3505, B3509, B3511, B3512, B3521, B3523, B3524, B3529, B3531, B3534;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3501: goto B3501;
      3505: goto B3505;
      3509: goto B3509;
      3511: goto B3511;
      3512: goto B3512;
      3521: goto B3521;
      3523: goto B3523;
      3524: goto B3524;
      3529: goto B3529;
      3531: goto B3531;
      3534: goto B3534;
    else D.Trap('invalid continuation') end;
  B3501:
    D.Reserve(1);
    PC := 3505;
    D.Enter(26,D.Frame^);
    Exit;
  B3505:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(3512); goto B3512 end else begin D.Step(3509); goto B3509 end;
  B3509:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 3511;
    D.Enter(15,D.Frame^);
    Exit;
  B3511:
    D.ReturnFrame();
    Exit;
  B3512:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := -(1);
    D.ResultWord(22);
    D.ResultWord(v3);
    PC := 3521;
    D.Enter(25,D.Frame^);
    Exit;
  B3521:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3524); goto B3524 end else begin D.Step(3523); goto B3523 end;
  B3523:
    D.ReturnFrame();
    Exit;
  B3524:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3531); goto B3531 end end else begin D.Step(3529); goto B3529 end;
  B3529:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(3531); goto B3531 end;
  B3531:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+3)] := v1;
    PC := 3534;
    D.Enter(24,D.Frame^);
    Exit;
  B3534:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B3535, B3547, B3552, B3558, B3561, B3564, B3569, B3574, B3583, B3584, B3587, B3593, B3595;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3535: goto B3535;
      3547: goto B3547;
      3552: goto B3552;
      3558: goto B3558;
      3561: goto B3561;
      3564: goto B3564;
      3569: goto B3569;
      3574: goto B3574;
      3583: goto B3583;
      3584: goto B3584;
      3587: goto B3587;
      3593: goto B3593;
      3595: goto B3595;
    else D.Trap('invalid continuation') end;
  B3535:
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
    begin D.Step(3547); goto B3547 end;
  B3547:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3569); goto B3569 end else begin D.Step(3552); goto B3552 end;
  B3552:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(3569); goto B3569 end else begin D.Step(3558); goto B3558 end;
  B3558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3564); goto B3564 end else begin D.Step(3561); goto B3561 end;
  B3561:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(3564); goto B3564 end;
  B3564:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3547); goto B3547 end;
  B3569:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3584); goto B3584 end else begin D.Step(3574); goto B3574 end;
  B3574:
    v1 := D.Pool()+290;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3583;
    D.Enter(14,D.Frame^);
    Exit;
  B3583:
    D.ReturnFrame();
    Exit;
  B3584:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3593); goto B3593 end else begin D.Step(3587); goto B3587 end;
  B3587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+9)] := 9;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    begin D.Step(3593); goto B3593 end;
  B3593:
    PC := 3595;
    D.Enter(24,D.Frame^);
    Exit;
  B3595:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3596, B3603, B3605, B3610, B3612, B3614, B3615, B3621, B3625, B3629, B3632, B3635, B3638, B3639, B3641, B3643, B3644, B3650, B3654, B3660, B3663, B3665, B3671, B3674, B3676, B3677, B3679, B3681, B3682, B3684;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3596: goto B3596;
      3603: goto B3603;
      3605: goto B3605;
      3610: goto B3610;
      3612: goto B3612;
      3614: goto B3614;
      3615: goto B3615;
      3621: goto B3621;
      3625: goto B3625;
      3629: goto B3629;
      3632: goto B3632;
      3635: goto B3635;
      3638: goto B3638;
      3639: goto B3639;
      3641: goto B3641;
      3643: goto B3643;
      3644: goto B3644;
      3650: goto B3650;
      3654: goto B3654;
      3660: goto B3660;
      3663: goto B3663;
      3665: goto B3665;
      3671: goto B3671;
      3674: goto B3674;
      3676: goto B3676;
      3677: goto B3677;
      3679: goto B3679;
      3681: goto B3681;
      3682: goto B3682;
      3684: goto B3684;
    else D.Trap('invalid continuation') end;
  B3596:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 22);
    if v3=0 then begin D.Step(3605); goto B3605 end else begin D.Step(3603); goto B3603 end;
  B3603:
    PC := 3605;
    D.Enter(26,D.Frame^);
    Exit;
  B3605:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3615); goto B3615 end else begin D.Step(3610); goto B3610 end;
  B3610:
    PC := 3612;
    D.Enter(26,D.Frame^);
    Exit;
  B3612:
    PC := 3614;
    D.Enter(24,D.Frame^);
    Exit;
  B3614:
    D.ReturnFrame();
    Exit;
  B3615:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(3644); goto B3644 end else begin D.Step(3621); goto B3621 end;
  B3621:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(3639); goto B3639 end else begin D.Step(3625); goto B3625 end;
  B3625:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(3639); goto B3639 end else begin D.Step(3629); goto B3629 end;
  B3629:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3632;
    D.Enter(32,v1);
    Exit;
  B3632:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3684); goto B3684 end else begin D.Step(3635); goto B3635 end;
  B3635:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3638;
    D.Enter(33,v1);
    Exit;
  B3638:
    D.ReturnFrame();
    Exit;
  B3639:
    PC := 3641;
    D.Enter(26,D.Frame^);
    Exit;
  B3641:
    PC := 3643;
    D.Enter(24,D.Frame^);
    Exit;
  B3643:
    D.ReturnFrame();
    Exit;
  B3644:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(3682); goto B3682 end else begin D.Step(3650); goto B3650 end;
  B3650:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(3677); goto B3677 end else begin D.Step(3654); goto B3654 end;
  B3654:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 <> 9);
    if v3=0 then begin D.Step(3677); goto B3677 end else begin D.Step(3660); goto B3660 end;
  B3660:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3663;
    D.Enter(32,v1);
    Exit;
  B3663:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3671); goto B3671 end end else begin D.Step(3665); goto B3665 end;
  B3665:
    v1 := -(1);
    D.ResultWord(22);
    D.ResultWord(v1);
    PC := 3671;
    D.Enter(25,D.Frame^);
    Exit;
  B3671:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3684); goto B3684 end else begin D.Step(3674); goto B3674 end;
  B3674:
    PC := 3676;
    D.Enter(24,D.Frame^);
    Exit;
  B3676:
    D.ReturnFrame();
    Exit;
  B3677:
    PC := 3679;
    D.Enter(26,D.Frame^);
    Exit;
  B3679:
    PC := 3681;
    D.Enter(24,D.Frame^);
    Exit;
  B3681:
    D.ReturnFrame();
    Exit;
  B3682:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 3684;
    D.Enter(15,D.Frame^);
    Exit;
  B3684:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3685, B3689, B3696, B3698, B3700;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3685: goto B3685;
      3689: goto B3689;
      3696: goto B3696;
      3698: goto B3698;
      3700: goto B3700;
    else D.Trap('invalid continuation') end;
  B3685:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(3698); goto B3698 end else begin D.Step(3689); goto B3689 end;
  B3689:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3696;
    D.Enter(29,D.Frame^);
    Exit;
  B3696:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    begin D.Step(3698); goto B3698 end;
  B3698:
    PC := 3700;
    D.Enter(24,D.Frame^);
    Exit;
  B3700:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3701, B3707, B3712, B3713, B3719, B3721, B3724, B3725, B3731, B3735, B3738, B3742, B3744, B3745, B3747, B3749, B3755, B3757, B3758, B3762, B3769, B3772, B3778, B3786, B3795;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3701: goto B3701;
      3707: goto B3707;
      3712: goto B3712;
      3713: goto B3713;
      3719: goto B3719;
      3721: goto B3721;
      3724: goto B3724;
      3725: goto B3725;
      3731: goto B3731;
      3735: goto B3735;
      3738: goto B3738;
      3742: goto B3742;
      3744: goto B3744;
      3745: goto B3745;
      3747: goto B3747;
      3749: goto B3749;
      3755: goto B3755;
      3757: goto B3757;
      3758: goto B3758;
      3762: goto B3762;
      3769: goto B3769;
      3772: goto B3772;
      3778: goto B3778;
      3786: goto B3786;
      3795: goto B3795;
    else D.Trap('invalid continuation') end;
  B3701:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    PC := 3707;
    D.Enter(24,D.Frame^);
    Exit;
  B3707:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(3713); goto B3713 end else begin D.Step(3712); goto B3712 end;
  B3712:
    D.ReturnFrame();
    Exit;
  B3713:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 18);
    if v2=0 then begin D.Step(3758); goto B3758 end else begin D.Step(3719); goto B3719 end;
  B3719:
    PC := 3721;
    D.Enter(24,D.Frame^);
    Exit;
  B3721:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(3725); goto B3725 end else begin D.Step(3724); goto B3724 end;
  B3724:
    D.ReturnFrame();
    Exit;
  B3725:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 = 20);
    if v2=0 then begin D.Step(3749); goto B3749 end else begin D.Step(3731); goto B3731 end;
  B3731:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 3735;
    D.Enter(24,D.Frame^);
    Exit;
  B3735:
    v1 := D.Words[D.Global(5)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3742); goto B3742 end end else begin D.Step(3738); goto B3738 end;
  B3738:
    D.ResultWord(19);
    PC := 3742;
    D.Enter(16,D.Frame^);
    Exit;
  B3742:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3745); goto B3745 end else begin D.Step(3744); goto B3744 end;
  B3744:
    D.ReturnFrame();
    Exit;
  B3745:
    PC := 3747;
    D.Enter(24,D.Frame^);
    Exit;
  B3747:
    begin D.Step(3758); goto B3758 end;
  B3749:
    D.ResultWord(22);
    D.ResultWord(41);
    PC := 3755;
    D.Enter(25,D.Frame^);
    Exit;
  B3755:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3758); goto B3758 end else begin D.Step(3757); goto B3757 end;
  B3757:
    D.ReturnFrame();
    Exit;
  B3758:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(3795); goto B3795 end else begin D.Step(3762); goto B3762 end;
  B3762:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3772); goto B3772 end else begin D.Step(3769); goto B3769 end;
  B3769:
    D.Trap('TRAP 72');
    Exit;
  B3772:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(3786); goto B3786 end else begin D.Step(3778); goto B3778 end;
  B3778:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(3772); goto B3772 end;
  B3786:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+9)] := 10;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    begin D.Step(3795); goto B3795 end;
  B3795:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3796, B3802, B3807, B3810, B3813, B3814, B3821, B3823, B3825, B3832, B3839, B3842, B3844, B3846, B3851, B3854, B3856, B3858, B3860, B3862, B3868, B3871, B3873, B3875, B3877, B3879, B3881, B3887, B3888, B3890, B3892, B3894, B3896, B3901, B3904, B3906, B3908, B3913, B3915, B3921, B3924, B3926, B3928, B3933, B3935, B3941, B3944, B3946, B3948, B3950, B3956, B3958, B3960, B3962, B3964, B3966, B3968, B3970, B3972, B3973, B3975, B3977, B3980;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3796: goto B3796;
      3802: goto B3802;
      3807: goto B3807;
      3810: goto B3810;
      3813: goto B3813;
      3814: goto B3814;
      3821: goto B3821;
      3823: goto B3823;
      3825: goto B3825;
      3832: goto B3832;
      3839: goto B3839;
      3842: goto B3842;
      3844: goto B3844;
      3846: goto B3846;
      3851: goto B3851;
      3854: goto B3854;
      3856: goto B3856;
      3858: goto B3858;
      3860: goto B3860;
      3862: goto B3862;
      3868: goto B3868;
      3871: goto B3871;
      3873: goto B3873;
      3875: goto B3875;
      3877: goto B3877;
      3879: goto B3879;
      3881: goto B3881;
      3887: goto B3887;
      3888: goto B3888;
      3890: goto B3890;
      3892: goto B3892;
      3894: goto B3894;
      3896: goto B3896;
      3901: goto B3901;
      3904: goto B3904;
      3906: goto B3906;
      3908: goto B3908;
      3913: goto B3913;
      3915: goto B3915;
      3921: goto B3921;
      3924: goto B3924;
      3926: goto B3926;
      3928: goto B3928;
      3933: goto B3933;
      3935: goto B3935;
      3941: goto B3941;
      3944: goto B3944;
      3946: goto B3946;
      3948: goto B3948;
      3950: goto B3950;
      3956: goto B3956;
      3958: goto B3958;
      3960: goto B3960;
      3962: goto B3962;
      3964: goto B3964;
      3966: goto B3966;
      3968: goto B3968;
      3970: goto B3970;
      3972: goto B3972;
      3973: goto B3973;
      3975: goto B3975;
      3977: goto B3977;
      3980: goto B3980;
    else D.Trap('invalid continuation') end;
  B3796:
    D.Reserve(1);
    v1 := D.Pool()+295;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3802); goto B3802 end;
  B3802:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3810); goto B3810 end else begin D.Step(3807); goto B3807 end;
  B3807:
    D.Trap('TRAP 72');
    Exit;
  B3810:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(3814); goto B3814 end else begin D.Step(3813); goto B3813 end;
  B3813:
    D.ReturnFrame();
    Exit;
  B3814:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(3825); goto B3825 end else begin D.Step(3821); goto B3821 end;
  B3821:
    PC := 3823;
    D.Enter(34,D.Frame^);
    Exit;
  B3823:
    begin D.Step(3802); goto B3802 end;
  B3825:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 22);
    if v3=0 then begin D.Step(3977); goto B3977 end else begin D.Step(3832); goto B3832 end;
  B3832:
    v1 := D.Words[D.Global(13)];
    v2 := Ord((v1>=0) and (v1<=22));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3972); goto B3972 end else begin D.Step(3839); goto B3839 end;
  B3839:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3842:
    PC := 3844;
    D.Enter(38,D.Frame^);
    Exit;
  B3844:
    begin D.Step(3802); goto B3802 end;
  B3846:
    v1 := -(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 3851;
    D.Enter(25,D.Frame^);
    Exit;
  B3851:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3802); goto B3802 end else begin D.Step(3854); goto B3854 end;
  B3854:
    PC := 3856;
    D.Enter(33,D.Frame^);
    Exit;
  B3856:
    begin D.Step(3802); goto B3802 end;
  B3858:
    PC := 3860;
    D.Enter(35,D.Frame^);
    Exit;
  B3860:
    begin D.Step(3802); goto B3802 end;
  B3862:
    D.ResultWord(22);
    D.ResultWord(41);
    PC := 3868;
    D.Enter(25,D.Frame^);
    Exit;
  B3868:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3802); goto B3802 end else begin D.Step(3871); goto B3871 end;
  B3871:
    PC := 3873;
    D.Enter(24,D.Frame^);
    Exit;
  B3873:
    begin D.Step(3802); goto B3802 end;
  B3875:
    PC := 3877;
    D.Enter(26,D.Frame^);
    Exit;
  B3877:
    PC := 3879;
    D.Enter(24,D.Frame^);
    Exit;
  B3879:
    begin D.Step(3802); goto B3802 end;
  B3881:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3888); goto B3888 end else begin D.Step(3887); goto B3887 end;
  B3887:
    D.ReturnFrame();
    Exit;
  B3888:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 3890;
    D.Enter(15,D.Frame^);
    Exit;
  B3890:
    begin D.Step(3802); goto B3802 end;
  B3892:
    PC := 3894;
    D.Enter(37,D.Frame^);
    Exit;
  B3894:
    begin D.Step(3802); goto B3802 end;
  B3896:
    v1 := -(1);
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 3901;
    D.Enter(25,D.Frame^);
    Exit;
  B3901:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3802); goto B3802 end else begin D.Step(3904); goto B3904 end;
  B3904:
    PC := 3906;
    D.Enter(33,D.Frame^);
    Exit;
  B3906:
    begin D.Step(3802); goto B3802 end;
  B3908:
    v1 := -(1);
    D.ResultWord(8);
    D.ResultWord(v1);
    PC := 3913;
    D.Enter(25,D.Frame^);
    Exit;
  B3913:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3921); goto B3921 end end else begin D.Step(3915); goto B3915 end;
  B3915:
    v1 := -(1);
    D.ResultWord(22);
    D.ResultWord(v1);
    PC := 3921;
    D.Enter(25,D.Frame^);
    Exit;
  B3921:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3802); goto B3802 end else begin D.Step(3924); goto B3924 end;
  B3924:
    PC := 3926;
    D.Enter(24,D.Frame^);
    Exit;
  B3926:
    begin D.Step(3802); goto B3802 end;
  B3928:
    v1 := -(1);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 3933;
    D.Enter(25,D.Frame^);
    Exit;
  B3933:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3941); goto B3941 end end else begin D.Step(3935); goto B3935 end;
  B3935:
    v1 := -(1);
    D.ResultWord(22);
    D.ResultWord(v1);
    PC := 3941;
    D.Enter(25,D.Frame^);
    Exit;
  B3941:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3802); goto B3802 end else begin D.Step(3944); goto B3944 end;
  B3944:
    PC := 3946;
    D.Enter(24,D.Frame^);
    Exit;
  B3946:
    begin D.Step(3802); goto B3802 end;
  B3948:
    PC := 3950;
    D.Enter(26,D.Frame^);
    Exit;
  B3950:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 <> 6);
    if v3=0 then begin D.Step(3960); goto B3960 end else begin D.Step(3956); goto B3956 end;
  B3956:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 3958;
    D.Enter(15,D.Frame^);
    Exit;
  B3958:
    begin D.Step(3802); goto B3802 end;
  B3960:
    PC := 3962;
    D.Enter(33,D.Frame^);
    Exit;
  B3962:
    begin D.Step(3802); goto B3802 end;
  B3964:
    PC := 3966;
    D.Enter(36,D.Frame^);
    Exit;
  B3966:
    begin D.Step(3802); goto B3802 end;
  B3968:
    PC := 3970;
    D.Enter(39,D.Frame^);
    Exit;
  B3970:
    begin D.Step(3802); goto B3802 end;
  B3972:
    v1 := D.Argument();
    begin D.Step(3973); goto B3973 end;
  B3973:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    PC := 3975;
    D.Enter(15,D.Frame^);
    Exit;
  B3975:
    begin D.Step(3802); goto B3802 end;
  B3977:
    D.Trap('TRAP 72');
    Exit;
  B3980:
    begin D.Step(3802); goto B3802 end;
  end;
  procedure Routine40;
  label B3982, B3986, B3991, B4002, B4004;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3982: goto B3982;
      3986: goto B3986;
      3991: goto B3991;
      4002: goto B4002;
      4004: goto B4004;
    else D.Trap('invalid continuation') end;
  B3982:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    begin D.Step(3986); goto B3986 end;
  B3986:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4004); goto B4004 end else begin D.Step(3991); goto B3991 end;
  B3991:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Global(12)] := v2;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(11);
    PC := 4002;
    D.Invoke(D.Target(12),5);
    Exit;
  B4002:
    begin D.Step(3986); goto B3986 end;
  B4004:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4005, B4012, B4014, B4017, B4023, B4024, B4026, B4029, B4072, B4083, B4085, B4088, B4090, B4093, B4099, B4104, B4106, B4108, B4113, B4125;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      4005: goto B4005;
      4012: goto B4012;
      4014: goto B4014;
      4017: goto B4017;
      4023: goto B4023;
      4024: goto B4024;
      4026: goto B4026;
      4029: goto B4029;
      4072: goto B4072;
      4083: goto B4083;
      4085: goto B4085;
      4088: goto B4088;
      4090: goto B4090;
      4093: goto B4093;
      4099: goto B4099;
      4104: goto B4104;
      4106: goto B4106;
      4108: goto B4108;
      4113: goto B4113;
      4125: goto B4125;
    else D.Trap('invalid continuation') end;
  B4005:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4012;
    D.Enter(10,D.Frame^);
    Exit;
  B4012:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4017); goto B4017 end else begin D.Step(4014); goto B4014 end;
  B4014:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4017:
    v1 := D.Global(12);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 4023;
    D.Invoke(D.Target(12),4);
    Exit;
  B4023:
    PC := 4024;
    D.Enter(8,D.Frame^);
    Exit;
  B4024:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4029); goto B4029 end else begin D.Step(4026); goto B4026 end;
  B4026:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4029:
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
    D.ResultWord(7);
    PC := 4072;
    D.Invoke(D.Target(1),2);
    Exit;
  B4072:
    v1 := -(1);
    D.Words[D.Global(13)] := v1;
    v2 := D.Words[D.Global(15)];
    v3 := D.Pool()+318;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    PC := 4083;
    D.Enter(24,D.Frame^);
    Exit;
  B4083:
    PC := 4085;
    D.Enter(30,D.Frame^);
    Exit;
  B4085:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(4093); goto B4093 end else begin D.Step(4088); goto B4088 end;
  B4088:
    PC := 4090;
    D.Enter(40,D.Frame^);
    Exit;
  B4090:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4093:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(4104); goto B4104 end else begin D.Step(4099); goto B4099 end;
  B4099:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(4106); goto B4106 end;
  B4104:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(4106); goto B4106 end;
  B4106:
    PC := 4108;
    D.Enter(40,D.Frame^);
    Exit;
  B4108:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 4113;
    D.Invoke(D.Target(3),3);
    Exit;
  B4113:
    v1 := D.Pool()+319;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(3),10);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4125;
    D.Enter(6,D.Frame^);
    Exit;
  B4125:
    D.Release(1);
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4130, B4155, B4159, B4166, B4172, B4176;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4130: goto B4130;
      4155: goto B4155;
      4159: goto B4159;
      4166: goto B4166;
      4172: goto B4172;
      4176: goto B4176;
    else D.Trap('invalid continuation') end;
  B4130:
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
    PC := 4155;
    D.Invoke(D.Target(8),1);
    Exit;
  B4155:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 4159;
    D.Invoke(D.Target(8),9);
    Exit;
  B4159:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 4166;
    D.Enter(41,D.Frame^);
    Exit;
  B4166:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4176); goto B4176 end else begin D.Step(4172); goto B4172 end;
  B4172:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B4176:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B4177, B4187, B4198, B4203, B4228, B4230;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4177: goto B4177;
      4187: goto B4187;
      4198: goto B4198;
      4203: goto B4203;
      4228: goto B4228;
      4230: goto B4230;
    else D.Trap('invalid continuation') end;
  B4177:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 4187;
    D.Invoke(D.Target(9),6);
    Exit;
  B4187:
    v1 := D.ExternalWord(D.Target(4),1);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 4198;
    D.Invoke(D.Target(4),1);
    Exit;
  B4198:
    v1 := D.ExternalWord(D.Target(4),3);
    if v1=0 then begin D.Step(4230); goto B4230 end else begin D.Step(4203); goto B4203 end;
  B4203:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Check(Int64(v1)+3)] := 1;
    v4 := D.Pool()+322;
    v5 := D.Pool()+323;
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 4228;
    D.Invoke(D.Target(9),7);
    Exit;
  B4228:
    D.Release(4);
    begin D.Step(4230); goto B4230 end;
  B4230:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B4231, B4242;
  var v1, v2: LongInt;
  begin
    case PC of
      4231: goto B4231;
      4242: goto B4242;
    else D.Trap('invalid continuation') end;
  B4231:
    v1 := D.Pool()+324;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(160);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4242;
    D.Invoke(D.Target(6),5);
    Exit;
  B4242:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4243, B4260, B4262, B4269, B4286, B4288, B4290, B4293, B4310;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4243: goto B4243;
      4260: goto B4260;
      4262: goto B4262;
      4269: goto B4269;
      4286: goto B4286;
      4288: goto B4288;
      4290: goto B4290;
      4293: goto B4293;
      4310: goto B4310;
    else D.Trap('invalid continuation') end;
  B4243:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(12)] := 2147483520;
    v1 := D.Global(2);
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 4260;
    D.Invoke(D.Target(10),3);
    Exit;
  B4260:
    PC := 4262;
    D.Enter(43,D.Frame^);
    Exit;
  B4262:
    v1 := D.ExternalWord(D.Target(9),3);
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4286); goto B4286 end end else begin D.Step(4269); goto B4269 end;
  B4269:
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
    begin D.Step(4286); goto B4286 end;
  B4286:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4293); goto B4293 end else begin D.Step(4288); goto B4288 end;
  B4288:
    PC := 4290;
    D.Enter(44,D.Frame^);
    Exit;
  B4290:
    D.Finished^ := True;
    Exit;
  B4293:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := D.ExternalWord(D.Target(9),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4310;
    D.Enter(42,D.Frame^);
    Exit;
  B4310:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    180..256: Routine1;
    257..287: Routine2;
    288..326: Routine3;
    327..370: Routine4;
    371..399: Routine5;
    401..407: Routine6;
    410..430: Routine7;
    432..433: Routine8;
    436..498: Routine9;
    504..587: Routine10;
    604..639: Routine12;
    651..736: Routine11;
    753..1066: Routine13;
    1067..1102: Routine14;
    1105..1146: Routine15;
    1149..1197: Routine16;
    1199..1233: Routine17;
    1246..1319: Routine18;
    1322..1386: Routine19;
    1392..1499: Routine20;
    1507..1815: Routine21;
    1819..1868: Routine23;
    1869..2168: Routine22;
    2172..2800: Routine24;
    2804..2805: Routine24_1;
    2806..2860: Routine25;
    2874..2918: Routine26;
    2919..2983: Routine27;
    2985..3045: Routine28;
    3047..3086: Routine29;
    3090..3111: Routine31;
    3113..3148: Routine32;
    3150..3326: Routine33;
    3327..3500: Routine34;
    3501..3534: Routine35;
    3535..3595: Routine36;
    3596..3684: Routine37;
    3685..3700: Routine38;
    3701..3795: Routine39;
    3796..3980: Routine30;
    3982..4004: Routine40;
    4005..4125: Routine41;
    4130..4176: Routine42;
    4177..4230: Routine43;
    4231..4242: Routine44;
    4243..4310: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot836_abc;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from abc_new/abc.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init836(var Image: TCodeModule);
procedure Run836(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init836(var Image: TCodeModule);
  const DataBytes: array[0..1295] of Byte = (
    97,98,99,0,35,1,0,0,39,1,0,0,55,1,0,0,65,66,67,32,32,32,69,110,103,108,105,115,104,32,47,32,
    82,117,115,115,105,97,110,32,32,32,32,118,118,118,46,97,98,99,0,0,119,111,114,100,32,32,42,32,37,37,32,115,
    101,97,114,99,104,32,32,32,32,119,111,114,100,47,101,32,101,100,105,116,32,32,32,119,111,114,100,47,100,32,100,101,
    108,101,116,101,32,32,32,119,111,114,100,47,98,32,98,117,102,102,101,114,32,32,32,47,63,32,104,101,108,112,32,32,
    32,47,113,0,83,112,97,99,101,58,32,110,101,120,116,32,112,97,103,101,32,32,32,69,115,99,58,32,115,116,111,112,
    0,0,0,0,0,0,0,0,0,0,0,0,37,115,32,61,32,37,115,92,110,0,0,0,79,117,116,112,117,116,32,101,
    114,114,111,114,0,0,0,0,37,115,32,61,32,0,0,0,37,115,0,0,0,0,0,0,87,111,114,100,32,110,111,116,
    32,102,111,117,110,100,46,32,85,115,101,32,119,111,114,100,47,101,32,116,111,32,97,100,100,32,105,116,46,0,0,0,
    46,65,66,67,46,83,65,86,69,0,0,0,97,98,99,32,118,50,46,53,46,48,32,47,49,49,45,77,97,114,45,56,
    57,47,32,40,99,41,32,75,82,79,78,79,83,0,0,0,37,115,92,110,0,0,0,0,119,0,0,0,67,97,110,110,
    111,116,32,99,114,101,97,116,101,32,115,101,115,115,105,111,110,0,0,0,37,115,92,110,37,115,92,110,0,0,0,0,
    0,0,0,0,0,0,0,0,67,97,110,110,111,116,32,119,114,105,116,101,32,115,101,115,115,105,111,110,0,0,0,0,
    67,97,110,110,111,116,32,99,108,111,115,101,32,115,101,115,115,105,111,110,0,0,0,0,67,97,110,110,111,116,32,114,
    101,115,116,111,114,101,32,46,65,66,67,46,83,65,86,69,0,0,0,0,114,0,0,0,65,66,67,45,70,80,67,45,
    49,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,114,119,0,0,67,97,110,110,111,116,32,114,101,109,111,118,
    101,32,115,101,115,115,105,111,110,0,0,0,0,0,0,0,65,66,67,62,32,0,0,0,47,113,0,0,47,114,0,0,
    0,0,0,0,37,99,37,115,32,61,32,37,115,0,0,0,47,63,0,0,47,104,0,0,119,111,114,100,47,98,32,32,
    32,75,101,101,112,32,97,32,119,111,114,100,32,102,111,114,32,108,97,116,101,114,32,108,111,111,107,117,112,0,0,0,
    47,118,32,32,32,32,32,32,32,76,105,115,116,32,98,117,102,102,101,114,101,100,32,119,111,114,100,115,32,105,110,32,
    97,108,112,104,97,98,101,116,105,99,97,108,32,111,114,100,101,114,0,0,47,110,32,32,32,32,32,32,32,84,97,107,
    101,32,116,104,101,32,110,101,120,116,32,119,111,114,100,32,102,114,111,109,32,116,104,101,32,98,117,102,102,101,114,0,
    119,111,114,100,47,101,32,32,32,65,100,100,32,111,114,32,114,101,112,108,97,99,101,32,97,32,116,114,97,110,115,108,
    97,116,105,111,110,0,0,0,119,111,114,100,47,100,32,32,32,68,101,108,101,116,101,32,97,32,119,111,114,100,32,97,
    102,116,101,114,32,99,111,110,102,105,114,109,97,116,105,111,110,0,0,0,47,113,32,32,32,32,32,32,32,67,108,111,
    115,101,32,100,105,99,116,105,111,110,97,114,121,32,97,110,100,32,111,117,116,112,117,116,32,102,105,108,101,0,0,0,
    47,101,32,32,32,32,32,32,32,83,97,118,101,32,113,117,101,117,101,32,97,110,100,32,111,117,116,112,117,116,32,112,
    97,116,104,44,32,116,104,101,110,32,101,120,105,116,0,0,47,33,32,32,32,32,32,32,32,69,120,99,101,108,115,105,
    111,114,32,115,104,101,108,108,44,32,101,109,112,116,121,32,108,105,110,101,32,116,111,32,114,101,116,117,114,110,0,0,
    47,114,32,32,32,32,32,32,32,82,101,99,97,108,108,32,116,104,101,32,108,97,115,116,32,50,48,32,116,114,97,110,
    115,108,97,116,105,111,110,115,0,0,0,0,47,33,0,0,0,0,0,0,65,66,67,62,62,62,32,0,0,0,0,0,
    92,110,0,0,0,0,0,0,47,101,0,0,47,118,0,0,69,109,112,116,121,32,98,117,102,102,101,114,0,0,0,0,
    47,110,0,0,69,109,112,116,121,32,98,117,102,102,101,114,0,0,0,0,69,110,116,101,114,32,111,110,101,32,119,111,
    114,100,0,0,77,97,120,105,109,117,109,32,55,57,32,99,104,97,114,97,99,116,101,114,115,0,0,0,79,117,116,32,
    111,102,32,109,101,109,111,114,121,0,0,0,66,117,102,102,101,114,101,100,32,37,115,0,37,115,32,61,32,37,115,0,
    0,0,0,0,84,114,97,110,115,108,97,116,105,111,110,62,32,0,0,0,0,0,0,0,68,101,108,101,116,101,32,37,
    115,63,32,121,47,110,32,0,68,101,108,101,116,101,100,0,118,118,118,0,77,105,115,115,105,110,103,32,118,118,118,46,
    97,98,99,0,0,0,0,0,119,0,0,0,67,97,110,110,111,116,32,99,114,101,97,116,101,32,111,117,116,112,117,116,
    32,102,105,108,101,0,0,0,79,9,0,0,80,0,0,0,106,0,0,0,148,0,0,0,206,0,0,0,77,1,0,0,
    161,1,0,0,197,1,0,0,203,1,0,0,250,1,0,0,37,2,0,0,124,3,0,0,161,3,0,0,173,3,0,0,
    210,3,0,0,175,4,0,0,153,4,0,0,21,6,0,0,17,9,0,0,60,9,0,0,13,0,0,0,64,0,0,0,
    9,0,0,0,6,0,0,0,8,0,0,0,0,10,0,0);

  begin with Image do begin
    Name := 'abc'; Path := Name+'.pas';
    Pool := 298; Procs := 20; Code := Procs;
    Multi := 3; Extra := 2630;
    Globals := 25; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 3;
    Imports[1].Target := 37;
    Imports[2].Target := 45;
    Imports[3].Target := 36;
    Imports[4].Target := 34;
    Imports[5].Target := 8;
    Imports[6].Target := 6;
    Imports[7].Target := 7;
    Imports[8].Target := 201;
  end end;

procedure Run836(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B80, B83, B88, B90, B95, B101, B105;
  var v1: LongInt;
  begin
    case PC of
      80: goto B80;
      83: goto B83;
      88: goto B88;
      90: goto B90;
      95: goto B95;
      101: goto B101;
      105: goto B105;
    else D.Trap('invalid continuation') end;
  B80:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(90); goto B90 end else begin D.Step(83); goto B83 end;
  B83:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 88;
    D.Invoke(D.Target(6),3);
    Exit;
  B88:
    D.Words[D.Global(7)] := 0;
    begin D.Step(90); goto B90 end;
  B90:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 95;
    D.Invoke(D.Target(1),3);
    Exit;
  B95:
    D.ResultWord(23);
    D.ResultWord(0);
    PC := 101;
    D.Invoke(D.Target(2),8);
    Exit;
  B101:
    D.ResultWord(0);
    PC := 105;
    D.Invoke(D.Target(2),13);
    Exit;
  B105:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B106, B109, B110, B112, B114, B115, B119, B121, B126, B141;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      106: goto B106;
      109: goto B109;
      110: goto B110;
      112: goto B112;
      114: goto B114;
      115: goto B115;
      119: goto B119;
      121: goto B121;
      126: goto B126;
      141: goto B141;
    else D.Trap('invalid continuation') end;
  B106:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(109); goto B109 end;
  B109:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(112); goto B112 end;
  B112:
    v1 := D.Argument();
    if v1=0 then begin D.Step(141); goto B141 end else begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3=0 then begin D.Step(141); goto B141 end else begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    begin D.Step(121); goto B121 end;
  B121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    if (v2<0) or (v2>v1) then D.Trap('range');
    v3 := D.Argument();
    v4 := D.Bytes[D.ByteIndex(v3,v2)];
    if v4=0 then begin D.Step(141); goto B141 end else begin D.Step(126); goto B126 end;
  B126:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(109); goto B109 end;
  B141:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B148, B156, B158, B164, B167, B173, B182, B185, B194, B195, B199, B204;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      148: goto B148;
      156: goto B156;
      158: goto B158;
      164: goto B164;
      167: goto B167;
      173: goto B173;
      182: goto B182;
      185: goto B185;
      194: goto B194;
      195: goto B195;
      199: goto B199;
      204: goto B204;
    else D.Trap('invalid continuation') end;
  B148:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(158); goto B158 end else begin D.Step(156); goto B156 end;
  B156:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B158:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(167); goto B167 end else begin D.Step(164); goto B164 end;
  B164:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B167:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(185); goto B185 end else begin D.Step(173); goto B173 end;
  B173:
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 182;
    D.Enter(3,D.Frame^);
    Exit;
  B182:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(195); goto B195 end;
  B185:
    D.Words[D.Check(D.Frame^+8)] := 2;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 194;
    D.Enter(3,D.Frame^);
    Exit;
  B194:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(204); goto B204 end else begin D.Step(199); goto B199 end;
  B199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B204:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B206, B226, B228, B234, B240, B243, B249, B251, B258, B263, B268, B274, B288, B291, B295, B302, B305, B311, B318, B321, B327, B331;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      206: goto B206;
      226: goto B226;
      228: goto B228;
      234: goto B234;
      240: goto B240;
      243: goto B243;
      249: goto B249;
      251: goto B251;
      258: goto B258;
      263: goto B263;
      268: goto B268;
      274: goto B274;
      288: goto B288;
      291: goto B291;
      295: goto B295;
      302: goto B302;
      305: goto B305;
      311: goto B311;
      318: goto B318;
      321: goto B321;
      327: goto B327;
      331: goto B331;
    else D.Trap('invalid continuation') end;
  B206:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+1;
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,0)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(228); goto B228 end else begin D.Step(226); goto B226 end;
  B226:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B228:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 234;
    D.Enter(3,D.Frame^);
    Exit;
  B234:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v2 > 2);
    if v3=0 then begin D.Step(243); goto B243 end else begin D.Step(240); goto B240 end;
  B240:
    D.Trap('TRAP 75');
    Exit;
  B243:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(251); goto B251 end else begin D.Step(249); goto B249 end;
  B249:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B251:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 258;
    D.Invoke(D.Target(8),4);
    Exit;
  B258:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(268); goto B268 end else begin D.Step(263); goto B263 end;
  B263:
    v1 := -(259);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B268:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 274;
    D.Enter(2,D.Frame^);
    Exit;
  B274:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+20)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+21)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord((v3>=0) and (v3<=2));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(327); goto B327 end else begin D.Step(288); goto B288 end;
  B288:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B291:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(11)] := v1;
    begin D.Step(331); goto B331 end;
  B295:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(305); goto B305 end else begin D.Step(302); goto B302 end;
  B302:
    D.Trap('TRAP 72');
    Exit;
  B305:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+20)] := v2;
    begin D.Step(331); goto B331 end;
  B311:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(321); goto B321 end else begin D.Step(318); goto B318 end;
  B318:
    D.Trap('TRAP 72');
    Exit;
  B321:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+21)] := v2;
    begin D.Step(331); goto B331 end;
  B327:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B331:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B333, B346, B351, B358, B364, B377, B379, B381, B388, B396, B402, B415;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      333: goto B333;
      346: goto B346;
      351: goto B351;
      358: goto B358;
      364: goto B364;
      377: goto B377;
      379: goto B379;
      381: goto B381;
      388: goto B388;
      396: goto B396;
      402: goto B402;
      415: goto B415;
    else D.Trap('invalid continuation') end;
  B333:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(351); goto B351 end else begin D.Step(346); goto B346 end;
  B346:
    v1 := -(260);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B351:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(379); goto B379 end else begin D.Step(358); goto B358 end;
  B358:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(79);
    PC := 364;
    D.Enter(2,D.Frame^);
    Exit;
  B364:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(Int64(v2)+21)];
    D.Words[D.Global(11)] := v3;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(22);
    PC := 377;
    D.Invoke(D.Target(8),5);
    Exit;
  B377:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B379:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(381); goto B381 end;
  B381:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(396); goto B396 end else begin D.Step(388); goto B388 end;
  B388:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+20)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(381); goto B381 end;
  B396:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(79);
    PC := 402;
    D.Enter(2,D.Frame^);
    Exit;
  B402:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+21)];
    D.Words[D.Check(Int64(v1)+20)] := v3;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(22);
    PC := 415;
    D.Invoke(D.Target(8),5);
    Exit;
  B415:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B417, B426, B428, B433, B435, B437, B443, B445, B447, B452;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      417: goto B417;
      426: goto B426;
      428: goto B428;
      433: goto B433;
      435: goto B435;
      437: goto B437;
      443: goto B443;
      445: goto B445;
      447: goto B447;
      452: goto B452;
    else D.Trap('invalid continuation') end;
  B417:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(428); goto B428 end else begin D.Step(426); goto B426 end;
  B426:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B428:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 433;
    D.Enter(6,D.Frame^);
    Exit;
  B433:
    v1 := D.Argument();
    if v1=0 then begin D.Step(437); goto B437 end else begin D.Step(435); goto B435 end;
  B435:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B437:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 443;
    D.IndirectCall();
    Exit;
  B443:
    v1 := D.Argument();
    if v1=0 then begin D.Step(447); goto B447 end else begin D.Step(445); goto B445 end;
  B445:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B447:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 452;
    D.Enter(6,D.Frame^);
    Exit;
  B452:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B453, B457;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      453: goto B453;
      457: goto B457;
    else D.Trap('invalid continuation') end;
  B453:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 457;
    D.Enter(6,D.Frame^);
    Exit;
  B457:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B459, B465, B470, B477, B487, B495, B497, B499, B504;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      459: goto B459;
      465: goto B465;
      470: goto B470;
      477: goto B477;
      487: goto B487;
      495: goto B495;
      497: goto B497;
      499: goto B499;
      504: goto B504;
    else D.Trap('invalid continuation') end;
  B459:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(465); goto B465 end;
  B465:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(504); goto B504 end else begin D.Step(470); goto B470 end;
  B470:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(504); goto B504 end else begin D.Step(477); goto B477 end;
  B477:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 42);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(495); goto B495 end end else begin D.Step(487); goto B487 end;
  B487:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 37);
    D.ResultWord(v5);
    begin D.Step(495); goto B495 end;
  B495:
    v1 := D.Argument();
    if v1=0 then begin D.Step(499); goto B499 end else begin D.Step(497); goto B497 end;
  B497:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B499:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(465); goto B465 end;
  B504:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B506, B509, B513, B524, B530, B541, B546;
  var v1, v2: LongInt;
  begin
    case PC of
      506: goto B506;
      509: goto B509;
      513: goto B513;
      524: goto B524;
      530: goto B530;
      541: goto B541;
      546: goto B546;
    else D.Trap('invalid continuation') end;
  B506:
    PC := 509;
    D.Invoke(D.Target(2),9);
    Exit;
  B509:
    D.ResultWord(0);
    PC := 513;
    D.Invoke(D.Target(2),12);
    Exit;
  B513:
    v1 := D.Pool()+4;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 524;
    D.Invoke(D.Target(2),5);
    Exit;
  B524:
    D.ResultWord(23);
    D.ResultWord(0);
    PC := 530;
    D.Invoke(D.Target(2),8);
    Exit;
  B530:
    v1 := D.Pool()+13;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 541;
    D.Invoke(D.Target(2),5);
    Exit;
  B541:
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 546;
    D.Invoke(D.Target(2),8);
    Exit;
  B546:
    D.Words[D.Global(5)] := 2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B549, B573, B579, B590, B595, B601, B603, B604, B612, B618, B623, B667, B670, B707, B710, B718, B738, B746, B747, B757, B761, B769, B781, B791, B794, B800, B808, B814, B822, B824, B830, B841, B846, B862, B876, B887;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      549: goto B549;
      573: goto B573;
      579: goto B579;
      590: goto B590;
      595: goto B595;
      601: goto B601;
      603: goto B603;
      604: goto B604;
      612: goto B612;
      618: goto B618;
      623: goto B623;
      667: goto B667;
      670: goto B670;
      707: goto B707;
      710: goto B710;
      718: goto B718;
      738: goto B738;
      746: goto B746;
      747: goto B747;
      757: goto B757;
      761: goto B761;
      769: goto B769;
      781: goto B781;
      791: goto B791;
      794: goto B794;
      800: goto B800;
      808: goto B808;
      814: goto B814;
      822: goto B822;
      824: goto B824;
      830: goto B830;
      841: goto B841;
      846: goto B846;
      862: goto B862;
      876: goto B876;
      887: goto B887;
    else D.Trap('invalid continuation') end;
  B549:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 63+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := 63+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+4)] := v8;
    D.CopyWords(v8,v6,v7);
    v9 := D.Reserve(19);
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Global(5)];
    v11 := Ord(v10 >= 18);
    if v11=0 then begin D.Step(604); goto B604 end else begin D.Step(573); goto B573 end;
  B573:
    D.ResultWord(22);
    D.ResultWord(0);
    PC := 579;
    D.Invoke(D.Target(2),8);
    Exit;
  B579:
    v1 := D.Pool()+33;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 590;
    D.Invoke(D.Target(2),5);
    Exit;
  B590:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 595;
    D.Invoke(D.Target(3),1);
    Exit;
  B595:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 32);
    if v2=0 then begin D.Step(603); goto B603 end else begin D.Step(601); goto B601 end;
  B601:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B603:
    PC := 604;
    D.Enter(9,D.Frame^);
    Exit;
  B604:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+41;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(707); goto B707 end else begin D.Step(612); goto B612 end;
  B612:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 20);
    if v2=0 then begin D.Step(670); goto B670 end else begin D.Step(618); goto B618 end;
  B618:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 18;
    begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>19) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (7 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (1));
    if (v7<0) or (v7>19) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (7 and 31));
    v9 := LongInt(Int64(v5) + (v8));
    D.ForwardWords(v4,v9,128);
    v10 := D.Words[D.Global(9)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    if (v11<0) or (v11>20) then D.Trap('range');
    v12 := D.Words[D.Global(9)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(Int64(v13) + (1));
    if (v14<0) or (v14>20) then D.Trap('range');
    v15 := D.Bytes[D.ByteIndex(v12,v14)];
    D.Bytes[D.ByteIndex(v10,v11)] := Byte(v15);
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := LongInt(Int64(v16) + (1));
    D.Words[D.Check(D.Frame^+7)] := v17;
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := Ord(v17 > v18);
    if v19=0 then begin D.Step(623); goto B623 end else begin D.Step(667); goto B667 end;
  B667:
    v1 := D.Global(10);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(670); goto B670 end;
  B670:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(10)];
    if (v2<0) or (v2>19) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (7 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v4,v5,64);
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Global(10)];
    if (v7<0) or (v7>19) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (7 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Check(Int64(v9)+64);
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v10,v11,64);
    v12 := D.Words[D.Global(9)];
    v13 := D.Words[D.Global(10)];
    if (v13<0) or (v13>20) then D.Trap('range');
    D.Bytes[D.ByteIndex(v12,v13)] := Byte(32);
    v14 := D.Global(10);
    Inc(D.Words[D.Check(v14)],1);
    begin D.Step(707); goto B707 end;
  B707:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(761); goto B761 end else begin D.Step(710); goto B710 end;
  B710:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+42;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(761); goto B761 end else begin D.Step(718); goto B718 end;
  B718:
    v1 := D.Words[D.Global(6)];
    v2 := D.Pool()+43;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 738;
    D.Invoke(D.Target(6),40);
    Exit;
  B738:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(761); goto B761 end else begin D.Step(746); goto B746 end;
  B746:
    PC := 747;
    D.Enter(1,D.Frame^);
    Exit;
  B747:
    v1 := D.Pool()+46;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 757;
    D.Invoke(D.Target(2),5);
    Exit;
  B757:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B761:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 769;
    D.Invoke(D.Target(2),8);
    Exit;
  B769:
    v1 := D.Pool()+50;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 781;
    D.Invoke(D.Target(2),5);
    Exit;
  B781:
    D.Release(1);
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 791;
    D.Invoke(D.Target(5),1);
    Exit;
  B791:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(887); goto B887 end else begin D.Step(800); goto B800 end;
  B800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(887); goto B887 end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 76);
    if v2=0 then begin D.Step(824); goto B824 end else begin D.Step(814); goto B814 end;
  B814:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 822;
    D.Invoke(D.Target(2),8);
    Exit;
  B822:
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 830;
    D.Invoke(D.Target(5),1);
    Exit;
  B830:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(76) - (v4));
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(846); goto B846 end else begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(76) - (v1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(846); goto B846 end;
  B846:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 75;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 862;
    D.Invoke(D.Target(5),10);
    Exit;
  B862:
    D.Release(2);
    v1 := D.Pool()+52;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 876;
    D.Invoke(D.Target(2),5);
    Exit;
  B876:
    D.Release(1);
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+8)] := 76;
    begin D.Step(794); goto B794 end;
  B887:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B892, B928;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      892: goto B892;
      928: goto B928;
    else D.Trap('invalid continuation') end;
  B892:
    D.Reserve(4);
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
    v7 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := LongInt(Int64(v11) + (4));
    v13 := SarLongInt(v12,2 and 31);
    D.ForwardWords(v9,v10,v13);
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Pool()+53;
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.Words[D.Check(Int64(v14)+0)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 928;
    D.Enter(10,D.Frame^);
    Exit;
  B928:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B929, B940;
  var v1, v2: LongInt;
  begin
    case PC of
      929: goto B929;
      940: goto B940;
    else D.Trap('invalid continuation') end;
  B929:
    v1 := D.Pool()+54;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 940;
    D.Invoke(D.Target(2),5);
    Exit;
  B940:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B941, B952, B969, B975;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      941: goto B941;
      952: goto B952;
      969: goto B969;
      975: goto B975;
    else D.Trap('invalid continuation') end;
  B941:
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
    v7 := D.Words[D.Global(14)];
    if v7=0 then begin D.Step(975); goto B975 end else begin D.Step(952); goto B952 end;
  B952:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+76;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 969;
    D.Invoke(D.Target(6),40);
    Exit;
  B969:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(6),8);
    D.Words[D.Global(14)] := v1;
    begin D.Step(975); goto B975 end;
  B975:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B978, B995, B1003, B1014, B1015, B1037, B1048, B1053, B1064, B1078, B1080, B1082, B1087, B1089, B1094, B1103, B1112, B1121, B1124, B1128, B1132, B1137, B1148, B1149, B1154, B1160, B1171, B1172, B1173, B1176;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      978: goto B978;
      995: goto B995;
      1003: goto B1003;
      1014: goto B1014;
      1015: goto B1015;
      1037: goto B1037;
      1048: goto B1048;
      1053: goto B1053;
      1064: goto B1064;
      1078: goto B1078;
      1080: goto B1080;
      1082: goto B1082;
      1087: goto B1087;
      1089: goto B1089;
      1094: goto B1094;
      1103: goto B1103;
      1112: goto B1112;
      1121: goto B1121;
      1124: goto B1124;
      1128: goto B1128;
      1132: goto B1132;
      1137: goto B1137;
      1148: goto B1148;
      1149: goto B1149;
      1154: goto B1154;
      1160: goto B1160;
      1171: goto B1171;
      1172: goto B1172;
      1173: goto B1173;
      1176: goto B1176;
    else D.Trap('invalid continuation') end;
  B978:
    D.Reserve(2);
    v1 := D.Global(12);
    D.Store(v1);
    v2 := D.Pool()+64;
    v3 := D.Pool()+78;
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 995;
    D.Invoke(D.Target(6),2);
    Exit;
  B995:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1015); goto B1015 end else begin D.Step(1003); goto B1003 end;
  B1003:
    v1 := D.Pool()+79;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1014;
    D.Invoke(D.Target(2),5);
    Exit;
  B1014:
    D.ReturnFrame();
    Exit;
  B1015:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+85;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Pool()+67;
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 1037;
    D.Invoke(D.Target(6),40);
    Exit;
  B1037:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(6),8);
    D.Words[D.Global(14)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 19;
    begin D.Step(1048); goto B1048 end;
  B1048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1082); goto B1082 end else begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>19) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (7 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 1064;
    D.Enter(13,D.Frame^);
    Exit;
  B1064:
    v1 := D.Argument();
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>19) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (7 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Check(Int64(v5)+64);
    D.ResultWord(v6);
    D.ResultWord(255);
    PC := 1078;
    D.Enter(13,D.Frame^);
    Exit;
  B1078:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1103); goto B1103 end else begin D.Step(1080); goto B1080 end;
  B1080:
    begin D.Step(1103); goto B1103 end;
  B1082:
    v1 := D.Pool()+88;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1087;
    D.Enter(13,D.Frame^);
    Exit;
  B1087:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1094); goto B1094 end end else begin D.Step(1089); goto B1089 end;
  B1089:
    v1 := D.Pool()+89;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1094;
    D.Enter(13,D.Frame^);
    Exit;
  B1094:
    v1 := D.Argument();
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>20) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(32);
    begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1048); goto B1048 end else begin D.Step(1112); goto B1112 end;
  B1112:
    v1 := D.Words[D.Global(9)];
    D.Bytes[D.ByteIndex(v1,20)] := Byte(0);
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v2);
    D.ResultWord(20);
    PC := 1121;
    D.Enter(13,D.Frame^);
    Exit;
  B1121:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1128); goto B1128 end else begin D.Step(1124); goto B1124 end;
  B1124:
    v1 := D.Token(0,13);
    D.ResultWord(v1);
    PC := 1128;
    D.Enter(7,D.Frame^);
    Exit;
  B1128:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1149); goto B1149 end else begin D.Step(1132); goto B1132 end;
  B1132:
    v1 := D.Global(12);
    D.ResultWord(v1);
    PC := 1137;
    D.Invoke(D.Target(6),4);
    Exit;
  B1137:
    v1 := D.Pool()+90;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1148;
    D.Invoke(D.Target(2),5);
    Exit;
  B1148:
    D.ReturnFrame();
    Exit;
  B1149:
    v1 := D.Global(12);
    D.ResultWord(v1);
    PC := 1154;
    D.Invoke(D.Target(6),3);
    Exit;
  B1154:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1172); goto B1172 end else begin D.Step(1160); goto B1160 end;
  B1160:
    v1 := D.Pool()+96;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1171;
    D.Invoke(D.Target(2),5);
    Exit;
  B1171:
    D.ReturnFrame();
    Exit;
  B1172:
    PC := 1173;
    D.Enter(1,D.Frame^);
    Exit;
  B1173:
    D.Finished^ := True;
    Exit;
  B1176:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1177, B1182, B1183, B1194, B1198;
  var v1, v2: LongInt;
  begin
    case PC of
      1177: goto B1177;
      1182: goto B1182;
      1183: goto B1183;
      1194: goto B1194;
      1198: goto B1198;
    else D.Trap('invalid continuation') end;
  B1177:
    v1 := D.Global(12);
    D.ResultWord(v1);
    PC := 1182;
    D.Invoke(D.Target(6),3);
    Exit;
  B1182:
    PC := 1183;
    D.Enter(1,D.Frame^);
    Exit;
  B1183:
    v1 := D.Pool()+102;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1194;
    D.Invoke(D.Target(2),5);
    Exit;
  B1194:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1198:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1199, B1218, B1224, B1225, B1233, B1246, B1250, B1256, B1258, B1260, B1268, B1274, B1276, B1279, B1284, B1299, B1305, B1307, B1324, B1330, B1332, B1347, B1351, B1360, B1368, B1374, B1380, B1383, B1385, B1387, B1392, B1413, B1417, B1422, B1426, B1434, B1440, B1446, B1451, B1457, B1459, B1461, B1465, B1469, B1471, B1473, B1481, B1493, B1499, B1501, B1509, B1514, B1520, B1522, B1527, B1534, B1540, B1541, B1552, B1556;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1199: goto B1199;
      1218: goto B1218;
      1224: goto B1224;
      1225: goto B1225;
      1233: goto B1233;
      1246: goto B1246;
      1250: goto B1250;
      1256: goto B1256;
      1258: goto B1258;
      1260: goto B1260;
      1268: goto B1268;
      1274: goto B1274;
      1276: goto B1276;
      1279: goto B1279;
      1284: goto B1284;
      1299: goto B1299;
      1305: goto B1305;
      1307: goto B1307;
      1324: goto B1324;
      1330: goto B1330;
      1332: goto B1332;
      1347: goto B1347;
      1351: goto B1351;
      1360: goto B1360;
      1368: goto B1368;
      1374: goto B1374;
      1380: goto B1380;
      1383: goto B1383;
      1385: goto B1385;
      1387: goto B1387;
      1392: goto B1392;
      1413: goto B1413;
      1417: goto B1417;
      1422: goto B1422;
      1426: goto B1426;
      1434: goto B1434;
      1440: goto B1440;
      1446: goto B1446;
      1451: goto B1451;
      1457: goto B1457;
      1459: goto B1459;
      1461: goto B1461;
      1465: goto B1465;
      1469: goto B1469;
      1471: goto B1471;
      1473: goto B1473;
      1481: goto B1481;
      1493: goto B1493;
      1499: goto B1499;
      1501: goto B1501;
      1509: goto B1509;
      1514: goto B1514;
      1520: goto B1520;
      1522: goto B1522;
      1527: goto B1527;
      1534: goto B1534;
      1540: goto B1540;
      1541: goto B1541;
      1552: goto B1552;
      1556: goto B1556;
    else D.Trap('invalid continuation') end;
  B1199:
    D.Reserve(4);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Global(12);
    v3 := D.Pool()+64;
    v4 := D.Pool()+109;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1218;
    D.Invoke(D.Target(6),1);
    Exit;
  B1218:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1224); goto B1224 end;
  B1224:
    D.ReturnFrame();
    Exit;
  B1225:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 1233;
    D.Invoke(D.Target(6),38);
    Exit;
  B1233:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+67;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.ExternalWord(D.Target(6),8);
    v7 := Ord(v6=0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1256); goto B1256 end end else begin D.Step(1246); goto B1246 end;
  B1246:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1260); goto B1260 end else begin D.Step(1250); goto B1250 end;
  B1250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+110;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(1256); goto B1256 end;
  B1256:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1260); goto B1260 end else begin D.Step(1258); goto B1258 end;
  B1258:
    PC := 1260;
    D.Enter(16,D.Frame^);
    Exit;
  B1260:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 1268;
    D.Invoke(D.Target(6),38);
    Exit;
  B1268:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1276); goto B1276 end else begin D.Step(1274); goto B1274 end;
  B1274:
    PC := 1276;
    D.Enter(16,D.Frame^);
    Exit;
  B1276:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1413); goto B1413 end else begin D.Step(1279); goto B1279 end;
  B1279:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 19;
    begin D.Step(1284); goto B1284 end;
  B1284:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>19) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (7 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 1299;
    D.Invoke(D.Target(6),38);
    Exit;
  B1299:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1307); goto B1307 end else begin D.Step(1305); goto B1305 end;
  B1305:
    PC := 1307;
    D.Enter(16,D.Frame^);
    Exit;
  B1307:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>19) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (7 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Check(Int64(v5)+64);
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 1324;
    D.Invoke(D.Target(6),38);
    Exit;
  B1324:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1332); goto B1332 end else begin D.Step(1330); goto B1330 end;
  B1330:
    PC := 1332;
    D.Enter(16,D.Frame^);
    Exit;
  B1332:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>19) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (7 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Pool()+113;
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(1351); goto B1351 end else begin D.Step(1347); goto B1347 end;
  B1347:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(10)] := v2;
    begin D.Step(1351); goto B1351 end;
  B1351:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1284); goto B1284 end else begin D.Step(1360); goto B1360 end;
  B1360:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 1368;
    D.Invoke(D.Target(6),38);
    Exit;
  B1368:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1383); goto B1383 end end else begin D.Step(1374); goto B1374 end;
  B1374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1380;
    D.Invoke(D.Target(5),1);
    Exit;
  B1380:
    v1 := D.Argument();
    v2 := Ord(v1 <> 20);
    D.ResultWord(v2);
    begin D.Step(1383); goto B1383 end;
  B1383:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1387); goto B1387 end else begin D.Step(1385); goto B1385 end;
  B1385:
    PC := 1387;
    D.Enter(16,D.Frame^);
    Exit;
  B1387:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 19;
    begin D.Step(1392); goto B1392 end;
  B1392:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>20) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1392); goto B1392 end else begin D.Step(1413); goto B1413 end;
  B1413:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 1417;
    D.Invoke(D.Target(6),17);
    Exit;
  B1417:
    D.SaveValues();
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 1422;
    D.Invoke(D.Target(6),18);
    Exit;
  B1422:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    if v4=0 then begin D.Step(1473); goto B1473 end else begin D.Step(1426); goto B1426 end;
  B1426:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 1434;
    D.Invoke(D.Target(6),38);
    Exit;
  B1434:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1457); goto B1457 end end else begin D.Step(1440); goto B1440 end;
  B1440:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1446;
    D.Invoke(D.Target(5),1);
    Exit;
  B1446:
    v1 := D.Argument();
    v2 := Ord(v1 > 79);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1457); goto B1457 end end else begin D.Step(1451); goto B1451 end;
  B1451:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+114;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(1457); goto B1457 end;
  B1457:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1461); goto B1461 end else begin D.Step(1459); goto B1459 end;
  B1459:
    PC := 1461;
    D.Enter(16,D.Frame^);
    Exit;
  B1461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1465;
    D.Enter(4,D.Frame^);
    Exit;
  B1465:
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1413); goto B1413 end else begin D.Step(1469); goto B1469 end;
  B1469:
    PC := 1471;
    D.Enter(16,D.Frame^);
    Exit;
  B1471:
    begin D.Step(1413); goto B1413 end;
  B1473:
    v1 := D.Words[D.Global(13)];
    v2 := D.Pool()+115;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1522); goto B1522 end else begin D.Step(1481); goto B1481 end;
  B1481:
    v1 := D.Global(6);
    v2 := D.Words[D.Global(13)];
    v3 := D.Pool()+116;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 1493;
    D.Invoke(D.Target(6),1);
    Exit;
  B1493:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1501); goto B1501 end else begin D.Step(1499); goto B1499 end;
  B1499:
    PC := 1501;
    D.Enter(16,D.Frame^);
    Exit;
  B1501:
    D.Words[D.Global(7)] := 1;
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    PC := 1509;
    D.Invoke(D.Target(6),18);
    Exit;
  B1509:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(0);
    PC := 1514;
    D.Invoke(D.Target(6),16);
    Exit;
  B1514:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1522); goto B1522 end else begin D.Step(1520); goto B1520 end;
  B1520:
    PC := 1522;
    D.Enter(16,D.Frame^);
    Exit;
  B1522:
    v1 := D.Global(12);
    D.ResultWord(v1);
    PC := 1527;
    D.Invoke(D.Target(6),3);
    Exit;
  B1527:
    v1 := D.Pool()+64;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 1534;
    D.Invoke(D.Target(6),7);
    Exit;
  B1534:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1556); goto B1556 end else begin D.Step(1540); goto B1540 end;
  B1540:
    PC := 1541;
    D.Enter(1,D.Frame^);
    Exit;
  B1541:
    v1 := D.Pool()+117;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1552;
    D.Invoke(D.Target(2),5);
    Exit;
  B1552:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1556:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1557, B1564, B1569, B1573, B1598, B1608, B1609, B1612, B1613, B1621, B1630, B1641, B1656, B1663, B1700, B1702, B1711, B1713, B1721, B1727, B1729, B1740, B1745, B1756, B1761, B1772, B1777, B1788, B1793, B1804, B1809, B1820, B1825, B1836, B1841, B1852, B1857, B1868, B1871, B1879, B1904, B1915, B1925, B1935, B1937, B1938, B1941, B1949, B1950, B1953, B1961, B1965, B1970, B1980, B1983, B1991, B1995, B1999, B2000, B2010, B2013, B2019, B2033, B2046, B2059, B2070, B2072, B2094, B2096, B2106, B2109, B2115, B2121, B2132, B2135, B2139, B2143, B2153, B2156, B2168, B2173, B2179, B2185, B2187, B2201, B2203, B2208, B2233, B2244, B2250, B2253, B2254, B2255, B2261, B2263, B2275;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1557: goto B1557;
      1564: goto B1564;
      1569: goto B1569;
      1573: goto B1573;
      1598: goto B1598;
      1608: goto B1608;
      1609: goto B1609;
      1612: goto B1612;
      1613: goto B1613;
      1621: goto B1621;
      1630: goto B1630;
      1641: goto B1641;
      1656: goto B1656;
      1663: goto B1663;
      1700: goto B1700;
      1702: goto B1702;
      1711: goto B1711;
      1713: goto B1713;
      1721: goto B1721;
      1727: goto B1727;
      1729: goto B1729;
      1740: goto B1740;
      1745: goto B1745;
      1756: goto B1756;
      1761: goto B1761;
      1772: goto B1772;
      1777: goto B1777;
      1788: goto B1788;
      1793: goto B1793;
      1804: goto B1804;
      1809: goto B1809;
      1820: goto B1820;
      1825: goto B1825;
      1836: goto B1836;
      1841: goto B1841;
      1852: goto B1852;
      1857: goto B1857;
      1868: goto B1868;
      1871: goto B1871;
      1879: goto B1879;
      1904: goto B1904;
      1915: goto B1915;
      1925: goto B1925;
      1935: goto B1935;
      1937: goto B1937;
      1938: goto B1938;
      1941: goto B1941;
      1949: goto B1949;
      1950: goto B1950;
      1953: goto B1953;
      1961: goto B1961;
      1965: goto B1965;
      1970: goto B1970;
      1980: goto B1980;
      1983: goto B1983;
      1991: goto B1991;
      1995: goto B1995;
      1999: goto B1999;
      2000: goto B2000;
      2010: goto B2010;
      2013: goto B2013;
      2019: goto B2019;
      2033: goto B2033;
      2046: goto B2046;
      2059: goto B2059;
      2070: goto B2070;
      2072: goto B2072;
      2094: goto B2094;
      2096: goto B2096;
      2106: goto B2106;
      2109: goto B2109;
      2115: goto B2115;
      2121: goto B2121;
      2132: goto B2132;
      2135: goto B2135;
      2139: goto B2139;
      2143: goto B2143;
      2153: goto B2153;
      2156: goto B2156;
      2168: goto B2168;
      2173: goto B2173;
      2179: goto B2179;
      2185: goto B2185;
      2187: goto B2187;
      2201: goto B2201;
      2203: goto B2203;
      2208: goto B2208;
      2233: goto B2233;
      2244: goto B2244;
      2250: goto B2250;
      2253: goto B2253;
      2254: goto B2254;
      2255: goto B2255;
      2261: goto B2261;
      2263: goto B2263;
      2275: goto B2275;
    else D.Trap('invalid continuation') end;
  B1557:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1564); goto B1564 end;
  B1564:
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 1569;
    D.Invoke(D.Target(2),8);
    Exit;
  B1569:
    D.ResultWord(0);
    PC := 1573;
    D.Invoke(D.Target(2),13);
    Exit;
  B1573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+123;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Pool()+124;
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(3)];
    v8 := -(1);
    D.ResultWord(v6);
    D.ResultWord(255);
    D.ResultWord(v7);
    D.ResultWord(2147483520);
    D.ResultWord(v8);
    PC := 1598;
    D.Invoke(D.Target(4),1);
    Exit;
  B1598:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+126;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1612); goto B1612 end else begin D.Step(1608); goto B1608 end;
  B1608:
    PC := 1609;
    D.Enter(1,D.Frame^);
    Exit;
  B1609:
    D.Finished^ := True;
    Exit;
  B1612:
    PC := 1613;
    D.Enter(9,D.Frame^);
    Exit;
  B1613:
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1621;
    D.Invoke(D.Target(5),1);
    Exit;
  B1621:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+127;
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1713); goto B1713 end else begin D.Step(1630); goto B1630 end;
  B1630:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1564); goto B1564 end else begin D.Step(1641); goto B1641 end;
  B1641:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>19) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (7 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Pool()+128;
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(1702); goto B1702 end else begin D.Step(1656); goto B1656 end;
  B1656:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1663;
    D.Invoke(D.Target(2),8);
    Exit;
  B1663:
    v1 := D.Pool()+129;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>20) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Store(v5);
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v7<0) or (v7>19) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (7 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    D.Store(v9);
    v10 := D.Words[D.Global(8)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    if (v11<0) or (v11>19) then D.Trap('range');
    v12 := LongInt(Cardinal(v11) shl (7 and 31));
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Check(Int64(v13)+64);
    D.Store(v14);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1700;
    D.Invoke(D.Target(2),5);
    Exit;
  B1700:
    D.Release(3);
    begin D.Step(1702); goto B1702 end;
  B1702:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1641); goto B1641 end else begin D.Step(1711); goto B1711 end;
  B1711:
    begin D.Step(1564); goto B1564 end;
  B1713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+132;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1727); goto B1727 end end else begin D.Step(1721); goto B1721 end;
  B1721:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+133;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(1727); goto B1727 end;
  B1727:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1871); goto B1871 end else begin D.Step(1729); goto B1729 end;
  B1729:
    v1 := D.Pool()+134;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1740;
    D.Invoke(D.Target(2),5);
    Exit;
  B1740:
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 1745;
    D.Invoke(D.Target(2),8);
    Exit;
  B1745:
    v1 := D.Pool()+144;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(50);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1756;
    D.Invoke(D.Target(2),5);
    Exit;
  B1756:
    D.ResultWord(5);
    D.ResultWord(0);
    PC := 1761;
    D.Invoke(D.Target(2),8);
    Exit;
  B1761:
    v1 := D.Pool()+157;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1772;
    D.Invoke(D.Target(2),5);
    Exit;
  B1772:
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 1777;
    D.Invoke(D.Target(2),8);
    Exit;
  B1777:
    v1 := D.Pool()+168;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1788;
    D.Invoke(D.Target(2),5);
    Exit;
  B1788:
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 1793;
    D.Invoke(D.Target(2),8);
    Exit;
  B1793:
    v1 := D.Pool()+178;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(41);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1804;
    D.Invoke(D.Target(2),5);
    Exit;
  B1804:
    D.ResultWord(8);
    D.ResultWord(0);
    PC := 1809;
    D.Invoke(D.Target(2),8);
    Exit;
  B1809:
    v1 := D.Pool()+189;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(41);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1820;
    D.Invoke(D.Target(2),5);
    Exit;
  B1820:
    D.ResultWord(9);
    D.ResultWord(0);
    PC := 1825;
    D.Invoke(D.Target(2),8);
    Exit;
  B1825:
    v1 := D.Pool()+200;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(46);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1836;
    D.Invoke(D.Target(2),5);
    Exit;
  B1836:
    D.ResultWord(10);
    D.ResultWord(0);
    PC := 1841;
    D.Invoke(D.Target(2),8);
    Exit;
  B1841:
    v1 := D.Pool()+212;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(46);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1852;
    D.Invoke(D.Target(2),5);
    Exit;
  B1852:
    D.ResultWord(11);
    D.ResultWord(0);
    PC := 1857;
    D.Invoke(D.Target(2),8);
    Exit;
  B1857:
    v1 := D.Pool()+224;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(40);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1868;
    D.Invoke(D.Target(2),5);
    Exit;
  B1868:
    begin D.Step(1564); goto B1564 end;
  B1871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+235;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1941); goto B1941 end else begin D.Step(1879); goto B1879 end;
  B1879:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+236;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Pool()+237;
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 7;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(3)];
    v8 := -(1);
    D.ResultWord(v6);
    D.ResultWord(255);
    D.ResultWord(v7);
    D.ResultWord(2147483520);
    D.ResultWord(v8);
    PC := 1904;
    D.Invoke(D.Target(4),1);
    Exit;
  B1904:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+239;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1937); goto B1937 end else begin D.Step(1915); goto B1915 end;
  B1915:
    v1 := D.Pool()+240;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1925;
    D.Invoke(D.Target(2),5);
    Exit;
  B1925:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+241;
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1935;
    D.Invoke(D.Target(9),3);
    Exit;
  B1935:
    begin D.Step(1879); goto B1879 end;
  B1937:
    PC := 1938;
    D.Enter(9,D.Frame^);
    Exit;
  B1938:
    begin D.Step(1564); goto B1564 end;
  B1941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+242;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1953); goto B1953 end else begin D.Step(1949); goto B1949 end;
  B1949:
    PC := 1950;
    D.Enter(14,D.Frame^);
    Exit;
  B1950:
    begin D.Step(1564); goto B1564 end;
  B1953:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+243;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1983); goto B1983 end else begin D.Step(1961); goto B1961 end;
  B1961:
    v1 := D.Token(0,11);
    D.ResultWord(v1);
    PC := 1965;
    D.Enter(7,D.Frame^);
    Exit;
  B1965:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1564); goto B1564 end else begin D.Step(1970); goto B1970 end;
  B1970:
    v1 := D.Pool()+244;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1980;
    D.Invoke(D.Target(2),5);
    Exit;
  B1980:
    begin D.Step(1564); goto B1564 end;
  B1983:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+248;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2013); goto B2013 end else begin D.Step(1991); goto B1991 end;
  B1991:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1995;
    D.Enter(5,D.Frame^);
    Exit;
  B1995:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2000); goto B2000 end else begin D.Step(1999); goto B1999 end;
  B1999:
    D.ReturnFrame();
    Exit;
  B2000:
    v1 := D.Pool()+249;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2010;
    D.Invoke(D.Target(2),5);
    Exit;
  B2010:
    begin D.Step(1564); goto B1564 end;
  B2013:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 2);
    if v2=0 then begin PC := 2314; Exit end else begin D.Step(2019); goto B2019 end;
  B2019:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 47);
    if v5=0 then begin PC := 2314; Exit end else begin D.Step(2033); goto B2033 end;
  B2033:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 101);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2070); goto B2070 end end else begin D.Step(2046); goto B2046 end;
  B2046:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 100);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2070); goto B2070 end end else begin D.Step(2059); goto B2059 end;
  B2059:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 98);
    D.ResultWord(v5);
    begin D.Step(2070); goto B2070 end;
  B2070:
    v1 := D.Argument();
    if v1=0 then begin PC := 2314; Exit end else begin D.Step(2072); goto B2072 end;
  B2072:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) - (2));
    if (v7<0) or (v7>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v5,v7)] := Byte(0);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(255);
    PC := 2094;
    D.Enter(8,D.Frame^);
    Exit;
  B2094:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2109); goto B2109 end else begin D.Step(2096); goto B2096 end;
  B2096:
    v1 := D.Pool()+253;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2106;
    D.Invoke(D.Target(2),5);
    Exit;
  B2106:
    begin D.Step(1564); goto B1564 end;
  B2109:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 98);
    if v2=0 then begin D.Step(2173); goto B2173 end else begin D.Step(2115); goto B2115 end;
  B2115:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 81);
    if v2=0 then begin D.Step(2135); goto B2135 end else begin D.Step(2121); goto B2121 end;
  B2121:
    v1 := D.Pool()+257;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2132;
    D.Invoke(D.Target(2),5);
    Exit;
  B2132:
    begin D.Step(1564); goto B1564 end;
  B2135:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 2139;
    D.Enter(4,D.Frame^);
    Exit;
  B2139:
    v1 := D.Argument();
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2156); goto B2156 end else begin D.Step(2143); goto B2143 end;
  B2143:
    v1 := D.Pool()+263;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2153;
    D.Invoke(D.Target(2),5);
    Exit;
  B2153:
    begin D.Step(1564); goto B1564 end;
  B2156:
    v1 := D.Pool()+267;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2168;
    D.Invoke(D.Target(2),5);
    Exit;
  B2168:
    D.Release(1);
    begin D.Step(1564); goto B1564 end;
  B2173:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 101);
    if v2=0 then begin D.Step(2255); goto B2255 end else begin D.Step(2179); goto B2179 end;
  B2179:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2185;
    D.Invoke(D.Target(1),5);
    Exit;
  B2185:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2203); goto B2203 end else begin D.Step(2187); goto B2187 end;
  B2187:
    v1 := D.Pool()+270;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2201;
    D.Invoke(D.Target(2),5);
    Exit;
  B2201:
    D.Release(2);
    begin D.Step(2203); goto B2203 end;
  B2203:
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 2208;
    D.Invoke(D.Target(2),8);
    Exit;
  B2208:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+272;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Pool()+273;
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 13;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Global(3)];
    v8 := -(1);
    D.ResultWord(v6);
    D.ResultWord(255);
    D.ResultWord(v7);
    D.ResultWord(2147483520);
    D.ResultWord(v8);
    PC := 2233;
    D.Invoke(D.Target(4),1);
    Exit;
  B2233:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+277;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1564); goto B1564 end else begin D.Step(2244); goto B2244 end;
  B2244:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2250;
    D.Invoke(D.Target(1),6);
    Exit;
  B2250:
    PC := 2253;
    D.Invoke(D.Target(1),9);
    Exit;
  B2253:
    PC := 2254;
    D.Enter(9,D.Frame^);
    Exit;
  B2254:
    D.ReturnFrame();
    Exit;
  B2255:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2261;
    D.Invoke(D.Target(1),5);
    Exit;
  B2261:
    v1 := D.Argument();
    if v1=0 then begin PC := 2310; Exit end else begin D.Step(2263); goto B2263 end;
  B2263:
    v1 := D.Pool()+278;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2275;
    D.Invoke(D.Target(2),5);
    Exit;
  B2275:
    D.Release(1);
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 2282;
    D.Invoke(D.Target(3),1);
    Exit;
  end;
  procedure Routine17_1;
  label B2282, B2289, B2294, B2297, B2307, B2310, B2311, B2314, B2320;
  var v1, v2: LongInt;
  begin
    case PC of
      2282: goto B2282;
      2289: goto B2289;
      2294: goto B2294;
      2297: goto B2297;
      2307: goto B2307;
      2310: goto B2310;
      2311: goto B2311;
      2314: goto B2314;
      2320: goto B2320;
    else D.Trap('invalid continuation') end;
  B2282:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 121);
    if v2=0 then begin PC := 1564; Exit end else begin D.Step(2289); goto B2289 end;
  B2289:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2294;
    D.Invoke(D.Target(1),7);
    Exit;
  B2294:
    PC := 2297;
    D.Invoke(D.Target(1),9);
    Exit;
  B2297:
    v1 := D.Pool()+282;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2307;
    D.Invoke(D.Target(2),5);
    Exit;
  B2307:
    begin PC := 1564; Exit end;
  B2310:
    PC := 2311;
    D.Enter(12,D.Frame^);
    Exit;
  B2311:
    begin PC := 1564; Exit end;
  B2314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin PC := 1564; Exit end else begin D.Step(2320); goto B2320 end;
  B2320:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2321, B2328, B2330, B2338, B2342, B2343, B2344, B2352, B2354, B2359, B2361, B2362, B2363;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2321: goto B2321;
      2328: goto B2328;
      2330: goto B2330;
      2338: goto B2338;
      2342: goto B2342;
      2343: goto B2343;
      2344: goto B2344;
      2352: goto B2352;
      2354: goto B2354;
      2359: goto B2359;
      2361: goto B2361;
      2362: goto B2362;
      2363: goto B2363;
    else D.Trap('invalid continuation') end;
  B2321:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2328;
    D.Enter(8,D.Frame^);
    Exit;
  B2328:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2344); goto B2344 end else begin D.Step(2330); goto B2330 end;
  B2330:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Token(0,10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2338;
    D.Invoke(D.Target(1),4);
    Exit;
  B2338:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2363); goto B2363 end else begin D.Step(2342); goto B2342 end;
  B2342:
    PC := 2343;
    D.Enter(12,D.Frame^);
    Exit;
  B2343:
    D.ReturnFrame();
    Exit;
  B2344:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v2)+64);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2352;
    D.Invoke(D.Target(1),5);
    Exit;
  B2352:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2362); goto B2362 end else begin D.Step(2354); goto B2354 end;
  B2354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+64);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2359;
    D.Enter(10,D.Frame^);
    Exit;
  B2359:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2363); goto B2363 end else begin D.Step(2361); goto B2361 end;
  B2361:
    D.ReturnFrame();
    Exit;
  B2362:
    PC := 2363;
    D.Enter(12,D.Frame^);
    Exit;
  B2363:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2364, B2370, B2373, B2378, B2381;
  var v1, v2: LongInt;
  begin
    case PC of
      2364: goto B2364;
      2370: goto B2370;
      2373: goto B2373;
      2378: goto B2378;
      2381: goto B2381;
    else D.Trap('invalid continuation') end;
  B2364:
    D.Reserve(1);
    v1 := D.Reserve(128);
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2370); goto B2370 end;
  B2370:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2373;
    D.Enter(17,D.Frame^);
    Exit;
  B2373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(2370); goto B2370 end else begin D.Step(2378); goto B2378 end;
  B2378:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2381;
    D.Enter(18,D.Frame^);
    Exit;
  B2381:
    begin D.Step(2370); goto B2370 end;
  end;
  procedure Routine0;
  label B2383, B2404, B2407, B2417, B2421, B2438, B2439, B2441, B2493, B2501, B2506, B2517, B2521, B2527, B2528, B2530;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2383: goto B2383;
      2404: goto B2404;
      2407: goto B2407;
      2417: goto B2417;
      2421: goto B2421;
      2438: goto B2438;
      2439: goto B2439;
      2441: goto B2441;
      2493: goto B2493;
      2501: goto B2501;
      2506: goto B2506;
      2517: goto B2517;
      2521: goto B2521;
      2527: goto B2527;
      2528: goto B2528;
      2530: goto B2530;
    else D.Trap('invalid continuation') end;
  B2383:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    v1 := D.Global(2);
    v2 := D.Pool()+284;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2404;
    D.Invoke(D.Target(1),1);
    Exit;
  B2404:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2421); goto B2421 end else begin D.Step(2407); goto B2407 end;
  B2407:
    v1 := D.Pool()+285;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2417;
    D.Invoke(D.Target(2),5);
    Exit;
  B2417:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2421:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(7)] := 0;
    v1 := D.Words[D.Global(13)];
    v2 := D.Pool()+289;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.ExternalWord(D.Target(7),3);
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(2441); goto B2441 end else begin D.Step(2438); goto B2438 end;
  B2438:
    PC := 2439;
    D.Enter(15,D.Frame^);
    Exit;
  B2439:
    begin D.Step(2521); goto B2521 end;
  B2441:
    v1 := D.Words[D.Global(13)];
    v2 := D.ExternalWord(D.Target(7),2);
    v3 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := LongInt(Int64(v7) + (4));
    v9 := SarLongInt(v8,2 and 31);
    D.ForwardWords(v1,v6,v9);
    D.Words[D.Global(7)] := 1;
    v10 := D.Global(6);
    D.Store(v10);
    v11 := D.ExternalWord(D.Target(7),2);
    v12 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v12) then D.Trap('range');
    v13 := LongInt(Int64(0) + (0));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v14)+1)];
    v17 := D.Pool()+290;
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 2493;
    D.Invoke(D.Target(6),2);
    Exit;
  B2493:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2521); goto B2521 end else begin D.Step(2501); goto B2501 end;
  B2501:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 2506;
    D.Invoke(D.Target(1),3);
    Exit;
  B2506:
    v1 := D.Pool()+291;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2517;
    D.Invoke(D.Target(2),5);
    Exit;
  B2517:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2521:
    v1 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2527;
    D.Invoke(D.Target(4),3);
    Exit;
  B2527:
    PC := 2528;
    D.Enter(9,D.Frame^);
    Exit;
  B2528:
    PC := 2530;
    D.Enter(19,D.Frame^);
    Exit;
  B2530:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    80..105: Routine1;
    106..141: Routine2;
    148..204: Routine3;
    206..331: Routine4;
    333..415: Routine5;
    417..452: Routine6;
    453..457: Routine7;
    459..504: Routine8;
    506..546: Routine9;
    549..887: Routine10;
    892..928: Routine11;
    929..940: Routine12;
    941..975: Routine13;
    978..1176: Routine14;
    1177..1198: Routine16;
    1199..1556: Routine15;
    1557..2275: Routine17;
    2282..2320: Routine17_1;
    2321..2363: Routine18;
    2364..2381: Routine19;
    2383..2530: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

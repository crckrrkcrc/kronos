unit ExAot223_mcScan;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/mcScan.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init223(var Image: TCodeModule);
procedure Run223(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init223(var Image: TCodeModule);
  const DataBytes: array[0..2015] of Byte = (
    109,99,83,99,97,110,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,
    1,1,0,0,0,0,0,1,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
    1,1,1,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
    1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
    1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,
    1,1,1,1,1,1,1,0,37,100,0,0,36,42,42,42,42,42,42,36,0,0,0,0,116,111,111,32,109,97,110,121,
    32,105,100,101,110,116,105,102,105,101,114,115,0,0,0,0,36,73,68,69,78,84,36,0,60,61,0,0,62,61,0,0,
    60,60,0,0,62,62,0,0,46,46,0,0,58,61,0,0,117,110,107,110,111,119,110,32,115,121,109,98,111,108,32,35,
    37,100,0,0,233,6,0,0,249,7,0,0,249,7,0,0,249,7,0,0,249,7,0,0,246,6,0,0,255,6,0,0,
    8,7,0,0,17,7,0,0,26,7,0,0,39,7,0,0,52,7,0,0,61,7,0,0,70,7,0,0,79,7,0,0,
    88,7,0,0,101,7,0,0,123,7,0,0,114,7,0,0,132,7,0,0,141,7,0,0,150,7,0,0,159,7,0,0,
    168,7,0,0,177,7,0,0,186,7,0,0,195,7,0,0,204,7,0,0,213,7,0,0,235,7,0,0,222,7,0,0,
    0,0,0,0,154,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,
    158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,
    158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,
    158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,144,9,0,0,
    158,9,0,0,160,9,0,0,37,9,0,0,79,8,0,0,148,8,0,0,158,9,0,0,158,9,0,0,119,8,0,0,
    79,8,0,0,20,9,0,0,139,8,0,0,86,8,0,0,82,8,0,0,134,8,0,0,152,8,0,0,189,8,0,0,
    90,8,0,0,76,8,0,0,76,8,0,0,76,8,0,0,76,8,0,0,76,8,0,0,76,8,0,0,76,8,0,0,
    76,8,0,0,76,8,0,0,76,8,0,0,171,8,0,0,129,8,0,0,236,8,0,0,144,8,0,0,207,8,0,0,
    37,9,0,0,158,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,
    37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,
    37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,
    37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,94,8,0,0,158,9,0,0,99,8,0,0,114,8,0,0,
    37,9,0,0,158,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,
    37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,
    37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,
    37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,104,8,0,0,124,8,0,0,109,8,0,0,158,9,0,0,
    158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,
    158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,
    158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,
    158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,
    158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,
    158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,
    158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,
    158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,158,9,0,0,
    158,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,
    37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,
    37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,
    37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,158,9,0,0,
    158,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,
    37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,
    37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,
    37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,37,9,0,0,66,89,0,0,
    73,70,0,0,68,79,0,0,79,70,0,0,73,78,0,0,84,79,0,0,79,82,0,0,67,79,68,69,0,0,0,0,
    70,79,82,0,68,73,86,0,69,78,68,0,77,79,68,0,78,79,84,0,83,69,84,0,86,65,82,0,67,65,83,69,
    0,0,0,0,69,76,83,69,0,0,0,0,69,88,73,84,0,0,0,0,70,82,79,77,0,0,0,0,76,79,79,80,
    0,0,0,0,84,72,69,78,0,0,0,0,84,89,80,69,0,0,0,0,87,73,84,72,0,0,0,0,65,82,82,65,
    89,0,0,0,66,69,71,73,78,0,0,0,67,79,78,83,84,0,0,0,69,76,83,73,70,0,0,0,85,78,84,73,
    76,0,0,0,87,72,73,76,69,0,0,0,69,88,80,79,82,84,0,0,73,77,80,79,82,84,0,0,77,79,68,85,
    76,69,0,0,82,69,67,79,82,68,0,0,82,69,80,69,65,84,0,0,80,79,73,78,84,69,82,0,82,69,84,85,
    82,78,0,0,80,82,79,67,69,68,85,82,69,0,0,0,70,79,82,87,65,82,68,0,81,85,65,76,73,70,73,69,
    68,0,0,0,68,69,70,73,78,73,84,73,79,78,0,0,65,78,68,0,83,69,81,0,86,65,76,0,73,77,80,76,
    69,77,69,78,84,65,84,73,79,78,0,0,68,89,78,65,82,82,0,0,82,69,77,0,80,65,67,75,69,68,0,0,
    42,49,0,0,42,50,0,0,37,115,32,37,115,0,0,0,32,45,45,32,34,37,115,34,0,0,0,0,0,0,0,0,
    0,0,0,0,32,37,115,0,92,13,0,0,64,6,0,0,55,5,0,0,43,8,0,0,21,8,0,0,105,12,0,0,
    141,12,0,0,122,12,0,0,202,12,0,0,215,12,0,0,235,12,0,0,154,6,0,0,243,12,0,0,39,13,0,0,
    128,0,0,0,196,0,0,0,221,0,0,0,252,0,0,0,29,2,0,0,70,3,0,0,254,3,0,0,103,4,0,0,
    146,5,0,0,121,6,0,0,164,9,0,0,177,9,0,0,64,11,0,0,152,11,0,0,179,11,0,0,180,11,0,0,
    6,12,0,0,53,12,0,0,32,0,0,0,64,0,0,0,29,0,0,0,78,0,0,0,7,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'mcScan'; Path := Name+'.pas';
    Pool := 466; Procs := 32; Code := Procs;
    Multi := 3; Extra := 206;
    Globals := 42; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 227;
    Imports[1].Target := 226;
    Imports[2].Target := 35;
    Imports[3].Target := 234;
    Imports[4].Target := 231;
  end end;

procedure Run223(var PC: Integer; const D: TDirectContext);
  procedure Routine14;
  label B128, B131, B136, B140, B149, B154, B160, B173, B178, B195;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      128: goto B128;
      131: goto B131;
      136: goto B136;
      140: goto B140;
      149: goto B149;
      154: goto B154;
      160: goto B160;
      173: goto B173;
      178: goto B178;
      195: goto B195;
    else D.Trap('invalid continuation') end;
  B128:
    D.Words[D.Global(20)] := 0;
    begin D.Step(131); goto B131 end;
  B131:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Global(15)];
    D.ResultWord(v3);
    PC := 136;
    D.IndirectCall();
    Exit;
  B136:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(149); goto B149 end else begin D.Step(140); goto B140 end;
  B140:
    v1 := D.Global(18);
    v2 := D.Words[D.Global(15)];
    v3 := LongInt(Int64(v2) + (4));
    D.ForwardWords(v1,v3,2);
    begin D.Step(154); goto B154 end;
  B149:
    D.Words[D.Global(16)] := 30;
    D.ReturnFrame();
    Exit;
  B154:
    v1 := D.Global(23);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Global(22)] := 0;
    begin D.Step(160); goto B160 end;
  B160:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(19)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(178); goto B178 end else begin D.Step(173); goto B173 end;
  B173:
    v1 := D.Global(22);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(160); goto B160 end;
  B178:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(19)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Global(16)] := v4;
    v5 := D.Global(22);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(16)];
    if v6=0 then begin D.Step(131); goto B131 end else begin D.Step(195); goto B195 end;
  B195:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B196, B207, B220;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      196: goto B196;
      207: goto B207;
      220: goto B220;
    else D.Trap('invalid continuation') end;
  B196:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Global(16)];
    v3 := Ord(v2 <> 30);
    if v3=0 then begin D.Step(220); goto B220 end else begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(19)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Global(16)] := v4;
    v5 := D.Global(22);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(220); goto B220 end;
  B220:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B221, B232, B245, B250, B251;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      221: goto B221;
      232: goto B232;
      245: goto B245;
      250: goto B250;
      251: goto B251;
    else D.Trap('invalid continuation') end;
  B221:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Global(16)];
    v3 := Ord(v2 <> 30);
    if v3=0 then begin D.Step(245); goto B245 end else begin D.Step(232); goto B232 end;
  B232:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(19)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Global(16)] := v4;
    v5 := D.Global(22);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(245); goto B245 end;
  B245:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(251); goto B251 end else begin D.Step(250); goto B250 end;
  B250:
    PC := 251;
    D.Enter(14,D.Frame^);
    Exit;
  B251:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B252, B257, B271, B274, B275, B291, B307, B323, B339, B341, B352, B366, B386, B402, B418, B421, B423, B433, B434, B443, B447, B449, B456, B457, B459, B470, B476, B486, B487, B489, B494, B499, B513, B517, B531, B533, B538;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      252: goto B252;
      257: goto B257;
      271: goto B271;
      274: goto B274;
      275: goto B275;
      291: goto B291;
      307: goto B307;
      323: goto B323;
      339: goto B339;
      341: goto B341;
      352: goto B352;
      366: goto B366;
      386: goto B386;
      402: goto B402;
      418: goto B418;
      421: goto B421;
      423: goto B423;
      433: goto B433;
      434: goto B434;
      443: goto B443;
      447: goto B447;
      449: goto B449;
      456: goto B456;
      457: goto B457;
      459: goto B459;
      470: goto B470;
      476: goto B476;
      486: goto B486;
      487: goto B487;
      489: goto B489;
      494: goto B494;
      499: goto B499;
      513: goto B513;
      517: goto B517;
      531: goto B531;
      533: goto B533;
      538: goto B538;
    else D.Trap('invalid continuation') end;
  B252:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(23)];
    D.ResultWord(v2);
    begin D.Step(257); goto B257 end;
  B257:
    v1 := D.Argument();
    v2 := LongInt(Cardinal(v1) shl (16 and 31));
    v3 := D.Words[D.Global(22)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Global(17)];
    v6 := Ord(v5 <> 46);
    if v6=0 then begin D.Step(274); goto B274 end else begin D.Step(271); goto B271 end;
  B271:
    D.Trap('TRAP 72');
    Exit;
  B274:
    PC := 275;
    D.Enter(15,D.Frame^);
    Exit;
  B275:
    D.Words[D.Global(2)] := 2;
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v1);
    v2 := D.Global(6);
    v3 := D.ExternalWord(D.Target(5),7);
    D.Store(v3);
    D.ResultWord(65);
    D.ResultWord(14);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 291;
    D.IndirectCall();
    Exit;
  B291:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.ExternalWord(D.Target(5),7);
    D.Store(v4);
    D.ResultWord(65);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 307;
    D.IndirectCall();
    Exit;
  B307:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+6);
    v3 := D.ExternalWord(D.Target(5),7);
    D.Store(v3);
    D.ResultWord(65);
    D.ResultWord(14);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 323;
    D.IndirectCall();
    Exit;
  B323:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+7);
    v3 := D.ExternalWord(D.Target(5),7);
    D.Store(v3);
    D.ResultWord(65);
    D.ResultWord(14);
    D.ResultWord(10);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 339;
    D.IndirectCall();
    Exit;
  B339:
    D.Release(1);
    begin D.Step(341); goto B341 end;
  B341:
    v1 := D.Words[D.Global(17)];
    v2 := LongInt(Int64(v1) - (48));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1023) shr (v2 and 31)));
    if v3=0 then begin D.Step(423); goto B423 end else begin D.Step(352); goto B352 end;
  B352:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.ExternalWord(D.Target(5),7);
    D.Store(v5);
    D.ResultWord(55);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 366;
    D.IndirectCall();
    Exit;
  B366:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v1);
    v2 := D.Words[D.Global(17)];
    v3 := LongInt(Int64(v2) - (48));
    v4 := D.Check(D.Frame^+8);
    v5 := D.ExternalWord(D.Target(5),7);
    D.Store(v5);
    D.ResultWord(65);
    D.ResultWord(14);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 386;
    D.IndirectCall();
    Exit;
  B386:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(D.Frame^+8);
    v5 := D.ExternalWord(D.Target(5),7);
    D.Store(v5);
    D.ResultWord(54);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 402;
    D.IndirectCall();
    Exit;
  B402:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+5);
    v5 := D.ExternalWord(D.Target(5),7);
    D.Store(v5);
    D.ResultWord(52);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 418;
    D.IndirectCall();
    Exit;
  B418:
    D.Release(1);
    PC := 421;
    D.Enter(15,D.Frame^);
    Exit;
  B421:
    begin D.Step(341); goto B341 end;
  B423:
    v1 := D.Words[D.Global(17)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 69);
    if v3=0 then begin D.Step(538); goto B538 end else begin D.Step(433); goto B433 end;
  B433:
    PC := 434;
    D.Enter(15,D.Frame^);
    Exit;
  B434:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(449); goto B449 end else begin D.Step(443); goto B443 end;
  B443:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    PC := 447;
    D.Enter(15,D.Frame^);
    Exit;
  B447:
    begin D.Step(457); goto B457 end;
  B449:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(457); goto B457 end else begin D.Step(456); goto B456 end;
  B456:
    PC := 457;
    D.Enter(15,D.Frame^);
    Exit;
  B457:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Global(17)];
    v2 := LongInt(Int64(v1) - (48));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1023) shr (v2 and 31)));
    if v3=0 then begin D.Step(489); goto B489 end else begin D.Step(470); goto B470 end;
  B470:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(486); goto B486 end else begin D.Step(476); goto B476 end;
  B476:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Global(17)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (48));
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(486); goto B486 end;
  B486:
    PC := 487;
    D.Enter(15,D.Frame^);
    Exit;
  B487:
    begin D.Step(459); goto B459 end;
  B489:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(538); goto B538 end else begin D.Step(494); goto B494 end;
  B494:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(517); goto B517 end else begin D.Step(499); goto B499 end;
  B499:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+5);
    v5 := D.ExternalWord(D.Target(5),7);
    D.Store(v5);
    D.ResultWord(54);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 513;
    D.IndirectCall();
    Exit;
  B513:
    D.Release(1);
    begin D.Step(533); goto B533 end;
  B517:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+5);
    v5 := D.ExternalWord(D.Target(5),7);
    D.Store(v5);
    D.ResultWord(55);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 531;
    D.IndirectCall();
    Exit;
  B531:
    D.Release(1);
    begin D.Step(533); goto B533 end;
  B533:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(489); goto B489 end;
  B538:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B541, B557, B576, B580, B587, B593, B605, B609, B618, B619, B622, B631, B635, B639, B648, B654, B658, B660, B677, B686, B690, B692, B696, B704, B707, B719, B723, B729, B732, B741, B745, B751, B760, B763, B770, B773, B774, B780, B781, B784, B787, B789, B790, B796, B800, B802, B803, B806, B810, B812, B818, B821, B824, B827, B830, B832, B835, B837;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      541: goto B541;
      557: goto B557;
      576: goto B576;
      580: goto B580;
      587: goto B587;
      593: goto B593;
      605: goto B605;
      609: goto B609;
      618: goto B618;
      619: goto B619;
      622: goto B622;
      631: goto B631;
      635: goto B635;
      639: goto B639;
      648: goto B648;
      654: goto B654;
      658: goto B658;
      660: goto B660;
      677: goto B677;
      686: goto B686;
      690: goto B690;
      692: goto B692;
      696: goto B696;
      704: goto B704;
      707: goto B707;
      719: goto B719;
      723: goto B723;
      729: goto B729;
      732: goto B732;
      741: goto B741;
      745: goto B745;
      751: goto B751;
      760: goto B760;
      763: goto B763;
      770: goto B770;
      773: goto B773;
      774: goto B774;
      780: goto B780;
      781: goto B781;
      784: goto B784;
      787: goto B787;
      789: goto B789;
      790: goto B790;
      796: goto B796;
      800: goto B800;
      802: goto B802;
      803: goto B803;
      806: goto B806;
      810: goto B810;
      812: goto B812;
      818: goto B818;
      821: goto B821;
      824: goto B824;
      827: goto B827;
      830: goto B830;
      832: goto B832;
      835: goto B835;
      837: goto B837;
    else D.Trap('invalid continuation') end;
  B541:
    D.Reserve(9);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.Words[D.Check(D.Frame^+10)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 1;
    D.Words[D.Global(2)] := 1;
    begin D.Step(557); goto B557 end;
  B557:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := LongInt(Int64(v1) - (48));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := v3 and not (32);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord((Cardinal(v5)<32) and Odd(Cardinal(255) shr (v5 and 31)));
    if v6=0 then begin D.Step(580); goto B580 end else begin D.Step(576); goto B576 end;
  B576:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(609); goto B609 end;
  B580:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(768) shr (v1 and 31)));
    if v2=0 then begin D.Step(593); goto B593 end else begin D.Step(587); goto B587 end;
  B587:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(609); goto B609 end;
  B593:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) - (55));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(64512) shr (v2 and 31)));
    if v3=0 then begin D.Step(609); goto B609 end else begin D.Step(605); goto B605 end;
  B605:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(609); goto B609 end;
  B609:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(65535) shr (v1 and 31)));
    v3 := Ord(v2=0);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(751); goto B751 end else begin D.Step(618); goto B618 end;
  B618:
    PC := 619;
    D.Enter(15,D.Frame^);
    Exit;
  B619:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(704); goto B704 end else begin D.Step(622); goto B622 end;
  B622:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),3 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := v2 and (7);
    if v3=0 then begin D.Step(635); goto B635 end else begin D.Step(631); goto B631 end;
  B631:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(639); goto B639 end;
  B635:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Words[D.Global(17)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    if v3=0 then begin D.Step(704); goto B704 end else begin D.Step(648); goto B648 end;
  B648:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 66);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(658); goto B658 end end else begin D.Step(654); goto B654 end;
  B654:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 67);
    D.ResultWord(v2);
    begin D.Step(658); goto B658 end;
  B658:
    v1 := D.Argument();
    if v1=0 then begin D.Step(704); goto B704 end else begin D.Step(660); goto B660 end;
  B660:
    v1 := D.Words[D.Global(16)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Global(16)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(1023) shr (v4 and 31)));
    if v5<>0 then begin D.ResultWord(1); begin D.Step(690); goto B690 end end else begin D.Step(677); goto B677 end;
  B677:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) - (65));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(63) shr (v2 and 31)));
    if v3<>0 then begin D.ResultWord(1); begin D.Step(690); goto B690 end end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 72);
    D.ResultWord(v2);
    begin D.Step(690); goto B690 end;
  B690:
    v1 := D.Argument();
    if v1=0 then begin D.Step(696); goto B696 end else begin D.Step(692); goto B692 end;
  B692:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(704); goto B704 end;
  B696:
    v1 := D.Words[D.Global(17)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(751); goto B751 end;
  B704:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(729); goto B729 end else begin D.Step(707); goto B707 end;
  B707:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(2);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := KronosDivide(v5,10,kdDiv);
    v7 := Ord(v1 > v6);
    if v7=0 then begin D.Step(723); goto B723 end else begin D.Step(719); goto B719 end;
  B719:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(729); goto B729 end;
  B723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(729); goto B729 end;
  B729:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(557); goto B557 end else begin D.Step(732); goto B732 end;
  B732:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := v2 and (15);
    if v3=0 then begin D.Step(745); goto B745 end else begin D.Step(741); goto B741 end;
  B741:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(557); goto B557 end;
  B745:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(557); goto B557 end;
  B751:
    D.Words[D.Global(6)] := 1;
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(774); goto B774 end else begin D.Step(760); goto B760 end;
  B760:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(774); goto B774 end else begin D.Step(763); goto B763 end;
  B763:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(774); goto B774 end else begin D.Step(770); goto B770 end;
  B770:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 773;
    D.Enter(17,D.Frame^);
    Exit;
  B773:
    D.ReturnFrame();
    Exit;
  B774:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 72);
    if v2=0 then begin D.Step(790); goto B790 end else begin D.Step(780); goto B780 end;
  B780:
    PC := 781;
    D.Enter(15,D.Frame^);
    Exit;
  B781:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(787); goto B787 end else begin D.Step(784); goto B784 end;
  B784:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(6)] := v1;
    D.ReturnFrame();
    Exit;
  B787:
    D.ResultWord(12);
    PC := 789;
    D.Enter(5,D.Frame^);
    Exit;
  B789:
    D.ReturnFrame();
    Exit;
  B790:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 66);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(800); goto B800 end end else begin D.Step(796); goto B796 end;
  B796:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 67);
    D.ResultWord(v2);
    begin D.Step(800); goto B800 end;
  B800:
    v1 := D.Argument();
    if v1=0 then begin D.Step(821); goto B821 end else begin D.Step(802); goto B802 end;
  B802:
    PC := 803;
    D.Enter(15,D.Frame^);
    Exit;
  B803:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(810); goto B810 end else begin D.Step(806); goto B806 end;
  B806:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(6)] := v1;
    begin D.Step(812); goto B812 end;
  B810:
    D.ResultWord(12);
    PC := 812;
    D.Enter(5,D.Frame^);
    Exit;
  B812:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 67);
    if v2=0 then begin D.Step(837); goto B837 end else begin D.Step(818); goto B818 end;
  B818:
    D.Words[D.Global(2)] := 3;
    D.ReturnFrame();
    Exit;
  B821:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(827); goto B827 end else begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(6)] := v1;
    D.ReturnFrame();
    Exit;
  B827:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(835); goto B835 end else begin D.Step(830); goto B830 end;
  B830:
    D.ResultWord(3);
    PC := 832;
    D.Enter(5,D.Frame^);
    Exit;
  B832:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(6)] := v1;
    D.ReturnFrame();
    Exit;
  B835:
    D.ResultWord(12);
    PC := 837;
    D.Enter(5,D.Frame^);
    Exit;
  B837:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B838, B847, B850, B852, B865, B867, B872, B874, B881, B883, B889, B892, B896, B903, B905, B910, B915, B919, B926, B928, B930, B937, B944, B956, B958, B964, B970, B976, B978, B985, B987, B999, B1006, B1008, B1020, B1021;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      838: goto B838;
      847: goto B847;
      850: goto B850;
      852: goto B852;
      865: goto B865;
      867: goto B867;
      872: goto B872;
      874: goto B874;
      881: goto B881;
      883: goto B883;
      889: goto B889;
      892: goto B892;
      896: goto B896;
      903: goto B903;
      905: goto B905;
      910: goto B910;
      915: goto B915;
      919: goto B919;
      926: goto B926;
      928: goto B928;
      930: goto B930;
      937: goto B937;
      944: goto B944;
      956: goto B956;
      958: goto B958;
      964: goto B964;
      970: goto B970;
      976: goto B976;
      978: goto B978;
      985: goto B985;
      987: goto B987;
      999: goto B999;
      1006: goto B1006;
      1008: goto B1008;
      1020: goto B1020;
      1021: goto B1021;
    else D.Trap('invalid continuation') end;
  B838:
    D.Reserve(2);
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <> 36);
    if v2=0 then begin D.Step(850); goto B850 end else begin D.Step(847); goto B847 end;
  B847:
    D.Trap('TRAP 72');
    Exit;
  B850:
    PC := 852;
    D.Enter(16,D.Frame^);
    Exit;
  B852:
    v1 := D.Words[D.Global(17)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v3 = 60);
    if v4=0 then begin D.Step(874); goto B874 end else begin D.Step(865); goto B865 end;
  B865:
    PC := 867;
    D.Enter(16,D.Frame^);
    Exit;
  B867:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 872;
    D.Invoke(D.Target(4),15);
    Exit;
  B872:
    begin D.Step(852); goto B852 end;
  B874:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 62);
    if v2=0 then begin D.Step(896); goto B896 end else begin D.Step(881); goto B881 end;
  B881:
    PC := 883;
    D.Enter(16,D.Frame^);
    Exit;
  B883:
    v1 := D.Words[D.Global(14)];
    v2 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 889;
    D.Invoke(D.Target(4),16);
    Exit;
  B889:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(852); goto B852 end else begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Global(3)] := v1;
    begin D.Step(852); goto B852 end;
  B896:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 33);
    if v2=0 then begin D.Step(919); goto B919 end else begin D.Step(903); goto B903 end;
  B903:
    PC := 905;
    D.Enter(16,D.Frame^);
    Exit;
  B905:
    v1 := D.Global(14);
    D.ResultWord(v1);
    PC := 910;
    D.Invoke(D.Target(4),14);
    Exit;
  B910:
    v1 := D.Global(14);
    D.ResultWord(v1);
    PC := 915;
    D.Invoke(D.Target(4),12);
    Exit;
  B915:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Global(3)] := v1;
    begin D.Step(852); goto B852 end;
  B919:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(964); goto B964 end else begin D.Step(926); goto B926 end;
  B926:
    PC := 928;
    D.Enter(16,D.Frame^);
    Exit;
  B928:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(930); goto B930 end;
  B930:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(958); goto B958 end else begin D.Step(937); goto B937 end;
  B937:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(958); goto B958 end else begin D.Step(944); goto B944 end;
  B944:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Global(17)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (48));
    D.Words[D.Check(D.Frame^+5)] := v5;
    PC := 956;
    D.Enter(16,D.Frame^);
    Exit;
  B956:
    begin D.Step(930); goto B930 end;
  B958:
    v1 := D.Global(12);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(852); goto B852 end;
  B964:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.Step(1021); goto B1021 end else begin D.Step(970); goto B970 end;
  B970:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 90);
    if v2=0 then begin D.Step(1021); goto B1021 end else begin D.Step(976); goto B976 end;
  B976:
    PC := 978;
    D.Enter(16,D.Frame^);
    Exit;
  B978:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(999); goto B999 end else begin D.Step(985); goto B985 end;
  B985:
    PC := 987;
    D.Enter(16,D.Frame^);
    Exit;
  B987:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (65));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    begin D.Step(852); goto B852 end;
  B999:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(1020); goto B1020 end else begin D.Step(1006); goto B1006 end;
  B1006:
    PC := 1008;
    D.Enter(16,D.Frame^);
    Exit;
  B1008:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (65));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] and not (1 shl v3);
    begin D.Step(852); goto B852 end;
  B1020:
    D.ReturnFrame();
    Exit;
  B1021:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1022, B1037, B1040, B1042, B1049, B1051, B1058, B1062, B1069, B1071, B1078, B1080, B1082, B1089, B1091, B1093, B1100, B1116, B1119, B1122, B1123, B1125;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1022: goto B1022;
      1037: goto B1037;
      1040: goto B1040;
      1042: goto B1042;
      1049: goto B1049;
      1051: goto B1051;
      1058: goto B1058;
      1062: goto B1062;
      1069: goto B1069;
      1071: goto B1071;
      1078: goto B1078;
      1080: goto B1080;
      1082: goto B1082;
      1089: goto B1089;
      1091: goto B1091;
      1093: goto B1093;
      1100: goto B1100;
      1116: goto B1116;
      1119: goto B1119;
      1122: goto B1122;
      1123: goto B1123;
      1125: goto B1125;
    else D.Trap('invalid continuation') end;
  B1022:
    D.Reserve(1);
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(9)];
    D.Words[D.Global(21)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v3 <> 42);
    if v4=0 then begin D.Step(1040); goto B1040 end else begin D.Step(1037); goto B1037 end;
  B1037:
    D.Trap('TRAP 72');
    Exit;
  B1040:
    PC := 1042;
    D.Enter(16,D.Frame^);
    Exit;
  B1042:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(1062); goto B1062 end else begin D.Step(1049); goto B1049 end;
  B1049:
    PC := 1051;
    D.Enter(16,D.Frame^);
    Exit;
  B1051:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 41);
    if v2=0 then begin D.Step(1042); goto B1042 end else begin D.Step(1058); goto B1058 end;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(21)] := v1;
    D.ReturnFrame();
    Exit;
  B1062:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 40);
    if v2=0 then begin D.Step(1082); goto B1082 end else begin D.Step(1069); goto B1069 end;
  B1069:
    PC := 1071;
    D.Enter(16,D.Frame^);
    Exit;
  B1071:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(1042); goto B1042 end else begin D.Step(1078); goto B1078 end;
  B1078:
    PC := 1080;
    D.Enter(20,D.Frame^);
    Exit;
  B1080:
    begin D.Step(1042); goto B1042 end;
  B1082:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 36);
    if v2=0 then begin D.Step(1093); goto B1093 end else begin D.Step(1089); goto B1089 end;
  B1089:
    PC := 1091;
    D.Enter(19,D.Frame^);
    Exit;
  B1091:
    begin D.Step(1042); goto B1042 end;
  B1093:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(1119); goto B1119 end else begin D.Step(1100); goto B1100 end;
  B1100:
    v1 := D.Pool()+66;
    v2 := D.Reserve(1);
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 1116;
    D.Enter(9,D.Frame^);
    Exit;
  B1116:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1119:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(1123); goto B1123 end else begin D.Step(1122); goto B1122 end;
  B1122:
    D.ReturnFrame();
    Exit;
  B1123:
    PC := 1125;
    D.Enter(16,D.Frame^);
    Exit;
  B1125:
    begin D.Step(1042); goto B1042 end;
  end;
  procedure Routine21;
  label B1127, B1131, B1135, B1139, B1145, B1151, B1162, B1163, B1165, B1170, B1176, B1178, B1180, B1185, B1186, B1188, B1195, B1198, B1200, B1202, B1204, B1211, B1218, B1219, B1224, B1226, B1232, B1242, B1247, B1248, B1255, B1258, B1260, B1262, B1264, B1271, B1278, B1290, B1296, B1298, B1300, B1305, B1312, B1318, B1334;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1127: goto B1127;
      1131: goto B1131;
      1135: goto B1135;
      1139: goto B1139;
      1145: goto B1145;
      1151: goto B1151;
      1162: goto B1162;
      1163: goto B1163;
      1165: goto B1165;
      1170: goto B1170;
      1176: goto B1176;
      1178: goto B1178;
      1180: goto B1180;
      1185: goto B1185;
      1186: goto B1186;
      1188: goto B1188;
      1195: goto B1195;
      1198: goto B1198;
      1200: goto B1200;
      1202: goto B1202;
      1204: goto B1204;
      1211: goto B1211;
      1218: goto B1218;
      1219: goto B1219;
      1224: goto B1224;
      1226: goto B1226;
      1232: goto B1232;
      1242: goto B1242;
      1247: goto B1247;
      1248: goto B1248;
      1255: goto B1255;
      1258: goto B1258;
      1260: goto B1260;
      1262: goto B1262;
      1264: goto B1264;
      1271: goto B1271;
      1278: goto B1278;
      1290: goto B1290;
      1296: goto B1296;
      1298: goto B1298;
      1300: goto B1300;
      1305: goto B1305;
      1312: goto B1312;
      1318: goto B1318;
      1334: goto B1334;
    else D.Trap('invalid continuation') end;
  B1127:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(1131); goto B1131 end;
  B1131:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1135;
    D.Enter(15,D.Frame^);
    Exit;
  B1135:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(1165); goto B1165 end else begin D.Step(1139); goto B1139 end;
  B1139:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1165); goto B1165 end else begin D.Step(1145); goto B1145 end;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(1162); goto B1162 end else begin D.Step(1151); goto B1151 end;
  B1151:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(17)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(1162); goto B1162 end;
  B1162:
    PC := 1163;
    D.Enter(15,D.Frame^);
    Exit;
  B1163:
    begin D.Step(1135); goto B1135 end;
  B1165:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1176); goto B1176 end end else begin D.Step(1170); goto B1170 end;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := Ord(v2 >= 255);
    D.ResultWord(v3);
    begin D.Step(1176); goto B1176 end;
  B1176:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1180); goto B1180 end else begin D.Step(1178); goto B1178 end;
  B1178:
    D.ResultWord(4);
    PC := 1180;
    D.Enter(5,D.Frame^);
    Exit;
  B1180:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1186); goto B1186 end else begin D.Step(1185); goto B1185 end;
  B1185:
    PC := 1186;
    D.Enter(14,D.Frame^);
    Exit;
  B1186:
    PC := 1188;
    D.Enter(16,D.Frame^);
    Exit;
  B1188:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 32);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1198); goto B1198 end end else begin D.Step(1195); goto B1195 end;
  B1195:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1198); goto B1198 end;
  B1198:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1204); goto B1204 end else begin D.Step(1200); goto B1200 end;
  B1200:
    PC := 1202;
    D.Enter(16,D.Frame^);
    Exit;
  B1202:
    begin D.Step(1188); goto B1188 end;
  B1204:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(1264); goto B1264 end else begin D.Step(1211); goto B1211 end;
  B1211:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(1264); goto B1264 end else begin D.Step(1218); goto B1218 end;
  B1218:
    PC := 1219;
    D.Enter(3,D.Frame^);
    Exit;
  B1219:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(1226); goto B1226 end else begin D.Step(1224); goto B1224 end;
  B1224:
    D.ResultWord(4);
    PC := 1226;
    D.Enter(5,D.Frame^);
    Exit;
  B1226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(1242); goto B1242 end else begin D.Step(1232); goto B1232 end;
  B1232:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(1242); goto B1242 end;
  B1242:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1248); goto B1248 end else begin D.Step(1247); goto B1247 end;
  B1247:
    PC := 1248;
    D.Enter(14,D.Frame^);
    Exit;
  B1248:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 = 32);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1258); goto B1258 end end else begin D.Step(1255); goto B1255 end;
  B1255:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1258); goto B1258 end;
  B1258:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1204); goto B1204 end else begin D.Step(1260); goto B1260 end;
  B1260:
    PC := 1262;
    D.Enter(16,D.Frame^);
    Exit;
  B1262:
    begin D.Step(1248); goto B1248 end;
  B1264:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <> 34);
    if v2=0 then begin D.Step(1131); goto B1131 end else begin D.Step(1271); goto B1271 end;
  B1271:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <> 39);
    if v2=0 then begin D.Step(1131); goto B1131 end else begin D.Step(1278); goto B1278 end;
  B1278:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1296); goto B1296 end end else begin D.Step(1290); goto B1290 end;
  B1290:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := Ord(v2 >= 255);
    D.ResultWord(v3);
    begin D.Step(1296); goto B1296 end;
  B1296:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1300); goto B1300 end else begin D.Step(1298); goto B1298 end;
  B1298:
    D.ResultWord(4);
    PC := 1300;
    D.Enter(5,D.Frame^);
    Exit;
  B1300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1312); goto B1312 end else begin D.Step(1305); goto B1305 end;
  B1305:
    D.Words[D.Global(2)] := 3;
    v1 := D.Words[D.Global(7)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.Words[D.Global(6)] := v2;
    D.ReturnFrame();
    Exit;
  B1312:
    D.Words[D.Global(2)] := 4;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(8)] := v2;
    begin D.Step(1318); goto B1318 end;
  B1318:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (3);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1318); goto B1318 end else begin D.Step(1334); goto B1334 end;
  B1334:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1335, B1355, B1374, B1379, B1388, B1390, B1395, B1403, B1419;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1335: goto B1335;
      1355: goto B1355;
      1374: goto B1374;
      1379: goto B1379;
      1388: goto B1388;
      1390: goto B1390;
      1395: goto B1395;
      1403: goto B1403;
      1419: goto B1419;
    else D.Trap('invalid continuation') end;
  B1335:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Global(27)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(28)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(1374); goto B1374 end else begin D.Step(1355); goto B1355 end;
  B1355:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+67;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (8<0) or (8>v3) then D.Trap('range');
    v4 := LongInt(Int64(8) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v7) then D.Trap('range');
    D.Bytes[D.ByteIndex(v6,1)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B1374:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1388); goto B1388 end else begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Abs(v2);
    if (v3<0) or (v3>77) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1388); goto B1388 end;
  B1388:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1390); goto B1390 end;
  B1390:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1419); goto B1419 end else begin D.Step(1395); goto B1395 end;
  B1395:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1419); goto B1419 end else begin D.Step(1403); goto B1403 end;
  B1403:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1390); goto B1390 end;
  B1419:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1426, B1439, B1452, B1468, B1475, B1483, B1486, B1514, B1524, B1535, B1537, B1542, B1559, B1566, B1572, B1574;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1426: goto B1426;
      1439: goto B1439;
      1452: goto B1452;
      1468: goto B1468;
      1475: goto B1475;
      1483: goto B1483;
      1486: goto B1486;
      1514: goto B1514;
      1524: goto B1524;
      1535: goto B1535;
      1537: goto B1537;
      1542: goto B1542;
      1559: goto B1559;
      1566: goto B1566;
      1572: goto B1572;
      1574: goto B1574;
    else D.Trap('invalid continuation') end;
  B1426:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (2047);
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(1439); goto B1439 end;
  B1439:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(28)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1537); goto B1537 end else begin D.Step(1452); goto B1452 end;
  B1452:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := v2 and not (3);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(26)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v6 >= 4096);
    if v7=0 then begin D.Step(1486); goto B1486 end else begin D.Step(1468); goto B1468 end;
  B1468:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1475;
    D.Invoke(D.Target(4),15);
    Exit;
  B1475:
    v1 := D.Global(24);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 1483;
    D.Invoke(D.Target(4),8);
    Exit;
  B1483:
    D.Words[D.Global(26)] := 0;
    begin D.Step(1486); goto B1486 end;
  B1486:
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Global(26)];
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Global(27)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(28)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+(v6))] := v8;
    v9 := D.Global(26);
    v10 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v9)],v10);
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := SarLongInt(v13,2 and 31);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 1514;
    D.Invoke(D.Target(3),1);
    Exit;
  B1514:
    v1 := D.Global(30);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(30)];
    v3 := D.Words[D.Global(31)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1535); goto B1535 end else begin D.Step(1524); goto B1524 end;
  B1524:
    v1 := D.Pool()+70;
    v2 := -(1);
    D.ResultWord(63);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1535;
    D.Enter(9,D.Frame^);
    Exit;
  B1535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1537:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1566); goto B1566 end else begin D.Step(1542); goto B1542 end;
  B1542:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Global(29)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    if (v4<0) or (v4>77) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(1574); goto B1574 end else begin D.Step(1559); goto B1559 end;
  B1559:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if (v1<0) or (v1>77) then D.Trap('range');
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1566:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1574); goto B1574 end else begin D.Step(1572); goto B1572 end;
  B1572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1574:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := LongInt(Int64(v2) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := v5 and (8191);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := SarLongInt(v8,2 and 31);
    v10 := LongInt(Int64(v7) + (v9));
    v11 := v10 and (2047);
    D.Words[D.Check(D.Frame^+4)] := v11;
    begin D.Step(1439); goto B1439 end;
  end;
  procedure Routine1;
  label B1600, B1614, B1617, B1638, B1656;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1600: goto B1600;
      1614: goto B1614;
      1617: goto B1617;
      1638: goto B1638;
      1656: goto B1656;
    else D.Trap('invalid continuation') end;
  B1600:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,0)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(1614); goto B1614 end;
  B1614:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(1638); goto B1638 end else begin D.Step(1617); goto B1617 end;
  B1617:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),3 and 31));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := v2 xor (v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v9,v10)];
    D.Words[D.Check(D.Frame^+8)] := v12;
    begin D.Step(1614); goto B1614 end;
  B1638:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    v3 := v1 xor (v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(RolDWord(Cardinal(v4),8 and 31));
    v6 := v3 xor (v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1656;
    D.Enter(22,D.Frame^);
    Exit;
  B1656:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1657, B1665;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1657: goto B1657;
      1665: goto B1665;
    else D.Trap('invalid continuation') end;
  B1657:
    D.Reserve(4);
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
    PC := 1665;
    D.Enter(1,D.Frame^);
    Exit;
  B1665:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(29)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>77) then D.Trap('range');
    v4 := D.Words[D.Global(27)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Global(28)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v2)+(v3))] := v7;
    v8 := D.Words[D.Global(27)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Global(28)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := -(v11);
    D.Words[D.Check(Int64(v8)+(v9))] := v12;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1690, B1712, B1722, B1727, B1735, B1751, B1758, B1766, B1769, B1782, B1791, B1800, B1809, B1818, B1831, B1844, B1853, B1862, B1871, B1880, B1893, B1906, B1915, B1924, B1933, B1942, B1951, B1960, B1969, B1978, B1987, B1996, B2005, B2014, B2027, B2040, B2041, B2066;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1690: goto B1690;
      1712: goto B1712;
      1722: goto B1722;
      1727: goto B1727;
      1735: goto B1735;
      1751: goto B1751;
      1758: goto B1758;
      1766: goto B1766;
      1769: goto B1769;
      1782: goto B1782;
      1791: goto B1791;
      1800: goto B1800;
      1809: goto B1809;
      1818: goto B1818;
      1831: goto B1831;
      1844: goto B1844;
      1853: goto B1853;
      1862: goto B1862;
      1871: goto B1871;
      1880: goto B1880;
      1893: goto B1893;
      1906: goto B1906;
      1915: goto B1915;
      1924: goto B1924;
      1933: goto B1933;
      1942: goto B1942;
      1951: goto B1951;
      1960: goto B1960;
      1969: goto B1969;
      1978: goto B1978;
      1987: goto B1987;
      1996: goto B1996;
      2005: goto B2005;
      2014: goto B2014;
      2027: goto B2027;
      2040: goto B2040;
      2041: goto B2041;
      2066: goto B2066;
    else D.Trap('invalid continuation') end;
  B1690:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+89;
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v5 := D.Words[D.Global(29)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>77) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := Ord(v7 <> 2147483520);
    if v8=0 then begin D.Step(1758); goto B1758 end else begin D.Step(1712); goto B1712 end;
  B1712:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>77) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1722); goto B1722 end;
  B1722:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1751); goto B1751 end else begin D.Step(1727); goto B1727 end;
  B1727:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1751); goto B1751 end else begin D.Step(1735); goto B1735 end;
  B1735:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1722); goto B1722 end;
  B1751:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B1758:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((v1>=0) and (v1<=30));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2040); goto B2040 end else begin D.Step(1766); goto B1766 end;
  B1766:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1769:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+76;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (7<0) or (7>v3) then D.Trap('range');
    v4 := LongInt(Int64(7) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B1782:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 61;
    D.ReturnFrame();
    Exit;
  B1791:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 35;
    D.ReturnFrame();
    Exit;
  B1800:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 60;
    D.ReturnFrame();
    Exit;
  B1809:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 62;
    D.ReturnFrame();
    Exit;
  B1818:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+78;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v3) then D.Trap('range');
    v4 := LongInt(Int64(2) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B1831:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+79;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v3) then D.Trap('range');
    v4 := LongInt(Int64(2) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B1844:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 42;
    D.ReturnFrame();
    Exit;
  B1853:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 47;
    D.ReturnFrame();
    Exit;
  B1862:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 45;
    D.ReturnFrame();
    Exit;
  B1871:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 43;
    D.ReturnFrame();
    Exit;
  B1880:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+80;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v3) then D.Trap('range');
    v4 := LongInt(Int64(2) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B1893:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+81;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v3) then D.Trap('range');
    v4 := LongInt(Int64(2) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B1906:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 59;
    D.ReturnFrame();
    Exit;
  B1915:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 124;
    D.ReturnFrame();
    Exit;
  B1924:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 94;
    D.ReturnFrame();
    Exit;
  B1933:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 46;
    D.ReturnFrame();
    Exit;
  B1942:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 58;
    D.ReturnFrame();
    Exit;
  B1951:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 91;
    D.ReturnFrame();
    Exit;
  B1960:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 93;
    D.ReturnFrame();
    Exit;
  B1969:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 40;
    D.ReturnFrame();
    Exit;
  B1978:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 41;
    D.ReturnFrame();
    Exit;
  B1987:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 123;
    D.ReturnFrame();
    Exit;
  B1996:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 125;
    D.ReturnFrame();
    Exit;
  B2005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := 44;
    D.ReturnFrame();
    Exit;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+82;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v3) then D.Trap('range');
    v4 := LongInt(Int64(2) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B2027:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+83;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v3) then D.Trap('range');
    v4 := LongInt(Int64(2) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B2040:
    v1 := D.Argument();
    begin D.Step(2041); goto B2041 end;
  B2041:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+84;
    D.ResultWord(v5);
    D.ResultWord(18);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 2066;
    D.Invoke(D.Target(4),3);
    Exit;
  B2066:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B2069, B2084, B2085, B2089;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2069: goto B2069;
      2084: goto B2084;
      2085: goto B2085;
      2089: goto B2089;
    else D.Trap('invalid continuation') end;
  B2069:
    D.Reserve(1);
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) - (2));
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(23)];
    D.Words[D.Global(9)] := v3;
    v4 := D.Words[D.Global(17)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2085); goto B2085 end else begin D.Step(2084); goto B2084 end;
  B2084:
    PC := 2085;
    D.Enter(14,D.Frame^);
    Exit;
  B2085:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2089;
    D.Enter(15,D.Frame^);
    Exit;
  B2089:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B2091, B2100, B2104, B2112, B2121, B2124, B2126, B2127, B2129, B2130, B2133, B2134, B2137, B2138, B2141, B2142, B2146, B2147, B2151, B2152, B2156, B2157, B2161, B2162, B2166, B2167, B2171, B2172, B2176, B2177, B2181, B2182, B2186, B2187, B2191, B2192, B2195, B2196, B2199, B2200, B2207, B2208, B2213, B2215, B2218, B2219, B2226, B2227, B2232, B2235, B2236, B2237, B2244, B2245, B2250, B2253, B2254, B2255, B2262, B2263, B2267, B2274, B2275, B2280, B2282, B2283, B2284, B2291, B2292, B2296, B2303, B2304, B2308, B2315, B2316, B2320, B2322, B2323, B2324, B2331, B2332, B2334, B2336, B2340, B2341, B2349, B2387, B2400, B2412, B2446, B2448, B2457, B2458, B2459, B2461, B2462;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2091: goto B2091;
      2100: goto B2100;
      2104: goto B2104;
      2112: goto B2112;
      2121: goto B2121;
      2124: goto B2124;
      2126: goto B2126;
      2127: goto B2127;
      2129: goto B2129;
      2130: goto B2130;
      2133: goto B2133;
      2134: goto B2134;
      2137: goto B2137;
      2138: goto B2138;
      2141: goto B2141;
      2142: goto B2142;
      2146: goto B2146;
      2147: goto B2147;
      2151: goto B2151;
      2152: goto B2152;
      2156: goto B2156;
      2157: goto B2157;
      2161: goto B2161;
      2162: goto B2162;
      2166: goto B2166;
      2167: goto B2167;
      2171: goto B2171;
      2172: goto B2172;
      2176: goto B2176;
      2177: goto B2177;
      2181: goto B2181;
      2182: goto B2182;
      2186: goto B2186;
      2187: goto B2187;
      2191: goto B2191;
      2192: goto B2192;
      2195: goto B2195;
      2196: goto B2196;
      2199: goto B2199;
      2200: goto B2200;
      2207: goto B2207;
      2208: goto B2208;
      2213: goto B2213;
      2215: goto B2215;
      2218: goto B2218;
      2219: goto B2219;
      2226: goto B2226;
      2227: goto B2227;
      2232: goto B2232;
      2235: goto B2235;
      2236: goto B2236;
      2237: goto B2237;
      2244: goto B2244;
      2245: goto B2245;
      2250: goto B2250;
      2253: goto B2253;
      2254: goto B2254;
      2255: goto B2255;
      2262: goto B2262;
      2263: goto B2263;
      2267: goto B2267;
      2274: goto B2274;
      2275: goto B2275;
      2280: goto B2280;
      2282: goto B2282;
      2283: goto B2283;
      2284: goto B2284;
      2291: goto B2291;
      2292: goto B2292;
      2296: goto B2296;
      2303: goto B2303;
      2304: goto B2304;
      2308: goto B2308;
      2315: goto B2315;
      2316: goto B2316;
      2320: goto B2320;
      2322: goto B2322;
      2323: goto B2323;
      2324: goto B2324;
      2331: goto B2331;
      2332: goto B2332;
      2334: goto B2334;
      2336: goto B2336;
      2340: goto B2340;
      2341: goto B2341;
      2349: goto B2349;
      2387: goto B2387;
      2400: goto B2400;
      2412: goto B2412;
      2446: goto B2446;
      2448: goto B2448;
      2457: goto B2457;
      2458: goto B2458;
      2459: goto B2459;
      2461: goto B2461;
      2462: goto B2462;
    else D.Trap('invalid continuation') end;
  B2091:
    D.Reserve(1);
    v1 := D.Pool()+121;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    if v2=0 then begin D.Step(2104); goto B2104 end else begin D.Step(2100); goto B2100 end;
  B2100:
    D.Words[D.Global(2)] := 44;
    D.ReturnFrame();
    Exit;
  B2104:
    v1 := D.Words[D.Global(22)];
    v2 := LongInt(Int64(v1) - (2));
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(23)];
    D.Words[D.Global(9)] := v3;
    begin D.Step(2112); goto B2112 end;
  B2112:
    v1 := D.Words[D.Global(17)];
    v2 := Ord((v1>=0) and (v1<=253));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2461); goto B2461 end else begin D.Step(2121); goto B2121 end;
  B2121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2124:
    PC := 2126;
    D.Enter(18,D.Frame^);
    Exit;
  B2126:
    D.ReturnFrame();
    Exit;
  B2127:
    PC := 2129;
    D.Enter(21,D.Frame^);
    Exit;
  B2129:
    D.ReturnFrame();
    Exit;
  B2130:
    D.Words[D.Global(2)] := 14;
    PC := 2133;
    D.Enter(15,D.Frame^);
    Exit;
  B2133:
    D.ReturnFrame();
    Exit;
  B2134:
    D.Words[D.Global(2)] := 11;
    PC := 2137;
    D.Enter(15,D.Frame^);
    Exit;
  B2137:
    D.ReturnFrame();
    Exit;
  B2138:
    D.Words[D.Global(2)] := 12;
    PC := 2141;
    D.Enter(15,D.Frame^);
    Exit;
  B2141:
    D.ReturnFrame();
    Exit;
  B2142:
    D.Words[D.Global(2)] := 22;
    PC := 2146;
    D.Enter(15,D.Frame^);
    Exit;
  B2146:
    D.ReturnFrame();
    Exit;
  B2147:
    D.Words[D.Global(2)] := 23;
    PC := 2151;
    D.Enter(15,D.Frame^);
    Exit;
  B2151:
    D.ReturnFrame();
    Exit;
  B2152:
    D.Words[D.Global(2)] := 26;
    PC := 2156;
    D.Enter(15,D.Frame^);
    Exit;
  B2156:
    D.ReturnFrame();
    Exit;
  B2157:
    D.Words[D.Global(2)] := 27;
    PC := 2161;
    D.Enter(15,D.Frame^);
    Exit;
  B2161:
    D.ReturnFrame();
    Exit;
  B2162:
    D.Words[D.Global(2)] := 19;
    PC := 2166;
    D.Enter(15,D.Frame^);
    Exit;
  B2166:
    D.ReturnFrame();
    Exit;
  B2167:
    D.Words[D.Global(2)] := 31;
    PC := 2171;
    D.Enter(15,D.Frame^);
    Exit;
  B2171:
    D.ReturnFrame();
    Exit;
  B2172:
    D.Words[D.Global(2)] := 17;
    PC := 2176;
    D.Enter(15,D.Frame^);
    Exit;
  B2176:
    D.ReturnFrame();
    Exit;
  B2177:
    D.Words[D.Global(2)] := 18;
    PC := 2181;
    D.Enter(15,D.Frame^);
    Exit;
  B2181:
    D.ReturnFrame();
    Exit;
  B2182:
    D.Words[D.Global(2)] := 28;
    PC := 2186;
    D.Enter(15,D.Frame^);
    Exit;
  B2186:
    D.ReturnFrame();
    Exit;
  B2187:
    D.Words[D.Global(2)] := 25;
    PC := 2191;
    D.Enter(15,D.Frame^);
    Exit;
  B2191:
    D.ReturnFrame();
    Exit;
  B2192:
    D.Words[D.Global(2)] := 5;
    PC := 2195;
    D.Enter(15,D.Frame^);
    Exit;
  B2195:
    D.ReturnFrame();
    Exit;
  B2196:
    D.Words[D.Global(2)] := 6;
    PC := 2199;
    D.Enter(15,D.Frame^);
    Exit;
  B2199:
    D.ReturnFrame();
    Exit;
  B2200:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(2215); goto B2215 end else begin D.Step(2207); goto B2207 end;
  B2207:
    PC := 2208;
    D.Enter(15,D.Frame^);
    Exit;
  B2208:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2207); goto B2207 end else begin D.Step(2213); goto B2213 end;
  B2213:
    begin PC := 2464; Exit end;
  B2215:
    D.Words[D.Global(2)] := 13;
    PC := 2218;
    D.Enter(15,D.Frame^);
    Exit;
  B2218:
    D.ReturnFrame();
    Exit;
  B2219:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 61);
    if v2=0 then begin D.Step(2232); goto B2232 end else begin D.Step(2226); goto B2226 end;
  B2226:
    PC := 2227;
    D.Enter(15,D.Frame^);
    Exit;
  B2227:
    D.Words[D.Global(2)] := 29;
    begin D.Step(2235); goto B2235 end;
  B2232:
    D.Words[D.Global(2)] := 21;
    begin D.Step(2235); goto B2235 end;
  B2235:
    PC := 2236;
    D.Enter(15,D.Frame^);
    Exit;
  B2236:
    D.ReturnFrame();
    Exit;
  B2237:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(2250); goto B2250 end else begin D.Step(2244); goto B2244 end;
  B2244:
    PC := 2245;
    D.Enter(15,D.Frame^);
    Exit;
  B2245:
    D.Words[D.Global(2)] := 30;
    begin D.Step(2253); goto B2253 end;
  B2250:
    D.Words[D.Global(2)] := 20;
    begin D.Step(2253); goto B2253 end;
  B2253:
    PC := 2254;
    D.Enter(15,D.Frame^);
    Exit;
  B2254:
    D.ReturnFrame();
    Exit;
  B2255:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 61);
    if v2=0 then begin D.Step(2267); goto B2267 end else begin D.Step(2262); goto B2262 end;
  B2262:
    PC := 2263;
    D.Enter(15,D.Frame^);
    Exit;
  B2263:
    D.Words[D.Global(2)] := 10;
    begin D.Step(2282); goto B2282 end;
  B2267:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 62);
    if v2=0 then begin D.Step(2280); goto B2280 end else begin D.Step(2274); goto B2274 end;
  B2274:
    PC := 2275;
    D.Enter(15,D.Frame^);
    Exit;
  B2275:
    D.Words[D.Global(2)] := 16;
    begin D.Step(2282); goto B2282 end;
  B2280:
    D.Words[D.Global(2)] := 8;
    begin D.Step(2282); goto B2282 end;
  B2282:
    PC := 2283;
    D.Enter(15,D.Frame^);
    Exit;
  B2283:
    D.ReturnFrame();
    Exit;
  B2284:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 61);
    if v2=0 then begin D.Step(2296); goto B2296 end else begin D.Step(2291); goto B2291 end;
  B2291:
    PC := 2292;
    D.Enter(15,D.Frame^);
    Exit;
  B2292:
    D.Words[D.Global(2)] := 9;
    begin D.Step(2322); goto B2322 end;
  B2296:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 62);
    if v2=0 then begin D.Step(2308); goto B2308 end else begin D.Step(2303); goto B2303 end;
  B2303:
    PC := 2304;
    D.Enter(15,D.Frame^);
    Exit;
  B2304:
    D.Words[D.Global(2)] := 6;
    begin D.Step(2322); goto B2322 end;
  B2308:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(2320); goto B2320 end else begin D.Step(2315); goto B2315 end;
  B2315:
    PC := 2316;
    D.Enter(15,D.Frame^);
    Exit;
  B2316:
    D.Words[D.Global(2)] := 15;
    begin D.Step(2322); goto B2322 end;
  B2320:
    D.Words[D.Global(2)] := 7;
    begin D.Step(2322); goto B2322 end;
  B2322:
    PC := 2323;
    D.Enter(15,D.Frame^);
    Exit;
  B2323:
    D.ReturnFrame();
    Exit;
  B2324:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 = 42);
    if v2=0 then begin D.Step(2336); goto B2336 end else begin D.Step(2331); goto B2331 end;
  B2331:
    PC := 2332;
    D.Enter(15,D.Frame^);
    Exit;
  B2332:
    PC := 2334;
    D.Enter(20,D.Frame^);
    Exit;
  B2334:
    begin PC := 2464; Exit end;
  B2336:
    D.Words[D.Global(2)] := 24;
    PC := 2340;
    D.Enter(15,D.Frame^);
    Exit;
  B2340:
    D.ReturnFrame();
    Exit;
  B2341:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(34)] := 0;
    D.Words[D.Global(33)] := 0;
    begin D.Step(2349); goto B2349 end;
  B2349:
    v1 := D.Words[D.Global(33)];
    v2 := LongInt(RolDWord(Cardinal(v1),3 and 31));
    v3 := D.Words[D.Global(17)];
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := D.Words[D.Global(34)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := v2 xor (v6);
    D.Words[D.Global(33)] := v7;
    v8 := D.Words[D.Global(32)];
    v9 := D.Words[D.Global(34)];
    if (v9<0) or (v9>255) then D.Trap('range');
    v10 := D.Words[D.Global(17)];
    D.Bytes[D.ByteIndex(v8,v9)] := Byte(v10);
    v11 := D.Global(34);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Global(16)];
    D.Words[D.Global(17)] := v12;
    v13 := D.Words[D.Global(16)];
    v14 := Ord(v13 <> 30);
    if v14=0 then begin D.Step(2400); goto B2400 end else begin D.Step(2387); goto B2387 end;
  B2387:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(19)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Global(16)] := v4;
    v5 := D.Global(22);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(2400); goto B2400 end;
  B2400:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Global(17)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2349); goto B2349 end else begin D.Step(2412); goto B2412 end;
  B2412:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Global(34)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(33)];
    v4 := LongInt(RorDWord(Cardinal(v3),8 and 31));
    v5 := v3 xor (v4);
    v6 := D.Words[D.Global(33)];
    v7 := LongInt(RolDWord(Cardinal(v6),8 and 31));
    v8 := v5 xor (v7);
    D.Words[D.Global(33)] := v8;
    v9 := D.Words[D.Global(32)];
    v10 := D.Words[D.Global(34)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Global(33)];
    D.ResultWord(v9);
    D.ResultWord(255);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 2446;
    D.Enter(22,D.Frame^);
    Exit;
  B2446:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    D.ReturnFrame();
    Exit;
  B2448:
    v1 := D.Pool()+120;
    v2 := -(1);
    D.ResultWord(9);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2457;
    D.Enter(9,D.Frame^);
    Exit;
  B2457:
    D.ReturnFrame();
    Exit;
  B2458:
    PC := 2459;
    D.Enter(14,D.Frame^);
    Exit;
  B2459:
    begin PC := 2464; Exit end;
  B2461:
    v1 := D.Argument();
    begin D.Step(2462); goto B2462 end;
  B2462:
    D.ResultWord(1);
    PC := 2464;
    D.Enter(5,D.Frame^);
    Exit;
  end;
  procedure Routine3_1;
  label B2464, B2465;
  begin
    case PC of
      2464: goto B2464;
      2465: goto B2465;
    else D.Trap('invalid continuation') end;
  B2464:
    PC := 2465;
    D.Enter(15,D.Frame^);
    Exit;
  B2465:
    begin PC := 2112; Exit end;
  end;
  procedure Routine24;
  label B2468, B2475, B2480;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2468: goto B2468;
      2475: goto B2475;
      2480: goto B2480;
    else D.Trap('invalid continuation') end;
  B2468:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2475;
    D.Enter(23,D.Frame^);
    Exit;
  B2475:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2480;
    D.Enter(23,D.Frame^);
    Exit;
  B2480:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2481, B2496, B2513, B2530, B2547, B2564, B2581, B2598, B2615, B2632, B2649, B2666, B2683, B2700, B2717, B2734, B2751, B2768, B2785, B2802, B2819, B2836, B2853, B2863, B2871, B2879;
  var v1, v2: LongInt;
  begin
    case PC of
      2481: goto B2481;
      2496: goto B2496;
      2513: goto B2513;
      2530: goto B2530;
      2547: goto B2547;
      2564: goto B2564;
      2581: goto B2581;
      2598: goto B2598;
      2615: goto B2615;
      2632: goto B2632;
      2649: goto B2649;
      2666: goto B2666;
      2683: goto B2683;
      2700: goto B2700;
      2717: goto B2717;
      2734: goto B2734;
      2751: goto B2751;
      2768: goto B2768;
      2785: goto B2785;
      2802: goto B2802;
      2819: goto B2819;
      2836: goto B2836;
      2853: goto B2853;
      2863: goto B2863;
      2871: goto B2871;
      2879: goto B2879;
    else D.Trap('invalid continuation') end;
  B2481:
    D.Store(34);
    v1 := D.Pool()+375;
    v2 := D.Pool()+376;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(50);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2496;
    D.Enter(24,D.Frame^);
    Exit;
  B2496:
    D.Release(1);
    D.Store(40);
    v1 := D.Pool()+377;
    v2 := D.Pool()+378;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(58);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2513;
    D.Enter(24,D.Frame^);
    Exit;
  B2513:
    D.Release(1);
    D.Store(53);
    v1 := D.Pool()+379;
    v2 := D.Pool()+380;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(68);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2530;
    D.Enter(24,D.Frame^);
    Exit;
  B2530:
    D.Release(1);
    D.Store(59);
    v1 := D.Pool()+381;
    v2 := D.Pool()+382;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2547;
    D.Enter(24,D.Frame^);
    Exit;
  B2547:
    D.Release(1);
    D.Store(47);
    v1 := D.Pool()+384;
    v2 := D.Pool()+385;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(39);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2564;
    D.Enter(24,D.Frame^);
    Exit;
  B2564:
    D.Release(1);
    D.Store(44);
    v1 := D.Pool()+386;
    v2 := D.Pool()+387;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(55);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2581;
    D.Enter(24,D.Frame^);
    Exit;
  B2581:
    D.Release(1);
    D.Store(57);
    v1 := D.Pool()+388;
    v2 := D.Pool()+389;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(70);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2598;
    D.Enter(24,D.Frame^);
    Exit;
  B2598:
    D.Release(1);
    D.Store(73);
    v1 := D.Pool()+390;
    v2 := D.Pool()+391;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2615;
    D.Enter(24,D.Frame^);
    Exit;
  B2615:
    D.Release(1);
    D.Store(42);
    v1 := D.Pool()+393;
    v2 := D.Pool()+395;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(45);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2632;
    D.Enter(24,D.Frame^);
    Exit;
  B2632:
    D.Release(1);
    D.Store(49);
    v1 := D.Pool()+397;
    v2 := D.Pool()+399;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(54);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2649;
    D.Enter(24,D.Frame^);
    Exit;
  B2649:
    D.Release(1);
    D.Store(76);
    v1 := D.Pool()+401;
    v2 := D.Pool()+403;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(77);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2666;
    D.Enter(24,D.Frame^);
    Exit;
  B2666:
    D.Release(1);
    D.Store(75);
    v1 := D.Pool()+405;
    v2 := D.Pool()+407;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(32);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 2683;
    D.Enter(24,D.Frame^);
    Exit;
  B2683:
    D.Release(1);
    D.Store(33);
    v1 := D.Pool()+409;
    v2 := D.Pool()+411;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(37);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 2700;
    D.Enter(24,D.Frame^);
    Exit;
  B2700:
    D.Release(1);
    D.Store(43);
    v1 := D.Pool()+413;
    v2 := D.Pool()+415;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(71);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 2717;
    D.Enter(24,D.Frame^);
    Exit;
  B2717:
    D.Release(1);
    D.Store(74);
    v1 := D.Pool()+417;
    v2 := D.Pool()+419;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(46);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 2734;
    D.Enter(24,D.Frame^);
    Exit;
  B2734:
    D.Release(1);
    D.Store(52);
    v1 := D.Pool()+421;
    v2 := D.Pool()+423;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(56);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 2751;
    D.Enter(24,D.Frame^);
    Exit;
  B2751:
    D.Release(1);
    D.Store(64);
    v1 := D.Pool()+425;
    v2 := D.Pool()+427;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(66);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 2768;
    D.Enter(24,D.Frame^);
    Exit;
  B2768:
    D.Release(1);
    D.Store(61);
    v1 := D.Pool()+429;
    v2 := D.Pool()+431;
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(67);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 2785;
    D.Enter(24,D.Frame^);
    Exit;
  B2785:
    D.Release(1);
    D.Store(62);
    v1 := D.Pool()+433;
    v2 := D.Pool()+436;
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(48);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 2802;
    D.Enter(24,D.Frame^);
    Exit;
  B2802:
    D.Release(1);
    D.Store(63);
    v1 := D.Pool()+438;
    v2 := D.Pool()+441;
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 2819;
    D.Enter(24,D.Frame^);
    Exit;
  B2819:
    D.Release(1);
    D.Store(31);
    v1 := D.Pool()+444;
    v2 := D.Pool()+445;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(69);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2836;
    D.Enter(24,D.Frame^);
    Exit;
  B2836:
    D.Release(1);
    D.Store(72);
    v1 := D.Pool()+446;
    v2 := D.Pool()+447;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(51);
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 2853;
    D.Enter(24,D.Frame^);
    Exit;
  B2853:
    D.Release(1);
    v1 := D.Pool()+451;
    D.ResultWord(41);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2863;
    D.Enter(23,D.Frame^);
    Exit;
  B2863:
    v1 := D.Pool()+453;
    D.ResultWord(65);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2871;
    D.Enter(23,D.Frame^);
    Exit;
  B2871:
    v1 := D.Pool()+454;
    D.ResultWord(60);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2879;
    D.Enter(23,D.Frame^);
    Exit;
  B2879:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2880, B2892, B2909, B2914, B2931, B2949, B2955, B2967;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2880: goto B2880;
      2892: goto B2892;
      2909: goto B2909;
      2914: goto B2914;
      2931: goto B2931;
      2949: goto B2949;
      2955: goto B2955;
      2967: goto B2967;
    else D.Trap('invalid continuation') end;
  B2880:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(28)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2909); goto B2909 end else begin D.Step(2892); goto B2892 end;
  B2892:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(28)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2892); goto B2892 end else begin D.Step(2909); goto B2909 end;
  B2909:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 77;
    begin D.Step(2914); goto B2914 end;
  B2914:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>77) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2914); goto B2914 end else begin D.Step(2931); goto B2931 end;
  B2931:
    D.Words[D.Global(26)] := 0;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(30)] := 0;
    D.Words[D.Global(31)] := 1755;
    v1 := D.Pool()+456;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2949;
    D.Enter(1,D.Frame^);
    Exit;
  B2949:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+457;
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2955;
    D.Enter(1,D.Frame^);
    Exit;
  B2955:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(27)];
    v3 := D.Words[D.Global(28)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Global(24);
    D.Words[D.Check(Int64(v2)+(0))] := v4;
    PC := 2967;
    D.Enter(25,D.Frame^);
    Exit;
  B2967:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2968, B2977, B2992, B2993, B2994;
  var v1: LongInt;
  begin
    case PC of
      2968: goto B2968;
      2977: goto B2977;
      2992: goto B2992;
      2993: goto B2993;
      2994: goto B2994;
    else D.Trap('invalid continuation') end;
  B2968:
    D.Words[D.Global(20)] := 0;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(4)] := 0;
    PC := 2977;
    D.Enter(26,D.Frame^);
    Exit;
  B2977:
    v1 := -(1);
    D.Words[D.Global(23)] := v1;
    D.Words[D.Global(22)] := 0;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(16)] := 0;
    PC := 2992;
    D.Enter(14,D.Frame^);
    Exit;
  B2992:
    PC := 2993;
    D.Enter(15,D.Frame^);
    Exit;
  B2993:
    PC := 2994;
    D.Enter(3,D.Frame^);
    Exit;
  B2994:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2995;
  begin
    case PC of
      2995: goto B2995;
    else D.Trap('invalid continuation') end;
  B2995:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2996, B3022, B3031, B3060, B3070, B3074;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2996: goto B2996;
      3022: goto B3022;
      3031: goto B3031;
      3060: goto B3060;
      3070: goto B3070;
      3074: goto B3074;
    else D.Trap('invalid continuation') end;
  B2996:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 255;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3022;
    D.Invoke(D.Target(4),3);
    Exit;
  B3022:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3031;
    D.Invoke(D.Target(4),5);
    Exit;
  B3031:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Global(23)];
    D.Store(v2);
    v3 := D.Words[D.Global(22)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Pool()+458;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    D.RestoreValues(v6);
    v9 := D.ExternalWord(D.Target(4),4);
    D.Store(v9);
    D.ResultWord(1);
    PC := 3060;
    D.IndirectCall();
    Exit;
  B3060:
    D.Release(3);
    v1 := D.Global(11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := Ord((Cardinal(5)<32) and Odd(Cardinal(v2) shr (5 and 31)));
    if v3=0 then begin D.Step(3074); goto B3074 end else begin D.Step(3070); goto B3070 end;
  B3070:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3074:
    D.Words[D.Global(20)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3078, B3099, B3109, B3113, B3119, B3124;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3078: goto B3078;
      3099: goto B3099;
      3109: goto B3109;
      3113: goto B3113;
      3119: goto B3119;
      3124: goto B3124;
    else D.Trap('invalid continuation') end;
  B3078:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := SarLongInt(v1,12 and 31);
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := v3 and (4095);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.ExternalWord(D.Target(4),4);
    D.Store(v9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3099;
    D.IndirectCall();
    Exit;
  B3099:
    D.Release(1);
    v1 := D.Global(11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(3)];
    v3 := Ord((Cardinal(5)<32) and Odd(Cardinal(v2) shr (5 and 31)));
    if v3=0 then begin D.Step(3113); goto B3113 end else begin D.Step(3109); goto B3109 end;
  B3109:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3113:
    D.Words[D.Global(20)] := 1;
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(3124); goto B3124 end else begin D.Step(3119); goto B3119 end;
  B3119:
    v1 := D.ExternalWord(D.Target(4),6);
    D.Store(v1);
    PC := 3124;
    D.IndirectCall();
    Exit;
  B3124:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3125, B3136, B3137, B3142, B3147, B3163, B3166, B3176;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3125: goto B3125;
      3136: goto B3136;
      3137: goto B3137;
      3142: goto B3142;
      3147: goto B3147;
      3163: goto B3163;
      3166: goto B3166;
      3176: goto B3176;
    else D.Trap('invalid continuation') end;
  B3125:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(4)];
    if v4=0 then begin D.Step(3137); goto B3137 end else begin D.Step(3136); goto B3136 end;
  B3136:
    D.ReturnFrame();
    Exit;
  B3137:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3166); goto B3166 end else begin D.Step(3142); goto B3142 end;
  B3142:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3147;
    D.Enter(2,D.Frame^);
    Exit;
  B3147:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+460;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3163;
    D.Enter(29,D.Frame^);
    Exit;
  B3163:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B3166:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+463;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3176;
    D.Enter(29,D.Frame^);
    Exit;
  B3176:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B3177, B3183, B3186, B3188, B3193;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3177: goto B3177;
      3183: goto B3183;
      3186: goto B3186;
      3188: goto B3188;
      3193: goto B3193;
    else D.Trap('invalid continuation') end;
  B3177:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(20)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3186); goto B3186 end end else begin D.Step(3183); goto B3183 end;
  B3183:
    v1 := D.Words[D.Global(3)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    D.ResultWord(v2);
    begin D.Step(3186); goto B3186 end;
  B3186:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3193); goto B3193 end else begin D.Step(3188); goto B3188 end;
  B3188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3193;
    D.Enter(31,D.Frame^);
    Exit;
  B3193:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B3194, B3203, B3206, B3208, B3212;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3194: goto B3194;
      3203: goto B3203;
      3206: goto B3206;
      3208: goto B3208;
      3212: goto B3212;
    else D.Trap('invalid continuation') end;
  B3194:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(20)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3206); goto B3206 end end else begin D.Step(3203); goto B3203 end;
  B3203:
    v1 := D.Words[D.Global(3)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    D.ResultWord(v2);
    begin D.Step(3206); goto B3206 end;
  B3206:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3212); goto B3212 end else begin D.Step(3208); goto B3208 end;
  B3208:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3212;
    D.Enter(31,D.Frame^);
    Exit;
  B3212:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B3213, B3223, B3224, B3228, B3234, B3235, B3239, B3249, B3250, B3255, B3271;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3213: goto B3213;
      3223: goto B3223;
      3224: goto B3224;
      3228: goto B3228;
      3234: goto B3234;
      3235: goto B3235;
      3239: goto B3239;
      3249: goto B3249;
      3250: goto B3250;
      3255: goto B3255;
      3271: goto B3271;
    else D.Trap('invalid continuation') end;
  B3213:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    if v3=0 then begin D.Step(3224); goto B3224 end else begin D.Step(3223); goto B3223 end;
  B3223:
    D.ReturnFrame();
    Exit;
  B3224:
    v1 := D.Words[D.Global(20)];
    if v1=0 then begin D.Step(3235); goto B3235 end else begin D.Step(3228); goto B3228 end;
  B3228:
    v1 := D.Words[D.Global(3)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3235); goto B3235 end else begin D.Step(3234); goto B3234 end;
  B3234:
    D.ReturnFrame();
    Exit;
  B3235:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3250); goto B3250 end else begin D.Step(3239); goto B3239 end;
  B3239:
    v1 := D.Pool()+464;
    v2 := -(1);
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3249;
    D.Enter(29,D.Frame^);
    Exit;
  B3249:
    D.ReturnFrame();
    Exit;
  B3250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 3255;
    D.Enter(11,D.Frame^);
    Exit;
  B3255:
    v1 := D.Pool()+465;
    v2 := D.Reserve(1);
    D.ResultWord(11);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 3271;
    D.Enter(29,D.Frame^);
    Exit;
  B3271:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B3274, B3278, B3279, B3286;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3274: goto B3274;
      3278: goto B3278;
      3279: goto B3279;
      3286: goto B3286;
    else D.Trap('invalid continuation') end;
  B3274:
    D.SaveValues();
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(3279); goto B3279 end else begin D.Step(3278); goto B3278 end;
  B3278:
    D.ReturnFrame();
    Exit;
  B3279:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3286;
    D.Enter(29,D.Frame^);
    Exit;
  B3286:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B3287, B3291, B3292, B3301, B3306;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3287: goto B3287;
      3291: goto B3291;
      3292: goto B3292;
      3301: goto B3301;
      3306: goto B3306;
    else D.Trap('invalid continuation') end;
  B3287:
    D.SaveValues();
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(3292); goto B3292 end else begin D.Step(3291); goto B3291 end;
  B3291:
    D.ReturnFrame();
    Exit;
  B3292:
    D.Words[D.Global(4)] := 1;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3301;
    D.Enter(29,D.Frame^);
    Exit;
  B3301:
    v1 := D.ExternalWord(D.Target(4),6);
    D.Store(v1);
    PC := 3306;
    D.IndirectCall();
    Exit;
  B3306:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B3307, B3314;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3307: goto B3307;
      3314: goto B3314;
    else D.Trap('invalid continuation') end;
  B3307:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3314;
    D.Enter(9,D.Frame^);
    Exit;
  B3314:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B3315, B3327, B3332, B3356, B3364, B3366;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3315: goto B3315;
      3327: goto B3327;
      3332: goto B3332;
      3356: goto B3356;
      3364: goto B3364;
      3366: goto B3366;
    else D.Trap('invalid continuation') end;
  B3315:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Token(0,30);
    D.Words[D.ExternalAddress(D.Target(5),10)] := v2;
    v3 := D.Global(25);
    D.ResultWord(v3);
    PC := 3327;
    D.Invoke(D.Target(4),13);
    Exit;
  B3327:
    v1 := D.Global(14);
    D.ResultWord(v1);
    PC := 3332;
    D.Invoke(D.Target(4),12);
    Exit;
  B3332:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Global(13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(15)] := v2;
    v3 := D.Token(0,10);
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Global(27);
    v5 := D.Global(28);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2048);
    D.ResultWord(4);
    PC := 3356;
    D.Invoke(D.Target(4),10);
    Exit;
  B3356:
    v1 := D.Global(24);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 3364;
    D.Invoke(D.Target(4),8);
    Exit;
  B3364:
    PC := 3366;
    D.Enter(27,D.Frame^);
    Exit;
  B3366:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B3367, B3373, B3382, B3390, B3397, B3399, B3407, B3409, B3414, B3419;
  var v1, v2: LongInt;
  begin
    case PC of
      3367: goto B3367;
      3373: goto B3373;
      3382: goto B3382;
      3390: goto B3390;
      3397: goto B3397;
      3399: goto B3399;
      3407: goto B3407;
      3409: goto B3409;
      3414: goto B3414;
      3419: goto B3419;
    else D.Trap('invalid continuation') end;
  B3367:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    PC := 3373;
    D.Enter(28,D.Frame^);
    Exit;
  B3373:
    v1 := D.Global(27);
    v2 := D.Global(28);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 3382;
    D.Invoke(D.Target(4),10);
    Exit;
  B3382:
    v1 := D.Global(24);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 3390;
    D.Invoke(D.Target(4),9);
    Exit;
  B3390:
    v1 := D.Words[D.Global(25)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3397;
    D.Invoke(D.Target(4),16);
    Exit;
  B3397:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3409); goto B3409 end else begin D.Step(3399); goto B3399 end;
  B3399:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(1024);
    PC := 3407;
    D.Invoke(D.Target(4),9);
    Exit;
  B3407:
    begin D.Step(3390); goto B3390 end;
  B3409:
    v1 := D.Global(25);
    D.ResultWord(v1);
    PC := 3414;
    D.Invoke(D.Target(4),14);
    Exit;
  B3414:
    v1 := D.Global(14);
    D.ResultWord(v1);
    PC := 3419;
    D.Invoke(D.Target(4),14);
    Exit;
  B3419:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3420;
  var v1, v2: LongInt;
  begin
    case PC of
      3420: goto B3420;
    else D.Trap('invalid continuation') end;
  B3420:
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(19)] := v1;
    D.Words[D.Global(24)] := 2147483520;
    D.Words[D.Global(25)] := 2147483520;
    D.Words[D.Global(27)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(28)] := v2;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(13)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    128..195: Routine14;
    196..220: Routine15;
    221..251: Routine16;
    252..538: Routine17;
    541..837: Routine18;
    838..1021: Routine19;
    1022..1125: Routine20;
    1127..1334: Routine21;
    1335..1419: Routine2;
    1426..1574: Routine22;
    1600..1656: Routine1;
    1657..1665: Routine23;
    1690..2066: Routine11;
    2069..2089: Routine4;
    2091..2462: Routine3;
    2464..2465: Routine3_1;
    2468..2480: Routine24;
    2481..2879: Routine25;
    2880..2967: Routine26;
    2968..2994: Routine27;
    2995..2995: Routine28;
    2996..3074: Routine29;
    3078..3124: Routine30;
    3125..3176: Routine31;
    3177..3193: Routine5;
    3194..3212: Routine7;
    3213..3271: Routine6;
    3274..3286: Routine8;
    3287..3306: Routine9;
    3307..3314: Routine10;
    3315..3366: Routine12;
    3367..3419: Routine13;
    3420..3420: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

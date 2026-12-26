unit ExAot230_sk86;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/sk86.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init230(var Image: TCodeModule);
procedure Run230(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init230(var Image: TCodeModule);
  const DataBytes: array[0..2107] of Byte = (
    115,107,56,54,0,0,0,0,32,32,32,32,32,0,0,0,37,115,92,110,0,0,0,0,32,32,32,32,32,0,0,0,
    37,48,50,100,45,37,48,50,100,45,37,48,50,100,32,37,48,50,100,58,37,48,50,100,46,37,48,50,100,0,0,0,
    37,115,0,0,37,115,0,0,37,45,49,48,46,56,115,0,37,45,53,46,53,115,61,0,73,78,84,32,32,32,0,0,
    117,32,73,78,84,32,0,0,66,79,79,76,32,32,0,0,67,72,65,82,32,32,0,0,66,73,84,83,32,32,0,0,
    82,69,65,76,32,32,0,0,65,68,68,82,32,32,0,0,87,79,82,68,32,32,0,0,78,65,78,32,32,32,0,0,
    37,51,35,104,32,32,32,0,29,2,0,0,35,2,0,0,249,1,0,0,11,2,0,0,23,2,0,0,5,2,0,0,
    17,2,0,0,48,2,0,0,255,1,0,0,48,2,0,0,48,2,0,0,48,2,0,0,48,2,0,0,48,2,0,0,
    48,2,0,0,48,2,0,0,48,2,0,0,48,2,0,0,48,2,0,0,48,2,0,0,48,2,0,0,48,2,0,0,
    48,2,0,0,48,2,0,0,48,2,0,0,48,2,0,0,48,2,0,0,48,2,0,0,48,2,0,0,48,2,0,0,
    41,2,0,0,116,121,112,101,0,0,0,0,98,97,115,101,0,0,0,0,32,0,0,0,39,37,115,39,0,0,0,0,
    37,51,100,32,32,0,0,0,37,51,36,35,104,32,32,0,37,51,36,35,104,32,32,0,111,112,116,105,111,110,115,32,
    91,37,100,93,58,32,0,0,32,37,48,56,104,32,0,0,32,91,32,0,105,109,109,32,32,37,36,56,104,0,0,0,
    97,98,115,32,32,37,100,91,37,100,93,0,103,108,111,32,32,100,115,91,37,100,93,0,115,116,114,32,32,100,115,91,
    37,100,93,0,108,111,99,32,32,115,115,91,98,112,37,43,100,93,44,32,108,118,108,32,37,100,0,0,103,108,111,32,
    32,100,115,91,37,100,93,44,32,105,109,109,32,37,100,0,108,111,99,32,32,115,115,91,98,112,37,43,100,93,44,32,
    108,118,108,32,37,100,44,32,105,109,109,32,37,100,0,0,103,108,111,94,32,100,115,91,37,100,93,91,37,100,93,0,
    108,111,99,94,32,115,115,91,98,112,37,43,100,93,91,37,100,93,44,32,108,118,108,32,37,100,0,0,112,114,109,50,
    32,37,100,44,32,108,118,108,32,37,100,0,112,114,109,52,32,37,100,44,32,108,118,108,32,37,100,0,112,114,109,56,
    32,37,100,44,32,108,118,108,32,37,100,0,112,114,109,94,32,37,100,44,37,100,44,32,108,118,108,32,37,100,0,0,
    42,42,42,42,42,32,37,100,32,42,42,42,42,42,0,0,32,93,32,0,35,3,0,0,50,3,0,0,68,3,0,0,
    83,3,0,0,98,3,0,0,117,3,0,0,136,3,0,0,158,3,0,0,176,3,0,0,198,3,0,0,216,3,0,0,
    234,3,0,0,252,3,0,0,91,32,42,42,42,32,37,100,32,42,42,42,32,93,0,0,91,32,42,42,42,32,37,100,
    32,42,42,42,32,93,0,0,32,91,32,115,122,61,37,100,44,32,115,103,61,37,100,32,93,0,0,0,91,32,42,42,
    42,32,37,100,32,42,42,42,32,93,0,0,91,32,109,111,100,61,37,100,32,111,102,115,61,37,100,32,108,101,118,61,
    37,100,32,110,111,61,37,100,32,108,111,99,95,115,122,61,37,100,32,101,120,112,111,114,116,61,37,100,32,115,108,105,
    110,107,61,37,100,32,93,32,0,0,0,0,91,32,42,42,42,32,37,100,32,42,42,42,32,93,0,0,91,32,110,111,
    32,37,50,100,44,32,111,102,115,32,37,52,100,93,0,0,91,32,112,114,99,61,37,100,32,103,108,111,61,37,100,32,
    105,110,105,61,37,100,32,109,103,61,37,100,32,116,97,105,108,61,37,100,32,93,0,0,71,76,79,66,65,76,83,58,
    32,0,0,0,32,37,48,50,104,0,0,0,67,79,68,69,58,32,0,0,32,37,48,50,104,0,0,0,77,71,76,79,
    58,32,0,0,32,37,100,44,37,100,32,0,91,32,42,42,42,32,37,100,32,42,42,42,32,93,0,0,100,101,102,0,
    105,109,112,0,112,114,111,103,0,0,0,0,42,37,100,42,0,0,0,0,73,77,80,79,82,84,32,37,115,32,37,115,
    59,32,0,0,40,42,32,37,115,46,32,0,32,42,41,0,98,6,0,0,106,6,0,0,114,6,0,0,68,69,70,73,
    78,73,84,73,79,78,32,0,73,77,80,76,69,77,69,78,84,65,84,73,79,78,32,0,37,100,32,0,77,79,68,85,
    76,69,32,37,115,59,32,0,40,42,32,37,115,46,32,0,32,42,41,0,221,6,0,0,231,6,0,0,254,6,0,0,
    123,0,0,0,44,0,0,0,118,97,114,0,115,101,113,0,82,79,0,0,37,100,0,0,125,32,32,0,77,7,0,0,
    84,7,0,0,91,7,0,0,101,110,117,109,116,121,112,101,0,0,0,0,114,97,110,103,101,0,0,0,110,101,119,32,
    114,97,110,103,101,0,0,0,97,114,114,97,121,0,0,0,105,110,100,101,120,61,37,51,35,104,32,0,111,112,101,110,
    97,114,114,0,100,121,110,97,114,114,0,0,100,105,109,0,112,111,105,110,116,101,114,0,114,101,99,111,114,100,0,0,
    115,101,116,0,112,114,111,99,116,121,112,101,0,0,0,0,102,117,110,99,116,121,112,101,0,0,0,0,104,105,100,100,
    101,110,0,0,108,105,110,107,97,103,101,0,112,116,114,61,37,51,35,104,32,32,0,0,112,97,114,109,0,0,0,0,
    102,105,101,108,100,0,0,0,101,110,117,109,0,0,0,0,109,111,100,110,111,0,0,0,99,111,110,115,116,0,0,0,
    109,111,100,110,111,0,0,0,118,97,114,0,112,114,111,99,0,0,0,0,112,110,111,0,116,121,112,101,0,0,0,0,
    109,111,100,110,111,0,0,0,109,111,100,117,108,101,0,0,109,111,100,110,111,0,0,0,101,110,100,112,114,111,99,0,
    112,110,111,0,101,110,100,109,111,100,32,0,109,111,100,110,111,0,0,0,112,97,99,107,101,100,32,0,120,112,111,115,
    0,0,0,0,99,111,100,101,61,91,37,51,36,35,104,44,37,52,36,35,104,93,32,32,116,101,120,116,61,91,37,52,
    100,44,37,50,100,93,0,0,101,110,100,95,67,85,0,0,238,197,203,207,210,210,197,203,212,206,217,202,32,212,197,199,
    32,215,32,211,201,205,198,193,202,204,197,58,32,37,35,104,92,110,0,0,169,7,0,0,179,7,0,0,201,7,0,0,
    226,7,0,0,250,7,0,0,2,8,0,0,11,8,0,0,22,8,0,0,30,8,0,0,39,8,0,0,47,8,0,0,
    235,7,0,0,63,9,0,0,190,7,0,0,63,9,0,0,63,9,0,0,119,8,0,0,63,9,0,0,63,9,0,0,
    99,8,0,0,140,8,0,0,157,8,0,0,178,8,0,0,197,8,0,0,63,9,0,0,63,9,0,0,63,9,0,0,
    63,9,0,0,63,9,0,0,63,9,0,0,63,9,0,0,63,9,0,0,69,8,0,0,85,8,0,0,63,9,0,0,
    63,9,0,0,63,9,0,0,63,9,0,0,63,9,0,0,63,9,0,0,63,9,0,0,63,9,0,0,63,9,0,0,
    63,9,0,0,63,9,0,0,63,9,0,0,63,9,0,0,63,9,0,0,215,8,0,0,63,9,0,0,63,9,0,0,
    0,9,0,0,234,8,0,0,220,8,0,0,51,9,0,0,248,8,0,0,238,197,203,207,210,210,197,203,212,206,217,202,
    32,218,193,199,207,204,207,215,207,203,32,211,201,205,198,193,202,204,193,32,37,115,92,110,0,0,0,0,240,242,229,228,
    245,240,242,229,246,228,229,238,233,229,58,32,238,197,203,207,210,210,197,203,212,206,193,209,32,215,197,210,211,201,209,32,
    211,201,205,198,193,202,204,193,32,37,115,32,40,37,100,32,215,205,197,211,212,207,32,37,100,41,92,110,0,0,0,0,
    215,197,210,211,201,209,32,211,201,205,198,193,202,204,193,58,32,37,100,92,110,0,0,0,238,197,203,207,210,210,197,203,
    212,206,217,202,32,218,193,199,207,204,207,215,207,203,32,211,201,205,198,193,202,204,193,32,37,115,92,110,0,0,0,0,
    92,110,0,0,114,101,102,0,115,121,109,0,37,115,46,37,115,0,0,0,114,0,0,0,37,115,32,37,37,115,92,110,
    0,0,0,0,37,115,32,37,37,115,92,110,0,0,0,0,213,9,0,0,140,0,0,0,150,0,0,0,158,0,0,0,
    167,0,0,0,216,0,0,0,2,1,0,0,30,1,0,0,51,1,0,0,90,1,0,0,179,1,0,0,196,1,0,0,
    213,1,0,0,230,1,0,0,61,2,0,0,69,2,0,0,77,2,0,0,126,2,0,0,143,2,0,0,165,2,0,0,
    190,2,0,0,208,2,0,0,213,2,0,0,8,3,0,0,41,4,0,0,61,4,0,0,101,4,0,0,163,4,0,0,
    233,4,0,0,29,5,0,0,64,6,0,0,188,6,0,0,35,7,0,0,129,7,0,0,85,9,0,0,10,0,0,0,
    2,0,0,0,6,0,0,0,64,0,0,0,4,0,0,0,64,0,0,0,3,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'sk86'; Path := Name+'.pas';
    Pool := 484; Procs := 35; Code := Procs;
    Multi := 4; Extra := 194;
    Globals := 23; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 233;
    Imports[2].Target := 45;
    Imports[3].Target := 41;
    Imports[4].Target := 36;
    Imports[5].Target := 43;
    Imports[6].Target := 34;
    Imports[7].Target := 46;
    Imports[8].Target := 235;
  end end;

procedure Run230(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B140, B148;
  var v1, v2: LongInt;
  begin
    case PC of
      140: goto B140;
      148: goto B148;
    else D.Trap('invalid continuation') end;
  B140:
    D.Reserve(1);
    v1 := D.Words[D.Global(2)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 148;
    D.Invoke(D.Target(5),36);
    Exit;
  B148:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B150, B151, B153;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      150: goto B150;
      151: goto B151;
      153: goto B153;
    else D.Trap('invalid continuation') end;
  B150:
    PC := 151;
    D.Enter(1,D.Frame^);
    Exit;
  B151:
    D.SaveValues();
    PC := 153;
    D.Enter(1,D.Frame^);
    Exit;
  B153:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B158, B159, B161;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      158: goto B158;
      159: goto B159;
      161: goto B161;
    else D.Trap('invalid continuation') end;
  B158:
    PC := 159;
    D.Enter(2,D.Frame^);
    Exit;
  B159:
    D.SaveValues();
    PC := 161;
    D.Enter(2,D.Frame^);
    Exit;
  B161:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(RolDWord(Cardinal(v2),16 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B167, B170, B176, B181, B185, B186, B187, B192, B193, B195, B200, B201, B202, B207, B208, B209, B212, B215;
  var v1, v2: LongInt;
  begin
    case PC of
      167: goto B167;
      170: goto B170;
      176: goto B176;
      181: goto B181;
      185: goto B185;
      186: goto B186;
      187: goto B187;
      192: goto B192;
      193: goto B193;
      195: goto B195;
      200: goto B200;
      201: goto B201;
      202: goto B202;
      207: goto B207;
      208: goto B208;
      209: goto B209;
      212: goto B212;
      215: goto B215;
    else D.Trap('invalid continuation') end;
  B167:
    D.Reserve(1);
    PC := 170;
    D.Enter(1,D.Frame^);
    Exit;
  B170:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 >= 8);
    if v2=0 then begin D.Step(181); goto B181 end else begin D.Step(176); goto B176 end;
  B176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (128));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(187); goto B187 end else begin D.Step(185); goto B185 end;
  B185:
    PC := 186;
    D.Enter(1,D.Frame^);
    Exit;
  B186:
    D.ReturnFrame();
    Exit;
  B187:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(195); goto B195 end else begin D.Step(192); goto B192 end;
  B192:
    PC := 193;
    D.Enter(1,D.Frame^);
    Exit;
  B193:
    v1 := D.Argument();
    v2 := -(v1);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(202); goto B202 end else begin D.Step(200); goto B200 end;
  B200:
    PC := 201;
    D.Enter(2,D.Frame^);
    Exit;
  B201:
    D.ReturnFrame();
    Exit;
  B202:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(209); goto B209 end else begin D.Step(207); goto B207 end;
  B207:
    PC := 208;
    D.Enter(3,D.Frame^);
    Exit;
  B208:
    D.ReturnFrame();
    Exit;
  B209:
    D.Trap('TRAP 72');
    Exit;
  B212:
    D.Trap('TRAP 70');
    Exit;
  B215:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B216, B223, B224, B229, B232, B239, B245, B248, B251;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      216: goto B216;
      223: goto B223;
      224: goto B224;
      229: goto B229;
      232: goto B232;
      239: goto B239;
      245: goto B245;
      248: goto B248;
      251: goto B251;
    else D.Trap('invalid continuation') end;
  B216:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    PC := 223;
    D.Enter(1,D.Frame^);
    Exit;
  B223:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(224); goto B224 end;
  B224:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(245); goto B245 end else begin D.Step(229); goto B229 end;
  B229:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(245); goto B245 end else begin D.Step(232); goto B232 end;
  B232:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    PC := 239;
    D.Enter(1,D.Frame^);
    Exit;
  B239:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(224); goto B224 end;
  B245:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(251); goto B251 end else begin D.Step(248); goto B248 end;
  B248:
    D.Trap('TRAP 72');
    Exit;
  B251:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B258, B283;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      258: goto B258;
      283: goto B283;
    else D.Trap('invalid continuation') end;
  B258:
    D.Words[D.Global(9)] := 32;
    D.Words[D.Global(7)] := 0;
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Global(7);
    v4 := D.Pool()+2;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 283;
    D.Invoke(D.Target(3),6);
    Exit;
  B283:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B286, B304;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      286: goto B286;
      304: goto B304;
    else D.Trap('invalid continuation') end;
  B286:
    D.SaveValues();
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Global(7);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 304;
    D.Invoke(D.Target(3),6);
    Exit;
  B304:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B307, B319, B343;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      307: goto B307;
      319: goto B319;
      343: goto B343;
    else D.Trap('invalid continuation') end;
  B307:
    v1 := D.Pool()+4;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 319;
    D.Invoke(D.Target(6),12);
    Exit;
  B319:
    D.Release(1);
    D.Words[D.Global(7)] := 0;
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Global(7);
    v4 := D.Pool()+6;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 343;
    D.Invoke(D.Target(3),6);
    Exit;
  B343:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B346, B374, B420, B432;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      346: goto B346;
      374: goto B374;
      420: goto B420;
      432: goto B432;
    else D.Trap('invalid continuation') end;
  B346:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Check(D.Frame^+6);
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Check(D.Frame^+7);
    v7 := D.Check(D.Frame^+8);
    v8 := D.Check(D.Frame^+9);
    v9 := D.Check(D.Frame^+10);
    v10 := D.Check(D.Frame^+11);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 374;
    D.Invoke(D.Target(4),9);
    Exit;
  B374:
    D.Release(2);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+8;
    D.ResultWord(v4);
    D.ResultWord(29);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := KronosDivide(v8,100,kdMod);
    D.Words[D.Check(Int64(v5)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v5)+5)] := v12;
    D.RestoreValues(v5);
    D.ResultWord(5);
    PC := 420;
    D.Invoke(D.Target(3),4);
    Exit;
  B420:
    D.Release(8);
    v1 := D.Pool()+16;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 432;
    D.Enter(7,D.Frame^);
    Exit;
  B432:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B435, B449;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      435: goto B435;
      449: goto B449;
    else D.Trap('invalid continuation') end;
  B435:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+17;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 449;
    D.Enter(7,D.Frame^);
    Exit;
  B449:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B452, B466;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      452: goto B452;
      466: goto B466;
    else D.Trap('invalid continuation') end;
  B452:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+18;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 466;
    D.Enter(7,D.Frame^);
    Exit;
  B466:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B469, B483;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      469: goto B469;
      483: goto B483;
    else D.Trap('invalid continuation') end;
  B469:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+20;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 483;
    D.Enter(7,D.Frame^);
    Exit;
  B483:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B486, B502, B505, B510, B511, B516, B517, B522, B523, B528, B529, B534, B535, B540, B541, B546, B547, B552, B553, B558, B559, B560, B570;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      486: goto B486;
      502: goto B502;
      505: goto B505;
      510: goto B510;
      511: goto B511;
      516: goto B516;
      517: goto B517;
      522: goto B522;
      523: goto B523;
      528: goto B528;
      529: goto B529;
      534: goto B534;
      535: goto B535;
      540: goto B540;
      541: goto B541;
      546: goto B546;
      547: goto B547;
      552: goto B552;
      553: goto B553;
      558: goto B558;
      559: goto B559;
      560: goto B560;
      570: goto B570;
    else D.Trap('invalid continuation') end;
  B486:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+42;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord((v4>=0) and (v4<=30));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(559); goto B559 end else begin D.Step(502); goto B502 end;
  B502:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B505:
    v1 := D.Pool()+22;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 510;
    D.Enter(10,D.Frame^);
    Exit;
  B510:
    D.ReturnFrame();
    Exit;
  B511:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 516;
    D.Enter(10,D.Frame^);
    Exit;
  B516:
    D.ReturnFrame();
    Exit;
  B517:
    v1 := D.Pool()+26;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 522;
    D.Enter(10,D.Frame^);
    Exit;
  B522:
    D.ReturnFrame();
    Exit;
  B523:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 528;
    D.Enter(10,D.Frame^);
    Exit;
  B528:
    D.ReturnFrame();
    Exit;
  B529:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 534;
    D.Enter(10,D.Frame^);
    Exit;
  B534:
    D.ReturnFrame();
    Exit;
  B535:
    v1 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 540;
    D.Enter(10,D.Frame^);
    Exit;
  B540:
    D.ReturnFrame();
    Exit;
  B541:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 546;
    D.Enter(10,D.Frame^);
    Exit;
  B546:
    D.ReturnFrame();
    Exit;
  B547:
    v1 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 552;
    D.Enter(10,D.Frame^);
    Exit;
  B552:
    D.ReturnFrame();
    Exit;
  B553:
    v1 := D.Pool()+38;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 558;
    D.Enter(10,D.Frame^);
    Exit;
  B558:
    D.ReturnFrame();
    Exit;
  B559:
    v1 := D.Argument();
    begin D.Step(560); goto B560 end;
  B560:
    v1 := D.Pool()+40;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 570;
    D.Enter(7,D.Frame^);
    Exit;
  B570:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B573, B578, B579, B580;
  var v1: LongInt;
  begin
    case PC of
      573: goto B573;
      578: goto B578;
      579: goto B579;
      580: goto B580;
    else D.Trap('invalid continuation') end;
  B573:
    v1 := D.Pool()+73;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 578;
    D.Enter(12,D.Frame^);
    Exit;
  B578:
    PC := 579;
    D.Enter(4,D.Frame^);
    Exit;
  B579:
    PC := 580;
    D.Enter(13,D.Frame^);
    Exit;
  B580:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B581, B586, B587, B588;
  var v1: LongInt;
  begin
    case PC of
      581: goto B581;
      586: goto B586;
      587: goto B587;
      588: goto B588;
    else D.Trap('invalid continuation') end;
  B581:
    v1 := D.Pool()+75;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 586;
    D.Enter(12,D.Frame^);
    Exit;
  B586:
    PC := 587;
    D.Enter(4,D.Frame^);
    Exit;
  B587:
    PC := 588;
    D.Enter(13,D.Frame^);
    Exit;
  B588:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B589, B598, B606, B626, B637;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      589: goto B589;
      598: goto B598;
      606: goto B606;
      626: goto B626;
      637: goto B637;
    else D.Trap('invalid continuation') end;
  B589:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 598;
    D.Invoke(D.Target(3),1);
    Exit;
  B598:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(637); goto B637 end else begin D.Step(606); goto B606 end;
  B606:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Global(7);
    v4 := D.Pool()+77;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 626;
    D.Invoke(D.Target(3),6);
    Exit;
  B626:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(606); goto B606 end else begin D.Step(637); goto B637 end;
  B637:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B638, B642, B652;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      638: goto B638;
      642: goto B642;
      652: goto B652;
    else D.Trap('invalid continuation') end;
  B638:
    D.ResultWord(54);
    PC := 642;
    D.Enter(16,D.Frame^);
    Exit;
  B642:
    v1 := D.Pool()+78;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 652;
    D.Enter(7,D.Frame^);
    Exit;
  B652:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B655, B662, B670, B674;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      655: goto B655;
      662: goto B662;
      670: goto B670;
      674: goto B674;
    else D.Trap('invalid continuation') end;
  B655:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 662;
    D.Enter(12,D.Frame^);
    Exit;
  B662:
    v1 := D.Pool()+80;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 670;
    D.Enter(4,D.Frame^);
    Exit;
  B670:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 674;
    D.Enter(7,D.Frame^);
    Exit;
  B674:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B677, B693, B698;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      677: goto B677;
      693: goto B693;
      698: goto B698;
    else D.Trap('invalid continuation') end;
  B677:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(7)] := 0;
    v3 := D.Pool()+82;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Global(9)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 693;
    D.Enter(7,D.Frame^);
    Exit;
  B693:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 698;
    D.Enter(11,D.Frame^);
    Exit;
  B698:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B702, B714;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      702: goto B702;
      714: goto B714;
    else D.Trap('invalid continuation') end;
  B702:
    D.Words[D.Global(7)] := 0;
    v1 := D.Pool()+84;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 714;
    D.Enter(7,D.Frame^);
    Exit;
  B714:
    D.Release(1);
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B720, B724;
  var v1: LongInt;
  begin
    case PC of
      720: goto B720;
      724: goto B724;
    else D.Trap('invalid continuation') end;
  B720:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 724;
    D.Enter(5,D.Frame^);
    Exit;
  B724:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B725, B728, B730, B740, B743, B752, B760, B764, B775;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      725: goto B725;
      728: goto B728;
      730: goto B730;
      740: goto B740;
      743: goto B743;
      752: goto B752;
      760: goto B760;
      764: goto B764;
      775: goto B775;
    else D.Trap('invalid continuation') end;
  B725:
    D.Reserve(3);
    PC := 728;
    D.Enter(1,D.Frame^);
    Exit;
  B728:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 730;
    D.Enter(8,D.Frame^);
    Exit;
  B730:
    v1 := D.Pool()+86;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 740;
    D.Enter(7,D.Frame^);
    Exit;
  B740:
    D.Release(1);
    PC := 743;
    D.Enter(8,D.Frame^);
    Exit;
  B743:
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(775); goto B775 end else begin D.Step(752); goto B752 end;
  B752:
    v1 := D.Pool()+90;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 760;
    D.Enter(4,D.Frame^);
    Exit;
  B760:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 764;
    D.Enter(7,D.Frame^);
    Exit;
  B764:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(752); goto B752 end else begin D.Step(775); goto B775 end;
  B775:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B776, B791, B800, B803, B814, B818, B832, B836, B847, B851, B862, B866, B881, B885, B900, B904, B922, B926, B940, B944, B962, B966, B980, B984, B998, B1002, B1016, B1020, B1038, B1042, B1054, B1056, B1064;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      776: goto B776;
      791: goto B791;
      800: goto B800;
      803: goto B803;
      814: goto B814;
      818: goto B818;
      832: goto B832;
      836: goto B836;
      847: goto B847;
      851: goto B851;
      862: goto B862;
      866: goto B866;
      881: goto B881;
      885: goto B885;
      900: goto B900;
      904: goto B904;
      922: goto B922;
      926: goto B926;
      940: goto B940;
      944: goto B944;
      962: goto B962;
      966: goto B966;
      980: goto B980;
      984: goto B984;
      998: goto B998;
      1002: goto B1002;
      1016: goto B1016;
      1020: goto B1020;
      1038: goto B1038;
      1042: goto B1042;
      1054: goto B1054;
      1056: goto B1056;
      1064: goto B1064;
    else D.Trap('invalid continuation') end;
  B776:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+157;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+92;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 791;
    D.Enter(7,D.Frame^);
    Exit;
  B791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=12));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1042); goto B1042 end else begin D.Step(800); goto B800 end;
  B800:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B803:
    v1 := D.Pool()+93;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 814;
    D.Enter(7,D.Frame^);
    Exit;
  B814:
    D.Release(1);
    begin D.Step(1056); goto B1056 end;
  B818:
    v1 := D.Pool()+96;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 832;
    D.Enter(7,D.Frame^);
    Exit;
  B832:
    D.Release(2);
    begin D.Step(1056); goto B1056 end;
  B836:
    v1 := D.Pool()+99;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 847;
    D.Enter(7,D.Frame^);
    Exit;
  B847:
    D.Release(1);
    begin D.Step(1056); goto B1056 end;
  B851:
    v1 := D.Pool()+102;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 862;
    D.Enter(7,D.Frame^);
    Exit;
  B862:
    D.Release(1);
    begin D.Step(1056); goto B1056 end;
  B866:
    v1 := D.Pool()+105;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 881;
    D.Enter(7,D.Frame^);
    Exit;
  B881:
    D.Release(2);
    begin D.Step(1056); goto B1056 end;
  B885:
    v1 := D.Pool()+111;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 900;
    D.Enter(7,D.Frame^);
    Exit;
  B900:
    D.Release(2);
    begin D.Step(1056); goto B1056 end;
  B904:
    v1 := D.Pool()+116;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 922;
    D.Enter(7,D.Frame^);
    Exit;
  B922:
    D.Release(3);
    begin D.Step(1056); goto B1056 end;
  B926:
    v1 := D.Pool()+124;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 940;
    D.Enter(7,D.Frame^);
    Exit;
  B940:
    D.Release(2);
    begin D.Step(1056); goto B1056 end;
  B944:
    v1 := D.Pool()+128;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 962;
    D.Enter(7,D.Frame^);
    Exit;
  B962:
    D.Release(3);
    begin D.Step(1056); goto B1056 end;
  B966:
    v1 := D.Pool()+135;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 980;
    D.Enter(7,D.Frame^);
    Exit;
  B980:
    D.Release(2);
    begin D.Step(1056); goto B1056 end;
  B984:
    v1 := D.Pool()+139;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 998;
    D.Enter(7,D.Frame^);
    Exit;
  B998:
    D.Release(2);
    begin D.Step(1056); goto B1056 end;
  B1002:
    v1 := D.Pool()+143;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1016;
    D.Enter(7,D.Frame^);
    Exit;
  B1016:
    D.Release(2);
    begin D.Step(1056); goto B1056 end;
  B1020:
    v1 := D.Pool()+147;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1038;
    D.Enter(7,D.Frame^);
    Exit;
  B1038:
    D.Release(3);
    begin D.Step(1056); goto B1056 end;
  B1042:
    v1 := D.Argument();
    v2 := D.Pool()+152;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Store(v5);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1054;
    D.Enter(7,D.Frame^);
    Exit;
  B1054:
    D.Release(1);
    begin D.Step(1056); goto B1056 end;
  B1056:
    v1 := D.Pool()+156;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1064;
    D.Enter(7,D.Frame^);
    Exit;
  B1064:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1065, B1068, B1073, B1079, B1084;
  var v1, v2: LongInt;
  begin
    case PC of
      1065: goto B1065;
      1068: goto B1068;
      1073: goto B1073;
      1079: goto B1079;
      1084: goto B1084;
    else D.Trap('invalid continuation') end;
  B1065:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1068); goto B1068 end;
  B1068:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1084); goto B1084 end else begin D.Step(1073); goto B1073 end;
  B1073:
    v1 := D.Words[D.Global(2)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1079;
    D.Invoke(D.Target(5),36);
    Exit;
  B1079:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1068); goto B1068 end;
  B1084:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1085, B1091, B1098, B1108, B1113, B1121, B1124;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1085: goto B1085;
      1091: goto B1091;
      1098: goto B1098;
      1108: goto B1108;
      1113: goto B1113;
      1121: goto B1121;
      1124: goto B1124;
    else D.Trap('invalid continuation') end;
  B1085:
    D.Reserve(2);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1091;
    D.Enter(4,D.Frame^);
    Exit;
  B1091:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 <> 16);
    if v2=0 then begin D.Step(1113); goto B1113 end else begin D.Step(1098); goto B1098 end;
  B1098:
    v1 := D.Pool()+170;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1108;
    D.Enter(7,D.Frame^);
    Exit;
  B1108:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1113;
    D.Enter(24,D.Frame^);
    Exit;
  B1113:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 1121;
    D.Invoke(D.Target(5),34);
    Exit;
  B1121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1124;
    D.Enter(23,D.Frame^);
    Exit;
  B1124:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1125, B1131, B1138, B1148, B1153, B1161, B1164, B1169, B1184;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1125: goto B1125;
      1131: goto B1131;
      1138: goto B1138;
      1148: goto B1148;
      1153: goto B1153;
      1161: goto B1161;
      1164: goto B1164;
      1169: goto B1169;
      1184: goto B1184;
    else D.Trap('invalid continuation') end;
  B1125:
    D.Reserve(2);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1131;
    D.Enter(4,D.Frame^);
    Exit;
  B1131:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 <> 40);
    if v2=0 then begin D.Step(1153); goto B1153 end else begin D.Step(1138); goto B1138 end;
  B1138:
    v1 := D.Pool()+174;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1148;
    D.Enter(7,D.Frame^);
    Exit;
  B1148:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1153;
    D.Enter(24,D.Frame^);
    Exit;
  B1153:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(40);
    PC := 1161;
    D.Invoke(D.Target(5),34);
    Exit;
  B1161:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1164;
    D.Enter(23,D.Frame^);
    Exit;
  B1164:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 1169;
    D.Enter(23,D.Frame^);
    Exit;
  B1169:
    v1 := D.Pool()+178;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1184;
    D.Enter(7,D.Frame^);
    Exit;
  B1184:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1187, B1193, B1200, B1210, B1215, B1223, B1224, B1254;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1187: goto B1187;
      1193: goto B1193;
      1200: goto B1200;
      1210: goto B1210;
      1215: goto B1215;
      1223: goto B1223;
      1224: goto B1224;
      1254: goto B1254;
    else D.Trap('invalid continuation') end;
  B1187:
    D.Reserve(2);
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1193;
    D.Enter(4,D.Frame^);
    Exit;
  B1193:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 <> 28);
    if v2=0 then begin D.Step(1215); goto B1215 end else begin D.Step(1200); goto B1200 end;
  B1200:
    v1 := D.Pool()+183;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1210;
    D.Enter(7,D.Frame^);
    Exit;
  B1210:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1215;
    D.Enter(24,D.Frame^);
    Exit;
  B1215:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(28);
    PC := 1223;
    D.Invoke(D.Target(5),34);
    Exit;
  B1223:
    PC := 1224;
    D.Enter(8,D.Frame^);
    Exit;
  B1224:
    v1 := D.Pool()+187;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    D.Store(v12);
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    D.Store(v14);
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+6)];
    D.Store(v16);
    D.ResultWord(v1);
    D.ResultWord(60);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 1254;
    D.Enter(7,D.Frame^);
    Exit;
  B1254:
    D.Release(7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1257, B1263, B1269, B1279, B1284, B1291, B1306;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1257: goto B1257;
      1263: goto B1263;
      1269: goto B1269;
      1279: goto B1279;
      1284: goto B1284;
      1291: goto B1291;
      1306: goto B1306;
    else D.Trap('invalid continuation') end;
  B1257:
    D.Reserve(2);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1263;
    D.Enter(4,D.Frame^);
    Exit;
  B1263:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 <> 12);
    if v2=0 then begin D.Step(1284); goto B1284 end else begin D.Step(1269); goto B1269 end;
  B1269:
    v1 := D.Pool()+203;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1279;
    D.Enter(7,D.Frame^);
    Exit;
  B1279:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1284;
    D.Enter(24,D.Frame^);
    Exit;
  B1284:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 1291;
    D.Invoke(D.Target(5),34);
    Exit;
  B1291:
    v1 := D.Pool()+207;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1306;
    D.Enter(7,D.Frame^);
    Exit;
  B1306:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1309, B1321, B1322, B1329, B1337, B1363, B1373, B1378, B1391, B1404, B1407, B1415, B1418, B1423, B1437, B1447, B1453, B1454, B1462, B1465, B1470, B1484, B1494, B1500, B1501, B1509, B1512, B1517, B1559, B1570, B1579, B1580, B1583, B1584, B1594, B1599;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      1309: goto B1309;
      1321: goto B1321;
      1322: goto B1322;
      1329: goto B1329;
      1337: goto B1337;
      1363: goto B1363;
      1373: goto B1373;
      1378: goto B1378;
      1391: goto B1391;
      1404: goto B1404;
      1407: goto B1407;
      1415: goto B1415;
      1418: goto B1418;
      1423: goto B1423;
      1437: goto B1437;
      1447: goto B1447;
      1453: goto B1453;
      1454: goto B1454;
      1462: goto B1462;
      1465: goto B1465;
      1470: goto B1470;
      1484: goto B1484;
      1494: goto B1494;
      1500: goto B1500;
      1501: goto B1501;
      1509: goto B1509;
      1512: goto B1512;
      1517: goto B1517;
      1559: goto B1559;
      1570: goto B1570;
      1579: goto B1579;
      1580: goto B1580;
      1583: goto B1583;
      1584: goto B1584;
      1594: goto B1594;
      1599: goto B1599;
    else D.Trap('invalid continuation') end;
  B1309:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v3;
    PC := 1321;
    D.Enter(8,D.Frame^);
    Exit;
  B1321:
    PC := 1322;
    D.Enter(4,D.Frame^);
    Exit;
  B1322:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 16);
    if v2=0 then begin D.Step(1584); goto B1584 end else begin D.Step(1329); goto B1329 end;
  B1329:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 1337;
    D.Invoke(D.Target(5),34);
    Exit;
  B1337:
    v1 := D.Pool()+212;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) - (16));
    D.Store(v12);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1363;
    D.Enter(7,D.Frame^);
    Exit;
  B1363:
    D.Release(5);
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],16);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(1580); goto B1580 end else begin D.Step(1373); goto B1373 end;
  B1373:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1580); goto B1580 end else begin D.Step(1378); goto B1378 end;
  B1378:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1391;
    D.Invoke(D.Target(9),3);
    Exit;
  B1391:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1404;
    D.Invoke(D.Target(5),34);
    Exit;
  B1404:
    D.Words[D.Check(D.Frame^+9)] := 0;
    PC := 1407;
    D.Enter(8,D.Frame^);
    Exit;
  B1407:
    v1 := D.Pool()+222;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1415;
    D.Enter(7,D.Frame^);
    Exit;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1418); goto B1418 end;
  B1418:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1447); goto B1447 end else begin D.Step(1423); goto B1423 end;
  B1423:
    v1 := D.Pool()+225;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1437;
    D.Enter(7,D.Frame^);
    Exit;
  B1437:
    D.Release(1);
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1418); goto B1418 end;
  B1447:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1494); goto B1494 end else begin D.Step(1453); goto B1453 end;
  B1453:
    PC := 1454;
    D.Enter(8,D.Frame^);
    Exit;
  B1454:
    v1 := D.Pool()+227;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1462;
    D.Enter(7,D.Frame^);
    Exit;
  B1462:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1465); goto B1465 end;
  B1465:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1494); goto B1494 end else begin D.Step(1470); goto B1470 end;
  B1470:
    v1 := D.Pool()+229;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1484;
    D.Enter(7,D.Frame^);
    Exit;
  B1484:
    D.Release(1);
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1465); goto B1465 end;
  B1494:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1570); goto B1570 end else begin D.Step(1500); goto B1500 end;
  B1500:
    PC := 1501;
    D.Enter(8,D.Frame^);
    Exit;
  B1501:
    v1 := D.Pool()+231;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1509;
    D.Enter(7,D.Frame^);
    Exit;
  B1509:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1512); goto B1512 end;
  B1512:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1570); goto B1570 end else begin D.Step(1517); goto B1517 end;
  B1517:
    v1 := D.Pool()+233;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+8)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v7,v9)];
    v12 := LongInt(Cardinal(v11) shl (8 and 31));
    v13 := LongInt(Int64(v6) + (v12));
    D.Store(v13);
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := LongInt(Int64(v15) + (4));
    v17 := D.Words[D.Check(D.Frame^+8)];
    if (v16<0) or (v16>v17) then D.Trap('range');
    v18 := D.Bytes[D.ByteIndex(v14,v16)];
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := LongInt(Int64(v20) + (5));
    v22 := D.Words[D.Check(D.Frame^+8)];
    if (v21<0) or (v21>v22) then D.Trap('range');
    v23 := D.Bytes[D.ByteIndex(v19,v21)];
    v24 := LongInt(Cardinal(v23) shl (8 and 31));
    v25 := LongInt(Int64(v18) + (v24));
    D.Store(v25);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1559;
    D.Enter(7,D.Frame^);
    Exit;
  B1559:
    D.Release(2);
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],8);
    v2 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1512); goto B1512 end;
  B1570:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1579;
    D.Invoke(D.Target(9),3);
    Exit;
  B1579:
    D.ReturnFrame();
    Exit;
  B1580:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1583;
    D.Enter(24,D.Frame^);
    Exit;
  B1583:
    D.ReturnFrame();
    Exit;
  B1584:
    v1 := D.Pool()+235;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1594;
    D.Enter(7,D.Frame^);
    Exit;
  B1594:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1599;
    D.Enter(24,D.Frame^);
    Exit;
  B1599:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1600, B1615, B1617, B1621, B1622, B1624, B1631, B1634, B1642, B1650, B1658, B1683, B1685, B1697, B1701, B1711, B1715, B1723;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1600: goto B1600;
      1615: goto B1615;
      1617: goto B1617;
      1621: goto B1621;
      1622: goto B1622;
      1624: goto B1624;
      1631: goto B1631;
      1634: goto B1634;
      1642: goto B1642;
      1650: goto B1650;
      1658: goto B1658;
      1683: goto B1683;
      1685: goto B1685;
      1697: goto B1697;
      1701: goto B1701;
      1711: goto B1711;
      1715: goto B1715;
      1723: goto B1723;
    else D.Trap('invalid continuation') end;
  B1600:
    D.Reserve(6);
    v1 := D.Pool()+252;
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v3;
    PC := 1615;
    D.Enter(20,D.Frame^);
    Exit;
  B1615:
    PC := 1617;
    D.Enter(21,D.Frame^);
    Exit;
  B1617:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1621;
    D.Enter(5,D.Frame^);
    Exit;
  B1621:
    PC := 1622;
    D.Enter(4,D.Frame^);
    Exit;
  B1622:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1624;
    D.Enter(1,D.Frame^);
    Exit;
  B1624:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1658); goto B1658 end else begin D.Step(1631); goto B1631 end;
  B1631:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1634:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+239;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1685); goto B1685 end;
  B1642:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+240;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1685); goto B1685 end;
  B1650:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+241;
    D.ForwardWords(v1,v2,2);
    begin D.Step(1685); goto B1685 end;
  B1658:
    v1 := D.Argument();
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 15;
    v5 := D.Pool()+243;
    D.ResultWord(v5);
    D.ResultWord(4);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 1683;
    D.Invoke(D.Target(3),4);
    Exit;
  B1683:
    D.Release(3);
    begin D.Step(1685); goto B1685 end;
  B1685:
    v1 := D.Pool()+245;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Global(4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1697;
    D.Enter(7,D.Frame^);
    Exit;
  B1697:
    D.Release(2);
    PC := 1701;
    D.Enter(28,D.Frame^);
    Exit;
  B1701:
    v1 := D.Pool()+249;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1711;
    D.Enter(7,D.Frame^);
    Exit;
  B1711:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1715;
    D.Enter(9,D.Frame^);
    Exit;
  B1715:
    v1 := D.Pool()+251;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1723;
    D.Enter(7,D.Frame^);
    Exit;
  B1723:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1724, B1740, B1744, B1745, B1747, B1754, B1757, B1765, B1767, B1775, B1777, B1788, B1790, B1800, B1804, B1814, B1818, B1826;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1724: goto B1724;
      1740: goto B1740;
      1744: goto B1744;
      1745: goto B1745;
      1747: goto B1747;
      1754: goto B1754;
      1757: goto B1757;
      1765: goto B1765;
      1767: goto B1767;
      1775: goto B1775;
      1777: goto B1777;
      1788: goto B1788;
      1790: goto B1790;
      1800: goto B1800;
      1804: goto B1804;
      1814: goto B1814;
      1818: goto B1818;
      1826: goto B1826;
    else D.Trap('invalid continuation') end;
  B1724:
    D.Reserve(4);
    v1 := D.Pool()+269;
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Global(8)] := 1;
    D.Words[D.Global(7)] := 0;
    PC := 1740;
    D.Enter(21,D.Frame^);
    Exit;
  B1740:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1744;
    D.Enter(5,D.Frame^);
    Exit;
  B1744:
    PC := 1745;
    D.Enter(4,D.Frame^);
    Exit;
  B1745:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1747;
    D.Enter(1,D.Frame^);
    Exit;
  B1747:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1777); goto B1777 end else begin D.Step(1754); goto B1754 end;
  B1754:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1757:
    v1 := D.Pool()+255;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1765;
    D.Enter(7,D.Frame^);
    Exit;
  B1765:
    begin D.Step(1790); goto B1790 end;
  B1767:
    v1 := D.Pool()+258;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1775;
    D.Enter(7,D.Frame^);
    Exit;
  B1775:
    begin D.Step(1790); goto B1790 end;
  B1777:
    v1 := D.Argument();
    v2 := D.Pool()+262;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1788;
    D.Enter(7,D.Frame^);
    Exit;
  B1788:
    D.Release(1);
    begin D.Step(1790); goto B1790 end;
  B1790:
    v1 := D.Pool()+263;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1800;
    D.Enter(7,D.Frame^);
    Exit;
  B1800:
    D.Release(1);
    PC := 1804;
    D.Enter(28,D.Frame^);
    Exit;
  B1804:
    v1 := D.Pool()+266;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1814;
    D.Enter(7,D.Frame^);
    Exit;
  B1814:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1818;
    D.Enter(9,D.Frame^);
    Exit;
  B1818:
    v1 := D.Pool()+268;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1826;
    D.Enter(7,D.Frame^);
    Exit;
  B1826:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B1827, B1836, B1842, B1847, B1852, B1855, B1860, B1866, B1869, B1874, B1876, B1881, B1883, B1888, B1890, B1901, B1903, B1906, B1915, B1920;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1827: goto B1827;
      1836: goto B1836;
      1842: goto B1842;
      1847: goto B1847;
      1852: goto B1852;
      1855: goto B1855;
      1860: goto B1860;
      1866: goto B1866;
      1869: goto B1869;
      1874: goto B1874;
      1876: goto B1876;
      1881: goto B1881;
      1883: goto B1883;
      1888: goto B1888;
      1890: goto B1890;
      1901: goto B1901;
      1903: goto B1903;
      1906: goto B1906;
      1915: goto B1915;
      1920: goto B1920;
    else D.Trap('invalid continuation') end;
  B1827:
    D.Reserve(5);
    v1 := D.Pool()+279;
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 1836;
    D.Enter(4,D.Frame^);
    Exit;
  B1836:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+272;
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1842;
    D.Enter(10,D.Frame^);
    Exit;
  B1842:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 31;
    begin D.Step(1847); goto B1847 end;
  B1847:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1906); goto B1906 end else begin D.Step(1852); goto B1852 end;
  B1852:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1860); goto B1860 end else begin D.Step(1855); goto B1855 end;
  B1855:
    v1 := D.Pool()+273;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1860;
    D.Enter(10,D.Frame^);
    Exit;
  B1860:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1890); goto B1890 end else begin D.Step(1866); goto B1866 end;
  B1866:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1869:
    v1 := D.Pool()+274;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1874;
    D.Enter(10,D.Frame^);
    Exit;
  B1874:
    begin D.Step(1903); goto B1903 end;
  B1876:
    v1 := D.Pool()+275;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1881;
    D.Enter(10,D.Frame^);
    Exit;
  B1881:
    begin D.Step(1903); goto B1903 end;
  B1883:
    v1 := D.Pool()+276;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1888;
    D.Enter(10,D.Frame^);
    Exit;
  B1888:
    begin D.Step(1903); goto B1903 end;
  B1890:
    v1 := D.Argument();
    v2 := D.Pool()+277;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1901;
    D.Enter(7,D.Frame^);
    Exit;
  B1901:
    D.Release(1);
    begin D.Step(1903); goto B1903 end;
  B1903:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1906); goto B1906 end;
  B1906:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1847); goto B1847 end else begin D.Step(1915); goto B1915 end;
  B1915:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1920;
    D.Enter(10,D.Frame^);
    Exit;
  B1920:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B1921, B1929, B1930, B1937, B1939, B1940, B1941, B1944, B1945, B1958, B1961, B1967, B1969, B1971, B1977, B1978, B1980, B1982, B1988, B1989, B1991, B1993, B1999, B2007, B2011, B2014, B2016, B2018, B2024, B2025, B2027, B2033, B2034, B2040, B2042, B2048, B2050, B2056, B2057, B2059, B2065, B2066, B2068, B2070, B2076, B2078, B2084, B2085, B2087, B2093, B2095, B2100, B2108, B2112, B2115, B2117, B2119, B2124, B2125, B2127, B2129, B2131, B2133, B2135, B2140, B2141, B2143, B2145, B2147, B2149, B2154, B2155, B2161, B2163, B2165, B2167, B2169, B2174, B2175, B2181, B2183, B2185, B2188, B2190, B2195, B2196, B2198, B2200, B2202, B2205, B2207, B2212, B2213, B2219, B2221, B2223;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1921: goto B1921;
      1929: goto B1929;
      1930: goto B1930;
      1937: goto B1937;
      1939: goto B1939;
      1940: goto B1940;
      1941: goto B1941;
      1944: goto B1944;
      1945: goto B1945;
      1958: goto B1958;
      1961: goto B1961;
      1967: goto B1967;
      1969: goto B1969;
      1971: goto B1971;
      1977: goto B1977;
      1978: goto B1978;
      1980: goto B1980;
      1982: goto B1982;
      1988: goto B1988;
      1989: goto B1989;
      1991: goto B1991;
      1993: goto B1993;
      1999: goto B1999;
      2007: goto B2007;
      2011: goto B2011;
      2014: goto B2014;
      2016: goto B2016;
      2018: goto B2018;
      2024: goto B2024;
      2025: goto B2025;
      2027: goto B2027;
      2033: goto B2033;
      2034: goto B2034;
      2040: goto B2040;
      2042: goto B2042;
      2048: goto B2048;
      2050: goto B2050;
      2056: goto B2056;
      2057: goto B2057;
      2059: goto B2059;
      2065: goto B2065;
      2066: goto B2066;
      2068: goto B2068;
      2070: goto B2070;
      2076: goto B2076;
      2078: goto B2078;
      2084: goto B2084;
      2085: goto B2085;
      2087: goto B2087;
      2093: goto B2093;
      2095: goto B2095;
      2100: goto B2100;
      2108: goto B2108;
      2112: goto B2112;
      2115: goto B2115;
      2117: goto B2117;
      2119: goto B2119;
      2124: goto B2124;
      2125: goto B2125;
      2127: goto B2127;
      2129: goto B2129;
      2131: goto B2131;
      2133: goto B2133;
      2135: goto B2135;
      2140: goto B2140;
      2141: goto B2141;
      2143: goto B2143;
      2145: goto B2145;
      2147: goto B2147;
      2149: goto B2149;
      2154: goto B2154;
      2155: goto B2155;
      2161: goto B2161;
      2163: goto B2163;
      2165: goto B2165;
      2167: goto B2167;
      2169: goto B2169;
      2174: goto B2174;
      2175: goto B2175;
      2181: goto B2181;
      2183: goto B2183;
      2185: goto B2185;
      2188: goto B2188;
      2190: goto B2190;
      2195: goto B2195;
      2196: goto B2196;
      2198: goto B2198;
      2200: goto B2200;
      2202: goto B2202;
      2205: goto B2205;
      2207: goto B2207;
      2212: goto B2212;
      2213: goto B2213;
      2219: goto B2219;
      2221: goto B2221;
      2223: goto B2223;
    else D.Trap('invalid continuation') end;
  B1921:
    D.Reserve(4);
    v1 := D.Pool()+373;
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(1929); goto B1929 end;
  B1929:
    PC := 1930;
    D.Enter(1,D.Frame^);
    Exit;
  B1930:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 82);
    if v2=0 then begin D.Step(1941); goto B1941 end else begin D.Step(1937); goto B1937 end;
  B1937:
    PC := 1939;
    D.Enter(22,D.Frame^);
    Exit;
  B1939:
    PC := 1940;
    D.Enter(1,D.Frame^);
    Exit;
  B1940:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1941); goto B1941 end;
  B1941:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1945); goto B1945 end else begin D.Step(1944); goto B1944 end;
  B1944:
    PC := 1945;
    D.Enter(8,D.Frame^);
    Exit;
  B1945:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (32));
    v3 := Ord((v2>=0) and (v2<=55));
    D.ResultWord(v2);
    if v3=0 then begin PC := 2366; Exit end else begin D.Step(1958); goto B1958 end;
  B1958:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1961:
    v1 := D.Pool()+282;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1967;
    D.Enter(19,D.Frame^);
    Exit;
  B1967:
    PC := 1969;
    D.Enter(26,D.Frame^);
    Exit;
  B1969:
    begin D.Step(1929); goto B1929 end;
  B1971:
    v1 := D.Pool()+285;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1977;
    D.Enter(19,D.Frame^);
    Exit;
  B1977:
    PC := 1978;
    D.Enter(15,D.Frame^);
    Exit;
  B1978:
    PC := 1980;
    D.Enter(26,D.Frame^);
    Exit;
  B1980:
    begin D.Step(1929); goto B1929 end;
  B1982:
    v1 := D.Pool()+287;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 1988;
    D.Enter(19,D.Frame^);
    Exit;
  B1988:
    PC := 1989;
    D.Enter(15,D.Frame^);
    Exit;
  B1989:
    PC := 1991;
    D.Enter(26,D.Frame^);
    Exit;
  B1991:
    begin D.Step(1929); goto B1929 end;
  B1993:
    v1 := D.Pool()+290;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1999;
    D.Enter(19,D.Frame^);
    Exit;
  B1999:
    v1 := D.Pool()+292;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 2007;
    D.Enter(4,D.Frame^);
    Exit;
  B2007:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 2011;
    D.Enter(7,D.Frame^);
    Exit;
  B2011:
    D.Release(1);
    PC := 2014;
    D.Enter(15,D.Frame^);
    Exit;
  B2014:
    PC := 2016;
    D.Enter(26,D.Frame^);
    Exit;
  B2016:
    begin D.Step(1929); goto B1929 end;
  B2018:
    v1 := D.Pool()+295;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2024;
    D.Enter(19,D.Frame^);
    Exit;
  B2024:
    PC := 2025;
    D.Enter(15,D.Frame^);
    Exit;
  B2025:
    begin D.Step(1929); goto B1929 end;
  B2027:
    v1 := D.Pool()+297;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2033;
    D.Enter(19,D.Frame^);
    Exit;
  B2033:
    PC := 2034;
    D.Enter(15,D.Frame^);
    Exit;
  B2034:
    v1 := D.Pool()+299;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2040;
    D.Enter(18,D.Frame^);
    Exit;
  B2040:
    begin D.Step(1929); goto B1929 end;
  B2042:
    v1 := D.Pool()+300;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2048;
    D.Enter(19,D.Frame^);
    Exit;
  B2048:
    begin D.Step(1929); goto B1929 end;
  B2050:
    v1 := D.Pool()+302;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2056;
    D.Enter(19,D.Frame^);
    Exit;
  B2056:
    PC := 2057;
    D.Enter(15,D.Frame^);
    Exit;
  B2057:
    begin D.Step(1929); goto B1929 end;
  B2059:
    v1 := D.Pool()+304;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2065;
    D.Enter(19,D.Frame^);
    Exit;
  B2065:
    PC := 2066;
    D.Enter(15,D.Frame^);
    Exit;
  B2066:
    PC := 2068;
    D.Enter(26,D.Frame^);
    Exit;
  B2068:
    begin D.Step(1929); goto B1929 end;
  B2070:
    v1 := D.Pool()+305;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2076;
    D.Enter(19,D.Frame^);
    Exit;
  B2076:
    begin D.Step(1929); goto B1929 end;
  B2078:
    v1 := D.Pool()+308;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2084;
    D.Enter(19,D.Frame^);
    Exit;
  B2084:
    PC := 2085;
    D.Enter(15,D.Frame^);
    Exit;
  B2085:
    begin D.Step(1929); goto B1929 end;
  B2087:
    v1 := D.Pool()+311;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2093;
    D.Enter(19,D.Frame^);
    Exit;
  B2093:
    begin D.Step(1929); goto B1929 end;
  B2095:
    v1 := D.Pool()+313;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2100;
    D.Enter(11,D.Frame^);
    Exit;
  B2100:
    v1 := D.Pool()+315;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 2108;
    D.Enter(4,D.Frame^);
    Exit;
  B2108:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 2112;
    D.Enter(7,D.Frame^);
    Exit;
  B2112:
    D.Release(1);
    PC := 2115;
    D.Enter(15,D.Frame^);
    Exit;
  B2115:
    begin D.Step(1929); goto B1929 end;
  B2117:
    PC := 2119;
    D.Enter(21,D.Frame^);
    Exit;
  B2119:
    v1 := D.Pool()+318;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2124;
    D.Enter(11,D.Frame^);
    Exit;
  B2124:
    PC := 2125;
    D.Enter(14,D.Frame^);
    Exit;
  B2125:
    PC := 2127;
    D.Enter(32,D.Frame^);
    Exit;
  B2127:
    PC := 2129;
    D.Enter(25,D.Frame^);
    Exit;
  B2129:
    PC := 2131;
    D.Enter(17,D.Frame^);
    Exit;
  B2131:
    begin D.Step(1929); goto B1929 end;
  B2133:
    PC := 2135;
    D.Enter(21,D.Frame^);
    Exit;
  B2135:
    v1 := D.Pool()+320;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2140;
    D.Enter(11,D.Frame^);
    Exit;
  B2140:
    PC := 2141;
    D.Enter(14,D.Frame^);
    Exit;
  B2141:
    PC := 2143;
    D.Enter(25,D.Frame^);
    Exit;
  B2143:
    PC := 2145;
    D.Enter(17,D.Frame^);
    Exit;
  B2145:
    begin D.Step(1929); goto B1929 end;
  B2147:
    PC := 2149;
    D.Enter(21,D.Frame^);
    Exit;
  B2149:
    v1 := D.Pool()+322;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2154;
    D.Enter(11,D.Frame^);
    Exit;
  B2154:
    PC := 2155;
    D.Enter(14,D.Frame^);
    Exit;
  B2155:
    v1 := D.Pool()+324;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2161;
    D.Enter(18,D.Frame^);
    Exit;
  B2161:
    PC := 2163;
    D.Enter(25,D.Frame^);
    Exit;
  B2163:
    PC := 2165;
    D.Enter(17,D.Frame^);
    Exit;
  B2165:
    begin D.Step(1929); goto B1929 end;
  B2167:
    PC := 2169;
    D.Enter(21,D.Frame^);
    Exit;
  B2169:
    v1 := D.Pool()+326;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2174;
    D.Enter(11,D.Frame^);
    Exit;
  B2174:
    PC := 2175;
    D.Enter(14,D.Frame^);
    Exit;
  B2175:
    v1 := D.Pool()+328;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2181;
    D.Enter(18,D.Frame^);
    Exit;
  B2181:
    PC := 2183;
    D.Enter(25,D.Frame^);
    Exit;
  B2183:
    PC := 2185;
    D.Enter(17,D.Frame^);
    Exit;
  B2185:
    begin D.Step(1929); goto B1929 end;
  B2188:
    PC := 2190;
    D.Enter(21,D.Frame^);
    Exit;
  B2190:
    v1 := D.Pool()+330;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2195;
    D.Enter(11,D.Frame^);
    Exit;
  B2195:
    PC := 2196;
    D.Enter(14,D.Frame^);
    Exit;
  B2196:
    PC := 2198;
    D.Enter(32,D.Frame^);
    Exit;
  B2198:
    PC := 2200;
    D.Enter(25,D.Frame^);
    Exit;
  B2200:
    PC := 2202;
    D.Enter(17,D.Frame^);
    Exit;
  B2202:
    begin D.Step(1929); goto B1929 end;
  B2205:
    PC := 2207;
    D.Enter(21,D.Frame^);
    Exit;
  B2207:
    v1 := D.Pool()+331;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2212;
    D.Enter(11,D.Frame^);
    Exit;
  B2212:
    PC := 2213;
    D.Enter(14,D.Frame^);
    Exit;
  B2213:
    v1 := D.Pool()+333;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2219;
    D.Enter(18,D.Frame^);
    Exit;
  B2219:
    PC := 2221;
    D.Enter(27,D.Frame^);
    Exit;
  B2221:
    PC := 2223;
    D.Enter(17,D.Frame^);
    Exit;
  B2223:
    begin D.Step(1929); goto B1929 end;
  end;
  procedure Routine33_1;
  label B2226, B2228, B2233, B2234, B2240, B2242, B2245, B2247, B2252, B2258, B2260, B2263, B2265, B2268, B2273, B2279, B2282, B2287, B2293, B2296, B2301, B2304, B2307, B2312, B2321, B2325, B2329, B2333, B2337, B2342, B2343, B2345, B2347, B2349, B2355, B2360, B2363, B2366, B2367, B2373, B2386, B2388;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2226: goto B2226;
      2228: goto B2228;
      2233: goto B2233;
      2234: goto B2234;
      2240: goto B2240;
      2242: goto B2242;
      2245: goto B2245;
      2247: goto B2247;
      2252: goto B2252;
      2258: goto B2258;
      2260: goto B2260;
      2263: goto B2263;
      2265: goto B2265;
      2268: goto B2268;
      2273: goto B2273;
      2279: goto B2279;
      2282: goto B2282;
      2287: goto B2287;
      2293: goto B2293;
      2296: goto B2296;
      2301: goto B2301;
      2304: goto B2304;
      2307: goto B2307;
      2312: goto B2312;
      2321: goto B2321;
      2325: goto B2325;
      2329: goto B2329;
      2333: goto B2333;
      2337: goto B2337;
      2342: goto B2342;
      2343: goto B2343;
      2345: goto B2345;
      2347: goto B2347;
      2349: goto B2349;
      2355: goto B2355;
      2360: goto B2360;
      2363: goto B2363;
      2366: goto B2366;
      2367: goto B2367;
      2373: goto B2373;
      2386: goto B2386;
      2388: goto B2388;
    else D.Trap('invalid continuation') end;
  B2226:
    PC := 2228;
    D.Enter(21,D.Frame^);
    Exit;
  B2228:
    v1 := D.Pool()+334;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2233;
    D.Enter(11,D.Frame^);
    Exit;
  B2233:
    PC := 2234;
    D.Enter(14,D.Frame^);
    Exit;
  B2234:
    v1 := D.Pool()+336;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2240;
    D.Enter(18,D.Frame^);
    Exit;
  B2240:
    PC := 2242;
    D.Enter(17,D.Frame^);
    Exit;
  B2242:
    begin PC := 1929; Exit end;
  B2245:
    PC := 2247;
    D.Enter(21,D.Frame^);
    Exit;
  B2247:
    v1 := D.Pool()+338;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2252;
    D.Enter(11,D.Frame^);
    Exit;
  B2252:
    v1 := D.Pool()+340;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2258;
    D.Enter(18,D.Frame^);
    Exit;
  B2258:
    PC := 2260;
    D.Enter(17,D.Frame^);
    Exit;
  B2260:
    begin PC := 1929; Exit end;
  B2263:
    PC := 2265;
    D.Enter(30,D.Frame^);
    Exit;
  B2265:
    begin PC := 1929; Exit end;
  B2268:
    v1 := D.Pool()+342;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2273;
    D.Enter(11,D.Frame^);
    Exit;
  B2273:
    v1 := D.Pool()+344;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2279;
    D.Enter(18,D.Frame^);
    Exit;
  B2279:
    begin PC := 1929; Exit end;
  B2282:
    v1 := D.Pool()+345;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2287;
    D.Enter(11,D.Frame^);
    Exit;
  B2287:
    v1 := D.Pool()+347;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2293;
    D.Enter(18,D.Frame^);
    Exit;
  B2293:
    begin PC := 1929; Exit end;
  B2296:
    v1 := D.Pool()+349;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2301;
    D.Enter(11,D.Frame^);
    Exit;
  B2301:
    begin PC := 1929; Exit end;
  B2304:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(2342); goto B2342 end else begin D.Step(2307); goto B2307 end;
  B2307:
    v1 := D.Pool()+351;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2312;
    D.Enter(11,D.Frame^);
    Exit;
  B2312:
    v1 := D.Pool()+353;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 2321;
    D.Enter(4,D.Frame^);
    Exit;
  B2321:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.SaveValues();
    PC := 2325;
    D.Enter(4,D.Frame^);
    Exit;
  B2325:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.SaveValues();
    PC := 2329;
    D.Enter(2,D.Frame^);
    Exit;
  B2329:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.SaveValues();
    PC := 2333;
    D.Enter(1,D.Frame^);
    Exit;
  B2333:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(3);
    PC := 2337;
    D.Enter(7,D.Frame^);
    Exit;
  B2337:
    D.Release(4);
    begin PC := 1929; Exit end;
  B2342:
    PC := 2343;
    D.Enter(4,D.Frame^);
    Exit;
  B2343:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 2345;
    D.Enter(4,D.Frame^);
    Exit;
  B2345:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 2347;
    D.Enter(2,D.Frame^);
    Exit;
  B2347:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 2349;
    D.Enter(1,D.Frame^);
    Exit;
  B2349:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin PC := 1929; Exit end;
  B2355:
    v1 := D.Pool()+362;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2360;
    D.Enter(11,D.Frame^);
    Exit;
  B2360:
    D.ResultWord(1);
    PC := 2363;
    D.Enter(29,D.Frame^);
    Exit;
  B2363:
    begin PC := 1929; Exit end;
  B2366:
    v1 := D.Argument();
    begin D.Step(2367); goto B2367 end;
  B2367:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 253);
    if v2=0 then begin D.Step(2388); goto B2388 end else begin D.Step(2373); goto B2373 end;
  B2373:
    v1 := D.Pool()+364;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2386;
    D.Invoke(D.Target(6),12);
    Exit;
  B2386:
    D.Release(1);
    begin D.Step(2388); goto B2388 end;
  B2388:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2389, B2402, B2412, B2425, B2428, B2434, B2452, B2456, B2470, B2472, B2479, B2480, B2485, B2498, B2501, B2502, B2504, B2506, B2516;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2389: goto B2389;
      2402: goto B2402;
      2412: goto B2412;
      2425: goto B2425;
      2428: goto B2428;
      2434: goto B2434;
      2452: goto B2452;
      2456: goto B2456;
      2470: goto B2470;
      2472: goto B2472;
      2479: goto B2479;
      2480: goto B2480;
      2485: goto B2485;
      2498: goto B2498;
      2501: goto B2501;
      2502: goto B2502;
      2504: goto B2504;
      2506: goto B2506;
      2516: goto B2516;
    else D.Trap('invalid continuation') end;
  B2389:
    D.Reserve(1);
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(20);
    PC := 2402;
    D.Invoke(D.Target(5),34);
    Exit;
  B2402:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1297699839);
    if v3=0 then begin D.Step(2428); goto B2428 end else begin D.Step(2412); goto B2412 end;
  B2412:
    v1 := D.Pool()+429;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2425;
    D.Invoke(D.Target(6),12);
    Exit;
  B2425:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(2456); goto B2456 end else begin D.Step(2434); goto B2434 end;
  B2434:
    v1 := D.Pool()+439;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Store(v5);
    D.Store(5);
    D.ResultWord(v1);
    D.ResultWord(64);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2452;
    D.Invoke(D.Target(6),12);
    Exit;
  B2452:
    D.Release(3);
    begin D.Step(2472); goto B2472 end;
  B2456:
    v1 := D.Pool()+456;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2470;
    D.Invoke(D.Target(6),12);
    Exit;
  B2470:
    D.Release(1);
    begin D.Step(2472); goto B2472 end;
  B2472:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2479;
    D.Invoke(D.Target(5),16);
    Exit;
  B2479:
    PC := 2480;
    D.Enter(1,D.Frame^);
    Exit;
  B2480:
    v1 := D.Argument();
    v2 := Ord(v1 <> 80);
    if v2=0 then begin D.Step(2501); goto B2501 end else begin D.Step(2485); goto B2485 end;
  B2485:
    v1 := D.Pool()+462;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2498;
    D.Invoke(D.Target(6),12);
    Exit;
  B2498:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2501:
    PC := 2502;
    D.Enter(6,D.Frame^);
    Exit;
  B2502:
    PC := 2504;
    D.Enter(31,D.Frame^);
    Exit;
  B2504:
    PC := 2506;
    D.Enter(33,D.Frame^);
    Exit;
  B2506:
    v1 := D.Pool()+472;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2516;
    D.Invoke(D.Target(6),12);
    Exit;
  B2516:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2517, B2528, B2531, B2538, B2547, B2549, B2560, B2568, B2579, B2585, B2624, B2630, B2644, B2652, B2671, B2676, B2678, B2683, B2689, B2708, B2710;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2517: goto B2517;
      2528: goto B2528;
      2531: goto B2531;
      2538: goto B2538;
      2547: goto B2547;
      2549: goto B2549;
      2560: goto B2560;
      2568: goto B2568;
      2579: goto B2579;
      2585: goto B2585;
      2624: goto B2624;
      2630: goto B2630;
      2644: goto B2644;
      2652: goto B2652;
      2671: goto B2671;
      2676: goto B2676;
      2678: goto B2678;
      2683: goto B2683;
      2689: goto B2689;
      2708: goto B2708;
      2710: goto B2710;
    else D.Trap('invalid continuation') end;
  B2517:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2531); goto B2531 end else begin D.Step(2528); goto B2528 end;
  B2528:
    D.Finished^ := True;
    Exit;
  B2531:
    D.ResultWord(45);
    D.ResultWord(120);
    PC := 2538;
    D.Invoke(D.Target(7),3);
    Exit;
  B2538:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(5)] := v2;
    D.ResultWord(45);
    D.ResultWord(114);
    PC := 2547;
    D.Invoke(D.Target(7),3);
    Exit;
  B2547:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2568); goto B2568 end else begin D.Step(2549); goto B2549 end;
  B2549:
    v1 := D.Global(11);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := LongInt(Int64(v2) + (12));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 2560;
    D.Invoke(D.Target(5),62);
    Exit;
  B2560:
    v1 := D.Words[D.Global(10)];
    v2 := D.Pool()+473;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(2585); goto B2585 end;
  B2568:
    v1 := D.Global(11);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 2579;
    D.Invoke(D.Target(5),62);
    Exit;
  B2579:
    v1 := D.Words[D.Global(10)];
    v2 := D.Pool()+474;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(2585); goto B2585 end;
  B2585:
    v1 := D.Reserve(2);
    D.Words[D.Global(12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+475;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Global(12)];
    v6 := D.ExternalWord(D.Target(7),2);
    v7 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v7) then D.Trap('range');
    v8 := LongInt(Int64(0) + (0));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v10;
    v11 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+1)] := v11;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 2624;
    D.Invoke(D.Target(3),4);
    Exit;
  B2624:
    D.Release(4);
    D.ResultWord(1);
    PC := 2630;
    D.Invoke(D.Target(5),29);
    Exit;
  B2630:
    v1 := D.Words[D.Global(11)];
    D.Store(v1);
    v2 := D.Global(2);
    v3 := D.Words[D.Global(3)];
    v4 := D.Pool()+477;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 2644;
    D.Invoke(D.Target(5),63);
    Exit;
  B2644:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2676); goto B2676 end else begin D.Step(2652); goto B2652 end;
  B2652:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Pool()+478;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 2671;
    D.Invoke(D.Target(6),13);
    Exit;
  B2671:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B2676:
    PC := 2678;
    D.Enter(34,D.Frame^);
    Exit;
  B2678:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 2683;
    D.Invoke(D.Target(5),3);
    Exit;
  B2683:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2710); goto B2710 end else begin D.Step(2689); goto B2689 end;
  B2689:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Pool()+481;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 2708;
    D.Invoke(D.Target(6),13);
    Exit;
  B2708:
    D.Release(1);
    begin D.Step(2710); goto B2710 end;
  B2710:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    140..148: Routine1;
    150..153: Routine2;
    158..161: Routine3;
    167..215: Routine4;
    216..251: Routine5;
    258..283: Routine6;
    286..304: Routine7;
    307..343: Routine8;
    346..432: Routine9;
    435..449: Routine10;
    452..466: Routine11;
    469..483: Routine12;
    486..570: Routine13;
    573..580: Routine14;
    581..588: Routine15;
    589..637: Routine16;
    638..652: Routine17;
    655..674: Routine18;
    677..698: Routine19;
    702..714: Routine20;
    720..724: Routine21;
    725..775: Routine22;
    776..1064: Routine23;
    1065..1084: Routine24;
    1085..1124: Routine25;
    1125..1184: Routine26;
    1187..1254: Routine27;
    1257..1306: Routine28;
    1309..1599: Routine29;
    1600..1723: Routine30;
    1724..1826: Routine31;
    1827..1920: Routine32;
    1921..2223: Routine33;
    2226..2388: Routine33_1;
    2389..2516: Routine34;
    2517..2710: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

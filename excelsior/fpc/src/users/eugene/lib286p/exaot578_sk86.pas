unit ExAot578_sk86;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib286p/sk86.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init578(var Image: TCodeModule);
procedure Run578(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init578(var Image: TCodeModule);
  const DataBytes: array[0..2115] of Byte = (
    115,107,56,54,0,0,0,0,32,32,32,32,32,0,0,0,37,115,92,110,0,0,0,0,32,32,32,32,32,0,0,0,
    37,48,50,100,45,37,48,50,100,45,37,48,50,100,32,37,48,50,100,58,37,48,50,100,46,37,48,50,100,0,0,0,
    37,115,0,0,37,115,0,0,37,45,49,48,46,56,115,0,37,45,53,46,53,115,61,0,73,78,84,32,32,32,0,0,
    117,32,73,78,84,32,0,0,66,79,79,76,32,32,0,0,67,72,65,82,32,32,0,0,66,73,84,83,32,32,0,0,
    82,69,65,76,32,32,0,0,65,68,68,82,32,32,0,0,87,79,82,68,32,32,0,0,78,65,78,32,32,32,0,0,
    37,51,35,104,32,32,32,0,30,2,0,0,36,2,0,0,250,1,0,0,12,2,0,0,24,2,0,0,6,2,0,0,
    18,2,0,0,49,2,0,0,0,2,0,0,49,2,0,0,49,2,0,0,49,2,0,0,49,2,0,0,49,2,0,0,
    49,2,0,0,49,2,0,0,49,2,0,0,49,2,0,0,49,2,0,0,49,2,0,0,49,2,0,0,49,2,0,0,
    49,2,0,0,49,2,0,0,49,2,0,0,49,2,0,0,49,2,0,0,49,2,0,0,49,2,0,0,49,2,0,0,
    42,2,0,0,116,121,112,101,0,0,0,0,98,97,115,101,0,0,0,0,32,0,0,0,39,37,115,39,0,0,0,0,
    37,51,100,32,32,0,0,0,37,51,36,35,104,32,32,0,37,51,36,35,104,32,32,0,111,112,116,105,111,110,115,32,
    91,37,100,93,58,32,0,0,32,37,48,56,104,32,0,0,32,91,32,0,105,109,109,32,32,37,36,56,104,0,0,0,
    97,98,115,32,32,37,100,91,37,100,93,0,103,108,111,32,32,100,115,91,37,100,93,0,115,116,114,32,32,100,115,91,
    37,100,93,0,108,111,99,32,32,115,115,91,98,112,37,43,100,93,44,32,108,118,108,32,37,100,0,0,103,108,111,32,
    32,100,115,91,37,100,93,44,32,105,109,109,32,37,100,0,108,111,99,32,32,115,115,91,98,112,37,43,100,93,44,32,
    108,118,108,32,37,100,44,32,105,109,109,32,37,100,0,0,103,108,111,94,32,100,115,91,37,100,93,91,37,100,93,0,
    108,111,99,94,32,115,115,91,98,112,37,43,100,93,91,37,100,93,44,32,108,118,108,32,37,100,0,0,112,114,109,50,
    32,37,100,44,32,108,118,108,32,37,100,0,112,114,109,52,32,37,100,44,32,108,118,108,32,37,100,0,112,114,109,56,
    32,37,100,44,32,108,118,108,32,37,100,0,112,114,109,94,32,37,100,44,37,100,44,32,108,118,108,32,37,100,0,0,
    42,42,42,42,42,32,37,100,32,42,42,42,42,42,0,0,32,93,32,0,36,3,0,0,51,3,0,0,69,3,0,0,
    84,3,0,0,99,3,0,0,118,3,0,0,137,3,0,0,159,3,0,0,177,3,0,0,199,3,0,0,217,3,0,0,
    235,3,0,0,253,3,0,0,91,32,42,42,42,32,37,100,32,42,42,42,32,93,0,0,91,32,42,42,42,32,37,100,
    32,42,42,42,32,93,0,0,32,91,32,115,122,61,37,100,44,32,115,103,61,37,100,32,93,0,0,0,91,32,42,42,
    42,32,37,100,32,42,42,42,32,93,0,0,91,32,109,111,100,61,37,100,32,111,102,115,61,37,100,32,108,101,118,61,
    37,100,32,110,111,61,37,100,32,108,111,99,95,115,122,61,37,100,32,101,120,112,111,114,116,61,37,100,32,115,108,105,
    110,107,61,37,100,32,93,32,0,0,0,0,91,32,42,42,42,32,37,100,32,42,42,42,32,93,0,0,91,32,110,111,
    32,37,50,100,44,32,111,102,115,32,37,52,100,93,0,0,91,32,112,114,99,61,37,100,32,103,108,111,61,37,100,32,
    105,110,105,61,37,100,32,109,103,61,37,100,32,116,97,105,108,61,37,100,32,93,0,0,71,76,79,66,65,76,83,58,
    32,0,0,0,32,37,48,50,104,0,0,0,67,79,68,69,58,32,0,0,32,37,48,50,104,0,0,0,77,71,76,79,
    58,32,0,0,32,37,100,44,37,100,32,0,91,32,42,42,42,32,37,100,32,42,42,42,32,93,0,0,100,101,102,0,
    105,109,112,0,112,114,111,103,0,0,0,0,42,37,100,42,0,0,0,0,73,77,80,79,82,84,32,37,115,32,37,115,
    59,32,0,0,40,42,32,37,115,46,32,0,32,42,41,0,100,6,0,0,108,6,0,0,116,6,0,0,68,69,70,73,
    78,73,84,73,79,78,32,0,73,77,80,76,69,77,69,78,84,65,84,73,79,78,32,0,37,100,32,0,77,79,68,85,
    76,69,32,37,115,59,32,0,40,42,32,37,115,46,32,0,32,42,41,0,223,6,0,0,233,6,0,0,0,7,0,0,
    123,0,0,0,44,0,0,0,118,97,114,0,115,101,113,0,82,79,0,0,37,100,0,0,125,32,32,0,79,7,0,0,
    86,7,0,0,93,7,0,0,101,110,117,109,116,121,112,101,0,0,0,0,114,97,110,103,101,0,0,0,110,101,119,32,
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
    32,215,32,211,201,205,198,193,202,204,197,58,32,37,35,104,92,110,0,0,171,7,0,0,181,7,0,0,203,7,0,0,
    228,7,0,0,252,7,0,0,4,8,0,0,13,8,0,0,24,8,0,0,32,8,0,0,41,8,0,0,49,8,0,0,
    237,7,0,0,65,9,0,0,192,7,0,0,65,9,0,0,65,9,0,0,121,8,0,0,65,9,0,0,65,9,0,0,
    101,8,0,0,142,8,0,0,159,8,0,0,180,8,0,0,199,8,0,0,65,9,0,0,65,9,0,0,65,9,0,0,
    65,9,0,0,65,9,0,0,65,9,0,0,65,9,0,0,65,9,0,0,71,8,0,0,87,8,0,0,65,9,0,0,
    65,9,0,0,65,9,0,0,65,9,0,0,65,9,0,0,65,9,0,0,65,9,0,0,65,9,0,0,65,9,0,0,
    65,9,0,0,65,9,0,0,65,9,0,0,65,9,0,0,65,9,0,0,217,8,0,0,65,9,0,0,65,9,0,0,
    2,9,0,0,236,8,0,0,222,8,0,0,53,9,0,0,250,8,0,0,238,197,203,207,210,210,197,203,212,206,217,202,
    32,218,193,199,207,204,207,215,207,203,32,211,201,205,198,193,202,204,193,32,37,115,92,110,0,0,0,0,240,242,229,228,
    245,240,242,229,246,228,229,238,233,229,58,32,238,197,203,207,210,210,197,203,212,206,193,209,32,215,197,210,211,201,209,32,
    211,201,205,198,193,202,204,193,32,37,115,32,40,37,100,32,215,205,197,211,212,207,32,37,100,41,92,110,0,0,0,0,
    215,197,210,211,201,209,32,211,201,205,198,193,202,204,193,58,32,37,100,92,110,0,0,0,238,197,203,207,210,210,197,203,
    212,206,217,202,32,218,193,199,207,204,207,215,207,203,32,211,201,205,198,193,202,204,193,32,37,115,92,110,0,0,0,0,
    92,110,0,0,114,101,102,0,115,121,109,0,37,115,46,37,115,0,0,0,114,0,0,0,73,79,32,101,114,114,111,114,
    44,32,37,115,92,110,0,0,73,79,32,101,114,114,111,114,44,32,37,115,92,110,0,0,215,9,0,0,140,0,0,0,
    151,0,0,0,159,0,0,0,168,0,0,0,217,0,0,0,3,1,0,0,31,1,0,0,52,1,0,0,91,1,0,0,
    180,1,0,0,197,1,0,0,214,1,0,0,231,1,0,0,62,2,0,0,70,2,0,0,78,2,0,0,127,2,0,0,
    144,2,0,0,166,2,0,0,191,2,0,0,209,2,0,0,214,2,0,0,9,3,0,0,42,4,0,0,63,4,0,0,
    103,4,0,0,165,4,0,0,235,4,0,0,31,5,0,0,66,6,0,0,190,6,0,0,37,7,0,0,131,7,0,0,
    87,9,0,0,10,0,0,0,2,0,0,0,6,0,0,0,64,0,0,0,4,0,0,0,64,0,0,0,3,0,0,0,
    64,0,0,0);

  begin with Image do begin
    Name := 'sk86'; Path := Name+'.pas';
    Pool := 486; Procs := 35; Code := Procs;
    Multi := 4; Extra := 194;
    Globals := 23; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 579;
    Imports[1].Target := 233;
    Imports[2].Target := 45;
    Imports[3].Target := 860;
    Imports[4].Target := 36;
    Imports[5].Target := 861;
    Imports[6].Target := 34;
    Imports[7].Target := 46;
    Imports[8].Target := 235;
  end end;

procedure Run578(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B140, B149;
  var v1, v2: LongInt;
  begin
    case PC of
      140: goto B140;
      149: goto B149;
    else D.Trap('invalid continuation') end;
  B140:
    D.Reserve(1);
    v1 := D.Words[D.Global(2)];
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 149;
    D.Invoke(D.Target(5),30);
    Exit;
  B149:
    v1 := D.Bytes[D.ByteIndex(D.Frame^+4,0)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B151, B152, B154;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      151: goto B151;
      152: goto B152;
      154: goto B154;
    else D.Trap('invalid continuation') end;
  B151:
    PC := 152;
    D.Enter(1,D.Frame^);
    Exit;
  B152:
    D.SaveValues();
    PC := 154;
    D.Enter(1,D.Frame^);
    Exit;
  B154:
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
  label B159, B160, B162;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      159: goto B159;
      160: goto B160;
      162: goto B162;
    else D.Trap('invalid continuation') end;
  B159:
    PC := 160;
    D.Enter(2,D.Frame^);
    Exit;
  B160:
    D.SaveValues();
    PC := 162;
    D.Enter(2,D.Frame^);
    Exit;
  B162:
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
  label B168, B171, B177, B182, B186, B187, B188, B193, B194, B196, B201, B202, B203, B208, B209, B210, B213, B216;
  var v1, v2: LongInt;
  begin
    case PC of
      168: goto B168;
      171: goto B171;
      177: goto B177;
      182: goto B182;
      186: goto B186;
      187: goto B187;
      188: goto B188;
      193: goto B193;
      194: goto B194;
      196: goto B196;
      201: goto B201;
      202: goto B202;
      203: goto B203;
      208: goto B208;
      209: goto B209;
      210: goto B210;
      213: goto B213;
      216: goto B216;
    else D.Trap('invalid continuation') end;
  B168:
    D.Reserve(1);
    PC := 171;
    D.Enter(1,D.Frame^);
    Exit;
  B171:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 >= 8);
    if v2=0 then begin D.Step(182); goto B182 end else begin D.Step(177); goto B177 end;
  B177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (128));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B182:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(188); goto B188 end else begin D.Step(186); goto B186 end;
  B186:
    PC := 187;
    D.Enter(1,D.Frame^);
    Exit;
  B187:
    D.ReturnFrame();
    Exit;
  B188:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(196); goto B196 end else begin D.Step(193); goto B193 end;
  B193:
    PC := 194;
    D.Enter(1,D.Frame^);
    Exit;
  B194:
    v1 := D.Argument();
    v2 := -(v1);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(203); goto B203 end else begin D.Step(201); goto B201 end;
  B201:
    PC := 202;
    D.Enter(2,D.Frame^);
    Exit;
  B202:
    D.ReturnFrame();
    Exit;
  B203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(210); goto B210 end else begin D.Step(208); goto B208 end;
  B208:
    PC := 209;
    D.Enter(3,D.Frame^);
    Exit;
  B209:
    D.ReturnFrame();
    Exit;
  B210:
    D.Trap('TRAP 72');
    Exit;
  B213:
    D.Trap('TRAP 70');
    Exit;
  B216:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B217, B224, B225, B230, B233, B240, B246, B249, B252;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      217: goto B217;
      224: goto B224;
      225: goto B225;
      230: goto B230;
      233: goto B233;
      240: goto B240;
      246: goto B246;
      249: goto B249;
      252: goto B252;
    else D.Trap('invalid continuation') end;
  B217:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    PC := 224;
    D.Enter(1,D.Frame^);
    Exit;
  B224:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(225); goto B225 end;
  B225:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(246); goto B246 end else begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(246); goto B246 end else begin D.Step(233); goto B233 end;
  B233:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    PC := 240;
    D.Enter(1,D.Frame^);
    Exit;
  B240:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(225); goto B225 end;
  B246:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(252); goto B252 end else begin D.Step(249); goto B249 end;
  B249:
    D.Trap('TRAP 72');
    Exit;
  B252:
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
  label B259, B284;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      259: goto B259;
      284: goto B284;
    else D.Trap('invalid continuation') end;
  B259:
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
    PC := 284;
    D.Invoke(D.Target(3),6);
    Exit;
  B284:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B287, B305;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      287: goto B287;
      305: goto B305;
    else D.Trap('invalid continuation') end;
  B287:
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
    PC := 305;
    D.Invoke(D.Target(3),6);
    Exit;
  B305:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B308, B320, B344;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      308: goto B308;
      320: goto B320;
      344: goto B344;
    else D.Trap('invalid continuation') end;
  B308:
    v1 := D.Pool()+4;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 320;
    D.Invoke(D.Target(6),5);
    Exit;
  B320:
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
    PC := 344;
    D.Invoke(D.Target(3),6);
    Exit;
  B344:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B347, B375, B421, B433;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      347: goto B347;
      375: goto B375;
      421: goto B421;
      433: goto B433;
    else D.Trap('invalid continuation') end;
  B347:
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
    PC := 375;
    D.Invoke(D.Target(4),9);
    Exit;
  B375:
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
    PC := 421;
    D.Invoke(D.Target(3),4);
    Exit;
  B421:
    D.Release(8);
    v1 := D.Pool()+16;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 433;
    D.Enter(7,D.Frame^);
    Exit;
  B433:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B436, B450;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      436: goto B436;
      450: goto B450;
    else D.Trap('invalid continuation') end;
  B436:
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
    PC := 450;
    D.Enter(7,D.Frame^);
    Exit;
  B450:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B453, B467;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      453: goto B453;
      467: goto B467;
    else D.Trap('invalid continuation') end;
  B453:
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
    PC := 467;
    D.Enter(7,D.Frame^);
    Exit;
  B467:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B470, B484;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      470: goto B470;
      484: goto B484;
    else D.Trap('invalid continuation') end;
  B470:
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
    PC := 484;
    D.Enter(7,D.Frame^);
    Exit;
  B484:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B487, B503, B506, B511, B512, B517, B518, B523, B524, B529, B530, B535, B536, B541, B542, B547, B548, B553, B554, B559, B560, B561, B571;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      487: goto B487;
      503: goto B503;
      506: goto B506;
      511: goto B511;
      512: goto B512;
      517: goto B517;
      518: goto B518;
      523: goto B523;
      524: goto B524;
      529: goto B529;
      530: goto B530;
      535: goto B535;
      536: goto B536;
      541: goto B541;
      542: goto B542;
      547: goto B547;
      548: goto B548;
      553: goto B553;
      554: goto B554;
      559: goto B559;
      560: goto B560;
      561: goto B561;
      571: goto B571;
    else D.Trap('invalid continuation') end;
  B487:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+42;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord((v4>=0) and (v4<=30));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(560); goto B560 end else begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B506:
    v1 := D.Pool()+22;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 511;
    D.Enter(10,D.Frame^);
    Exit;
  B511:
    D.ReturnFrame();
    Exit;
  B512:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 517;
    D.Enter(10,D.Frame^);
    Exit;
  B517:
    D.ReturnFrame();
    Exit;
  B518:
    v1 := D.Pool()+26;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 523;
    D.Enter(10,D.Frame^);
    Exit;
  B523:
    D.ReturnFrame();
    Exit;
  B524:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 529;
    D.Enter(10,D.Frame^);
    Exit;
  B529:
    D.ReturnFrame();
    Exit;
  B530:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 535;
    D.Enter(10,D.Frame^);
    Exit;
  B535:
    D.ReturnFrame();
    Exit;
  B536:
    v1 := D.Pool()+32;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 541;
    D.Enter(10,D.Frame^);
    Exit;
  B541:
    D.ReturnFrame();
    Exit;
  B542:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 547;
    D.Enter(10,D.Frame^);
    Exit;
  B547:
    D.ReturnFrame();
    Exit;
  B548:
    v1 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 553;
    D.Enter(10,D.Frame^);
    Exit;
  B553:
    D.ReturnFrame();
    Exit;
  B554:
    v1 := D.Pool()+38;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 559;
    D.Enter(10,D.Frame^);
    Exit;
  B559:
    D.ReturnFrame();
    Exit;
  B560:
    v1 := D.Argument();
    begin D.Step(561); goto B561 end;
  B561:
    v1 := D.Pool()+40;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 571;
    D.Enter(7,D.Frame^);
    Exit;
  B571:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B574, B579, B580, B581;
  var v1: LongInt;
  begin
    case PC of
      574: goto B574;
      579: goto B579;
      580: goto B580;
      581: goto B581;
    else D.Trap('invalid continuation') end;
  B574:
    v1 := D.Pool()+73;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 579;
    D.Enter(12,D.Frame^);
    Exit;
  B579:
    PC := 580;
    D.Enter(4,D.Frame^);
    Exit;
  B580:
    PC := 581;
    D.Enter(13,D.Frame^);
    Exit;
  B581:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B582, B587, B588, B589;
  var v1: LongInt;
  begin
    case PC of
      582: goto B582;
      587: goto B587;
      588: goto B588;
      589: goto B589;
    else D.Trap('invalid continuation') end;
  B582:
    v1 := D.Pool()+75;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 587;
    D.Enter(12,D.Frame^);
    Exit;
  B587:
    PC := 588;
    D.Enter(4,D.Frame^);
    Exit;
  B588:
    PC := 589;
    D.Enter(13,D.Frame^);
    Exit;
  B589:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B590, B599, B607, B627, B638;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      590: goto B590;
      599: goto B599;
      607: goto B607;
      627: goto B627;
      638: goto B638;
    else D.Trap('invalid continuation') end;
  B590:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 599;
    D.Invoke(D.Target(3),1);
    Exit;
  B599:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(638); goto B638 end else begin D.Step(607); goto B607 end;
  B607:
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
    PC := 627;
    D.Invoke(D.Target(3),6);
    Exit;
  B627:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(607); goto B607 end else begin D.Step(638); goto B638 end;
  B638:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B639, B643, B653;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      639: goto B639;
      643: goto B643;
      653: goto B653;
    else D.Trap('invalid continuation') end;
  B639:
    D.ResultWord(54);
    PC := 643;
    D.Enter(16,D.Frame^);
    Exit;
  B643:
    v1 := D.Pool()+78;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 653;
    D.Enter(7,D.Frame^);
    Exit;
  B653:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B656, B663, B671, B675;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      656: goto B656;
      663: goto B663;
      671: goto B671;
      675: goto B675;
    else D.Trap('invalid continuation') end;
  B656:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 663;
    D.Enter(12,D.Frame^);
    Exit;
  B663:
    v1 := D.Pool()+80;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 671;
    D.Enter(4,D.Frame^);
    Exit;
  B671:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 675;
    D.Enter(7,D.Frame^);
    Exit;
  B675:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B678, B694, B699;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      678: goto B678;
      694: goto B694;
      699: goto B699;
    else D.Trap('invalid continuation') end;
  B678:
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
    PC := 694;
    D.Enter(7,D.Frame^);
    Exit;
  B694:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 699;
    D.Enter(11,D.Frame^);
    Exit;
  B699:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B703, B715;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      703: goto B703;
      715: goto B715;
    else D.Trap('invalid continuation') end;
  B703:
    D.Words[D.Global(7)] := 0;
    v1 := D.Pool()+84;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 715;
    D.Enter(7,D.Frame^);
    Exit;
  B715:
    D.Release(1);
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B721, B725;
  var v1: LongInt;
  begin
    case PC of
      721: goto B721;
      725: goto B725;
    else D.Trap('invalid continuation') end;
  B721:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 725;
    D.Enter(5,D.Frame^);
    Exit;
  B725:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B726, B729, B731, B741, B744, B753, B761, B765, B776;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      726: goto B726;
      729: goto B729;
      731: goto B731;
      741: goto B741;
      744: goto B744;
      753: goto B753;
      761: goto B761;
      765: goto B765;
      776: goto B776;
    else D.Trap('invalid continuation') end;
  B726:
    D.Reserve(3);
    PC := 729;
    D.Enter(1,D.Frame^);
    Exit;
  B729:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 731;
    D.Enter(8,D.Frame^);
    Exit;
  B731:
    v1 := D.Pool()+86;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 741;
    D.Enter(7,D.Frame^);
    Exit;
  B741:
    D.Release(1);
    PC := 744;
    D.Enter(8,D.Frame^);
    Exit;
  B744:
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(776); goto B776 end else begin D.Step(753); goto B753 end;
  B753:
    v1 := D.Pool()+90;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 761;
    D.Enter(4,D.Frame^);
    Exit;
  B761:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 765;
    D.Enter(7,D.Frame^);
    Exit;
  B765:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(753); goto B753 end else begin D.Step(776); goto B776 end;
  B776:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B777, B792, B801, B804, B815, B819, B833, B837, B848, B852, B863, B867, B882, B886, B901, B905, B923, B927, B941, B945, B963, B967, B981, B985, B999, B1003, B1017, B1021, B1039, B1043, B1055, B1057, B1065;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      777: goto B777;
      792: goto B792;
      801: goto B801;
      804: goto B804;
      815: goto B815;
      819: goto B819;
      833: goto B833;
      837: goto B837;
      848: goto B848;
      852: goto B852;
      863: goto B863;
      867: goto B867;
      882: goto B882;
      886: goto B886;
      901: goto B901;
      905: goto B905;
      923: goto B923;
      927: goto B927;
      941: goto B941;
      945: goto B945;
      963: goto B963;
      967: goto B967;
      981: goto B981;
      985: goto B985;
      999: goto B999;
      1003: goto B1003;
      1017: goto B1017;
      1021: goto B1021;
      1039: goto B1039;
      1043: goto B1043;
      1055: goto B1055;
      1057: goto B1057;
      1065: goto B1065;
    else D.Trap('invalid continuation') end;
  B777:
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
    PC := 792;
    D.Enter(7,D.Frame^);
    Exit;
  B792:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=12));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1043); goto B1043 end else begin D.Step(801); goto B801 end;
  B801:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B804:
    v1 := D.Pool()+93;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 815;
    D.Enter(7,D.Frame^);
    Exit;
  B815:
    D.Release(1);
    begin D.Step(1057); goto B1057 end;
  B819:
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
    PC := 833;
    D.Enter(7,D.Frame^);
    Exit;
  B833:
    D.Release(2);
    begin D.Step(1057); goto B1057 end;
  B837:
    v1 := D.Pool()+99;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 848;
    D.Enter(7,D.Frame^);
    Exit;
  B848:
    D.Release(1);
    begin D.Step(1057); goto B1057 end;
  B852:
    v1 := D.Pool()+102;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 863;
    D.Enter(7,D.Frame^);
    Exit;
  B863:
    D.Release(1);
    begin D.Step(1057); goto B1057 end;
  B867:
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
    PC := 882;
    D.Enter(7,D.Frame^);
    Exit;
  B882:
    D.Release(2);
    begin D.Step(1057); goto B1057 end;
  B886:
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
    PC := 901;
    D.Enter(7,D.Frame^);
    Exit;
  B901:
    D.Release(2);
    begin D.Step(1057); goto B1057 end;
  B905:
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
    PC := 923;
    D.Enter(7,D.Frame^);
    Exit;
  B923:
    D.Release(3);
    begin D.Step(1057); goto B1057 end;
  B927:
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
    PC := 941;
    D.Enter(7,D.Frame^);
    Exit;
  B941:
    D.Release(2);
    begin D.Step(1057); goto B1057 end;
  B945:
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
    PC := 963;
    D.Enter(7,D.Frame^);
    Exit;
  B963:
    D.Release(3);
    begin D.Step(1057); goto B1057 end;
  B967:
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
    PC := 981;
    D.Enter(7,D.Frame^);
    Exit;
  B981:
    D.Release(2);
    begin D.Step(1057); goto B1057 end;
  B985:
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
    PC := 999;
    D.Enter(7,D.Frame^);
    Exit;
  B999:
    D.Release(2);
    begin D.Step(1057); goto B1057 end;
  B1003:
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
    PC := 1017;
    D.Enter(7,D.Frame^);
    Exit;
  B1017:
    D.Release(2);
    begin D.Step(1057); goto B1057 end;
  B1021:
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
    PC := 1039;
    D.Enter(7,D.Frame^);
    Exit;
  B1039:
    D.Release(3);
    begin D.Step(1057); goto B1057 end;
  B1043:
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
    PC := 1055;
    D.Enter(7,D.Frame^);
    Exit;
  B1055:
    D.Release(1);
    begin D.Step(1057); goto B1057 end;
  B1057:
    v1 := D.Pool()+156;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1065;
    D.Enter(7,D.Frame^);
    Exit;
  B1065:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1066, B1069, B1074, B1081, B1086;
  var v1, v2: LongInt;
  begin
    case PC of
      1066: goto B1066;
      1069: goto B1069;
      1074: goto B1074;
      1081: goto B1081;
      1086: goto B1086;
    else D.Trap('invalid continuation') end;
  B1066:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1069); goto B1069 end;
  B1069:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1086); goto B1086 end else begin D.Step(1074); goto B1074 end;
  B1074:
    v1 := D.Words[D.Global(2)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1081;
    D.Invoke(D.Target(5),30);
    Exit;
  B1081:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1069); goto B1069 end;
  B1086:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1087, B1093, B1100, B1110, B1115, B1123, B1126;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1087: goto B1087;
      1093: goto B1093;
      1100: goto B1100;
      1110: goto B1110;
      1115: goto B1115;
      1123: goto B1123;
      1126: goto B1126;
    else D.Trap('invalid continuation') end;
  B1087:
    D.Reserve(2);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1093;
    D.Enter(4,D.Frame^);
    Exit;
  B1093:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 <> 16);
    if v2=0 then begin D.Step(1115); goto B1115 end else begin D.Step(1100); goto B1100 end;
  B1100:
    v1 := D.Pool()+170;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1110;
    D.Enter(7,D.Frame^);
    Exit;
  B1110:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1115;
    D.Enter(24,D.Frame^);
    Exit;
  B1115:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 1123;
    D.Invoke(D.Target(5),34);
    Exit;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1126;
    D.Enter(23,D.Frame^);
    Exit;
  B1126:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1127, B1133, B1140, B1150, B1155, B1163, B1166, B1171, B1186;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1127: goto B1127;
      1133: goto B1133;
      1140: goto B1140;
      1150: goto B1150;
      1155: goto B1155;
      1163: goto B1163;
      1166: goto B1166;
      1171: goto B1171;
      1186: goto B1186;
    else D.Trap('invalid continuation') end;
  B1127:
    D.Reserve(2);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1133;
    D.Enter(4,D.Frame^);
    Exit;
  B1133:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 <> 40);
    if v2=0 then begin D.Step(1155); goto B1155 end else begin D.Step(1140); goto B1140 end;
  B1140:
    v1 := D.Pool()+174;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1150;
    D.Enter(7,D.Frame^);
    Exit;
  B1150:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1155;
    D.Enter(24,D.Frame^);
    Exit;
  B1155:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(40);
    PC := 1163;
    D.Invoke(D.Target(5),34);
    Exit;
  B1163:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1166;
    D.Enter(23,D.Frame^);
    Exit;
  B1166:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 1171;
    D.Enter(23,D.Frame^);
    Exit;
  B1171:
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
    PC := 1186;
    D.Enter(7,D.Frame^);
    Exit;
  B1186:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1189, B1195, B1202, B1212, B1217, B1225, B1226, B1256;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1189: goto B1189;
      1195: goto B1195;
      1202: goto B1202;
      1212: goto B1212;
      1217: goto B1217;
      1225: goto B1225;
      1226: goto B1226;
      1256: goto B1256;
    else D.Trap('invalid continuation') end;
  B1189:
    D.Reserve(2);
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1195;
    D.Enter(4,D.Frame^);
    Exit;
  B1195:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 <> 28);
    if v2=0 then begin D.Step(1217); goto B1217 end else begin D.Step(1202); goto B1202 end;
  B1202:
    v1 := D.Pool()+183;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1212;
    D.Enter(7,D.Frame^);
    Exit;
  B1212:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1217;
    D.Enter(24,D.Frame^);
    Exit;
  B1217:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(28);
    PC := 1225;
    D.Invoke(D.Target(5),34);
    Exit;
  B1225:
    PC := 1226;
    D.Enter(8,D.Frame^);
    Exit;
  B1226:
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
    PC := 1256;
    D.Enter(7,D.Frame^);
    Exit;
  B1256:
    D.Release(7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1259, B1265, B1271, B1281, B1286, B1293, B1308;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1259: goto B1259;
      1265: goto B1265;
      1271: goto B1271;
      1281: goto B1281;
      1286: goto B1286;
      1293: goto B1293;
      1308: goto B1308;
    else D.Trap('invalid continuation') end;
  B1259:
    D.Reserve(2);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1265;
    D.Enter(4,D.Frame^);
    Exit;
  B1265:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 <> 12);
    if v2=0 then begin D.Step(1286); goto B1286 end else begin D.Step(1271); goto B1271 end;
  B1271:
    v1 := D.Pool()+203;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1281;
    D.Enter(7,D.Frame^);
    Exit;
  B1281:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1286;
    D.Enter(24,D.Frame^);
    Exit;
  B1286:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 1293;
    D.Invoke(D.Target(5),34);
    Exit;
  B1293:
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
    PC := 1308;
    D.Enter(7,D.Frame^);
    Exit;
  B1308:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1311, B1323, B1324, B1331, B1339, B1365, B1375, B1380, B1393, B1406, B1409, B1417, B1420, B1425, B1439, B1449, B1455, B1456, B1464, B1467, B1472, B1486, B1496, B1502, B1503, B1511, B1514, B1519, B1561, B1572, B1581, B1582, B1585, B1586, B1596, B1601;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      1311: goto B1311;
      1323: goto B1323;
      1324: goto B1324;
      1331: goto B1331;
      1339: goto B1339;
      1365: goto B1365;
      1375: goto B1375;
      1380: goto B1380;
      1393: goto B1393;
      1406: goto B1406;
      1409: goto B1409;
      1417: goto B1417;
      1420: goto B1420;
      1425: goto B1425;
      1439: goto B1439;
      1449: goto B1449;
      1455: goto B1455;
      1456: goto B1456;
      1464: goto B1464;
      1467: goto B1467;
      1472: goto B1472;
      1486: goto B1486;
      1496: goto B1496;
      1502: goto B1502;
      1503: goto B1503;
      1511: goto B1511;
      1514: goto B1514;
      1519: goto B1519;
      1561: goto B1561;
      1572: goto B1572;
      1581: goto B1581;
      1582: goto B1582;
      1585: goto B1585;
      1586: goto B1586;
      1596: goto B1596;
      1601: goto B1601;
    else D.Trap('invalid continuation') end;
  B1311:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v3;
    PC := 1323;
    D.Enter(8,D.Frame^);
    Exit;
  B1323:
    PC := 1324;
    D.Enter(4,D.Frame^);
    Exit;
  B1324:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 16);
    if v2=0 then begin D.Step(1586); goto B1586 end else begin D.Step(1331); goto B1331 end;
  B1331:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 1339;
    D.Invoke(D.Target(5),34);
    Exit;
  B1339:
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
    PC := 1365;
    D.Enter(7,D.Frame^);
    Exit;
  B1365:
    D.Release(5);
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],16);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(1582); goto B1582 end else begin D.Step(1375); goto B1375 end;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1582); goto B1582 end else begin D.Step(1380); goto B1380 end;
  B1380:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1393;
    D.Invoke(D.Target(9),3);
    Exit;
  B1393:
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
    PC := 1406;
    D.Invoke(D.Target(5),34);
    Exit;
  B1406:
    D.Words[D.Check(D.Frame^+9)] := 0;
    PC := 1409;
    D.Enter(8,D.Frame^);
    Exit;
  B1409:
    v1 := D.Pool()+222;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1417;
    D.Enter(7,D.Frame^);
    Exit;
  B1417:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1420); goto B1420 end;
  B1420:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1449); goto B1449 end else begin D.Step(1425); goto B1425 end;
  B1425:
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
    PC := 1439;
    D.Enter(7,D.Frame^);
    Exit;
  B1439:
    D.Release(1);
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1420); goto B1420 end;
  B1449:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1496); goto B1496 end else begin D.Step(1455); goto B1455 end;
  B1455:
    PC := 1456;
    D.Enter(8,D.Frame^);
    Exit;
  B1456:
    v1 := D.Pool()+227;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1464;
    D.Enter(7,D.Frame^);
    Exit;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1467); goto B1467 end;
  B1467:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1496); goto B1496 end else begin D.Step(1472); goto B1472 end;
  B1472:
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
    PC := 1486;
    D.Enter(7,D.Frame^);
    Exit;
  B1486:
    D.Release(1);
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1467); goto B1467 end;
  B1496:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1572); goto B1572 end else begin D.Step(1502); goto B1502 end;
  B1502:
    PC := 1503;
    D.Enter(8,D.Frame^);
    Exit;
  B1503:
    v1 := D.Pool()+231;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1511;
    D.Enter(7,D.Frame^);
    Exit;
  B1511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1514); goto B1514 end;
  B1514:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1572); goto B1572 end else begin D.Step(1519); goto B1519 end;
  B1519:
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
    PC := 1561;
    D.Enter(7,D.Frame^);
    Exit;
  B1561:
    D.Release(2);
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],8);
    v2 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1514); goto B1514 end;
  B1572:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1581;
    D.Invoke(D.Target(9),3);
    Exit;
  B1581:
    D.ReturnFrame();
    Exit;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1585;
    D.Enter(24,D.Frame^);
    Exit;
  B1585:
    D.ReturnFrame();
    Exit;
  B1586:
    v1 := D.Pool()+235;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1596;
    D.Enter(7,D.Frame^);
    Exit;
  B1596:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1601;
    D.Enter(24,D.Frame^);
    Exit;
  B1601:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1602, B1617, B1619, B1623, B1624, B1626, B1633, B1636, B1644, B1652, B1660, B1685, B1687, B1699, B1703, B1713, B1717, B1725;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1602: goto B1602;
      1617: goto B1617;
      1619: goto B1619;
      1623: goto B1623;
      1624: goto B1624;
      1626: goto B1626;
      1633: goto B1633;
      1636: goto B1636;
      1644: goto B1644;
      1652: goto B1652;
      1660: goto B1660;
      1685: goto B1685;
      1687: goto B1687;
      1699: goto B1699;
      1703: goto B1703;
      1713: goto B1713;
      1717: goto B1717;
      1725: goto B1725;
    else D.Trap('invalid continuation') end;
  B1602:
    D.Reserve(6);
    v1 := D.Pool()+252;
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v3;
    PC := 1617;
    D.Enter(20,D.Frame^);
    Exit;
  B1617:
    PC := 1619;
    D.Enter(21,D.Frame^);
    Exit;
  B1619:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1623;
    D.Enter(5,D.Frame^);
    Exit;
  B1623:
    PC := 1624;
    D.Enter(4,D.Frame^);
    Exit;
  B1624:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1626;
    D.Enter(1,D.Frame^);
    Exit;
  B1626:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1660); goto B1660 end else begin D.Step(1633); goto B1633 end;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1636:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+239;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1687); goto B1687 end;
  B1644:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+240;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1687); goto B1687 end;
  B1652:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+241;
    D.ForwardWords(v1,v2,2);
    begin D.Step(1687); goto B1687 end;
  B1660:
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
    PC := 1685;
    D.Invoke(D.Target(3),4);
    Exit;
  B1685:
    D.Release(3);
    begin D.Step(1687); goto B1687 end;
  B1687:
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
    PC := 1699;
    D.Enter(7,D.Frame^);
    Exit;
  B1699:
    D.Release(2);
    PC := 1703;
    D.Enter(28,D.Frame^);
    Exit;
  B1703:
    v1 := D.Pool()+249;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1713;
    D.Enter(7,D.Frame^);
    Exit;
  B1713:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1717;
    D.Enter(9,D.Frame^);
    Exit;
  B1717:
    v1 := D.Pool()+251;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1725;
    D.Enter(7,D.Frame^);
    Exit;
  B1725:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B1726, B1742, B1746, B1747, B1749, B1756, B1759, B1767, B1769, B1777, B1779, B1790, B1792, B1802, B1806, B1816, B1820, B1828;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1726: goto B1726;
      1742: goto B1742;
      1746: goto B1746;
      1747: goto B1747;
      1749: goto B1749;
      1756: goto B1756;
      1759: goto B1759;
      1767: goto B1767;
      1769: goto B1769;
      1777: goto B1777;
      1779: goto B1779;
      1790: goto B1790;
      1792: goto B1792;
      1802: goto B1802;
      1806: goto B1806;
      1816: goto B1816;
      1820: goto B1820;
      1828: goto B1828;
    else D.Trap('invalid continuation') end;
  B1726:
    D.Reserve(4);
    v1 := D.Pool()+269;
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Global(8)] := 1;
    D.Words[D.Global(7)] := 0;
    PC := 1742;
    D.Enter(21,D.Frame^);
    Exit;
  B1742:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1746;
    D.Enter(5,D.Frame^);
    Exit;
  B1746:
    PC := 1747;
    D.Enter(4,D.Frame^);
    Exit;
  B1747:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1749;
    D.Enter(1,D.Frame^);
    Exit;
  B1749:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1779); goto B1779 end else begin D.Step(1756); goto B1756 end;
  B1756:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1759:
    v1 := D.Pool()+255;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1767;
    D.Enter(7,D.Frame^);
    Exit;
  B1767:
    begin D.Step(1792); goto B1792 end;
  B1769:
    v1 := D.Pool()+258;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1777;
    D.Enter(7,D.Frame^);
    Exit;
  B1777:
    begin D.Step(1792); goto B1792 end;
  B1779:
    v1 := D.Argument();
    v2 := D.Pool()+262;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1790;
    D.Enter(7,D.Frame^);
    Exit;
  B1790:
    D.Release(1);
    begin D.Step(1792); goto B1792 end;
  B1792:
    v1 := D.Pool()+263;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1802;
    D.Enter(7,D.Frame^);
    Exit;
  B1802:
    D.Release(1);
    PC := 1806;
    D.Enter(28,D.Frame^);
    Exit;
  B1806:
    v1 := D.Pool()+266;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1816;
    D.Enter(7,D.Frame^);
    Exit;
  B1816:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1820;
    D.Enter(9,D.Frame^);
    Exit;
  B1820:
    v1 := D.Pool()+268;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1828;
    D.Enter(7,D.Frame^);
    Exit;
  B1828:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B1829, B1838, B1844, B1849, B1854, B1857, B1862, B1868, B1871, B1876, B1878, B1883, B1885, B1890, B1892, B1903, B1905, B1908, B1917, B1922;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1829: goto B1829;
      1838: goto B1838;
      1844: goto B1844;
      1849: goto B1849;
      1854: goto B1854;
      1857: goto B1857;
      1862: goto B1862;
      1868: goto B1868;
      1871: goto B1871;
      1876: goto B1876;
      1878: goto B1878;
      1883: goto B1883;
      1885: goto B1885;
      1890: goto B1890;
      1892: goto B1892;
      1903: goto B1903;
      1905: goto B1905;
      1908: goto B1908;
      1917: goto B1917;
      1922: goto B1922;
    else D.Trap('invalid continuation') end;
  B1829:
    D.Reserve(5);
    v1 := D.Pool()+279;
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 1838;
    D.Enter(4,D.Frame^);
    Exit;
  B1838:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+272;
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1844;
    D.Enter(10,D.Frame^);
    Exit;
  B1844:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 31;
    begin D.Step(1849); goto B1849 end;
  B1849:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1908); goto B1908 end else begin D.Step(1854); goto B1854 end;
  B1854:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1862); goto B1862 end else begin D.Step(1857); goto B1857 end;
  B1857:
    v1 := D.Pool()+273;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1862;
    D.Enter(10,D.Frame^);
    Exit;
  B1862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1892); goto B1892 end else begin D.Step(1868); goto B1868 end;
  B1868:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1871:
    v1 := D.Pool()+274;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1876;
    D.Enter(10,D.Frame^);
    Exit;
  B1876:
    begin D.Step(1905); goto B1905 end;
  B1878:
    v1 := D.Pool()+275;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1883;
    D.Enter(10,D.Frame^);
    Exit;
  B1883:
    begin D.Step(1905); goto B1905 end;
  B1885:
    v1 := D.Pool()+276;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1890;
    D.Enter(10,D.Frame^);
    Exit;
  B1890:
    begin D.Step(1905); goto B1905 end;
  B1892:
    v1 := D.Argument();
    v2 := D.Pool()+277;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1903;
    D.Enter(7,D.Frame^);
    Exit;
  B1903:
    D.Release(1);
    begin D.Step(1905); goto B1905 end;
  B1905:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1908); goto B1908 end;
  B1908:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1849); goto B1849 end else begin D.Step(1917); goto B1917 end;
  B1917:
    v1 := D.Pool()+278;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1922;
    D.Enter(10,D.Frame^);
    Exit;
  B1922:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B1923, B1931, B1932, B1939, B1941, B1942, B1943, B1946, B1947, B1960, B1963, B1969, B1971, B1973, B1979, B1980, B1982, B1984, B1990, B1991, B1993, B1995, B2001, B2009, B2013, B2016, B2018, B2020, B2026, B2027, B2029, B2035, B2036, B2042, B2044, B2050, B2052, B2058, B2059, B2061, B2067, B2068, B2070, B2072, B2078, B2080, B2086, B2087, B2089, B2095, B2097, B2102, B2110, B2114, B2117, B2119, B2121, B2126, B2127, B2129, B2131, B2133, B2135, B2137, B2142, B2143, B2145, B2147, B2149, B2151, B2156, B2157, B2163, B2165, B2167, B2169, B2171, B2176, B2177, B2183, B2185, B2187, B2190, B2192, B2197, B2198, B2200, B2202, B2204, B2207, B2209, B2214, B2215, B2221, B2223, B2225;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1923: goto B1923;
      1931: goto B1931;
      1932: goto B1932;
      1939: goto B1939;
      1941: goto B1941;
      1942: goto B1942;
      1943: goto B1943;
      1946: goto B1946;
      1947: goto B1947;
      1960: goto B1960;
      1963: goto B1963;
      1969: goto B1969;
      1971: goto B1971;
      1973: goto B1973;
      1979: goto B1979;
      1980: goto B1980;
      1982: goto B1982;
      1984: goto B1984;
      1990: goto B1990;
      1991: goto B1991;
      1993: goto B1993;
      1995: goto B1995;
      2001: goto B2001;
      2009: goto B2009;
      2013: goto B2013;
      2016: goto B2016;
      2018: goto B2018;
      2020: goto B2020;
      2026: goto B2026;
      2027: goto B2027;
      2029: goto B2029;
      2035: goto B2035;
      2036: goto B2036;
      2042: goto B2042;
      2044: goto B2044;
      2050: goto B2050;
      2052: goto B2052;
      2058: goto B2058;
      2059: goto B2059;
      2061: goto B2061;
      2067: goto B2067;
      2068: goto B2068;
      2070: goto B2070;
      2072: goto B2072;
      2078: goto B2078;
      2080: goto B2080;
      2086: goto B2086;
      2087: goto B2087;
      2089: goto B2089;
      2095: goto B2095;
      2097: goto B2097;
      2102: goto B2102;
      2110: goto B2110;
      2114: goto B2114;
      2117: goto B2117;
      2119: goto B2119;
      2121: goto B2121;
      2126: goto B2126;
      2127: goto B2127;
      2129: goto B2129;
      2131: goto B2131;
      2133: goto B2133;
      2135: goto B2135;
      2137: goto B2137;
      2142: goto B2142;
      2143: goto B2143;
      2145: goto B2145;
      2147: goto B2147;
      2149: goto B2149;
      2151: goto B2151;
      2156: goto B2156;
      2157: goto B2157;
      2163: goto B2163;
      2165: goto B2165;
      2167: goto B2167;
      2169: goto B2169;
      2171: goto B2171;
      2176: goto B2176;
      2177: goto B2177;
      2183: goto B2183;
      2185: goto B2185;
      2187: goto B2187;
      2190: goto B2190;
      2192: goto B2192;
      2197: goto B2197;
      2198: goto B2198;
      2200: goto B2200;
      2202: goto B2202;
      2204: goto B2204;
      2207: goto B2207;
      2209: goto B2209;
      2214: goto B2214;
      2215: goto B2215;
      2221: goto B2221;
      2223: goto B2223;
      2225: goto B2225;
    else D.Trap('invalid continuation') end;
  B1923:
    D.Reserve(4);
    v1 := D.Pool()+373;
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(1931); goto B1931 end;
  B1931:
    PC := 1932;
    D.Enter(1,D.Frame^);
    Exit;
  B1932:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 82);
    if v2=0 then begin D.Step(1943); goto B1943 end else begin D.Step(1939); goto B1939 end;
  B1939:
    PC := 1941;
    D.Enter(22,D.Frame^);
    Exit;
  B1941:
    PC := 1942;
    D.Enter(1,D.Frame^);
    Exit;
  B1942:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1943); goto B1943 end;
  B1943:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1947); goto B1947 end else begin D.Step(1946); goto B1946 end;
  B1946:
    PC := 1947;
    D.Enter(8,D.Frame^);
    Exit;
  B1947:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (32));
    v3 := Ord((v2>=0) and (v2<=55));
    D.ResultWord(v2);
    if v3=0 then begin PC := 2368; Exit end else begin D.Step(1960); goto B1960 end;
  B1960:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1963:
    v1 := D.Pool()+282;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1969;
    D.Enter(19,D.Frame^);
    Exit;
  B1969:
    PC := 1971;
    D.Enter(26,D.Frame^);
    Exit;
  B1971:
    begin D.Step(1931); goto B1931 end;
  B1973:
    v1 := D.Pool()+285;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1979;
    D.Enter(19,D.Frame^);
    Exit;
  B1979:
    PC := 1980;
    D.Enter(15,D.Frame^);
    Exit;
  B1980:
    PC := 1982;
    D.Enter(26,D.Frame^);
    Exit;
  B1982:
    begin D.Step(1931); goto B1931 end;
  B1984:
    v1 := D.Pool()+287;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 1990;
    D.Enter(19,D.Frame^);
    Exit;
  B1990:
    PC := 1991;
    D.Enter(15,D.Frame^);
    Exit;
  B1991:
    PC := 1993;
    D.Enter(26,D.Frame^);
    Exit;
  B1993:
    begin D.Step(1931); goto B1931 end;
  B1995:
    v1 := D.Pool()+290;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2001;
    D.Enter(19,D.Frame^);
    Exit;
  B2001:
    v1 := D.Pool()+292;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 2009;
    D.Enter(4,D.Frame^);
    Exit;
  B2009:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 2013;
    D.Enter(7,D.Frame^);
    Exit;
  B2013:
    D.Release(1);
    PC := 2016;
    D.Enter(15,D.Frame^);
    Exit;
  B2016:
    PC := 2018;
    D.Enter(26,D.Frame^);
    Exit;
  B2018:
    begin D.Step(1931); goto B1931 end;
  B2020:
    v1 := D.Pool()+295;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2026;
    D.Enter(19,D.Frame^);
    Exit;
  B2026:
    PC := 2027;
    D.Enter(15,D.Frame^);
    Exit;
  B2027:
    begin D.Step(1931); goto B1931 end;
  B2029:
    v1 := D.Pool()+297;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2035;
    D.Enter(19,D.Frame^);
    Exit;
  B2035:
    PC := 2036;
    D.Enter(15,D.Frame^);
    Exit;
  B2036:
    v1 := D.Pool()+299;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2042;
    D.Enter(18,D.Frame^);
    Exit;
  B2042:
    begin D.Step(1931); goto B1931 end;
  B2044:
    v1 := D.Pool()+300;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2050;
    D.Enter(19,D.Frame^);
    Exit;
  B2050:
    begin D.Step(1931); goto B1931 end;
  B2052:
    v1 := D.Pool()+302;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2058;
    D.Enter(19,D.Frame^);
    Exit;
  B2058:
    PC := 2059;
    D.Enter(15,D.Frame^);
    Exit;
  B2059:
    begin D.Step(1931); goto B1931 end;
  B2061:
    v1 := D.Pool()+304;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2067;
    D.Enter(19,D.Frame^);
    Exit;
  B2067:
    PC := 2068;
    D.Enter(15,D.Frame^);
    Exit;
  B2068:
    PC := 2070;
    D.Enter(26,D.Frame^);
    Exit;
  B2070:
    begin D.Step(1931); goto B1931 end;
  B2072:
    v1 := D.Pool()+305;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2078;
    D.Enter(19,D.Frame^);
    Exit;
  B2078:
    begin D.Step(1931); goto B1931 end;
  B2080:
    v1 := D.Pool()+308;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2086;
    D.Enter(19,D.Frame^);
    Exit;
  B2086:
    PC := 2087;
    D.Enter(15,D.Frame^);
    Exit;
  B2087:
    begin D.Step(1931); goto B1931 end;
  B2089:
    v1 := D.Pool()+311;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2095;
    D.Enter(19,D.Frame^);
    Exit;
  B2095:
    begin D.Step(1931); goto B1931 end;
  B2097:
    v1 := D.Pool()+313;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2102;
    D.Enter(11,D.Frame^);
    Exit;
  B2102:
    v1 := D.Pool()+315;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 2110;
    D.Enter(4,D.Frame^);
    Exit;
  B2110:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 2114;
    D.Enter(7,D.Frame^);
    Exit;
  B2114:
    D.Release(1);
    PC := 2117;
    D.Enter(15,D.Frame^);
    Exit;
  B2117:
    begin D.Step(1931); goto B1931 end;
  B2119:
    PC := 2121;
    D.Enter(21,D.Frame^);
    Exit;
  B2121:
    v1 := D.Pool()+318;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2126;
    D.Enter(11,D.Frame^);
    Exit;
  B2126:
    PC := 2127;
    D.Enter(14,D.Frame^);
    Exit;
  B2127:
    PC := 2129;
    D.Enter(32,D.Frame^);
    Exit;
  B2129:
    PC := 2131;
    D.Enter(25,D.Frame^);
    Exit;
  B2131:
    PC := 2133;
    D.Enter(17,D.Frame^);
    Exit;
  B2133:
    begin D.Step(1931); goto B1931 end;
  B2135:
    PC := 2137;
    D.Enter(21,D.Frame^);
    Exit;
  B2137:
    v1 := D.Pool()+320;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2142;
    D.Enter(11,D.Frame^);
    Exit;
  B2142:
    PC := 2143;
    D.Enter(14,D.Frame^);
    Exit;
  B2143:
    PC := 2145;
    D.Enter(25,D.Frame^);
    Exit;
  B2145:
    PC := 2147;
    D.Enter(17,D.Frame^);
    Exit;
  B2147:
    begin D.Step(1931); goto B1931 end;
  B2149:
    PC := 2151;
    D.Enter(21,D.Frame^);
    Exit;
  B2151:
    v1 := D.Pool()+322;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2156;
    D.Enter(11,D.Frame^);
    Exit;
  B2156:
    PC := 2157;
    D.Enter(14,D.Frame^);
    Exit;
  B2157:
    v1 := D.Pool()+324;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2163;
    D.Enter(18,D.Frame^);
    Exit;
  B2163:
    PC := 2165;
    D.Enter(25,D.Frame^);
    Exit;
  B2165:
    PC := 2167;
    D.Enter(17,D.Frame^);
    Exit;
  B2167:
    begin D.Step(1931); goto B1931 end;
  B2169:
    PC := 2171;
    D.Enter(21,D.Frame^);
    Exit;
  B2171:
    v1 := D.Pool()+326;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2176;
    D.Enter(11,D.Frame^);
    Exit;
  B2176:
    PC := 2177;
    D.Enter(14,D.Frame^);
    Exit;
  B2177:
    v1 := D.Pool()+328;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2183;
    D.Enter(18,D.Frame^);
    Exit;
  B2183:
    PC := 2185;
    D.Enter(25,D.Frame^);
    Exit;
  B2185:
    PC := 2187;
    D.Enter(17,D.Frame^);
    Exit;
  B2187:
    begin D.Step(1931); goto B1931 end;
  B2190:
    PC := 2192;
    D.Enter(21,D.Frame^);
    Exit;
  B2192:
    v1 := D.Pool()+330;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2197;
    D.Enter(11,D.Frame^);
    Exit;
  B2197:
    PC := 2198;
    D.Enter(14,D.Frame^);
    Exit;
  B2198:
    PC := 2200;
    D.Enter(32,D.Frame^);
    Exit;
  B2200:
    PC := 2202;
    D.Enter(25,D.Frame^);
    Exit;
  B2202:
    PC := 2204;
    D.Enter(17,D.Frame^);
    Exit;
  B2204:
    begin D.Step(1931); goto B1931 end;
  B2207:
    PC := 2209;
    D.Enter(21,D.Frame^);
    Exit;
  B2209:
    v1 := D.Pool()+331;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2214;
    D.Enter(11,D.Frame^);
    Exit;
  B2214:
    PC := 2215;
    D.Enter(14,D.Frame^);
    Exit;
  B2215:
    v1 := D.Pool()+333;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2221;
    D.Enter(18,D.Frame^);
    Exit;
  B2221:
    PC := 2223;
    D.Enter(27,D.Frame^);
    Exit;
  B2223:
    PC := 2225;
    D.Enter(17,D.Frame^);
    Exit;
  B2225:
    begin D.Step(1931); goto B1931 end;
  end;
  procedure Routine33_1;
  label B2228, B2230, B2235, B2236, B2242, B2244, B2247, B2249, B2254, B2260, B2262, B2265, B2267, B2270, B2275, B2281, B2284, B2289, B2295, B2298, B2303, B2306, B2309, B2314, B2323, B2327, B2331, B2335, B2339, B2344, B2345, B2347, B2349, B2351, B2357, B2362, B2365, B2368, B2369, B2375, B2388, B2390;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2228: goto B2228;
      2230: goto B2230;
      2235: goto B2235;
      2236: goto B2236;
      2242: goto B2242;
      2244: goto B2244;
      2247: goto B2247;
      2249: goto B2249;
      2254: goto B2254;
      2260: goto B2260;
      2262: goto B2262;
      2265: goto B2265;
      2267: goto B2267;
      2270: goto B2270;
      2275: goto B2275;
      2281: goto B2281;
      2284: goto B2284;
      2289: goto B2289;
      2295: goto B2295;
      2298: goto B2298;
      2303: goto B2303;
      2306: goto B2306;
      2309: goto B2309;
      2314: goto B2314;
      2323: goto B2323;
      2327: goto B2327;
      2331: goto B2331;
      2335: goto B2335;
      2339: goto B2339;
      2344: goto B2344;
      2345: goto B2345;
      2347: goto B2347;
      2349: goto B2349;
      2351: goto B2351;
      2357: goto B2357;
      2362: goto B2362;
      2365: goto B2365;
      2368: goto B2368;
      2369: goto B2369;
      2375: goto B2375;
      2388: goto B2388;
      2390: goto B2390;
    else D.Trap('invalid continuation') end;
  B2228:
    PC := 2230;
    D.Enter(21,D.Frame^);
    Exit;
  B2230:
    v1 := D.Pool()+334;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2235;
    D.Enter(11,D.Frame^);
    Exit;
  B2235:
    PC := 2236;
    D.Enter(14,D.Frame^);
    Exit;
  B2236:
    v1 := D.Pool()+336;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2242;
    D.Enter(18,D.Frame^);
    Exit;
  B2242:
    PC := 2244;
    D.Enter(17,D.Frame^);
    Exit;
  B2244:
    begin PC := 1931; Exit end;
  B2247:
    PC := 2249;
    D.Enter(21,D.Frame^);
    Exit;
  B2249:
    v1 := D.Pool()+338;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2254;
    D.Enter(11,D.Frame^);
    Exit;
  B2254:
    v1 := D.Pool()+340;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2260;
    D.Enter(18,D.Frame^);
    Exit;
  B2260:
    PC := 2262;
    D.Enter(17,D.Frame^);
    Exit;
  B2262:
    begin PC := 1931; Exit end;
  B2265:
    PC := 2267;
    D.Enter(30,D.Frame^);
    Exit;
  B2267:
    begin PC := 1931; Exit end;
  B2270:
    v1 := D.Pool()+342;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2275;
    D.Enter(11,D.Frame^);
    Exit;
  B2275:
    v1 := D.Pool()+344;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2281;
    D.Enter(18,D.Frame^);
    Exit;
  B2281:
    begin PC := 1931; Exit end;
  B2284:
    v1 := D.Pool()+345;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2289;
    D.Enter(11,D.Frame^);
    Exit;
  B2289:
    v1 := D.Pool()+347;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2295;
    D.Enter(18,D.Frame^);
    Exit;
  B2295:
    begin PC := 1931; Exit end;
  B2298:
    v1 := D.Pool()+349;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2303;
    D.Enter(11,D.Frame^);
    Exit;
  B2303:
    begin PC := 1931; Exit end;
  B2306:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(2344); goto B2344 end else begin D.Step(2309); goto B2309 end;
  B2309:
    v1 := D.Pool()+351;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2314;
    D.Enter(11,D.Frame^);
    Exit;
  B2314:
    v1 := D.Pool()+353;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 2323;
    D.Enter(4,D.Frame^);
    Exit;
  B2323:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.SaveValues();
    PC := 2327;
    D.Enter(4,D.Frame^);
    Exit;
  B2327:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.SaveValues();
    PC := 2331;
    D.Enter(2,D.Frame^);
    Exit;
  B2331:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.SaveValues();
    PC := 2335;
    D.Enter(1,D.Frame^);
    Exit;
  B2335:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(3);
    PC := 2339;
    D.Enter(7,D.Frame^);
    Exit;
  B2339:
    D.Release(4);
    begin PC := 1931; Exit end;
  B2344:
    PC := 2345;
    D.Enter(4,D.Frame^);
    Exit;
  B2345:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 2347;
    D.Enter(4,D.Frame^);
    Exit;
  B2347:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 2349;
    D.Enter(2,D.Frame^);
    Exit;
  B2349:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 2351;
    D.Enter(1,D.Frame^);
    Exit;
  B2351:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin PC := 1931; Exit end;
  B2357:
    v1 := D.Pool()+362;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2362;
    D.Enter(11,D.Frame^);
    Exit;
  B2362:
    D.ResultWord(1);
    PC := 2365;
    D.Enter(29,D.Frame^);
    Exit;
  B2365:
    begin PC := 1931; Exit end;
  B2368:
    v1 := D.Argument();
    begin D.Step(2369); goto B2369 end;
  B2369:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 253);
    if v2=0 then begin D.Step(2390); goto B2390 end else begin D.Step(2375); goto B2375 end;
  B2375:
    v1 := D.Pool()+364;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2388;
    D.Invoke(D.Target(6),5);
    Exit;
  B2388:
    D.Release(1);
    begin D.Step(2390); goto B2390 end;
  B2390:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2391, B2404, B2414, B2427, B2430, B2436, B2454, B2458, B2472, B2474, B2481, B2482, B2487, B2500, B2503, B2504, B2506, B2508, B2518;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2391: goto B2391;
      2404: goto B2404;
      2414: goto B2414;
      2427: goto B2427;
      2430: goto B2430;
      2436: goto B2436;
      2454: goto B2454;
      2458: goto B2458;
      2472: goto B2472;
      2474: goto B2474;
      2481: goto B2481;
      2482: goto B2482;
      2487: goto B2487;
      2500: goto B2500;
      2503: goto B2503;
      2504: goto B2504;
      2506: goto B2506;
      2508: goto B2508;
      2518: goto B2518;
    else D.Trap('invalid continuation') end;
  B2391:
    D.Reserve(1);
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(20);
    PC := 2404;
    D.Invoke(D.Target(5),34);
    Exit;
  B2404:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1297699839);
    if v3=0 then begin D.Step(2430); goto B2430 end else begin D.Step(2414); goto B2414 end;
  B2414:
    v1 := D.Pool()+429;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2427;
    D.Invoke(D.Target(6),5);
    Exit;
  B2427:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(2458); goto B2458 end else begin D.Step(2436); goto B2436 end;
  B2436:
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
    PC := 2454;
    D.Invoke(D.Target(6),5);
    Exit;
  B2454:
    D.Release(3);
    begin D.Step(2474); goto B2474 end;
  B2458:
    v1 := D.Pool()+456;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2472;
    D.Invoke(D.Target(6),5);
    Exit;
  B2472:
    D.Release(1);
    begin D.Step(2474); goto B2474 end;
  B2474:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2481;
    D.Invoke(D.Target(5),16);
    Exit;
  B2481:
    PC := 2482;
    D.Enter(1,D.Frame^);
    Exit;
  B2482:
    v1 := D.Argument();
    v2 := Ord(v1 <> 80);
    if v2=0 then begin D.Step(2503); goto B2503 end else begin D.Step(2487); goto B2487 end;
  B2487:
    v1 := D.Pool()+462;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2500;
    D.Invoke(D.Target(6),5);
    Exit;
  B2500:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2503:
    PC := 2504;
    D.Enter(6,D.Frame^);
    Exit;
  B2504:
    PC := 2506;
    D.Enter(31,D.Frame^);
    Exit;
  B2506:
    PC := 2508;
    D.Enter(33,D.Frame^);
    Exit;
  B2508:
    v1 := D.Pool()+472;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2518;
    D.Invoke(D.Target(6),5);
    Exit;
  B2518:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2519, B2530, B2533, B2540, B2549, B2551, B2562, B2570, B2581, B2587, B2626, B2642, B2650, B2662, B2667, B2669, B2674, B2680, B2692, B2694;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2519: goto B2519;
      2530: goto B2530;
      2533: goto B2533;
      2540: goto B2540;
      2549: goto B2549;
      2551: goto B2551;
      2562: goto B2562;
      2570: goto B2570;
      2581: goto B2581;
      2587: goto B2587;
      2626: goto B2626;
      2642: goto B2642;
      2650: goto B2650;
      2662: goto B2662;
      2667: goto B2667;
      2669: goto B2669;
      2674: goto B2674;
      2680: goto B2680;
      2692: goto B2692;
      2694: goto B2694;
    else D.Trap('invalid continuation') end;
  B2519:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2533); goto B2533 end else begin D.Step(2530); goto B2530 end;
  B2530:
    D.Finished^ := True;
    Exit;
  B2533:
    D.ResultWord(45);
    D.ResultWord(120);
    PC := 2540;
    D.Invoke(D.Target(7),3);
    Exit;
  B2540:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(5)] := v2;
    D.ResultWord(45);
    D.ResultWord(114);
    PC := 2549;
    D.Invoke(D.Target(7),3);
    Exit;
  B2549:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2570); goto B2570 end else begin D.Step(2551); goto B2551 end;
  B2551:
    v1 := D.Global(11);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := LongInt(Int64(v2) + (12));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 2562;
    D.Invoke(D.Target(5),62);
    Exit;
  B2562:
    v1 := D.Words[D.Global(10)];
    v2 := D.Pool()+473;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(2587); goto B2587 end;
  B2570:
    v1 := D.Global(11);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 2581;
    D.Invoke(D.Target(5),62);
    Exit;
  B2581:
    v1 := D.Words[D.Global(10)];
    v2 := D.Pool()+474;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(2587); goto B2587 end;
  B2587:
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
    PC := 2626;
    D.Invoke(D.Target(3),4);
    Exit;
  B2626:
    D.Release(4);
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
    PC := 2642;
    D.Invoke(D.Target(5),63);
    Exit;
  B2642:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2667); goto B2667 end else begin D.Step(2650); goto B2650 end;
  B2650:
    v1 := D.Pool()+478;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2662;
    D.Invoke(D.Target(6),5);
    Exit;
  B2662:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B2667:
    PC := 2669;
    D.Enter(34,D.Frame^);
    Exit;
  B2669:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 2674;
    D.Invoke(D.Target(5),3);
    Exit;
  B2674:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2694); goto B2694 end else begin D.Step(2680); goto B2680 end;
  B2680:
    v1 := D.Pool()+482;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2692;
    D.Invoke(D.Target(6),5);
    Exit;
  B2692:
    D.Release(1);
    begin D.Step(2694); goto B2694 end;
  B2694:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    140..149: Routine1;
    151..154: Routine2;
    159..162: Routine3;
    168..216: Routine4;
    217..252: Routine5;
    259..284: Routine6;
    287..305: Routine7;
    308..344: Routine8;
    347..433: Routine9;
    436..450: Routine10;
    453..467: Routine11;
    470..484: Routine12;
    487..571: Routine13;
    574..581: Routine14;
    582..589: Routine15;
    590..638: Routine16;
    639..653: Routine17;
    656..675: Routine18;
    678..699: Routine19;
    703..715: Routine20;
    721..725: Routine21;
    726..776: Routine22;
    777..1065: Routine23;
    1066..1086: Routine24;
    1087..1126: Routine25;
    1127..1186: Routine26;
    1189..1256: Routine27;
    1259..1308: Routine28;
    1311..1601: Routine29;
    1602..1725: Routine30;
    1726..1828: Routine31;
    1829..1922: Routine32;
    1923..2225: Routine33;
    2228..2390: Routine33_1;
    2391..2518: Routine34;
    2519..2694: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

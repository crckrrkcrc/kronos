unit ExAot180_sv;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from mx/sv.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init180(var Image: TCodeModule);
procedure Run180(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init180(var Image: TCodeModule);
  const DataBytes: array[0..1575] of Byte = (
    115,118,0,0,32,32,32,32,32,0,0,0,37,115,92,110,0,0,0,0,32,32,32,32,32,0,0,0,37,48,50,100,
    45,37,48,50,100,45,37,48,50,100,32,37,48,50,100,58,37,48,50,100,46,37,48,50,100,0,0,0,37,115,0,0,
    37,115,0,0,37,45,49,48,46,56,115,0,37,45,53,46,53,115,61,0,73,78,84,32,32,32,0,0,66,79,79,76,
    32,32,0,0,67,72,65,82,32,32,0,0,66,73,84,83,32,32,0,0,82,69,65,76,32,32,0,0,65,68,68,82,
    32,32,0,0,87,79,82,68,32,32,0,0,78,65,78,32,32,32,0,0,37,51,35,104,32,32,32,0,11,2,0,0,
    17,2,0,0,237,1,0,0,249,1,0,0,5,2,0,0,243,1,0,0,255,1,0,0,30,2,0,0,30,2,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,
    30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,30,2,0,0,23,2,0,0,116,121,112,101,0,0,0,0,
    98,97,115,101,0,0,0,0,32,0,0,0,39,37,115,39,0,0,0,0,37,51,100,32,32,0,0,0,37,51,36,35,
    104,32,32,0,37,51,36,35,104,32,32,0,111,112,116,105,111,110,115,32,91,37,100,93,58,32,0,0,32,37,48,56,
    104,32,0,0,100,101,102,0,105,109,112,0,112,114,111,103,0,0,0,0,42,37,100,42,0,0,0,0,73,77,80,79,
    82,84,32,37,115,32,37,115,59,32,0,0,40,42,32,91,37,100,93,32,37,115,46,32,0,0,0,0,32,42,41,0,
    24,3,0,0,32,3,0,0,40,3,0,0,68,69,70,73,78,73,84,73,79,78,32,0,73,77,80,76,69,77,69,78,
    84,65,84,73,79,78,32,0,37,100,32,0,77,79,68,85,76,69,32,37,115,59,32,0,40,42,32,91,37,100,93,32,
    37,115,46,32,0,0,0,0,32,42,41,0,153,3,0,0,163,3,0,0,186,3,0,0,123,0,0,0,44,0,0,0,
    118,97,114,0,115,101,113,0,82,79,0,0,37,100,0,0,125,32,32,0,15,4,0,0,22,4,0,0,29,4,0,0,
    91,37,100,44,37,100,93,32,32,0,0,0,101,110,117,109,116,121,112,101,0,0,0,0,114,97,110,103,101,0,0,0,
    109,105,110,0,109,97,120,0,97,114,114,97,121,0,0,0,105,110,100,101,120,61,37,51,35,104,32,32,0,0,0,0,
    111,112,101,110,97,114,114,0,100,121,110,97,114,114,0,0,100,105,109,0,112,111,105,110,116,101,114,0,114,101,99,111,
    114,100,0,0,115,105,122,101,0,0,0,0,115,101,116,0,112,114,111,99,116,121,112,101,0,0,0,0,102,117,110,99,
    116,121,112,101,0,0,0,0,104,105,100,100,101,110,0,0,115,105,122,101,0,0,0,0,108,105,110,107,97,103,101,0,
    112,116,114,61,37,51,35,104,32,32,0,0,112,97,114,109,0,0,0,0,91,37,100,93,32,32,0,0,102,105,101,108,
    100,0,0,0,111,102,115,0,101,110,117,109,0,0,0,0,109,111,100,110,111,0,0,0,118,97,108,0,99,111,110,115,
    116,0,0,0,118,97,108,0,115,116,114,117,99,116,0,0,40,37,100,32,98,121,116,101,115,41,0,0,115,99,111,110,
    115,116,0,0,118,97,114,0,112,114,111,99,0,0,0,0,116,121,112,101,0,0,0,0,109,111,100,110,111,0,0,0,
    109,111,100,117,108,101,0,0,109,111,100,110,111,0,0,0,101,110,100,112,114,111,99,0,112,110,111,0,101,110,100,109,
    111,100,32,0,109,111,100,110,111,0,0,0,120,112,111,115,0,0,0,0,99,111,100,101,61,91,37,51,36,35,104,44,
    37,52,36,35,104,93,32,32,116,101,120,116,61,91,37,52,100,44,37,50,100,93,0,0,101,110,100,95,67,85,0,0,
    112,114,111,99,115,0,0,0,118,97,114,115,0,0,0,0,238,197,203,207,210,210,197,203,212,206,217,202,32,212,197,199,
    32,215,32,211,201,205,198,193,202,204,197,58,32,37,35,104,92,110,0,0,124,4,0,0,132,4,0,0,153,4,0,0,
    176,4,0,0,200,4,0,0,208,4,0,0,223,4,0,0,232,4,0,0,240,4,0,0,249,4,0,0,7,5,0,0,
    185,4,0,0,93,6,0,0,93,6,0,0,93,6,0,0,93,6,0,0,100,5,0,0,119,5,0,0,160,5,0,0,
    75,5,0,0,175,5,0,0,192,5,0,0,207,5,0,0,226,5,0,0,93,6,0,0,93,6,0,0,93,6,0,0,
    93,6,0,0,93,6,0,0,93,6,0,0,93,6,0,0,93,6,0,0,29,5,0,0,57,5,0,0,93,6,0,0,
    93,6,0,0,93,6,0,0,93,6,0,0,93,6,0,0,93,6,0,0,93,6,0,0,93,6,0,0,93,6,0,0,
    93,6,0,0,93,6,0,0,93,6,0,0,93,6,0,0,93,6,0,0,244,5,0,0,93,6,0,0,93,6,0,0,
    21,6,0,0,7,6,0,0,249,5,0,0,72,6,0,0,238,197,203,207,210,210,197,203,212,206,217,202,32,218,193,199,
    207,204,207,215,207,203,32,211,201,205,198,193,202,204,193,32,37,115,92,110,0,0,0,0,240,242,229,228,245,240,242,229,
    246,228,229,238,233,229,58,32,238,197,203,207,210,210,197,203,212,206,193,209,32,215,197,210,211,201,209,32,211,201,205,198,
    193,202,204,193,32,37,115,32,40,37,100,32,215,205,197,211,212,207,32,37,100,41,92,110,0,0,0,0,215,197,210,211,
    201,209,32,211,201,205,198,193,202,204,193,58,32,37,100,92,110,0,0,0,238,197,203,207,210,210,197,203,212,206,217,202,
    32,218,193,199,207,204,207,215,207,203,32,211,201,205,198,193,202,204,193,32,37,115,92,110,0,0,0,0,92,110,0,0,
    114,101,102,0,115,121,109,0,37,115,46,37,115,0,0,0,114,0,0,0,37,115,32,37,37,115,92,110,0,0,0,0,
    37,115,32,37,37,115,92,110,0,0,0,0,242,6,0,0,116,0,0,0,138,0,0,0,146,0,0,0,155,0,0,0,
    204,0,0,0,246,0,0,0,18,1,0,0,39,1,0,0,78,1,0,0,167,1,0,0,184,1,0,0,201,1,0,0,
    218,1,0,0,43,2,0,0,51,2,0,0,59,2,0,0,108,2,0,0,125,2,0,0,147,2,0,0,172,2,0,0,
    190,2,0,0,195,2,0,0,246,2,0,0,120,3,0,0,229,3,0,0,67,4,0,0,86,4,0,0,115,6,0,0,
    12,0,0,0,2,0,0,0,11,0,0,0,20,0,0,0,7,0,0,0,64,0,0,0,4,0,0,0,64,0,0,0,
    3,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'sv'; Path := Name+'.pas';
    Pool := 355; Procs := 29; Code := Procs;
    Multi := 5; Extra := 214;
    Globals := 23; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 45;
    Imports[1].Target := 41;
    Imports[2].Target := 36;
    Imports[3].Target := 43;
    Imports[4].Target := 34;
    Imports[5].Target := 46;
    Imports[6].Target := 53;
  end end;

procedure Run180(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B116, B121, B123, B127, B133, B136;
  var v1, v2: LongInt;
  begin
    case PC of
      116: goto B116;
      121: goto B121;
      123: goto B123;
      127: goto B127;
      133: goto B133;
      136: goto B136;
    else D.Trap('invalid continuation') end;
  B116:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    begin D.Step(121); goto B121 end;
  B121:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    begin D.Step(123); goto B123 end;
  B123:
    D.ResultWord(1);
    PC := 127;
    D.Invoke(D.Target(5),30);
    Exit;
  B127:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(136); goto B136 end else begin D.Step(133); goto B133 end;
  B133:
    D.Trap('TRAP 72');
    Exit;
  B136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B138, B139, B141;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      138: goto B138;
      139: goto B139;
      141: goto B141;
    else D.Trap('invalid continuation') end;
  B138:
    PC := 139;
    D.Enter(1,D.Frame^);
    Exit;
  B139:
    D.SaveValues();
    PC := 141;
    D.Enter(1,D.Frame^);
    Exit;
  B141:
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
  label B146, B147, B149;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      146: goto B146;
      147: goto B147;
      149: goto B149;
    else D.Trap('invalid continuation') end;
  B146:
    PC := 147;
    D.Enter(2,D.Frame^);
    Exit;
  B147:
    D.SaveValues();
    PC := 149;
    D.Enter(2,D.Frame^);
    Exit;
  B149:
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
  label B155, B158, B164, B169, B173, B174, B175, B180, B181, B183, B188, B189, B190, B195, B196, B197, B200, B203;
  var v1, v2: LongInt;
  begin
    case PC of
      155: goto B155;
      158: goto B158;
      164: goto B164;
      169: goto B169;
      173: goto B173;
      174: goto B174;
      175: goto B175;
      180: goto B180;
      181: goto B181;
      183: goto B183;
      188: goto B188;
      189: goto B189;
      190: goto B190;
      195: goto B195;
      196: goto B196;
      197: goto B197;
      200: goto B200;
      203: goto B203;
    else D.Trap('invalid continuation') end;
  B155:
    D.Reserve(1);
    PC := 158;
    D.Enter(1,D.Frame^);
    Exit;
  B158:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 >= 8);
    if v2=0 then begin D.Step(169); goto B169 end else begin D.Step(164); goto B164 end;
  B164:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (128));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(175); goto B175 end else begin D.Step(173); goto B173 end;
  B173:
    PC := 174;
    D.Enter(1,D.Frame^);
    Exit;
  B174:
    D.ReturnFrame();
    Exit;
  B175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(183); goto B183 end else begin D.Step(180); goto B180 end;
  B180:
    PC := 181;
    D.Enter(1,D.Frame^);
    Exit;
  B181:
    v1 := D.Argument();
    v2 := -(v1);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(190); goto B190 end else begin D.Step(188); goto B188 end;
  B188:
    PC := 189;
    D.Enter(2,D.Frame^);
    Exit;
  B189:
    D.ReturnFrame();
    Exit;
  B190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(197); goto B197 end else begin D.Step(195); goto B195 end;
  B195:
    PC := 196;
    D.Enter(3,D.Frame^);
    Exit;
  B196:
    D.ReturnFrame();
    Exit;
  B197:
    D.Trap('TRAP 72');
    Exit;
  B200:
    D.Trap('TRAP 70');
    Exit;
  B203:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B204, B211, B212, B217, B220, B227, B233, B236, B239;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      204: goto B204;
      211: goto B211;
      212: goto B212;
      217: goto B217;
      220: goto B220;
      227: goto B227;
      233: goto B233;
      236: goto B236;
      239: goto B239;
    else D.Trap('invalid continuation') end;
  B204:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    PC := 211;
    D.Enter(1,D.Frame^);
    Exit;
  B211:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(212); goto B212 end;
  B212:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(233); goto B233 end else begin D.Step(217); goto B217 end;
  B217:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(233); goto B233 end else begin D.Step(220); goto B220 end;
  B220:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    PC := 227;
    D.Enter(1,D.Frame^);
    Exit;
  B227:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(212); goto B212 end;
  B233:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(239); goto B239 end else begin D.Step(236); goto B236 end;
  B236:
    D.Trap('TRAP 72');
    Exit;
  B239:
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
  label B246, B271;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      246: goto B246;
      271: goto B271;
    else D.Trap('invalid continuation') end;
  B246:
    D.Words[D.Global(10)] := 32;
    D.Words[D.Global(8)] := 0;
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Global(8);
    v4 := D.Pool()+1;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 271;
    D.Invoke(D.Target(3),6);
    Exit;
  B271:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B274, B292;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      274: goto B274;
      292: goto B292;
    else D.Trap('invalid continuation') end;
  B274:
    D.SaveValues();
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Global(8);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 292;
    D.Invoke(D.Target(3),6);
    Exit;
  B292:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B295, B307, B331;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      295: goto B295;
      307: goto B307;
      331: goto B331;
    else D.Trap('invalid continuation') end;
  B295:
    v1 := D.Pool()+3;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 307;
    D.Invoke(D.Target(6),12);
    Exit;
  B307:
    D.Release(1);
    D.Words[D.Global(8)] := 0;
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Global(8);
    v4 := D.Pool()+5;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 331;
    D.Invoke(D.Target(3),6);
    Exit;
  B331:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B334, B362, B408, B420;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      334: goto B334;
      362: goto B362;
      408: goto B408;
      420: goto B420;
    else D.Trap('invalid continuation') end;
  B334:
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
    PC := 362;
    D.Invoke(D.Target(4),9);
    Exit;
  B362:
    D.Release(2);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+7;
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
    PC := 408;
    D.Invoke(D.Target(3),4);
    Exit;
  B408:
    D.Release(8);
    v1 := D.Pool()+15;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 420;
    D.Enter(7,D.Frame^);
    Exit;
  B420:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B423, B437;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      423: goto B423;
      437: goto B437;
    else D.Trap('invalid continuation') end;
  B423:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+16;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 437;
    D.Enter(7,D.Frame^);
    Exit;
  B437:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B440, B454;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      440: goto B440;
      454: goto B454;
    else D.Trap('invalid continuation') end;
  B440:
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
    D.ResultWord(7);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 454;
    D.Enter(7,D.Frame^);
    Exit;
  B454:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B457, B471;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      457: goto B457;
      471: goto B471;
    else D.Trap('invalid continuation') end;
  B457:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+19;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 471;
    D.Enter(7,D.Frame^);
    Exit;
  B471:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B474, B490, B493, B498, B499, B504, B505, B510, B511, B516, B517, B522, B523, B528, B529, B534, B535, B540, B541, B542, B552;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      474: goto B474;
      490: goto B490;
      493: goto B493;
      498: goto B498;
      499: goto B499;
      504: goto B504;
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
      542: goto B542;
      552: goto B552;
    else D.Trap('invalid continuation') end;
  B474:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+39;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord((v4>=0) and (v4<=30));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(541); goto B541 end else begin D.Step(490); goto B490 end;
  B490:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B493:
    v1 := D.Pool()+21;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 498;
    D.Enter(10,D.Frame^);
    Exit;
  B498:
    D.ReturnFrame();
    Exit;
  B499:
    v1 := D.Pool()+23;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 504;
    D.Enter(10,D.Frame^);
    Exit;
  B504:
    D.ReturnFrame();
    Exit;
  B505:
    v1 := D.Pool()+25;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 510;
    D.Enter(10,D.Frame^);
    Exit;
  B510:
    D.ReturnFrame();
    Exit;
  B511:
    v1 := D.Pool()+27;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 516;
    D.Enter(10,D.Frame^);
    Exit;
  B516:
    D.ReturnFrame();
    Exit;
  B517:
    v1 := D.Pool()+29;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 522;
    D.Enter(10,D.Frame^);
    Exit;
  B522:
    D.ReturnFrame();
    Exit;
  B523:
    v1 := D.Pool()+31;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 528;
    D.Enter(10,D.Frame^);
    Exit;
  B528:
    D.ReturnFrame();
    Exit;
  B529:
    v1 := D.Pool()+33;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 534;
    D.Enter(10,D.Frame^);
    Exit;
  B534:
    D.ReturnFrame();
    Exit;
  B535:
    v1 := D.Pool()+35;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 540;
    D.Enter(10,D.Frame^);
    Exit;
  B540:
    D.ReturnFrame();
    Exit;
  B541:
    v1 := D.Argument();
    begin D.Step(542); goto B542 end;
  B542:
    v1 := D.Pool()+37;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 552;
    D.Enter(7,D.Frame^);
    Exit;
  B552:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B555, B560, B561, B562;
  var v1: LongInt;
  begin
    case PC of
      555: goto B555;
      560: goto B560;
      561: goto B561;
      562: goto B562;
    else D.Trap('invalid continuation') end;
  B555:
    v1 := D.Pool()+70;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 560;
    D.Enter(12,D.Frame^);
    Exit;
  B560:
    PC := 561;
    D.Enter(4,D.Frame^);
    Exit;
  B561:
    PC := 562;
    D.Enter(13,D.Frame^);
    Exit;
  B562:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B563, B568, B569, B570;
  var v1: LongInt;
  begin
    case PC of
      563: goto B563;
      568: goto B568;
      569: goto B569;
      570: goto B570;
    else D.Trap('invalid continuation') end;
  B563:
    v1 := D.Pool()+72;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 568;
    D.Enter(12,D.Frame^);
    Exit;
  B568:
    PC := 569;
    D.Enter(4,D.Frame^);
    Exit;
  B569:
    PC := 570;
    D.Enter(13,D.Frame^);
    Exit;
  B570:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B571, B580, B588, B608, B619;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      571: goto B571;
      580: goto B580;
      588: goto B588;
      608: goto B608;
      619: goto B619;
    else D.Trap('invalid continuation') end;
  B571:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 580;
    D.Invoke(D.Target(3),1);
    Exit;
  B580:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(619); goto B619 end else begin D.Step(588); goto B588 end;
  B588:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 255;
    v3 := D.Global(8);
    v4 := D.Pool()+74;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 608;
    D.Invoke(D.Target(3),6);
    Exit;
  B608:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(588); goto B588 end else begin D.Step(619); goto B619 end;
  B619:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B620, B624, B634;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      620: goto B620;
      624: goto B624;
      634: goto B634;
    else D.Trap('invalid continuation') end;
  B620:
    D.ResultWord(54);
    PC := 624;
    D.Enter(16,D.Frame^);
    Exit;
  B624:
    v1 := D.Pool()+75;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 634;
    D.Enter(7,D.Frame^);
    Exit;
  B634:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B637, B644, B652, B656;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      637: goto B637;
      644: goto B644;
      652: goto B652;
      656: goto B656;
    else D.Trap('invalid continuation') end;
  B637:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 644;
    D.Enter(12,D.Frame^);
    Exit;
  B644:
    v1 := D.Pool()+77;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 652;
    D.Enter(4,D.Frame^);
    Exit;
  B652:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 656;
    D.Enter(7,D.Frame^);
    Exit;
  B656:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B659, B675, B680;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      659: goto B659;
      675: goto B675;
      680: goto B680;
    else D.Trap('invalid continuation') end;
  B659:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(8)] := 0;
    v3 := D.Pool()+79;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Global(10)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 675;
    D.Enter(7,D.Frame^);
    Exit;
  B675:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 680;
    D.Enter(11,D.Frame^);
    Exit;
  B680:
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B684, B696;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      684: goto B684;
      696: goto B696;
    else D.Trap('invalid continuation') end;
  B684:
    D.Words[D.Global(8)] := 0;
    v1 := D.Pool()+81;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(9)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 696;
    D.Enter(7,D.Frame^);
    Exit;
  B696:
    D.Release(1);
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B702, B706;
  var v1: LongInt;
  begin
    case PC of
      702: goto B702;
      706: goto B706;
    else D.Trap('invalid continuation') end;
  B702:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 706;
    D.Enter(5,D.Frame^);
    Exit;
  B706:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B707, B710, B712, B722, B725, B734, B742, B746, B757;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      707: goto B707;
      710: goto B710;
      712: goto B712;
      722: goto B722;
      725: goto B725;
      734: goto B734;
      742: goto B742;
      746: goto B746;
      757: goto B757;
    else D.Trap('invalid continuation') end;
  B707:
    D.Reserve(3);
    PC := 710;
    D.Enter(1,D.Frame^);
    Exit;
  B710:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 712;
    D.Enter(8,D.Frame^);
    Exit;
  B712:
    v1 := D.Pool()+83;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 722;
    D.Enter(7,D.Frame^);
    Exit;
  B722:
    D.Release(1);
    PC := 725;
    D.Enter(8,D.Frame^);
    Exit;
  B725:
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(757); goto B757 end else begin D.Step(734); goto B734 end;
  B734:
    v1 := D.Pool()+87;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 742;
    D.Enter(4,D.Frame^);
    Exit;
  B742:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 746;
    D.Enter(7,D.Frame^);
    Exit;
  B746:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(734); goto B734 end else begin D.Step(757); goto B757 end;
  B757:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B758, B773, B775, B779, B780, B782, B789, B792, B800, B808, B816, B841, B843, B855, B861, B869, B875, B879, B887;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      758: goto B758;
      773: goto B773;
      775: goto B775;
      779: goto B779;
      780: goto B780;
      782: goto B782;
      789: goto B789;
      792: goto B792;
      800: goto B800;
      808: goto B808;
      816: goto B816;
      841: goto B841;
      843: goto B843;
      855: goto B855;
      861: goto B861;
      869: goto B869;
      875: goto B875;
      879: goto B879;
      887: goto B887;
    else D.Trap('invalid continuation') end;
  B758:
    D.Reserve(6);
    v1 := D.Pool()+104;
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v3;
    PC := 773;
    D.Enter(20,D.Frame^);
    Exit;
  B773:
    PC := 775;
    D.Enter(21,D.Frame^);
    Exit;
  B775:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 779;
    D.Enter(5,D.Frame^);
    Exit;
  B779:
    PC := 780;
    D.Enter(4,D.Frame^);
    Exit;
  B780:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 782;
    D.Enter(1,D.Frame^);
    Exit;
  B782:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(816); goto B816 end else begin D.Step(789); goto B789 end;
  B789:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B792:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+89;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(843); goto B843 end;
  B800:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+90;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(843); goto B843 end;
  B808:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+91;
    D.ForwardWords(v1,v2,2);
    begin D.Step(843); goto B843 end;
  B816:
    v1 := D.Argument();
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 15;
    v5 := D.Pool()+93;
    D.ResultWord(v5);
    D.ResultWord(4);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 841;
    D.Invoke(D.Target(3),4);
    Exit;
  B841:
    D.Release(3);
    begin D.Step(843); goto B843 end;
  B843:
    v1 := D.Pool()+95;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Global(4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 855;
    D.Enter(7,D.Frame^);
    Exit;
  B855:
    D.Release(2);
    D.ResultWord(30);
    PC := 861;
    D.Enter(16,D.Frame^);
    Exit;
  B861:
    v1 := D.Pool()+99;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 869;
    D.Enter(4,D.Frame^);
    Exit;
  B869:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(1);
    PC := 875;
    D.Enter(7,D.Frame^);
    Exit;
  B875:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 879;
    D.Enter(9,D.Frame^);
    Exit;
  B879:
    v1 := D.Pool()+103;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 887;
    D.Enter(7,D.Frame^);
    Exit;
  B887:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B888, B904, B908, B909, B911, B918, B921, B929, B931, B939, B941, B952, B954, B964, B970, B978, B984, B988, B996;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      888: goto B888;
      904: goto B904;
      908: goto B908;
      909: goto B909;
      911: goto B911;
      918: goto B918;
      921: goto B921;
      929: goto B929;
      931: goto B931;
      939: goto B939;
      941: goto B941;
      952: goto B952;
      954: goto B954;
      964: goto B964;
      970: goto B970;
      978: goto B978;
      984: goto B984;
      988: goto B988;
      996: goto B996;
    else D.Trap('invalid continuation') end;
  B888:
    D.Reserve(4);
    v1 := D.Pool()+123;
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Global(9)] := 1;
    D.Words[D.Global(8)] := 0;
    PC := 904;
    D.Enter(21,D.Frame^);
    Exit;
  B904:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 908;
    D.Enter(5,D.Frame^);
    Exit;
  B908:
    PC := 909;
    D.Enter(4,D.Frame^);
    Exit;
  B909:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 911;
    D.Enter(1,D.Frame^);
    Exit;
  B911:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(941); goto B941 end else begin D.Step(918); goto B918 end;
  B918:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B921:
    v1 := D.Pool()+107;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 929;
    D.Enter(7,D.Frame^);
    Exit;
  B929:
    begin D.Step(954); goto B954 end;
  B931:
    v1 := D.Pool()+110;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 939;
    D.Enter(7,D.Frame^);
    Exit;
  B939:
    begin D.Step(954); goto B954 end;
  B941:
    v1 := D.Argument();
    v2 := D.Pool()+114;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 952;
    D.Enter(7,D.Frame^);
    Exit;
  B952:
    D.Release(1);
    begin D.Step(954); goto B954 end;
  B954:
    v1 := D.Pool()+115;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 964;
    D.Enter(7,D.Frame^);
    Exit;
  B964:
    D.Release(1);
    D.ResultWord(30);
    PC := 970;
    D.Enter(16,D.Frame^);
    Exit;
  B970:
    v1 := D.Pool()+118;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 978;
    D.Enter(4,D.Frame^);
    Exit;
  B978:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(1);
    PC := 984;
    D.Enter(7,D.Frame^);
    Exit;
  B984:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 988;
    D.Enter(9,D.Frame^);
    Exit;
  B988:
    v1 := D.Pool()+122;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 996;
    D.Enter(7,D.Frame^);
    Exit;
  B996:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B997, B1006, B1012, B1017, B1022, B1025, B1030, B1036, B1039, B1044, B1046, B1051, B1053, B1058, B1060, B1071, B1073, B1076, B1085, B1090;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      997: goto B997;
      1006: goto B1006;
      1012: goto B1012;
      1017: goto B1017;
      1022: goto B1022;
      1025: goto B1025;
      1030: goto B1030;
      1036: goto B1036;
      1039: goto B1039;
      1044: goto B1044;
      1046: goto B1046;
      1051: goto B1051;
      1053: goto B1053;
      1058: goto B1058;
      1060: goto B1060;
      1071: goto B1071;
      1073: goto B1073;
      1076: goto B1076;
      1085: goto B1085;
      1090: goto B1090;
    else D.Trap('invalid continuation') end;
  B997:
    D.Reserve(5);
    v1 := D.Pool()+133;
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 1006;
    D.Enter(4,D.Frame^);
    Exit;
  B1006:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Pool()+126;
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1012;
    D.Enter(10,D.Frame^);
    Exit;
  B1012:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 31;
    begin D.Step(1017); goto B1017 end;
  B1017:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1076); goto B1076 end else begin D.Step(1022); goto B1022 end;
  B1022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1030); goto B1030 end else begin D.Step(1025); goto B1025 end;
  B1025:
    v1 := D.Pool()+127;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1030;
    D.Enter(10,D.Frame^);
    Exit;
  B1030:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1060); goto B1060 end else begin D.Step(1036); goto B1036 end;
  B1036:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1039:
    v1 := D.Pool()+128;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1044;
    D.Enter(10,D.Frame^);
    Exit;
  B1044:
    begin D.Step(1073); goto B1073 end;
  B1046:
    v1 := D.Pool()+129;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1051;
    D.Enter(10,D.Frame^);
    Exit;
  B1051:
    begin D.Step(1073); goto B1073 end;
  B1053:
    v1 := D.Pool()+130;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1058;
    D.Enter(10,D.Frame^);
    Exit;
  B1058:
    begin D.Step(1073); goto B1073 end;
  B1060:
    v1 := D.Argument();
    v2 := D.Pool()+131;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1071;
    D.Enter(7,D.Frame^);
    Exit;
  B1071:
    D.Release(1);
    begin D.Step(1073); goto B1073 end;
  B1073:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1076); goto B1076 end;
  B1076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1017); goto B1017 end else begin D.Step(1085); goto B1085 end;
  B1085:
    v1 := D.Pool()+132;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1090;
    D.Enter(10,D.Frame^);
    Exit;
  B1090:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1091, B1099, B1103, B1107;
  var v1, v2: LongInt;
  begin
    case PC of
      1091: goto B1091;
      1099: goto B1099;
      1103: goto B1103;
      1107: goto B1107;
    else D.Trap('invalid continuation') end;
  B1091:
    v1 := D.Pool()+136;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1099;
    D.Enter(4,D.Frame^);
    Exit;
  B1099:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.SaveValues();
    PC := 1103;
    D.Enter(4,D.Frame^);
    Exit;
  B1103:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(1);
    PC := 1107;
    D.Enter(7,D.Frame^);
    Exit;
  B1107:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1110, B1116, B1117, B1124, B1126, B1127, B1128, B1131, B1132, B1145, B1148, B1154, B1156, B1162, B1163, B1169, B1175, B1177, B1183, B1191, B1195, B1198, B1200, B1206, B1207, B1209, B1215, B1216, B1222, B1224, B1230, B1232, B1238, B1239, B1245, B1247, B1253, B1254, B1256, B1262, B1264, B1270, B1271, B1273, B1279, B1285, B1287, B1292, B1300, B1304, B1307, B1309, B1311, B1316, B1317, B1325, B1329, B1333, B1335, B1337, B1339, B1344, B1345, B1351, B1353, B1355, B1357, B1362, B1363, B1369, B1375, B1377, B1380, B1382, B1387, B1388, B1394, B1396, B1399, B1401, B1406, B1407, B1409, B1410, B1421, B1423, B1428, B1429, B1435, B1437, B1440, B1442, B1447, B1448, B1450, B1452;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1110: goto B1110;
      1116: goto B1116;
      1117: goto B1117;
      1124: goto B1124;
      1126: goto B1126;
      1127: goto B1127;
      1128: goto B1128;
      1131: goto B1131;
      1132: goto B1132;
      1145: goto B1145;
      1148: goto B1148;
      1154: goto B1154;
      1156: goto B1156;
      1162: goto B1162;
      1163: goto B1163;
      1169: goto B1169;
      1175: goto B1175;
      1177: goto B1177;
      1183: goto B1183;
      1191: goto B1191;
      1195: goto B1195;
      1198: goto B1198;
      1200: goto B1200;
      1206: goto B1206;
      1207: goto B1207;
      1209: goto B1209;
      1215: goto B1215;
      1216: goto B1216;
      1222: goto B1222;
      1224: goto B1224;
      1230: goto B1230;
      1232: goto B1232;
      1238: goto B1238;
      1239: goto B1239;
      1245: goto B1245;
      1247: goto B1247;
      1253: goto B1253;
      1254: goto B1254;
      1256: goto B1256;
      1262: goto B1262;
      1264: goto B1264;
      1270: goto B1270;
      1271: goto B1271;
      1273: goto B1273;
      1279: goto B1279;
      1285: goto B1285;
      1287: goto B1287;
      1292: goto B1292;
      1300: goto B1300;
      1304: goto B1304;
      1307: goto B1307;
      1309: goto B1309;
      1311: goto B1311;
      1316: goto B1316;
      1317: goto B1317;
      1325: goto B1325;
      1329: goto B1329;
      1333: goto B1333;
      1335: goto B1335;
      1337: goto B1337;
      1339: goto B1339;
      1344: goto B1344;
      1345: goto B1345;
      1351: goto B1351;
      1353: goto B1353;
      1355: goto B1355;
      1357: goto B1357;
      1362: goto B1362;
      1363: goto B1363;
      1369: goto B1369;
      1375: goto B1375;
      1377: goto B1377;
      1380: goto B1380;
      1382: goto B1382;
      1387: goto B1387;
      1388: goto B1388;
      1394: goto B1394;
      1396: goto B1396;
      1399: goto B1399;
      1401: goto B1401;
      1406: goto B1406;
      1407: goto B1407;
      1409: goto B1409;
      1410: goto B1410;
      1421: goto B1421;
      1423: goto B1423;
      1428: goto B1428;
      1429: goto B1429;
      1435: goto B1435;
      1437: goto B1437;
      1440: goto B1440;
      1442: goto B1442;
      1447: goto B1447;
      1448: goto B1448;
      1450: goto B1450;
      1452: goto B1452;
    else D.Trap('invalid continuation') end;
  B1110:
    D.Reserve(4);
    v1 := D.Pool()+245;
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1116); goto B1116 end;
  B1116:
    PC := 1117;
    D.Enter(1,D.Frame^);
    Exit;
  B1117:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 82);
    if v2=0 then begin D.Step(1128); goto B1128 end else begin D.Step(1124); goto B1124 end;
  B1124:
    PC := 1126;
    D.Enter(22,D.Frame^);
    Exit;
  B1126:
    PC := 1127;
    D.Enter(1,D.Frame^);
    Exit;
  B1127:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1128); goto B1128 end;
  B1128:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1132); goto B1132 end else begin D.Step(1131); goto B1131 end;
  B1131:
    PC := 1132;
    D.Enter(8,D.Frame^);
    Exit;
  B1132:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (32));
    v3 := Ord((v2>=0) and (v2<=54));
    D.ResultWord(v2);
    if v3=0 then begin PC := 1628; Exit end else begin D.Step(1145); goto B1145 end;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1148:
    v1 := D.Pool()+139;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1154;
    D.Enter(19,D.Frame^);
    Exit;
  B1154:
    begin D.Step(1116); goto B1116 end;
  B1156:
    v1 := D.Pool()+142;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1162;
    D.Enter(19,D.Frame^);
    Exit;
  B1162:
    PC := 1163;
    D.Enter(15,D.Frame^);
    Exit;
  B1163:
    v1 := D.Pool()+144;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1169;
    D.Enter(18,D.Frame^);
    Exit;
  B1169:
    v1 := D.Pool()+145;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1175;
    D.Enter(18,D.Frame^);
    Exit;
  B1175:
    begin D.Step(1116); goto B1116 end;
  B1177:
    v1 := D.Pool()+146;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1183;
    D.Enter(19,D.Frame^);
    Exit;
  B1183:
    v1 := D.Pool()+148;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1191;
    D.Enter(4,D.Frame^);
    Exit;
  B1191:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 1195;
    D.Enter(7,D.Frame^);
    Exit;
  B1195:
    D.Release(1);
    PC := 1198;
    D.Enter(15,D.Frame^);
    Exit;
  B1198:
    begin D.Step(1116); goto B1116 end;
  B1200:
    v1 := D.Pool()+152;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1206;
    D.Enter(19,D.Frame^);
    Exit;
  B1206:
    PC := 1207;
    D.Enter(15,D.Frame^);
    Exit;
  B1207:
    begin D.Step(1116); goto B1116 end;
  B1209:
    v1 := D.Pool()+154;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1215;
    D.Enter(19,D.Frame^);
    Exit;
  B1215:
    PC := 1216;
    D.Enter(15,D.Frame^);
    Exit;
  B1216:
    v1 := D.Pool()+156;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1222;
    D.Enter(18,D.Frame^);
    Exit;
  B1222:
    begin D.Step(1116); goto B1116 end;
  B1224:
    v1 := D.Pool()+157;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1230;
    D.Enter(19,D.Frame^);
    Exit;
  B1230:
    begin D.Step(1116); goto B1116 end;
  B1232:
    v1 := D.Pool()+159;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1238;
    D.Enter(19,D.Frame^);
    Exit;
  B1238:
    PC := 1239;
    D.Enter(15,D.Frame^);
    Exit;
  B1239:
    v1 := D.Pool()+161;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1245;
    D.Enter(18,D.Frame^);
    Exit;
  B1245:
    begin D.Step(1116); goto B1116 end;
  B1247:
    v1 := D.Pool()+163;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1253;
    D.Enter(19,D.Frame^);
    Exit;
  B1253:
    PC := 1254;
    D.Enter(15,D.Frame^);
    Exit;
  B1254:
    begin D.Step(1116); goto B1116 end;
  B1256:
    v1 := D.Pool()+164;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1262;
    D.Enter(19,D.Frame^);
    Exit;
  B1262:
    begin D.Step(1116); goto B1116 end;
  B1264:
    v1 := D.Pool()+167;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 1270;
    D.Enter(19,D.Frame^);
    Exit;
  B1270:
    PC := 1271;
    D.Enter(15,D.Frame^);
    Exit;
  B1271:
    begin D.Step(1116); goto B1116 end;
  B1273:
    v1 := D.Pool()+170;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1279;
    D.Enter(19,D.Frame^);
    Exit;
  B1279:
    v1 := D.Pool()+172;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1285;
    D.Enter(18,D.Frame^);
    Exit;
  B1285:
    begin D.Step(1116); goto B1116 end;
  B1287:
    v1 := D.Pool()+174;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1292;
    D.Enter(11,D.Frame^);
    Exit;
  B1292:
    v1 := D.Pool()+176;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1300;
    D.Enter(4,D.Frame^);
    Exit;
  B1300:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 1304;
    D.Enter(7,D.Frame^);
    Exit;
  B1304:
    D.Release(1);
    PC := 1307;
    D.Enter(15,D.Frame^);
    Exit;
  B1307:
    begin D.Step(1116); goto B1116 end;
  B1309:
    PC := 1311;
    D.Enter(21,D.Frame^);
    Exit;
  B1311:
    v1 := D.Pool()+179;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1316;
    D.Enter(11,D.Frame^);
    Exit;
  B1316:
    PC := 1317;
    D.Enter(14,D.Frame^);
    Exit;
  B1317:
    v1 := D.Pool()+181;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1325;
    D.Enter(4,D.Frame^);
    Exit;
  B1325:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 1329;
    D.Enter(7,D.Frame^);
    Exit;
  B1329:
    D.Release(1);
    PC := 1333;
    D.Enter(25,D.Frame^);
    Exit;
  B1333:
    PC := 1335;
    D.Enter(17,D.Frame^);
    Exit;
  B1335:
    begin D.Step(1116); goto B1116 end;
  B1337:
    PC := 1339;
    D.Enter(21,D.Frame^);
    Exit;
  B1339:
    v1 := D.Pool()+183;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1344;
    D.Enter(11,D.Frame^);
    Exit;
  B1344:
    PC := 1345;
    D.Enter(14,D.Frame^);
    Exit;
  B1345:
    v1 := D.Pool()+185;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1351;
    D.Enter(18,D.Frame^);
    Exit;
  B1351:
    PC := 1353;
    D.Enter(17,D.Frame^);
    Exit;
  B1353:
    begin D.Step(1116); goto B1116 end;
  B1355:
    PC := 1357;
    D.Enter(21,D.Frame^);
    Exit;
  B1357:
    v1 := D.Pool()+186;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1362;
    D.Enter(11,D.Frame^);
    Exit;
  B1362:
    PC := 1363;
    D.Enter(14,D.Frame^);
    Exit;
  B1363:
    v1 := D.Pool()+188;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1369;
    D.Enter(18,D.Frame^);
    Exit;
  B1369:
    v1 := D.Pool()+190;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1375;
    D.Enter(18,D.Frame^);
    Exit;
  B1375:
    PC := 1377;
    D.Enter(17,D.Frame^);
    Exit;
  B1377:
    begin D.Step(1116); goto B1116 end;
  B1380:
    PC := 1382;
    D.Enter(21,D.Frame^);
    Exit;
  B1382:
    v1 := D.Pool()+191;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1387;
    D.Enter(11,D.Frame^);
    Exit;
  B1387:
    PC := 1388;
    D.Enter(14,D.Frame^);
    Exit;
  B1388:
    v1 := D.Pool()+193;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1394;
    D.Enter(18,D.Frame^);
    Exit;
  B1394:
    PC := 1396;
    D.Enter(17,D.Frame^);
    Exit;
  B1396:
    begin D.Step(1116); goto B1116 end;
  B1399:
    PC := 1401;
    D.Enter(21,D.Frame^);
    Exit;
  B1401:
    v1 := D.Pool()+194;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1406;
    D.Enter(11,D.Frame^);
    Exit;
  B1406:
    PC := 1407;
    D.Enter(14,D.Frame^);
    Exit;
  B1407:
    PC := 1409;
    D.Enter(26,D.Frame^);
    Exit;
  B1409:
    PC := 1410;
    D.Enter(4,D.Frame^);
    Exit;
  B1410:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+196;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1421;
    D.Enter(7,D.Frame^);
    Exit;
  B1421:
    D.Release(1);
    begin D.Step(1423); goto B1423 end;
  B1423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1435); goto B1435 end else begin D.Step(1428); goto B1428 end;
  B1428:
    PC := 1429;
    D.Enter(1,D.Frame^);
    Exit;
  B1429:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1423); goto B1423 end;
  B1435:
    PC := 1437;
    D.Enter(17,D.Frame^);
    Exit;
  B1437:
    begin D.Step(1116); goto B1116 end;
  B1440:
    PC := 1442;
    D.Enter(21,D.Frame^);
    Exit;
  B1442:
    v1 := D.Pool()+199;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1447;
    D.Enter(11,D.Frame^);
    Exit;
  B1447:
    PC := 1448;
    D.Enter(14,D.Frame^);
    Exit;
  B1448:
    PC := 1450;
    D.Enter(26,D.Frame^);
    Exit;
  B1450:
    PC := 1452;
    D.Enter(17,D.Frame^);
    Exit;
  B1452:
    begin D.Step(1116); goto B1116 end;
  end;
  procedure Routine27_1;
  label B1455, B1457, B1462, B1463, B1465, B1467, B1469, B1472, B1474, B1479, B1480, B1482, B1484, B1487, B1489, B1494, B1495, B1501, B1503, B1506, B1508, B1513, B1519, B1521, B1524, B1526, B1529, B1534, B1540, B1543, B1548, B1554, B1557, B1560, B1565, B1574, B1578, B1582, B1586, B1590, B1595, B1596, B1598, B1600, B1602, B1608, B1613, B1619, B1625, B1628, B1629, B1635, B1648, B1650;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1455: goto B1455;
      1457: goto B1457;
      1462: goto B1462;
      1463: goto B1463;
      1465: goto B1465;
      1467: goto B1467;
      1469: goto B1469;
      1472: goto B1472;
      1474: goto B1474;
      1479: goto B1479;
      1480: goto B1480;
      1482: goto B1482;
      1484: goto B1484;
      1487: goto B1487;
      1489: goto B1489;
      1494: goto B1494;
      1495: goto B1495;
      1501: goto B1501;
      1503: goto B1503;
      1506: goto B1506;
      1508: goto B1508;
      1513: goto B1513;
      1519: goto B1519;
      1521: goto B1521;
      1524: goto B1524;
      1526: goto B1526;
      1529: goto B1529;
      1534: goto B1534;
      1540: goto B1540;
      1543: goto B1543;
      1548: goto B1548;
      1554: goto B1554;
      1557: goto B1557;
      1560: goto B1560;
      1565: goto B1565;
      1574: goto B1574;
      1578: goto B1578;
      1582: goto B1582;
      1586: goto B1586;
      1590: goto B1590;
      1595: goto B1595;
      1596: goto B1596;
      1598: goto B1598;
      1600: goto B1600;
      1602: goto B1602;
      1608: goto B1608;
      1613: goto B1613;
      1619: goto B1619;
      1625: goto B1625;
      1628: goto B1628;
      1629: goto B1629;
      1635: goto B1635;
      1648: goto B1648;
      1650: goto B1650;
    else D.Trap('invalid continuation') end;
  B1455:
    PC := 1457;
    D.Enter(21,D.Frame^);
    Exit;
  B1457:
    v1 := D.Pool()+201;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1462;
    D.Enter(11,D.Frame^);
    Exit;
  B1462:
    PC := 1463;
    D.Enter(14,D.Frame^);
    Exit;
  B1463:
    PC := 1465;
    D.Enter(26,D.Frame^);
    Exit;
  B1465:
    PC := 1467;
    D.Enter(25,D.Frame^);
    Exit;
  B1467:
    PC := 1469;
    D.Enter(17,D.Frame^);
    Exit;
  B1469:
    begin PC := 1116; Exit end;
  B1472:
    PC := 1474;
    D.Enter(21,D.Frame^);
    Exit;
  B1474:
    v1 := D.Pool()+202;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1479;
    D.Enter(11,D.Frame^);
    Exit;
  B1479:
    PC := 1480;
    D.Enter(14,D.Frame^);
    Exit;
  B1480:
    PC := 1482;
    D.Enter(26,D.Frame^);
    Exit;
  B1482:
    PC := 1484;
    D.Enter(17,D.Frame^);
    Exit;
  B1484:
    begin PC := 1116; Exit end;
  B1487:
    PC := 1489;
    D.Enter(21,D.Frame^);
    Exit;
  B1489:
    v1 := D.Pool()+204;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1494;
    D.Enter(11,D.Frame^);
    Exit;
  B1494:
    PC := 1495;
    D.Enter(14,D.Frame^);
    Exit;
  B1495:
    v1 := D.Pool()+206;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1501;
    D.Enter(18,D.Frame^);
    Exit;
  B1501:
    PC := 1503;
    D.Enter(17,D.Frame^);
    Exit;
  B1503:
    begin PC := 1116; Exit end;
  B1506:
    PC := 1508;
    D.Enter(21,D.Frame^);
    Exit;
  B1508:
    v1 := D.Pool()+208;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1513;
    D.Enter(11,D.Frame^);
    Exit;
  B1513:
    v1 := D.Pool()+210;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1519;
    D.Enter(18,D.Frame^);
    Exit;
  B1519:
    PC := 1521;
    D.Enter(17,D.Frame^);
    Exit;
  B1521:
    begin PC := 1116; Exit end;
  B1524:
    PC := 1526;
    D.Enter(23,D.Frame^);
    Exit;
  B1526:
    begin PC := 1116; Exit end;
  B1529:
    v1 := D.Pool()+212;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1534;
    D.Enter(11,D.Frame^);
    Exit;
  B1534:
    v1 := D.Pool()+214;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1540;
    D.Enter(18,D.Frame^);
    Exit;
  B1540:
    begin PC := 1116; Exit end;
  B1543:
    v1 := D.Pool()+215;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1548;
    D.Enter(11,D.Frame^);
    Exit;
  B1548:
    v1 := D.Pool()+217;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1554;
    D.Enter(18,D.Frame^);
    Exit;
  B1554:
    begin PC := 1116; Exit end;
  B1557:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(1595); goto B1595 end else begin D.Step(1560); goto B1560 end;
  B1560:
    v1 := D.Pool()+219;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1565;
    D.Enter(11,D.Frame^);
    Exit;
  B1565:
    v1 := D.Pool()+221;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1574;
    D.Enter(4,D.Frame^);
    Exit;
  B1574:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.SaveValues();
    PC := 1578;
    D.Enter(4,D.Frame^);
    Exit;
  B1578:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.SaveValues();
    PC := 1582;
    D.Enter(2,D.Frame^);
    Exit;
  B1582:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.SaveValues();
    PC := 1586;
    D.Enter(1,D.Frame^);
    Exit;
  B1586:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(3);
    PC := 1590;
    D.Enter(7,D.Frame^);
    Exit;
  B1590:
    D.Release(4);
    begin PC := 1116; Exit end;
  B1595:
    PC := 1596;
    D.Enter(4,D.Frame^);
    Exit;
  B1596:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1598;
    D.Enter(4,D.Frame^);
    Exit;
  B1598:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1600;
    D.Enter(2,D.Frame^);
    Exit;
  B1600:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1602;
    D.Enter(1,D.Frame^);
    Exit;
  B1602:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin PC := 1116; Exit end;
  B1608:
    v1 := D.Pool()+230;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1613;
    D.Enter(11,D.Frame^);
    Exit;
  B1613:
    v1 := D.Pool()+232;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1619;
    D.Enter(18,D.Frame^);
    Exit;
  B1619:
    v1 := D.Pool()+234;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1625;
    D.Enter(18,D.Frame^);
    Exit;
  B1625:
    begin PC := 1116; Exit end;
  B1628:
    v1 := D.Argument();
    begin D.Step(1629); goto B1629 end;
  B1629:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 253);
    if v2=0 then begin D.Step(1650); goto B1650 end else begin D.Step(1635); goto B1635 end;
  B1635:
    v1 := D.Pool()+236;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1648;
    D.Invoke(D.Target(6),12);
    Exit;
  B1648:
    D.Release(1);
    begin D.Step(1650); goto B1650 end;
  B1650:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1651, B1664, B1674, B1687, B1690, B1696, B1714, B1718, B1731, B1733, B1740, B1741, B1746, B1759, B1762, B1763, B1765, B1767, B1777;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1651: goto B1651;
      1664: goto B1664;
      1674: goto B1674;
      1687: goto B1687;
      1690: goto B1690;
      1696: goto B1696;
      1714: goto B1714;
      1718: goto B1718;
      1731: goto B1731;
      1733: goto B1733;
      1740: goto B1740;
      1741: goto B1741;
      1746: goto B1746;
      1759: goto B1759;
      1762: goto B1762;
      1763: goto B1763;
      1765: goto B1765;
      1767: goto B1767;
      1777: goto B1777;
    else D.Trap('invalid continuation') end;
  B1651:
    D.Reserve(2);
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(20);
    PC := 1664;
    D.Invoke(D.Target(5),34);
    Exit;
  B1664:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1297699839);
    if v3=0 then begin D.Step(1690); goto B1690 end else begin D.Step(1674); goto B1674 end;
  B1674:
    v1 := D.Pool()+300;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1687;
    D.Invoke(D.Target(6),12);
    Exit;
  B1687:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1690:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(1718); goto B1718 end else begin D.Step(1696); goto B1696 end;
  B1696:
    v1 := D.Pool()+310;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Store(v5);
    D.Store(3);
    D.ResultWord(v1);
    D.ResultWord(64);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1714;
    D.Invoke(D.Target(6),12);
    Exit;
  B1714:
    D.Release(3);
    begin D.Step(1733); goto B1733 end;
  B1718:
    v1 := D.Pool()+327;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1731;
    D.Invoke(D.Target(6),12);
    Exit;
  B1731:
    D.Release(1);
    begin D.Step(1733); goto B1733 end;
  B1733:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1740;
    D.Invoke(D.Target(5),16);
    Exit;
  B1740:
    PC := 1741;
    D.Enter(1,D.Frame^);
    Exit;
  B1741:
    v1 := D.Argument();
    v2 := Ord(v1 <> 80);
    if v2=0 then begin D.Step(1762); goto B1762 end else begin D.Step(1746); goto B1746 end;
  B1746:
    v1 := D.Pool()+333;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1759;
    D.Invoke(D.Target(6),12);
    Exit;
  B1759:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1762:
    PC := 1763;
    D.Enter(6,D.Frame^);
    Exit;
  B1763:
    PC := 1765;
    D.Enter(24,D.Frame^);
    Exit;
  B1765:
    PC := 1767;
    D.Enter(27,D.Frame^);
    Exit;
  B1767:
    v1 := D.Pool()+343;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1777;
    D.Invoke(D.Target(6),12);
    Exit;
  B1777:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1778, B1789, B1792, B1799, B1808, B1810, B1821, B1829, B1840, B1846, B1885, B1891, B1905, B1913, B1932, B1937, B1939, B1944, B1950, B1969, B1971;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1778: goto B1778;
      1789: goto B1789;
      1792: goto B1792;
      1799: goto B1799;
      1808: goto B1808;
      1810: goto B1810;
      1821: goto B1821;
      1829: goto B1829;
      1840: goto B1840;
      1846: goto B1846;
      1885: goto B1885;
      1891: goto B1891;
      1905: goto B1905;
      1913: goto B1913;
      1932: goto B1932;
      1937: goto B1937;
      1939: goto B1939;
      1944: goto B1944;
      1950: goto B1950;
      1969: goto B1969;
      1971: goto B1971;
    else D.Trap('invalid continuation') end;
  B1778:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1792); goto B1792 end else begin D.Step(1789); goto B1789 end;
  B1789:
    D.Finished^ := True;
    Exit;
  B1792:
    D.ResultWord(45);
    D.ResultWord(120);
    PC := 1799;
    D.Invoke(D.Target(7),3);
    Exit;
  B1799:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(6)] := v2;
    D.ResultWord(45);
    D.ResultWord(114);
    PC := 1808;
    D.Invoke(D.Target(7),3);
    Exit;
  B1808:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1829); goto B1829 end else begin D.Step(1810); goto B1810 end;
  B1810:
    v1 := D.Global(13);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := LongInt(Int64(v2) + (12));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 1821;
    D.Invoke(D.Target(5),62);
    Exit;
  B1821:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+344;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1846); goto B1846 end;
  B1829:
    v1 := D.Global(13);
    v2 := D.ExternalWord(D.Target(2),1);
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 1840;
    D.Invoke(D.Target(5),62);
    Exit;
  B1840:
    v1 := D.Words[D.Global(12)];
    v2 := D.Pool()+345;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1846); goto B1846 end;
  B1846:
    v1 := D.Reserve(2);
    D.Words[D.Global(14)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+346;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Global(14)];
    v6 := D.ExternalWord(D.Target(7),2);
    v7 := D.ExternalWord(D.Target(7),3);
    if (0<0) or (0>v7) then D.Trap('range');
    v8 := LongInt(Int64(0) + (0));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v10;
    v11 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v5)+1)] := v11;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 1885;
    D.Invoke(D.Target(3),4);
    Exit;
  B1885:
    D.Release(4);
    D.ResultWord(1);
    PC := 1891;
    D.Invoke(D.Target(5),29);
    Exit;
  B1891:
    v1 := D.Words[D.Global(13)];
    D.Store(v1);
    v2 := D.Global(2);
    v3 := D.Words[D.Global(3)];
    v4 := D.Pool()+348;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1905;
    D.Invoke(D.Target(5),63);
    Exit;
  B1905:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1937); goto B1937 end else begin D.Step(1913); goto B1913 end;
  B1913:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Pool()+349;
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
    PC := 1932;
    D.Invoke(D.Target(6),13);
    Exit;
  B1932:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B1937:
    PC := 1939;
    D.Enter(28,D.Frame^);
    Exit;
  B1939:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 1944;
    D.Invoke(D.Target(5),3);
    Exit;
  B1944:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1971); goto B1971 end else begin D.Step(1950); goto B1950 end;
  B1950:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Pool()+352;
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
    PC := 1969;
    D.Invoke(D.Target(6),13);
    Exit;
  B1969:
    D.Release(1);
    begin D.Step(1971); goto B1971 end;
  B1971:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    116..136: Routine1;
    138..141: Routine2;
    146..149: Routine3;
    155..203: Routine4;
    204..239: Routine5;
    246..271: Routine6;
    274..292: Routine7;
    295..331: Routine8;
    334..420: Routine9;
    423..437: Routine10;
    440..454: Routine11;
    457..471: Routine12;
    474..552: Routine13;
    555..562: Routine14;
    563..570: Routine15;
    571..619: Routine16;
    620..634: Routine17;
    637..656: Routine18;
    659..680: Routine19;
    684..696: Routine20;
    702..706: Routine21;
    707..757: Routine22;
    758..887: Routine23;
    888..996: Routine24;
    997..1090: Routine25;
    1091..1107: Routine26;
    1110..1452: Routine27;
    1455..1650: Routine27_1;
    1651..1777: Routine28;
    1778..1971: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

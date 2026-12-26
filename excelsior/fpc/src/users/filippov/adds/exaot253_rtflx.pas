unit ExAot253_rtflx;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from adds/rtflx.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init253(var Image: TCodeModule);
procedure Run253(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init253(var Image: TCodeModule);
  const DataBytes: array[0..2175] of Byte = (
    114,116,102,108,120,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,37,99,92,110,0,0,0,0,37,37,115,58,
    32,34,37,115,34,92,110,0,238,197,208,210,193,215,201,204,216,206,193,209,32,203,207,205,193,206,196,193,46,92,110,0,
    239,219,201,194,203,193,32,222,212,197,206,201,209,46,92,110,0,0,0,0,238,197,212,32,201,205,197,206,201,32,206,207,
    211,201,212,197,204,209,46,92,110,0,0,0,230,193,202,204,32,206,197,32,206,193,202,196,197,206,46,92,110,0,0,0,
    238,197,32,205,207,199,213,32,211,207,218,196,193,212,216,32,198,193,202,204,92,110,0,0,238,197,32,205,207,199,213,32,
    218,193,208,201,211,193,212,216,92,110,0,0,238,197,32,205,207,199,213,32,218,193,203,210,217,212,216,32,198,193,202,204,
    92,110,0,0,244,193,203,207,202,32,198,193,202,204,32,213,214,197,32,197,211,212,216,92,110,0,0,0,240,197,210,197,
    208,207,204,206,197,206,217,32,243,197,199,205,197,206,212,217,32,196,201,210,197,203,212,207,210,201,201,92,110,0,0,0,
    238,197,32,205,207,199,213,32,213,218,206,193,212,216,32,210,193,218,205,197,210,32,198,193,202,204,193,92,110,0,0,0,
    238,197,215,197,210,206,207,197,32,201,205,209,32,213,211,212,210,207,202,211,212,215,193,92,110,0,0,0,238,197,208,210,
    193,215,201,204,216,206,193,209,32,201,204,201,32,206,197,32,82,84,45,49,49,45,196,201,210,197,203,212,207,210,201,209,
    92,110,0,0,230,193,202,204,193,32,201,32,212,193,203,32,206,197,212,92,110,0,0,0,238,197,215,197,210,206,207,197,
    32,201,205,209,32,82,84,45,49,49,45,198,193,202,204,193,92,110,0,0,240,213,211,212,207,197,32,201,205,209,32,198,
    193,202,204,193,92,110,0,0,61,2,0,0,73,2,0,0,242,2,0,0,85,2,0,0,97,2,0,0,109,2,0,0,
    121,2,0,0,133,2,0,0,145,2,0,0,157,2,0,0,169,2,0,0,181,2,0,0,193,2,0,0,205,2,0,0,
    217,2,0,0,229,2,0,0,114,119,0,0,34,37,115,34,32,105,115,32,110,111,116,32,100,105,115,107,32,100,101,118,
    105,99,101,92,110,0,0,0,114,119,0,0,34,37,115,34,32,105,115,32,110,111,116,32,100,105,115,107,32,100,101,118,
    105,99,101,92,110,0,0,0,37,115,58,32,37,37,115,92,110,0,0,0,180,4,0,0,189,4,0,0,189,4,0,0,
    189,4,0,0,182,4,0,0,189,4,0,0,189,4,0,0,189,4,0,0,189,4,0,0,189,4,0,0,189,4,0,0,
    189,4,0,0,189,4,0,0,189,4,0,0,185,4,0,0,32,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,
    80,81,82,83,84,85,86,87,88,89,90,36,46,63,48,49,50,51,52,53,54,55,56,57,74,65,78,0,70,69,66,0,
    77,65,82,0,65,80,82,0,77,65,89,0,74,85,78,0,74,85,76,0,65,85,71,0,83,69,80,0,79,67,84,0,
    78,79,86,0,68,69,67,0,40,99,41,32,75,82,79,78,79,83,32,32,37,115,45,37,100,0,0,0,83,6,0,0,
    94,6,0,0,105,6,0,0,116,6,0,0,127,6,0,0,138,6,0,0,149,6,0,0,160,6,0,0,171,6,0,0,
    182,6,0,0,193,6,0,0,204,6,0,0,45,201,206,201,195,201,193,204,201,218,193,195,201,209,46,32,247,217,32,213,
    215,197,210,197,206,217,63,32,0,0,0,0,235,207,204,201,222,197,211,212,215,207,32,211,197,199,205,197,206,212,207,215,
    32,215,32,207,199,204,193,215,204,197,206,201,201,32,91,50,93,63,32,0,68,105,114,101,99,116,111,114,121,32,115,101,
    103,109,101,110,116,32,37,100,92,110,92,110,0,0,0,0,32,32,0,0,32,32,0,0,32,32,32,32,32,32,32,0,
    60,32,85,78,85,83,69,68,32,62,0,0,37,54,100,0,32,32,83,84,65,82,84,58,32,37,54,100,0,0,0,0,
    92,110,37,52,100,32,70,105,108,101,115,32,37,54,100,32,66,108,111,99,107,115,32,92,110,37,54,100,32,70,114,101,
    101,32,98,108,111,99,107,115,92,110,0,0,119,0,0,0,0,0,0,0,109,0,0,0,114,0,0,0,37,115,32,0,
    238,207,205,197,210,32,194,204,207,203,193,63,32,0,0,0,37,115,58,32,37,37,115,92,110,37,46,42,99,42,92,110,
    0,0,0,0,37,45,50,48,115,0,0,0,63,32,0,0,92,110,0,0,99,111,109,109,97,110,100,115,58,92,110,32,
    32,100,105,114,91,47,102,93,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,100,105,114,101,99,116,111,114,121,
    32,91,47,102,117,108,108,93,92,110,32,32,105,110,105,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    45,32,105,110,105,116,105,97,108,105,122,101,32,82,84,49,49,32,100,105,115,107,92,110,0,0,0,0,32,32,100,101,
    108,32,102,105,108,101,95,110,97,109,101,32,32,32,32,32,32,32,45,32,100,101,108,101,116,101,32,82,84,49,49,32,
    102,105,108,101,92,110,0,0,32,32,99,112,102,91,47,97,47,113,93,32,115,111,117,32,100,101,115,116,32,32,45,32,
    99,111,112,121,32,82,84,49,49,32,102,105,108,101,32,34,115,111,117,34,32,116,111,32,69,120,99,101,108,115,105,111,
    114,32,34,100,101,115,116,34,92,110,32,32,99,112,116,91,47,97,47,113,93,32,115,111,117,32,100,101,115,116,32,32,
    45,32,99,111,112,121,32,69,120,99,101,108,115,105,111,114,32,102,105,108,101,40,115,41,32,116,111,32,82,84,49,49,
    32,100,105,115,107,92,110,32,32,100,117,109,112,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,100,
    117,109,112,32,111,102,32,82,84,49,49,32,100,105,115,107,92,110,32,32,104,101,108,112,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,45,32,99,111,109,109,97,110,100,115,32,104,101,108,112,92,110,32,32,98,121,101,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,45,32,101,120,105,116,32,111,102,32,117,116,105,108,105,116,121,
    92,110,0,0,107,101,121,115,58,92,110,32,32,47,113,32,45,32,110,111,32,113,117,101,114,121,92,110,32,32,47,97,
    32,45,32,97,115,99,105,105,32,102,105,108,101,115,32,99,111,112,121,92,110,0,0,0,100,105,114,0,100,105,114,47,
    102,0,0,0,105,110,105,0,100,101,108,0,99,112,102,0,99,112,116,0,100,117,109,112,0,0,0,0,104,101,108,112,
    0,0,0,0,98,121,101,0,32,32,114,116,102,108,120,32,118,50,46,48,32,32,82,84,49,49,32,70,76,101,120,105,
    98,108,101,32,100,105,115,107,115,32,101,88,99,104,97,110,103,101,32,40,99,41,49,57,56,54,45,57,50,32,75,82,
    79,78,79,83,92,110,117,115,97,103,101,58,92,110,32,32,114,116,102,108,120,32,91,32,100,120,61,100,105,115,107,32,
    93,32,91,32,99,111,109,109,97,110,100,32,112,97,114,109,115,32,93,32,91,45,100,115,124,45,104,93,92,110,32,32,
    32,32,40,100,101,102,97,117,108,116,32,100,105,115,107,32,34,47,100,101,118,47,102,100,48,34,41,92,110,32,32,45,
    100,115,32,45,32,100,111,117,98,108,101,32,115,105,100,101,100,32,102,108,111,112,112,121,92,110,0,0,92,110,32,32,
    32,32,32,32,32,32,32,32,32,32,32,71,111,111,100,32,108,117,99,107,32,116,111,32,117,115,101,32,105,116,33,92,
    110,32,32,32,32,32,32,236,207,208,193,212,201,206,32,49,52,45,237,193,209,45,56,54,32,32,74,97,116,32,48,53,
    45,79,99,116,45,56,54,92,110,32,32,32,32,32,32,32,32,32,32,83,101,109,32,50,51,45,79,99,116,45,56,54,
    32,32,77,97,120,32,48,55,45,65,112,114,45,56,55,92,110,32,32,32,32,32,32,32,32,32,72,97,100,121,32,48,
    50,45,74,117,110,45,57,50,46,92,110,0,47,100,101,118,47,102,100,48,0,0,0,0,100,120,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,102,108,120,62,0,0,0,0,186,19,0,0,196,0,0,0,248,0,0,0,
    26,1,0,0,104,1,0,0,186,1,0,0,215,1,0,0,9,2,0,0,45,2,0,0,243,2,0,0,9,3,0,0,
    180,3,0,0,210,3,0,0,233,3,0,0,0,4,0,0,14,4,0,0,30,4,0,0,47,4,0,0,71,4,0,0,
    91,4,0,0,123,4,0,0,192,4,0,0,225,4,0,0,8,5,0,0,117,5,0,0,172,5,0,0,37,6,0,0,
    53,7,0,0,255,6,0,0,35,7,0,0,242,8,0,0,93,9,0,0,221,9,0,0,241,10,0,0,92,11,0,0,
    12,12,0,0,74,12,0,0,144,14,0,0,61,13,0,0,225,13,0,0,38,16,0,0,95,16,0,0,64,17,0,0,
    108,17,0,0,254,17,0,0,111,18,0,0,151,18,0,0,106,19,0,0,131,19,0,0,18,0,0,0,32,0,0,0,
    17,0,0,0,32,0,0,0,16,0,0,0,32,0,0,0,15,0,0,0,32,0,0,0,14,0,0,0,32,0,0,0,
    13,0,0,0,4,0,0,0,7,0,0,0,0,1,0,0,6,0,0,0,14,0,0,0,3,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'rtflx'; Path := Name+'.pas';
    Pool := 477; Procs := 49; Code := Procs;
    Multi := 9; Extra := 442;
    Globals := 36; SetLength(Imports,16);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 64;
    Imports[2].Target := 35;
    Imports[3].Target := 58;
    Imports[4].Target := 6;
    Imports[5].Target := 8;
    Imports[6].Target := 7;
    Imports[7].Target := 36;
    Imports[8].Target := 41;
    Imports[9].Target := 46;
    Imports[10].Target := 43;
    Imports[11].Target := 55;
    Imports[12].Target := 34;
    Imports[13].Target := 45;
    Imports[14].Target := 56;
    Imports[15].Target := 32;
  end end;

procedure Run253(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B196, B219, B220, B227, B247;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      196: goto B196;
      219: goto B219;
      220: goto B220;
      227: goto B227;
      247: goto B247;
    else D.Trap('invalid continuation') end;
  B196:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+2;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v5) then D.Trap('range');
    v6 := LongInt(Int64(0) + (4));
    v7 := SarLongInt(v6,2 and 31);
    D.ForwardWords(v3,v4,v7);
    v8 := D.ExternalWord(D.Target(3),3);
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(220); goto B220 end else begin D.Step(219); goto B219 end;
  B219:
    D.ReturnFrame();
    Exit;
  B220:
    v1 := D.ExternalWord(D.Target(3),3);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 227;
    D.Invoke(D.Target(3),2);
    Exit;
  B227:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := D.ExternalWord(D.Target(3),3);
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 247;
    D.Invoke(D.Target(4),3);
    Exit;
  B247:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B248, B254, B259, B269, B274, B281;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      248: goto B248;
      254: goto B254;
      259: goto B259;
      269: goto B269;
      274: goto B274;
      281: goto B281;
    else D.Trap('invalid continuation') end;
  B248:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(254); goto B254 end;
  B254:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(274); goto B274 end else begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(274); goto B274 end else begin D.Step(269); goto B269 end;
  B269:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(254); goto B254 end;
  B274:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 281;
    D.Invoke(D.Target(4),7);
    Exit;
  B281:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B282, B298, B306, B307, B309, B314, B324, B331, B336, B350, B359;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      282: goto B282;
      298: goto B298;
      306: goto B306;
      307: goto B307;
      309: goto B309;
      314: goto B314;
      324: goto B324;
      331: goto B331;
      336: goto B336;
      350: goto B350;
      359: goto B359;
    else D.Trap('invalid continuation') end;
  B282:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+3;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 298;
    D.Enter(2,D.Frame^);
    Exit;
  B298:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(307); goto B307 end else begin D.Step(306); goto B306 end;
  B306:
    D.ReturnFrame();
    Exit;
  B307:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(309); goto B309 end;
  B309:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(336); goto B336 end else begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    if v5=0 then begin D.Step(336); goto B336 end else begin D.Step(324); goto B324 end;
  B324:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(336); goto B336 end else begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(309); goto B309 end;
  B336:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v6);
    PC := 350;
    D.Invoke(D.Target(4),9);
    Exit;
  B350:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 359;
    D.Invoke(D.Target(4),7);
    Exit;
  B359:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B360, B371, B375, B420, B429, B441;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      360: goto B360;
      371: goto B371;
      375: goto B375;
      420: goto B420;
      429: goto B429;
      441: goto B441;
    else D.Trap('invalid continuation') end;
  B360:
    D.SaveValues();
    v1 := D.ExternalWord(D.Target(10),5);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 371;
    D.Invoke(D.Target(10),8);
    Exit;
  B371:
    D.ResultWord(0);
    PC := 375;
    D.Invoke(D.Target(10),13);
    Exit;
  B375:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(5);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := v6;
    v7 := D.ExternalWord(D.Target(10),5);
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(Int64(v2)+4)] := v9;
    v10 := D.ExternalWord(D.Target(10),5);
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := LongInt(Int64(v11) - (2));
    v13 := D.Words[D.Global(2)];
    D.ResultWord(0);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.SaveValues();
    v14 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v14,0)] := Byte(27);
    D.RestoreValues(v14);
    D.ResultWord(0);
    PC := 420;
    D.Invoke(D.Target(11),2);
    Exit;
  B420:
    D.Release(6);
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 27);
    if v3=0 then begin D.Step(441); goto B441 end else begin D.Step(429); goto B429 end;
  B429:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+4;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    begin D.Step(441); goto B441 end;
  B441:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B442, B456, B468;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      442: goto B442;
      456: goto B456;
      468: goto B468;
    else D.Trap('invalid continuation') end;
  B442:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 456;
    D.Enter(4,D.Frame^);
    Exit;
  B456:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 468;
    D.Invoke(D.Target(4),15);
    Exit;
  B468:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B471, B480, B485, B496, B500, B502, B514;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      471: goto B471;
      480: goto B480;
      485: goto B485;
      496: goto B496;
      500: goto B500;
      502: goto B502;
      514: goto B514;
    else D.Trap('invalid continuation') end;
  B471:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 480;
    D.Invoke(D.Target(10),2);
    Exit;
  B480:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 485;
    D.Invoke(D.Target(12),1);
    Exit;
  B485:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 = 89);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(500); goto B500 end end else begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 78);
    D.ResultWord(v2);
    begin D.Step(500); goto B500 end;
  B500:
    v1 := D.Argument();
    if v1=0 then begin D.Step(480); goto B480 end else begin D.Step(502); goto B502 end;
  B502:
    v1 := D.Pool()+5;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 514;
    D.Invoke(D.Target(10),5);
    Exit;
  B514:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 89);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B521, B526, B527, B548, B556;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      521: goto B521;
      526: goto B526;
      527: goto B527;
      548: goto B548;
      556: goto B556;
    else D.Trap('invalid continuation') end;
  B521:
    v1 := D.ExternalWord(D.Target(9),8);
    if v1=0 then begin D.Step(527); goto B527 end else begin D.Step(526); goto B526 end;
  B526:
    D.ReturnFrame();
    Exit;
  B527:
    v1 := D.ExternalWord(D.Target(9),9);
    v2 := D.Pool()+7;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.ExternalWord(D.Target(9),10);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 548;
    D.Invoke(D.Target(10),7);
    Exit;
  B548:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(9),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B556:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B557, B570, B573, B584, B585, B596, B597, B608, B609, B620, B621, B632, B633, B644, B645, B656, B657, B668, B669, B680, B681, B692, B693, B704, B705, B716, B717, B728, B729, B740, B741, B752, B753, B754;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      557: goto B557;
      570: goto B570;
      573: goto B573;
      584: goto B584;
      585: goto B585;
      596: goto B596;
      597: goto B597;
      608: goto B608;
      609: goto B609;
      620: goto B620;
      621: goto B621;
      632: goto B632;
      633: goto B633;
      644: goto B644;
      645: goto B645;
      656: goto B656;
      657: goto B657;
      668: goto B668;
      669: goto B669;
      680: goto B680;
      681: goto B681;
      692: goto B692;
      693: goto B693;
      704: goto B704;
      705: goto B705;
      716: goto B716;
      717: goto B717;
      728: goto B728;
      729: goto B729;
      740: goto B740;
      741: goto B741;
      752: goto B752;
      753: goto B753;
      754: goto B754;
    else D.Trap('invalid continuation') end;
  B557:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+106;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=15));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(753); goto B753 end else begin D.Step(570); goto B570 end;
  B570:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B573:
    v1 := D.Pool()+10;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 584;
    D.Invoke(D.Target(8),12);
    Exit;
  B584:
    D.ReturnFrame();
    Exit;
  B585:
    v1 := D.Pool()+16;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 596;
    D.Invoke(D.Target(8),12);
    Exit;
  B596:
    D.ReturnFrame();
    Exit;
  B597:
    v1 := D.Pool()+21;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 608;
    D.Invoke(D.Target(8),12);
    Exit;
  B608:
    D.ReturnFrame();
    Exit;
  B609:
    v1 := D.Pool()+27;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 620;
    D.Invoke(D.Target(8),12);
    Exit;
  B620:
    D.ReturnFrame();
    Exit;
  B621:
    v1 := D.Pool()+32;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 632;
    D.Invoke(D.Target(8),12);
    Exit;
  B632:
    D.ReturnFrame();
    Exit;
  B633:
    v1 := D.Pool()+38;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 644;
    D.Invoke(D.Target(8),12);
    Exit;
  B644:
    D.ReturnFrame();
    Exit;
  B645:
    v1 := D.Pool()+43;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 656;
    D.Invoke(D.Target(8),12);
    Exit;
  B656:
    D.ReturnFrame();
    Exit;
  B657:
    v1 := D.Pool()+49;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 668;
    D.Invoke(D.Target(8),12);
    Exit;
  B668:
    D.ReturnFrame();
    Exit;
  B669:
    v1 := D.Pool()+55;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 680;
    D.Invoke(D.Target(8),12);
    Exit;
  B680:
    D.ReturnFrame();
    Exit;
  B681:
    v1 := D.Pool()+64;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 692;
    D.Invoke(D.Target(8),12);
    Exit;
  B692:
    D.ReturnFrame();
    Exit;
  B693:
    v1 := D.Pool()+72;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 704;
    D.Invoke(D.Target(8),12);
    Exit;
  B704:
    D.ReturnFrame();
    Exit;
  B705:
    v1 := D.Pool()+79;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 716;
    D.Invoke(D.Target(8),12);
    Exit;
  B716:
    D.ReturnFrame();
    Exit;
  B717:
    v1 := D.Pool()+89;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 728;
    D.Invoke(D.Target(8),12);
    Exit;
  B728:
    D.ReturnFrame();
    Exit;
  B729:
    v1 := D.Pool()+94;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 740;
    D.Invoke(D.Target(8),12);
    Exit;
  B740:
    D.ReturnFrame();
    Exit;
  B741:
    v1 := D.Pool()+101;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 752;
    D.Invoke(D.Target(8),12);
    Exit;
  B752:
    D.ReturnFrame();
    Exit;
  B753:
    v1 := D.Argument();
    begin D.Step(754); goto B754 end;
  B754:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B755, B761, B767, B770, B775, B776;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      755: goto B755;
      761: goto B761;
      767: goto B767;
      770: goto B770;
      775: goto B775;
      776: goto B776;
    else D.Trap('invalid continuation') end;
  B755:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(770); goto B770 end else begin D.Step(761); goto B761 end;
  B761:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    PC := 767;
    D.Invoke(D.Target(9),69);
    Exit;
  B767:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(770); goto B770 end;
  B770:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 775;
    D.Invoke(D.Target(9),3);
    Exit;
  B775:
    PC := 776;
    D.Enter(7,D.Frame^);
    Exit;
  B776:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B777, B794, B795, B801, B806, B819, B825, B834, B835, B859, B864, B867, B892, B893, B898, B910, B911, B917, B922, B935, B941, B947;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      777: goto B777;
      794: goto B794;
      795: goto B795;
      801: goto B801;
      806: goto B806;
      819: goto B819;
      825: goto B825;
      834: goto B834;
      835: goto B835;
      859: goto B859;
      864: goto B864;
      867: goto B867;
      892: goto B892;
      893: goto B893;
      898: goto B898;
      910: goto B910;
      911: goto B911;
      917: goto B917;
      922: goto B922;
      935: goto B935;
      941: goto B941;
      947: goto B947;
    else D.Trap('invalid continuation') end;
  B777:
    D.Reserve(2);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Global(5);
    v3 := D.Words[D.Global(3)];
    v4 := D.Pool()+122;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 794;
    D.Invoke(D.Target(9),1);
    Exit;
  B794:
    PC := 795;
    D.Enter(7,D.Frame^);
    Exit;
  B795:
    D.ResultWord(4);
    D.SaveValues();
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 801;
    D.Invoke(D.Target(9),22);
    Exit;
  B801:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(825); goto B825 end else begin D.Step(806); goto B806 end;
  B806:
    v1 := D.Pool()+123;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 819;
    D.Invoke(D.Target(10),5);
    Exit;
  B819:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B825:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(13);
    PC := 834;
    D.Invoke(D.Target(9),69);
    Exit;
  B834:
    PC := 835;
    D.Enter(7,D.Frame^);
    Exit;
  B835:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v2,v3,14);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.Words[D.Check(Int64(v4)+5)] := 9;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+6)] := 512;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+7)] := 80;
    v7 := D.Words[D.Global(4)];
    if v7=0 then begin D.Step(864); goto B864 end else begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+8)] := 2;
    begin D.Step(867); goto B867 end;
  B864:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(867); goto B867 end;
  B867:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+9)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+10)] := 10;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+11)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := LongInt(Int64(v5) * (v7));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := LongInt(Int64(v8) * (v10));
    D.Words[D.Check(Int64(v4)+4)] := v11;
    v12 := D.Words[D.Global(5)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(13);
    PC := 892;
    D.Invoke(D.Target(9),69);
    Exit;
  B892:
    PC := 893;
    D.Enter(7,D.Frame^);
    Exit;
  B893:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 898;
    D.Invoke(D.Target(9),3);
    Exit;
  B898:
    v1 := D.Global(5);
    v2 := D.Words[D.Global(3)];
    v3 := D.Pool()+130;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 910;
    D.Invoke(D.Target(9),1);
    Exit;
  B910:
    PC := 911;
    D.Enter(7,D.Frame^);
    Exit;
  B911:
    D.ResultWord(4);
    D.SaveValues();
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 917;
    D.Invoke(D.Target(9),22);
    Exit;
  B917:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(941); goto B941 end else begin D.Step(922); goto B922 end;
  B922:
    v1 := D.Pool()+131;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 935;
    D.Invoke(D.Target(10),5);
    Exit;
  B935:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B941:
    v1 := D.Token(0,9);
    D.ResultWord(v1);
    PC := 947;
    D.Invoke(D.Target(7),6);
    Exit;
  B947:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B948, B957, B958, B975;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      948: goto B948;
      957: goto B957;
      958: goto B958;
      975: goto B975;
    else D.Trap('invalid continuation') end;
  B948:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(958); goto B958 end else begin D.Step(957); goto B957 end;
  B957:
    D.ReturnFrame();
    Exit;
  B958:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+138;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 975;
    D.Invoke(D.Target(8),13);
    Exit;
  B975:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B978, B990, B991, B999, B1000;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      978: goto B978;
      990: goto B990;
      991: goto B991;
      999: goto B999;
      1000: goto B1000;
    else D.Trap('invalid continuation') end;
  B978:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Cardinal(v4) shl (9 and 31));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 990;
    D.Invoke(D.Target(9),16);
    Exit;
  B990:
    PC := 991;
    D.Enter(7,D.Frame^);
    Exit;
  B991:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(512);
    PC := 999;
    D.Invoke(D.Target(9),30);
    Exit;
  B999:
    PC := 1000;
    D.Enter(7,D.Frame^);
    Exit;
  B1000:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1001, B1013, B1014, B1022, B1023;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1001: goto B1001;
      1013: goto B1013;
      1014: goto B1014;
      1022: goto B1022;
      1023: goto B1023;
    else D.Trap('invalid continuation') end;
  B1001:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Cardinal(v4) shl (9 and 31));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 1013;
    D.Invoke(D.Target(9),16);
    Exit;
  B1013:
    PC := 1014;
    D.Enter(7,D.Frame^);
    Exit;
  B1014:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(512);
    PC := 1022;
    D.Invoke(D.Target(9),31);
    Exit;
  B1022:
    PC := 1023;
    D.Enter(7,D.Frame^);
    Exit;
  B1023:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1024;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1024: goto B1024;
    else D.Trap('invalid continuation') end;
  B1024:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) - (1));
    if (v6<0) or (v6>1023) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v3,v6)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1038, B1041, B1045;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1038: goto B1038;
      1041: goto B1041;
      1045: goto B1045;
    else D.Trap('invalid continuation') end;
  B1038:
    v1 := D.Global(8);
    D.ResultWord(v1);
    PC := 1041;
    D.Enter(14,D.Frame^);
    Exit;
  B1041:
    D.SaveValues();
    v1 := D.Global(8);
    D.ResultWord(v1);
    PC := 1045;
    D.Enter(14,D.Frame^);
    Exit;
  B1045:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    if (v5<0) or (v5>65535) then D.Trap('range');
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1054, B1058, B1062;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1054: goto B1054;
      1058: goto B1058;
      1062: goto B1062;
    else D.Trap('invalid continuation') end;
  B1054:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    PC := 1058;
    D.Enter(14,D.Frame^);
    Exit;
  B1058:
    D.SaveValues();
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1062;
    D.Enter(14,D.Frame^);
    Exit;
  B1062:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    if (v5<0) or (v5>65535) then D.Trap('range');
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1071;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1071: goto B1071;
    else D.Trap('invalid continuation') end;
  B1071:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if (v7<0) or (v7>1023) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v5,v7)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v9)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1095, B1107, B1114;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1095: goto B1095;
      1107: goto B1107;
      1114: goto B1114;
    else D.Trap('invalid continuation') end;
  B1095:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (255);
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1107;
    D.Enter(17,D.Frame^);
    Exit;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,8 and 31);
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1114;
    D.Enter(17,D.Frame^);
    Exit;
  B1114:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1115, B1128, B1131, B1146;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1115: goto B1115;
      1128: goto B1128;
      1131: goto B1131;
      1146: goto B1146;
    else D.Trap('invalid continuation') end;
  B1115:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 1);
    if v4=0 then begin D.Step(1146); goto B1146 end else begin D.Step(1128); goto B1128 end;
  B1128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1131;
    D.Enter(15,D.Frame^);
    Exit;
  B1131:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1128); goto B1128 end else begin D.Step(1146); goto B1146 end;
  B1146:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1147, B1160, B1166, B1173, B1179, B1185, B1192, B1201, B1204, B1206, B1209, B1212, B1213;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1147: goto B1147;
      1160: goto B1160;
      1166: goto B1166;
      1173: goto B1173;
      1179: goto B1179;
      1185: goto B1185;
      1192: goto B1192;
      1201: goto B1201;
      1204: goto B1204;
      1206: goto B1206;
      1209: goto B1209;
      1212: goto B1212;
      1213: goto B1213;
    else D.Trap('invalid continuation') end;
  B1147:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+141;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 >= 65);
    if v4=0 then begin D.Step(1173); goto B1173 end else begin D.Step(1160); goto B1160 end;
  B1160:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 90);
    if v2=0 then begin D.Step(1173); goto B1173 end else begin D.Step(1166); goto B1166 end;
  B1166:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (65));
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B1173:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(1192); goto B1192 end else begin D.Step(1179); goto B1179 end;
  B1179:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(1192); goto B1192 end else begin D.Step(1185); goto B1185 end;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (48));
    v3 := D.Check(Int64(v2)+30);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B1192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (32));
    v3 := Ord((v2>=0) and (v2<=14));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1212); goto B1212 end else begin D.Step(1201); goto B1201 end;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1204:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1206:
    D.ResultWord(27);
    D.ReturnFrame();
    Exit;
  B1209:
    D.ResultWord(28);
    D.ReturnFrame();
    Exit;
  B1212:
    v1 := D.Argument();
    begin D.Step(1213); goto B1213 end;
  B1213:
    D.ResultWord(29);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1216, B1226, B1235, B1246;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1216: goto B1216;
      1226: goto B1226;
      1235: goto B1235;
      1246: goto B1246;
    else D.Trap('invalid continuation') end;
  B1216:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 0+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    D.ResultWord(v6);
    PC := 1226;
    D.Enter(20,D.Frame^);
    Exit;
  B1226:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) * (40));
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Bytes[D.ByteIndex(v3,1)];
    D.ResultWord(v4);
    PC := 1235;
    D.Enter(20,D.Frame^);
    Exit;
  B1235:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := LongInt(Int64(v4) * (40));
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Bytes[D.ByteIndex(v6,2)];
    D.ResultWord(v7);
    PC := 1246;
    D.Enter(20,D.Frame^);
    Exit;
  B1246:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1249, B1257, B1287;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1249: goto B1249;
      1257: goto B1257;
      1287: goto B1287;
    else D.Trap('invalid continuation') end;
  B1249:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1257); goto B1257 end;
  B1257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>2) then D.Trap('range');
    v3 := D.Pool()+156;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := KronosDivide(v4,40,kdMod);
    if (v5<0) or (v5>39) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := KronosDivide(v7,40,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := Ord(v10 < v11);
    if v12=0 then begin D.Step(1257); goto B1257 end else begin D.Step(1287); goto B1287 end;
  B1287:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1288, B1304, B1308, B1327, B1332, B1336, B1357, B1367, B1371, B1392;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1288: goto B1288;
      1304: goto B1304;
      1308: goto B1308;
      1327: goto B1327;
      1332: goto B1332;
      1336: goto B1336;
      1357: goto B1357;
      1367: goto B1367;
      1371: goto B1371;
      1392: goto B1392;
    else D.Trap('invalid continuation') end;
  B1288:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 2+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1304;
    D.Enter(22,D.Frame^);
    Exit;
  B1304:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(1308); goto B1308 end;
  B1308:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>10) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>2) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1308); goto B1308 end else begin D.Step(1327); goto B1327 end;
  B1327:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1332;
    D.Enter(22,D.Frame^);
    Exit;
  B1332:
    D.Words[D.Check(D.Frame^+7)] := 3;
    D.Words[D.Check(D.Frame^+8)] := 5;
    begin D.Step(1336); goto B1336 end;
  B1336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>10) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) - (3));
    if (v5<0) or (v5>2) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1336); goto B1336 end else begin D.Step(1357); goto B1357 end;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,6)] := Byte(46);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1367;
    D.Enter(22,D.Frame^);
    Exit;
  B1367:
    D.Words[D.Check(D.Frame^+7)] := 7;
    D.Words[D.Check(D.Frame^+8)] := 9;
    begin D.Step(1371); goto B1371 end;
  B1371:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>10) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) - (7));
    if (v5<0) or (v5>2) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1371); goto B1371 end else begin D.Step(1392); goto B1392 end;
  B1392:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,10)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1397, B1404, B1414, B1418, B1427, B1440, B1442, B1451;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1397: goto B1397;
      1404: goto B1404;
      1414: goto B1414;
      1418: goto B1418;
      1427: goto B1427;
      1440: goto B1440;
      1442: goto B1442;
      1451: goto B1451;
    else D.Trap('invalid continuation') end;
  B1397:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 9;
    begin D.Step(1404); goto B1404 end;
  B1404:
    D.ResultWord(4);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>10) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 1414;
    D.Invoke(D.Target(1),1);
    Exit;
  B1414:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(1427); goto B1427 end else begin D.Step(1418); goto B1418 end;
  B1418:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>10) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(90);
    begin D.Step(1442); goto B1442 end;
  B1427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>10) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>10) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v5);
    PC := 1440;
    D.Invoke(D.Target(1),3);
    Exit;
  B1440:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    begin D.Step(1442); goto B1442 end;
  B1442:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1404); goto B1404 end else begin D.Step(1451); goto B1451 end;
  B1451:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1452, B1466, B1470, B1489, B1494, B1504, B1525, B1530, B1540, B1561, B1566;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1452: goto B1452;
      1466: goto B1466;
      1470: goto B1470;
      1489: goto B1489;
      1494: goto B1494;
      1504: goto B1504;
      1525: goto B1525;
      1530: goto B1530;
      1540: goto B1540;
      1561: goto B1561;
      1566: goto B1566;
    else D.Trap('invalid continuation') end;
  B1452:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 2+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    PC := 1466;
    D.Enter(24,D.Frame^);
    Exit;
  B1466:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 2;
    begin D.Step(1470); goto B1470 end;
  B1470:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>2) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>10) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1470); goto B1470 end else begin D.Step(1489); goto B1489 end;
  B1489:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 1494;
    D.Enter(21,D.Frame^);
    Exit;
  B1494:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 3;
    D.Words[D.Check(D.Frame^+8)] := 5;
    begin D.Step(1504); goto B1504 end;
  B1504:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (3));
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>10) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1504); goto B1504 end else begin D.Step(1525); goto B1525 end;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 1530;
    D.Enter(21,D.Frame^);
    Exit;
  B1530:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 7;
    D.Words[D.Check(D.Frame^+8)] := 9;
    begin D.Step(1540); goto B1540 end;
  B1540:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (7));
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>10) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1540); goto B1540 end else begin D.Step(1561); goto B1561 end;
  B1561:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 1566;
    D.Enter(21,D.Frame^);
    Exit;
  B1566:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1573, B1587, B1606, B1616, B1619, B1628, B1630, B1639, B1641, B1650, B1652, B1661, B1663, B1672, B1674, B1683, B1685, B1694, B1696, B1705, B1707, B1716, B1718, B1727, B1729, B1738, B1740, B1749, B1751, B1755, B1788;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1573: goto B1573;
      1587: goto B1587;
      1606: goto B1606;
      1616: goto B1616;
      1619: goto B1619;
      1628: goto B1628;
      1630: goto B1630;
      1639: goto B1639;
      1641: goto B1641;
      1650: goto B1650;
      1652: goto B1652;
      1661: goto B1661;
      1663: goto B1663;
      1672: goto B1672;
      1674: goto B1674;
      1683: goto B1683;
      1685: goto B1685;
      1694: goto B1694;
      1696: goto B1696;
      1705: goto B1705;
      1707: goto B1707;
      1716: goto B1716;
      1718: goto B1718;
      1727: goto B1727;
      1729: goto B1729;
      1738: goto B1738;
      1740: goto B1740;
      1749: goto B1749;
      1751: goto B1751;
      1755: goto B1755;
      1788: goto B1788;
    else D.Trap('invalid continuation') end;
  B1573:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+183;
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+10)] := v4;
    PC := 1587;
    D.Invoke(D.Target(6),1);
    Exit;
  B1587:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+7);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+8);
    v6 := D.Check(D.Frame^+9);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v6);
    D.ResultWord(v6);
    D.ResultWord(v6);
    PC := 1606;
    D.Invoke(D.Target(6),9);
    Exit;
  B1606:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=11));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1751); goto B1751 end else begin D.Step(1616); goto B1616 end;
  B1616:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1619:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+166;
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1628;
    D.Invoke(D.Target(4),3);
    Exit;
  B1628:
    begin D.Step(1755); goto B1755 end;
  B1630:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+167;
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1639;
    D.Invoke(D.Target(4),3);
    Exit;
  B1639:
    begin D.Step(1755); goto B1755 end;
  B1641:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+168;
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1650;
    D.Invoke(D.Target(4),3);
    Exit;
  B1650:
    begin D.Step(1755); goto B1755 end;
  B1652:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+169;
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1661;
    D.Invoke(D.Target(4),3);
    Exit;
  B1661:
    begin D.Step(1755); goto B1755 end;
  B1663:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+170;
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1672;
    D.Invoke(D.Target(4),3);
    Exit;
  B1672:
    begin D.Step(1755); goto B1755 end;
  B1674:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+171;
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1683;
    D.Invoke(D.Target(4),3);
    Exit;
  B1683:
    begin D.Step(1755); goto B1755 end;
  B1685:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+172;
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1694;
    D.Invoke(D.Target(4),3);
    Exit;
  B1694:
    begin D.Step(1755); goto B1755 end;
  B1696:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+173;
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1705;
    D.Invoke(D.Target(4),3);
    Exit;
  B1705:
    begin D.Step(1755); goto B1755 end;
  B1707:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+174;
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1716;
    D.Invoke(D.Target(4),3);
    Exit;
  B1716:
    begin D.Step(1755); goto B1755 end;
  B1718:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+175;
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1727;
    D.Invoke(D.Target(4),3);
    Exit;
  B1727:
    begin D.Step(1755); goto B1755 end;
  B1729:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+176;
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1738;
    D.Invoke(D.Target(4),3);
    Exit;
  B1738:
    begin D.Step(1755); goto B1755 end;
  B1740:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+177;
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1749;
    D.Invoke(D.Target(4),3);
    Exit;
  B1749:
    begin D.Step(1755); goto B1755 end;
  B1751:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1755:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := KronosDivide(v1,100,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Pool()+178;
    D.ResultWord(v7);
    D.ResultWord(17);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+1)] := v10;
    D.RestoreValues(v8);
    D.ResultWord(1);
    PC := 1788;
    D.Invoke(D.Target(4),4);
    Exit;
  B1788:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1791, B1805, B1814, B1826;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1791: goto B1791;
      1805: goto B1805;
      1814: goto B1814;
      1826: goto B1826;
    else D.Trap('invalid continuation') end;
  B1791:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1826); goto B1826 end else begin D.Step(1805); goto B1805 end;
  B1805:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1814;
    D.Enter(18,D.Frame^);
    Exit;
  B1814:
    v1 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1805); goto B1805 end else begin D.Step(1826); goto B1826 end;
  B1826:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1827, B1838, B1844;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1827: goto B1827;
      1838: goto B1838;
      1844: goto B1844;
    else D.Trap('invalid continuation') end;
  B1827:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (255);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1838;
    D.Enter(17,D.Frame^);
    Exit;
  B1838:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,8 and 31);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1844;
    D.Enter(17,D.Frame^);
    Exit;
  B1844:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1845, B1861, B1867, B1870, B1871, B1879, B1881, B1883, B1886, B1895, B1945, B1952, B1957, B1967, B1976, B2027, B2032, B2039, B2170, B2176, B2188, B2193, B2198, B2203, B2212, B2219, B2223, B2228, B2237, B2241, B2255, B2260, B2267, B2274, B2279, B2286, B2289;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1845: goto B1845;
      1861: goto B1861;
      1867: goto B1867;
      1870: goto B1870;
      1871: goto B1871;
      1879: goto B1879;
      1881: goto B1881;
      1883: goto B1883;
      1886: goto B1886;
      1895: goto B1895;
      1945: goto B1945;
      1952: goto B1952;
      1957: goto B1957;
      1967: goto B1967;
      1976: goto B1976;
      2027: goto B2027;
      2032: goto B2032;
      2039: goto B2039;
      2170: goto B2170;
      2176: goto B2176;
      2188: goto B2188;
      2193: goto B2193;
      2198: goto B2198;
      2203: goto B2203;
      2212: goto B2212;
      2219: goto B2219;
      2223: goto B2223;
      2228: goto B2228;
      2237: goto B2237;
      2241: goto B2241;
      2255: goto B2255;
      2260: goto B2260;
      2267: goto B2267;
      2274: goto B2274;
      2279: goto B2279;
      2286: goto B2286;
      2289: goto B2289;
    else D.Trap('invalid continuation') end;
  B1845:
    D.Reserve(9);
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
    v7 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1861;
    D.Invoke(D.Target(10),2);
    Exit;
  B1861:
    v1 := D.Pool()+195;
    D.ResultWord(v1);
    D.ResultWord(28);
    PC := 1867;
    D.Enter(6,D.Frame^);
    Exit;
  B1867:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1871); goto B1871 end else begin D.Step(1870); goto B1870 end;
  B1870:
    D.ReturnFrame();
    Exit;
  B1871:
    v1 := D.Pool()+203;
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(39);
    D.ResultWord(v2);
    PC := 1879;
    D.Enter(5,D.Frame^);
    Exit;
  B1879:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1883); goto B1883 end else begin D.Step(1881); goto B1881 end;
  B1881:
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(1883); goto B1883 end;
  B1883:
    PC := 1886;
    D.Invoke(D.Target(8),4);
    Exit;
  B1886:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 1895;
    D.Invoke(D.Target(14),6);
    Exit;
  B1895:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Check(D.Frame^+11);
    v3 := D.Reserve(9);
    D.Words[D.Check(Int64(v3)+0)] := 160;
    D.Words[D.Check(Int64(v3)+1)] := 5574;
    D.Words[D.Check(Int64(v3)+2)] := 512;
    D.Words[D.Check(Int64(v3)+3)] := 2103;
    D.Words[D.Check(Int64(v3)+4)] := 36;
    D.Words[D.Check(Int64(v3)+5)] := 13;
    D.Words[D.Check(Int64(v3)+6)] := 20303;
    D.Words[D.Check(Int64(v3)+7)] := 11604;
    D.Words[D.Check(Int64(v3)+8)] := 11310;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 1945;
    D.Enter(28,D.Frame^);
    Exit;
  B1945:
    D.Release(9);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 1952;
    D.Enter(26,D.Frame^);
    Exit;
  B1952:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 17;
    begin D.Step(1957); goto B1957 end;
  B1957:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>23) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Check(D.Frame^+11);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1967;
    D.Enter(17,D.Frame^);
    Exit;
  B1967:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1957); goto B1957 end else begin D.Step(1976); goto B1976 end;
  B1976:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Reserve(9);
    D.Words[D.Check(Int64(v2)+0)] := 2573;
    D.Words[D.Check(Int64(v2)+1)] := 128;
    D.Words[D.Check(Int64(v2)+2)] := 35807;
    D.Words[D.Check(Int64(v2)+3)] := 65396;
    D.Words[D.Check(Int64(v2)+4)] := 33021;
    D.Words[D.Check(Int64(v2)+5)] := 37919;
    D.Words[D.Check(Int64(v2)+6)] := 65398;
    D.Words[D.Check(Int64(v2)+7)] := 33018;
    D.Words[D.Check(Int64(v2)+8)] := 511;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 2027;
    D.Enter(28,D.Frame^);
    Exit;
  B2027:
    D.Release(9);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2032;
    D.Enter(13,D.Frame^);
    Exit;
  B2032:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 2039;
    D.Invoke(D.Target(14),6);
    Exit;
  B2039:
    D.Words[D.Check(D.Frame^+11)] := 466;
    v1 := D.Check(D.Frame^+11);
    v2 := D.Reserve(23);
    D.Words[D.Check(Int64(v2)+0)] := 1;
    D.Words[D.Check(Int64(v2)+1)] := 6;
    D.Words[D.Check(Int64(v2)+2)] := 36521;
    D.Words[D.Check(Int64(v2)+3)] := 19498;
    D.Words[D.Check(Int64(v2)+4)] := 16961;
    D.Words[D.Check(Int64(v2)+5)] := 21071;
    D.Words[D.Check(Int64(v2)+6)] := 21569;
    D.Words[D.Check(Int64(v2)+7)] := 21071;
    D.Words[D.Check(Int64(v2)+8)] := 10841;
    D.Words[D.Check(Int64(v2)+9)] := 17748;
    D.Words[D.Check(Int64(v2)+10)] := 19794;
    D.Words[D.Check(Int64(v2)+11)] := 8238;
    D.Words[D.Check(Int64(v2)+12)] := 22867;
    D.Words[D.Check(Int64(v2)+13)] := 21587;
    D.Words[D.Check(Int64(v2)+14)] := 19781;
    D.Words[D.Check(Int64(v2)+15)] := 17732;
    D.Words[D.Check(Int64(v2)+16)] := 21059;
    D.Words[D.Check(Int64(v2)+17)] := 12628;
    D.Words[D.Check(Int64(v2)+18)] := 16689;
    D.Words[D.Check(Int64(v2)+19)] := 10784;
    D.Words[D.Check(Int64(v2)+20)] := 10784;
    D.Words[D.Check(Int64(v2)+21)] := 10784;
    D.Words[D.Check(Int64(v2)+22)] := 10784;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(22);
    PC := 2170;
    D.Enter(28,D.Frame^);
    Exit;
  B2170:
    D.Release(23);
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 2176;
    D.Enter(13,D.Frame^);
    Exit;
  B2176:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(D.Frame^+11);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2188;
    D.Enter(29,D.Frame^);
    Exit;
  B2188:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2193;
    D.Enter(29,D.Frame^);
    Exit;
  B2193:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 2198;
    D.Enter(29,D.Frame^);
    Exit;
  B2198:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2203;
    D.Enter(29,D.Frame^);
    Exit;
  B2203:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (v1));
    v3 := LongInt(Int64(6) + (v2));
    v4 := D.Check(D.Frame^+11);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2212;
    D.Enter(29,D.Frame^);
    Exit;
  B2212:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(512);
    D.ResultWord(v1);
    PC := 2219;
    D.Enter(29,D.Frame^);
    Exit;
  B2219:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 2;
    begin D.Step(2223); goto B2223 end;
  B2223:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2228;
    D.Enter(29,D.Frame^);
    Exit;
  B2228:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2223); goto B2223 end else begin D.Step(2237); goto B2237 end;
  B2237:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 2241;
    D.Invoke(D.Target(9),18);
    Exit;
  B2241:
    v1 := D.Argument();
    v2 := SarLongInt(v1,9 and 31);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := LongInt(Int64(v2) - (6));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Check(D.Frame^+11);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2255;
    D.Enter(29,D.Frame^);
    Exit;
  B2255:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2260;
    D.Enter(29,D.Frame^);
    Exit;
  B2260:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(5897);
    D.ResultWord(v1);
    PC := 2267;
    D.Enter(29,D.Frame^);
    Exit;
  B2267:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(2048);
    D.ResultWord(v1);
    PC := 2274;
    D.Enter(29,D.Frame^);
    Exit;
  B2274:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2279;
    D.Enter(29,D.Frame^);
    Exit;
  B2279:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 512);
    if v2=0 then begin D.Step(2274); goto B2274 end else begin D.Step(2286); goto B2286 end;
  B2286:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 2289;
    D.Enter(13,D.Frame^);
    Exit;
  B2289:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2290, B2299, B2309, B2316, B2321, B2326, B2331, B2338, B2345, B2352, B2359, B2370, B2377, B2383, B2389, B2391, B2393, B2395;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2290: goto B2290;
      2299: goto B2299;
      2309: goto B2309;
      2316: goto B2316;
      2321: goto B2321;
      2326: goto B2326;
      2331: goto B2331;
      2338: goto B2338;
      2345: goto B2345;
      2352: goto B2352;
      2359: goto B2359;
      2370: goto B2370;
      2377: goto B2377;
      2383: goto B2383;
      2389: goto B2389;
      2391: goto B2391;
      2393: goto B2393;
      2395: goto B2395;
    else D.Trap('invalid continuation') end;
  B2290:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2299;
    D.Enter(12,D.Frame^);
    Exit;
  B2299:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],128);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2309;
    D.Enter(12,D.Frame^);
    Exit;
  B2309:
    D.Words[D.Global(8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2316;
    D.Enter(15,D.Frame^);
    Exit;
  B2316:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 2321;
    D.Enter(15,D.Frame^);
    Exit;
  B2321:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 2326;
    D.Enter(15,D.Frame^);
    Exit;
  B2326:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 2331;
    D.Enter(15,D.Frame^);
    Exit;
  B2331:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,1 and 31);
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+3)] := v3;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.SaveValues();
    PC := 2338;
    D.Enter(15,D.Frame^);
    Exit;
  B2338:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(2389); goto B2389 end end else begin D.Step(2345); goto B2345 end;
  B2345:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 31);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2389); goto B2389 end end else begin D.Step(2352); goto B2352 end;
  B2352:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 > v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2389); goto B2389 end end else begin D.Step(2359); goto B2359 end;
  B2359:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(2) * (v4));
    v6 := LongInt(Int64(6) + (v5));
    v7 := Ord(v2 < v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(2389); goto B2389 end end else begin D.Step(2370); goto B2370 end;
  B2370:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    PC := 2377;
    D.Invoke(D.Target(9),18);
    Exit;
  B2377:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,9 and 31);
    v4 := D.Argument();
    v5 := Ord(v4 > v3);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2389); goto B2389 end end else begin D.Step(2383); goto B2383 end;
  B2383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 > 500);
    D.ResultWord(v3);
    begin D.Step(2389); goto B2389 end;
  B2389:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2395); goto B2395 end else begin D.Step(2391); goto B2391 end;
  B2391:
    D.ResultWord(12);
    PC := 2393;
    D.Enter(8,D.Frame^);
    Exit;
  B2393:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2395:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2397, B2411, B2413, B2416, B2419, B2429, B2443, B2445, B2448, B2456, B2457, B2465, B2470, B2478, B2481, B2490, B2499, B2511, B2514, B2524;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2397: goto B2397;
      2411: goto B2411;
      2413: goto B2413;
      2416: goto B2416;
      2419: goto B2419;
      2429: goto B2429;
      2443: goto B2443;
      2445: goto B2445;
      2448: goto B2448;
      2456: goto B2456;
      2457: goto B2457;
      2465: goto B2465;
      2470: goto B2470;
      2478: goto B2478;
      2481: goto B2481;
      2490: goto B2490;
      2499: goto B2499;
      2511: goto B2511;
      2514: goto B2514;
      2524: goto B2524;
    else D.Trap('invalid continuation') end;
  B2397:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(8)];
    v5 := Ord(v4 > 1022);
    if v5=0 then begin D.Step(2416); goto B2416 end else begin D.Step(2411); goto B2411 end;
  B2411:
    D.ResultWord(12);
    PC := 2413;
    D.Enter(8,D.Frame^);
    Exit;
  B2413:
    D.Finished^ := True;
    Exit;
  B2416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2419;
    D.Enter(15,D.Frame^);
    Exit;
  B2419:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 <> 2048);
    if v6=0 then begin D.Step(2448); goto B2448 end else begin D.Step(2429); goto B2429 end;
  B2429:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(2) * (v4));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := Ord(v6 > 1022);
    if v7=0 then begin D.Step(2448); goto B2448 end else begin D.Step(2443); goto B2443 end;
  B2443:
    D.ResultWord(12);
    PC := 2445;
    D.Enter(8,D.Frame^);
    Exit;
  B2445:
    D.Finished^ := True;
    Exit;
  B2448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2048);
    if v3=0 then begin D.Step(2457); goto B2457 end else begin D.Step(2456); goto B2456 end;
  B2456:
    D.ReturnFrame();
    Exit;
  B2457:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 512);
    if v3=0 then begin D.Step(2478); goto B2478 end else begin D.Step(2465); goto B2465 end;
  B2465:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(3);
    D.ResultWord(v1);
    PC := 2470;
    D.Enter(19,D.Frame^);
    Exit;
  B2470:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Bytes[D.ByteIndex(v2,0)] := Byte(0);
    begin D.Step(2511); goto B2511 end;
  B2478:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2481;
    D.Enter(15,D.Frame^);
    Exit;
  B2481:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 2490;
    D.Enter(15,D.Frame^);
    Exit;
  B2490:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 2499;
    D.Enter(15,D.Frame^);
    Exit;
  B2499:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 2511;
    D.Enter(23,D.Frame^);
    Exit;
  B2511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2514;
    D.Enter(15,D.Frame^);
    Exit;
  B2514:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+4)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(2) + (v5));
    v7 := D.Check(D.Frame^+7);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2524;
    D.Enter(19,D.Frame^);
    Exit;
  B2524:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2525, B2546, B2553, B2556, B2560, B2562, B2563, B2566, B2583, B2587, B2591, B2599, B2602, B2609, B2611, B2617, B2624, B2626, B2633, B2643, B2646, B2653, B2660, B2667, B2675, B2679, B2680, B2682, B2695, B2697, B2700, B2713, B2715, B2728, B2734, B2737, B2739, B2745, B2748, B2752, B2754, B2760, B2768, B2772, B2778, B2781, B2798;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2525: goto B2525;
      2546: goto B2546;
      2553: goto B2553;
      2556: goto B2556;
      2560: goto B2560;
      2562: goto B2562;
      2563: goto B2563;
      2566: goto B2566;
      2583: goto B2583;
      2587: goto B2587;
      2591: goto B2591;
      2599: goto B2599;
      2602: goto B2602;
      2609: goto B2609;
      2611: goto B2611;
      2617: goto B2617;
      2624: goto B2624;
      2626: goto B2626;
      2633: goto B2633;
      2643: goto B2643;
      2646: goto B2646;
      2653: goto B2653;
      2660: goto B2660;
      2667: goto B2667;
      2675: goto B2675;
      2679: goto B2679;
      2680: goto B2680;
      2682: goto B2682;
      2695: goto B2695;
      2697: goto B2697;
      2700: goto B2700;
      2713: goto B2713;
      2715: goto B2715;
      2728: goto B2728;
      2734: goto B2734;
      2737: goto B2737;
      2739: goto B2739;
      2745: goto B2745;
      2748: goto B2748;
      2752: goto B2752;
      2754: goto B2754;
      2760: goto B2760;
      2768: goto B2768;
      2772: goto B2772;
      2778: goto B2778;
      2781: goto B2781;
      2798: goto B2798;
    else D.Trap('invalid continuation') end;
  B2525:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v4);
    PC := 2546;
    D.Invoke(D.Target(9),18);
    Exit;
  B2546:
    v1 := D.Argument();
    v2 := SarLongInt(v1,9 and 31);
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+11)] := 6;
    begin D.Step(2553); goto B2553 end;
  B2553:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(2768); goto B2768 end else begin D.Step(2556); goto B2556 end;
  B2556:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2560;
    D.Enter(30,D.Frame^);
    Exit;
  B2560:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2563); goto B2563 end else begin D.Step(2562); goto B2562 end;
  B2562:
    D.ReturnFrame();
    Exit;
  B2563:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2587); goto B2587 end else begin D.Step(2566); goto B2566 end;
  B2566:
    v1 := D.Pool()+213;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) - (4));
    v5 := SarLongInt(v4,1 and 31);
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2583;
    D.Invoke(D.Target(8),12);
    Exit;
  B2583:
    D.Release(1);
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(2587); goto B2587 end;
  B2587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2591;
    D.Enter(31,D.Frame^);
    Exit;
  B2591:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2048);
    if v3=0 then begin D.Step(2754); goto B2754 end else begin D.Step(2599); goto B2599 end;
  B2599:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2611); goto B2611 end else begin D.Step(2602); goto B2602 end;
  B2602:
    v1 := D.Pool()+220;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2609;
    D.Invoke(D.Target(8),3);
    Exit;
  B2609:
    begin D.Step(2633); goto B2633 end;
  B2611:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := KronosDivide(v1,3,kdMod);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2626); goto B2626 end else begin D.Step(2617); goto B2617 end;
  B2617:
    v1 := D.Pool()+221;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2624;
    D.Invoke(D.Target(8),3);
    Exit;
  B2624:
    begin D.Step(2633); goto B2633 end;
  B2626:
    v1 := D.Pool()+222;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2633;
    D.Invoke(D.Target(8),3);
    Exit;
  B2633:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 512);
    D.Words[D.Check(D.Frame^+12)] := v3;
    if v3=0 then begin D.Step(2660); goto B2660 end else begin D.Step(2643); goto B2643 end;
  B2643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2653); goto B2653 end else begin D.Step(2646); goto B2646 end;
  B2646:
    v1 := D.Pool()+224;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 2653;
    D.Invoke(D.Target(8),3);
    Exit;
  B2653:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    Inc(D.Words[D.Check(v1)],v3);
    begin D.Step(2675); goto B2675 end;
  B2660:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 2667;
    D.Invoke(D.Target(8),3);
    Exit;
  B2667:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(2675); goto B2675 end;
  B2675:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2680); goto B2680 end end else begin D.Step(2679); goto B2679 end;
  B2679:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    begin D.Step(2680); goto B2680 end;
  B2680:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2697); goto B2697 end else begin D.Step(2682); goto B2682 end;
  B2682:
    v1 := D.Pool()+227;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2695;
    D.Invoke(D.Target(8),12);
    Exit;
  B2695:
    D.Release(1);
    begin D.Step(2697); goto B2697 end;
  B2697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2715); goto B2715 end else begin D.Step(2700); goto B2700 end;
  B2700:
    v1 := D.Pool()+228;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2713;
    D.Invoke(D.Target(8),12);
    Exit;
  B2713:
    D.Release(1);
    begin D.Step(2715); goto B2715 end;
  B2715:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+4)] := v5;
    v6 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=0 then begin D.Step(2739); goto B2739 end else begin D.Step(2728); goto B2728 end;
  B2728:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2748); goto B2748 end else begin D.Step(2734); goto B2734 end;
  B2734:
    PC := 2737;
    D.Invoke(D.Target(8),4);
    Exit;
  B2737:
    begin D.Step(2748); goto B2748 end;
  B2739:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := KronosDivide(v1,3,kdMod);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2748); goto B2748 end else begin D.Step(2745); goto B2745 end;
  B2745:
    PC := 2748;
    D.Invoke(D.Target(8),4);
    Exit;
  B2748:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2752;
    D.Enter(31,D.Frame^);
    Exit;
  B2752:
    begin D.Step(2591); goto B2591 end;
  B2754:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    if v2=0 then begin D.Step(2553); goto B2553 end else begin D.Step(2760); goto B2760 end;
  B2760:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (v1));
    v3 := LongInt(Int64(v2) + (4));
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(2553); goto B2553 end;
  B2768:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2781); goto B2781 end else begin D.Step(2772); goto B2772 end;
  B2772:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := KronosDivide(v1,3,kdMod);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2781); goto B2781 end else begin D.Step(2778); goto B2778 end;
  B2778:
    PC := 2781;
    D.Invoke(D.Target(8),4);
    Exit;
  B2781:
    v1 := D.Pool()+232;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2798;
    D.Invoke(D.Target(8),12);
    Exit;
  B2798:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2801, B2817, B2821, B2826, B2828, B2830, B2837, B2845, B2854, B2862, B2872, B2886, B2888, B2896, B2906;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2801: goto B2801;
      2817: goto B2817;
      2821: goto B2821;
      2826: goto B2826;
      2828: goto B2828;
      2830: goto B2830;
      2837: goto B2837;
      2845: goto B2845;
      2854: goto B2854;
      2862: goto B2862;
      2872: goto B2872;
      2886: goto B2886;
      2888: goto B2888;
      2896: goto B2896;
      2906: goto B2906;
    else D.Trap('invalid continuation') end;
  B2801:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := 2+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v6);
    PC := 2817;
    D.Enter(24,D.Frame^);
    Exit;
  B2817:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(2906); goto B2906 end else begin D.Step(2821); goto B2821 end;
  B2821:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2826;
    D.Enter(30,D.Frame^);
    Exit;
  B2826:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2830); goto B2830 end else begin D.Step(2828); goto B2828 end;
  B2828:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2830:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2837;
    D.Enter(31,D.Frame^);
    Exit;
  B2837:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2048);
    if v3=0 then begin D.Step(2888); goto B2888 end else begin D.Step(2845); goto B2845 end;
  B2845:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 512);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2872); goto B2872 end else begin D.Step(2854); goto B2854 end;
  B2854:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2872); goto B2872 end else begin D.Step(2862); goto B2862 end;
  B2862:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2872:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2886;
    D.Enter(31,D.Frame^);
    Exit;
  B2886:
    begin D.Step(2837); goto B2837 end;
  B2888:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(2817); goto B2817 end else begin D.Step(2896); goto B2896 end;
  B2896:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v3) + (4));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(2817); goto B2817 end;
  B2906:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2908, B2917, B2933, B2937, B2942, B2947, B2957, B2964, B2982, B2993, B2998, B3008, B3015, B3020, B3025, B3033, B3035, B3036, B3041, B3046, B3053, B3071, B3079, B3083;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2908: goto B2908;
      2917: goto B2917;
      2933: goto B2933;
      2937: goto B2937;
      2942: goto B2942;
      2947: goto B2947;
      2957: goto B2957;
      2964: goto B2964;
      2982: goto B2982;
      2993: goto B2993;
      2998: goto B2998;
      3008: goto B3008;
      3015: goto B3015;
      3020: goto B3020;
      3025: goto B3025;
      3033: goto B3033;
      3035: goto B3035;
      3036: goto B3036;
      3041: goto B3041;
      3046: goto B3046;
      3053: goto B3053;
      3071: goto B3071;
      3079: goto B3079;
      3083: goto B3083;
    else D.Trap('invalid continuation') end;
  B2908:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 10;
    begin D.Step(2917); goto B2917 end;
  B2917:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>10) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2917); goto B2917 end else begin D.Step(2933); goto B2933 end;
  B2933:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2937); goto B2937 end;
  B2937:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2982); goto B2982 end else begin D.Step(2942); goto B2942 end;
  B2942:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 6);
    if v2=0 then begin D.Step(2982); goto B2982 end else begin D.Step(2947); goto B2947 end;
  B2947:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(2982); goto B2982 end else begin D.Step(2957); goto B2957 end;
  B2957:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(2982); goto B2982 end else begin D.Step(2964); goto B2964 end;
  B2964:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>10) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(2937); goto B2937 end;
  B2982:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,6)] := Byte(46);
    D.Words[D.Check(D.Frame^+8)] := 6;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,10)] := Byte(0);
    begin D.Step(2993); goto B2993 end;
  B2993:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3020); goto B3020 end else begin D.Step(2998); goto B2998 end;
  B2998:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(3020); goto B3020 end else begin D.Step(3008); goto B3008 end;
  B3008:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(3020); goto B3020 end else begin D.Step(3015); goto B3015 end;
  B3015:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2993); goto B2993 end;
  B3020:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3033); goto B3033 end end else begin D.Step(3025); goto B3025 end;
  B3025:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    D.ResultWord(v5);
    begin D.Step(3033); goto B3033 end;
  B3033:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3036); goto B3036 end else begin D.Step(3035); goto B3035 end;
  B3035:
    D.ReturnFrame();
    Exit;
  B3036:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3071); goto B3071 end else begin D.Step(3041); goto B3041 end;
  B3041:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 10);
    if v2=0 then begin D.Step(3071); goto B3071 end else begin D.Step(3046); goto B3046 end;
  B3046:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(3071); goto B3071 end else begin D.Step(3053); goto B3053 end;
  B3053:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>10) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(3036); goto B3036 end;
  B3071:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(3083); goto B3083 end else begin D.Step(3079); goto B3079 end;
  B3079:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    begin D.Step(3083); goto B3083 end;
  B3083:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B3084, B3100, B3106, B3107, B3120, B3122, B3124, B3125, B3131, B3136, B3145;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3084: goto B3084;
      3100: goto B3100;
      3106: goto B3106;
      3107: goto B3107;
      3120: goto B3120;
      3122: goto B3122;
      3124: goto B3124;
      3125: goto B3125;
      3131: goto B3131;
      3136: goto B3136;
      3145: goto B3145;
    else D.Trap('invalid continuation') end;
  B3084:
    D.Reserve(8);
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
    v7 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3100;
    D.Enter(34,D.Frame^);
    Exit;
  B3100:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3107); goto B3107 end else begin D.Step(3106); goto B3106 end;
  B3106:
    D.ReturnFrame();
    Exit;
  B3107:
    D.Words[D.Check(D.Frame^+8)] := 6;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+10);
    v5 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3120;
    D.Enter(33,D.Frame^);
    Exit;
  B3120:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3125); goto B3125 end else begin D.Step(3122); goto B3122 end;
  B3122:
    D.ResultWord(13);
    PC := 3124;
    D.Enter(8,D.Frame^);
    Exit;
  B3124:
    D.ReturnFrame();
    Exit;
  B3125:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(512);
    D.ResultWord(v1);
    PC := 3131;
    D.Enter(18,D.Frame^);
    Exit;
  B3131:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3136;
    D.Enter(13,D.Frame^);
    Exit;
  B3136:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+128);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3145;
    D.Enter(13,D.Frame^);
    Exit;
  B3145:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B3146, B3169, B3175, B3176, B3189, B3191, B3193, B3194, B3207, B3215, B3217, B3218, B3223, B3229, B3233, B3236, B3238, B3246, B3258, B3263, B3267, B3278, B3283, B3284, B3298, B3303, B3314, B3320, B3321, B3323, B3334, B3335, B3340, B3346, B3350, B3355, B3356, B3358, B3366, B3367, B3375, B3380, B3386, B3388;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3146: goto B3146;
      3169: goto B3169;
      3175: goto B3175;
      3176: goto B3176;
      3189: goto B3189;
      3191: goto B3191;
      3193: goto B3193;
      3194: goto B3194;
      3207: goto B3207;
      3215: goto B3215;
      3217: goto B3217;
      3218: goto B3218;
      3223: goto B3223;
      3229: goto B3229;
      3233: goto B3233;
      3236: goto B3236;
      3238: goto B3238;
      3246: goto B3246;
      3258: goto B3258;
      3263: goto B3263;
      3267: goto B3267;
      3278: goto B3278;
      3283: goto B3283;
      3284: goto B3284;
      3298: goto B3298;
      3303: goto B3303;
      3314: goto B3314;
      3320: goto B3320;
      3321: goto B3321;
      3323: goto B3323;
      3334: goto B3334;
      3335: goto B3335;
      3340: goto B3340;
      3346: goto B3346;
      3350: goto B3350;
      3355: goto B3355;
      3356: goto B3356;
      3358: goto B3358;
      3366: goto B3366;
      3367: goto B3367;
      3375: goto B3375;
      3380: goto B3380;
      3386: goto B3386;
      3388: goto B3388;
    else D.Trap('invalid continuation') end;
  B3146:
    D.SaveValues();
    D.Reserve(9);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v6 div 4+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+6)] := v8;
    D.CopyWords(v8,v5,v7);
    v9 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := v9;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 3169;
    D.Enter(34,D.Frame^);
    Exit;
  B3169:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3176); goto B3176 end else begin D.Step(3175); goto B3175 end;
  B3175:
    D.ReturnFrame();
    Exit;
  B3176:
    D.Words[D.Check(D.Frame^+15)] := 6;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+15);
    v3 := D.Check(D.Frame^+16);
    v4 := D.Check(D.Frame^+17);
    v5 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3189;
    D.Enter(33,D.Frame^);
    Exit;
  B3189:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3194); goto B3194 end else begin D.Step(3191); goto B3191 end;
  B3191:
    D.ResultWord(4);
    PC := 3193;
    D.Enter(8,D.Frame^);
    Exit;
  B3193:
    D.ReturnFrame();
    Exit;
  B3194:
    v1 := D.Check(D.Frame^+12);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+243;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 3207;
    D.Invoke(D.Target(9),2);
    Exit;
  B3207:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(9),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3218); goto B3218 end else begin D.Step(3215); goto B3215 end;
  B3215:
    D.ResultWord(5);
    PC := 3217;
    D.Enter(8,D.Frame^);
    Exit;
  B3217:
    D.ReturnFrame();
    Exit;
  B3218:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    D.Words[D.Check(D.Frame^+16)] := 0;
    begin D.Step(3223); goto B3223 end;
  B3223:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3375); goto B3375 end else begin D.Step(3229); goto B3229 end;
  B3229:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3233;
    D.Enter(12,D.Frame^);
    Exit;
  B3233:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3358); goto B3358 end else begin D.Step(3236); goto B3236 end;
  B3236:
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(3238); goto B3238 end;
  B3238:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 >= 512);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3340); goto B3340 end else begin D.Step(3246); goto B3246 end;
  B3246:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 26);
    if v4=0 then begin D.Step(3263); goto B3263 end else begin D.Step(3258); goto B3258 end;
  B3258:
    D.Words[D.Check(D.Frame^+18)] := 1;
    begin D.Step(3340); goto B3340 end;
  B3263:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(3284); goto B3284 end else begin D.Step(3267); goto B3267 end;
  B3267:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 10);
    if v4=0 then begin D.Step(3284); goto B3284 end else begin D.Step(3278); goto B3278 end;
  B3278:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 3283;
    D.Invoke(D.Target(9),37);
    Exit;
  B3283:
    PC := 3284;
    D.Enter(7,D.Frame^);
    Exit;
  B3284:
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 13);
    if v4=0 then begin D.Step(3303); goto B3303 end else begin D.Step(3298); goto B3298 end;
  B3298:
    D.Words[D.Check(D.Frame^+16)] := 1;
    begin D.Step(3335); goto B3335 end;
  B3303:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(3323); goto B3323 end else begin D.Step(3314); goto B3314 end;
  B3314:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(30);
    PC := 3320;
    D.Invoke(D.Target(9),37);
    Exit;
  B3320:
    PC := 3321;
    D.Enter(7,D.Frame^);
    Exit;
  B3321:
    begin D.Step(3335); goto B3335 end;
  B3323:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 3334;
    D.Invoke(D.Target(9),37);
    Exit;
  B3334:
    PC := 3335;
    D.Enter(7,D.Frame^);
    Exit;
  B3335:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3238); goto B3238 end;
  B3340:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3367); goto B3367 end else begin D.Step(3346); goto B3346 end;
  B3346:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(3367); goto B3367 end else begin D.Step(3350); goto B3350 end;
  B3350:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 3355;
    D.Invoke(D.Target(9),37);
    Exit;
  B3355:
    PC := 3356;
    D.Enter(7,D.Frame^);
    Exit;
  B3356:
    begin D.Step(3367); goto B3367 end;
  B3358:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(512);
    PC := 3366;
    D.Invoke(D.Target(9),31);
    Exit;
  B3366:
    PC := 3367;
    D.Enter(7,D.Frame^);
    Exit;
  B3367:
    v1 := D.Check(D.Frame^+18);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(3223); goto B3223 end;
  B3375:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 3380;
    D.Invoke(D.Target(9),3);
    Exit;
  B3380:
    v1 := D.ExternalWord(D.Target(9),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3388); goto B3388 end else begin D.Step(3386); goto B3386 end;
  B3386:
    D.ResultWord(7);
    PC := 3388;
    D.Enter(8,D.Frame^);
    Exit;
  B3388:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3389, B3397, B3400, B3405, B3407, B3409, B3416, B3424, B3433, B3439, B3459, B3465, B3482, B3489, B3497, B3512, B3517, B3519, B3534, B3536, B3543, B3551;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3389: goto B3389;
      3397: goto B3397;
      3400: goto B3400;
      3405: goto B3405;
      3407: goto B3407;
      3409: goto B3409;
      3416: goto B3416;
      3424: goto B3424;
      3433: goto B3433;
      3439: goto B3439;
      3459: goto B3459;
      3465: goto B3465;
      3482: goto B3482;
      3489: goto B3489;
      3497: goto B3497;
      3512: goto B3512;
      3517: goto B3517;
      3519: goto B3519;
      3534: goto B3534;
      3536: goto B3536;
      3543: goto B3543;
      3551: goto B3551;
    else D.Trap('invalid continuation') end;
  B3389:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 6;
    begin D.Step(3397); goto B3397 end;
  B3397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(3551); goto B3551 end else begin D.Step(3400); goto B3400 end;
  B3400:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3405;
    D.Enter(30,D.Frame^);
    Exit;
  B3405:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3409); goto B3409 end else begin D.Step(3407); goto B3407 end;
  B3407:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3409:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3416;
    D.Enter(31,D.Frame^);
    Exit;
  B3416:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2048);
    if v3=0 then begin D.Step(3536); goto B3536 end else begin D.Step(3424); goto B3424 end;
  B3424:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 512);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3519); goto B3519 end else begin D.Step(3433); goto B3433 end;
  B3433:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3459); goto B3459 end else begin D.Step(3439); goto B3439 end;
  B3439:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v1)+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v7)+13)] := 0;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    D.Words[D.Check(Int64(v10)+12)] := v12;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3459:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3519); goto B3519 end else begin D.Step(3465); goto B3465 end;
  B3465:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+14)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.Words[D.Check(Int64(v6)+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    D.Words[D.Check(Int64(v10)+12)] := v12;
    begin D.Step(3482); goto B3482 end;
  B3482:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3489;
    D.Enter(31,D.Frame^);
    Exit;
  B3489:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2048);
    if v3=0 then begin D.Step(3482); goto B3482 end else begin D.Step(3497); goto B3497 end;
  B3497:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := Ord(v7 < 1023);
    if v8=0 then begin D.Step(3517); goto B3517 end else begin D.Step(3512); goto B3512 end;
  B3512:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+13)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3517:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(8)] := v1;
    begin D.Step(3519); goto B3519 end;
  B3519:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(Int64(v2)+4)] := v6;
    v7 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+14)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3534;
    D.Enter(31,D.Frame^);
    Exit;
  B3534:
    begin D.Step(3416); goto B3416 end;
  B3536:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    if v3=0 then begin D.Step(3397); goto B3397 end else begin D.Step(3543); goto B3543 end;
  B3543:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (v1));
    v3 := LongInt(Int64(v2) + (4));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(3397); goto B3397 end;
  B3551:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3553, B3574, B3577, B3585, B3591, B3600, B3605, B3614, B3616, B3624, B3625, B3629, B3634, B3646, B3651, B3660, B3665, B3670, B3674, B3679, B3684, B3693, B3697, B3703, B3709, B3715, B3727;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3553: goto B3553;
      3574: goto B3574;
      3577: goto B3577;
      3585: goto B3585;
      3591: goto B3591;
      3600: goto B3600;
      3605: goto B3605;
      3614: goto B3614;
      3616: goto B3616;
      3624: goto B3624;
      3625: goto B3625;
      3629: goto B3629;
      3634: goto B3634;
      3646: goto B3646;
      3651: goto B3651;
      3660: goto B3660;
      3665: goto B3665;
      3670: goto B3670;
      3674: goto B3674;
      3679: goto B3679;
      3684: goto B3684;
      3693: goto B3693;
      3697: goto B3697;
      3703: goto B3703;
      3709: goto B3709;
      3715: goto B3715;
      3727: goto B3727;
    else D.Trap('invalid continuation') end;
  B3553:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+244;
    v3 := D.Pool()+245;
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 3574;
    D.Invoke(D.Target(9),2);
    Exit;
  B3574:
    D.Release(1);
    PC := 3577;
    D.Enter(7,D.Frame^);
    Exit;
  B3577:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4096);
    PC := 3585;
    D.Invoke(D.Target(9),28);
    Exit;
  B3585:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    D.ResultWord(v2);
    PC := 3591;
    D.Invoke(D.Target(9),18);
    Exit;
  B3591:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(1024);
    PC := 3600;
    D.Invoke(D.Target(16),1);
    Exit;
  B3600:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3703); goto B3703 end else begin D.Step(3605); goto B3605 end;
  B3605:
    D.Words[D.Check(D.Frame^+6)] := 4096;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(4096 > v1);
    if v2=0 then begin D.Step(3616); goto B3616 end else begin D.Step(3614); goto B3614 end;
  B3614:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3616); goto B3616 end;
  B3616:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3624;
    D.Invoke(D.Target(9),30);
    Exit;
  B3624:
    PC := 3625;
    D.Enter(7,D.Frame^);
    Exit;
  B3625:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(3629); goto B3629 end;
  B3629:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3679); goto B3679 end else begin D.Step(3634); goto B3634 end;
  B3634:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 30);
    if v4=0 then begin D.Step(3674); goto B3674 end else begin D.Step(3646); goto B3646 end;
  B3646:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3660); goto B3660 end else begin D.Step(3651); goto B3651 end;
  B3651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 3660;
    D.Invoke(D.Target(9),33);
    Exit;
  B3660:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 3665;
    D.Invoke(D.Target(9),37);
    Exit;
  B3665:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3670;
    D.Invoke(D.Target(9),37);
    Exit;
  B3670:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(3674); goto B3674 end;
  B3674:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3629); goto B3629 end;
  B3679:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3697); goto B3697 end else begin D.Step(3684); goto B3684 end;
  B3684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 3693;
    D.Invoke(D.Target(9),33);
    Exit;
  B3693:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(3697); goto B3697 end;
  B3697:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(3600); goto B3600 end;
  B3703:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+23);
    D.ResultWord(v2);
    PC := 3709;
    D.Invoke(D.Target(9),3);
    Exit;
  B3709:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3715;
    D.Invoke(D.Target(9),16);
    Exit;
  B3715:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+23)] := v2;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(1024);
    PC := 3727;
    D.Invoke(D.Target(16),2);
    Exit;
  B3727:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3728, B3760, B3766, B3767, B3779, B3782, B3784, B3785, B3796, B3802, B3814, B3818, B3819, B3822, B3824, B3829, B3843, B3846, B3848, B3856, B3860, B3862, B3867, B3869, B3870, B3873, B3884, B3888, B3906, B3918, B3932, B3938, B3943, B3949, B3966, B3978, B3985, B3993, B4000, B4011, B4030, B4037, B4048, B4052, B4061, B4071, B4075, B4077, B4079, B4087, B4094, B4103, B4108, B4120, B4125, B4131, B4133;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3728: goto B3728;
      3760: goto B3760;
      3766: goto B3766;
      3767: goto B3767;
      3779: goto B3779;
      3782: goto B3782;
      3784: goto B3784;
      3785: goto B3785;
      3796: goto B3796;
      3802: goto B3802;
      3814: goto B3814;
      3818: goto B3818;
      3819: goto B3819;
      3822: goto B3822;
      3824: goto B3824;
      3829: goto B3829;
      3843: goto B3843;
      3846: goto B3846;
      3848: goto B3848;
      3856: goto B3856;
      3860: goto B3860;
      3862: goto B3862;
      3867: goto B3867;
      3869: goto B3869;
      3870: goto B3870;
      3873: goto B3873;
      3884: goto B3884;
      3888: goto B3888;
      3906: goto B3906;
      3918: goto B3918;
      3932: goto B3932;
      3938: goto B3938;
      3943: goto B3943;
      3949: goto B3949;
      3966: goto B3966;
      3978: goto B3978;
      3985: goto B3985;
      3993: goto B3993;
      4000: goto B4000;
      4011: goto B4011;
      4030: goto B4030;
      4037: goto B4037;
      4048: goto B4048;
      4052: goto B4052;
      4061: goto B4061;
      4071: goto B4071;
      4075: goto B4075;
      4077: goto B4077;
      4079: goto B4079;
      4087: goto B4087;
      4094: goto B4094;
      4103: goto B4103;
      4108: goto B4108;
      4120: goto B4120;
      4125: goto B4125;
      4131: goto B4131;
      4133: goto B4133;
    else D.Trap('invalid continuation') end;
  B3728:
    D.SaveValues();
    D.Reserve(17);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v6 div 4+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+6)] := v8;
    D.CopyWords(v8,v5,v7);
    v9 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+14)] := v9;
    v10 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+15)] := v10;
    v11 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+16)] := v11;
    D.Words[D.Check(D.Frame^+19)] := 2147483520;
    D.Words[D.Check(D.Frame^+23)] := 2147483520;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 3760;
    D.Enter(34,D.Frame^);
    Exit;
  B3760:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3767); goto B3767 end else begin D.Step(3766); goto B3766 end;
  B3766:
    D.ReturnFrame();
    Exit;
  B3767:
    D.Words[D.Check(D.Frame^+20)] := 6;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Check(D.Frame^+20);
    v3 := D.Check(D.Frame^+22);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v3);
    D.ResultWord(v3);
    PC := 3779;
    D.Enter(33,D.Frame^);
    Exit;
  B3779:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3785); goto B3785 end else begin D.Step(3782); goto B3782 end;
  B3782:
    D.ResultWord(8);
    PC := 3784;
    D.Enter(8,D.Frame^);
    Exit;
  B3784:
    D.ReturnFrame();
    Exit;
  B3785:
    v1 := D.Check(D.Frame^+23);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Pool()+246;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 3796;
    D.Invoke(D.Target(9),1);
    Exit;
  B3796:
    v1 := D.ExternalWord(D.Target(9),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3819); goto B3819 end else begin D.Step(3802); goto B3802 end;
  B3802:
    v1 := D.Pool()+247;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3814;
    D.Invoke(D.Target(8),12);
    Exit;
  B3814:
    D.Release(1);
    D.ResultWord(4);
    PC := 3818;
    D.Enter(8,D.Frame^);
    Exit;
  B3818:
    D.ReturnFrame();
    Exit;
  B3819:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3824); goto B3824 end else begin D.Step(3822); goto B3822 end;
  B3822:
    PC := 3824;
    D.Enter(39,D.Frame^);
    Exit;
  B3824:
    v1 := D.Words[D.Check(D.Frame^+23)];
    D.ResultWord(v1);
    PC := 3829;
    D.Invoke(D.Target(9),18);
    Exit;
  B3829:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+24)] := v1;
    v2 := LongInt(Int64(v1) + (511));
    v3 := SarLongInt(v2,9 and 31);
    D.Words[D.Check(D.Frame^+21)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3846); goto B3846 end end else begin D.Step(3843); goto B3843 end;
  B3843:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(3846); goto B3846 end;
  B3846:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3856); goto B3856 end else begin D.Step(3848); goto B3848 end;
  B3848:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := SarLongInt(v1,9 and 31);
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+21)] := v3;
    begin D.Step(3856); goto B3856 end;
  B3856:
    v1 := D.Words[D.Check(D.Frame^+21)];
    D.ResultWord(v1);
    PC := 3860;
    D.Enter(38,D.Frame^);
    Exit;
  B3860:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3870); goto B3870 end else begin D.Step(3862); goto B3862 end;
  B3862:
    v1 := D.Check(D.Frame^+23);
    D.ResultWord(v1);
    PC := 3867;
    D.Invoke(D.Target(9),3);
    Exit;
  B3867:
    D.ResultWord(9);
    PC := 3869;
    D.Enter(8,D.Frame^);
    Exit;
  B3869:
    D.ReturnFrame();
    Exit;
  B3870:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(3932); goto B3932 end else begin D.Step(3873); goto B3873 end;
  B3873:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+26)] := v2;
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3918); goto B3918 end else begin D.Step(3884); goto B3884 end;
  B3884:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    PC := 3888;
    D.Enter(16,D.Frame^);
    Exit;
  B3888:
    v1 := D.Argument();
    if (v1<0) or (v1>65535) then D.Trap('range');
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := LongInt(Int64(v2) + (14));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v3) + (v6));
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 3906;
    D.Enter(18,D.Frame^);
    Exit;
  B3906:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := LongInt(Int64(v1) - (2));
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(3884); goto B3884 end else begin D.Step(3918); goto B3918 end;
  B3918:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Check(Int64(v4)+22);
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v7) + (v7));
    v9 := LongInt(Int64(v5) + (v8));
    D.ResultWord(v3);
    D.ResultWord(v9);
    PC := 3932;
    D.Enter(18,D.Frame^);
    Exit;
  B3932:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(1024);
    D.ResultWord(v1);
    PC := 3938;
    D.Enter(18,D.Frame^);
    Exit;
  B3938:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3943;
    D.Enter(25,D.Frame^);
    Exit;
  B3943:
    D.Words[D.Check(D.Frame^+20)] := 1;
    D.Words[D.Check(D.Frame^+26)] := 3;
    begin D.Step(3949); goto B3949 end;
  B3949:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>2) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+20)];
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v5) + (v7));
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 3966;
    D.Enter(18,D.Frame^);
    Exit;
  B3966:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3949); goto B3949 end else begin D.Step(3978); goto B3978 end;
  B3978:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (8));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3985;
    D.Enter(18,D.Frame^);
    Exit;
  B3985:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(5897);
    D.ResultWord(v2);
    PC := 3993;
    D.Enter(18,D.Frame^);
    Exit;
  B3993:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4000;
    D.Enter(13,D.Frame^);
    Exit;
  B4000:
    v1 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v1)],128);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4011;
    D.Enter(13,D.Frame^);
    Exit;
  B4011:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+21)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+26)] := v6;
    v7 := Ord(v2 <= v6);
    if v7=0 then begin D.Step(4120); goto B4120 end else begin D.Step(4030); goto B4030 end;
  B4030:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 4037;
    D.Invoke(D.Target(14),6);
    Exit;
  B4037:
    D.Words[D.Check(D.Frame^+25)] := 512;
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := Ord(512 > v1);
    if v2=0 then begin D.Step(4052); goto B4052 end else begin D.Step(4048); goto B4048 end;
  B4048:
    v1 := D.Words[D.Check(D.Frame^+24)];
    D.Words[D.Check(D.Frame^+25)] := v1;
    begin D.Step(4052); goto B4052 end;
  B4052:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+25)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4061;
    D.Invoke(D.Target(9),30);
    Exit;
  B4061:
    v1 := D.ExternalWord(D.Target(9),7);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.ExternalWord(D.Target(9),8);
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4075); goto B4075 end end else begin D.Step(4071); goto B4071 end;
  B4071:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+25)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(4075); goto B4075 end;
  B4075:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4079); goto B4079 end else begin D.Step(4077); goto B4077 end;
  B4077:
    D.ResultWord(1);
    PC := 4079;
    D.Enter(8,D.Frame^);
    Exit;
  B4079:
    v1 := D.Check(D.Frame^+24);
    v2 := D.Words[D.Check(D.Frame^+25)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=0 then begin D.Step(4103); goto B4103 end else begin D.Step(4087); goto B4087 end;
  B4087:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 512);
    if v2=0 then begin D.Step(4103); goto B4103 end else begin D.Step(4094); goto B4094 end;
  B4094:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(26);
    begin D.Step(4103); goto B4103 end;
  B4103:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4108;
    D.Enter(13,D.Frame^);
    Exit;
  B4108:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4030); goto B4030 end else begin D.Step(4120); goto B4120 end;
  B4120:
    v1 := D.Check(D.Frame^+23);
    D.ResultWord(v1);
    PC := 4125;
    D.Invoke(D.Target(9),3);
    Exit;
  B4125:
    v1 := D.ExternalWord(D.Target(9),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4133); goto B4133 end else begin D.Step(4131); goto B4131 end;
  B4131:
    D.ResultWord(7);
    PC := 4133;
    D.Enter(8,D.Frame^);
    Exit;
  B4133:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B4134, B4141, B4145, B4157, B4163, B4167, B4169, B4172, B4176, B4185, B4188;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4134: goto B4134;
      4141: goto B4141;
      4145: goto B4145;
      4157: goto B4157;
      4163: goto B4163;
      4167: goto B4167;
      4169: goto B4169;
      4172: goto B4172;
      4176: goto B4176;
      4185: goto B4185;
      4188: goto B4188;
    else D.Trap('invalid continuation') end;
  B4134:
    D.Reserve(2);
    D.ResultWord(124);
    PC := 4141;
    D.Invoke(D.Target(8),1);
    Exit;
  B4141:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 15;
    begin D.Step(4145); goto B4145 end;
  B4145:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Global(12)] := v3;
    v4 := Ord(v3 < 32);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(4167); goto B4167 end end else begin D.Step(4157); goto B4157 end;
  B4157:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 > 127);
    if v2=0 then begin D.Step(4172); goto B4172 end else begin D.Step(4163); goto B4163 end;
  B4163:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 < 160);
    D.ResultWord(v2);
    begin D.Step(4167); goto B4167 end;
  B4167:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4172); goto B4172 end else begin D.Step(4169); goto B4169 end;
  B4169:
    D.Words[D.Global(12)] := 46;
    begin D.Step(4172); goto B4172 end;
  B4172:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 4176;
    D.Invoke(D.Target(8),1);
    Exit;
  B4176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4145); goto B4145 end else begin D.Step(4185); goto B4185 end;
  B4185:
    PC := 4188;
    D.Invoke(D.Target(8),4);
    Exit;
  B4188:
    D.Words[D.Global(11)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4191, B4197, B4204, B4207, B4210, B4213, B4217, B4233, B4241, B4247, B4250, B4252, B4300, B4318, B4336, B4364, B4380, B4394, B4399, B4408, B4410, B4413, B4415;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      4191: goto B4191;
      4197: goto B4197;
      4204: goto B4204;
      4207: goto B4207;
      4210: goto B4210;
      4213: goto B4213;
      4217: goto B4217;
      4233: goto B4233;
      4241: goto B4241;
      4247: goto B4247;
      4250: goto B4250;
      4252: goto B4252;
      4300: goto B4300;
      4318: goto B4318;
      4336: goto B4336;
      4364: goto B4364;
      4380: goto B4380;
      4394: goto B4394;
      4399: goto B4399;
      4408: goto B4408;
      4410: goto B4410;
      4413: goto B4413;
      4415: goto B4415;
    else D.Trap('invalid continuation') end;
  B4191:
    D.Reserve(3);
    v1 := D.Reserve(128);
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(4197); goto B4197 end;
  B4197:
    v1 := D.Pool()+248;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    PC := 4204;
    D.Enter(5,D.Frame^);
    Exit;
  B4204:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4415); goto B4415 end else begin D.Step(4207); goto B4207 end;
  B4207:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4210;
    D.Enter(12,D.Frame^);
    Exit;
  B4210:
    PC := 4213;
    D.Invoke(D.Target(8),4);
    Exit;
  B4213:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 15;
    begin D.Step(4217); goto B4217 end;
  B4217:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(4217); goto B4217 end else begin D.Step(4233); goto B4233 end;
  B4233:
    D.Words[D.Global(11)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 510;
    begin D.Step(4241); goto B4241 end;
  B4241:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (15);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4252); goto B4252 end else begin D.Step(4247); goto B4247 end;
  B4247:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4252); goto B4252 end else begin D.Step(4250); goto B4250 end;
  B4250:
    PC := 4252;
    D.Enter(40,D.Frame^);
    Exit;
  B4252:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>511) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Words[D.Global(13)];
    v7 := D.Words[D.Global(11)];
    v8 := LongInt(Int64(v7) + (1));
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v10) + (1));
    if (v11<0) or (v11>511) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v9,v11)];
    D.Bytes[D.ByteIndex(v6,v8)] := Byte(v12);
    v13 := D.Global(11);
    Inc(D.Words[D.Check(v13)],2);
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := LongInt(Int64(v15) + (1));
    if (v16<0) or (v16>511) then D.Trap('range');
    v17 := D.Bytes[D.ByteIndex(v14,v16)];
    v18 := SarLongInt(v17,7 and 31);
    v19 := D.Check(Int64(v18)+48);
    D.ResultWord(v19);
    PC := 4300;
    D.Invoke(D.Target(8),1);
    Exit;
  B4300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>511) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := SarLongInt(v4,4 and 31);
    v6 := v5 and (7);
    v7 := D.Check(Int64(v6)+48);
    D.ResultWord(v7);
    PC := 4318;
    D.Invoke(D.Target(8),1);
    Exit;
  B4318:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>511) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := SarLongInt(v4,1 and 31);
    v6 := v5 and (7);
    v7 := D.Check(Int64(v6)+48);
    D.ResultWord(v7);
    PC := 4336;
    D.Invoke(D.Target(8),1);
    Exit;
  B4336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>511) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := v4 and (1);
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>511) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v7,v8)];
    v10 := SarLongInt(v9,6 and 31);
    v11 := LongInt(Int64(v6) + (v10));
    v12 := D.Check(Int64(v11)+48);
    D.ResultWord(v12);
    PC := 4364;
    D.Invoke(D.Target(8),1);
    Exit;
  B4364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>511) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := SarLongInt(v3,3 and 31);
    v5 := v4 and (7);
    v6 := D.Check(Int64(v5)+48);
    D.ResultWord(v6);
    PC := 4380;
    D.Invoke(D.Target(8),1);
    Exit;
  B4380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>511) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := v3 and (7);
    v5 := D.Check(Int64(v4)+48);
    D.ResultWord(v5);
    PC := 4394;
    D.Invoke(D.Target(8),1);
    Exit;
  B4394:
    D.ResultWord(32);
    PC := 4399;
    D.Invoke(D.Target(8),1);
    Exit;
  B4399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4241); goto B4241 end else begin D.Step(4408); goto B4408 end;
  B4408:
    PC := 4410;
    D.Enter(40,D.Frame^);
    Exit;
  B4410:
    PC := 4413;
    D.Invoke(D.Target(8),4);
    Exit;
  B4413:
    begin D.Step(4197); goto B4197 end;
  B4415:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4416, B4425, B4427, B4456;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4416: goto B4416;
      4425: goto B4425;
      4427: goto B4427;
      4456: goto B4456;
    else D.Trap('invalid continuation') end;
  B4416:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(15),3);
    if v3=0 then begin D.Step(4427); goto B4427 end else begin D.Step(4425); goto B4425 end;
  B4425:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B4427:
    v1 := D.ExternalWord(D.Target(15),5);
    v2 := D.Pool()+252;
    v3 := D.Reserve(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.ExternalWord(D.Target(15),4);
    D.Words[D.Check(Int64(v4)+1)] := v6;
    D.Words[D.Check(Int64(v4)+2)] := 32;
    D.RestoreValues(v4);
    D.ResultWord(2);
    PC := 4456;
    D.Invoke(D.Target(8),13);
    Exit;
  B4456:
    D.Release(3);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B4460, B4480, B4484, B4486, B4487, B4496, B4497, B4506, B4508, B4514, B4522, B4524, B4543, B4557, B4562, B4567, B4570, B4582, B4585, B4594, B4596, B4600, B4605;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4460: goto B4460;
      4480: goto B4480;
      4484: goto B4484;
      4486: goto B4486;
      4487: goto B4487;
      4496: goto B4496;
      4497: goto B4497;
      4506: goto B4506;
      4508: goto B4508;
      4514: goto B4514;
      4522: goto B4522;
      4524: goto B4524;
      4543: goto B4543;
      4557: goto B4557;
      4562: goto B4562;
      4567: goto B4567;
      4570: goto B4570;
      4582: goto B4582;
      4585: goto B4585;
      4594: goto B4594;
      4596: goto B4596;
      4600: goto B4600;
      4605: goto B4605;
    else D.Trap('invalid continuation') end;
  B4460:
    D.SaveValues();
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+11);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4480;
    D.Invoke(D.Target(15),1);
    Exit;
  B4480:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4484;
    D.Enter(42,D.Frame^);
    Exit;
  B4484:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4487); goto B4487 end else begin D.Step(4486); goto B4486 end;
  B4486:
    D.ReturnFrame();
    Exit;
  B4487:
    v1 := D.ExternalWord(D.Target(9),3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4496;
    D.Invoke(D.Target(9),64);
    Exit;
  B4496:
    PC := 4497;
    D.Enter(7,D.Frame^);
    Exit;
  B4497:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 4506;
    D.Invoke(D.Target(9),65);
    Exit;
  B4506:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4596); goto B4596 end else begin D.Step(4508); goto B4508 end;
  B4508:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and not (2);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4497); goto B4497 end else begin D.Step(4514); goto B4514 end;
  B4514:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(0);
    PC := 4522;
    D.Invoke(D.Target(15),3);
    Exit;
  B4522:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4497); goto B4497 end else begin D.Step(4524); goto B4524 end;
  B4524:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 31;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(31);
    PC := 4543;
    D.Invoke(D.Target(15),6);
    Exit;
  B4543:
    D.Release(3);
    v1 := D.Pool()+257;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4557;
    D.Invoke(D.Target(8),12);
    Exit;
  B4557:
    D.Release(1);
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(4570); goto B4570 end else begin D.Step(4562); goto B4562 end;
  B4562:
    v1 := D.Pool()+259;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 4567;
    D.Enter(6,D.Frame^);
    Exit;
  B4567:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(4582); goto B4582 end;
  B4570:
    D.Words[D.Check(D.Frame^+13)] := 1;
    v1 := D.Pool()+260;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4582;
    D.Invoke(D.Target(8),12);
    Exit;
  B4582:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(4497); goto B4497 end else begin D.Step(4585); goto B4585 end;
  B4585:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 4594;
    D.Enter(37,D.Frame^);
    Exit;
  B4594:
    begin D.Step(4497); goto B4497 end;
  B4596:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4600;
    D.Invoke(D.Target(9),67);
    Exit;
  B4600:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 4605;
    D.Invoke(D.Target(15),7);
    Exit;
  B4605:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B4606, B4621, B4629, B4639, B4651, B4669, B4679, B4691, B4709, B4718;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4606: goto B4606;
      4621: goto B4621;
      4629: goto B4629;
      4639: goto B4639;
      4651: goto B4651;
      4669: goto B4669;
      4679: goto B4679;
      4691: goto B4691;
      4709: goto B4709;
      4718: goto B4718;
    else D.Trap('invalid continuation') end;
  B4606:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(9)] := 1;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4621;
    D.Invoke(D.Target(4),1);
    Exit;
  B4621:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (2));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4718); goto B4718 end else begin D.Step(4629); goto B4629 end;
  B4629:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 47);
    if v5=0 then begin D.Step(4669); goto B4669 end else begin D.Step(4639); goto B4639 end;
  B4639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 113);
    if v6=0 then begin D.Step(4669); goto B4669 end else begin D.Step(4651); goto B4651 end;
  B4651:
    D.Words[D.Global(9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,v6)] := Byte(32);
    begin D.Step(4669); goto B4669 end;
  B4669:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 47);
    if v5=0 then begin D.Step(4709); goto B4709 end else begin D.Step(4679); goto B4679 end;
  B4679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 97);
    if v6=0 then begin D.Step(4709); goto B4709 end else begin D.Step(4691); goto B4691 end;
  B4691:
    D.Words[D.Global(10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,v6)] := Byte(32);
    begin D.Step(4709); goto B4709 end;
  B4709:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4629); goto B4629 end else begin D.Step(4718); goto B4718 end;
  B4718:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B4719, B4734, B4747, B4758;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4719: goto B4719;
      4734: goto B4734;
      4747: goto B4747;
      4758: goto B4758;
    else D.Trap('invalid continuation') end;
  B4719:
    v1 := D.Pool()+261;
    v2 := D.Reserve(0);
    v3 := D.Pool()+287;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(100);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4734;
    D.Invoke(D.Target(8),12);
    Exit;
  B4734:
    D.Release(1);
    v1 := D.Pool()+298;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(250);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4747;
    D.Invoke(D.Target(8),12);
    Exit;
  B4747:
    v1 := D.Pool()+361;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(49);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4758;
    D.Invoke(D.Target(8),12);
    Exit;
  B4758:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B4759, B4767, B4776, B4785, B4788, B4789, B4798, B4801, B4802, B4811, B4819, B4824, B4825, B4834, B4842, B4847, B4848, B4857, B4865, B4874, B4884, B4885, B4894, B4903, B4911, B4920, B4921, B4930, B4932, B4933, B4942, B4944, B4945, B4954, B4955, B4958, B4959, B4966, B4967, B4969;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4759: goto B4759;
      4767: goto B4767;
      4776: goto B4776;
      4785: goto B4785;
      4788: goto B4788;
      4789: goto B4789;
      4798: goto B4798;
      4801: goto B4801;
      4802: goto B4802;
      4811: goto B4811;
      4819: goto B4819;
      4824: goto B4824;
      4825: goto B4825;
      4834: goto B4834;
      4842: goto B4842;
      4847: goto B4847;
      4848: goto B4848;
      4857: goto B4857;
      4865: goto B4865;
      4874: goto B4874;
      4884: goto B4884;
      4885: goto B4885;
      4894: goto B4894;
      4903: goto B4903;
      4911: goto B4911;
      4920: goto B4920;
      4921: goto B4921;
      4930: goto B4930;
      4932: goto B4932;
      4933: goto B4933;
      4942: goto B4942;
      4944: goto B4944;
      4945: goto B4945;
      4954: goto B4954;
      4955: goto B4955;
      4958: goto B4958;
      4959: goto B4959;
      4966: goto B4966;
      4967: goto B4967;
      4969: goto B4969;
    else D.Trap('invalid continuation') end;
  B4759:
    D.Reserve(1);
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4767;
    D.Enter(44,D.Frame^);
    Exit;
  B4767:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 4776;
    D.Enter(3,D.Frame^);
    Exit;
  B4776:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+374;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4789); goto B4789 end else begin D.Step(4785); goto B4785 end;
  B4785:
    D.ResultWord(0);
    PC := 4788;
    D.Enter(32,D.Frame^);
    Exit;
  B4788:
    D.ReturnFrame();
    Exit;
  B4789:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+375;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4802); goto B4802 end else begin D.Step(4798); goto B4798 end;
  B4798:
    D.ResultWord(1);
    PC := 4801;
    D.Enter(32,D.Frame^);
    Exit;
  B4801:
    D.ReturnFrame();
    Exit;
  B4802:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+377;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4825); goto B4825 end else begin D.Step(4811); goto B4811 end;
  B4811:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 4819;
    D.Enter(3,D.Frame^);
    Exit;
  B4819:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4824;
    D.Enter(27,D.Frame^);
    Exit;
  B4824:
    D.ReturnFrame();
    Exit;
  B4825:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+378;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4848); goto B4848 end else begin D.Step(4834); goto B4834 end;
  B4834:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 4842;
    D.Enter(3,D.Frame^);
    Exit;
  B4842:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 4847;
    D.Enter(35,D.Frame^);
    Exit;
  B4847:
    D.ReturnFrame();
    Exit;
  B4848:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+379;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4885); goto B4885 end else begin D.Step(4857); goto B4857 end;
  B4857:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 4865;
    D.Enter(3,D.Frame^);
    Exit;
  B4865:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 4874;
    D.Enter(3,D.Frame^);
    Exit;
  B4874:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(127);
    D.ResultWord(v3);
    PC := 4884;
    D.Enter(36,D.Frame^);
    Exit;
  B4884:
    D.ReturnFrame();
    Exit;
  B4885:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+380;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4921); goto B4921 end else begin D.Step(4894); goto B4894 end;
  B4894:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 4903;
    D.Enter(3,D.Frame^);
    Exit;
  B4903:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 4911;
    D.Enter(3,D.Frame^);
    Exit;
  B4911:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 4920;
    D.Enter(43,D.Frame^);
    Exit;
  B4920:
    D.ReturnFrame();
    Exit;
  B4921:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+381;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4933); goto B4933 end else begin D.Step(4930); goto B4930 end;
  B4930:
    PC := 4932;
    D.Enter(41,D.Frame^);
    Exit;
  B4932:
    D.ReturnFrame();
    Exit;
  B4933:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+383;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4945); goto B4945 end else begin D.Step(4942); goto B4942 end;
  B4942:
    PC := 4944;
    D.Enter(45,D.Frame^);
    Exit;
  B4944:
    D.ReturnFrame();
    Exit;
  B4945:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+385;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4959); goto B4959 end else begin D.Step(4954); goto B4954 end;
  B4954:
    PC := 4955;
    D.Enter(9,D.Frame^);
    Exit;
  B4955:
    D.Finished^ := True;
    Exit;
  B4958:
    D.ReturnFrame();
    Exit;
  B4959:
    v1 := D.Words[D.Global(17)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4967); goto B4967 end else begin D.Step(4966); goto B4966 end;
  B4966:
    D.ReturnFrame();
    Exit;
  B4967:
    D.ResultWord(0);
    PC := 4969;
    D.Enter(8,D.Frame^);
    Exit;
  B4969:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B4970, B4981, B4983, B4994;
  var v1, v2: LongInt;
  begin
    case PC of
      4970: goto B4970;
      4981: goto B4981;
      4983: goto B4983;
      4994: goto B4994;
    else D.Trap('invalid continuation') end;
  B4970:
    v1 := D.Pool()+386;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(178);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4981;
    D.Invoke(D.Target(8),12);
    Exit;
  B4981:
    PC := 4983;
    D.Enter(45,D.Frame^);
    Exit;
  B4983:
    v1 := D.Pool()+431;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(143);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4994;
    D.Invoke(D.Target(8),12);
    Exit;
  B4994:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B4995, B5009, B5011, B5018, B5029, B5038, B5040, B5048, B5049;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4995: goto B4995;
      5009: goto B5009;
      5011: goto B5011;
      5018: goto B5018;
      5029: goto B5029;
      5038: goto B5038;
      5040: goto B5040;
      5048: goto B5048;
      5049: goto B5049;
    else D.Trap('invalid continuation') end;
  B4995:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(45);
    D.ResultWord(100);
    PC := 5009;
    D.Invoke(D.Target(3),3);
    Exit;
  B5009:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(5018); goto B5018 end end else begin D.Step(5011); goto B5011 end;
  B5011:
    D.ResultWord(45);
    D.ResultWord(115);
    PC := 5018;
    D.Invoke(D.Target(3),3);
    Exit;
  B5018:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Pool()+467;
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 5029;
    D.Invoke(D.Target(4),3);
    Exit;
  B5029:
    v1 := D.Pool()+470;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 5038;
    D.Invoke(D.Target(3),4);
    Exit;
  B5038:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5048); goto B5048 end else begin D.Step(5040); goto B5040 end;
  B5040:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5048;
    D.Invoke(D.Target(4),3);
    Exit;
  B5048:
    PC := 5049;
    D.Enter(10,D.Frame^);
    Exit;
  B5049:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B5050, B5061, B5068, B5070, B5072, B5075, B5077, B5080, B5087, B5090, B5096, B5097, B5109, B5114, B5120, B5122, B5123, B5126, B5154, B5164, B5167, B5169;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      5050: goto B5050;
      5061: goto B5061;
      5068: goto B5068;
      5070: goto B5070;
      5072: goto B5072;
      5075: goto B5075;
      5077: goto B5077;
      5080: goto B5080;
      5087: goto B5087;
      5090: goto B5090;
      5096: goto B5096;
      5097: goto B5097;
      5109: goto B5109;
      5114: goto B5114;
      5120: goto B5120;
      5122: goto B5122;
      5123: goto B5123;
      5126: goto B5126;
      5154: goto B5154;
      5164: goto B5164;
      5167: goto B5167;
      5169: goto B5169;
    else D.Trap('invalid continuation') end;
  B5050:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    v1 := D.Global(2);
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 5061;
    D.Invoke(D.Target(11),3);
    Exit;
  B5061:
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 5068;
    D.Invoke(D.Target(3),3);
    Exit;
  B5068:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5075); goto B5075 end else begin D.Step(5070); goto B5070 end;
  B5070:
    PC := 5072;
    D.Enter(47,D.Frame^);
    Exit;
  B5072:
    D.Finished^ := True;
    Exit;
  B5075:
    PC := 5077;
    D.Enter(48,D.Frame^);
    Exit;
  B5077:
    PC := 5080;
    D.Invoke(D.Target(10),41);
    Exit;
  B5080:
    D.ResultWord(45);
    D.ResultWord(113);
    PC := 5087;
    D.Invoke(D.Target(3),3);
    Exit;
  B5087:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5097); goto B5097 end end else begin D.Step(5090); goto B5090 end;
  B5090:
    v1 := D.ExternalWord(D.Target(8),6);
    D.ResultWord(v1);
    PC := 5096;
    D.Invoke(D.Target(8),6);
    Exit;
  B5096:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(5097); goto B5097 end;
  B5097:
    v1 := D.Argument();
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Global(14)];
    v3 := D.Pool()+471;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Global(16)];
    D.ResultWord(v5);
    D.ResultWord(127);
    PC := 5109;
    D.Enter(1,D.Frame^);
    Exit;
  B5109:
    v1 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 5114;
    D.Enter(2,D.Frame^);
    Exit;
  B5114:
    v1 := D.Words[D.Global(16)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(5126); goto B5126 end else begin D.Step(5120); goto B5120 end;
  B5120:
    PC := 5122;
    D.Enter(46,D.Frame^);
    Exit;
  B5122:
    PC := 5123;
    D.Enter(9,D.Frame^);
    Exit;
  B5123:
    D.Finished^ := True;
    Exit;
  B5126:
    v1 := D.Words[D.Global(16)];
    v2 := D.Pool()+472;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(17)];
    v5 := D.Pool()+473;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Pool()+474;
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Pool()+475;
    v11 := D.Words[D.Global(14)];
    D.ResultWord(v10);
    D.ResultWord(4);
    D.ResultWord(v11);
    D.ResultWord(127);
    PC := 5154;
    D.Enter(4,D.Frame^);
    Exit;
  B5154:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 5164;
    D.Invoke(D.Target(4),3);
    Exit;
  B5164:
    PC := 5167;
    D.Invoke(D.Target(8),4);
    Exit;
  B5167:
    PC := 5169;
    D.Enter(46,D.Frame^);
    Exit;
  B5169:
    begin D.Step(5126); goto B5126 end;
  end;
begin
  case PC of
    196..247: Routine1;
    248..281: Routine2;
    282..359: Routine3;
    360..441: Routine4;
    442..468: Routine5;
    471..514: Routine6;
    521..556: Routine7;
    557..754: Routine8;
    755..776: Routine9;
    777..947: Routine10;
    948..975: Routine11;
    978..1000: Routine12;
    1001..1023: Routine13;
    1024..1024: Routine14;
    1038..1045: Routine15;
    1054..1062: Routine16;
    1071..1071: Routine17;
    1095..1114: Routine18;
    1115..1146: Routine19;
    1147..1213: Routine20;
    1216..1246: Routine21;
    1249..1287: Routine22;
    1288..1392: Routine23;
    1397..1451: Routine24;
    1452..1566: Routine25;
    1573..1788: Routine26;
    1791..1826: Routine28;
    1827..1844: Routine29;
    1845..2289: Routine27;
    2290..2395: Routine30;
    2397..2524: Routine31;
    2525..2798: Routine32;
    2801..2906: Routine33;
    2908..3083: Routine34;
    3084..3145: Routine35;
    3146..3388: Routine36;
    3389..3551: Routine38;
    3553..3727: Routine39;
    3728..4133: Routine37;
    4134..4188: Routine40;
    4191..4415: Routine41;
    4416..4456: Routine42;
    4460..4605: Routine43;
    4606..4718: Routine44;
    4719..4758: Routine45;
    4759..4969: Routine46;
    4970..4994: Routine47;
    4995..5049: Routine48;
    5050..5169: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

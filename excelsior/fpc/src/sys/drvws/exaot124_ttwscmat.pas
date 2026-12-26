unit ExAot124_TTwsCMat;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drvws/TTwsCMat.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init124(var Image: TCodeModule);
procedure Run124(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init124(var Image: TCodeModule);
  const DataBytes: array[0..1515] of Byte = (
    84,84,119,115,67,77,97,116,0,0,0,0,170,146,143,0,147,149,132,0,144,145,169,0,246,1,0,0,7,2,0,0,
    10,2,0,0,114,3,0,0,114,3,0,0,114,3,0,0,114,3,0,0,114,3,0,0,25,2,0,0,81,3,0,0,
    110,3,0,0,107,3,0,0,114,3,0,0,114,3,0,0,114,3,0,0,114,3,0,0,114,3,0,0,44,2,0,0,
    58,2,0,0,86,2,0,0,72,2,0,0,100,2,0,0,108,2,0,0,123,2,0,0,129,2,0,0,135,2,0,0,
    119,2,0,0,141,2,0,0,148,2,0,0,163,2,0,0,174,2,0,0,180,2,0,0,186,2,0,0,192,2,0,0,
    198,2,0,0,204,2,0,0,210,2,0,0,250,2,0,0,35,3,0,0,104,3,0,0,250,2,0,0,114,3,0,0,
    58,3,0,0,75,3,0,0,78,3,0,0,191,3,0,0,242,3,0,0,242,3,0,0,154,3,0,0,178,3,0,0,
    242,3,0,0,174,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,1,0,7,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    4,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,5,
    0,0,0,0,0,0,6,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,49,0,52,55,0,0,0,48,46,50,53,54,56,0,0,0,0,51,0,0,57,0,0,0,152,0,148,
    146,144,145,0,0,153,151,149,147,9,96,0,0,0,0,0,0,113,49,0,0,0,122,115,97,119,50,0,0,99,120,100,
    101,52,51,0,0,32,118,102,116,114,53,0,0,110,98,104,103,121,54,0,0,0,109,106,117,55,56,0,0,44,107,105,
    111,48,57,0,0,46,47,108,59,112,45,0,0,0,39,0,91,61,0,0,0,0,13,93,0,92,0,0,0,0,0,0,
    0,0,8,0,0,135,0,131,134,0,0,0,137,136,129,159,130,128,27,0,0,43,133,45,42,132,0,0,0,0,0,150,
    10,0,0,0,0,152,0,158,156,154,155,0,0,153,151,149,157,138,126,0,0,0,0,0,0,81,33,0,0,0,90,83,
    65,87,64,0,0,67,88,68,69,36,35,0,0,32,86,70,84,82,37,0,0,78,66,72,71,89,94,0,0,0,77,74,
    85,38,42,0,0,60,75,73,79,41,40,0,0,62,63,76,58,80,95,0,0,0,34,0,123,43,0,0,0,0,13,125,
    0,124,0,0,0,0,0,0,0,0,8,0,0,49,0,52,55,0,0,0,48,46,50,53,54,56,27,0,0,43,51,45,
    42,57,0,0,0,0,0,150,10,0,0,0,0,152,0,148,146,144,145,0,0,153,151,149,147,9,96,0,0,0,0,0,
    0,202,49,0,0,0,209,217,198,195,50,0,0,211,222,215,213,52,51,0,0,32,205,193,197,203,53,0,0,212,201,210,
    208,206,54,0,0,0,216,207,199,55,56,0,0,194,204,219,221,48,57,0,0,192,47,196,214,218,45,0,0,0,220,0,
    200,61,0,0,0,0,13,93,0,223,0,0,0,0,0,0,0,0,8,0,0,135,0,131,134,0,0,0,137,136,129,159,
    130,128,27,0,0,43,133,45,42,132,0,0,0,0,0,150,10,0,0,0,0,152,0,158,156,154,155,0,0,153,151,149,
    157,138,126,0,0,0,0,0,0,234,33,0,0,0,241,249,230,227,64,0,0,243,254,247,245,36,35,0,0,32,237,225,
    229,235,37,0,0,244,233,242,240,238,94,0,0,0,248,239,231,38,42,0,0,226,236,251,253,41,40,0,0,224,63,228,
    246,250,95,0,0,0,252,0,232,43,0,0,0,0,13,125,0,255,0,0,0,0,0,0,0,0,8,0,0,49,0,52,
    55,0,0,0,48,46,50,53,54,56,27,0,0,43,51,45,42,57,0,0,0,0,0,150,10,0,0,0,221,4,0,0,
    207,4,0,0,236,4,0,0,199,4,0,0,194,4,0,0,186,4,0,0,13,6,0,0,34,6,0,0,34,6,0,0,
    34,6,0,0,34,6,0,0,34,6,0,0,34,6,0,0,34,6,0,0,34,6,0,0,34,6,0,0,34,6,0,0,
    34,6,0,0,34,6,0,0,34,6,0,0,17,6,0,0,34,6,0,0,22,6,0,0,34,6,0,0,29,6,0,0,
    73,7,0,0,69,7,0,0,88,7,0,0,130,7,0,0,117,7,0,0,140,7,0,0,189,7,0,0,189,7,0,0,
    102,7,0,0,186,7,0,0,155,7,0,0,170,7,0,0,2,8,0,0,254,7,0,0,254,7,0,0,254,7,0,0,
    254,7,0,0,254,7,0,0,254,7,0,0,219,7,0,0,240,7,0,0,107,101,121,48,0,0,0,0,116,116,121,48,
    0,0,0,0,0,0,0,0,0,0,0,0,83,89,83,76,79,71,48,0,32,0,0,0,210,8,0,0,140,0,0,0,
    108,0,0,0,190,1,0,0,248,0,0,0,27,1,0,0,3,1,0,0,117,1,0,0,119,3,0,0,247,3,0,0,
    249,3,0,0,4,4,0,0,13,4,0,0,135,4,0,0,145,4,0,0,245,4,0,0,5,5,0,0,60,5,0,0,
    92,6,0,0,111,6,0,0,15,7,0,0,137,6,0,0,184,6,0,0,152,6,0,0,191,7,0,0,3,8,0,0,
    18,8,0,0,7,0,0,0,4,0,0,0,5,0,0,0,2,0,0,0,4,0,0,0,2,0,0,0,3,0,0,0,
    15,0,0,0,2,0,0,0,25,0,0,0);

  begin with Image do begin
    Name := 'TTwsCMat'; Path := Name+'.pas';
    Pool := 342; Procs := 27; Code := Procs;
    Multi := 5; Extra := 48;
    Globals := 29; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 34;
    Imports[1].Target := 122;
    Imports[2].Target := 118;
    Imports[3].Target := 46;
    Imports[4].Target := 58;
    Imports[5].Target := 50;
    Imports[6].Target := 60;
    Imports[7].Target := 0;
    Imports[8].Target := 57;
    Imports[9].Target := 35;
    Imports[10].Target := 56;
  end end;

procedure Run124(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B108, B134;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      108: goto B108;
      134: goto B134;
    else D.Trap('invalid continuation') end;
  B108:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,0)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (1<0) or (1>v7) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v9) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v8,1)];
    D.Bytes[D.ByteIndex(v6,1)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    if (2<0) or (2>v12) then D.Trap('range');
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    D.ResultWord(2);
    D.ResultWord(v13);
    begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v1) then D.Trap('range');
    v2 := D.Argument();
    v3 := D.Bytes[D.ByteIndex(v2,2)];
    v4 := D.Argument();
    v5 := D.Argument();
    D.Bytes[D.ByteIndex(v5,v4)] := Byte(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B140, B148, B153, B171, B191, B207, B221, B225;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      140: goto B140;
      148: goto B148;
      153: goto B153;
      171: goto B171;
      191: goto B191;
      207: goto B207;
      221: goto B221;
      225: goto B225;
    else D.Trap('invalid continuation') end;
  B140:
    D.Reserve(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 148;
    D.Invoke(D.Target(2),5);
    Exit;
  B148:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 153;
    D.Invoke(D.Target(9),1);
    Exit;
  B153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 481;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 148;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Pool()+3;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 171;
    D.Enter(2,D.Frame^);
    Exit;
  B171:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(9),10);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+3)] := 131;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (5));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Pool()+4;
    D.ResultWord(v6);
    D.ResultWord(2);
    D.ResultWord(v7);
    D.ResultWord(2);
    PC := 191;
    D.Enter(2,D.Frame^);
    Exit;
  B191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(9),11);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Pool()+5;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 207;
    D.Enter(2,D.Frame^);
    Exit;
  B207:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(9),9);
    D.Words[D.Check(Int64(v1)+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.ExternalWord(D.Target(9),8);
    D.Words[D.Check(Int64(v3)+10)] := v4;
    D.ResultWord(0);
    PC := 221;
    D.Invoke(D.Target(9),5);
    Exit;
  B221:
    D.ResultWord(0);
    PC := 225;
    D.Invoke(D.Target(9),4);
    Exit;
  B225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+11)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(9),9);
    D.Words[D.Check(Int64(v2)+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+12)] := 1;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+14)] := 1;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+16)] := 1;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+17)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B248, B255, B257;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      248: goto B248;
      255: goto B255;
      257: goto B257;
    else D.Trap('invalid continuation') end;
  B248:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    begin D.Step(255); goto B255 end;
  B255:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 257;
    D.Enter(3,D.Frame^);
    Exit;
  B257:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B259, B269, B280, B282;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      259: goto B259;
      269: goto B269;
      280: goto B280;
      282: goto B282;
    else D.Trap('invalid continuation') end;
  B259:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(282); goto B282 end else begin D.Step(269); goto B269 end;
  B269:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 280;
    D.Enter(4,v5);
    Exit;
  B280:
    D.Release(1);
    begin D.Step(282); goto B282 end;
  B282:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B283, B297, B304, B311, B320, B329, B337, B345, B353, B362, B371;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      283: goto B283;
      297: goto B297;
      304: goto B304;
      311: goto B311;
      320: goto B320;
      329: goto B329;
      337: goto B337;
      345: goto B345;
      353: goto B353;
      362: goto B362;
      371: goto B371;
    else D.Trap('invalid continuation') end;
  B283:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+22)];
    D.ResultWord(37);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 297;
    D.Enter(6,D.Frame^);
    Exit;
  B297:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.ResultWord(42);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 304;
    D.Enter(6,D.Frame^);
    Exit;
  B304:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.ResultWord(44);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 311;
    D.Enter(6,D.Frame^);
    Exit;
  B311:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 320;
    D.Enter(6,D.Frame^);
    Exit;
  B320:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+24)];
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 329;
    D.Enter(6,D.Frame^);
    Exit;
  B329:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 337;
    D.Enter(6,D.Frame^);
    Exit;
  B337:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 345;
    D.Enter(6,D.Frame^);
    Exit;
  B345:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+21)];
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 353;
    D.Enter(6,D.Frame^);
    Exit;
  B353:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    D.ResultWord(39);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 362;
    D.Enter(6,D.Frame^);
    Exit;
  B362:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+23)];
    D.ResultWord(41);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 371;
    D.Enter(6,D.Frame^);
    Exit;
  B371:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B373, B389, B391, B402, B418, B426, B428, B436, B444;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      373: goto B373;
      389: goto B389;
      391: goto B391;
      402: goto B402;
      418: goto B418;
      426: goto B426;
      428: goto B428;
      436: goto B436;
      444: goto B444;
    else D.Trap('invalid continuation') end;
  B373:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 80;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(80 >= v4);
    if v5=0 then begin D.Step(391); goto B391 end else begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(391); goto B391 end;
  B391:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(418); goto B418 end else begin D.Step(402); goto B402 end;
  B402:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(402); goto B402 end else begin D.Step(418); goto B418 end;
  B418:
    D.Words[D.Check(D.Frame^+6)] := 80;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(80 >= v1);
    if v2=0 then begin D.Step(428); goto B428 end else begin D.Step(426); goto B426 end;
  B426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(428); goto B428 end;
  B428:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 436;
    D.Invoke(D.Target(9),6);
    Exit;
  B436:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(418); goto B418 end else begin D.Step(444); goto B444 end;
  B444:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B446, B470, B476, B483, B489, B499, B502, B507, B510, B516, B519, B520, B522, B527, B530, B536, B537, B542, B549, B556, B567, B570, B581, B584, B595, B598, B609, B612, B617, B620, B629, B631, B634, B635, B639, B641, B645, B647, B651, B653, B658, B660, B669, B673, B675, B680, B684, B686, B690, B692, B696, B698, B702, B704, B708, B710, B714, B716, B720, B722, B727, B731, B733, B740, B742, B745, B750, B756, B762, B767, B771, B773, B780, B782, B786, B791, B797, B803, B808, B812, B814, B826, B832, B834, B838, B843, B846, B849, B854, B858, B860, B872, B875, B878, B881, B882;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      446: goto B446;
      470: goto B470;
      476: goto B476;
      483: goto B483;
      489: goto B489;
      499: goto B499;
      502: goto B502;
      507: goto B507;
      510: goto B510;
      516: goto B516;
      519: goto B519;
      520: goto B520;
      522: goto B522;
      527: goto B527;
      530: goto B530;
      536: goto B536;
      537: goto B537;
      542: goto B542;
      549: goto B549;
      556: goto B556;
      567: goto B567;
      570: goto B570;
      581: goto B581;
      584: goto B584;
      595: goto B595;
      598: goto B598;
      609: goto B609;
      612: goto B612;
      617: goto B617;
      620: goto B620;
      629: goto B629;
      631: goto B631;
      634: goto B634;
      635: goto B635;
      639: goto B639;
      641: goto B641;
      645: goto B645;
      647: goto B647;
      651: goto B651;
      653: goto B653;
      658: goto B658;
      660: goto B660;
      669: goto B669;
      673: goto B673;
      675: goto B675;
      680: goto B680;
      684: goto B684;
      686: goto B686;
      690: goto B690;
      692: goto B692;
      696: goto B696;
      698: goto B698;
      702: goto B702;
      704: goto B704;
      708: goto B708;
      710: goto B710;
      714: goto B714;
      716: goto B716;
      720: goto B720;
      722: goto B722;
      727: goto B727;
      731: goto B731;
      733: goto B733;
      740: goto B740;
      742: goto B742;
      745: goto B745;
      750: goto B750;
      756: goto B756;
      762: goto B762;
      767: goto B767;
      771: goto B771;
      773: goto B773;
      780: goto B780;
      782: goto B782;
      786: goto B786;
      791: goto B791;
      797: goto B797;
      803: goto B803;
      808: goto B808;
      812: goto B812;
      814: goto B814;
      826: goto B826;
      832: goto B832;
      834: goto B834;
      838: goto B838;
      843: goto B843;
      846: goto B846;
      849: goto B849;
      854: goto B854;
      858: goto B858;
      860: goto B860;
      872: goto B872;
      875: goto B875;
      878: goto B878;
      881: goto B881;
      882: goto B882;
    else D.Trap('invalid continuation') end;
  B446:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+6;
    D.Words[D.Check(D.Frame^+14)] := v4;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(476); goto B476 end else begin D.Step(470); goto B470 end;
  B470:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(476); goto B476 end;
  B476:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(489); goto B489 end else begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(489); goto B489 end;
  B489:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((v2>=0) and (v2<=44));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(881); goto B881 end else begin D.Step(499); goto B499 end;
  B499:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B502:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(510); goto B510 end else begin D.Step(507); goto B507 end;
  B507:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B510:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+0)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B519:
    PC := 520;
    D.Enter(1,D.Frame^);
    Exit;
  B520:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B522:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(530); goto B530 end else begin D.Step(527); goto B527 end;
  B527:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B530:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.ResultWord(v1);
    PC := 536;
    D.Enter(5,D.Frame^);
    Exit;
  B536:
    D.ReturnFrame();
    Exit;
  B537:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(549); goto B549 end else begin D.Step(542); goto B542 end;
  B542:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+19)] := 0;
    begin PC := 885; Exit end;
  B549:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+19)] := 1;
    begin PC := 885; Exit end;
  B556:
    v1 := D.ExternalWord(D.Target(9),6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.ExternalWord(D.Target(9),7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 567;
    D.Invoke(D.Target(9),3);
    Exit;
  B567:
    begin PC := 885; Exit end;
  B570:
    v1 := D.ExternalWord(D.Target(9),6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.ExternalWord(D.Target(9),7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 581;
    D.Invoke(D.Target(9),3);
    Exit;
  B581:
    begin PC := 885; Exit end;
  B584:
    v1 := D.ExternalWord(D.Target(9),6);
    v2 := D.ExternalWord(D.Target(9),7);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 595;
    D.Invoke(D.Target(9),3);
    Exit;
  B595:
    begin PC := 885; Exit end;
  B598:
    v1 := D.ExternalWord(D.Target(9),6);
    v2 := D.ExternalWord(D.Target(9),7);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) - (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 609;
    D.Invoke(D.Target(9),3);
    Exit;
  B609:
    begin PC := 885; Exit end;
  B612:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 617;
    D.Invoke(D.Target(9),3);
    Exit;
  B617:
    begin PC := 885; Exit end;
  B620:
    v1 := D.ExternalWord(D.Target(9),10);
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 629;
    D.Invoke(D.Target(9),3);
    Exit;
  B629:
    begin PC := 885; Exit end;
  B631:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 634;
    D.Enter(7,D.Frame^);
    Exit;
  B634:
    D.ReturnFrame();
    Exit;
  B635:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 639;
    D.Invoke(D.Target(9),11);
    Exit;
  B639:
    begin PC := 885; Exit end;
  B641:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 645;
    D.Invoke(D.Target(9),9);
    Exit;
  B645:
    begin PC := 885; Exit end;
  B647:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 651;
    D.Invoke(D.Target(9),10);
    Exit;
  B651:
    begin PC := 885; Exit end;
  B653:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 658;
    D.Invoke(D.Target(9),3);
    Exit;
  B658:
    begin PC := 885; Exit end;
  B660:
    v1 := D.ExternalWord(D.Target(9),10);
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 669;
    D.Invoke(D.Target(9),3);
    Exit;
  B669:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 673;
    D.Invoke(D.Target(9),7);
    Exit;
  B673:
    begin PC := 885; Exit end;
  B675:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 680;
    D.Invoke(D.Target(9),3);
    Exit;
  B680:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 684;
    D.Invoke(D.Target(9),8);
    Exit;
  B684:
    begin PC := 885; Exit end;
  B686:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 690;
    D.Invoke(D.Target(9),7);
    Exit;
  B690:
    begin PC := 885; Exit end;
  B692:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 696;
    D.Invoke(D.Target(9),8);
    Exit;
  B696:
    begin PC := 885; Exit end;
  B698:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 702;
    D.Invoke(D.Target(9),15);
    Exit;
  B702:
    begin PC := 885; Exit end;
  B704:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 708;
    D.Invoke(D.Target(9),14);
    Exit;
  B708:
    begin PC := 885; Exit end;
  B710:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 714;
    D.Invoke(D.Target(9),13);
    Exit;
  B714:
    begin PC := 885; Exit end;
  B716:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 720;
    D.Invoke(D.Target(9),12);
    Exit;
  B720:
    begin PC := 885; Exit end;
  B722:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(731); goto B731 end else begin D.Step(727); goto B727 end;
  B727:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(733); goto B733 end;
  B731:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(742); goto B742 end else begin D.Step(740); goto B740 end;
  B740:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B742:
    PC := 745;
    D.Invoke(D.Target(9),2);
    Exit;
  B745:
    v1 := D.ExternalWord(D.Target(9),5);
    if v1=0 then begin D.Step(756); goto B756 end else begin D.Step(750); goto B750 end;
  B750:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+16)] := 1;
    begin PC := 885; Exit end;
  B756:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+16)] := 0;
    begin PC := 885; Exit end;
  B762:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(771); goto B771 end else begin D.Step(767); goto B767 end;
  B767:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(773); goto B773 end;
  B771:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(782); goto B782 end else begin D.Step(780); goto B780 end;
  B780:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B782:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 786;
    D.Invoke(D.Target(9),5);
    Exit;
  B786:
    v1 := D.ExternalWord(D.Target(9),12);
    if v1=0 then begin D.Step(797); goto B797 end else begin D.Step(791); goto B791 end;
  B791:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+22)] := 1;
    begin PC := 885; Exit end;
  B797:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+22)] := 0;
    begin PC := 885; Exit end;
  B803:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(812); goto B812 end else begin D.Step(808); goto B808 end;
  B808:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(814); goto B814 end;
  B812:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(814); goto B814 end;
  B814:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    D.Words[D.ExternalAddress(D.Target(9),3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+24)] := v4;
    begin PC := 885; Exit end;
  B826:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(834); goto B834 end else begin D.Step(832); goto B832 end;
  B832:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B834:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 838;
    D.Invoke(D.Target(9),4);
    Exit;
  B838:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    begin PC := 885; Exit end;
  B843:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B846:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B849:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(858); goto B858 end else begin D.Step(854); goto B854 end;
  B854:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(860); goto B860 end;
  B858:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(860); goto B860 end;
  B860:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    D.Words[D.ExternalAddress(D.Target(9),2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+17)] := v4;
    begin PC := 885; Exit end;
  B872:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B875:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B878:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B881:
    v1 := D.Argument();
    begin D.Step(882); goto B882 end;
  B882:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3_1;
  label B885;
  begin
    case PC of
      885: goto B885;
    else D.Trap('invalid continuation') end;
  B885:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B887, B919, B922, B939, B942, B945, B946, B959, B962, B970, B972, B977, B997, B1004, B1009, B1010;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      887: goto B887;
      919: goto B919;
      922: goto B922;
      939: goto B939;
      942: goto B942;
      945: goto B945;
      946: goto B946;
      959: goto B959;
      962: goto B962;
      970: goto B970;
      972: goto B972;
      977: goto B977;
      997: goto B997;
      1004: goto B1004;
      1009: goto B1009;
      1010: goto B1010;
    else D.Trap('invalid continuation') end;
  B887:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+51;
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := v7 and (255);
    v9 := LongInt(Int64(v8) - (4));
    v10 := Ord((v9>=0) and (v9<=6));
    D.ResultWord(v9);
    if v10=0 then begin D.Step(1009); goto B1009 end else begin D.Step(919); goto B919 end;
  B919:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B922:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := SarLongInt(v8,8 and 31);
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 939;
    D.Enter(3,D.Frame^);
    Exit;
  B939:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B942:
    PC := 945;
    D.Invoke(D.Target(9),16);
    Exit;
  B945:
    D.ReturnFrame();
    Exit;
  B946:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    D.ReturnFrame();
    Exit;
  B959:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(972); goto B972 end else begin D.Step(962); goto B962 end;
  B962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := -(1);
    v3 := D.Words[D.Global(7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 970;
    D.Invoke(D.Target(4),16);
    Exit;
  B970:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    begin D.Step(972); goto B972 end;
  B972:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1004); goto B1004 end else begin D.Step(977); goto B977 end;
  B977:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 997;
    D.Invoke(D.Target(9),6);
    Exit;
  B997:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    Inc(D.Words[D.Check(v2)],v4);
    D.ReturnFrame();
    Exit;
  B1004:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    D.ReturnFrame();
    Exit;
  B1009:
    v1 := D.Argument();
    begin D.Step(1010); goto B1010 end;
  B1010:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1015;
  var v1: LongInt;
  begin
    case PC of
      1015: goto B1015;
    else D.Trap('invalid continuation') end;
  B1015:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1017, B1022, B1027;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1017: goto B1017;
      1022: goto B1022;
      1027: goto B1027;
    else D.Trap('invalid continuation') end;
  B1017:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=0 then begin D.Step(1027); goto B1027 end else begin D.Step(1022); goto B1022 end;
  B1022:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 1027;
    D.IndirectCall();
    Exit;
  B1027:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1028;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1028: goto B1028;
    else D.Trap('invalid continuation') end;
  B1028:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(10)] := v4;
    D.Words[D.Global(9)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1037, B1041, B1048, B1054, B1055, B1062, B1068, B1069, B1074, B1080, B1081, B1086, B1092, B1093, B1099, B1100, B1107, B1113, B1114, B1121, B1127, B1128, B1133, B1139, B1140, B1145, B1151, B1152, B1158;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1037: goto B1037;
      1041: goto B1041;
      1048: goto B1048;
      1054: goto B1054;
      1055: goto B1055;
      1062: goto B1062;
      1068: goto B1068;
      1069: goto B1069;
      1074: goto B1074;
      1080: goto B1080;
      1081: goto B1081;
      1086: goto B1086;
      1092: goto B1092;
      1093: goto B1093;
      1099: goto B1099;
      1100: goto B1100;
      1107: goto B1107;
      1113: goto B1113;
      1114: goto B1114;
      1121: goto B1121;
      1127: goto B1127;
      1128: goto B1128;
      1133: goto B1133;
      1139: goto B1139;
      1140: goto B1140;
      1145: goto B1145;
      1151: goto B1151;
      1152: goto B1152;
      1158: goto B1158;
    else D.Trap('invalid continuation') end;
  B1037:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(1100); goto B1100 end else begin D.Step(1041); goto B1041 end;
  B1041:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (14);
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(1055); goto B1055 end else begin D.Step(1048); goto B1048 end;
  B1048:
    v1 := D.Pool()+185;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1054;
    D.Enter(11,D.Frame^);
    Exit;
  B1054:
    D.ReturnFrame();
    Exit;
  B1055:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (14);
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(1069); goto B1069 end else begin D.Step(1062); goto B1062 end;
  B1062:
    v1 := D.Pool()+185;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1068;
    D.Enter(11,D.Frame^);
    Exit;
  B1068:
    D.ReturnFrame();
    Exit;
  B1069:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(1081); goto B1081 end else begin D.Step(1074); goto B1074 end;
  B1074:
    v1 := D.Pool()+151;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1080;
    D.Enter(11,D.Frame^);
    Exit;
  B1080:
    D.ReturnFrame();
    Exit;
  B1081:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (6);
    if v2=0 then begin D.Step(1093); goto B1093 end else begin D.Step(1086); goto B1086 end;
  B1086:
    v1 := D.Pool()+253;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1092;
    D.Enter(11,D.Frame^);
    Exit;
  B1092:
    D.ReturnFrame();
    Exit;
  B1093:
    v1 := D.Pool()+219;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1099;
    D.Enter(11,D.Frame^);
    Exit;
  B1099:
    D.ReturnFrame();
    Exit;
  B1100:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (14);
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(1114); goto B1114 end else begin D.Step(1107); goto B1107 end;
  B1107:
    v1 := D.Pool()+253;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1113;
    D.Enter(11,D.Frame^);
    Exit;
  B1113:
    D.ReturnFrame();
    Exit;
  B1114:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (14);
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(1128); goto B1128 end else begin D.Step(1121); goto B1121 end;
  B1121:
    v1 := D.Pool()+253;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1127;
    D.Enter(11,D.Frame^);
    Exit;
  B1127:
    D.ReturnFrame();
    Exit;
  B1128:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(1140); goto B1140 end else begin D.Step(1133); goto B1133 end;
  B1133:
    v1 := D.Pool()+219;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1139;
    D.Enter(11,D.Frame^);
    Exit;
  B1139:
    D.ReturnFrame();
    Exit;
  B1140:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (6);
    if v2=0 then begin D.Step(1152); goto B1152 end else begin D.Step(1145); goto B1145 end;
  B1145:
    v1 := D.Pool()+185;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1151;
    D.Enter(11,D.Frame^);
    Exit;
  B1151:
    D.ReturnFrame();
    Exit;
  B1152:
    v1 := D.Pool()+151;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1158;
    D.Enter(11,D.Frame^);
    Exit;
  B1158:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1159, B1162, B1166, B1168;
  var v1: LongInt;
  begin
    case PC of
      1159: goto B1159;
      1162: goto B1162;
      1166: goto B1166;
      1168: goto B1168;
    else D.Trap('invalid continuation') end;
  B1159:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(1168); goto B1168 end else begin D.Step(1162); goto B1162 end;
  B1162:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 1166;
    D.Invoke(D.Target(4),12);
    Exit;
  B1166:
    D.Words[D.Global(6)] := 0;
    begin D.Step(1168); goto B1168 end;
  B1168:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1169, B1191, B1194, B1196, B1197, B1207, B1210, B1213, B1214, B1215, B1218, B1223, B1231, B1236, B1243, B1245, B1250, B1257, B1259, B1260, B1268;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1169: goto B1169;
      1191: goto B1191;
      1194: goto B1194;
      1196: goto B1196;
      1197: goto B1197;
      1207: goto B1207;
      1210: goto B1210;
      1213: goto B1213;
      1214: goto B1214;
      1215: goto B1215;
      1218: goto B1218;
      1223: goto B1223;
      1231: goto B1231;
      1236: goto B1236;
      1243: goto B1243;
      1245: goto B1245;
      1250: goto B1250;
      1257: goto B1257;
      1259: goto B1259;
      1260: goto B1260;
      1268: goto B1268;
    else D.Trap('invalid continuation') end;
  B1169:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+287;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Pool()+58;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>240) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 >= 32);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1194); goto B1194 end end else begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    D.ResultWord(v3);
    begin D.Step(1194); goto B1194 end;
  B1194:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1196); goto B1196 end;
  B1196:
    D.ReturnFrame();
    Exit;
  B1197:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1259); goto B1259 end else begin D.Step(1207); goto B1207 end;
  B1207:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1210:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(1215); goto B1215 end else begin D.Step(1213); goto B1213 end;
  B1213:
    PC := 1214;
    D.Enter(13,D.Frame^);
    Exit;
  B1214:
    D.ReturnFrame();
    Exit;
  B1215:
    D.Words[D.Global(6)] := 1;
    D.ReturnFrame();
    Exit;
  B1218:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    D.Words[D.Global(11)] := v2;
    begin D.Step(1260); goto B1260 end;
  B1223:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := LongInt(Int64(1) - (v3));
    D.Words[D.Check(Int64(v1)+9)] := v4;
    begin D.Step(1260); goto B1260 end;
  B1231:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (2);
    if v2=0 then begin D.Step(1260); goto B1260 end else begin D.Step(1236); goto B1236 end;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    D.ResultWord(14);
    PC := 1243;
    D.Invoke(D.Target(10),9);
    Exit;
  B1243:
    begin D.Step(1260); goto B1260 end;
  B1245:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(1260); goto B1260 end else begin D.Step(1250); goto B1250 end;
  B1250:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    D.ResultWord(15);
    PC := 1257;
    D.Invoke(D.Target(10),9);
    Exit;
  B1257:
    begin D.Step(1260); goto B1260 end;
  B1259:
    v1 := D.Argument();
    begin D.Step(1260); goto B1260 end;
  B1260:
    v1 := D.Global(8);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    PC := 1268;
    D.Enter(12,D.Frame^);
    Exit;
  B1268:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1269, B1283, B1284;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1269: goto B1269;
      1283: goto B1283;
      1284: goto B1284;
    else D.Trap('invalid continuation') end;
  B1269:
    D.Words[D.Global(8)] := 0;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Pool()+151;
    D.ResultWord(v3);
    D.ResultWord(132);
    PC := 1283;
    D.Enter(11,D.Frame^);
    Exit;
  B1283:
    PC := 1284;
    D.Enter(13,D.Frame^);
    Exit;
  B1284:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1285, B1294, B1295, B1296, B1304, B1305, B1318, B1324, B1328, B1330, B1331, B1339;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1285: goto B1285;
      1294: goto B1294;
      1295: goto B1295;
      1296: goto B1296;
      1304: goto B1304;
      1305: goto B1305;
      1318: goto B1318;
      1324: goto B1324;
      1328: goto B1328;
      1330: goto B1330;
      1331: goto B1331;
      1339: goto B1339;
    else D.Trap('invalid continuation') end;
  B1285:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and not (255);
    if v3=0 then begin D.Step(1296); goto B1296 end else begin D.Step(1294); goto B1294 end;
  B1294:
    PC := 1295;
    D.Enter(15,D.Frame^);
    Exit;
  B1295:
    D.ReturnFrame();
    Exit;
  B1296:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 > 240);
    if v2=0 then begin D.Step(1305); goto B1305 end else begin D.Step(1304); goto B1304 end;
  B1304:
    D.ReturnFrame();
    Exit;
  B1305:
    v1 := D.Pool()+58;
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>240) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1328); goto B1328 end end else begin D.Step(1318); goto B1318 end;
  B1318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 32);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1328); goto B1328 end end else begin D.Step(1324); goto B1324 end;
  B1324:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(1328); goto B1328 end;
  B1328:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1331); goto B1331 end else begin D.Step(1330); goto B1330 end;
  B1330:
    D.ReturnFrame();
    Exit;
  B1331:
    v1 := D.Global(8);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] and not (1 shl v2);
    PC := 1339;
    D.Enter(12,D.Frame^);
    Exit;
  B1339:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1340, B1349, B1354, B1358, B1359, B1366, B1373, B1374, B1377, B1385, B1395, B1401, B1404, B1406, B1407, B1409, B1410, B1415, B1416, B1429, B1435, B1437, B1442, B1443, B1448, B1450, B1455, B1456, B1459, B1465, B1475, B1486, B1487, B1493, B1499, B1512, B1525, B1546, B1549, B1551, B1553, B1556, B1557, B1558, B1562, B1565, B1567, B1569, B1570, B1574, B1575, B1579, B1585, B1591, B1600, B1601, B1607, B1613, B1622, B1623, B1627;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1340: goto B1340;
      1349: goto B1349;
      1354: goto B1354;
      1358: goto B1358;
      1359: goto B1359;
      1366: goto B1366;
      1373: goto B1373;
      1374: goto B1374;
      1377: goto B1377;
      1385: goto B1385;
      1395: goto B1395;
      1401: goto B1401;
      1404: goto B1404;
      1406: goto B1406;
      1407: goto B1407;
      1409: goto B1409;
      1410: goto B1410;
      1415: goto B1415;
      1416: goto B1416;
      1429: goto B1429;
      1435: goto B1435;
      1437: goto B1437;
      1442: goto B1442;
      1443: goto B1443;
      1448: goto B1448;
      1450: goto B1450;
      1455: goto B1455;
      1456: goto B1456;
      1459: goto B1459;
      1465: goto B1465;
      1475: goto B1475;
      1486: goto B1486;
      1487: goto B1487;
      1493: goto B1493;
      1499: goto B1499;
      1512: goto B1512;
      1525: goto B1525;
      1546: goto B1546;
      1549: goto B1549;
      1551: goto B1551;
      1553: goto B1553;
      1556: goto B1556;
      1557: goto B1557;
      1558: goto B1558;
      1562: goto B1562;
      1565: goto B1565;
      1567: goto B1567;
      1569: goto B1569;
      1570: goto B1570;
      1574: goto B1574;
      1575: goto B1575;
      1579: goto B1579;
      1585: goto B1585;
      1591: goto B1591;
      1600: goto B1600;
      1601: goto B1601;
      1607: goto B1607;
      1613: goto B1613;
      1622: goto B1622;
      1623: goto B1623;
      1627: goto B1627;
    else D.Trap('invalid continuation') end;
  B1340:
    D.Reserve(4);
    v1 := D.Pool()+293;
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 1349;
    D.Invoke(D.Target(10),8);
    Exit;
  B1349:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    if v3=0 then begin D.Step(1359); goto B1359 end else begin D.Step(1354); goto B1354 end;
  B1354:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1358;
    D.Invoke(D.Target(10),9);
    Exit;
  B1358:
    D.ReturnFrame();
    Exit;
  B1359:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and not (255);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1373); goto B1373 end else begin D.Step(1366); goto B1366 end;
  B1366:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (255);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1377); goto B1377 end;
  B1373:
    PC := 1374;
    D.Enter(15,D.Frame^);
    Exit;
  B1374:
    D.Words[D.Check(D.Frame^+5)] := 240;
    begin D.Step(1377); goto B1377 end;
  B1377:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 <= 240);
    if v2=0 then begin D.Step(1410); goto B1410 end else begin D.Step(1385); goto B1385 end;
  B1385:
    v1 := D.Pool()+58;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>240) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1410); goto B1410 end else begin D.Step(1395); goto B1395 end;
  B1395:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 240);
    if v2=0 then begin D.Step(1407); goto B1407 end else begin D.Step(1401); goto B1401 end;
  B1401:
    PC := 1404;
    D.Invoke(D.Target(10),8);
    Exit;
  B1404:
    PC := 1406;
    D.Enter(16,D.Frame^);
    Exit;
  B1406:
    D.ReturnFrame();
    Exit;
  B1407:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1409;
    D.Enter(14,D.Frame^);
    Exit;
  B1409:
    D.ReturnFrame();
    Exit;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1416); goto B1416 end else begin D.Step(1415); goto B1415 end;
  B1415:
    D.ReturnFrame();
    Exit;
  B1416:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 = 136);
    if v4=0 then begin D.Step(1456); goto B1456 end else begin D.Step(1429); goto B1429 end;
  B1429:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (128);
    if v2=0 then begin D.Step(1443); goto B1443 end else begin D.Step(1435); goto B1435 end;
  B1435:
    D.ResultWord(1);
    PC := 1437;
    D.Enter(10,D.Frame^);
    Exit;
  B1437:
    D.ResultWord(21);
    PC := 1442;
    D.Invoke(D.Target(10),9);
    Exit;
  B1442:
    D.ReturnFrame();
    Exit;
  B1443:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(1456); goto B1456 end else begin D.Step(1448); goto B1448 end;
  B1448:
    D.ResultWord(2);
    PC := 1450;
    D.Enter(10,D.Frame^);
    Exit;
  B1450:
    D.ResultWord(24);
    PC := 1455;
    D.Invoke(D.Target(10),9);
    Exit;
  B1455:
    D.ReturnFrame();
    Exit;
  B1456:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(1487); goto B1487 end else begin D.Step(1459); goto B1459 end;
  B1459:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 125);
    if v2=0 then begin D.Step(1487); goto B1487 end else begin D.Step(1465); goto B1465 end;
  B1465:
    v1 := D.Pool()+119;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>125) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1487); goto B1487 end else begin D.Step(1475); goto B1475 end;
  B1475:
    v1 := D.Pool()+119;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>125) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 1486;
    D.Invoke(D.Target(10),9);
    Exit;
  B1486:
    D.ReturnFrame();
    Exit;
  B1487:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (128);
    if v2=0 then begin D.Step(1575); goto B1575 end else begin D.Step(1493); goto B1493 end;
  B1493:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 132);
    if v2=0 then begin D.Step(1575); goto B1575 end else begin D.Step(1499); goto B1499 end;
  B1499:
    v1 := D.Pool()+151;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>132) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(64 <= v3);
    if v4=0 then begin D.Step(1575); goto B1575 end else begin D.Step(1512); goto B1512 end;
  B1512:
    v1 := D.Pool()+151;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>132) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 127);
    if v4=0 then begin D.Step(1575); goto B1575 end else begin D.Step(1525); goto B1525 end;
  B1525:
    v1 := D.Pool()+151;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>132) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := v3 and (31);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := LongInt(Int64(v4) - (3));
    v6 := Ord((v5>=0) and (v5<=18));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1569); goto B1569 end else begin D.Step(1546); goto B1546 end;
  B1546:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1549:
    D.ResultWord(0);
    PC := 1551;
    D.Enter(10,D.Frame^);
    Exit;
  B1551:
    begin D.Step(1570); goto B1570 end;
  B1553:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(1570); goto B1570 end else begin D.Step(1556); goto B1556 end;
  B1556:
    PC := 1557;
    D.Enter(13,D.Frame^);
    Exit;
  B1557:
    D.ReturnFrame();
    Exit;
  B1558:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1570); goto B1570 end else begin D.Step(1562); goto B1562 end;
  B1562:
    D.Words[D.Global(6)] := 1;
    D.ReturnFrame();
    Exit;
  B1565:
    D.ResultWord(1);
    PC := 1567;
    D.Enter(10,D.Frame^);
    Exit;
  B1567:
    begin D.Step(1570); goto B1570 end;
  B1569:
    v1 := D.Argument();
    begin D.Step(1570); goto B1570 end;
  B1570:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1574;
    D.Invoke(D.Target(10),9);
    Exit;
  B1574:
    D.ReturnFrame();
    Exit;
  B1575:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(1623); goto B1623 end else begin D.Step(1579); goto B1579 end;
  B1579:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(97 <= v1);
    if v2=0 then begin D.Step(1601); goto B1601 end else begin D.Step(1585); goto B1585 end;
  B1585:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 122);
    if v2=0 then begin D.Step(1601); goto B1601 end else begin D.Step(1591); goto B1591 end;
  B1591:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],32);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1600;
    D.Invoke(D.Target(10),9);
    Exit;
  B1600:
    D.ReturnFrame();
    Exit;
  B1601:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(192 <= v1);
    if v2=0 then begin D.Step(1623); goto B1623 end else begin D.Step(1607); goto B1607 end;
  B1607:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 223);
    if v2=0 then begin D.Step(1623); goto B1623 end else begin D.Step(1613); goto B1613 end;
  B1613:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],32);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1622;
    D.Invoke(D.Target(10),9);
    Exit;
  B1622:
    D.ReturnFrame();
    Exit;
  B1623:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1627;
    D.Invoke(D.Target(10),9);
    Exit;
  B1627:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1628, B1636, B1644;
  var v1: LongInt;
  begin
    case PC of
      1628: goto B1628;
      1636: goto B1636;
      1644: goto B1644;
    else D.Trap('invalid continuation') end;
  B1628:
    D.Words[D.Global(6)] := 0;
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 1636;
    D.Invoke(D.Target(4),11);
    Exit;
  B1636:
    D.Words[D.Global(8)] := 0;
    v1 := D.Pool()+151;
    D.ResultWord(v1);
    D.ResultWord(132);
    PC := 1644;
    D.Enter(11,D.Frame^);
    Exit;
  B1644:
    D.Words[D.Global(11)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1647;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1647: goto B1647;
    else D.Trap('invalid continuation') end;
  B1647:
    D.Reserve(1);
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 10;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+7)] := 1;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+8)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+9)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+10)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+11)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1673, B1685;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1673: goto B1673;
      1685: goto B1685;
    else D.Trap('invalid continuation') end;
  B1673:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1685;
    D.Enter(20,D.Frame^);
    Exit;
  B1685:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1688, B1698, B1709, B1716, B1718;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1688: goto B1688;
      1698: goto B1698;
      1709: goto B1709;
      1716: goto B1716;
      1718: goto B1718;
    else D.Trap('invalid continuation') end;
  B1688:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1718); goto B1718 end else begin D.Step(1698); goto B1698 end;
  B1698:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1709;
    D.Enter(21,v5);
    Exit;
  B1709:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=0 then begin D.Step(1718); goto B1718 end else begin D.Step(1716); goto B1716 end;
  B1716:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1718:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1720, B1732, B1743, B1745, B1752, B1754, B1757, B1764, B1766, B1769, B1776, B1778, B1781, B1788, B1790, B1793, B1800, B1802, B1805;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1720: goto B1720;
      1732: goto B1732;
      1743: goto B1743;
      1745: goto B1745;
      1752: goto B1752;
      1754: goto B1754;
      1757: goto B1757;
      1764: goto B1764;
      1766: goto B1766;
      1769: goto B1769;
      1776: goto B1776;
      1778: goto B1778;
      1781: goto B1781;
      1788: goto B1788;
      1790: goto B1790;
      1793: goto B1793;
      1800: goto B1800;
      1802: goto B1802;
      1805: goto B1805;
    else D.Trap('invalid continuation') end;
  B1720:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(1745); goto B1745 end else begin D.Step(1732); goto B1732 end;
  B1732:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1743;
    D.Enter(21,v4);
    Exit;
  B1743:
    D.Release(1);
    begin D.Step(1745); goto B1745 end;
  B1745:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1752;
    D.Enter(23,D.Frame^);
    Exit;
  B1752:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1757); goto B1757 end else begin D.Step(1754); goto B1754 end;
  B1754:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1757:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1764;
    D.Enter(23,D.Frame^);
    Exit;
  B1764:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1769); goto B1769 end else begin D.Step(1766); goto B1766 end;
  B1766:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1769:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1776;
    D.Enter(23,D.Frame^);
    Exit;
  B1776:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1781); goto B1781 end else begin D.Step(1778); goto B1778 end;
  B1778:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1781:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1788;
    D.Enter(23,D.Frame^);
    Exit;
  B1788:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1793); goto B1793 end else begin D.Step(1790); goto B1790 end;
  B1790:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1793:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1800;
    D.Enter(23,D.Frame^);
    Exit;
  B1800:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1805); goto B1805 end else begin D.Step(1802); goto B1802 end;
  B1802:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1805:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1807, B1831, B1837, B1844, B1850, B1858, B1861, B1863, B1865, B1870, B1873, B1880, B1885, B1888, B1893, B1894, B1899, B1904, B1909, B1912, B1917, B1922, B1927, B1932, B1937, B1942, B1947, B1952, B1957, B1962, B1967, B1972, B1977, B1978, B1981;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1807: goto B1807;
      1831: goto B1831;
      1837: goto B1837;
      1844: goto B1844;
      1850: goto B1850;
      1858: goto B1858;
      1861: goto B1861;
      1863: goto B1863;
      1865: goto B1865;
      1870: goto B1870;
      1873: goto B1873;
      1880: goto B1880;
      1885: goto B1885;
      1888: goto B1888;
      1893: goto B1893;
      1894: goto B1894;
      1899: goto B1899;
      1904: goto B1904;
      1909: goto B1909;
      1912: goto B1912;
      1917: goto B1917;
      1922: goto B1922;
      1927: goto B1927;
      1932: goto B1932;
      1937: goto B1937;
      1942: goto B1942;
      1947: goto B1947;
      1952: goto B1952;
      1957: goto B1957;
      1962: goto B1962;
      1967: goto B1967;
      1972: goto B1972;
      1977: goto B1977;
      1978: goto B1978;
      1981: goto B1981;
    else D.Trap('invalid continuation') end;
  B1807:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+312;
    D.Words[D.Check(D.Frame^+15)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(1837); goto B1837 end else begin D.Step(1831); goto B1831 end;
  B1831:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(1837); goto B1837 end;
  B1837:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1850); goto B1850 end else begin D.Step(1844); goto B1844 end;
  B1844:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(1850); goto B1850 end;
  B1850:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((v2>=0) and (v2<=11));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1977); goto B1977 end else begin D.Step(1858); goto B1858 end;
  B1858:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1861:
    PC := 1863;
    D.Enter(19,D.Frame^);
    Exit;
  B1863:
    begin D.Step(1981); goto B1981 end;
  B1865:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1873); goto B1873 end else begin D.Step(1870); goto B1870 end;
  B1870:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1873:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1981); goto B1981 end;
  B1880:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1888); goto B1888 end else begin D.Step(1885); goto B1885 end;
  B1885:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1888:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.ResultWord(v1);
    PC := 1893;
    D.Enter(22,D.Frame^);
    Exit;
  B1893:
    D.ReturnFrame();
    Exit;
  B1894:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1904); goto B1904 end else begin D.Step(1899); goto B1899 end;
  B1899:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+11)] := 0;
    begin D.Step(1981); goto B1981 end;
  B1904:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+11)] := 1;
    begin D.Step(1981); goto B1981 end;
  B1909:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(1917); goto B1917 end else begin D.Step(1912); goto B1912 end;
  B1912:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    begin D.Step(1981); goto B1981 end;
  B1917:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    begin D.Step(1981); goto B1981 end;
  B1922:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1981); goto B1981 end else begin D.Step(1927); goto B1927 end;
  B1927:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(1981); goto B1981 end;
  B1932:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1942); goto B1942 end else begin D.Step(1937); goto B1937 end;
  B1937:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    begin D.Step(1981); goto B1981 end;
  B1942:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(1981); goto B1981 end;
  B1947:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1957); goto B1957 end else begin D.Step(1952); goto B1952 end;
  B1952:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    begin D.Step(1981); goto B1981 end;
  B1957:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    begin D.Step(1981); goto B1981 end;
  B1962:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1972); goto B1972 end else begin D.Step(1967); goto B1967 end;
  B1967:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+9)] := 0;
    begin D.Step(1981); goto B1981 end;
  B1972:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+9)] := 1;
    begin D.Step(1981); goto B1981 end;
  B1977:
    v1 := D.Argument();
    begin D.Step(1978); goto B1978 end;
  B1978:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1981:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1983, B2008, B2011, B2029, B2032, B2045, B2046, B2050;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1983: goto B1983;
      2008: goto B2008;
      2011: goto B2011;
      2029: goto B2029;
      2032: goto B2032;
      2045: goto B2045;
      2046: goto B2046;
      2050: goto B2050;
    else D.Trap('invalid continuation') end;
  B1983:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+324;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := v6 and (255);
    v8 := Ord((v7>=0) and (v7<=8));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(2045); goto B2045 end else begin D.Step(2008); goto B2008 end;
  B2008:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2011:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := SarLongInt(v8,8 and 31);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 2029;
    D.Enter(20,D.Frame^);
    Exit;
  B2029:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B2032:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    D.ReturnFrame();
    Exit;
  B2045:
    v1 := D.Argument();
    begin D.Step(2046); goto B2046 end;
  B2046:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2050;
    D.Invoke(D.Target(10),1);
    Exit;
  B2050:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2051, B2056, B2062;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2051: goto B2051;
      2056: goto B2056;
      2062: goto B2062;
    else D.Trap('invalid continuation') end;
  B2051:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2056;
    D.Invoke(D.Target(6),34);
    Exit;
  B2056:
    D.SaveValues();
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2062;
    D.Invoke(D.Target(6),34);
    Exit;
  B2062:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2066, B2078, B2084, B2088, B2090, B2116, B2123, B2124, B2144, B2150, B2154, B2174, B2180, B2184, B2212, B2218, B2222, B2236, B2244, B2257;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2066: goto B2066;
      2078: goto B2078;
      2084: goto B2084;
      2088: goto B2088;
      2090: goto B2090;
      2116: goto B2116;
      2123: goto B2123;
      2124: goto B2124;
      2144: goto B2144;
      2150: goto B2150;
      2154: goto B2154;
      2174: goto B2174;
      2180: goto B2180;
      2184: goto B2184;
      2212: goto B2212;
      2218: goto B2218;
      2222: goto B2222;
      2236: goto B2236;
      2244: goto B2244;
      2257: goto B2257;
    else D.Trap('invalid continuation') end;
  B2066:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    PC := 2078;
    D.Enter(18,D.Frame^);
    Exit;
  B2078:
    D.ResultWord(3);
    D.ResultWord(93);
    PC := 2084;
    D.Invoke(D.Target(10),2);
    Exit;
  B2084:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=0 then begin D.Step(2090); goto B2090 end else begin D.Step(2088); goto B2088 end;
  B2088:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B2090:
    v1 := D.Words[D.Global(4)];
    v2 := D.Pool()+333;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Global(5)];
    v4 := D.Pool()+335;
    D.ForwardWords(v3,v4,2);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v5,3)] := Byte(v6);
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v7,3)] := Byte(v8);
    v9 := D.Token(0,25);
    D.ResultWord(v9);
    PC := 2116;
    D.Invoke(D.Target(8),6);
    Exit;
  B2116:
    v1 := D.Words[D.Global(3)];
    v2 := D.Token(0,9);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    PC := 2123;
    D.Enter(19,D.Frame^);
    Exit;
  B2123:
    PC := 2124;
    D.Enter(1,D.Frame^);
    Exit;
  B2124:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v3 := D.Pool()+337;
    v4 := D.Token(0,8);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v4);
    PC := 2144;
    D.Invoke(D.Target(6),33);
    Exit;
  B2144:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(2154); goto B2154 end else begin D.Step(2150); goto B2150 end;
  B2150:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2154:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v3 := D.Pool()+338;
    v4 := D.Token(0,24);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v4);
    PC := 2174;
    D.Invoke(D.Target(6),33);
    Exit;
  B2174:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(2184); goto B2184 end else begin D.Step(2180); goto B2180 end;
  B2180:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2184:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+339;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v3,6)] := Byte(v4);
    v5 := D.Reserve(2);
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.Words[D.Check(Int64(v5)+0)] := 7;
    v7 := D.Words[D.Global(5)];
    v8 := D.Token(0,8);
    D.ResultWord(v7);
    D.ResultWord(7);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v8);
    PC := 2212;
    D.Invoke(D.Target(6),33);
    Exit;
  B2212:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(2222); goto B2222 end else begin D.Step(2218); goto B2218 end;
  B2218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2222:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(5)];
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Pool()+341;
    D.ResultWord(v3);
    D.ResultWord(79);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 2236;
    D.Invoke(D.Target(11),2);
    Exit;
  B2236:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 2244;
    D.Invoke(D.Target(11),2);
    Exit;
  B2244:
    v1 := D.ExternalWord(D.Target(8),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(79);
    D.ResultWord(1);
    PC := 2257;
    D.Invoke(D.Target(8),4);
    Exit;
  B2257:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2258, B2276, B2281, B2294, B2299, B2303, B2305, B2311, B2314, B2320;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2258: goto B2258;
      2276: goto B2276;
      2281: goto B2281;
      2294: goto B2294;
      2299: goto B2299;
      2303: goto B2303;
      2305: goto B2305;
      2311: goto B2311;
      2314: goto B2314;
      2320: goto B2320;
    else D.Trap('invalid continuation') end;
  B2258:
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(15)] := v1;
    v2 := D.ExternalWord(D.Target(8),1);
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Global(14);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 2276;
    D.Invoke(D.Target(8),1);
    Exit;
  B2276:
    v1 := D.ExternalWord(D.Target(8),3);
    if v1=0 then begin D.Step(2303); goto B2303 end else begin D.Step(2281); goto B2281 end;
  B2281:
    D.Words[D.Global(12)] := 0;
    v1 := D.Global(13);
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Global(15)];
    v4 := D.Global(12);
    v5 := D.Global(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2294;
    D.Invoke(D.Target(11),15);
    Exit;
  B2294:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2305); goto B2305 end else begin D.Step(2299); goto B2299 end;
  B2299:
    D.Words[D.Global(13)] := 0;
    begin D.Step(2305); goto B2305 end;
  B2303:
    D.Words[D.Global(13)] := 0;
    begin D.Step(2305); goto B2305 end;
  B2305:
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(48) + (v1));
    D.ResultWord(v2);
    PC := 2311;
    D.Enter(26,D.Frame^);
    Exit;
  B2311:
    PC := 2314;
    D.Invoke(D.Target(8),8);
    Exit;
  B2314:
    v1 := D.Token(0,17);
    D.ResultWord(v1);
    PC := 2320;
    D.Invoke(D.Target(10),6);
    Exit;
  B2320:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    108..134: Routine2;
    140..225: Routine1;
    248..257: Routine4;
    259..282: Routine6;
    283..371: Routine5;
    373..444: Routine7;
    446..882: Routine3;
    885..885: Routine3_1;
    887..1010: Routine8;
    1015..1015: Routine9;
    1017..1027: Routine10;
    1028..1028: Routine11;
    1037..1158: Routine12;
    1159..1168: Routine13;
    1169..1268: Routine14;
    1269..1284: Routine15;
    1285..1339: Routine16;
    1340..1627: Routine17;
    1628..1644: Routine18;
    1647..1647: Routine19;
    1673..1685: Routine21;
    1688..1718: Routine23;
    1720..1805: Routine22;
    1807..1981: Routine20;
    1983..2050: Routine24;
    2051..2062: Routine25;
    2066..2257: Routine26;
    2258..2320: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

unit ExAot104_TTqFCT;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv6/TTqFCT.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init104(var Image: TCodeModule);
procedure Run104(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init104(var Image: TCodeModule);
  const DataBytes: array[0..1071] of Byte = (
    84,84,113,70,67,84,0,0,165,169,164,0,168,171,170,0,163,167,162,0,155,63,55,108,155,63,50,53,104,155,48,109,
    155,63,55,108,0,0,0,0,155,63,0,0,155,48,63,0,155,48,48,63,0,0,0,0,155,50,52,0,155,72,0,0,
    155,50,52,72,0,0,0,0,155,48,74,0,155,48,75,0,155,50,52,72,133,0,0,0,155,72,141,0,27,55,155,50,
    52,72,133,27,56,0,0,0,27,55,155,72,141,27,56,0,155,63,50,53,104,0,0,0,155,63,50,53,108,0,0,0,
    155,50,55,109,0,0,0,0,155,55,109,0,155,50,52,109,0,0,0,0,155,52,109,0,155,50,50,109,0,0,0,0,
    155,49,109,0,155,63,55,108,0,0,0,0,155,63,55,104,0,0,0,0,155,63,52,108,0,0,0,0,155,63,52,104,
    0,0,0,0,155,50,53,109,0,0,0,0,155,53,109,0,92,4,0,0,110,4,0,0,113,4,0,0,105,6,0,0,
    105,6,0,0,105,6,0,0,105,6,0,0,105,6,0,0,80,5,0,0,0,6,0,0,33,6,0,0,101,6,0,0,
    105,6,0,0,105,6,0,0,105,6,0,0,105,6,0,0,105,6,0,0,128,4,0,0,134,4,0,0,146,4,0,0,
    140,4,0,0,152,4,0,0,163,4,0,0,178,4,0,0,203,4,0,0,228,4,0,0,174,4,0,0,240,4,0,0,
    244,4,0,0,255,4,0,0,10,5,0,0,21,5,0,0,32,5,0,0,44,5,0,0,56,5,0,0,68,5,0,0,
    94,5,0,0,125,5,0,0,170,5,0,0,66,6,0,0,125,5,0,0,105,6,0,0,205,5,0,0,250,5,0,0,
    253,5,0,0,186,6,0,0,186,6,0,0,186,6,0,0,182,6,0,0,182,6,0,0,182,6,0,0,182,6,0,0,
    161,6,0,0,155,56,104,27,61,0,0,0,10,8,0,0,7,8,0,0,31,8,0,0,80,8,0,0,65,8,0,0,
    134,8,0,0,91,8,0,0,94,8,0,0,52,8,0,0,214,8,0,0,151,8,0,0,154,8,0,0,214,8,0,0,
    157,8,0,0,185,8,0,0,36,9,0,0,36,9,0,0,36,9,0,0,16,9,0,0,32,9,0,0,32,9,0,0,
    32,9,0,0,252,8,0,0,116,116,121,48,0,0,0,0,0,0,0,0,83,89,83,76,79,71,48,0,107,101,121,48,
    0,0,0,0,0,0,0,0,128,129,130,131,138,132,158,137,133,136,0,0,148,147,146,145,144,0,149,150,151,152,0,159,
    10,0,153,11,27,3,0,0,137,135,129,133,131,30,130,134,128,132,0,0,200,10,0,0,208,10,0,0,216,10,0,0,
    24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,
    24,11,0,0,194,10,0,0,24,11,0,0,24,11,0,0,223,10,0,0,229,10,0,0,235,10,0,0,241,10,0,0,
    24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,
    24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,
    24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,24,11,0,0,
    253,10,0,0,247,10,0,0,3,11,0,0,24,11,0,0,9,11,0,0,9,11,0,0,9,11,0,0,9,11,0,0,
    9,11,0,0,9,11,0,0,9,11,0,0,9,11,0,0,9,11,0,0,9,11,0,0,45,46,47,48,49,50,51,52,
    53,54,55,56,57,58,59,60,255,62,63,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238,239,240,241,242,243,244,
    245,246,247,248,249,250,251,252,253,254,48,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,
    213,214,215,216,217,218,219,220,221,222,0,0,123,124,125,94,48,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,
    111,112,113,114,115,116,117,118,119,120,121,122,91,92,93,126,0,0,0,0,190,11,0,0,108,0,0,0,110,0,0,0,
    141,0,0,0,121,0,0,0,26,4,0,0,11,1,0,0,57,1,0,0,25,1,0,0,209,1,0,0,56,2,0,0,
    169,2,0,0,173,3,0,0,133,6,0,0,187,6,0,0,198,7,0,0,5,7,0,0,16,7,0,0,162,7,0,0,
    219,8,0,0,37,9,0,0,218,9,0,0,202,9,0,0,48,10,0,0,171,10,0,0,25,11,0,0,149,11,0,0,
    3,0,0,0,15,0,0,0,2,0,0,0,25,0,0,0);

  begin with Image do begin
    Name := 'TTqFCT'; Path := Name+'.pas';
    Pool := 237; Procs := 27; Code := Procs;
    Multi := 2; Extra := 40;
    Globals := 18; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 34;
    Imports[1].Target := 35;
    Imports[2].Target := 46;
    Imports[3].Target := 57;
    Imports[4].Target := 103;
    Imports[5].Target := 58;
    Imports[6].Target := 50;
    Imports[7].Target := 60;
    Imports[8].Target := 56;
  end end;

procedure Run104(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B108;
  var v1: LongInt;
  begin
    case PC of
      108: goto B108;
    else D.Trap('invalid continuation') end;
  B108:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B110, B115, B120;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      110: goto B110;
      115: goto B115;
      120: goto B120;
    else D.Trap('invalid continuation') end;
  B110:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=0 then begin D.Step(120); goto B120 end else begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 120;
    D.IndirectCall();
    Exit;
  B120:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B121, B133;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      121: goto B121;
      133: goto B133;
    else D.Trap('invalid continuation') end;
  B121:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Bytes[D.ByteIndex(v5,1)];
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(v6);
    begin D.Step(133); goto B133 end;
  B133:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Argument();
    D.Bytes[D.ByteIndex(v3,v2)] := Byte(v1);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Bytes[D.ByteIndex(v5,2)];
    D.Bytes[D.ByteIndex(v4,2)] := Byte(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B141, B153, B182, B188, B207, B226, B245;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      141: goto B141;
      153: goto B153;
      182: goto B182;
      188: goto B188;
      207: goto B207;
      226: goto B226;
      245: goto B245;
    else D.Trap('invalid continuation') end;
  B141:
    D.Reserve(3);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(0);
    PC := 153;
    D.Invoke(D.Target(5),1);
    Exit;
  B153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+5;
    D.ForwardWords(v1,v2,5);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 4;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+5)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+6)] := 16;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    PC := 182;
    D.Invoke(D.Target(5),2);
    Exit;
  B182:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 188;
    D.Invoke(D.Target(8),5);
    Exit;
  B188:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 197;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 166;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Pool()+2;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 207;
    D.Enter(4,D.Frame^);
    Exit;
  B207:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 24;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 161;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Pool()+3;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 226;
    D.Enter(4,D.Frame^);
    Exit;
  B226:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := 80;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(2);
    D.Words[D.Check(Int64(v2)+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (5));
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Pool()+4;
    D.ResultWord(v6);
    D.ResultWord(2);
    D.ResultWord(v7);
    D.ResultWord(2);
    PC := 245;
    D.Enter(4,D.Frame^);
    Exit;
  B245:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+12)] := 1;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+16)] := 1;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+14)] := 1;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+23)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B267, B278;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      267: goto B267;
      278: goto B278;
    else D.Trap('invalid continuation') end;
  B267:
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
    PC := 278;
    D.Enter(5,D.Frame^);
    Exit;
  B278:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B281, B291, B302, B309, B311;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      281: goto B281;
      291: goto B291;
      302: goto B302;
      309: goto B309;
      311: goto B311;
    else D.Trap('invalid continuation') end;
  B281:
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
    if v6=0 then begin D.Step(311); goto B311 end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 302;
    D.Enter(6,v5);
    Exit;
  B302:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=0 then begin D.Step(311); goto B311 end else begin D.Step(309); goto B309 end;
  B309:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B311:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B313, B325, B327, B330, B337, B339, B342, B349, B351, B354, B363, B365, B368, B377, B379, B382, B391, B393, B396, B404, B406, B409, B417, B419, B422, B430, B432, B435, B444, B446, B449, B458, B460, B463;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      313: goto B313;
      325: goto B325;
      327: goto B327;
      330: goto B330;
      337: goto B337;
      339: goto B339;
      342: goto B342;
      349: goto B349;
      351: goto B351;
      354: goto B354;
      363: goto B363;
      365: goto B365;
      368: goto B368;
      377: goto B377;
      379: goto B379;
      382: goto B382;
      391: goto B391;
      393: goto B393;
      396: goto B396;
      404: goto B404;
      406: goto B406;
      409: goto B409;
      417: goto B417;
      419: goto B419;
      422: goto B422;
      430: goto B430;
      432: goto B432;
      435: goto B435;
      444: goto B444;
      446: goto B446;
      449: goto B449;
      458: goto B458;
      460: goto B460;
      463: goto B463;
    else D.Trap('invalid continuation') end;
  B313:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.ResultWord(43);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 325;
    D.Enter(8,D.Frame^);
    Exit;
  B325:
    v1 := D.Argument();
    if v1=0 then begin D.Step(330); goto B330 end else begin D.Step(327); goto B327 end;
  B327:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B330:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.ResultWord(42);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 337;
    D.Enter(8,D.Frame^);
    Exit;
  B337:
    v1 := D.Argument();
    if v1=0 then begin D.Step(342); goto B342 end else begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.ResultWord(44);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 349;
    D.Enter(8,D.Frame^);
    Exit;
  B349:
    v1 := D.Argument();
    if v1=0 then begin D.Step(354); goto B354 end else begin D.Step(351); goto B351 end;
  B351:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B354:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 363;
    D.Enter(8,D.Frame^);
    Exit;
  B363:
    v1 := D.Argument();
    if v1=0 then begin D.Step(368); goto B368 end else begin D.Step(365); goto B365 end;
  B365:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    D.ResultWord(37);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 377;
    D.Enter(8,D.Frame^);
    Exit;
  B377:
    v1 := D.Argument();
    if v1=0 then begin D.Step(382); goto B382 end else begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B382:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+24)];
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 391;
    D.Enter(8,D.Frame^);
    Exit;
  B391:
    v1 := D.Argument();
    if v1=0 then begin D.Step(396); goto B396 end else begin D.Step(393); goto B393 end;
  B393:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B396:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 404;
    D.Enter(8,D.Frame^);
    Exit;
  B404:
    v1 := D.Argument();
    if v1=0 then begin D.Step(409); goto B409 end else begin D.Step(406); goto B406 end;
  B406:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B409:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 417;
    D.Enter(8,D.Frame^);
    Exit;
  B417:
    v1 := D.Argument();
    if v1=0 then begin D.Step(422); goto B422 end else begin D.Step(419); goto B419 end;
  B419:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B422:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+21)];
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 430;
    D.Enter(8,D.Frame^);
    Exit;
  B430:
    v1 := D.Argument();
    if v1=0 then begin D.Step(435); goto B435 end else begin D.Step(432); goto B432 end;
  B432:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B435:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    D.ResultWord(39);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 444;
    D.Enter(8,D.Frame^);
    Exit;
  B444:
    v1 := D.Argument();
    if v1=0 then begin D.Step(449); goto B449 end else begin D.Step(446); goto B446 end;
  B446:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B449:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+23)];
    D.ResultWord(41);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 458;
    D.Enter(8,D.Frame^);
    Exit;
  B458:
    v1 := D.Argument();
    if v1=0 then begin D.Step(463); goto B463 end else begin D.Step(460); goto B460 end;
  B460:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B463:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B465, B472, B477, B479, B482, B488, B500, B506, B526, B556;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      465: goto B465;
      472: goto B472;
      477: goto B477;
      479: goto B479;
      482: goto B482;
      488: goto B488;
      500: goto B500;
      506: goto B506;
      526: goto B526;
      556: goto B556;
    else D.Trap('invalid continuation') end;
  B465:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 < 1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(477); goto B477 end end else begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 99);
    D.ResultWord(v3);
    begin D.Step(477); goto B477 end;
  B477:
    v1 := D.Argument();
    if v1=0 then begin D.Step(482); goto B482 end else begin D.Step(479); goto B479 end;
  B479:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    begin D.Step(482); goto B482 end;
  B482:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(500); goto B500 end else begin D.Step(488); goto B488 end;
  B488:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Pool()+10;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v5)+9)] := 2;
    begin D.Step(556); goto B556 end;
  B500:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 < 10);
    if v3=0 then begin D.Step(526); goto B526 end else begin D.Step(506); goto B506 end;
  B506:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Pool()+11;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v5)+9)] := 3;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+10)];
    v10 := D.Check(Int64(v9)+48);
    D.Bytes[D.ByteIndex(v7,1)] := Byte(v10);
    begin D.Step(556); goto B556 end;
  B526:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Pool()+12;
    D.ForwardWords(v2,v3,2);
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+9)] := 4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := KronosDivide(v8,10,kdDiv);
    v10 := D.Check(Int64(v9)+48);
    D.Bytes[D.ByteIndex(v6,1)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+10)];
    v15 := KronosDivide(v14,10,kdMod);
    v16 := D.Check(Int64(v15)+48);
    D.Bytes[D.ByteIndex(v12,2)] := Byte(v16);
    begin D.Step(556); goto B556 end;
  B556:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>47) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v5)] := Byte(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B568, B575, B580, B582, B585, B591, B605, B611, B631, B667;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      568: goto B568;
      575: goto B575;
      580: goto B580;
      582: goto B582;
      585: goto B585;
      591: goto B591;
      605: goto B605;
      611: goto B611;
      631: goto B631;
      667: goto B667;
    else D.Trap('invalid continuation') end;
  B568:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 < 1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(580); goto B580 end end else begin D.Step(575); goto B575 end;
  B575:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 99);
    D.ResultWord(v3);
    begin D.Step(580); goto B580 end;
  B580:
    v1 := D.Argument();
    if v1=0 then begin D.Step(585); goto B585 end else begin D.Step(582); goto B582 end;
  B582:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    begin D.Step(585); goto B585 end;
  B585:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(605); goto B605 end else begin D.Step(591); goto B591 end;
  B591:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    if (v4<0) or (v4>47) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (9));
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  B605:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 < 10);
    if v3=0 then begin D.Step(631); goto B631 end else begin D.Step(611); goto B611 end;
  B611:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    if (v4<0) or (v4>47) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := KronosDivide(v6,10,kdMod);
    v8 := D.Check(Int64(v7)+48);
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (9));
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(667); goto B667 end;
  B631:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    if (v4<0) or (v4>47) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := KronosDivide(v6,10,kdDiv);
    v8 := D.Check(Int64(v7)+48);
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (9));
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+9)];
    if (v14<0) or (v14>47) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+10)];
    v17 := KronosDivide(v16,10,kdMod);
    v18 := D.Check(Int64(v17)+48);
    D.Bytes[D.ByteIndex(v12,v14)] := Byte(v18);
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := LongInt(Int64(v19) + (9));
    Inc(D.Words[D.Check(v20)],1);
    begin D.Step(667); goto B667 end;
  B667:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    if (v4<0) or (v4>47) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (9));
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B681, B697, B703, B719, B726, B759, B769, B776, B782, B795, B817, B824, B884, B926;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      681: goto B681;
      697: goto B697;
      703: goto B703;
      719: goto B719;
      726: goto B726;
      759: goto B759;
      769: goto B769;
      776: goto B776;
      782: goto B782;
      795: goto B795;
      817: goto B817;
      824: goto B824;
      884: goto B884;
      926: goto B926;
    else D.Trap('invalid continuation') end;
  B681:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Bytes[D.ByteIndex(v2,0)] := Byte(155);
    v3 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v3)+9)] := 1;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v5 <= 0);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(769); goto B769 end else begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 < 9);
    if v3=0 then begin D.Step(719); goto B719 end else begin D.Step(703); goto B703 end;
  B703:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := LongInt(Int64(48) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Bytes[D.ByteIndex(v2,1)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v7)+9)] := 2;
    begin D.Step(769); goto B769 end;
  B719:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 < 24);
    if v3=0 then begin D.Step(759); goto B759 end else begin D.Step(726); goto B726 end;
  B726:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := KronosDivide(v8,10,kdDiv);
    v10 := LongInt(Int64(48) + (v9));
    D.Bytes[D.ByteIndex(v6,1)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+11)];
    v15 := KronosDivide(v14,10,kdMod);
    v16 := LongInt(Int64(48) + (v15));
    D.Bytes[D.ByteIndex(v12,2)] := Byte(v16);
    v17 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v17)+9)] := 3;
    begin D.Step(769); goto B769 end;
  B759:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Pool()+14;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v5)+9)] := 3;
    begin D.Step(769); goto B769 end;
  B769:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 <= 0);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(926); goto B926 end else begin D.Step(776); goto B776 end;
  B776:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 < 9);
    if v3=0 then begin D.Step(817); goto B817 end else begin D.Step(782); goto B782 end;
  B782:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    if (v4<0) or (v4>47) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(59);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (9));
    D.ResultWord(v6);
    begin D.Step(795); goto B795 end;
  B795:
    v1 := D.Argument();
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    if (v5<0) or (v5>47) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := LongInt(Int64(48) + (v7));
    v9 := LongInt(Int64(v8) + (1));
    D.Bytes[D.ByteIndex(v3,v5)] := Byte(v9);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) + (9));
    Inc(D.Words[D.Check(v11)],1);
    begin D.Step(926); goto B926 end;
  B817:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 < 80);
    if v3=0 then begin D.Step(884); goto B884 end else begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    if (v8<0) or (v8>47) then D.Trap('range');
    D.Bytes[D.ByteIndex(v6,v8)] := Byte(59);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (9));
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+9)];
    if (v14<0) or (v14>47) then D.Trap('range');
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+12)];
    v17 := KronosDivide(v16,10,kdDiv);
    v18 := LongInt(Int64(48) + (v17));
    D.Bytes[D.ByteIndex(v12,v14)] := Byte(v18);
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := LongInt(Int64(v19) + (9));
    Inc(D.Words[D.Check(v20)],1);
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+8)];
    v23 := D.Words[D.Check(D.Frame^)];
    v24 := D.Words[D.Check(Int64(v23)+9)];
    if (v24<0) or (v24>47) then D.Trap('range');
    v25 := D.Words[D.Check(D.Frame^)];
    v26 := D.Words[D.Check(Int64(v25)+12)];
    v27 := KronosDivide(v26,10,kdMod);
    v28 := LongInt(Int64(48) + (v27));
    D.Bytes[D.ByteIndex(v22,v24)] := Byte(v28);
    v29 := D.Words[D.Check(D.Frame^)];
    v30 := LongInt(Int64(v29) + (9));
    Inc(D.Words[D.Check(v30)],1);
    begin D.Step(926); goto B926 end;
  B884:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    if (v4<0) or (v4>47) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(59);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (9));
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    if (v10<0) or (v10>47) then D.Trap('range');
    D.Bytes[D.ByteIndex(v8,v10)] := Byte(56);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := LongInt(Int64(v11) + (9));
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+8)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+9)];
    if (v16<0) or (v16>47) then D.Trap('range');
    D.Bytes[D.ByteIndex(v14,v16)] := Byte(48);
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := LongInt(Int64(v17) + (9));
    Inc(D.Words[D.Check(v18)],1);
    begin D.Step(926); goto B926 end;
  B926:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    if (v4<0) or (v4>47) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(72);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (9));
    Inc(D.Words[D.Check(v6)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B941, B968, B971, B983, B1000, B1010, B1013, B1031, B1037, B1046;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      941: goto B941;
      968: goto B968;
      971: goto B971;
      983: goto B983;
      1000: goto B1000;
      1010: goto B1010;
      1013: goto B1013;
      1031: goto B1031;
      1037: goto B1037;
      1046: goto B1046;
    else D.Trap('invalid continuation') end;
  B941:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.Words[D.Check(Int64(v4)+0)] := 4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+13)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    D.Words[D.Check(Int64(v8)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v11)+9)] := 48;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+9)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := Ord(v13 >= v14);
    if v15=0 then begin D.Step(971); goto B971 end else begin D.Step(968); goto B968 end;
  B968:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(971); goto B971 end;
  B971:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1000); goto B1000 end else begin D.Step(983); goto B983 end;
  B983:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>47) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(983); goto B983 end else begin D.Step(1000); goto B1000 end;
  B1000:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+9)] := 48;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(1013); goto B1013 end else begin D.Step(1010); goto B1010 end;
  B1010:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(1013); goto B1013 end;
  B1013:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.Words[D.Check(Int64(v4)+5)] := 0;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.Words[D.Check(Int64(v6)+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+13)];
    D.ResultWord(v10);
    PC := 1031;
    D.Invoke(D.Target(5),2);
    Exit;
  B1031:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1046); goto B1046 end else begin D.Step(1037); goto B1037 end;
  B1037:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    Dec(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1000); goto B1000 end else begin D.Step(1046); goto B1046 end;
  B1046:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1050, B1082, B1088, B1095, B1101, B1112, B1116, B1121, B1124, B1134, B1135, B1137, B1142, B1145, B1151, B1152, B1155, B1158, B1161, B1164, B1167, B1170, B1173, B1176, B1187, B1198, B1201, B1202, B1208, B1210, B1227, B1233, B1235, B1252, B1261, B1264, B1265, B1268, B1279, B1290, B1301, B1312, B1321, B1324, B1333, B1336, B1345, B1348, B1357, B1360, B1366, B1374, B1377, B1390, B1401, B1405, B1410, B1430, B1450, B1455, B1470, B1485, B1490, B1492, B1496, B1506, B1511, B1521, B1524, B1530, B1533, B1536, B1541, B1554, B1565, B1569, B1574, B1587, B1598, B1602, B1607, B1622, B1637, B1640, B1641, B1644, B1666;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1050: goto B1050;
      1082: goto B1082;
      1088: goto B1088;
      1095: goto B1095;
      1101: goto B1101;
      1112: goto B1112;
      1116: goto B1116;
      1121: goto B1121;
      1124: goto B1124;
      1134: goto B1134;
      1135: goto B1135;
      1137: goto B1137;
      1142: goto B1142;
      1145: goto B1145;
      1151: goto B1151;
      1152: goto B1152;
      1155: goto B1155;
      1158: goto B1158;
      1161: goto B1161;
      1164: goto B1164;
      1167: goto B1167;
      1170: goto B1170;
      1173: goto B1173;
      1176: goto B1176;
      1187: goto B1187;
      1198: goto B1198;
      1201: goto B1201;
      1202: goto B1202;
      1208: goto B1208;
      1210: goto B1210;
      1227: goto B1227;
      1233: goto B1233;
      1235: goto B1235;
      1252: goto B1252;
      1261: goto B1261;
      1264: goto B1264;
      1265: goto B1265;
      1268: goto B1268;
      1279: goto B1279;
      1290: goto B1290;
      1301: goto B1301;
      1312: goto B1312;
      1321: goto B1321;
      1324: goto B1324;
      1333: goto B1333;
      1336: goto B1336;
      1345: goto B1345;
      1348: goto B1348;
      1357: goto B1357;
      1360: goto B1360;
      1366: goto B1366;
      1374: goto B1374;
      1377: goto B1377;
      1390: goto B1390;
      1401: goto B1401;
      1405: goto B1405;
      1410: goto B1410;
      1430: goto B1430;
      1450: goto B1450;
      1455: goto B1455;
      1470: goto B1470;
      1485: goto B1485;
      1490: goto B1490;
      1492: goto B1492;
      1496: goto B1496;
      1506: goto B1506;
      1511: goto B1511;
      1521: goto B1521;
      1524: goto B1524;
      1530: goto B1530;
      1533: goto B1533;
      1536: goto B1536;
      1541: goto B1541;
      1554: goto B1554;
      1565: goto B1565;
      1569: goto B1569;
      1574: goto B1574;
      1587: goto B1587;
      1598: goto B1598;
      1602: goto B1602;
      1607: goto B1607;
      1622: goto B1622;
      1637: goto B1637;
      1640: goto B1640;
      1641: goto B1641;
      1644: goto B1644;
      1666: goto B1666;
    else D.Trap('invalid continuation') end;
  B1050:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+52;
    D.Words[D.Check(D.Frame^+18)] := v4;
    v5 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+13)] := v6;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    v7 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(1088); goto B1088 end else begin D.Step(1082); goto B1082 end;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(1088); goto B1088 end;
  B1088:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1101); goto B1101 end else begin D.Step(1095); goto B1095 end;
  B1095:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(1101); goto B1101 end;
  B1101:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((v2>=0) and (v2<=44));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1640); goto B1640 end else begin D.Step(1112); goto B1112 end;
  B1112:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1116:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1124); goto B1124 end else begin D.Step(1121); goto B1121 end;
  B1121:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1124:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1134:
    PC := 1135;
    D.Enter(3,D.Frame^);
    Exit;
  B1135:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1137:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1145); goto B1145 end else begin D.Step(1142); goto B1142 end;
  B1142:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 1151;
    D.Enter(7,D.Frame^);
    Exit;
  B1151:
    D.ReturnFrame();
    Exit;
  B1152:
    D.ResultWord(65);
    PC := 1155;
    D.Enter(9,D.Frame^);
    Exit;
  B1155:
    begin D.Step(1644); goto B1644 end;
  B1158:
    D.ResultWord(66);
    PC := 1161;
    D.Enter(9,D.Frame^);
    Exit;
  B1161:
    begin D.Step(1644); goto B1644 end;
  B1164:
    D.ResultWord(67);
    PC := 1167;
    D.Enter(9,D.Frame^);
    Exit;
  B1167:
    begin D.Step(1644); goto B1644 end;
  B1170:
    D.ResultWord(68);
    PC := 1173;
    D.Enter(9,D.Frame^);
    Exit;
  B1173:
    begin D.Step(1644); goto B1644 end;
  B1176:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+15;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(1644); goto B1644 end;
  B1187:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+16;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+9)] := 4;
    begin D.Step(1644); goto B1644 end;
  B1198:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1201;
    D.Enter(12,D.Frame^);
    Exit;
  B1201:
    D.ReturnFrame();
    Exit;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(7) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1210); goto B1210 end else begin D.Step(1208); goto B1208 end;
  B1208:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1210); goto B1210 end;
  B1210:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+18;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Check(Int64(v5)+48);
    D.Bytes[D.ByteIndex(v4,1)] := Byte(v6);
    begin D.Step(1644); goto B1644 end;
  B1227:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(7) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1235); goto B1235 end else begin D.Step(1233); goto B1233 end;
  B1233:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1235); goto B1235 end;
  B1235:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+19;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Check(Int64(v5)+48);
    D.Bytes[D.ByteIndex(v4,1)] := Byte(v6);
    begin D.Step(1644); goto B1644 end;
  B1252:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 155;
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.ResultWord(88);
    PC := 1261;
    D.Enter(10,D.Frame^);
    Exit;
  B1261:
    begin D.Step(1644); goto B1644 end;
  B1264:
    PC := 1265;
    D.Enter(11,D.Frame^);
    Exit;
  B1265:
    begin D.Step(1644); goto B1644 end;
  B1268:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+20;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+9)] := 5;
    begin D.Step(1644); goto B1644 end;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+22;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(1644); goto B1644 end;
  B1290:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+23;
    D.ForwardWords(v1,v2,3);
    D.Words[D.Check(D.Frame^+9)] := 9;
    begin D.Step(1644); goto B1644 end;
  B1301:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+26;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+9)] := 7;
    begin D.Step(1644); goto B1644 end;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 155;
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.ResultWord(64);
    PC := 1321;
    D.Enter(10,D.Frame^);
    Exit;
  B1321:
    begin D.Step(1644); goto B1644 end;
  B1324:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 155;
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.ResultWord(80);
    PC := 1333;
    D.Enter(10,D.Frame^);
    Exit;
  B1333:
    begin D.Step(1644); goto B1644 end;
  B1336:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 155;
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.ResultWord(76);
    PC := 1345;
    D.Enter(10,D.Frame^);
    Exit;
  B1345:
    begin D.Step(1644); goto B1644 end;
  B1348:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 155;
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.ResultWord(77);
    PC := 1357;
    D.Enter(10,D.Frame^);
    Exit;
  B1357:
    begin D.Step(1644); goto B1644 end;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    PC := 1366;
    D.Invoke(D.Target(5),1);
    Exit;
  B1366:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+19)] := v2;
    begin D.Step(1644); goto B1644 end;
  B1374:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(1390); goto B1390 end else begin D.Step(1377); goto B1377 end;
  B1377:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+28;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v3)+16)] := 1;
    begin D.Step(1401); goto B1401 end;
  B1390:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+30;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v3)+16)] := 0;
    begin D.Step(1401); goto B1401 end;
  B1401:
    D.Words[D.Check(D.Frame^+9)] := 5;
    begin D.Step(1644); goto B1644 end;
  B1405:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1410); goto B1410 end;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+32;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+9)] := 4;
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v3)+18)] := 0;
    v4 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v4)+22)] := 0;
    begin D.Step(1644); goto B1644 end;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+34;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 3;
    v4 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v4)+18)] := 1;
    v5 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v5)+22)] := 1;
    begin D.Step(1644); goto B1644 end;
  B1450:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1470); goto B1470 end else begin D.Step(1455); goto B1455 end;
  B1455:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+35;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+9)] := 4;
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v3)+24)] := 0;
    begin D.Step(1644); goto B1644 end;
  B1470:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+37;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 3;
    v4 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v4)+24)] := 1;
    begin D.Step(1644); goto B1644 end;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1492); goto B1492 end else begin D.Step(1490); goto B1490 end;
  B1490:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1492); goto B1492 end;
  B1492:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1506); goto B1506 end else begin D.Step(1496); goto B1496 end;
  B1496:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+38;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+9)] := 4;
    begin D.Step(1524); goto B1524 end;
  B1506:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1521); goto B1521 end else begin D.Step(1511); goto B1511 end;
  B1511:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+40;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(1524); goto B1524 end;
  B1521:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1524:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    begin D.Step(1644); goto B1644 end;
  B1530:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1533:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1536:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1554); goto B1554 end else begin D.Step(1541); goto B1541 end;
  B1541:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+41;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v3)+17)] := 0;
    begin D.Step(1565); goto B1565 end;
  B1554:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+43;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v3)+17)] := 1;
    begin D.Step(1565); goto B1565 end;
  B1565:
    D.Words[D.Check(D.Frame^+9)] := 4;
    begin D.Step(1644); goto B1644 end;
  B1569:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1587); goto B1587 end else begin D.Step(1574); goto B1574 end;
  B1574:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+45;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v3)+21)] := 0;
    begin D.Step(1598); goto B1598 end;
  B1587:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+47;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v3)+21)] := 1;
    begin D.Step(1598); goto B1598 end;
  B1598:
    D.Words[D.Check(D.Frame^+9)] := 4;
    begin D.Step(1644); goto B1644 end;
  B1602:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1622); goto B1622 end else begin D.Step(1607); goto B1607 end;
  B1607:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+49;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+9)] := 4;
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v3)+20)] := 0;
    begin D.Step(1644); goto B1644 end;
  B1622:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+51;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 3;
    v4 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v4)+20)] := 1;
    begin D.Step(1644); goto B1644 end;
  B1637:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1640:
    v1 := D.Argument();
    begin D.Step(1641); goto B1641 end;
  B1641:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1644:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v4)+5)] := 0;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v9);
    PC := 1666;
    D.Invoke(D.Target(5),2);
    Exit;
  B1666:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1669, B1694, B1697, B1714, B1717, B1718, B1722;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1669: goto B1669;
      1694: goto B1694;
      1697: goto B1697;
      1714: goto B1714;
      1717: goto B1717;
      1718: goto B1718;
      1722: goto B1722;
    else D.Trap('invalid continuation') end;
  B1669:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+97;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := v6 and (255);
    v8 := Ord((v7>=0) and (v7<=7));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(1717); goto B1717 end else begin D.Step(1694); goto B1694 end;
  B1694:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1697:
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
    PC := 1714;
    D.Enter(5,D.Frame^);
    Exit;
  B1714:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B1717:
    v1 := D.Argument();
    begin D.Step(1718); goto B1718 end;
  B1718:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1722;
    D.Invoke(D.Target(5),2);
    Exit;
  B1722:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1723, B1759;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1723: goto B1723;
      1759: goto B1759;
    else D.Trap('invalid continuation') end;
  B1723:
    D.Reserve(3);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+105;
    D.ForwardWords(v2,v3,2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+5)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+6)] := 5;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v11);
    PC := 1759;
    D.Invoke(D.Target(5),2);
    Exit;
  B1759:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 14;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+7)] := 1;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+8)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+9)] := 0;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+10)] := 0;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+11)] := 0;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+13)] := 0;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v13)+14)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1797, B1806;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1797: goto B1797;
      1806: goto B1806;
    else D.Trap('invalid continuation') end;
  B1797:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1806;
    D.Enter(15,D.Frame^);
    Exit;
  B1806:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1808, B1820, B1831, B1833, B1840, B1851, B1853, B1860, B1871, B1873, B1880, B1891, B1893, B1900, B1911, B1913, B1920, B1931, B1933, B1940, B1951, B1953;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1808: goto B1808;
      1820: goto B1820;
      1831: goto B1831;
      1833: goto B1833;
      1840: goto B1840;
      1851: goto B1851;
      1853: goto B1853;
      1860: goto B1860;
      1871: goto B1871;
      1873: goto B1873;
      1880: goto B1880;
      1891: goto B1891;
      1893: goto B1893;
      1900: goto B1900;
      1911: goto B1911;
      1913: goto B1913;
      1920: goto B1920;
      1931: goto B1931;
      1933: goto B1933;
      1940: goto B1940;
      1951: goto B1951;
      1953: goto B1953;
    else D.Trap('invalid continuation') end;
  B1808:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v4 <> v6);
    if v7=0 then begin D.Step(1833); goto B1833 end else begin D.Step(1820); goto B1820 end;
  B1820:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1831;
    D.Enter(16,v4);
    Exit;
  B1831:
    D.Release(1);
    begin D.Step(1833); goto B1833 end;
  B1833:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1853); goto B1853 end else begin D.Step(1840); goto B1840 end;
  B1840:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1851;
    D.Enter(16,v4);
    Exit;
  B1851:
    D.Release(1);
    begin D.Step(1853); goto B1853 end;
  B1853:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1873); goto B1873 end else begin D.Step(1860); goto B1860 end;
  B1860:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1871;
    D.Enter(16,v4);
    Exit;
  B1871:
    D.Release(1);
    begin D.Step(1873); goto B1873 end;
  B1873:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1893); goto B1893 end else begin D.Step(1880); goto B1880 end;
  B1880:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(11);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1891;
    D.Enter(16,v4);
    Exit;
  B1891:
    D.Release(1);
    begin D.Step(1893); goto B1893 end;
  B1893:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1913); goto B1913 end else begin D.Step(1900); goto B1900 end;
  B1900:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1911;
    D.Enter(16,v4);
    Exit;
  B1911:
    D.Release(1);
    begin D.Step(1913); goto B1913 end;
  B1913:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1933); goto B1933 end else begin D.Step(1920); goto B1920 end;
  B1920:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1931;
    D.Enter(16,v4);
    Exit;
  B1931:
    D.Release(1);
    begin D.Step(1933); goto B1933 end;
  B1933:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1953); goto B1953 end else begin D.Step(1940); goto B1940 end;
  B1940:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1951;
    D.Enter(16,v4);
    Exit;
  B1951:
    D.Release(1);
    begin D.Step(1953); goto B1953 end;
  B1953:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1954, B1989;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1954: goto B1954;
      1989: goto B1989;
    else D.Trap('invalid continuation') end;
  B1954:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    D.Words[D.Check(Int64(v5)+0)] := 4;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+14)];
    D.Words[D.Check(Int64(v9)+1)] := 0;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+14)];
    D.Words[D.Check(Int64(v11)+5)] := 0;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+14)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+8)];
    D.Words[D.Check(Int64(v13)+4)] := v15;
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+14)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v17)+6)] := v18;
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+14)];
    D.ResultWord(v20);
    PC := 1989;
    D.Invoke(D.Target(5),2);
    Exit;
  B1989:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1990, B2023, B2029, B2036, B2042, B2051, B2055, B2056, B2058, B2063, B2066, B2079, B2084, B2087, B2098, B2100, B2105, B2107, B2113, B2116, B2122, B2128, B2133, B2139, B2142, B2147, B2149, B2164, B2170, B2180, B2182, B2187, B2193, B2199, B2202, B2205, B2210, B2213, B2215, B2218, B2233, B2238, B2241, B2243, B2246, B2261, B2262, B2265;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1990: goto B1990;
      2023: goto B2023;
      2029: goto B2029;
      2036: goto B2036;
      2042: goto B2042;
      2051: goto B2051;
      2055: goto B2055;
      2056: goto B2056;
      2058: goto B2058;
      2063: goto B2063;
      2066: goto B2066;
      2079: goto B2079;
      2084: goto B2084;
      2087: goto B2087;
      2098: goto B2098;
      2100: goto B2100;
      2105: goto B2105;
      2107: goto B2107;
      2113: goto B2113;
      2116: goto B2116;
      2122: goto B2122;
      2128: goto B2128;
      2133: goto B2133;
      2139: goto B2139;
      2142: goto B2142;
      2147: goto B2147;
      2149: goto B2149;
      2164: goto B2164;
      2170: goto B2170;
      2180: goto B2180;
      2182: goto B2182;
      2187: goto B2187;
      2193: goto B2193;
      2199: goto B2199;
      2202: goto B2202;
      2205: goto B2205;
      2210: goto B2210;
      2213: goto B2213;
      2215: goto B2215;
      2218: goto B2218;
      2233: goto B2233;
      2238: goto B2238;
      2241: goto B2241;
      2243: goto B2243;
      2246: goto B2246;
      2261: goto B2261;
      2262: goto B2262;
      2265: goto B2265;
    else D.Trap('invalid continuation') end;
  B1990:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+107;
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v6 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+14)] := v6;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v7 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(2029); goto B2029 end else begin D.Step(2023); goto B2023 end;
  B2023:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(2029); goto B2029 end;
  B2029:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(2042); goto B2042 end else begin D.Step(2036); goto B2036 end;
  B2036:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(2042); goto B2042 end;
  B2042:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((v2>=0) and (v2<=14));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2261); goto B2261 end else begin D.Step(2051); goto B2051 end;
  B2051:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2055:
    PC := 2056;
    D.Enter(14,D.Frame^);
    Exit;
  B2056:
    begin D.Step(2265); goto B2265 end;
  B2058:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2066); goto B2066 end else begin D.Step(2063); goto B2063 end;
  B2063:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B2066:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    begin D.Step(2265); goto B2265 end;
  B2079:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2087); goto B2087 end else begin D.Step(2084); goto B2084 end;
  B2084:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B2087:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.ResultWord(v3);
    PC := 2098;
    D.Enter(17,D.Frame^);
    Exit;
  B2098:
    begin D.Step(2265); goto B2265 end;
  B2100:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2107); goto B2107 end else begin D.Step(2105); goto B2105 end;
  B2105:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2107); goto B2107 end;
  B2107:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    begin D.Step(2265); goto B2265 end;
  B2113:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2122); goto B2122 end else begin D.Step(2116); goto B2116 end;
  B2116:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    begin D.Step(2265); goto B2265 end;
  B2122:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    begin D.Step(2265); goto B2265 end;
  B2128:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2265); goto B2265 end else begin D.Step(2133); goto B2133 end;
  B2133:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(2265); goto B2265 end;
  B2139:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B2142:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2149); goto B2149 end else begin D.Step(2147); goto B2147 end;
  B2147:
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(2149); goto B2149 end;
  B2149:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+18)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2265); goto B2265 end else begin D.Step(2164); goto B2164 end;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(1);
    PC := 2170;
    D.Enter(18,D.Frame^);
    Exit;
  B2170:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2164); goto B2164 end else begin D.Step(2180); goto B2180 end;
  B2180:
    begin D.Step(2265); goto B2265 end;
  B2182:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2193); goto B2193 end else begin D.Step(2187); goto B2187 end;
  B2187:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    begin D.Step(2265); goto B2265 end;
  B2193:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(2265); goto B2265 end;
  B2199:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B2202:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B2205:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2213); goto B2213 end end else begin D.Step(2210); goto B2210 end;
  B2210:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(2213); goto B2213 end;
  B2213:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2218); goto B2218 end else begin D.Step(2215); goto B2215 end;
  B2215:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B2218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.ExternalWord(D.Target(5),2);
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.ForwardWords(v4,v5,64);
    begin D.Step(2265); goto B2265 end;
  B2233:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2241); goto B2241 end end else begin D.Step(2238); goto B2238 end;
  B2238:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(2241); goto B2241 end;
  B2241:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2246); goto B2246 end else begin D.Step(2243); goto B2243 end;
  B2243:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B2246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.ExternalWord(D.Target(5),2);
    D.ForwardWords(v3,v4,64);
    begin D.Step(2265); goto B2265 end;
  B2261:
    v1 := D.Argument();
    begin D.Step(2262); goto B2262 end;
  B2262:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B2265:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2267, B2297, B2300, B2317, B2320, B2327, B2330, B2334, B2335, B2336, B2340;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2267: goto B2267;
      2297: goto B2297;
      2300: goto B2300;
      2317: goto B2317;
      2320: goto B2320;
      2327: goto B2327;
      2330: goto B2330;
      2334: goto B2334;
      2335: goto B2335;
      2336: goto B2336;
      2340: goto B2340;
    else D.Trap('invalid continuation') end;
  B2267:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+122;
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := v7 and (255);
    v9 := Ord((v8>=0) and (v8<=7));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(2335); goto B2335 end else begin D.Step(2297); goto B2297 end;
  B2297:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := SarLongInt(v8,8 and 31);
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 2317;
    D.Enter(15,D.Frame^);
    Exit;
  B2317:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B2320:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2330); goto B2330 end else begin D.Step(2327); goto B2327 end;
  B2327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    begin D.Step(2330); goto B2330 end;
  B2330:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2334;
    D.Invoke(D.Target(5),2);
    Exit;
  B2334:
    D.ReturnFrame();
    Exit;
  B2335:
    v1 := D.Argument();
    begin D.Step(2336); goto B2336 end;
  B2336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2340;
    D.Invoke(D.Target(5),2);
    Exit;
  B2340:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2341, B2357, B2361, B2365, B2371, B2404, B2410, B2414, B2445, B2451, B2455, B2488, B2494, B2498, B2504, B2505;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2341: goto B2341;
      2357: goto B2357;
      2361: goto B2361;
      2365: goto B2365;
      2371: goto B2371;
      2404: goto B2404;
      2410: goto B2410;
      2414: goto B2414;
      2445: goto B2445;
      2451: goto B2451;
      2455: goto B2455;
      2488: goto B2488;
      2494: goto B2494;
      2498: goto B2498;
      2504: goto B2504;
      2505: goto B2505;
    else D.Trap('invalid continuation') end;
  B2341:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2357;
    D.Invoke(D.Target(5),5);
    Exit;
  B2357:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(2365); goto B2365 end else begin D.Step(2361); goto B2361 end;
  B2361:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2365:
    v1 := D.Token(5,6);
    D.ResultWord(v1);
    PC := 2371;
    D.Invoke(D.Target(7),6);
    Exit;
  B2371:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+130;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(48) + (v4));
    D.Bytes[D.ByteIndex(v3,3)] := Byte(v5);
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 7;
    v8 := D.Pool()+132;
    v9 := D.Token(0,13);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v9);
    PC := 2404;
    D.Invoke(D.Target(3),33);
    Exit;
  B2404:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(2414); goto B2414 end else begin D.Step(2410); goto B2410 end;
  B2410:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2414:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+133;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(48) + (v4));
    D.Bytes[D.ByteIndex(v3,6)] := Byte(v5);
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Token(0,13);
    D.ResultWord(v8);
    D.ResultWord(7);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v9);
    PC := 2445;
    D.Invoke(D.Target(3),33);
    Exit;
  B2445:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(2455); goto B2455 end else begin D.Step(2451); goto B2451 end;
  B2451:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2455:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+135;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(48) + (v4));
    D.Bytes[D.ByteIndex(v3,3)] := Byte(v5);
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 7;
    v8 := D.Pool()+137;
    v9 := D.Token(0,19);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v9);
    PC := 2488;
    D.Invoke(D.Target(3),33);
    Exit;
  B2488:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(2498); goto B2498 end else begin D.Step(2494); goto B2494 end;
  B2494:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2498:
    v1 := D.Words[D.Global(3)];
    v2 := D.Token(0,1);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    PC := 2504;
    D.Enter(3,D.Frame^);
    Exit;
  B2504:
    PC := 2505;
    D.Enter(14,D.Frame^);
    Exit;
  B2505:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2506;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2506: goto B2506;
    else D.Trap('invalid continuation') end;
  B2506:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(Int64(v4)+0)] := 65392;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v6)+0)] := 48;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2522, B2543, B2549, B2551, B2552, B2566, B2570, B2572, B2573, B2583, B2587, B2589, B2590, B2600, B2604, B2606, B2607;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2522: goto B2522;
      2543: goto B2543;
      2549: goto B2549;
      2551: goto B2551;
      2552: goto B2552;
      2566: goto B2566;
      2570: goto B2570;
      2572: goto B2572;
      2573: goto B2573;
      2583: goto B2583;
      2587: goto B2587;
      2589: goto B2589;
      2590: goto B2590;
      2600: goto B2600;
      2604: goto B2604;
      2606: goto B2606;
      2607: goto B2607;
    else D.Trap('invalid continuation') end;
  B2522:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.ExternalWord(D.Target(7),1);
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Check(D.Frame^+8);
    D.ResultWord(v6);
    D.ResultWord(4);
    D.ResultWord(v7);
    PC := 2543;
    D.Invoke(D.Target(7),1);
    Exit;
  B2543:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2552); goto B2552 end else begin D.Step(2549); goto B2549 end;
  B2549:
    PC := 2551;
    D.Enter(22,D.Frame^);
    Exit;
  B2551:
    D.ReturnFrame();
    Exit;
  B2552:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2566;
    D.Invoke(D.Target(9),15);
    Exit;
  B2566:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2573); goto B2573 end else begin D.Step(2570); goto B2570 end;
  B2570:
    PC := 2572;
    D.Enter(22,D.Frame^);
    Exit;
  B2572:
    D.ReturnFrame();
    Exit;
  B2573:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2583;
    D.Invoke(D.Target(9),15);
    Exit;
  B2583:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2590); goto B2590 end else begin D.Step(2587); goto B2587 end;
  B2587:
    PC := 2589;
    D.Enter(22,D.Frame^);
    Exit;
  B2589:
    D.ReturnFrame();
    Exit;
  B2590:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2600;
    D.Invoke(D.Target(9),15);
    Exit;
  B2600:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2607); goto B2607 end else begin D.Step(2604); goto B2604 end;
  B2604:
    PC := 2606;
    D.Enter(22,D.Frame^);
    Exit;
  B2606:
    D.ReturnFrame();
    Exit;
  B2607:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2608, B2613, B2627, B2637, B2638, B2646, B2653, B2661, B2673, B2674, B2689, B2696, B2705, B2716, B2728, B2730;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2608: goto B2608;
      2613: goto B2613;
      2627: goto B2627;
      2637: goto B2637;
      2638: goto B2638;
      2646: goto B2646;
      2653: goto B2653;
      2661: goto B2661;
      2673: goto B2673;
      2674: goto B2674;
      2689: goto B2689;
      2696: goto B2696;
      2705: goto B2705;
      2716: goto B2716;
      2728: goto B2728;
      2730: goto B2730;
    else D.Trap('invalid continuation') end;
  B2608:
    D.Reserve(2);
    PC := 2613;
    D.Invoke(D.Target(5),3);
    Exit;
  B2613:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := v1 and not (32);
    v3 := LongInt(Int64(v2) - (65));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(15) shr (v3 and 31)));
    if v4=0 then begin D.Step(2638); goto B2638 end else begin D.Step(2627); goto B2627 end;
  B2627:
    v1 := D.Pool()+138;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 2637;
    D.Invoke(D.Target(5),4);
    Exit;
  B2637:
    D.ReturnFrame();
    Exit;
  B2638:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (48));
    D.Words[D.Check(D.Frame^+4)] := v2;
    PC := 2646;
    D.Invoke(D.Target(5),3);
    Exit;
  B2646:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 126);
    if v2=0 then begin D.Step(2674); goto B2674 end else begin D.Step(2653); goto B2653 end;
  B2653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(63) shr (v2 and 31)));
    if v3=0 then begin D.Step(2674); goto B2674 end else begin D.Step(2661); goto B2661 end;
  B2661:
    v1 := D.Pool()+139;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>5) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    D.ResultWord(v4);
    PC := 2673;
    D.Invoke(D.Target(5),4);
    Exit;
  B2673:
    D.ReturnFrame();
    Exit;
  B2674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (48));
    v6 := LongInt(Int64(v5) - (17));
    D.Words[D.Check(D.Frame^+4)] := v6;
    PC := 2689;
    D.Invoke(D.Target(5),3);
    Exit;
  B2689:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 = 126);
    if v2=0 then begin D.Step(2730); goto B2730 end else begin D.Step(2696); goto B2696 end;
  B2696:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(262143) shr (v1 and 31)));
    if v2=0 then begin D.Step(2730); goto B2730 end else begin D.Step(2705); goto B2705 end;
  B2705:
    v1 := D.Pool()+141;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>17) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 2716;
    D.Invoke(D.Target(5),4);
    Exit;
  B2716:
    v1 := D.Pool()+141;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>17) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(2730); goto B2730 end else begin D.Step(2728); goto B2728 end;
  B2728:
    D.ResultWord(0);
    PC := 2730;
    D.Enter(2,D.Frame^);
    Exit;
  B2730:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2731, B2740, B2751, B2754, B2759, B2760, B2765, B2767, B2768, B2773, B2775, B2776, B2780, B2782, B2783, B2788, B2789, B2794, B2795, B2800, B2801, B2806, B2807, B2812, B2813, B2818, B2819, B2824, B2825, B2838, B2839, B2840;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2731: goto B2731;
      2740: goto B2740;
      2751: goto B2751;
      2754: goto B2754;
      2759: goto B2759;
      2760: goto B2760;
      2765: goto B2765;
      2767: goto B2767;
      2768: goto B2768;
      2773: goto B2773;
      2775: goto B2775;
      2776: goto B2776;
      2780: goto B2780;
      2782: goto B2782;
      2783: goto B2783;
      2788: goto B2788;
      2789: goto B2789;
      2794: goto B2794;
      2795: goto B2795;
      2800: goto B2800;
      2801: goto B2801;
      2806: goto B2806;
      2807: goto B2807;
      2812: goto B2812;
      2813: goto B2813;
      2818: goto B2818;
      2819: goto B2819;
      2824: goto B2824;
      2825: goto B2825;
      2838: goto B2838;
      2839: goto B2839;
      2840: goto B2840;
    else D.Trap('invalid continuation') end;
  B2731:
    D.Reserve(2);
    v1 := D.Pool()+149;
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 2740;
    D.Invoke(D.Target(5),3);
    Exit;
  B2740:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) - (65));
    v3 := Ord((v2>=0) and (v2<=56));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2839); goto B2839 end else begin D.Step(2751); goto B2751 end;
  B2751:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2754:
    D.ResultWord(139);
    PC := 2759;
    D.Invoke(D.Target(5),4);
    Exit;
  B2759:
    D.ReturnFrame();
    Exit;
  B2760:
    D.ResultWord(24);
    PC := 2765;
    D.Invoke(D.Target(5),4);
    Exit;
  B2765:
    D.ResultWord(2);
    PC := 2767;
    D.Enter(2,D.Frame^);
    Exit;
  B2767:
    D.ReturnFrame();
    Exit;
  B2768:
    D.ResultWord(21);
    PC := 2773;
    D.Invoke(D.Target(5),4);
    Exit;
  B2773:
    D.ResultWord(1);
    PC := 2775;
    D.Enter(2,D.Frame^);
    Exit;
  B2775:
    D.ReturnFrame();
    Exit;
  B2776:
    D.ResultWord(3);
    PC := 2780;
    D.Invoke(D.Target(5),4);
    Exit;
  B2780:
    D.ResultWord(0);
    PC := 2782;
    D.Enter(2,D.Frame^);
    Exit;
  B2782:
    D.ReturnFrame();
    Exit;
  B2783:
    D.ResultWord(154);
    PC := 2788;
    D.Invoke(D.Target(5),4);
    Exit;
  B2788:
    D.ReturnFrame();
    Exit;
  B2789:
    D.ResultWord(155);
    PC := 2794;
    D.Invoke(D.Target(5),4);
    Exit;
  B2794:
    D.ReturnFrame();
    Exit;
  B2795:
    D.ResultWord(156);
    PC := 2800;
    D.Invoke(D.Target(5),4);
    Exit;
  B2800:
    D.ReturnFrame();
    Exit;
  B2801:
    D.ResultWord(157);
    PC := 2806;
    D.Invoke(D.Target(5),4);
    Exit;
  B2806:
    D.ReturnFrame();
    Exit;
  B2807:
    D.ResultWord(45);
    PC := 2812;
    D.Invoke(D.Target(5),4);
    Exit;
  B2812:
    D.ReturnFrame();
    Exit;
  B2813:
    D.ResultWord(43);
    PC := 2818;
    D.Invoke(D.Target(5),4);
    Exit;
  B2818:
    D.ReturnFrame();
    Exit;
  B2819:
    D.ResultWord(136);
    PC := 2824;
    D.Invoke(D.Target(5),4);
    Exit;
  B2824:
    D.ReturnFrame();
    Exit;
  B2825:
    v1 := D.Pool()+146;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (112));
    if (v3<0) or (v3>9) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    D.ResultWord(v4);
    PC := 2838;
    D.Invoke(D.Target(5),4);
    Exit;
  B2838:
    D.ReturnFrame();
    Exit;
  B2839:
    v1 := D.Argument();
    begin D.Step(2840); goto B2840 end;
  B2840:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2841, B2848, B2853, B2859, B2869, B2873, B2877, B2881, B2891, B2897, B2908, B2918, B2924, B2933, B2938, B2940, B2942, B2948, B2950, B2952, B2958, B2960, B2964;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2841: goto B2841;
      2848: goto B2848;
      2853: goto B2853;
      2859: goto B2859;
      2869: goto B2869;
      2873: goto B2873;
      2877: goto B2877;
      2881: goto B2881;
      2891: goto B2891;
      2897: goto B2897;
      2908: goto B2908;
      2918: goto B2918;
      2924: goto B2924;
      2933: goto B2933;
      2938: goto B2938;
      2940: goto B2940;
      2942: goto B2942;
      2948: goto B2948;
      2950: goto B2950;
      2952: goto B2952;
      2958: goto B2958;
      2960: goto B2960;
      2964: goto B2964;
    else D.Trap('invalid continuation') end;
  B2841:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2853); goto B2853 end else begin D.Step(2848); goto B2848 end;
  B2848:
    D.Words[D.Check(D.Frame^+4)] := 95;
    begin D.Step(2933); goto B2933 end;
  B2853:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(2877); goto B2877 end else begin D.Step(2859); goto B2859 end;
  B2859:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(1) - (v3));
    D.Words[D.Check(Int64(v1)+8)] := v4;
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=0 then begin D.Step(2873); goto B2873 end else begin D.Step(2869); goto B2869 end;
  B2869:
    D.Words[D.Check(D.Frame^+4)] := 14;
    begin D.Step(2933); goto B2933 end;
  B2873:
    D.Words[D.Check(D.Frame^+4)] := 15;
    begin D.Step(2933); goto B2933 end;
  B2877:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(2908); goto B2908 end else begin D.Step(2881); goto B2881 end;
  B2881:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (45));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2933); goto B2933 end else begin D.Step(2891); goto B2891 end;
  B2891:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 82);
    if v2=0 then begin D.Step(2933); goto B2933 end else begin D.Step(2897); goto B2897 end;
  B2897:
    v1 := D.Pool()+206;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>82) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(2933); goto B2933 end;
  B2908:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (91));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2933); goto B2933 end else begin D.Step(2918); goto B2918 end;
  B2918:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 36);
    if v2=0 then begin D.Step(2933); goto B2933 end else begin D.Step(2924); goto B2924 end;
  B2924:
    v1 := D.Pool()+227;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>36) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(2933); goto B2933 end;
  B2933:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(2942); goto B2942 end else begin D.Step(2938); goto B2938 end;
  B2938:
    D.ResultWord(0);
    PC := 2940;
    D.Enter(2,D.Frame^);
    Exit;
  B2940:
    begin D.Step(2960); goto B2960 end;
  B2942:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 21);
    if v2=0 then begin D.Step(2952); goto B2952 end else begin D.Step(2948); goto B2948 end;
  B2948:
    D.ResultWord(1);
    PC := 2950;
    D.Enter(2,D.Frame^);
    Exit;
  B2950:
    begin D.Step(2960); goto B2960 end;
  B2952:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 24);
    if v2=0 then begin D.Step(2960); goto B2960 end else begin D.Step(2958); goto B2958 end;
  B2958:
    D.ResultWord(2);
    PC := 2960;
    D.Enter(2,D.Frame^);
    Exit;
  B2960:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2964;
    D.Invoke(D.Target(5),4);
    Exit;
  B2964:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2965, B2967, B2970, B2975, B2979, B2981, B2987, B2989, B2991, B2997, B2999, B3001, B3004;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2965: goto B2965;
      2967: goto B2967;
      2970: goto B2970;
      2975: goto B2975;
      2979: goto B2979;
      2981: goto B2981;
      2987: goto B2987;
      2989: goto B2989;
      2991: goto B2991;
      2997: goto B2997;
      2999: goto B2999;
      3001: goto B3001;
      3004: goto B3004;
    else D.Trap('invalid continuation') end;
  B2965:
    D.Reserve(1);
    begin D.Step(2967); goto B2967 end;
  B2967:
    PC := 2970;
    D.Invoke(D.Target(5),3);
    Exit;
  B2970:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    if v3=0 then begin D.Step(2981); goto B2981 end else begin D.Step(2975); goto B2975 end;
  B2975:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2979;
    D.Invoke(D.Target(5),4);
    Exit;
  B2979:
    begin D.Step(2967); goto B2967 end;
  B2981:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 155);
    if v2=0 then begin D.Step(2991); goto B2991 end else begin D.Step(2987); goto B2987 end;
  B2987:
    PC := 2989;
    D.Enter(23,D.Frame^);
    Exit;
  B2989:
    begin D.Step(2967); goto B2967 end;
  B2991:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 143);
    if v2=0 then begin D.Step(3001); goto B3001 end else begin D.Step(2997); goto B2997 end;
  B2997:
    PC := 2999;
    D.Enter(24,D.Frame^);
    Exit;
  B2999:
    begin D.Step(2967); goto B2967 end;
  B3001:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3004;
    D.Enter(25,D.Frame^);
    Exit;
  B3004:
    begin D.Step(2967); goto B2967 end;
  end;
  procedure Routine0;
  label B3006, B3014, B3019, B3025;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3006: goto B3006;
      3014: goto B3014;
      3019: goto B3019;
      3025: goto B3025;
    else D.Trap('invalid continuation') end;
  B3006:
    v1 := D.Global(5);
    v2 := D.Global(6);
    v3 := D.Global(7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3014;
    D.Enter(21,D.Frame^);
    Exit;
  B3014:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3019;
    D.Enter(20,D.Frame^);
    Exit;
  B3019:
    v1 := D.Token(0,26);
    D.ResultWord(v1);
    PC := 3025;
    D.Invoke(D.Target(5),8);
    Exit;
  B3025:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    108..108: Routine1;
    110..120: Routine2;
    121..133: Routine4;
    141..245: Routine3;
    267..278: Routine6;
    281..311: Routine8;
    313..463: Routine7;
    465..556: Routine9;
    568..667: Routine10;
    681..926: Routine11;
    941..1046: Routine12;
    1050..1666: Routine5;
    1669..1722: Routine13;
    1723..1759: Routine14;
    1797..1806: Routine16;
    1808..1953: Routine17;
    1954..1989: Routine18;
    1990..2265: Routine15;
    2267..2340: Routine19;
    2341..2505: Routine20;
    2506..2506: Routine22;
    2522..2607: Routine21;
    2608..2730: Routine23;
    2731..2840: Routine24;
    2841..2964: Routine25;
    2965..3004: Routine26;
    3006..3025: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

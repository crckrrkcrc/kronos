unit ExAot284_TT2ANSI;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv_sem/TT2ANSI.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init284(var Image: TCodeModule);
procedure Run284(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init284(var Image: TCodeModule);
  const DataBytes: array[0..1131] of Byte = (
    84,84,50,65,78,83,73,0,43,45,43,0,43,43,43,0,43,45,43,0,155,63,0,0,155,48,63,0,155,48,48,63,
    0,0,0,0,27,91,65,0,27,91,66,0,27,91,67,0,27,91,68,0,27,91,72,0,27,91,50,53,72,0,0,0,
    27,74,0,0,27,91,75,0,27,89,32,32,0,0,0,0,27,91,50,53,59,49,72,10,0,0,0,0,27,91,49,84,
    0,0,0,0,83,3,0,0,101,3,0,0,104,3,0,0,37,4,0,0,37,4,0,0,37,4,0,0,37,4,0,0,
    37,4,0,0,5,4,0,0,24,4,0,0,27,4,0,0,33,4,0,0,37,4,0,0,37,4,0,0,37,4,0,0,
    37,4,0,0,37,4,0,0,119,3,0,0,129,3,0,0,149,3,0,0,139,3,0,0,159,3,0,0,169,3,0,0,
    183,3,0,0,201,3,0,0,37,4,0,0,179,3,0,0,219,3,0,0,241,3,0,0,251,3,0,0,37,4,0,0,
    37,4,0,0,37,4,0,0,37,4,0,0,37,4,0,0,37,4,0,0,37,4,0,0,37,4,0,0,37,4,0,0,
    30,4,0,0,37,4,0,0,37,4,0,0,37,4,0,0,18,4,0,0,21,4,0,0,118,4,0,0,118,4,0,0,
    118,4,0,0,114,4,0,0,114,4,0,0,114,4,0,0,114,4,0,0,93,4,0,0,170,5,0,0,167,5,0,0,
    191,5,0,0,240,5,0,0,225,5,0,0,10,6,0,0,251,5,0,0,254,5,0,0,212,5,0,0,90,6,0,0,
    27,6,0,0,30,6,0,0,90,6,0,0,33,6,0,0,61,6,0,0,168,6,0,0,168,6,0,0,168,6,0,0,
    148,6,0,0,164,6,0,0,164,6,0,0,164,6,0,0,128,6,0,0,116,116,121,48,0,0,0,0,0,0,0,0,
    83,89,83,76,79,71,48,0,107,101,121,48,0,0,0,0,0,0,0,0,208,7,0,0,233,7,0,0,220,7,0,0,
    233,7,0,0,233,7,0,0,233,7,0,0,233,7,0,0,233,7,0,0,214,7,0,0,233,7,0,0,226,7,0,0,
    196,7,0,0,202,7,0,0,7,8,0,0,19,8,0,0,13,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,
    56,8,0,0,56,8,0,0,31,8,0,0,25,8,0,0,37,8,0,0,43,8,0,0,49,8,0,0,56,8,0,0,
    56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,
    56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,
    56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,
    56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,
    56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,
    56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,
    56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,
    56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,56,8,0,0,1,8,0,0,
    128,8,0,0,177,8,0,0,80,8,0,0,86,8,0,0,92,8,0,0,98,8,0,0,177,8,0,0,177,8,0,0,
    177,8,0,0,177,8,0,0,177,8,0,0,177,8,0,0,177,8,0,0,177,8,0,0,177,8,0,0,177,8,0,0,
    177,8,0,0,104,8,0,0,110,8,0,0,116,8,0,0,122,8,0,0,45,46,47,48,49,50,51,52,53,54,55,56,
    57,58,59,60,255,62,63,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238,239,240,241,242,243,244,245,246,247,248,
    249,250,251,252,253,254,48,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,
    217,218,219,220,221,222,0,0,123,124,125,94,48,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,
    115,116,117,118,119,120,121,122,91,92,93,126,0,0,0,0,35,9,0,0,108,0,0,0,110,0,0,0,141,0,0,0,
    121,0,0,0,18,3,0,0,7,1,0,0,53,1,0,0,21,1,0,0,205,1,0,0,52,2,0,0,165,2,0,0,
    65,4,0,0,119,4,0,0,102,5,0,0,165,4,0,0,176,4,0,0,66,5,0,0,95,6,0,0,169,6,0,0,
    88,7,0,0,72,7,0,0,174,7,0,0,234,7,0,0,57,8,0,0,178,8,0,0,242,8,0,0,3,0,0,0,
    15,0,0,0,2,0,0,0,25,0,0,0);

  begin with Image do begin
    Name := 'TT2ANSI'; Path := Name+'.pas';
    Pool := 252; Procs := 27; Code := Procs;
    Multi := 2; Extra := 40;
    Globals := 17; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 35;
    Imports[1].Target := 34;
    Imports[2].Target := 57;
    Imports[3].Target := 46;
    Imports[4].Target := 47;
    Imports[5].Target := 60;
    Imports[6].Target := 58;
    Imports[7].Target := 50;
    Imports[8].Target := 56;
  end end;

procedure Run284(var PC: Integer; const D: TDirectContext);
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
  label B121;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      121: goto B121;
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
    D.Bytes[D.ByteIndex(v4,1)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Bytes[D.ByteIndex(v8,2)];
    D.Bytes[D.ByteIndex(v7,2)] := Byte(v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B141, B153, B178, B184, B203, B222, B241;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      141: goto B141;
      153: goto B153;
      178: goto B178;
      184: goto B184;
      203: goto B203;
      222: goto B222;
      241: goto B241;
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
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 4;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+6)] := 1;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    PC := 178;
    D.Invoke(D.Target(5),2);
    Exit;
  B178:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 184;
    D.Invoke(D.Target(9),5);
    Exit;
  B184:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 52;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 45;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Pool()+2;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 203;
    D.Enter(4,D.Frame^);
    Exit;
  B203:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 25;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 124;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (5));
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Pool()+3;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.ResultWord(v6);
    D.ResultWord(2);
    PC := 222;
    D.Enter(4,D.Frame^);
    Exit;
  B222:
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
    PC := 241;
    D.Enter(4,D.Frame^);
    Exit;
  B241:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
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
  label B263, B274;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      263: goto B263;
      274: goto B274;
    else D.Trap('invalid continuation') end;
  B263:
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
    PC := 274;
    D.Enter(5,D.Frame^);
    Exit;
  B274:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B277, B287, B298, B305, B307;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      277: goto B277;
      287: goto B287;
      298: goto B298;
      305: goto B305;
      307: goto B307;
    else D.Trap('invalid continuation') end;
  B277:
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
    if v6=0 then begin D.Step(307); goto B307 end else begin D.Step(287); goto B287 end;
  B287:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 298;
    D.Enter(6,v5);
    Exit;
  B298:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    if v3=0 then begin D.Step(307); goto B307 end else begin D.Step(305); goto B305 end;
  B305:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B307:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B309, B321, B323, B326, B333, B335, B338, B345, B347, B350, B359, B361, B364, B373, B375, B378, B387, B389, B392, B400, B402, B405, B413, B415, B418, B426, B428, B431, B440, B442, B445, B454, B456, B459;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      309: goto B309;
      321: goto B321;
      323: goto B323;
      326: goto B326;
      333: goto B333;
      335: goto B335;
      338: goto B338;
      345: goto B345;
      347: goto B347;
      350: goto B350;
      359: goto B359;
      361: goto B361;
      364: goto B364;
      373: goto B373;
      375: goto B375;
      378: goto B378;
      387: goto B387;
      389: goto B389;
      392: goto B392;
      400: goto B400;
      402: goto B402;
      405: goto B405;
      413: goto B413;
      415: goto B415;
      418: goto B418;
      426: goto B426;
      428: goto B428;
      431: goto B431;
      440: goto B440;
      442: goto B442;
      445: goto B445;
      454: goto B454;
      456: goto B456;
      459: goto B459;
    else D.Trap('invalid continuation') end;
  B309:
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
    PC := 321;
    D.Enter(8,D.Frame^);
    Exit;
  B321:
    v1 := D.Argument();
    if v1=0 then begin D.Step(326); goto B326 end else begin D.Step(323); goto B323 end;
  B323:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.ResultWord(42);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 333;
    D.Enter(8,D.Frame^);
    Exit;
  B333:
    v1 := D.Argument();
    if v1=0 then begin D.Step(338); goto B338 end else begin D.Step(335); goto B335 end;
  B335:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B338:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.ResultWord(44);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 345;
    D.Enter(8,D.Frame^);
    Exit;
  B345:
    v1 := D.Argument();
    if v1=0 then begin D.Step(350); goto B350 end else begin D.Step(347); goto B347 end;
  B347:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B350:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+16)];
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 359;
    D.Enter(8,D.Frame^);
    Exit;
  B359:
    v1 := D.Argument();
    if v1=0 then begin D.Step(364); goto B364 end else begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+22)];
    D.ResultWord(37);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 373;
    D.Enter(8,D.Frame^);
    Exit;
  B373:
    v1 := D.Argument();
    if v1=0 then begin D.Step(378); goto B378 end else begin D.Step(375); goto B375 end;
  B375:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B378:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+24)];
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 387;
    D.Enter(8,D.Frame^);
    Exit;
  B387:
    v1 := D.Argument();
    if v1=0 then begin D.Step(392); goto B392 end else begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+17)];
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 400;
    D.Enter(8,D.Frame^);
    Exit;
  B400:
    v1 := D.Argument();
    if v1=0 then begin D.Step(405); goto B405 end else begin D.Step(402); goto B402 end;
  B402:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B405:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 413;
    D.Enter(8,D.Frame^);
    Exit;
  B413:
    v1 := D.Argument();
    if v1=0 then begin D.Step(418); goto B418 end else begin D.Step(415); goto B415 end;
  B415:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B418:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+21)];
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 426;
    D.Enter(8,D.Frame^);
    Exit;
  B426:
    v1 := D.Argument();
    if v1=0 then begin D.Step(431); goto B431 end else begin D.Step(428); goto B428 end;
  B428:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B431:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    D.ResultWord(39);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 440;
    D.Enter(8,D.Frame^);
    Exit;
  B440:
    v1 := D.Argument();
    if v1=0 then begin D.Step(445); goto B445 end else begin D.Step(442); goto B442 end;
  B442:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+23)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+23)];
    D.ResultWord(41);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 454;
    D.Enter(8,D.Frame^);
    Exit;
  B454:
    v1 := D.Argument();
    if v1=0 then begin D.Step(459); goto B459 end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B459:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B461, B468, B473, B475, B478, B484, B496, B502, B522, B552;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      461: goto B461;
      468: goto B468;
      473: goto B473;
      475: goto B475;
      478: goto B478;
      484: goto B484;
      496: goto B496;
      502: goto B502;
      522: goto B522;
      552: goto B552;
    else D.Trap('invalid continuation') end;
  B461:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 < 1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(473); goto B473 end end else begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 99);
    D.ResultWord(v3);
    begin D.Step(473); goto B473 end;
  B473:
    v1 := D.Argument();
    if v1=0 then begin D.Step(478); goto B478 end else begin D.Step(475); goto B475 end;
  B475:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    begin D.Step(478); goto B478 end;
  B478:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(496); goto B496 end else begin D.Step(484); goto B484 end;
  B484:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Pool()+5;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v5)+9)] := 2;
    begin D.Step(552); goto B552 end;
  B496:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 < 10);
    if v3=0 then begin D.Step(522); goto B522 end else begin D.Step(502); goto B502 end;
  B502:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Pool()+6;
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
    begin D.Step(552); goto B552 end;
  B522:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Pool()+7;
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
    begin D.Step(552); goto B552 end;
  B552:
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
  label B564, B571, B576, B578, B581, B587, B601, B607, B627, B663;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      564: goto B564;
      571: goto B571;
      576: goto B576;
      578: goto B578;
      581: goto B581;
      587: goto B587;
      601: goto B601;
      607: goto B607;
      627: goto B627;
      663: goto B663;
    else D.Trap('invalid continuation') end;
  B564:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := Ord(v3 < 1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(576); goto B576 end end else begin D.Step(571); goto B571 end;
  B571:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 > 99);
    D.ResultWord(v3);
    begin D.Step(576); goto B576 end;
  B576:
    v1 := D.Argument();
    if v1=0 then begin D.Step(581); goto B581 end else begin D.Step(578); goto B578 end;
  B578:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    begin D.Step(581); goto B581 end;
  B581:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(601); goto B601 end else begin D.Step(587); goto B587 end;
  B587:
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
  B601:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2 < 10);
    if v3=0 then begin D.Step(627); goto B627 end else begin D.Step(607); goto B607 end;
  B607:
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
    begin D.Step(663); goto B663 end;
  B627:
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
    begin D.Step(663); goto B663 end;
  B663:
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
  label B677, B704, B707, B719, B736, B746, B749, B767, B773, B782;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      677: goto B677;
      704: goto B704;
      707: goto B707;
      719: goto B719;
      736: goto B736;
      746: goto B746;
      749: goto B749;
      767: goto B767;
      773: goto B773;
      782: goto B782;
    else D.Trap('invalid continuation') end;
  B677:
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
    if v15=0 then begin D.Step(707); goto B707 end else begin D.Step(704); goto B704 end;
  B704:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(707); goto B707 end;
  B707:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(736); goto B736 end else begin D.Step(719); goto B719 end;
  B719:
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
    if v8=0 then begin D.Step(719); goto B719 end else begin D.Step(736); goto B736 end;
  B736:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+9)] := 48;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(749); goto B749 end else begin D.Step(746); goto B746 end;
  B746:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(749); goto B749 end;
  B749:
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
    PC := 767;
    D.Invoke(D.Target(5),2);
    Exit;
  B767:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(782); goto B782 end else begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    Dec(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(736); goto B736 end else begin D.Step(782); goto B782 end;
  B782:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B786, B818, B824, B831, B837, B847, B851, B856, B859, B869, B870, B872, B877, B880, B886, B887, B897, B907, B917, B927, B937, B947, B950, B951, B957, B959, B969, B975, B977, B987, B1009, B1019, B1029, B1035, B1042, B1045, B1048, B1051, B1054, B1057, B1060, B1061, B1064, B1086;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      786: goto B786;
      818: goto B818;
      824: goto B824;
      831: goto B831;
      837: goto B837;
      847: goto B847;
      851: goto B851;
      856: goto B856;
      859: goto B859;
      869: goto B869;
      870: goto B870;
      872: goto B872;
      877: goto B877;
      880: goto B880;
      886: goto B886;
      887: goto B887;
      897: goto B897;
      907: goto B907;
      917: goto B917;
      927: goto B927;
      937: goto B937;
      947: goto B947;
      950: goto B950;
      951: goto B951;
      957: goto B957;
      959: goto B959;
      969: goto B969;
      975: goto B975;
      977: goto B977;
      987: goto B987;
      1009: goto B1009;
      1019: goto B1019;
      1029: goto B1029;
      1035: goto B1035;
      1042: goto B1042;
      1045: goto B1045;
      1048: goto B1048;
      1051: goto B1051;
      1054: goto B1054;
      1057: goto B1057;
      1060: goto B1060;
      1061: goto B1061;
      1064: goto B1064;
      1086: goto B1086;
    else D.Trap('invalid continuation') end;
  B786:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+25;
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
    if v10=0 then begin D.Step(824); goto B824 end else begin D.Step(818); goto B818 end;
  B818:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(837); goto B837 end else begin D.Step(831); goto B831 end;
  B831:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(837); goto B837 end;
  B837:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((v2>=0) and (v2<=44));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1060); goto B1060 end else begin D.Step(847); goto B847 end;
  B847:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B851:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(859); goto B859 end else begin D.Step(856); goto B856 end;
  B856:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B859:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B869:
    PC := 870;
    D.Enter(3,D.Frame^);
    Exit;
  B870:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B872:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(880); goto B880 end else begin D.Step(877); goto B877 end;
  B877:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B880:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.ResultWord(v1);
    PC := 886;
    D.Enter(7,D.Frame^);
    Exit;
  B886:
    D.ReturnFrame();
    Exit;
  B887:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+9;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(1064); goto B1064 end;
  B897:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+10;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(1064); goto B1064 end;
  B907:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+11;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(1064); goto B1064 end;
  B917:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+12;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(1064); goto B1064 end;
  B927:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+13;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(1064); goto B1064 end;
  B937:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+14;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+9)] := 5;
    begin D.Step(1064); goto B1064 end;
  B947:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 950;
    D.Enter(11,D.Frame^);
    Exit;
  B950:
    D.ReturnFrame();
    Exit;
  B951:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(7) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(959); goto B959 end else begin D.Step(957); goto B957 end;
  B957:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(959); goto B959 end;
  B959:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+16;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(1064); goto B1064 end;
  B969:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(7) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(977); goto B977 end else begin D.Step(975); goto B975 end;
  B975:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(977); goto B977 end;
  B977:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+17;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(1064); goto B1064 end;
  B987:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+18;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Check(Int64(v4)+32);
    D.Bytes[D.ByteIndex(v3,2)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Check(Int64(v7)+32);
    D.Bytes[D.ByteIndex(v6,3)] := Byte(v8);
    D.Words[D.Check(D.Frame^+9)] := 4;
    begin D.Step(1064); goto B1064 end;
  B1009:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+20;
    D.ForwardWords(v1,v2,3);
    D.Words[D.Check(D.Frame^+9)] := 8;
    begin D.Step(1064); goto B1064 end;
  B1019:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+23;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+9)] := 4;
    begin D.Step(1064); goto B1064 end;
  B1029:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    PC := 1035;
    D.Invoke(D.Target(5),1);
    Exit;
  B1035:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+19)] := v2;
    begin D.Step(1064); goto B1064 end;
  B1042:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1045:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1048:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1051:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1054:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1057:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1060:
    v1 := D.Argument();
    begin D.Step(1061); goto B1061 end;
  B1061:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1064:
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
    PC := 1086;
    D.Invoke(D.Target(5),2);
    Exit;
  B1086:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1089, B1114, B1117, B1134, B1137, B1138, B1142;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1089: goto B1089;
      1114: goto B1114;
      1117: goto B1117;
      1134: goto B1134;
      1137: goto B1137;
      1138: goto B1138;
      1142: goto B1142;
    else D.Trap('invalid continuation') end;
  B1089:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+70;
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
    if v8=0 then begin D.Step(1137); goto B1137 end else begin D.Step(1114); goto B1114 end;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1117:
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
    PC := 1134;
    D.Enter(5,D.Frame^);
    Exit;
  B1134:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B1137:
    v1 := D.Argument();
    begin D.Step(1138); goto B1138 end;
  B1138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1142;
    D.Invoke(D.Target(5),2);
    Exit;
  B1142:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1143;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1143: goto B1143;
    else D.Trap('invalid continuation') end;
  B1143:
    D.Reserve(3);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 7;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := 14;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+7)] := 1;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+8)] := 0;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+9)] := 0;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+10)] := 0;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v13)+11)] := 0;
    v14 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v14)+13)] := 0;
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v15)+14)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1189, B1198;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1189: goto B1189;
      1198: goto B1198;
    else D.Trap('invalid continuation') end;
  B1189:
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
    PC := 1198;
    D.Enter(14,D.Frame^);
    Exit;
  B1198:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1200, B1212, B1223, B1225, B1232, B1243, B1245, B1252, B1263, B1265, B1272, B1283, B1285, B1292, B1303, B1305, B1312, B1323, B1325, B1332, B1343, B1345;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1200: goto B1200;
      1212: goto B1212;
      1223: goto B1223;
      1225: goto B1225;
      1232: goto B1232;
      1243: goto B1243;
      1245: goto B1245;
      1252: goto B1252;
      1263: goto B1263;
      1265: goto B1265;
      1272: goto B1272;
      1283: goto B1283;
      1285: goto B1285;
      1292: goto B1292;
      1303: goto B1303;
      1305: goto B1305;
      1312: goto B1312;
      1323: goto B1323;
      1325: goto B1325;
      1332: goto B1332;
      1343: goto B1343;
      1345: goto B1345;
    else D.Trap('invalid continuation') end;
  B1200:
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
    if v7=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1212); goto B1212 end;
  B1212:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1223;
    D.Enter(15,v4);
    Exit;
  B1223:
    D.Release(1);
    begin D.Step(1225); goto B1225 end;
  B1225:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1245); goto B1245 end else begin D.Step(1232); goto B1232 end;
  B1232:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1243;
    D.Enter(15,v4);
    Exit;
  B1243:
    D.Release(1);
    begin D.Step(1245); goto B1245 end;
  B1245:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1265); goto B1265 end else begin D.Step(1252); goto B1252 end;
  B1252:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1263;
    D.Enter(15,v4);
    Exit;
  B1263:
    D.Release(1);
    begin D.Step(1265); goto B1265 end;
  B1265:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1285); goto B1285 end else begin D.Step(1272); goto B1272 end;
  B1272:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(11);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1283;
    D.Enter(15,v4);
    Exit;
  B1283:
    D.Release(1);
    begin D.Step(1285); goto B1285 end;
  B1285:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1305); goto B1305 end else begin D.Step(1292); goto B1292 end;
  B1292:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1303;
    D.Enter(15,v4);
    Exit;
  B1303:
    D.Release(1);
    begin D.Step(1305); goto B1305 end;
  B1305:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1312); goto B1312 end;
  B1312:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1323;
    D.Enter(15,v4);
    Exit;
  B1323:
    D.Release(1);
    begin D.Step(1325); goto B1325 end;
  B1325:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1345); goto B1345 end else begin D.Step(1332); goto B1332 end;
  B1332:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1343;
    D.Enter(15,v4);
    Exit;
  B1343:
    D.Release(1);
    begin D.Step(1345); goto B1345 end;
  B1345:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1346, B1381;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1346: goto B1346;
      1381: goto B1381;
    else D.Trap('invalid continuation') end;
  B1346:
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
    PC := 1381;
    D.Invoke(D.Target(5),2);
    Exit;
  B1381:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1382, B1415, B1421, B1428, B1434, B1443, B1447, B1448, B1450, B1455, B1458, B1471, B1476, B1479, B1490, B1492, B1497, B1499, B1505, B1508, B1514, B1520, B1525, B1531, B1534, B1539, B1541, B1546, B1551, B1557, B1563, B1566, B1569, B1574, B1577, B1579, B1582, B1597, B1602, B1605, B1607, B1610, B1625, B1626, B1629;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1382: goto B1382;
      1415: goto B1415;
      1421: goto B1421;
      1428: goto B1428;
      1434: goto B1434;
      1443: goto B1443;
      1447: goto B1447;
      1448: goto B1448;
      1450: goto B1450;
      1455: goto B1455;
      1458: goto B1458;
      1471: goto B1471;
      1476: goto B1476;
      1479: goto B1479;
      1490: goto B1490;
      1492: goto B1492;
      1497: goto B1497;
      1499: goto B1499;
      1505: goto B1505;
      1508: goto B1508;
      1514: goto B1514;
      1520: goto B1520;
      1525: goto B1525;
      1531: goto B1531;
      1534: goto B1534;
      1539: goto B1539;
      1541: goto B1541;
      1546: goto B1546;
      1551: goto B1551;
      1557: goto B1557;
      1563: goto B1563;
      1566: goto B1566;
      1569: goto B1569;
      1574: goto B1574;
      1577: goto B1577;
      1579: goto B1579;
      1582: goto B1582;
      1597: goto B1597;
      1602: goto B1602;
      1605: goto B1605;
      1607: goto B1607;
      1610: goto B1610;
      1625: goto B1625;
      1626: goto B1626;
      1629: goto B1629;
    else D.Trap('invalid continuation') end;
  B1382:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+78;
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
    if v10=0 then begin D.Step(1421); goto B1421 end else begin D.Step(1415); goto B1415 end;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(1421); goto B1421 end;
  B1421:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1434); goto B1434 end else begin D.Step(1428); goto B1428 end;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(1434); goto B1434 end;
  B1434:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((v2>=0) and (v2<=14));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1625); goto B1625 end else begin D.Step(1443); goto B1443 end;
  B1443:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1447:
    PC := 1448;
    D.Enter(13,D.Frame^);
    Exit;
  B1448:
    begin D.Step(1629); goto B1629 end;
  B1450:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1458); goto B1458 end else begin D.Step(1455); goto B1455 end;
  B1455:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1458:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    begin D.Step(1629); goto B1629 end;
  B1471:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1479); goto B1479 end else begin D.Step(1476); goto B1476 end;
  B1476:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1479:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.ResultWord(v3);
    PC := 1490;
    D.Enter(16,D.Frame^);
    Exit;
  B1490:
    begin D.Step(1629); goto B1629 end;
  B1492:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1497); goto B1497 end;
  B1497:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1499); goto B1499 end;
  B1499:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    begin D.Step(1629); goto B1629 end;
  B1505:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1514); goto B1514 end else begin D.Step(1508); goto B1508 end;
  B1508:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    begin D.Step(1629); goto B1629 end;
  B1514:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    begin D.Step(1629); goto B1629 end;
  B1520:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1629); goto B1629 end else begin D.Step(1525); goto B1525 end;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(1629); goto B1629 end;
  B1531:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1534:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1541); goto B1541 end else begin D.Step(1539); goto B1539 end;
  B1539:
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(1541); goto B1541 end;
  B1541:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    begin D.Step(1629); goto B1629 end;
  B1546:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1557); goto B1557 end else begin D.Step(1551); goto B1551 end;
  B1551:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    begin D.Step(1629); goto B1629 end;
  B1557:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(1629); goto B1629 end;
  B1563:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1566:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1569:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1577); goto B1577 end end else begin D.Step(1574); goto B1574 end;
  B1574:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(1577); goto B1577 end;
  B1577:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1582); goto B1582 end else begin D.Step(1579); goto B1579 end;
  B1579:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.ExternalWord(D.Target(5),2);
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.ForwardWords(v4,v5,64);
    begin D.Step(1629); goto B1629 end;
  B1597:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1605); goto B1605 end end else begin D.Step(1602); goto B1602 end;
  B1602:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(1605); goto B1605 end;
  B1605:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1610); goto B1610 end else begin D.Step(1607); goto B1607 end;
  B1607:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1610:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.ExternalWord(D.Target(5),2);
    D.ForwardWords(v3,v4,64);
    begin D.Step(1629); goto B1629 end;
  B1625:
    v1 := D.Argument();
    begin D.Step(1626); goto B1626 end;
  B1626:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1629:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1631, B1661, B1664, B1681, B1684, B1691, B1694, B1698, B1699, B1700, B1704;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1631: goto B1631;
      1661: goto B1661;
      1664: goto B1664;
      1681: goto B1681;
      1684: goto B1684;
      1691: goto B1691;
      1694: goto B1694;
      1698: goto B1698;
      1699: goto B1699;
      1700: goto B1700;
      1704: goto B1704;
    else D.Trap('invalid continuation') end;
  B1631:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+93;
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
    if v9=0 then begin D.Step(1699); goto B1699 end else begin D.Step(1661); goto B1661 end;
  B1661:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1664:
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
    PC := 1681;
    D.Enter(14,D.Frame^);
    Exit;
  B1681:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B1684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1694); goto B1694 end else begin D.Step(1691); goto B1691 end;
  B1691:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    begin D.Step(1694); goto B1694 end;
  B1694:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1698;
    D.Invoke(D.Target(5),2);
    Exit;
  B1698:
    D.ReturnFrame();
    Exit;
  B1699:
    v1 := D.Argument();
    begin D.Step(1700); goto B1700 end;
  B1700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1704;
    D.Invoke(D.Target(5),2);
    Exit;
  B1704:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1705, B1721, B1725, B1729, B1762, B1768, B1772, B1803, B1809, B1813, B1846, B1852, B1856, B1862, B1863;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1705: goto B1705;
      1721: goto B1721;
      1725: goto B1725;
      1729: goto B1729;
      1762: goto B1762;
      1768: goto B1768;
      1772: goto B1772;
      1803: goto B1803;
      1809: goto B1809;
      1813: goto B1813;
      1846: goto B1846;
      1852: goto B1852;
      1856: goto B1856;
      1862: goto B1862;
      1863: goto B1863;
    else D.Trap('invalid continuation') end;
  B1705:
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
    PC := 1721;
    D.Invoke(D.Target(5),5);
    Exit;
  B1721:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1729); goto B1729 end else begin D.Step(1725); goto B1725 end;
  B1725:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1729:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+101;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(48) + (v4));
    D.Bytes[D.ByteIndex(v3,3)] := Byte(v5);
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 7;
    v8 := D.Pool()+103;
    v9 := D.Token(0,12);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v9);
    PC := 1762;
    D.Invoke(D.Target(2),33);
    Exit;
  B1762:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1772); goto B1772 end else begin D.Step(1768); goto B1768 end;
  B1768:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1772:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+104;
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
    v9 := D.Token(0,12);
    D.ResultWord(v8);
    D.ResultWord(7);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v9);
    PC := 1803;
    D.Invoke(D.Target(2),33);
    Exit;
  B1803:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1813); goto B1813 end else begin D.Step(1809); goto B1809 end;
  B1809:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1813:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+106;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(48) + (v4));
    D.Bytes[D.ByteIndex(v3,3)] := Byte(v5);
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 7;
    v8 := D.Pool()+108;
    v9 := D.Token(0,18);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v9);
    PC := 1846;
    D.Invoke(D.Target(2),33);
    Exit;
  B1846:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1856); goto B1856 end else begin D.Step(1852); goto B1852 end;
  B1852:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1856:
    v1 := D.Words[D.Global(3)];
    v2 := D.Token(0,1);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    PC := 1862;
    D.Enter(3,D.Frame^);
    Exit;
  B1862:
    PC := 1863;
    D.Enter(13,D.Frame^);
    Exit;
  B1863:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1864;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1864: goto B1864;
    else D.Trap('invalid continuation') end;
  B1864:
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
  procedure Routine20;
  label B1880, B1901, B1907, B1909, B1910, B1924, B1928, B1930, B1931, B1941, B1945, B1947, B1948, B1958, B1962, B1964, B1965;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1880: goto B1880;
      1901: goto B1901;
      1907: goto B1907;
      1909: goto B1909;
      1910: goto B1910;
      1924: goto B1924;
      1928: goto B1928;
      1930: goto B1930;
      1931: goto B1931;
      1941: goto B1941;
      1945: goto B1945;
      1947: goto B1947;
      1948: goto B1948;
      1958: goto B1958;
      1962: goto B1962;
      1964: goto B1964;
      1965: goto B1965;
    else D.Trap('invalid continuation') end;
  B1880:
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
    v5 := D.ExternalWord(D.Target(6),1);
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Check(D.Frame^+8);
    D.ResultWord(v6);
    D.ResultWord(4);
    D.ResultWord(v7);
    PC := 1901;
    D.Invoke(D.Target(6),1);
    Exit;
  B1901:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1910); goto B1910 end else begin D.Step(1907); goto B1907 end;
  B1907:
    PC := 1909;
    D.Enter(21,D.Frame^);
    Exit;
  B1909:
    D.ReturnFrame();
    Exit;
  B1910:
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
    PC := 1924;
    D.Invoke(D.Target(8),15);
    Exit;
  B1924:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1931); goto B1931 end else begin D.Step(1928); goto B1928 end;
  B1928:
    PC := 1930;
    D.Enter(21,D.Frame^);
    Exit;
  B1930:
    D.ReturnFrame();
    Exit;
  B1931:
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
    PC := 1941;
    D.Invoke(D.Target(8),15);
    Exit;
  B1941:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1948); goto B1948 end else begin D.Step(1945); goto B1945 end;
  B1945:
    PC := 1947;
    D.Enter(21,D.Frame^);
    Exit;
  B1947:
    D.ReturnFrame();
    Exit;
  B1948:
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
    PC := 1958;
    D.Invoke(D.Target(8),15);
    Exit;
  B1958:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1965); goto B1965 end else begin D.Step(1962); goto B1962 end;
  B1962:
    PC := 1964;
    D.Enter(21,D.Frame^);
    Exit;
  B1964:
    D.ReturnFrame();
    Exit;
  B1965:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1966, B1975, B1985, B1988, B1993, B1994, B1999, B2000, B2005, B2006, B2011, B2012, B2017, B2018, B2023, B2024, B2025;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1966: goto B1966;
      1975: goto B1975;
      1985: goto B1985;
      1988: goto B1988;
      1993: goto B1993;
      1994: goto B1994;
      1999: goto B1999;
      2000: goto B2000;
      2005: goto B2005;
      2006: goto B2006;
      2011: goto B2011;
      2012: goto B2012;
      2017: goto B2017;
      2018: goto B2018;
      2023: goto B2023;
      2024: goto B2024;
      2025: goto B2025;
    else D.Trap('invalid continuation') end;
  B1966:
    D.Reserve(2);
    v1 := D.Pool()+109;
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1975;
    D.Invoke(D.Target(5),3);
    Exit;
  B1975:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) - (71));
    v3 := Ord((v2>=0) and (v2<=12));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2024); goto B2024 end else begin D.Step(1985); goto B1985 end;
  B1985:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1988:
    D.ResultWord(137);
    PC := 1993;
    D.Invoke(D.Target(5),4);
    Exit;
  B1993:
    D.ReturnFrame();
    Exit;
  B1994:
    D.ResultWord(136);
    PC := 1999;
    D.Invoke(D.Target(5),4);
    Exit;
  B1999:
    D.ReturnFrame();
    Exit;
  B2000:
    D.ResultWord(134);
    PC := 2005;
    D.Invoke(D.Target(5),4);
    Exit;
  B2005:
    D.ReturnFrame();
    Exit;
  B2006:
    D.ResultWord(135);
    PC := 2011;
    D.Invoke(D.Target(5),4);
    Exit;
  B2011:
    D.ReturnFrame();
    Exit;
  B2012:
    D.ResultWord(132);
    PC := 2017;
    D.Invoke(D.Target(5),4);
    Exit;
  B2017:
    D.ReturnFrame();
    Exit;
  B2018:
    D.ResultWord(133);
    PC := 2023;
    D.Invoke(D.Target(5),4);
    Exit;
  B2023:
    D.ReturnFrame();
    Exit;
  B2024:
    v1 := D.Argument();
    begin D.Step(2025); goto B2025 end;
  B2025:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2026, B2035, B2046, B2049, B2054, B2055, B2060, B2061, B2066, B2067, B2072, B2073, B2078, B2079, B2084, B2085, B2090, B2091, B2096, B2097, B2102, B2103, B2104;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2026: goto B2026;
      2035: goto B2035;
      2046: goto B2046;
      2049: goto B2049;
      2054: goto B2054;
      2055: goto B2055;
      2060: goto B2060;
      2061: goto B2061;
      2066: goto B2066;
      2067: goto B2067;
      2072: goto B2072;
      2073: goto B2073;
      2078: goto B2078;
      2079: goto B2079;
      2084: goto B2084;
      2085: goto B2085;
      2090: goto B2090;
      2091: goto B2091;
      2096: goto B2096;
      2097: goto B2097;
      2102: goto B2102;
      2103: goto B2103;
      2104: goto B2104;
    else D.Trap('invalid continuation') end;
  B2026:
    D.Reserve(2);
    v1 := D.Pool()+122;
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 2035;
    D.Invoke(D.Target(5),3);
    Exit;
  B2035:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) - (71));
    v3 := Ord((v2>=0) and (v2<=77));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2103); goto B2103 end else begin D.Step(2046); goto B2046 end;
  B2046:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2049:
    D.ResultWord(138);
    PC := 2054;
    D.Invoke(D.Target(5),4);
    Exit;
  B2054:
    D.ReturnFrame();
    Exit;
  B2055:
    D.ResultWord(146);
    PC := 2060;
    D.Invoke(D.Target(5),4);
    Exit;
  B2060:
    D.ReturnFrame();
    Exit;
  B2061:
    D.ResultWord(147);
    PC := 2066;
    D.Invoke(D.Target(5),4);
    Exit;
  B2066:
    D.ReturnFrame();
    Exit;
  B2067:
    D.ResultWord(148);
    PC := 2072;
    D.Invoke(D.Target(5),4);
    Exit;
  B2072:
    D.ReturnFrame();
    Exit;
  B2073:
    D.ResultWord(149);
    PC := 2078;
    D.Invoke(D.Target(5),4);
    Exit;
  B2078:
    D.ReturnFrame();
    Exit;
  B2079:
    D.ResultWord(150);
    PC := 2084;
    D.Invoke(D.Target(5),4);
    Exit;
  B2084:
    D.ReturnFrame();
    Exit;
  B2085:
    D.ResultWord(151);
    PC := 2090;
    D.Invoke(D.Target(5),4);
    Exit;
  B2090:
    D.ReturnFrame();
    Exit;
  B2091:
    D.ResultWord(152);
    PC := 2096;
    D.Invoke(D.Target(5),4);
    Exit;
  B2096:
    D.ReturnFrame();
    Exit;
  B2097:
    D.ResultWord(153);
    PC := 2102;
    D.Invoke(D.Target(5),4);
    Exit;
  B2102:
    D.ReturnFrame();
    Exit;
  B2103:
    v1 := D.Argument();
    begin D.Step(2104); goto B2104 end;
  B2104:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2105, B2114, B2125, B2128, B2133, B2134, B2139, B2140, B2145, B2146, B2151, B2152, B2157, B2158, B2163, B2164, B2169, B2170, B2175, B2176, B2179, B2192, B2199, B2200, B2206, B2211, B2212, B2218, B2223, B2224, B2225;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2105: goto B2105;
      2114: goto B2114;
      2125: goto B2125;
      2128: goto B2128;
      2133: goto B2133;
      2134: goto B2134;
      2139: goto B2139;
      2140: goto B2140;
      2145: goto B2145;
      2146: goto B2146;
      2151: goto B2151;
      2152: goto B2152;
      2157: goto B2157;
      2158: goto B2158;
      2163: goto B2163;
      2164: goto B2164;
      2169: goto B2169;
      2170: goto B2170;
      2175: goto B2175;
      2176: goto B2176;
      2179: goto B2179;
      2192: goto B2192;
      2199: goto B2199;
      2200: goto B2200;
      2206: goto B2206;
      2211: goto B2211;
      2212: goto B2212;
      2218: goto B2218;
      2223: goto B2223;
      2224: goto B2224;
      2225: goto B2225;
    else D.Trap('invalid continuation') end;
  B2105:
    D.Reserve(3);
    v1 := D.Pool()+200;
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 2114;
    D.Invoke(D.Target(5),3);
    Exit;
  B2114:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := LongInt(Int64(v1) - (63));
    v3 := Ord((v2>=0) and (v2<=20));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2224); goto B2224 end else begin D.Step(2125); goto B2125 end;
  B2125:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2128:
    D.ResultWord(128);
    PC := 2133;
    D.Invoke(D.Target(5),4);
    Exit;
  B2133:
    D.ReturnFrame();
    Exit;
  B2134:
    D.ResultWord(129);
    PC := 2139;
    D.Invoke(D.Target(5),4);
    Exit;
  B2139:
    D.ReturnFrame();
    Exit;
  B2140:
    D.ResultWord(130);
    PC := 2145;
    D.Invoke(D.Target(5),4);
    Exit;
  B2145:
    D.ReturnFrame();
    Exit;
  B2146:
    D.ResultWord(131);
    PC := 2151;
    D.Invoke(D.Target(5),4);
    Exit;
  B2151:
    D.ReturnFrame();
    Exit;
  B2152:
    D.ResultWord(144);
    PC := 2157;
    D.Invoke(D.Target(5),4);
    Exit;
  B2157:
    D.ReturnFrame();
    Exit;
  B2158:
    D.ResultWord(145);
    PC := 2163;
    D.Invoke(D.Target(5),4);
    Exit;
  B2163:
    D.ReturnFrame();
    Exit;
  B2164:
    D.ResultWord(146);
    PC := 2169;
    D.Invoke(D.Target(5),4);
    Exit;
  B2169:
    D.ReturnFrame();
    Exit;
  B2170:
    D.ResultWord(147);
    PC := 2175;
    D.Invoke(D.Target(5),4);
    Exit;
  B2175:
    D.ReturnFrame();
    Exit;
  B2176:
    PC := 2179;
    D.Invoke(D.Target(5),3);
    Exit;
  B2179:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := LongInt(Int64(v1) - (112));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1023) shr (v2 and 31)));
    if v3=0 then begin D.Step(2200); goto B2200 end else begin D.Step(2192); goto B2192 end;
  B2192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(148) + (v1));
    D.ResultWord(v2);
    PC := 2199;
    D.Invoke(D.Target(5),4);
    Exit;
  B2199:
    D.ReturnFrame();
    Exit;
  B2200:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 110);
    if v2=0 then begin D.Step(2212); goto B2212 end else begin D.Step(2206); goto B2206 end;
  B2206:
    D.ResultWord(132);
    PC := 2211;
    D.Invoke(D.Target(5),4);
    Exit;
  B2211:
    D.ReturnFrame();
    Exit;
  B2212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 77);
    if v2=0 then begin D.Step(2225); goto B2225 end else begin D.Step(2218); goto B2218 end;
  B2218:
    D.ResultWord(133);
    PC := 2223;
    D.Invoke(D.Target(5),4);
    Exit;
  B2223:
    D.ReturnFrame();
    Exit;
  B2224:
    v1 := D.Argument();
    begin D.Step(2225); goto B2225 end;
  B2225:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2226, B2233, B2243, B2249, B2258, B2263, B2265, B2267, B2273, B2275, B2277, B2283, B2285, B2289;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2226: goto B2226;
      2233: goto B2233;
      2243: goto B2243;
      2249: goto B2249;
      2258: goto B2258;
      2263: goto B2263;
      2265: goto B2265;
      2267: goto B2267;
      2273: goto B2273;
      2275: goto B2275;
      2277: goto B2277;
      2283: goto B2283;
      2285: goto B2285;
      2289: goto B2289;
    else D.Trap('invalid continuation') end;
  B2226:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=0 then begin D.Step(2258); goto B2258 end else begin D.Step(2233); goto B2233 end;
  B2233:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (45));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2258); goto B2258 end else begin D.Step(2243); goto B2243 end;
  B2243:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 82);
    if v2=0 then begin D.Step(2258); goto B2258 end else begin D.Step(2249); goto B2249 end;
  B2249:
    v1 := D.Pool()+221;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>82) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(2258); goto B2258 end;
  B2258:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(2267); goto B2267 end else begin D.Step(2263); goto B2263 end;
  B2263:
    D.ResultWord(0);
    PC := 2265;
    D.Enter(2,D.Frame^);
    Exit;
  B2265:
    begin D.Step(2285); goto B2285 end;
  B2267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 21);
    if v2=0 then begin D.Step(2277); goto B2277 end else begin D.Step(2273); goto B2273 end;
  B2273:
    D.ResultWord(1);
    PC := 2275;
    D.Enter(2,D.Frame^);
    Exit;
  B2275:
    begin D.Step(2285); goto B2285 end;
  B2277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 24);
    if v2=0 then begin D.Step(2285); goto B2285 end else begin D.Step(2283); goto B2283 end;
  B2283:
    D.ResultWord(2);
    PC := 2285;
    D.Enter(2,D.Frame^);
    Exit;
  B2285:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2289;
    D.Invoke(D.Target(5),4);
    Exit;
  B2289:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2290, B2292, B2295, B2300, B2304, B2306, B2312, B2314, B2316, B2322, B2324, B2326, B2330, B2332, B2334, B2337;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2290: goto B2290;
      2292: goto B2292;
      2295: goto B2295;
      2300: goto B2300;
      2304: goto B2304;
      2306: goto B2306;
      2312: goto B2312;
      2314: goto B2314;
      2316: goto B2316;
      2322: goto B2322;
      2324: goto B2324;
      2326: goto B2326;
      2330: goto B2330;
      2332: goto B2332;
      2334: goto B2334;
      2337: goto B2337;
    else D.Trap('invalid continuation') end;
  B2290:
    D.Reserve(1);
    begin D.Step(2292); goto B2292 end;
  B2292:
    PC := 2295;
    D.Invoke(D.Target(5),3);
    Exit;
  B2295:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    if v3=0 then begin D.Step(2306); goto B2306 end else begin D.Step(2300); goto B2300 end;
  B2300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2304;
    D.Invoke(D.Target(5),4);
    Exit;
  B2304:
    begin D.Step(2292); goto B2292 end;
  B2306:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(2316); goto B2316 end else begin D.Step(2312); goto B2312 end;
  B2312:
    PC := 2314;
    D.Enter(24,D.Frame^);
    Exit;
  B2314:
    begin D.Step(2292); goto B2292 end;
  B2316:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 224);
    if v2=0 then begin D.Step(2326); goto B2326 end else begin D.Step(2322); goto B2322 end;
  B2322:
    PC := 2324;
    D.Enter(22,D.Frame^);
    Exit;
  B2324:
    begin D.Step(2292); goto B2292 end;
  B2326:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2334); goto B2334 end else begin D.Step(2330); goto B2330 end;
  B2330:
    PC := 2332;
    D.Enter(23,D.Frame^);
    Exit;
  B2332:
    begin D.Step(2292); goto B2292 end;
  B2334:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2337;
    D.Enter(25,D.Frame^);
    Exit;
  B2337:
    begin D.Step(2292); goto B2292 end;
  end;
  procedure Routine0;
  label B2339, B2347, B2352, B2355, B2361;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2339: goto B2339;
      2347: goto B2347;
      2352: goto B2352;
      2355: goto B2355;
      2361: goto B2361;
    else D.Trap('invalid continuation') end;
  B2339:
    v1 := D.Global(4);
    v2 := D.Global(5);
    v3 := D.Global(6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2347;
    D.Enter(20,D.Frame^);
    Exit;
  B2347:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2352;
    D.Enter(19,D.Frame^);
    Exit;
  B2352:
    PC := 2355;
    D.Invoke(D.Target(6),8);
    Exit;
  B2355:
    v1 := D.Token(0,26);
    D.ResultWord(v1);
    PC := 2361;
    D.Invoke(D.Target(5),8);
    Exit;
  B2361:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    108..108: Routine1;
    110..120: Routine2;
    121..121: Routine4;
    141..241: Routine3;
    263..274: Routine6;
    277..307: Routine8;
    309..459: Routine7;
    461..552: Routine9;
    564..663: Routine10;
    677..782: Routine11;
    786..1086: Routine5;
    1089..1142: Routine12;
    1143..1143: Routine13;
    1189..1198: Routine15;
    1200..1345: Routine16;
    1346..1381: Routine17;
    1382..1629: Routine14;
    1631..1704: Routine18;
    1705..1863: Routine19;
    1864..1864: Routine21;
    1880..1965: Routine20;
    1966..2025: Routine22;
    2026..2104: Routine23;
    2105..2225: Routine24;
    2226..2289: Routine25;
    2290..2337: Routine26;
    2339..2361: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

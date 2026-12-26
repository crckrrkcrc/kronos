unit ExAot108_TT2ANSI;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv_leo/TT2ANSI.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init108(var Image: TCodeModule);
procedure Run108(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init108(var Image: TCodeModule);
  const DataBytes: array[0..1119] of Byte = (
    84,84,50,65,78,83,73,0,43,45,43,0,43,43,43,0,43,45,43,0,155,63,0,0,155,48,63,0,155,48,48,63,
    0,0,0,0,27,91,65,0,27,91,66,0,27,91,67,0,27,91,68,0,27,91,72,0,27,91,50,53,72,0,0,0,
    27,91,75,0,27,89,32,32,0,0,0,0,27,91,50,53,59,49,72,10,0,0,0,0,83,3,0,0,101,3,0,0,
    104,3,0,0,9,4,0,0,9,4,0,0,9,4,0,0,9,4,0,0,9,4,0,0,233,3,0,0,252,3,0,0,
    255,3,0,0,5,4,0,0,9,4,0,0,9,4,0,0,9,4,0,0,9,4,0,0,9,4,0,0,119,3,0,0,
    129,3,0,0,149,3,0,0,139,3,0,0,159,3,0,0,169,3,0,0,9,4,0,0,183,3,0,0,9,4,0,0,
    179,3,0,0,201,3,0,0,223,3,0,0,9,4,0,0,9,4,0,0,9,4,0,0,9,4,0,0,9,4,0,0,
    9,4,0,0,9,4,0,0,9,4,0,0,9,4,0,0,9,4,0,0,2,4,0,0,9,4,0,0,9,4,0,0,
    9,4,0,0,246,3,0,0,249,3,0,0,90,4,0,0,90,4,0,0,90,4,0,0,86,4,0,0,86,4,0,0,
    86,4,0,0,86,4,0,0,65,4,0,0,142,5,0,0,139,5,0,0,163,5,0,0,212,5,0,0,197,5,0,0,
    238,5,0,0,223,5,0,0,226,5,0,0,184,5,0,0,62,6,0,0,255,5,0,0,2,6,0,0,62,6,0,0,
    5,6,0,0,33,6,0,0,140,6,0,0,140,6,0,0,140,6,0,0,120,6,0,0,136,6,0,0,136,6,0,0,
    136,6,0,0,100,6,0,0,116,116,121,48,0,0,0,0,0,0,0,0,83,89,83,76,79,71,48,0,107,101,121,48,
    0,0,0,0,0,0,0,0,180,7,0,0,205,7,0,0,192,7,0,0,205,7,0,0,205,7,0,0,205,7,0,0,
    205,7,0,0,205,7,0,0,186,7,0,0,205,7,0,0,198,7,0,0,168,7,0,0,174,7,0,0,235,7,0,0,
    247,7,0,0,241,7,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,3,8,0,0,
    253,7,0,0,9,8,0,0,15,8,0,0,21,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,
    28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,
    28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,
    28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,
    28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,
    28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,
    28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,
    28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,
    28,8,0,0,28,8,0,0,28,8,0,0,28,8,0,0,229,7,0,0,100,8,0,0,149,8,0,0,52,8,0,0,
    58,8,0,0,64,8,0,0,70,8,0,0,149,8,0,0,149,8,0,0,149,8,0,0,149,8,0,0,149,8,0,0,
    149,8,0,0,149,8,0,0,149,8,0,0,149,8,0,0,149,8,0,0,149,8,0,0,76,8,0,0,82,8,0,0,
    88,8,0,0,94,8,0,0,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,255,62,63,224,225,226,227,228,
    229,230,231,232,233,234,235,236,237,238,239,240,241,242,243,244,245,246,247,248,249,250,251,252,253,254,48,192,193,194,195,196,
    197,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,0,0,123,124,125,94,
    48,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,91,92,93,126,
    0,0,0,0,7,9,0,0,108,0,0,0,110,0,0,0,141,0,0,0,121,0,0,0,18,3,0,0,7,1,0,0,
    53,1,0,0,21,1,0,0,205,1,0,0,52,2,0,0,165,2,0,0,37,4,0,0,91,4,0,0,74,5,0,0,
    137,4,0,0,148,4,0,0,38,5,0,0,67,6,0,0,141,6,0,0,60,7,0,0,44,7,0,0,146,7,0,0,
    206,7,0,0,29,8,0,0,150,8,0,0,214,8,0,0,3,0,0,0,15,0,0,0,2,0,0,0,25,0,0,0);

  begin with Image do begin
    Name := 'TT2ANSI'; Path := Name+'.pas';
    Pool := 249; Procs := 27; Code := Procs;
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

procedure Run108(var PC: Integer; const D: TDirectContext);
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
  label B786, B818, B824, B831, B837, B847, B851, B856, B859, B869, B870, B872, B877, B880, B886, B887, B897, B907, B917, B927, B937, B947, B950, B951, B957, B959, B969, B991, B1001, B1007, B1014, B1017, B1020, B1023, B1026, B1029, B1032, B1033, B1036, B1058;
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
      991: goto B991;
      1001: goto B1001;
      1007: goto B1007;
      1014: goto B1014;
      1017: goto B1017;
      1020: goto B1020;
      1023: goto B1023;
      1026: goto B1026;
      1029: goto B1029;
      1032: goto B1032;
      1033: goto B1033;
      1036: goto B1036;
      1058: goto B1058;
    else D.Trap('invalid continuation') end;
  B786:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+22;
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
    if v3=0 then begin D.Step(1032); goto B1032 end else begin D.Step(847); goto B847 end;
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
    begin D.Step(1036); goto B1036 end;
  B897:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+10;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(1036); goto B1036 end;
  B907:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+11;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(1036); goto B1036 end;
  B917:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+12;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(1036); goto B1036 end;
  B927:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+13;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(1036); goto B1036 end;
  B937:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+14;
    D.ForwardWords(v1,v2,2);
    D.Words[D.Check(D.Frame^+9)] := 5;
    begin D.Step(1036); goto B1036 end;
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
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(1036); goto B1036 end;
  B969:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+17;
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
    begin D.Step(1036); goto B1036 end;
  B991:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+19;
    D.ForwardWords(v1,v2,3);
    D.Words[D.Check(D.Frame^+9)] := 8;
    begin D.Step(1036); goto B1036 end;
  B1001:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    PC := 1007;
    D.Invoke(D.Target(5),1);
    Exit;
  B1007:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+19)] := v2;
    begin D.Step(1036); goto B1036 end;
  B1014:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1017:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1020:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1023:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1026:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1029:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1032:
    v1 := D.Argument();
    begin D.Step(1033); goto B1033 end;
  B1033:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1036:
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
    PC := 1058;
    D.Invoke(D.Target(5),2);
    Exit;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1061, B1086, B1089, B1106, B1109, B1110, B1114;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1061: goto B1061;
      1086: goto B1086;
      1089: goto B1089;
      1106: goto B1106;
      1109: goto B1109;
      1110: goto B1110;
      1114: goto B1114;
    else D.Trap('invalid continuation') end;
  B1061:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+67;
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
    if v8=0 then begin D.Step(1109); goto B1109 end else begin D.Step(1086); goto B1086 end;
  B1086:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1089:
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
    PC := 1106;
    D.Enter(5,D.Frame^);
    Exit;
  B1106:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B1109:
    v1 := D.Argument();
    begin D.Step(1110); goto B1110 end;
  B1110:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1114;
    D.Invoke(D.Target(5),2);
    Exit;
  B1114:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1115;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1115: goto B1115;
    else D.Trap('invalid continuation') end;
  B1115:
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
  label B1161, B1170;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1161: goto B1161;
      1170: goto B1170;
    else D.Trap('invalid continuation') end;
  B1161:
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
    PC := 1170;
    D.Enter(14,D.Frame^);
    Exit;
  B1170:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1172, B1184, B1195, B1197, B1204, B1215, B1217, B1224, B1235, B1237, B1244, B1255, B1257, B1264, B1275, B1277, B1284, B1295, B1297, B1304, B1315, B1317;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1172: goto B1172;
      1184: goto B1184;
      1195: goto B1195;
      1197: goto B1197;
      1204: goto B1204;
      1215: goto B1215;
      1217: goto B1217;
      1224: goto B1224;
      1235: goto B1235;
      1237: goto B1237;
      1244: goto B1244;
      1255: goto B1255;
      1257: goto B1257;
      1264: goto B1264;
      1275: goto B1275;
      1277: goto B1277;
      1284: goto B1284;
      1295: goto B1295;
      1297: goto B1297;
      1304: goto B1304;
      1315: goto B1315;
      1317: goto B1317;
    else D.Trap('invalid continuation') end;
  B1172:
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
    if v7=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1184); goto B1184 end;
  B1184:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1195;
    D.Enter(15,v4);
    Exit;
  B1195:
    D.Release(1);
    begin D.Step(1197); goto B1197 end;
  B1197:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1217); goto B1217 end else begin D.Step(1204); goto B1204 end;
  B1204:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1215;
    D.Enter(15,v4);
    Exit;
  B1215:
    D.Release(1);
    begin D.Step(1217); goto B1217 end;
  B1217:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1237); goto B1237 end else begin D.Step(1224); goto B1224 end;
  B1224:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1235;
    D.Enter(15,v4);
    Exit;
  B1235:
    D.Release(1);
    begin D.Step(1237); goto B1237 end;
  B1237:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1257); goto B1257 end else begin D.Step(1244); goto B1244 end;
  B1244:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(11);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1255;
    D.Enter(15,v4);
    Exit;
  B1255:
    D.Release(1);
    begin D.Step(1257); goto B1257 end;
  B1257:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1277); goto B1277 end else begin D.Step(1264); goto B1264 end;
  B1264:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1275;
    D.Enter(15,v4);
    Exit;
  B1275:
    D.Release(1);
    begin D.Step(1277); goto B1277 end;
  B1277:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1284); goto B1284 end;
  B1284:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1295;
    D.Enter(15,v4);
    Exit;
  B1295:
    D.Release(1);
    begin D.Step(1297); goto B1297 end;
  B1297:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1317); goto B1317 end else begin D.Step(1304); goto B1304 end;
  B1304:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1315;
    D.Enter(15,v4);
    Exit;
  B1315:
    D.Release(1);
    begin D.Step(1317); goto B1317 end;
  B1317:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1318, B1353;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1318: goto B1318;
      1353: goto B1353;
    else D.Trap('invalid continuation') end;
  B1318:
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
    PC := 1353;
    D.Invoke(D.Target(5),2);
    Exit;
  B1353:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1354, B1387, B1393, B1400, B1406, B1415, B1419, B1420, B1422, B1427, B1430, B1443, B1448, B1451, B1462, B1464, B1469, B1471, B1477, B1480, B1486, B1492, B1497, B1503, B1506, B1511, B1513, B1518, B1523, B1529, B1535, B1538, B1541, B1546, B1549, B1551, B1554, B1569, B1574, B1577, B1579, B1582, B1597, B1598, B1601;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1354: goto B1354;
      1387: goto B1387;
      1393: goto B1393;
      1400: goto B1400;
      1406: goto B1406;
      1415: goto B1415;
      1419: goto B1419;
      1420: goto B1420;
      1422: goto B1422;
      1427: goto B1427;
      1430: goto B1430;
      1443: goto B1443;
      1448: goto B1448;
      1451: goto B1451;
      1462: goto B1462;
      1464: goto B1464;
      1469: goto B1469;
      1471: goto B1471;
      1477: goto B1477;
      1480: goto B1480;
      1486: goto B1486;
      1492: goto B1492;
      1497: goto B1497;
      1503: goto B1503;
      1506: goto B1506;
      1511: goto B1511;
      1513: goto B1513;
      1518: goto B1518;
      1523: goto B1523;
      1529: goto B1529;
      1535: goto B1535;
      1538: goto B1538;
      1541: goto B1541;
      1546: goto B1546;
      1549: goto B1549;
      1551: goto B1551;
      1554: goto B1554;
      1569: goto B1569;
      1574: goto B1574;
      1577: goto B1577;
      1579: goto B1579;
      1582: goto B1582;
      1597: goto B1597;
      1598: goto B1598;
      1601: goto B1601;
    else D.Trap('invalid continuation') end;
  B1354:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+75;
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
    if v10=0 then begin D.Step(1393); goto B1393 end else begin D.Step(1387); goto B1387 end;
  B1387:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(1393); goto B1393 end;
  B1393:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1406); goto B1406 end else begin D.Step(1400); goto B1400 end;
  B1400:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(1406); goto B1406 end;
  B1406:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((v2>=0) and (v2<=14));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1597); goto B1597 end else begin D.Step(1415); goto B1415 end;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1419:
    PC := 1420;
    D.Enter(13,D.Frame^);
    Exit;
  B1420:
    begin D.Step(1601); goto B1601 end;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1427); goto B1427 end;
  B1427:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    begin D.Step(1601); goto B1601 end;
  B1443:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1451); goto B1451 end else begin D.Step(1448); goto B1448 end;
  B1448:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.ResultWord(v3);
    PC := 1462;
    D.Enter(16,D.Frame^);
    Exit;
  B1462:
    begin D.Step(1601); goto B1601 end;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1471); goto B1471 end else begin D.Step(1469); goto B1469 end;
  B1469:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1471); goto B1471 end;
  B1471:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    begin D.Step(1601); goto B1601 end;
  B1477:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1486); goto B1486 end else begin D.Step(1480); goto B1480 end;
  B1480:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    begin D.Step(1601); goto B1601 end;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    begin D.Step(1601); goto B1601 end;
  B1492:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1601); goto B1601 end else begin D.Step(1497); goto B1497 end;
  B1497:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(1601); goto B1601 end;
  B1503:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1506:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1513); goto B1513 end else begin D.Step(1511); goto B1511 end;
  B1511:
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(1513); goto B1513 end;
  B1513:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    begin D.Step(1601); goto B1601 end;
  B1518:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1529); goto B1529 end else begin D.Step(1523); goto B1523 end;
  B1523:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    begin D.Step(1601); goto B1601 end;
  B1529:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(1601); goto B1601 end;
  B1535:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1538:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1541:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1549); goto B1549 end end else begin D.Step(1546); goto B1546 end;
  B1546:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(1549); goto B1549 end;
  B1549:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1554); goto B1554 end else begin D.Step(1551); goto B1551 end;
  B1551:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1554:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.ExternalWord(D.Target(5),2);
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.ForwardWords(v4,v5,64);
    begin D.Step(1601); goto B1601 end;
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
    D.ForwardWords(v3,v4,64);
    begin D.Step(1601); goto B1601 end;
  B1597:
    v1 := D.Argument();
    begin D.Step(1598); goto B1598 end;
  B1598:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1601:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1603, B1633, B1636, B1653, B1656, B1663, B1666, B1670, B1671, B1672, B1676;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1603: goto B1603;
      1633: goto B1633;
      1636: goto B1636;
      1653: goto B1653;
      1656: goto B1656;
      1663: goto B1663;
      1666: goto B1666;
      1670: goto B1670;
      1671: goto B1671;
      1672: goto B1672;
      1676: goto B1676;
    else D.Trap('invalid continuation') end;
  B1603:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+90;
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
    if v9=0 then begin D.Step(1671); goto B1671 end else begin D.Step(1633); goto B1633 end;
  B1633:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1636:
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
    PC := 1653;
    D.Enter(14,D.Frame^);
    Exit;
  B1653:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B1656:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1666); goto B1666 end else begin D.Step(1663); goto B1663 end;
  B1663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    begin D.Step(1666); goto B1666 end;
  B1666:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1670;
    D.Invoke(D.Target(5),2);
    Exit;
  B1670:
    D.ReturnFrame();
    Exit;
  B1671:
    v1 := D.Argument();
    begin D.Step(1672); goto B1672 end;
  B1672:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1676;
    D.Invoke(D.Target(5),2);
    Exit;
  B1676:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1677, B1693, B1697, B1701, B1734, B1740, B1744, B1775, B1781, B1785, B1818, B1824, B1828, B1834, B1835;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1677: goto B1677;
      1693: goto B1693;
      1697: goto B1697;
      1701: goto B1701;
      1734: goto B1734;
      1740: goto B1740;
      1744: goto B1744;
      1775: goto B1775;
      1781: goto B1781;
      1785: goto B1785;
      1818: goto B1818;
      1824: goto B1824;
      1828: goto B1828;
      1834: goto B1834;
      1835: goto B1835;
    else D.Trap('invalid continuation') end;
  B1677:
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
    PC := 1693;
    D.Invoke(D.Target(5),5);
    Exit;
  B1693:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1701); goto B1701 end else begin D.Step(1697); goto B1697 end;
  B1697:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1701:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+98;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(48) + (v4));
    D.Bytes[D.ByteIndex(v3,3)] := Byte(v5);
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 7;
    v8 := D.Pool()+100;
    v9 := D.Token(0,12);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v9);
    PC := 1734;
    D.Invoke(D.Target(2),33);
    Exit;
  B1734:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1744); goto B1744 end else begin D.Step(1740); goto B1740 end;
  B1740:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1744:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+101;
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
    PC := 1775;
    D.Invoke(D.Target(2),33);
    Exit;
  B1775:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1785); goto B1785 end else begin D.Step(1781); goto B1781 end;
  B1781:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1785:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+103;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(48) + (v4));
    D.Bytes[D.ByteIndex(v3,3)] := Byte(v5);
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 7;
    v8 := D.Pool()+105;
    v9 := D.Token(0,18);
    D.ResultWord(v8);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(128);
    D.ResultWord(v9);
    PC := 1818;
    D.Invoke(D.Target(2),33);
    Exit;
  B1818:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1828); goto B1828 end else begin D.Step(1824); goto B1824 end;
  B1824:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1828:
    v1 := D.Words[D.Global(3)];
    v2 := D.Token(0,1);
    D.Words[D.Check(Int64(v1)+4)] := v2;
    PC := 1834;
    D.Enter(3,D.Frame^);
    Exit;
  B1834:
    PC := 1835;
    D.Enter(13,D.Frame^);
    Exit;
  B1835:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1836;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1836: goto B1836;
    else D.Trap('invalid continuation') end;
  B1836:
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
  label B1852, B1873, B1879, B1881, B1882, B1896, B1900, B1902, B1903, B1913, B1917, B1919, B1920, B1930, B1934, B1936, B1937;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1852: goto B1852;
      1873: goto B1873;
      1879: goto B1879;
      1881: goto B1881;
      1882: goto B1882;
      1896: goto B1896;
      1900: goto B1900;
      1902: goto B1902;
      1903: goto B1903;
      1913: goto B1913;
      1917: goto B1917;
      1919: goto B1919;
      1920: goto B1920;
      1930: goto B1930;
      1934: goto B1934;
      1936: goto B1936;
      1937: goto B1937;
    else D.Trap('invalid continuation') end;
  B1852:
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
    PC := 1873;
    D.Invoke(D.Target(6),1);
    Exit;
  B1873:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1882); goto B1882 end else begin D.Step(1879); goto B1879 end;
  B1879:
    PC := 1881;
    D.Enter(21,D.Frame^);
    Exit;
  B1881:
    D.ReturnFrame();
    Exit;
  B1882:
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
    PC := 1896;
    D.Invoke(D.Target(8),15);
    Exit;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1903); goto B1903 end else begin D.Step(1900); goto B1900 end;
  B1900:
    PC := 1902;
    D.Enter(21,D.Frame^);
    Exit;
  B1902:
    D.ReturnFrame();
    Exit;
  B1903:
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
    PC := 1913;
    D.Invoke(D.Target(8),15);
    Exit;
  B1913:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1920); goto B1920 end else begin D.Step(1917); goto B1917 end;
  B1917:
    PC := 1919;
    D.Enter(21,D.Frame^);
    Exit;
  B1919:
    D.ReturnFrame();
    Exit;
  B1920:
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
    PC := 1930;
    D.Invoke(D.Target(8),15);
    Exit;
  B1930:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1937); goto B1937 end else begin D.Step(1934); goto B1934 end;
  B1934:
    PC := 1936;
    D.Enter(21,D.Frame^);
    Exit;
  B1936:
    D.ReturnFrame();
    Exit;
  B1937:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1938, B1947, B1957, B1960, B1965, B1966, B1971, B1972, B1977, B1978, B1983, B1984, B1989, B1990, B1995, B1996, B1997;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1938: goto B1938;
      1947: goto B1947;
      1957: goto B1957;
      1960: goto B1960;
      1965: goto B1965;
      1966: goto B1966;
      1971: goto B1971;
      1972: goto B1972;
      1977: goto B1977;
      1978: goto B1978;
      1983: goto B1983;
      1984: goto B1984;
      1989: goto B1989;
      1990: goto B1990;
      1995: goto B1995;
      1996: goto B1996;
      1997: goto B1997;
    else D.Trap('invalid continuation') end;
  B1938:
    D.Reserve(2);
    v1 := D.Pool()+106;
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1947;
    D.Invoke(D.Target(5),3);
    Exit;
  B1947:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) - (71));
    v3 := Ord((v2>=0) and (v2<=12));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1996); goto B1996 end else begin D.Step(1957); goto B1957 end;
  B1957:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1960:
    D.ResultWord(137);
    PC := 1965;
    D.Invoke(D.Target(5),4);
    Exit;
  B1965:
    D.ReturnFrame();
    Exit;
  B1966:
    D.ResultWord(136);
    PC := 1971;
    D.Invoke(D.Target(5),4);
    Exit;
  B1971:
    D.ReturnFrame();
    Exit;
  B1972:
    D.ResultWord(134);
    PC := 1977;
    D.Invoke(D.Target(5),4);
    Exit;
  B1977:
    D.ReturnFrame();
    Exit;
  B1978:
    D.ResultWord(135);
    PC := 1983;
    D.Invoke(D.Target(5),4);
    Exit;
  B1983:
    D.ReturnFrame();
    Exit;
  B1984:
    D.ResultWord(132);
    PC := 1989;
    D.Invoke(D.Target(5),4);
    Exit;
  B1989:
    D.ReturnFrame();
    Exit;
  B1990:
    D.ResultWord(133);
    PC := 1995;
    D.Invoke(D.Target(5),4);
    Exit;
  B1995:
    D.ReturnFrame();
    Exit;
  B1996:
    v1 := D.Argument();
    begin D.Step(1997); goto B1997 end;
  B1997:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1998, B2007, B2018, B2021, B2026, B2027, B2032, B2033, B2038, B2039, B2044, B2045, B2050, B2051, B2056, B2057, B2062, B2063, B2068, B2069, B2074, B2075, B2076;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1998: goto B1998;
      2007: goto B2007;
      2018: goto B2018;
      2021: goto B2021;
      2026: goto B2026;
      2027: goto B2027;
      2032: goto B2032;
      2033: goto B2033;
      2038: goto B2038;
      2039: goto B2039;
      2044: goto B2044;
      2045: goto B2045;
      2050: goto B2050;
      2051: goto B2051;
      2056: goto B2056;
      2057: goto B2057;
      2062: goto B2062;
      2063: goto B2063;
      2068: goto B2068;
      2069: goto B2069;
      2074: goto B2074;
      2075: goto B2075;
      2076: goto B2076;
    else D.Trap('invalid continuation') end;
  B1998:
    D.Reserve(2);
    v1 := D.Pool()+119;
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 2007;
    D.Invoke(D.Target(5),3);
    Exit;
  B2007:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) - (71));
    v3 := Ord((v2>=0) and (v2<=77));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2075); goto B2075 end else begin D.Step(2018); goto B2018 end;
  B2018:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2021:
    D.ResultWord(138);
    PC := 2026;
    D.Invoke(D.Target(5),4);
    Exit;
  B2026:
    D.ReturnFrame();
    Exit;
  B2027:
    D.ResultWord(146);
    PC := 2032;
    D.Invoke(D.Target(5),4);
    Exit;
  B2032:
    D.ReturnFrame();
    Exit;
  B2033:
    D.ResultWord(147);
    PC := 2038;
    D.Invoke(D.Target(5),4);
    Exit;
  B2038:
    D.ReturnFrame();
    Exit;
  B2039:
    D.ResultWord(148);
    PC := 2044;
    D.Invoke(D.Target(5),4);
    Exit;
  B2044:
    D.ReturnFrame();
    Exit;
  B2045:
    D.ResultWord(149);
    PC := 2050;
    D.Invoke(D.Target(5),4);
    Exit;
  B2050:
    D.ReturnFrame();
    Exit;
  B2051:
    D.ResultWord(150);
    PC := 2056;
    D.Invoke(D.Target(5),4);
    Exit;
  B2056:
    D.ReturnFrame();
    Exit;
  B2057:
    D.ResultWord(151);
    PC := 2062;
    D.Invoke(D.Target(5),4);
    Exit;
  B2062:
    D.ReturnFrame();
    Exit;
  B2063:
    D.ResultWord(152);
    PC := 2068;
    D.Invoke(D.Target(5),4);
    Exit;
  B2068:
    D.ReturnFrame();
    Exit;
  B2069:
    D.ResultWord(153);
    PC := 2074;
    D.Invoke(D.Target(5),4);
    Exit;
  B2074:
    D.ReturnFrame();
    Exit;
  B2075:
    v1 := D.Argument();
    begin D.Step(2076); goto B2076 end;
  B2076:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2077, B2086, B2097, B2100, B2105, B2106, B2111, B2112, B2117, B2118, B2123, B2124, B2129, B2130, B2135, B2136, B2141, B2142, B2147, B2148, B2151, B2164, B2171, B2172, B2178, B2183, B2184, B2190, B2195, B2196, B2197;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2077: goto B2077;
      2086: goto B2086;
      2097: goto B2097;
      2100: goto B2100;
      2105: goto B2105;
      2106: goto B2106;
      2111: goto B2111;
      2112: goto B2112;
      2117: goto B2117;
      2118: goto B2118;
      2123: goto B2123;
      2124: goto B2124;
      2129: goto B2129;
      2130: goto B2130;
      2135: goto B2135;
      2136: goto B2136;
      2141: goto B2141;
      2142: goto B2142;
      2147: goto B2147;
      2148: goto B2148;
      2151: goto B2151;
      2164: goto B2164;
      2171: goto B2171;
      2172: goto B2172;
      2178: goto B2178;
      2183: goto B2183;
      2184: goto B2184;
      2190: goto B2190;
      2195: goto B2195;
      2196: goto B2196;
      2197: goto B2197;
    else D.Trap('invalid continuation') end;
  B2077:
    D.Reserve(3);
    v1 := D.Pool()+197;
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 2086;
    D.Invoke(D.Target(5),3);
    Exit;
  B2086:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := LongInt(Int64(v1) - (63));
    v3 := Ord((v2>=0) and (v2<=20));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2196); goto B2196 end else begin D.Step(2097); goto B2097 end;
  B2097:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2100:
    D.ResultWord(128);
    PC := 2105;
    D.Invoke(D.Target(5),4);
    Exit;
  B2105:
    D.ReturnFrame();
    Exit;
  B2106:
    D.ResultWord(129);
    PC := 2111;
    D.Invoke(D.Target(5),4);
    Exit;
  B2111:
    D.ReturnFrame();
    Exit;
  B2112:
    D.ResultWord(130);
    PC := 2117;
    D.Invoke(D.Target(5),4);
    Exit;
  B2117:
    D.ReturnFrame();
    Exit;
  B2118:
    D.ResultWord(131);
    PC := 2123;
    D.Invoke(D.Target(5),4);
    Exit;
  B2123:
    D.ReturnFrame();
    Exit;
  B2124:
    D.ResultWord(144);
    PC := 2129;
    D.Invoke(D.Target(5),4);
    Exit;
  B2129:
    D.ReturnFrame();
    Exit;
  B2130:
    D.ResultWord(145);
    PC := 2135;
    D.Invoke(D.Target(5),4);
    Exit;
  B2135:
    D.ReturnFrame();
    Exit;
  B2136:
    D.ResultWord(146);
    PC := 2141;
    D.Invoke(D.Target(5),4);
    Exit;
  B2141:
    D.ReturnFrame();
    Exit;
  B2142:
    D.ResultWord(147);
    PC := 2147;
    D.Invoke(D.Target(5),4);
    Exit;
  B2147:
    D.ReturnFrame();
    Exit;
  B2148:
    PC := 2151;
    D.Invoke(D.Target(5),3);
    Exit;
  B2151:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := LongInt(Int64(v1) - (112));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1023) shr (v2 and 31)));
    if v3=0 then begin D.Step(2172); goto B2172 end else begin D.Step(2164); goto B2164 end;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(148) + (v1));
    D.ResultWord(v2);
    PC := 2171;
    D.Invoke(D.Target(5),4);
    Exit;
  B2171:
    D.ReturnFrame();
    Exit;
  B2172:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 110);
    if v2=0 then begin D.Step(2184); goto B2184 end else begin D.Step(2178); goto B2178 end;
  B2178:
    D.ResultWord(132);
    PC := 2183;
    D.Invoke(D.Target(5),4);
    Exit;
  B2183:
    D.ReturnFrame();
    Exit;
  B2184:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 77);
    if v2=0 then begin D.Step(2197); goto B2197 end else begin D.Step(2190); goto B2190 end;
  B2190:
    D.ResultWord(133);
    PC := 2195;
    D.Invoke(D.Target(5),4);
    Exit;
  B2195:
    D.ReturnFrame();
    Exit;
  B2196:
    v1 := D.Argument();
    begin D.Step(2197); goto B2197 end;
  B2197:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2198, B2205, B2215, B2221, B2230, B2235, B2237, B2239, B2245, B2247, B2249, B2255, B2257, B2261;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2198: goto B2198;
      2205: goto B2205;
      2215: goto B2215;
      2221: goto B2221;
      2230: goto B2230;
      2235: goto B2235;
      2237: goto B2237;
      2239: goto B2239;
      2245: goto B2245;
      2247: goto B2247;
      2249: goto B2249;
      2255: goto B2255;
      2257: goto B2257;
      2261: goto B2261;
    else D.Trap('invalid continuation') end;
  B2198:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    if v3=0 then begin D.Step(2230); goto B2230 end else begin D.Step(2205); goto B2205 end;
  B2205:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (45));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2230); goto B2230 end else begin D.Step(2215); goto B2215 end;
  B2215:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 82);
    if v2=0 then begin D.Step(2230); goto B2230 end else begin D.Step(2221); goto B2221 end;
  B2221:
    v1 := D.Pool()+218;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>82) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(2230); goto B2230 end;
  B2230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(2239); goto B2239 end else begin D.Step(2235); goto B2235 end;
  B2235:
    D.ResultWord(0);
    PC := 2237;
    D.Enter(2,D.Frame^);
    Exit;
  B2237:
    begin D.Step(2257); goto B2257 end;
  B2239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 21);
    if v2=0 then begin D.Step(2249); goto B2249 end else begin D.Step(2245); goto B2245 end;
  B2245:
    D.ResultWord(1);
    PC := 2247;
    D.Enter(2,D.Frame^);
    Exit;
  B2247:
    begin D.Step(2257); goto B2257 end;
  B2249:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 24);
    if v2=0 then begin D.Step(2257); goto B2257 end else begin D.Step(2255); goto B2255 end;
  B2255:
    D.ResultWord(2);
    PC := 2257;
    D.Enter(2,D.Frame^);
    Exit;
  B2257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2261;
    D.Invoke(D.Target(5),4);
    Exit;
  B2261:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2262, B2264, B2267, B2272, B2276, B2278, B2284, B2286, B2288, B2294, B2296, B2298, B2302, B2304, B2306, B2309;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2262: goto B2262;
      2264: goto B2264;
      2267: goto B2267;
      2272: goto B2272;
      2276: goto B2276;
      2278: goto B2278;
      2284: goto B2284;
      2286: goto B2286;
      2288: goto B2288;
      2294: goto B2294;
      2296: goto B2296;
      2298: goto B2298;
      2302: goto B2302;
      2304: goto B2304;
      2306: goto B2306;
      2309: goto B2309;
    else D.Trap('invalid continuation') end;
  B2262:
    D.Reserve(1);
    begin D.Step(2264); goto B2264 end;
  B2264:
    PC := 2267;
    D.Invoke(D.Target(5),3);
    Exit;
  B2267:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    if v3=0 then begin D.Step(2278); goto B2278 end else begin D.Step(2272); goto B2272 end;
  B2272:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2276;
    D.Invoke(D.Target(5),4);
    Exit;
  B2276:
    begin D.Step(2264); goto B2264 end;
  B2278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(2288); goto B2288 end else begin D.Step(2284); goto B2284 end;
  B2284:
    PC := 2286;
    D.Enter(24,D.Frame^);
    Exit;
  B2286:
    begin D.Step(2264); goto B2264 end;
  B2288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 224);
    if v2=0 then begin D.Step(2298); goto B2298 end else begin D.Step(2294); goto B2294 end;
  B2294:
    PC := 2296;
    D.Enter(22,D.Frame^);
    Exit;
  B2296:
    begin D.Step(2264); goto B2264 end;
  B2298:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2306); goto B2306 end else begin D.Step(2302); goto B2302 end;
  B2302:
    PC := 2304;
    D.Enter(23,D.Frame^);
    Exit;
  B2304:
    begin D.Step(2264); goto B2264 end;
  B2306:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2309;
    D.Enter(25,D.Frame^);
    Exit;
  B2309:
    begin D.Step(2264); goto B2264 end;
  end;
  procedure Routine0;
  label B2311, B2319, B2324, B2327, B2333;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2311: goto B2311;
      2319: goto B2319;
      2324: goto B2324;
      2327: goto B2327;
      2333: goto B2333;
    else D.Trap('invalid continuation') end;
  B2311:
    v1 := D.Global(4);
    v2 := D.Global(5);
    v3 := D.Global(6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2319;
    D.Enter(20,D.Frame^);
    Exit;
  B2319:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2324;
    D.Enter(19,D.Frame^);
    Exit;
  B2324:
    PC := 2327;
    D.Invoke(D.Target(6),8);
    Exit;
  B2327:
    v1 := D.Token(0,26);
    D.ResultWord(v1);
    PC := 2333;
    D.Invoke(D.Target(5),8);
    Exit;
  B2333:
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
    786..1058: Routine5;
    1061..1114: Routine12;
    1115..1115: Routine13;
    1161..1170: Routine15;
    1172..1317: Routine16;
    1318..1353: Routine17;
    1354..1601: Routine14;
    1603..1676: Routine18;
    1677..1835: Routine19;
    1836..1836: Routine21;
    1852..1937: Routine20;
    1938..1997: Routine22;
    1998..2076: Routine23;
    2077..2197: Routine24;
    2198..2261: Routine25;
    2262..2309: Routine26;
    2311..2333: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

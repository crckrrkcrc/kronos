unit ExAot198_libBIO;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib/libBIO.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init198(var Image: TCodeModule);
procedure Run198(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init198(var Image: TCodeModule);
  const DataBytes: array[0..163] of Byte = (
    108,105,98,66,73,79,0,0,37,37,115,0,238,197,213,196,193,222,193,32,208,210,201,32,196,207,211,212,213,208,197,32,
    203,32,198,193,202,204,213,46,92,110,230,193,202,204,32,32,32,58,32,34,37,115,34,46,92,110,240,210,201,222,201,206,
    193,58,32,34,37,115,34,46,0,0,0,0,101,1,0,0,130,0,0,0,144,0,0,0,163,0,0,0,173,0,0,0,
    183,0,0,0,197,0,0,0,211,0,0,0,241,0,0,0,225,0,0,0,255,0,0,0,15,1,0,0,31,1,0,0,
    44,1,0,0,57,1,0,0,76,1,0,0,72,0,0,0,77,0,0,0,3,0,0,0,20,0,0,0,2,0,0,0,
    5,0,0,0);

  begin with Image do begin
    Name := 'libBIO'; Path := Name+'.pas';
    Pool := 19; Procs := 18; Code := Procs;
    Multi := 2; Extra := 25;
    Globals := 9; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 199;
    Imports[1].Target := 38;
    Imports[2].Target := 0;
    Imports[3].Target := 36;
  end end;

procedure Run198(var PC: Integer; const D: TDirectContext);
  procedure Routine16;
  label B72, B76;
  var v1: LongInt;
  begin
    case PC of
      72: goto B72;
      76: goto B76;
    else D.Trap('invalid continuation') end;
  B72:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 76;
    D.Invoke(D.Target(2),19);
    Exit;
  B76:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B77, B83, B104, B123, B125, B129;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      77: goto B77;
      83: goto B83;
      104: goto B104;
      123: goto B123;
      125: goto B125;
      129: goto B129;
    else D.Trap('invalid continuation') end;
  B77:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(125); goto B125 end else begin D.Step(83); goto B83 end;
  B83:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.ExternalWord(D.Target(1),9);
    v4 := D.Pool()+2;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 104;
    D.Invoke(D.Target(3),6);
    Exit;
  B104:
    D.Release(2);
    v1 := D.Pool()+3;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(1),10);
    D.Store(v3);
    v4 := D.Words[D.Global(3)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(60);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 123;
    D.Invoke(D.Target(4),3);
    Exit;
  B123:
    D.Release(2);
    begin D.Step(125); goto B125 end;
  B125:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 129;
    D.Invoke(D.Target(2),20);
    Exit;
  B129:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B130, B133, B141, B143;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      130: goto B130;
      133: goto B133;
      141: goto B141;
      143: goto B143;
    else D.Trap('invalid continuation') end;
  B130:
    D.SaveValues();
    PC := 133;
    D.Enter(16,D.Frame^);
    Exit;
  B133:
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
    PC := 141;
    D.Invoke(D.Target(1),1);
    Exit;
  B141:
    PC := 143;
    D.Enter(17,D.Frame^);
    Exit;
  B143:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B144, B147, B158, B162;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      144: goto B144;
      147: goto B147;
      158: goto B158;
      162: goto B162;
    else D.Trap('invalid continuation') end;
  B144:
    D.SaveValues();
    PC := 147;
    D.Enter(16,D.Frame^);
    Exit;
  B147:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 158;
    D.Invoke(D.Target(1),2);
    Exit;
  B158:
    D.Release(1);
    PC := 162;
    D.Enter(17,D.Frame^);
    Exit;
  B162:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B163, B166, B170, B172;
  var v1: LongInt;
  begin
    case PC of
      163: goto B163;
      166: goto B166;
      170: goto B170;
      172: goto B172;
    else D.Trap('invalid continuation') end;
  B163:
    v1 := D.Argument();
    D.Store(v1);
    PC := 166;
    D.Enter(16,D.Frame^);
    Exit;
  B166:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 170;
    D.Invoke(D.Target(1),3);
    Exit;
  B170:
    PC := 172;
    D.Enter(17,D.Frame^);
    Exit;
  B172:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B173, B176, B180, B182;
  var v1: LongInt;
  begin
    case PC of
      173: goto B173;
      176: goto B176;
      180: goto B180;
      182: goto B182;
    else D.Trap('invalid continuation') end;
  B173:
    v1 := D.Argument();
    D.Store(v1);
    PC := 176;
    D.Enter(16,D.Frame^);
    Exit;
  B176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 180;
    D.Invoke(D.Target(1),4);
    Exit;
  B180:
    PC := 182;
    D.Enter(17,D.Frame^);
    Exit;
  B182:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B183, B189, B194, B196;
  var v1, v2: LongInt;
  begin
    case PC of
      183: goto B183;
      189: goto B189;
      194: goto B194;
      196: goto B196;
    else D.Trap('invalid continuation') end;
  B183:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 189;
    D.Enter(16,D.Frame^);
    Exit;
  B189:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 194;
    D.Invoke(D.Target(1),19);
    Exit;
  B194:
    PC := 196;
    D.Enter(17,D.Frame^);
    Exit;
  B196:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B197, B203, B208, B210;
  var v1, v2: LongInt;
  begin
    case PC of
      197: goto B197;
      203: goto B203;
      208: goto B208;
      210: goto B210;
    else D.Trap('invalid continuation') end;
  B197:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 203;
    D.Enter(16,D.Frame^);
    Exit;
  B203:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 208;
    D.Invoke(D.Target(1),20);
    Exit;
  B208:
    PC := 210;
    D.Enter(17,D.Frame^);
    Exit;
  B210:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B211, B217, B222, B224;
  var v1, v2: LongInt;
  begin
    case PC of
      211: goto B211;
      217: goto B217;
      222: goto B222;
      224: goto B224;
    else D.Trap('invalid continuation') end;
  B211:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 217;
    D.Enter(16,D.Frame^);
    Exit;
  B217:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 222;
    D.Invoke(D.Target(1),21);
    Exit;
  B222:
    PC := 224;
    D.Enter(17,D.Frame^);
    Exit;
  B224:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B225, B232, B238, B240;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      225: goto B225;
      232: goto B232;
      238: goto B238;
      240: goto B240;
    else D.Trap('invalid continuation') end;
  B225:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    PC := 232;
    D.Enter(16,D.Frame^);
    Exit;
  B232:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 238;
    D.Invoke(D.Target(1),16);
    Exit;
  B238:
    PC := 240;
    D.Enter(17,D.Frame^);
    Exit;
  B240:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B241, B246, B250, B253;
  var v1: LongInt;
  begin
    case PC of
      241: goto B241;
      246: goto B246;
      250: goto B250;
      253: goto B253;
    else D.Trap('invalid continuation') end;
  B241:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 246;
    D.Enter(16,D.Frame^);
    Exit;
  B246:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 250;
    D.Invoke(D.Target(1),18);
    Exit;
  B250:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 253;
    D.Enter(17,D.Frame^);
    Exit;
  B253:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B255, B262, B268, B270;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      255: goto B255;
      262: goto B262;
      268: goto B268;
      270: goto B270;
    else D.Trap('invalid continuation') end;
  B255:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    PC := 262;
    D.Enter(16,D.Frame^);
    Exit;
  B262:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 268;
    D.Invoke(D.Target(1),30);
    Exit;
  B268:
    PC := 270;
    D.Enter(17,D.Frame^);
    Exit;
  B270:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B271, B278, B284, B286;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      271: goto B271;
      278: goto B278;
      284: goto B284;
      286: goto B286;
    else D.Trap('invalid continuation') end;
  B271:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    PC := 278;
    D.Enter(16,D.Frame^);
    Exit;
  B278:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 284;
    D.Invoke(D.Target(1),31);
    Exit;
  B284:
    PC := 286;
    D.Enter(17,D.Frame^);
    Exit;
  B286:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B287, B290, B297, B299;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      287: goto B287;
      290: goto B290;
      297: goto B297;
      299: goto B299;
    else D.Trap('invalid continuation') end;
  B287:
    D.SaveValues();
    PC := 290;
    D.Enter(16,D.Frame^);
    Exit;
  B290:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 297;
    D.Invoke(D.Target(1),32);
    Exit;
  B297:
    PC := 299;
    D.Enter(17,D.Frame^);
    Exit;
  B299:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B300, B303, B310, B312;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      300: goto B300;
      303: goto B303;
      310: goto B310;
      312: goto B312;
    else D.Trap('invalid continuation') end;
  B300:
    D.SaveValues();
    PC := 303;
    D.Enter(16,D.Frame^);
    Exit;
  B303:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 310;
    D.Invoke(D.Target(1),33);
    Exit;
  B310:
    PC := 312;
    D.Enter(17,D.Frame^);
    Exit;
  B312:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B313, B316, B327, B331;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      313: goto B313;
      316: goto B316;
      327: goto B327;
      331: goto B331;
    else D.Trap('invalid continuation') end;
  B313:
    D.SaveValues();
    PC := 316;
    D.Enter(16,D.Frame^);
    Exit;
  B316:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 327;
    D.Invoke(D.Target(1),46);
    Exit;
  B327:
    D.Release(1);
    PC := 331;
    D.Enter(17,D.Frame^);
    Exit;
  B331:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B332, B335, B352, B356;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      332: goto B332;
      335: goto B335;
      352: goto B352;
      356: goto B356;
    else D.Trap('invalid continuation') end;
  B332:
    D.SaveValues();
    PC := 335;
    D.Enter(16,D.Frame^);
    Exit;
  B335:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 352;
    D.Invoke(D.Target(1),47);
    Exit;
  B352:
    D.Release(2);
    PC := 356;
    D.Enter(17,D.Frame^);
    Exit;
  B356:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B357, B361;
  var v1: LongInt;
  begin
    case PC of
      357: goto B357;
      361: goto B361;
    else D.Trap('invalid continuation') end;
  B357:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 361;
    D.Invoke(D.Target(2),18);
    Exit;
  B361:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    72..76: Routine16;
    77..129: Routine17;
    130..143: Routine1;
    144..162: Routine2;
    163..172: Routine3;
    173..182: Routine4;
    183..196: Routine5;
    197..210: Routine6;
    211..224: Routine7;
    225..240: Routine9;
    241..253: Routine8;
    255..270: Routine10;
    271..286: Routine11;
    287..299: Routine12;
    300..312: Routine13;
    313..331: Routine14;
    332..356: Routine15;
    357..361: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.

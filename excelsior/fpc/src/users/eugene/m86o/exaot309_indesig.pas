unit ExAot309_inDesig;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86o/inDesig.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init309(var Image: TCodeModule);
procedure Run309(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init309(var Image: TCodeModule);
  const DataBytes: array[0..2635] of Byte = (
    105,110,68,101,115,105,103,0,112,97,110,105,99,58,32,101,114,114,111,114,32,105,110,32,99,111,109,112,105,108,101,114,
    0,0,0,0,114,97,110,103,101,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,65,68,82,58,32,105,108,108,
    101,103,97,108,32,112,97,114,97,109,101,116,101,114,0,0,117,110,114,101,97,108,105,122,101,100,32,115,116,97,116,101,
    109,101,110,116,0,0,0,0,76,79,87,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,0,82,1,0,0,
    52,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,
    89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,8,1,0,0,20,1,0,0,89,1,0,0,
    36,1,0,0,89,1,0,0,14,1,0,0,28,1,0,0,44,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,
    89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,
    89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,
    89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,
    89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,
    89,1,0,0,89,1,0,0,89,1,0,0,58,1,0,0,64,1,0,0,89,1,0,0,89,1,0,0,89,1,0,0,
    70,1,0,0,76,1,0,0,140,1,0,0,121,1,0,0,133,1,0,0,147,1,0,0,154,1,0,0,161,1,0,0,
    168,1,0,0,178,1,0,0,188,1,0,0,195,1,0,0,202,1,0,0,209,1,0,0,216,1,0,0,223,1,0,0,
    72,73,71,72,58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,84,2,0,0,66,2,0,0,91,2,0,0,
    91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,
    91,2,0,0,91,2,0,0,91,2,0,0,54,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,
    60,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,
    91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,
    91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,
    91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,
    91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,
    91,2,0,0,69,2,0,0,72,2,0,0,91,2,0,0,91,2,0,0,91,2,0,0,75,2,0,0,78,2,0,0,
    114,97,110,103,101,32,109,117,115,116,32,98,101,32,99,111,110,115,116,97,110,116,0,0,76,69,78,58,32,105,110,116,
    101,103,101,114,32,111,118,101,114,102,108,111,119,0,0,0,76,69,78,58,32,105,108,108,101,103,97,108,32,116,121,112,
    101,0,0,0,131,3,0,0,113,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,92,3,0,0,
    62,3,0,0,70,3,0,0,95,3,0,0,98,3,0,0,80,3,0,0,138,3,0,0,138,3,0,0,101,3,0,0,
    138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,107,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,
    138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,
    138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,
    138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,
    138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,
    138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,138,3,0,0,116,3,0,0,119,3,0,0,138,3,0,0,
    138,3,0,0,138,3,0,0,122,3,0,0,125,3,0,0,191,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,
    250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,
    250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,
    250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,
    250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,
    250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,
    250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,
    250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,191,3,0,0,
    191,3,0,0,250,3,0,0,250,3,0,0,250,3,0,0,191,3,0,0,42,4,0,0,22,4,0,0,34,4,0,0,
    50,4,0,0,58,4,0,0,66,4,0,0,98,4,0,0,106,4,0,0,114,4,0,0,135,4,0,0,74,4,0,0,
    82,4,0,0,90,4,0,0,156,4,0,0,204,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,
    230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,
    230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,
    230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,
    230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,
    230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,
    230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,
    230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,230,4,0,0,204,4,0,0,204,4,0,0,
    230,4,0,0,230,4,0,0,230,4,0,0,204,4,0,0,36,85,110,115,77,111,108,0,179,7,0,0,195,7,0,0,
    242,7,0,0,211,7,0,0,48,9,0,0,122,9,0,0,122,9,0,0,15,9,0,0,122,9,0,0,55,9,0,0,
    66,9,0,0,77,9,0,0,26,9,0,0,37,9,0,0,122,9,0,0,122,9,0,0,88,9,0,0,99,9,0,0,
    110,9,0,0,109,117,115,116,32,98,101,32,100,121,110,97,114,114,0,0,109,117,115,116,32,98,101,32,100,121,110,97,
    114,114,0,0,36,66,115,116,82,110,103,0,97,103,103,114,101,103,97,116,101,32,115,105,122,101,32,109,117,115,116,32,
    98,101,32,99,111,110,115,116,97,110,116,0,105,108,108,101,103,97,108,32,116,121,112,101,32,99,111,110,118,101,114,115,
    105,111,110,0,105,108,108,101,103,97,108,32,116,121,112,101,32,99,111,110,118,101,114,115,105,111,110,0,109,117,115,116,
    32,98,101,32,100,101,115,105,103,110,97,116,111,114,0,0,94,14,0,0,99,14,0,0,156,14,0,0,156,14,0,0,
    122,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,
    156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,
    156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,
    150,14,0,0,156,14,0,0,156,14,0,0,145,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,
    156,14,0,0,140,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,
    156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,
    156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,
    109,14,0,0,118,14,0,0,156,14,0,0,156,14,0,0,156,14,0,0,113,14,0,0,104,14,0,0,109,117,115,116,
    32,98,101,32,100,101,115,105,103,110,97,116,111,114,0,0,95,15,0,0,169,15,0,0,169,15,0,0,62,15,0,0,
    169,15,0,0,102,15,0,0,113,15,0,0,124,15,0,0,73,15,0,0,84,15,0,0,169,15,0,0,169,15,0,0,
    135,15,0,0,146,15,0,0,157,15,0,0,212,14,0,0,217,14,0,0,25,15,0,0,25,15,0,0,245,14,0,0,
    25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,
    25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,
    25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,18,15,0,0,
    25,15,0,0,25,15,0,0,13,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,
    8,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,
    25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,
    25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,25,15,0,0,229,14,0,0,
    240,14,0,0,25,15,0,0,25,15,0,0,25,15,0,0,234,14,0,0,223,14,0,0,198,15,0,0,101,1,0,0,
    155,10,0,0,194,0,0,0,210,0,0,0,226,0,0,0,16,2,0,0,24,3,0,0,150,3,0,0,166,3,0,0,
    254,3,0,0,182,4,0,0,137,6,0,0,132,8,0,0,234,4,0,0,236,10,0,0,54,14,0,0,168,14,0,0,
    140,0,0,0,169,0,0,0,235,1,0,0,103,2,0,0,131,2,0,0,188,2,0,0,204,5,0,0,229,8,0,0,
    134,9,0,0,198,9,0,0,230,9,0,0,9,10,0,0,55,10,0,0,161,11,0,0,68,13,0,0,233,13,0,0,
    181,15,0,0,3,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'inDesig'; Path := Name+'.pas';
    Pool := 622; Procs := 35; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 16; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 312;
    Imports[1].Target := 316;
    Imports[2].Target := 307;
    Imports[3].Target := 332;
    Imports[4].Target := 334;
    Imports[5].Target := 331;
    Imports[6].Target := 327;
    Imports[7].Target := 333;
    Imports[8].Target := 328;
  end end;

procedure Run309(var PC: Integer; const D: TDirectContext);
  procedure Routine18;
  label B140, B150, B154, B166;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      140: goto B140;
      150: goto B150;
      154: goto B154;
      166: goto B166;
    else D.Trap('invalid continuation') end;
  B140:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(154); goto B154 end else begin D.Step(150); goto B150 end;
  B150:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(4)] := v2;
    begin D.Step(154); goto B154 end;
  B154:
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(1),10);
    D.Store(v6);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 166;
    D.IndirectCall();
    Exit;
  B166:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B169, B181, B182, B193;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      169: goto B169;
      181: goto B181;
      182: goto B182;
      193: goto B193;
    else D.Trap('invalid continuation') end;
  B169:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(776) shr (v4 and 31)));
    if v5=0 then begin D.Step(182); goto B182 end else begin D.Step(181); goto B181 end;
  B181:
    D.ReturnFrame();
    Exit;
  B182:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 193;
    D.Enter(18,D.Frame^);
    Exit;
  B193:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B194, B209;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      194: goto B194;
      209: goto B209;
    else D.Trap('invalid continuation') end;
  B194:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(3)];
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 209;
    D.Invoke(D.Target(8),16);
    Exit;
  B209:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B210, B225;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      210: goto B210;
      225: goto B225;
    else D.Trap('invalid continuation') end;
  B210:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(3)];
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 225;
    D.Invoke(D.Target(8),17);
    Exit;
  B225:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B226, B239, B250, B261, B264, B269, B270, B275, B276, B284, B292, B300, B308, B313, B314, B319, B320, B325, B326, B331, B332, B337, B338, B343, B344, B345, B356;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      226: goto B226;
      239: goto B239;
      250: goto B250;
      261: goto B261;
      264: goto B264;
      269: goto B269;
      270: goto B270;
      275: goto B275;
      276: goto B276;
      284: goto B284;
      292: goto B292;
      300: goto B300;
      308: goto B308;
      313: goto B313;
      314: goto B314;
      319: goto B319;
      320: goto B320;
      325: goto B325;
      326: goto B326;
      331: goto B331;
      332: goto B332;
      337: goto B337;
      338: goto B338;
      343: goto B343;
      344: goto B344;
      345: goto B345;
      356: goto B356;
    else D.Trap('invalid continuation') end;
  B226:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+31;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(250); goto B250 end else begin D.Step(239); goto B239 end;
  B239:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 250;
    D.Enter(18,D.Frame^);
    Exit;
  B250:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(344); goto B344 end else begin D.Step(261); goto B261 end;
  B261:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B264:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 269;
    D.Enter(3,D.Frame^);
    Exit;
  B269:
    D.ReturnFrame();
    Exit;
  B270:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 275;
    D.Enter(3,D.Frame^);
    Exit;
  B275:
    D.ReturnFrame();
    Exit;
  B276:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B300:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B308:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 313;
    D.Enter(5,D.Frame^);
    Exit;
  B313:
    D.ReturnFrame();
    Exit;
  B314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 319;
    D.Enter(5,D.Frame^);
    Exit;
  B319:
    D.ReturnFrame();
    Exit;
  B320:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 325;
    D.Enter(5,D.Frame^);
    Exit;
  B325:
    D.ReturnFrame();
    Exit;
  B326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 331;
    D.Enter(5,D.Frame^);
    Exit;
  B331:
    D.ReturnFrame();
    Exit;
  B332:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 337;
    D.Enter(5,D.Frame^);
    Exit;
  B337:
    D.ReturnFrame();
    Exit;
  B338:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 343;
    D.Enter(5,D.Frame^);
    Exit;
  B343:
    D.ReturnFrame();
    Exit;
  B344:
    v1 := D.Argument();
    begin D.Step(345); goto B345 end;
  B345:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+26;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 356;
    D.Enter(18,D.Frame^);
    Exit;
  B356:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B357, B374, B377, B388, B389, B396, B403, B410, B417, B424, B434, B444, B451, B458, B465, B472, B479, B486, B490;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      357: goto B357;
      374: goto B374;
      377: goto B377;
      388: goto B388;
      389: goto B389;
      396: goto B396;
      403: goto B403;
      410: goto B410;
      417: goto B417;
      424: goto B424;
      434: goto B434;
      444: goto B444;
      451: goto B451;
      458: goto B458;
      465: goto B465;
      472: goto B472;
      479: goto B479;
      486: goto B486;
      490: goto B490;
    else D.Trap('invalid continuation') end;
  B357:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+98;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) - (2));
    v7 := Ord((v6>=0) and (v6<=13));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(486); goto B486 end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B377:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 388;
    D.Enter(18,D.Frame^);
    Exit;
  B388:
    D.ReturnFrame();
    Exit;
  B389:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B396:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B403:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B410:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B417:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B424:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 5;
    D.ReturnFrame();
    Exit;
  B434:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 7;
    D.ReturnFrame();
    Exit;
  B444:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B458:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B465:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B472:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B479:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B486:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B490:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B491, B498, B500, B507, B509, B515, B519, B520, B527;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      491: goto B491;
      498: goto B498;
      500: goto B500;
      507: goto B507;
      509: goto B509;
      515: goto B515;
      519: goto B519;
      520: goto B520;
      527: goto B527;
    else D.Trap('invalid continuation') end;
  B491:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 498;
    D.Invoke(D.Target(8),8);
    Exit;
  B498:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(507); goto B507 end end else begin D.Step(500); goto B500 end;
  B500:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 507;
    D.Invoke(D.Target(8),11);
    Exit;
  B507:
    v1 := D.Argument();
    if v1=0 then begin D.Step(520); goto B520 end else begin D.Step(509); goto B509 end;
  B509:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 515;
    D.Enter(16,D.Frame^);
    Exit;
  B515:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 519;
    D.Enter(1,D.Frame^);
    Exit;
  B519:
    D.ReturnFrame();
    Exit;
  B520:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 527;
    D.Enter(6,D.Frame^);
    Exit;
  B527:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B528, B541, B552, B563, B566, B571, B572, B577, B578, B580, B581, B583, B584, B586, B587, B589, B590, B595, B596, B601, B602, B603, B614;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      528: goto B528;
      541: goto B541;
      552: goto B552;
      563: goto B563;
      566: goto B566;
      571: goto B571;
      572: goto B572;
      577: goto B577;
      578: goto B578;
      580: goto B580;
      581: goto B581;
      583: goto B583;
      584: goto B584;
      586: goto B586;
      587: goto B587;
      589: goto B589;
      590: goto B590;
      595: goto B595;
      596: goto B596;
      601: goto B601;
      602: goto B602;
      603: goto B603;
      614: goto B614;
    else D.Trap('invalid continuation') end;
  B528:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+117;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(552); goto B552 end else begin D.Step(541); goto B541 end;
  B541:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 552;
    D.Enter(18,D.Frame^);
    Exit;
  B552:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(602); goto B602 end else begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B566:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 571;
    D.Enter(4,D.Frame^);
    Exit;
  B571:
    D.ReturnFrame();
    Exit;
  B572:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 577;
    D.Enter(4,D.Frame^);
    Exit;
  B577:
    D.ReturnFrame();
    Exit;
  B578:
    PC := 580;
    D.Enter(20,D.Frame^);
    Exit;
  B580:
    D.ReturnFrame();
    Exit;
  B581:
    PC := 583;
    D.Enter(20,D.Frame^);
    Exit;
  B583:
    D.ReturnFrame();
    Exit;
  B584:
    PC := 586;
    D.Enter(20,D.Frame^);
    Exit;
  B586:
    D.ReturnFrame();
    Exit;
  B587:
    PC := 589;
    D.Enter(20,D.Frame^);
    Exit;
  B589:
    D.ReturnFrame();
    Exit;
  B590:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 595;
    D.Enter(6,D.Frame^);
    Exit;
  B595:
    D.ReturnFrame();
    Exit;
  B596:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 601;
    D.Enter(6,D.Frame^);
    Exit;
  B601:
    D.ReturnFrame();
    Exit;
  B602:
    v1 := D.Argument();
    begin D.Step(603); goto B603 end;
  B603:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+112;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 614;
    D.Enter(18,D.Frame^);
    Exit;
  B614:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B615, B628, B629, B634, B642;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      615: goto B615;
      628: goto B628;
      629: goto B629;
      634: goto B634;
      642: goto B642;
    else D.Trap('invalid continuation') end;
  B615:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord((Cardinal(v5)<32) and Odd(Cardinal(776) shr (v5 and 31)));
    if v6=0 then begin D.Step(629); goto B629 end else begin D.Step(628); goto B628 end;
  B628:
    D.ReturnFrame();
    Exit;
  B629:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 634;
    D.Invoke(D.Target(7),18);
    Exit;
  B634:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 642;
    D.Invoke(D.Target(7),17);
    Exit;
  B642:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B643, B655, B657, B664, B666, B671, B674, B679, B687, B692, B699;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      643: goto B643;
      655: goto B655;
      657: goto B657;
      664: goto B664;
      666: goto B666;
      671: goto B671;
      674: goto B674;
      679: goto B679;
      687: goto B687;
      692: goto B692;
      699: goto B699;
    else D.Trap('invalid continuation') end;
  B643:
    D.Reserve(1);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 655;
    D.Invoke(D.Target(8),8);
    Exit;
  B655:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(664); goto B664 end end else begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 664;
    D.Invoke(D.Target(8),11);
    Exit;
  B664:
    v1 := D.Argument();
    if v1=0 then begin D.Step(692); goto B692 end else begin D.Step(666); goto B666 end;
  B666:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 671;
    D.Enter(16,D.Frame^);
    Exit;
  B671:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 674;
    D.Enter(1,D.Frame^);
    Exit;
  B674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 679;
    D.Invoke(D.Target(7),18);
    Exit;
  B679:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(3)];
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 687;
    D.Invoke(D.Target(7),6);
    Exit;
  B687:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B692:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 699;
    D.Enter(7,D.Frame^);
    Exit;
  B699:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B700, B740, B747, B755, B763, B779, B791;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      700: goto B700;
      740: goto B740;
      747: goto B747;
      755: goto B755;
      763: goto B763;
      779: goto B779;
      791: goto B791;
    else D.Trap('invalid continuation') end;
  B700:
    D.Reserve(3);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(8),19);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(8),20);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v3)+Int64(v6)*10);
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v9,v10,4);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(v12) + (4));
    D.ForwardWords(v11,v13,4);
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+9)];
    D.ResultWord(v14);
    D.ResultWord(v16);
    D.ResultWord(v18);
    PC := 740;
    D.Enter(21,D.Frame^);
    Exit;
  B740:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 747;
    D.Enter(21,D.Frame^);
    Exit;
  B747:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(779); goto B779 end else begin D.Step(755); goto B755 end;
  B755:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(779); goto B779 end else begin D.Step(763); goto B763 end;
  B763:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(3)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(Int64(v5)+1)] := v11;
    D.ReturnFrame();
    Exit;
  B779:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+184;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 791;
    D.Enter(18,D.Frame^);
    Exit;
  B791:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B792, B805, B816, B827, B830, B838, B848, B859, B860, B862, B863, B865, B866, B868, B869, B874, B875, B880, B881, B883, B884, B886, B887, B889, B890, B892, B893, B898, B899, B904, B905, B906, B917;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      792: goto B792;
      805: goto B805;
      816: goto B816;
      827: goto B827;
      830: goto B830;
      838: goto B838;
      848: goto B848;
      859: goto B859;
      860: goto B860;
      862: goto B862;
      863: goto B863;
      865: goto B865;
      866: goto B866;
      868: goto B868;
      869: goto B869;
      874: goto B874;
      875: goto B875;
      880: goto B880;
      881: goto B881;
      883: goto B883;
      884: goto B884;
      886: goto B886;
      887: goto B887;
      889: goto B889;
      890: goto B890;
      892: goto B892;
      893: goto B893;
      898: goto B898;
      899: goto B899;
      904: goto B904;
      905: goto B905;
      906: goto B906;
      917: goto B917;
    else D.Trap('invalid continuation') end;
  B792:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+201;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(816); goto B816 end else begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 816;
    D.Enter(18,D.Frame^);
    Exit;
  B816:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(905); goto B905 end else begin D.Step(827); goto B827 end;
  B827:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B830:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 2;
    D.ReturnFrame();
    Exit;
  B838:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 256;
    D.ReturnFrame();
    Exit;
  B848:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+190;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 859;
    D.Enter(18,D.Frame^);
    Exit;
  B859:
    D.ReturnFrame();
    Exit;
  B860:
    PC := 862;
    D.Enter(23,D.Frame^);
    Exit;
  B862:
    D.ReturnFrame();
    Exit;
  B863:
    PC := 865;
    D.Enter(23,D.Frame^);
    Exit;
  B865:
    D.ReturnFrame();
    Exit;
  B866:
    PC := 868;
    D.Enter(23,D.Frame^);
    Exit;
  B868:
    D.ReturnFrame();
    Exit;
  B869:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 874;
    D.Enter(7,D.Frame^);
    Exit;
  B874:
    D.ReturnFrame();
    Exit;
  B875:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 880;
    D.Enter(7,D.Frame^);
    Exit;
  B880:
    D.ReturnFrame();
    Exit;
  B881:
    PC := 883;
    D.Enter(22,D.Frame^);
    Exit;
  B883:
    D.ReturnFrame();
    Exit;
  B884:
    PC := 886;
    D.Enter(22,D.Frame^);
    Exit;
  B886:
    D.ReturnFrame();
    Exit;
  B887:
    PC := 889;
    D.Enter(22,D.Frame^);
    Exit;
  B889:
    D.ReturnFrame();
    Exit;
  B890:
    PC := 892;
    D.Enter(22,D.Frame^);
    Exit;
  B892:
    D.ReturnFrame();
    Exit;
  B893:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 898;
    D.Enter(7,D.Frame^);
    Exit;
  B898:
    D.ReturnFrame();
    Exit;
  B899:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 904;
    D.Enter(7,D.Frame^);
    Exit;
  B904:
    D.ReturnFrame();
    Exit;
  B905:
    v1 := D.Argument();
    begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+196;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 917;
    D.Enter(18,D.Frame^);
    Exit;
  B917:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B918, B933;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      918: goto B918;
      933: goto B933;
    else D.Trap('invalid continuation') end;
  B918:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(3)];
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 933;
    D.Invoke(D.Target(8),18);
    Exit;
  B933:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B934, B956, B959, B965, B967, B973, B975, B979, B982, B987, B995, B1002, B1009, B1013, B1016, B1017, B1018, B1021;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      934: goto B934;
      956: goto B956;
      959: goto B959;
      965: goto B965;
      967: goto B967;
      973: goto B973;
      975: goto B975;
      979: goto B979;
      982: goto B982;
      987: goto B987;
      995: goto B995;
      1002: goto B1002;
      1009: goto B1009;
      1013: goto B1013;
      1016: goto B1016;
      1017: goto B1017;
      1018: goto B1018;
      1021: goto B1021;
    else D.Trap('invalid continuation') end;
  B934:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+268;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (3));
    v8 := Ord((v7>=0) and (v7<=64));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(1017); goto B1017 end else begin D.Step(956); goto B956 end;
  B956:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B959:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 965;
    D.Invoke(D.Target(8),8);
    Exit;
  B965:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(973); goto B973 end end else begin D.Step(967); goto B967 end;
  B967:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 973;
    D.Invoke(D.Target(8),11);
    Exit;
  B973:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1013); goto B1013 end else begin D.Step(975); goto B975 end;
  B975:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 979;
    D.Enter(16,D.Frame^);
    Exit;
  B979:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 982;
    D.Enter(1,D.Frame^);
    Exit;
  B982:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 987;
    D.Invoke(D.Target(7),18);
    Exit;
  B987:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(3)];
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 995;
    D.Invoke(D.Target(7),6);
    Exit;
  B995:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1002;
    D.Enter(8,D.Frame^);
    Exit;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1009;
    D.Invoke(D.Target(7),25);
    Exit;
  B1009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1013:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1016;
    D.Enter(8,D.Frame^);
    Exit;
  B1016:
    D.ReturnFrame();
    Exit;
  B1017:
    v1 := D.Argument();
    begin D.Step(1018); goto B1018 end;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1021;
    D.Enter(8,D.Frame^);
    Exit;
  B1021:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1022, B1034, B1043, B1046, B1057, B1058, B1066, B1070, B1074, B1078, B1082, B1086, B1090, B1094, B1098, B1102, B1106, B1110, B1114, B1118, B1122, B1126, B1130, B1134, B1138, B1143, B1151, B1155, B1159, B1164, B1172, B1176, B1180, B1185, B1193, B1197, B1201, B1205;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1022: goto B1022;
      1034: goto B1034;
      1043: goto B1043;
      1046: goto B1046;
      1057: goto B1057;
      1058: goto B1058;
      1066: goto B1066;
      1070: goto B1070;
      1074: goto B1074;
      1078: goto B1078;
      1082: goto B1082;
      1086: goto B1086;
      1090: goto B1090;
      1094: goto B1094;
      1098: goto B1098;
      1102: goto B1102;
      1106: goto B1106;
      1110: goto B1110;
      1114: goto B1114;
      1118: goto B1118;
      1122: goto B1122;
      1126: goto B1126;
      1130: goto B1130;
      1134: goto B1134;
      1138: goto B1138;
      1143: goto B1143;
      1151: goto B1151;
      1155: goto B1155;
      1159: goto B1159;
      1164: goto B1164;
      1172: goto B1172;
      1176: goto B1176;
      1180: goto B1180;
      1185: goto B1185;
      1193: goto B1193;
      1197: goto B1197;
      1201: goto B1201;
      1205: goto B1205;
    else D.Trap('invalid continuation') end;
  B1022:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+333;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1034;
    D.Enter(16,D.Frame^);
    Exit;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=13));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1043); goto B1043 end;
  B1043:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1046:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1057;
    D.Enter(18,D.Frame^);
    Exit;
  B1057:
    D.ReturnFrame();
    Exit;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.ReturnFrame();
    Exit;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1070;
    D.Invoke(D.Target(7),21);
    Exit;
  B1070:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1074:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1078;
    D.Invoke(D.Target(7),21);
    Exit;
  B1078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1086;
    D.Invoke(D.Target(7),21);
    Exit;
  B1086:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1090:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1094;
    D.Invoke(D.Target(7),21);
    Exit;
  B1094:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1098:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1102;
    D.Invoke(D.Target(7),21);
    Exit;
  B1102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1110;
    D.Invoke(D.Target(7),21);
    Exit;
  B1110:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1118;
    D.Invoke(D.Target(7),21);
    Exit;
  B1118:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1126;
    D.Invoke(D.Target(7),21);
    Exit;
  B1126:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1134;
    D.Invoke(D.Target(7),21);
    Exit;
  B1134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1151); goto B1151 end else begin D.Step(1143); goto B1143 end;
  B1143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    D.ReturnFrame();
    Exit;
  B1151:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1155;
    D.Invoke(D.Target(7),21);
    Exit;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1172); goto B1172 end else begin D.Step(1164); goto B1164 end;
  B1164:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    D.ReturnFrame();
    Exit;
  B1172:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1176;
    D.Invoke(D.Target(7),21);
    Exit;
  B1176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1193); goto B1193 end else begin D.Step(1185); goto B1185 end;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    D.ReturnFrame();
    Exit;
  B1193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1197;
    D.Invoke(D.Target(7),21);
    Exit;
  B1197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1201:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1205:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1206, B1225, B1228, B1234, B1236, B1242, B1244, B1248, B1249, B1252, B1253, B1254, B1257;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1206: goto B1206;
      1225: goto B1225;
      1228: goto B1228;
      1234: goto B1234;
      1236: goto B1236;
      1242: goto B1242;
      1244: goto B1244;
      1248: goto B1248;
      1249: goto B1249;
      1252: goto B1252;
      1253: goto B1253;
      1254: goto B1254;
      1257: goto B1257;
    else D.Trap('invalid continuation') end;
  B1206:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+347;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := Ord((v6>=0) and (v6<=64));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(1253); goto B1253 end else begin D.Step(1225); goto B1225 end;
  B1225:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1228:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1234;
    D.Invoke(D.Target(8),8);
    Exit;
  B1234:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1242); goto B1242 end end else begin D.Step(1236); goto B1236 end;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1242;
    D.Invoke(D.Target(8),11);
    Exit;
  B1242:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1249); goto B1249 end else begin D.Step(1244); goto B1244 end;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1248;
    D.Enter(16,D.Frame^);
    Exit;
  B1248:
    D.ReturnFrame();
    Exit;
  B1249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1252;
    D.Enter(10,D.Frame^);
    Exit;
  B1252:
    D.ReturnFrame();
    Exit;
  B1253:
    v1 := D.Argument();
    begin D.Step(1254); goto B1254 end;
  B1254:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1257;
    D.Enter(10,D.Frame^);
    Exit;
  B1257:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1258, B1279, B1285, B1290, B1294, B1299, B1301, B1306, B1314, B1320, B1333, B1338, B1346, B1371, B1376, B1380, B1399, B1405, B1417, B1422, B1425, B1430, B1434, B1436, B1448, B1453, B1457, B1479, B1483;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1258: goto B1258;
      1279: goto B1279;
      1285: goto B1285;
      1290: goto B1290;
      1294: goto B1294;
      1299: goto B1299;
      1301: goto B1301;
      1306: goto B1306;
      1314: goto B1314;
      1320: goto B1320;
      1333: goto B1333;
      1338: goto B1338;
      1346: goto B1346;
      1371: goto B1371;
      1376: goto B1376;
      1380: goto B1380;
      1399: goto B1399;
      1405: goto B1405;
      1417: goto B1417;
      1422: goto B1422;
      1425: goto B1425;
      1430: goto B1430;
      1434: goto B1434;
      1436: goto B1436;
      1448: goto B1448;
      1453: goto B1453;
      1457: goto B1457;
      1479: goto B1479;
      1483: goto B1483;
    else D.Trap('invalid continuation') end;
  B1258:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(8),19);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(8),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1279;
    D.Enter(19,D.Frame^);
    Exit;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1285;
    D.Enter(19,D.Frame^);
    Exit;
  B1285:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1290;
    D.Invoke(D.Target(7),6);
    Exit;
  B1290:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(1301); goto B1301 end else begin D.Step(1294); goto B1294 end;
  B1294:
    D.ResultWord(124);
    PC := 1299;
    D.Invoke(D.Target(6),1);
    Exit;
  B1299:
    begin D.Step(1306); goto B1306 end;
  B1301:
    D.ResultWord(114);
    PC := 1306;
    D.Invoke(D.Target(6),1);
    Exit;
  B1306:
    v1 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(0);
    PC := 1314;
    D.Invoke(D.Target(6),1);
    Exit;
  B1314:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(1399); goto B1399 end else begin D.Step(1320); goto B1320 end;
  B1320:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := Ord(v5 < 65536);
    if v6=0 then begin D.Step(1399); goto B1399 end else begin D.Step(1333); goto B1333 end;
  B1333:
    D.ResultWord(117);
    PC := 1338;
    D.Invoke(D.Target(6),1);
    Exit;
  B1338:
    v1 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(0);
    PC := 1346;
    D.Invoke(D.Target(6),1);
    Exit;
  B1346:
    v1 := D.ExternalWord(D.Target(7),6);
    v2 := D.ExternalWord(D.Target(7),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 2;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(Int64(v4)+1)] := v9;
    v10 := D.Words[D.Global(3)];
    D.ResultWord(6);
    D.ResultWord(v10);
    PC := 1371;
    D.Invoke(D.Target(7),6);
    Exit;
  B1371:
    D.ResultWord(118);
    PC := 1376;
    D.Invoke(D.Target(6),1);
    Exit;
  B1376:
    D.ResultWord(2);
    PC := 1380;
    D.Invoke(D.Target(6),1);
    Exit;
  B1380:
    v1 := D.ExternalWord(D.Target(6),2);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(6),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.ExternalWord(D.Target(6),4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    begin D.Step(1457); goto B1457 end;
  B1399:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(1436); goto B1436 end else begin D.Step(1405); goto B1405 end;
  B1405:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v7;
    PC := 1417;
    D.Invoke(D.Target(7),12);
    Exit;
  B1417:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1422;
    D.Invoke(D.Target(7),6);
    Exit;
  B1422:
    PC := 1425;
    D.Invoke(D.Target(7),11);
    Exit;
  B1425:
    D.ResultWord(114);
    PC := 1430;
    D.Invoke(D.Target(6),1);
    Exit;
  B1430:
    D.ResultWord(2);
    PC := 1434;
    D.Invoke(D.Target(6),1);
    Exit;
  B1434:
    begin D.Step(1457); goto B1457 end;
  B1436:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+1)] := v6;
    v7 := D.Words[D.Global(3)];
    D.ResultWord(6);
    D.ResultWord(v7);
    PC := 1448;
    D.Invoke(D.Target(7),6);
    Exit;
  B1448:
    D.ResultWord(118);
    PC := 1453;
    D.Invoke(D.Target(6),1);
    Exit;
  B1453:
    D.ResultWord(2);
    PC := 1457;
    D.Invoke(D.Target(6),1);
    Exit;
  B1457:
    v1 := D.ExternalWord(D.Target(6),2);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(6),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.ExternalWord(D.Target(6),4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    D.ResultWord(205);
    PC := 1479;
    D.Invoke(D.Target(6),1);
    Exit;
  B1479:
    D.ResultWord(4);
    PC := 1483;
    D.Invoke(D.Target(6),1);
    Exit;
  B1483:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1484, B1504, B1507, B1513, B1516, B1520, B1536, B1540, B1547, B1552, B1557, B1573, B1577, B1579, B1584, B1595, B1600, B1604, B1611, B1616, B1619, B1626, B1629, B1634, B1638, B1660, B1664, B1669, B1672;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1484: goto B1484;
      1504: goto B1504;
      1507: goto B1507;
      1513: goto B1513;
      1516: goto B1516;
      1520: goto B1520;
      1536: goto B1536;
      1540: goto B1540;
      1547: goto B1547;
      1552: goto B1552;
      1557: goto B1557;
      1573: goto B1573;
      1577: goto B1577;
      1579: goto B1579;
      1584: goto B1584;
      1595: goto B1595;
      1600: goto B1600;
      1604: goto B1604;
      1611: goto B1611;
      1616: goto B1616;
      1619: goto B1619;
      1626: goto B1626;
      1629: goto B1629;
      1634: goto B1634;
      1638: goto B1638;
      1660: goto B1660;
      1664: goto B1664;
      1669: goto B1669;
      1672: goto B1672;
    else D.Trap('invalid continuation') end;
  B1484:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v8 = 0);
    if v9=0 then begin D.Step(1507); goto B1507 end else begin D.Step(1504); goto B1504 end;
  B1504:
    D.Trap('TRAP 72');
    Exit;
  B1507:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1536); goto B1536 end else begin D.Step(1513); goto B1513 end;
  B1513:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1516;
    D.Enter(2,D.Frame^);
    Exit;
  B1516:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1520;
    D.Invoke(D.Target(7),19);
    Exit;
  B1520:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+0)] := 10;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    begin D.Step(1540); goto B1540 end;
  B1536:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(1540); goto B1540 end;
  B1540:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 1547;
    D.Enter(1,D.Frame^);
    Exit;
  B1547:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1552;
    D.IndirectCall();
    Exit;
  B1552:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1557;
    D.Invoke(D.Target(7),18);
    Exit;
  B1557:
    v1 := D.ExternalWord(D.Target(7),5);
    v2 := D.ExternalWord(D.Target(7),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(1577); goto B1577 end else begin D.Step(1573); goto B1573 end;
  B1573:
    D.Words[D.Check(D.Frame^+11)] := 2;
    begin D.Step(1579); goto B1579 end;
  B1577:
    D.Words[D.Check(D.Frame^+11)] := 3;
    begin D.Step(1579); goto B1579 end;
  B1579:
    D.ResultWord(35);
    PC := 1584;
    D.Invoke(D.Target(6),1);
    Exit;
  B1584:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 1595;
    D.Invoke(D.Target(6),1);
    Exit;
  B1595:
    D.ResultWord(124);
    PC := 1600;
    D.Invoke(D.Target(6),1);
    Exit;
  B1600:
    D.ResultWord(0);
    PC := 1604;
    D.Invoke(D.Target(6),1);
    Exit;
  B1604:
    v1 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(D.Frame^+10)] := v1;
    PC := 1611;
    D.Invoke(D.Target(7),12);
    Exit;
  B1611:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1616;
    D.Invoke(D.Target(7),18);
    Exit;
  B1616:
    PC := 1619;
    D.Invoke(D.Target(7),10);
    Exit;
  B1619:
    v1 := D.ExternalWord(D.Target(7),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1626;
    D.Invoke(D.Target(7),6);
    Exit;
  B1626:
    PC := 1629;
    D.Invoke(D.Target(7),11);
    Exit;
  B1629:
    D.ResultWord(125);
    PC := 1634;
    D.Invoke(D.Target(6),1);
    Exit;
  B1634:
    D.ResultWord(2);
    PC := 1638;
    D.Invoke(D.Target(6),1);
    Exit;
  B1638:
    v1 := D.ExternalWord(D.Target(6),2);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.ExternalWord(D.Target(6),3);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(6),4);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    D.ResultWord(205);
    PC := 1660;
    D.Invoke(D.Target(6),1);
    Exit;
  B1660:
    D.ResultWord(4);
    PC := 1664;
    D.Invoke(D.Target(6),1);
    Exit;
  B1664:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1669;
    D.Invoke(D.Target(7),18);
    Exit;
  B1669:
    PC := 1672;
    D.Invoke(D.Target(7),10);
    Exit;
  B1672:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1673, B1692, B1695, B1706, B1710, B1723, B1731, B1737, B1739, B1746, B1748, B1756, B1762, B1764, B1771, B1773, B1782, B1806, B1807, B1834, B1837, B1846, B1852, B1854, B1856, B1863, B1869, B1873, B1878, B1884, B1895, B1899, B1902, B1915, B1919, B1921, B1928, B1933, B1949, B1955, B1959, B1967, B1971, B1976, B1985, B1987, B1992, B2001, B2003, B2008, B2017, B2022, B2031, B2033, B2034, B2037, B2046, B2048, B2053, B2058, B2066, B2069, B2079, B2098, B2106, B2110, B2115, B2120, B2125, B2127, B2132, B2137, B2154, B2167, B2173;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1673: goto B1673;
      1692: goto B1692;
      1695: goto B1695;
      1706: goto B1706;
      1710: goto B1710;
      1723: goto B1723;
      1731: goto B1731;
      1737: goto B1737;
      1739: goto B1739;
      1746: goto B1746;
      1748: goto B1748;
      1756: goto B1756;
      1762: goto B1762;
      1764: goto B1764;
      1771: goto B1771;
      1773: goto B1773;
      1782: goto B1782;
      1806: goto B1806;
      1807: goto B1807;
      1834: goto B1834;
      1837: goto B1837;
      1846: goto B1846;
      1852: goto B1852;
      1854: goto B1854;
      1856: goto B1856;
      1863: goto B1863;
      1869: goto B1869;
      1873: goto B1873;
      1878: goto B1878;
      1884: goto B1884;
      1895: goto B1895;
      1899: goto B1899;
      1902: goto B1902;
      1915: goto B1915;
      1919: goto B1919;
      1921: goto B1921;
      1928: goto B1928;
      1933: goto B1933;
      1949: goto B1949;
      1955: goto B1955;
      1959: goto B1959;
      1967: goto B1967;
      1971: goto B1971;
      1976: goto B1976;
      1985: goto B1985;
      1987: goto B1987;
      1992: goto B1992;
      2001: goto B2001;
      2003: goto B2003;
      2008: goto B2008;
      2017: goto B2017;
      2022: goto B2022;
      2031: goto B2031;
      2033: goto B2033;
      2034: goto B2034;
      2037: goto B2037;
      2046: goto B2046;
      2048: goto B2048;
      2053: goto B2053;
      2058: goto B2058;
      2066: goto B2066;
      2069: goto B2069;
      2079: goto B2079;
      2098: goto B2098;
      2106: goto B2106;
      2110: goto B2110;
      2115: goto B2115;
      2120: goto B2120;
      2125: goto B2125;
      2127: goto B2127;
      2132: goto B2132;
      2137: goto B2137;
      2154: goto B2154;
      2167: goto B2167;
      2173: goto B2173;
    else D.Trap('invalid continuation') end;
  B1673:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+414;
    D.Words[D.Check(D.Frame^+16)] := v3;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 62);
    if v6=0 then begin D.Step(1695); goto B1695 end else begin D.Step(1692); goto B1692 end;
  B1692:
    D.Trap('TRAP 72');
    Exit;
  B1695:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+13)] := v3;
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1706;
    D.Enter(8,D.Frame^);
    Exit;
  B1706:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1710;
    D.Enter(19,D.Frame^);
    Exit;
  B1710:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 4;
    D.Words[D.Check(D.Frame^+7)] := 4;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1723;
    D.Enter(16,D.Frame^);
    Exit;
  B1723:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 19);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1737); goto B1737 end end else begin D.Step(1731); goto B1731 end;
  B1731:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    D.ResultWord(v3);
    begin D.Step(1737); goto B1737 end;
  B1737:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1748); goto B1748 end else begin D.Step(1739); goto B1739 end;
  B1739:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1746;
    D.Enter(24,D.Frame^);
    Exit;
  B1746:
    begin D.Step(1921); goto B1921 end;
  B1748:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 17);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1762); goto B1762 end end else begin D.Step(1756); goto B1756 end;
  B1756:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 22);
    D.ResultWord(v3);
    begin D.Step(1762); goto B1762 end;
  B1762:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1773); goto B1773 end else begin D.Step(1764); goto B1764 end;
  B1764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1771;
    D.Enter(24,D.Frame^);
    Exit;
  B1771:
    begin D.Step(1921); goto B1921 end;
  B1773:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(1807); goto B1807 end else begin D.Step(1782); goto B1782 end;
  B1782:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(8),19);
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+13)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.ExternalWord(D.Target(8),20);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Check(Int64(v5)+Int64(v7)*10);
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v4) - (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := LongInt(Int64(v11) * (v12));
    D.ResultWord(v1);
    D.ResultWord(v13);
    PC := 1806;
    D.Enter(1,D.Frame^);
    Exit;
  B1806:
    D.ReturnFrame();
    Exit;
  B1807:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 31);
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.ExternalWord(D.Target(8),19);
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+13)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.ExternalWord(D.Target(8),20);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Check(Int64(v5)+Int64(v7)*10);
    D.Words[D.Check(D.Frame^+15)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    PC := 1834;
    D.Invoke(D.Target(7),21);
    Exit;
  B1834:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(1856); goto B1856 end else begin D.Step(1837); goto B1837 end;
  B1837:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1846;
    D.IndirectCall();
    Exit;
  B1846:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1852;
    D.Invoke(D.Target(7),18);
    Exit;
  B1852:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 1854;
    D.Enter(14,D.Frame^);
    Exit;
  B1854:
    begin D.Step(1878); goto B1878 end;
  B1856:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1863;
    D.IndirectCall();
    Exit;
  B1863:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1869;
    D.Invoke(D.Target(7),18);
    Exit;
  B1869:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(1878); goto B1878 end else begin D.Step(1873); goto B1873 end;
  B1873:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1878;
    D.Invoke(D.Target(7),6);
    Exit;
  B1878:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(1899); goto B1899 end else begin D.Step(1884); goto B1884 end;
  B1884:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := Ord(v5 <= 65535);
    if v6=0 then begin D.Step(1899); goto B1899 end else begin D.Step(1895); goto B1895 end;
  B1895:
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(1902); goto B1902 end;
  B1899:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1902); goto B1902 end;
  B1902:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := Ord(v7 <= 65535);
    if v8=0 then begin D.Step(1919); goto B1919 end else begin D.Step(1915); goto B1915 end;
  B1915:
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(1921); goto B1921 end;
  B1919:
    D.Words[D.Check(D.Frame^+7)] := 4;
    begin D.Step(1921); goto B1921 end;
  B1921:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(276) shr (v1 and 31)));
    if v2=0 then begin D.Step(2048); goto B2048 end else begin D.Step(1928); goto B1928 end;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1933;
    D.Invoke(D.Target(7),17);
    Exit;
  B1933:
    v1 := D.ExternalWord(D.Target(7),5);
    v2 := D.ExternalWord(D.Target(7),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(1955); goto B1955 end else begin D.Step(1949); goto B1949 end;
  B1949:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 2;
    begin D.Step(1959); goto B1959 end;
  B1955:
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.Words[D.Check(D.Frame^+10)] := 3;
    begin D.Step(1959); goto B1959 end;
  B1959:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2033); goto B2033 end else begin D.Step(1967); goto B1967 end;
  B1967:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1971:
    D.ResultWord(208);
    PC := 1976;
    D.Invoke(D.Target(6),1);
    Exit;
  B1976:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 1985;
    D.Invoke(D.Target(6),1);
    Exit;
  B1985:
    begin D.Step(2037); goto B2037 end;
  B1987:
    D.ResultWord(209);
    PC := 1992;
    D.Invoke(D.Target(6),1);
    Exit;
  B1992:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 2001;
    D.Invoke(D.Target(6),1);
    Exit;
  B2001:
    begin D.Step(2037); goto B2037 end;
  B2003:
    D.ResultWord(209);
    PC := 2008;
    D.Invoke(D.Target(6),1);
    Exit;
  B2008:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 2017;
    D.Invoke(D.Target(6),1);
    Exit;
  B2017:
    D.ResultWord(209);
    PC := 2022;
    D.Invoke(D.Target(6),1);
    Exit;
  B2022:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 2031;
    D.Invoke(D.Target(6),1);
    Exit;
  B2031:
    begin D.Step(2037); goto B2037 end;
  B2033:
    v1 := D.Argument();
    begin D.Step(2034); goto B2034 end;
  B2034:
    D.Trap('TRAP 69');
    Exit;
  B2037:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1959); goto B1959 end else begin D.Step(2046); goto B2046 end;
  B2046:
    begin D.Step(2167); goto B2167 end;
  B2048:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(2167); goto B2167 end else begin D.Step(2053); goto B2053 end;
  B2053:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2098); goto B2098 end else begin D.Step(2058); goto B2058 end;
  B2058:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(3)];
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 2066;
    D.Invoke(D.Target(7),18);
    Exit;
  B2066:
    PC := 2069;
    D.Invoke(D.Target(7),13);
    Exit;
  B2069:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Pool()+412;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 2079;
    D.Invoke(D.Target(9),6);
    Exit;
  B2079:
    v1 := D.ExternalAddress(D.Target(7),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(7),5);
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    begin D.Step(2154); goto B2154 end;
  B2098:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2106;
    D.Invoke(D.Target(7),18);
    Exit;
  B2106:
    D.ResultWord(2);
    PC := 2110;
    D.Invoke(D.Target(7),1);
    Exit;
  B2110:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(2127); goto B2127 end else begin D.Step(2115); goto B2115 end;
  B2115:
    D.ResultWord(247);
    PC := 2120;
    D.Invoke(D.Target(6),1);
    Exit;
  B2120:
    D.ResultWord(225);
    PC := 2125;
    D.Invoke(D.Target(6),1);
    Exit;
  B2125:
    begin D.Step(2137); goto B2137 end;
  B2127:
    D.ResultWord(246);
    PC := 2132;
    D.Invoke(D.Target(6),1);
    Exit;
  B2132:
    D.ResultWord(225);
    PC := 2137;
    D.Invoke(D.Target(6),1);
    Exit;
  B2137:
    v1 := D.ExternalAddress(D.Target(7),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(7),5);
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    begin D.Step(2154); goto B2154 end;
  B2154:
    v1 := D.ExternalWord(D.Target(7),6);
    v2 := D.ExternalWord(D.Target(7),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    begin D.Step(2167); goto B2167 end;
  B2167:
    v1 := D.ExternalWord(D.Target(7),2);
    D.ResultWord(v1);
    PC := 2173;
    D.Invoke(D.Target(7),22);
    Exit;
  B2173:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2180, B2192, B2203, B2210, B2217, B2219, B2230, B2236, B2259, B2272, B2276;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2180: goto B2180;
      2192: goto B2192;
      2203: goto B2203;
      2210: goto B2210;
      2217: goto B2217;
      2219: goto B2219;
      2230: goto B2230;
      2236: goto B2236;
      2259: goto B2259;
      2272: goto B2272;
      2276: goto B2276;
    else D.Trap('invalid continuation') end;
  B2180:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 63);
    if v5=0 then begin D.Step(2203); goto B2203 end else begin D.Step(2192); goto B2192 end;
  B2192:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2203;
    D.Enter(18,D.Frame^);
    Exit;
  B2203:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2217); goto B2217 end end else begin D.Step(2210); goto B2210 end;
  B2210:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 6);
    D.ResultWord(v4);
    begin D.Step(2217); goto B2217 end;
  B2217:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2230); goto B2230 end else begin D.Step(2219); goto B2219 end;
  B2219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2230;
    D.Enter(18,D.Frame^);
    Exit;
  B2230:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2236;
    D.Enter(16,D.Frame^);
    Exit;
  B2236:
    v1 := D.ExternalWord(D.Target(8),9);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(8),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v8 <> 4);
    if v9=0 then begin D.Step(2272); goto B2272 end else begin D.Step(2259); goto B2259 end;
  B2259:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2272;
    D.Enter(18,D.Frame^);
    Exit;
  B2272:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2276;
    D.Enter(1,D.Frame^);
    Exit;
  B2276:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2277, B2293, B2295, B2301, B2302, B2309, B2316, B2319, B2330, B2341, B2352, B2359, B2370, B2381, B2392, B2403, B2414, B2425, B2426, B2431;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2277: goto B2277;
      2293: goto B2293;
      2295: goto B2295;
      2301: goto B2301;
      2302: goto B2302;
      2309: goto B2309;
      2316: goto B2316;
      2319: goto B2319;
      2330: goto B2330;
      2341: goto B2341;
      2352: goto B2352;
      2359: goto B2359;
      2370: goto B2370;
      2381: goto B2381;
      2392: goto B2392;
      2403: goto B2403;
      2414: goto B2414;
      2425: goto B2425;
      2426: goto B2426;
      2431: goto B2431;
    else D.Trap('invalid continuation') end;
  B2277:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+418;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 2293;
    D.Invoke(D.Target(8),8);
    Exit;
  B2293:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2302); goto B2302 end else begin D.Step(2295); goto B2295 end;
  B2295:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2301;
    D.Enter(16,D.Frame^);
    Exit;
  B2301:
    D.ReturnFrame();
    Exit;
  B2302:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2309;
    D.IndirectCall();
    Exit;
  B2309:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=14));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2425); goto B2425 end else begin D.Step(2316); goto B2316 end;
  B2316:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2319:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B2330:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B2341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B2352:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B2359:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B2370:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B2381:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 11;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B2392:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B2403:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B2414:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B2425:
    v1 := D.Argument();
    begin D.Step(2426); goto B2426 end;
  B2426:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2431;
    D.Invoke(D.Target(7),18);
    Exit;
  B2431:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2438, B2454, B2469, B2476, B2501;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2438: goto B2438;
      2454: goto B2454;
      2469: goto B2469;
      2476: goto B2476;
      2501: goto B2501;
    else D.Trap('invalid continuation') end;
  B2438:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.ResultWord(v5);
    PC := 2454;
    D.Invoke(D.Target(8),4);
    Exit;
  B2454:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 6;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    begin D.Step(2469); goto B2469 end;
  B2469:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(2501); goto B2501 end else begin D.Step(2476); goto B2476 end;
  B2476:
    v1 := D.ExternalWord(D.Target(8),6);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(8),7);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (7));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Bytes[D.ByteIndex(v8,v6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v9);
    v10 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v11)],1);
    begin D.Step(2469); goto B2469 end;
  B2501:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2502, B2514, B2517, B2527, B2533;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2502: goto B2502;
      2514: goto B2514;
      2517: goto B2517;
      2527: goto B2527;
      2533: goto B2533;
    else D.Trap('invalid continuation') end;
  B2502:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 2514;
    D.Invoke(D.Target(8),8);
    Exit;
  B2514:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2527); goto B2527 end else begin D.Step(2517); goto B2517 end;
  B2517:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+433;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2527;
    D.Enter(18,D.Frame^);
    Exit;
  B2527:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2533;
    D.Enter(16,D.Frame^);
    Exit;
  B2533:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2534, B2546, B2549, B2559, B2565, B2568;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2534: goto B2534;
      2546: goto B2546;
      2549: goto B2549;
      2559: goto B2559;
      2565: goto B2565;
      2568: goto B2568;
    else D.Trap('invalid continuation') end;
  B2534:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 2546;
    D.Invoke(D.Target(8),8);
    Exit;
  B2546:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2559); goto B2559 end else begin D.Step(2549); goto B2549 end;
  B2549:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+437;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2559;
    D.Enter(18,D.Frame^);
    Exit;
  B2559:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2565;
    D.Enter(16,D.Frame^);
    Exit;
  B2565:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2568;
    D.Enter(1,D.Frame^);
    Exit;
  B2568:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2569, B2593, B2604;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2569: goto B2569;
      2593: goto B2593;
      2604: goto B2604;
    else D.Trap('invalid continuation') end;
  B2569:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(8),11);
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(8),12);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Check(Int64(v3)+Int64(v5)*7);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(2604); goto B2604 end else begin D.Step(2593); goto B2593 end;
  B2593:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2604;
    D.Enter(18,D.Frame^);
    Exit;
  B2604:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2615, B2630, B2641, B2648, B2666, B2673, B2691, B2698, B2702, B2703, B2714;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2615: goto B2615;
      2630: goto B2630;
      2641: goto B2641;
      2648: goto B2648;
      2666: goto B2666;
      2673: goto B2673;
      2691: goto B2691;
      2698: goto B2698;
      2702: goto B2702;
      2703: goto B2703;
      2714: goto B2714;
    else D.Trap('invalid continuation') end;
  B2615:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(2641); goto B2641 end else begin D.Step(2630); goto B2630 end;
  B2630:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2641;
    D.Enter(18,D.Frame^);
    Exit;
  B2641:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(2666); goto B2666 end else begin D.Step(2648); goto B2648 end;
  B2648:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(8),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(8),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.ForwardWords(v1,v7,4);
    D.ReturnFrame();
    Exit;
  B2666:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(2691); goto B2691 end else begin D.Step(2673); goto B2673 end;
  B2673:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(8),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(8),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.ForwardWords(v1,v7,4);
    D.ReturnFrame();
    Exit;
  B2691:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(2703); goto B2703 end else begin D.Step(2698); goto B2698 end;
  B2698:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2702;
    D.Enter(29,D.Frame^);
    Exit;
  B2702:
    D.ReturnFrame();
    Exit;
  B2703:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2714;
    D.Enter(18,D.Frame^);
    Exit;
  B2714:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B2715, B2724, B2727, B2748, B2757, B2763;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2715: goto B2715;
      2724: goto B2724;
      2727: goto B2727;
      2748: goto B2748;
      2757: goto B2757;
      2763: goto B2763;
    else D.Trap('invalid continuation') end;
  B2715:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(2727); goto B2727 end else begin D.Step(2724); goto B2724 end;
  B2724:
    D.Trap('TRAP 72');
    Exit;
  B2727:
    v1 := D.ExternalWord(D.Target(8),11);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.ExternalWord(D.Target(7),3);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(8),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(2763); goto B2763 end else begin D.Step(2748); goto B2748 end;
  B2748:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 2757;
    D.Invoke(D.Target(8),4);
    Exit;
  B2757:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+3)] := 0;
    D.ReturnFrame();
    Exit;
  B2763:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 7;
    v4 := D.ExternalWord(D.Target(8),11);
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.ExternalWord(D.Target(7),3);
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(8),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*7);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := LongInt(Int64(v8) + (4));
    v10 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v9)],v10);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    v14 := -(v13);
    D.Words[D.Check(Int64(v11)+2)] := v14;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B2796, B2806, B2809, B2826, B2830, B2846, B2861, B2866, B2871, B2875, B2880, B2885, B2890, B2892, B2897, B2902, B2906, B2911, B2915, B2920, B2924, B2929, B2934, B2939, B2944, B2949, B2954, B2959;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2796: goto B2796;
      2806: goto B2806;
      2809: goto B2809;
      2826: goto B2826;
      2830: goto B2830;
      2846: goto B2846;
      2861: goto B2861;
      2866: goto B2866;
      2871: goto B2871;
      2875: goto B2875;
      2880: goto B2880;
      2885: goto B2885;
      2890: goto B2890;
      2892: goto B2892;
      2897: goto B2897;
      2902: goto B2902;
      2906: goto B2906;
      2911: goto B2911;
      2915: goto B2915;
      2920: goto B2920;
      2924: goto B2924;
      2929: goto B2929;
      2934: goto B2934;
      2939: goto B2939;
      2944: goto B2944;
      2949: goto B2949;
      2954: goto B2954;
      2959: goto B2959;
    else D.Trap('invalid continuation') end;
  B2796:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2809); goto B2809 end else begin D.Step(2806); goto B2806 end;
  B2806:
    D.Trap('TRAP 72');
    Exit;
  B2809:
    v1 := D.ExternalWord(D.Target(7),6);
    v2 := D.ExternalWord(D.Target(7),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 2826;
    D.Invoke(D.Target(7),2);
    Exit;
  B2826:
    D.ResultWord(2);
    PC := 2830;
    D.Invoke(D.Target(7),1);
    Exit;
  B2830:
    v1 := D.ExternalWord(D.Target(7),5);
    v2 := D.ExternalWord(D.Target(7),4);
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(2861); goto B2861 end else begin D.Step(2846); goto B2846 end;
  B2846:
    v1 := D.ExternalWord(D.Target(7),5);
    v2 := D.ExternalWord(D.Target(7),4);
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 1;
    begin D.Step(2866); goto B2866 end;
  B2861:
    D.ResultWord(145);
    PC := 2866;
    D.Invoke(D.Target(6),1);
    Exit;
  B2866:
    D.ResultWord(184);
    PC := 2871;
    D.Invoke(D.Target(6),1);
    Exit;
  B2871:
    D.ResultWord(1);
    PC := 2875;
    D.Invoke(D.Target(6),2);
    Exit;
  B2875:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 4);
    if v2=0 then begin D.Step(2892); goto B2892 end else begin D.Step(2880); goto B2880 end;
  B2880:
    D.ResultWord(211);
    PC := 2885;
    D.Invoke(D.Target(6),1);
    Exit;
  B2885:
    D.ResultWord(224);
    PC := 2890;
    D.Invoke(D.Target(6),1);
    Exit;
  B2890:
    begin D.Step(2959); goto B2959 end;
  B2892:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2906); goto B2906 end else begin D.Step(2897); goto B2897 end;
  B2897:
    D.ResultWord(181);
    PC := 2902;
    D.Invoke(D.Target(6),1);
    Exit;
  B2902:
    D.ResultWord(0);
    PC := 2906;
    D.Invoke(D.Target(6),1);
    Exit;
  B2906:
    D.ResultWord(186);
    PC := 2911;
    D.Invoke(D.Target(6),1);
    Exit;
  B2911:
    D.ResultWord(0);
    PC := 2915;
    D.Invoke(D.Target(6),2);
    Exit;
  B2915:
    D.ResultWord(227);
    PC := 2920;
    D.Invoke(D.Target(6),1);
    Exit;
  B2920:
    D.ResultWord(7);
    PC := 2924;
    D.Invoke(D.Target(6),1);
    Exit;
  B2924:
    D.ResultWord(209);
    PC := 2929;
    D.Invoke(D.Target(6),1);
    Exit;
  B2929:
    D.ResultWord(224);
    PC := 2934;
    D.Invoke(D.Target(6),1);
    Exit;
  B2934:
    D.ResultWord(209);
    PC := 2939;
    D.Invoke(D.Target(6),1);
    Exit;
  B2939:
    D.ResultWord(210);
    PC := 2944;
    D.Invoke(D.Target(6),1);
    Exit;
  B2944:
    D.ResultWord(73);
    PC := 2949;
    D.Invoke(D.Target(6),1);
    Exit;
  B2949:
    D.ResultWord(117);
    PC := 2954;
    D.Invoke(D.Target(6),1);
    Exit;
  B2954:
    v1 := -(7);
    D.ResultWord(v1);
    PC := 2959;
    D.Invoke(D.Target(6),1);
    Exit;
  B2959:
    v1 := D.ExternalWord(D.Target(7),6);
    v2 := D.ExternalWord(D.Target(7),4);
    v3 := LongInt(Int64(v2) - (2));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    v5 := D.ExternalAddress(D.Target(7),4);
    Dec(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2977, B2995, B3006, B3013, B3021, B3031, B3039, B3049, B3057, B3070, B3076, B3083, B3092, B3101, B3118, B3121, B3123, B3134, B3136, B3141, B3144, B3146, B3157, B3159, B3164, B3199, B3206, B3211, B3215, B3222, B3227, B3231, B3234, B3244, B3279, B3286, B3288, B3293, B3298, B3306, B3312, B3316, B3318, B3329, B3331, B3342, B3347, B3351, B3353, B3358, B3365, B3367, B3370, B3377, B3382, B3386, B3395;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2977: goto B2977;
      2995: goto B2995;
      3006: goto B3006;
      3013: goto B3013;
      3021: goto B3021;
      3031: goto B3031;
      3039: goto B3039;
      3049: goto B3049;
      3057: goto B3057;
      3070: goto B3070;
      3076: goto B3076;
      3083: goto B3083;
      3092: goto B3092;
      3101: goto B3101;
      3118: goto B3118;
      3121: goto B3121;
      3123: goto B3123;
      3134: goto B3134;
      3136: goto B3136;
      3141: goto B3141;
      3144: goto B3144;
      3146: goto B3146;
      3157: goto B3157;
      3159: goto B3159;
      3164: goto B3164;
      3199: goto B3199;
      3206: goto B3206;
      3211: goto B3211;
      3215: goto B3215;
      3222: goto B3222;
      3227: goto B3227;
      3231: goto B3231;
      3234: goto B3234;
      3244: goto B3244;
      3279: goto B3279;
      3286: goto B3286;
      3288: goto B3288;
      3293: goto B3293;
      3298: goto B3298;
      3306: goto B3306;
      3312: goto B3312;
      3316: goto B3316;
      3318: goto B3318;
      3329: goto B3329;
      3331: goto B3331;
      3342: goto B3342;
      3347: goto B3347;
      3351: goto B3351;
      3353: goto B3353;
      3358: goto B3358;
      3365: goto B3365;
      3367: goto B3367;
      3370: goto B3370;
      3377: goto B3377;
      3382: goto B3382;
      3386: goto B3386;
      3395: goto B3395;
    else D.Trap('invalid continuation') end;
  B2977:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6 > 4);
    if v7=0 then begin D.Step(3006); goto B3006 end else begin D.Step(2995); goto B2995 end;
  B2995:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3006;
    D.Enter(18,D.Frame^);
    Exit;
  B3006:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3013;
    D.Enter(3,D.Frame^);
    Exit;
  B3013:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3021;
    D.Enter(19,D.Frame^);
    Exit;
  B3021:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3031;
    D.Enter(4,D.Frame^);
    Exit;
  B3031:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3039;
    D.Enter(19,D.Frame^);
    Exit;
  B3039:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 3049;
    D.Enter(8,D.Frame^);
    Exit;
  B3049:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3057;
    D.Enter(19,D.Frame^);
    Exit;
  B3057:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(D.Frame^+12)] := v6;
    begin D.Step(3070); goto B3070 end;
  B3070:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3377); goto B3377 end else begin D.Step(3076); goto B3076 end;
  B3076:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(3293); goto B3293 end else begin D.Step(3083); goto B3083 end;
  B3083:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(3199); goto B3199 end else begin D.Step(3092); goto B3092 end;
  B3092:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(3199); goto B3199 end else begin D.Step(3101); goto B3101 end;
  B3101:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v7 < v8);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(3121); goto B3121 end end else begin D.Step(3118); goto B3118 end;
  B3118:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(3121); goto B3121 end;
  B3121:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3136); goto B3136 end else begin D.Step(3123); goto B3123 end;
  B3123:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+9;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3134;
    D.Enter(18,D.Frame^);
    Exit;
  B3134:
    begin D.Step(3370); goto B3370 end;
  B3136:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3144); goto B3144 end end else begin D.Step(3141); goto B3141 end;
  B3141:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(3144); goto B3144 end;
  B3144:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3159); goto B3159 end else begin D.Step(3146); goto B3146 end;
  B3146:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+9;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3157;
    D.Enter(18,D.Frame^);
    Exit;
  B3157:
    begin D.Step(3370); goto B3370 end;
  B3159:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3370); goto B3370 end else begin D.Step(3164); goto B3164 end;
  B3164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) - (v7));
    if (v8<0) or (v8>31) then D.Trap('range');
    D.Store(v8);
    if (v5<0) or (v5>31) then D.Trap('range');
    v9 := LongInt(Int64(v8) - (v5));
    v10 := Ord(v9 >= 0);
    v11 := LongInt(RorDWord(Cardinal(v10),1 and 31));
    v12 := SarLongInt(v11,v9 and 31);
    v13 := D.Take();
    v14 := LongInt(Int64(31) - (v13));
    v15 := LongInt(RorDWord(Cardinal(v12),v14 and 31));
    v16 := v2 or (v15);
    D.Words[D.Check(Int64(v1)+1)] := v16;
    begin D.Step(3370); goto B3370 end;
  B3199:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3206;
    D.IndirectCall();
    Exit;
  B3206:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3211;
    D.Invoke(D.Target(7),18);
    Exit;
  B3211:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 3215;
    D.Enter(14,D.Frame^);
    Exit;
  B3215:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3222;
    D.IndirectCall();
    Exit;
  B3222:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3227;
    D.Invoke(D.Target(7),18);
    Exit;
  B3227:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 3231;
    D.Enter(14,D.Frame^);
    Exit;
  B3231:
    PC := 3234;
    D.Invoke(D.Target(7),13);
    Exit;
  B3234:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Pool()+441;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 3244;
    D.Invoke(D.Target(9),6);
    Exit;
  B3244:
    v1 := D.ExternalAddress(D.Target(7),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(7),5);
    v3 := D.ExternalWord(D.Target(7),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    v5 := D.ExternalWord(D.Target(7),6);
    v6 := D.ExternalWord(D.Target(7),4);
    v7 := LongInt(Int64(v6) - (1));
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+(v7))] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(3288); goto B3288 end else begin D.Step(3279); goto B3279 end;
  B3279:
    v1 := D.ExternalWord(D.Target(7),2);
    D.ResultWord(3);
    D.ResultWord(v1);
    PC := 3286;
    D.Invoke(D.Target(7),6);
    Exit;
  B3286:
    begin D.Step(3370); goto B3370 end;
  B3288:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(3370); goto B3370 end;
  B3293:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3298;
    D.IndirectCall();
    Exit;
  B3298:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(3342); goto B3342 end else begin D.Step(3306); goto B3306 end;
  B3306:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(3316); goto B3316 end end else begin D.Step(3312); goto B3312 end;
  B3312:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v4);
    begin D.Step(3316); goto B3316 end;
  B3316:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3331); goto B3331 end else begin D.Step(3318); goto B3318 end;
  B3318:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Pool()+9;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3329;
    D.Enter(18,D.Frame^);
    Exit;
  B3329:
    begin D.Step(3370); goto B3370 end;
  B3331:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    if Cardinal(v5)>31 then D.Trap('set element');
    v6 := LongInt(Cardinal(1) shl v5);
    v7 := v2 or (v6);
    D.Words[D.Check(Int64(v1)+1)] := v7;
    begin D.Step(3370); goto B3370 end;
  B3342:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3347;
    D.Invoke(D.Target(7),18);
    Exit;
  B3347:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 3351;
    D.Enter(14,D.Frame^);
    Exit;
  B3351:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3353;
    D.Enter(15,D.Frame^);
    Exit;
  B3353:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3367); goto B3367 end else begin D.Step(3358); goto B3358 end;
  B3358:
    v1 := D.ExternalWord(D.Target(7),2);
    D.ResultWord(3);
    D.ResultWord(v1);
    PC := 3365;
    D.Invoke(D.Target(7),6);
    Exit;
  B3365:
    begin D.Step(3370); goto B3370 end;
  B3367:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(3370); goto B3370 end;
  B3370:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(3070); goto B3070 end;
  B3377:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3395); goto B3395 end else begin D.Step(3382); goto B3382 end;
  B3382:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(3395); goto B3395 end else begin D.Step(3386); goto B3386 end;
  B3386:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Global(3)];
    D.ResultWord(3);
    D.ResultWord(v4);
    PC := 3395;
    D.Invoke(D.Target(7),6);
    Exit;
  B3395:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3396, B3424, B3433, B3444, B3450, B3457, B3463, B3472, B3478, B3479, B3483, B3497, B3505, B3507, B3514, B3518, B3522, B3527, B3532, B3539, B3547, B3549, B3560;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3396: goto B3396;
      3424: goto B3424;
      3433: goto B3433;
      3444: goto B3444;
      3450: goto B3450;
      3457: goto B3457;
      3463: goto B3463;
      3472: goto B3472;
      3478: goto B3478;
      3479: goto B3479;
      3483: goto B3483;
      3497: goto B3497;
      3505: goto B3505;
      3507: goto B3507;
      3514: goto B3514;
      3518: goto B3518;
      3522: goto B3522;
      3527: goto B3527;
      3532: goto B3532;
      3539: goto B3539;
      3547: goto B3547;
      3549: goto B3549;
      3560: goto B3560;
    else D.Trap('invalid continuation') end;
  B3396:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+14)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3424;
    D.Enter(8,D.Frame^);
    Exit;
  B3424:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3444); goto B3444 end else begin D.Step(3433); goto B3433 end;
  B3433:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+443;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3444;
    D.Enter(18,D.Frame^);
    Exit;
  B3444:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(3457); goto B3457 end else begin D.Step(3450); goto B3450 end;
  B3450:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B3457:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 4);
    if v3=0 then begin D.Step(3479); goto B3479 end else begin D.Step(3463); goto B3463 end;
  B3463:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 15);
    if v4=0 then begin D.Step(3479); goto B3479 end else begin D.Step(3472); goto B3472 end;
  B3472:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3478;
    D.Enter(31,D.Frame^);
    Exit;
  B3478:
    D.ReturnFrame();
    Exit;
  B3479:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3483;
    D.Enter(2,D.Frame^);
    Exit;
  B3483:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 = 16);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(3505); goto B3505 end end else begin D.Step(3497); goto B3497 end;
  B3497:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 21);
    D.ResultWord(v4);
    begin D.Step(3505); goto B3505 end;
  B3505:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3549); goto B3549 end else begin D.Step(3507); goto B3507 end;
  B3507:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3514;
    D.Enter(8,D.Frame^);
    Exit;
  B3514:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3518;
    D.Enter(19,D.Frame^);
    Exit;
  B3518:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(3522); goto B3522 end;
  B3522:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3560); goto B3560 end else begin D.Step(3527); goto B3527 end;
  B3527:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3532;
    D.IndirectCall();
    Exit;
  B3532:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3539;
    D.Invoke(D.Target(7),20);
    Exit;
  B3539:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3547;
    D.Enter(1,D.Frame^);
    Exit;
  B3547:
    begin D.Step(3522); goto B3522 end;
  B3549:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+20;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3560;
    D.Enter(18,D.Frame^);
    Exit;
  B3560:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3561, B3578, B3585, B3590, B3598, B3604, B3607, B3618, B3619, B3626, B3637;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3561: goto B3561;
      3578: goto B3578;
      3585: goto B3585;
      3590: goto B3590;
      3598: goto B3598;
      3604: goto B3604;
      3607: goto B3607;
      3618: goto B3618;
      3619: goto B3619;
      3626: goto B3626;
      3637: goto B3637;
    else D.Trap('invalid continuation') end;
  B3561:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(2)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3578;
    D.IndirectCall();
    Exit;
  B3578:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3585;
    D.Enter(9,D.Frame^);
    Exit;
  B3585:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3590;
    D.Enter(9,D.Frame^);
    Exit;
  B3590:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.ResultWord(0); begin D.Step(3604); goto B3604 end end else begin D.Step(3598); goto B3598 end;
  B3598:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    D.ResultWord(v3);
    begin D.Step(3604); goto B3604 end;
  B3604:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3619); goto B3619 end else begin D.Step(3607); goto B3607 end;
  B3607:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+451;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3618;
    D.Enter(18,D.Frame^);
    Exit;
  B3618:
    D.ReturnFrame();
    Exit;
  B3619:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(3637); goto B3637 end else begin D.Step(3626); goto B3626 end;
  B3626:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+457;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3637;
    D.Enter(18,D.Frame^);
    Exit;
  B3637:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B3638, B3653, B3660, B3664, B3675, B3678, B3682, B3683, B3687, B3688, B3692, B3693, B3696, B3697, B3701, B3702, B3705, B3706, B3724, B3728, B3729, B3733, B3734, B3738, B3739, B3740, B3751;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3638: goto B3638;
      3653: goto B3653;
      3660: goto B3660;
      3664: goto B3664;
      3675: goto B3675;
      3678: goto B3678;
      3682: goto B3682;
      3683: goto B3683;
      3687: goto B3687;
      3688: goto B3688;
      3692: goto B3692;
      3693: goto B3693;
      3696: goto B3696;
      3697: goto B3697;
      3701: goto B3701;
      3702: goto B3702;
      3705: goto B3705;
      3706: goto B3706;
      3724: goto B3724;
      3728: goto B3728;
      3729: goto B3729;
      3733: goto B3733;
      3734: goto B3734;
      3738: goto B3738;
      3739: goto B3739;
      3740: goto B3740;
      3751: goto B3751;
    else D.Trap('invalid continuation') end;
  B3638:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+468;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 1);
    if v6=0 then begin D.Step(3664); goto B3664 end else begin D.Step(3653); goto B3653 end;
  B3653:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(3664); goto B3664 end else begin D.Step(3660); goto B3660 end;
  B3660:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(4)] := v2;
    begin D.Step(3664); goto B3664 end;
  B3664:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3739); goto B3739 end else begin D.Step(3675); goto B3675 end;
  B3675:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3678:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3682;
    D.Enter(26,D.Frame^);
    Exit;
  B3682:
    D.ReturnFrame();
    Exit;
  B3683:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3687;
    D.Enter(30,D.Frame^);
    Exit;
  B3687:
    D.ReturnFrame();
    Exit;
  B3688:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3692;
    D.Enter(32,D.Frame^);
    Exit;
  B3692:
    D.ReturnFrame();
    Exit;
  B3693:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3696;
    D.Enter(12,D.Frame^);
    Exit;
  B3696:
    D.ReturnFrame();
    Exit;
  B3697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3701;
    D.Enter(25,D.Frame^);
    Exit;
  B3701:
    D.ReturnFrame();
    Exit;
  B3702:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3705;
    D.Enter(13,D.Frame^);
    Exit;
  B3705:
    D.ReturnFrame();
    Exit;
  B3706:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(8),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(8),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.ForwardWords(v1,v7,4);
    D.ReturnFrame();
    Exit;
  B3724:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3728;
    D.Enter(27,D.Frame^);
    Exit;
  B3728:
    D.ReturnFrame();
    Exit;
  B3729:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3733;
    D.Enter(28,D.Frame^);
    Exit;
  B3733:
    D.ReturnFrame();
    Exit;
  B3734:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3738;
    D.Enter(33,D.Frame^);
    Exit;
  B3738:
    D.ReturnFrame();
    Exit;
  B3739:
    v1 := D.Argument();
    begin D.Step(3740); goto B3740 end;
  B3740:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+463;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3751;
    D.Enter(18,D.Frame^);
    Exit;
  B3751:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B3752, B3771, B3778, B3782, B3793, B3796, B3800, B3801, B3805, B3807, B3811, B3813, B3816, B3818, B3822, B3824, B3827, B3829, B3848, B3852, B3853, B3857, B3858, B3862, B3864, B3865, B3876, B3882, B3884, B3890, B3892, B3899, B3902, B3913, B3924, B3935, B3942, B3953, B3964, B3975, B3986, B3997, B4008, B4009, B4014, B4020;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3752: goto B3752;
      3771: goto B3771;
      3778: goto B3778;
      3782: goto B3782;
      3793: goto B3793;
      3796: goto B3796;
      3800: goto B3800;
      3801: goto B3801;
      3805: goto B3805;
      3807: goto B3807;
      3811: goto B3811;
      3813: goto B3813;
      3816: goto B3816;
      3818: goto B3818;
      3822: goto B3822;
      3824: goto B3824;
      3827: goto B3827;
      3829: goto B3829;
      3848: goto B3848;
      3852: goto B3852;
      3853: goto B3853;
      3857: goto B3857;
      3858: goto B3858;
      3862: goto B3862;
      3864: goto B3864;
      3865: goto B3865;
      3876: goto B3876;
      3882: goto B3882;
      3884: goto B3884;
      3890: goto B3890;
      3892: goto B3892;
      3899: goto B3899;
      3902: goto B3902;
      3913: goto B3913;
      3924: goto B3924;
      3935: goto B3935;
      3942: goto B3942;
      3953: goto B3953;
      3964: goto B3964;
      3975: goto B3975;
      3986: goto B3986;
      3997: goto B3997;
      4008: goto B4008;
      4009: goto B4009;
      4014: goto B4014;
      4020: goto B4020;
    else D.Trap('invalid continuation') end;
  B3752:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+540;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Pool()+555;
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 <> 1);
    if v7=0 then begin D.Step(3782); goto B3782 end else begin D.Step(3771); goto B3771 end;
  B3771:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(3782); goto B3782 end else begin D.Step(3778); goto B3778 end;
  B3778:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(4)] := v2;
    begin D.Step(3782); goto B3782 end;
  B3782:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=66));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(3864); goto B3864 end else begin D.Step(3793); goto B3793 end;
  B3793:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3796:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3800;
    D.Enter(26,D.Frame^);
    Exit;
  B3800:
    D.ReturnFrame();
    Exit;
  B3801:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3805;
    D.Enter(30,D.Frame^);
    Exit;
  B3805:
    begin D.Step(3876); goto B3876 end;
  B3807:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3811;
    D.Enter(32,D.Frame^);
    Exit;
  B3811:
    begin D.Step(3876); goto B3876 end;
  B3813:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3816;
    D.Enter(12,D.Frame^);
    Exit;
  B3816:
    begin D.Step(3876); goto B3876 end;
  B3818:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3822;
    D.Enter(25,D.Frame^);
    Exit;
  B3822:
    begin D.Step(3876); goto B3876 end;
  B3824:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3827;
    D.Enter(13,D.Frame^);
    Exit;
  B3827:
    begin D.Step(3876); goto B3876 end;
  B3829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(8),9);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(8),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.ForwardWords(v1,v7,4);
    begin D.Step(3876); goto B3876 end;
  B3848:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3852;
    D.Enter(27,D.Frame^);
    Exit;
  B3852:
    D.ReturnFrame();
    Exit;
  B3853:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3857;
    D.Enter(28,D.Frame^);
    Exit;
  B3857:
    D.ReturnFrame();
    Exit;
  B3858:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3862;
    D.Enter(33,D.Frame^);
    Exit;
  B3862:
    begin D.Step(3876); goto B3876 end;
  B3864:
    v1 := D.Argument();
    begin D.Step(3865); goto B3865 end;
  B3865:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+535;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3876;
    D.Enter(18,D.Frame^);
    Exit;
  B3876:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3882;
    D.Invoke(D.Target(8),8);
    Exit;
  B3882:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3890); goto B3890 end end else begin D.Step(3884); goto B3884 end;
  B3884:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3890;
    D.Invoke(D.Target(8),11);
    Exit;
  B3890:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4020); goto B4020 end else begin D.Step(3892); goto B3892 end;
  B3892:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=14));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(4008); goto B4008 end else begin D.Step(3899); goto B3899 end;
  B3899:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3902:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B3913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B3924:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := 0;
    D.ReturnFrame();
    Exit;
  B3935:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3942:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3953:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3964:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 11;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3975:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3986:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B3997:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B4008:
    v1 := D.Argument();
    begin D.Step(4009); goto B4009 end;
  B4009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4014;
    D.Invoke(D.Target(7),18);
    Exit;
  B4014:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    begin D.Step(4020); goto B4020 end;
  B4020:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B4021, B4037;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4021: goto B4021;
      4037: goto B4037;
    else D.Trap('invalid continuation') end;
  B4021:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+2;
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 4037;
    D.Enter(18,D.Frame^);
    Exit;
  B4037:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4038;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4038: goto B4038;
    else D.Trap('invalid continuation') end;
  B4038:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Global(5)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Token(0,16);
    D.Words[D.Global(2)] := v4;
    D.Words[D.Global(4)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    140..166: Routine18;
    169..193: Routine19;
    194..209: Routine3;
    210..225: Routine4;
    226..356: Routine5;
    357..490: Routine1;
    491..527: Routine20;
    528..614: Routine6;
    615..642: Routine21;
    643..699: Routine22;
    700..791: Routine23;
    792..917: Routine7;
    918..933: Routine8;
    934..1021: Routine9;
    1022..1205: Routine10;
    1206..1257: Routine11;
    1258..1483: Routine14;
    1484..1672: Routine24;
    1673..2173: Routine12;
    2180..2276: Routine13;
    2277..2431: Routine25;
    2438..2501: Routine26;
    2502..2533: Routine27;
    2534..2568: Routine28;
    2569..2604: Routine29;
    2615..2714: Routine30;
    2715..2763: Routine2;
    2796..2959: Routine15;
    2977..3395: Routine31;
    3396..3560: Routine32;
    3561..3637: Routine33;
    3638..3751: Routine16;
    3752..4020: Routine17;
    4021..4037: Routine34;
    4038..4038: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
